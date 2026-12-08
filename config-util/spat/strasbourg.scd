s.options.sampleRate = 48000;
s.options.numBuffers = 1024 * 256; // increase this if you need to load more samples
s.options.memSize = 8192 * 256; // increase this if you get "alloc failed" messages
s.options.numWireBufs = 512; // increase this if you get "exceeded number of interconnect buffers" messages
s.options.maxNodes = 1024 * 64; // increase this if you are getting drop outs and the message "too many nodes"
s.options.numInputBusChannels = 0; // set this to your hardware output channel size, if necessary
s.options.numOutputBusChannels = 26; // set this to your hardware output channel size, if necessary
	        // adjust here if you use something else
s.options.inDevice = "Default";
s.options.outDevice = "Default";
s.volume = -3;

Require('/Users/ilia_viazov/Desktop/Projects/tusa/config-util/spat/strasbourg/decoder-strasbourg.scd');
// Require('/Users/ilia_viazov/Desktop/Projects/tusa/config-util/spat/luebeck/decoder-dome.scd');

s.waitForBoot {

    //MAIN TRACK PARAMETERES
    ~volume = Bus.control(s, 1).set(0);
    ~compressor = Bus.control(s, 1).set(0);
    ~distortion = Bus.control(s, 1).set(0);
    ~lowpass = Bus.control(s, 1).set(20000);

    //SPATIALISATION PARAMETERES
    ~azimuth = Bus.control(s, 1).set(0);
    ~elevation = Bus.control(s, 1).set(0);
    ~spread = Bus.control(s, 1).set(1);
    ~rotateX = Bus.control(s, 1).set(0);
    ~rotateY = Bus.control(s, 1).set(0);
    ~rotateZ = Bus.control(s, 1).set(0);

    //DIRT AND MAIN TRACK
    ~dirt = SuperDirt(8, s);
    ~mainTrack = Bus.audio(s, 8);

    s.sync;

    SynthDef(\main, {
        arg mcomp = 0, mdist = 0, mvol = 0;

        Out.kr(~compressor, Sanitize.kr(mcomp, 0).clip(0, 1));
        Out.kr(~distortion, Sanitize.kr(mdist, 0).clip(0, 60));
        Out.kr(~volume,     Sanitize.kr(mvol,  0).clip(-60, 36));

    }).add;

    SynthDef(\spat, {
        arg az = 0, el = 0, spr = 1, rotX = 0, rotY = 0, rotZ = 0;

        Out.kr(~azimuth,    az);
        Out.kr(~elevation,  el);
        Out.kr(~spread,     spr);
        Out.kr(~rotateX,    rotX);
        Out.kr(~rotateY,    rotY);
        Out.kr(~rotateZ,    rotZ);

    }).add;

    s.sync;

    SynthDef(\main_track, { 
        arg outBus, distBus, compBus, volBus, lpfBus, lag = 0.01;

        var sigs;
        
        var distVal, compVal, volVal;
        var ratio, thresh, makeup;

        distVal = Sanitize.kr(Lag.kr(In.kr(distBus, 1), lag), 0);
        // lpfVal = Sanitize.kr(Lag.kr(In.kr(lpfBus, 1), lag), 20000);
        compVal = Sanitize.kr(Lag.kr(In.kr(compBus, 1), lag), 0);
        volVal = Sanitize.kr(Lag.kr(In.kr(volBus, 1), lag), 0);
        
        ratio = compVal.linexp(0, 1, 1, 12);
        thresh = compVal.linlin(0, 1, -6, -20);
        makeup = thresh.neg * (1 - ratio.reciprocal);

        sigs = In.ar(0, 8);

        // Sophisticated distortion, Low Pass, and Compressor
        sigs = (sigs * distVal.dbamp).tanh;
        sigs = BLowPass.ar(sigs, 10000);
        sigs = Compander.ar(
            sigs, sigs,
            thresh: thresh.dbamp,
            slopeBelow: 1,
            slopeAbove: ratio.reciprocal,
            clampTime: 0.015,
            relaxTime: 0.12,
            mul: makeup.dbamp
        );
        //Volume control
        sigs = sigs * volVal.dbamp;

        Out.ar(outBus, Limiter.ar(sigs));

    }).add;

    SynthDef(\out_ambi, {
        arg inBus, out = 0, lag = 0.01, azimuthBus, elevationBus, spreadBus, rXbus, rYbus, rZbus;

        var sigs, sub, ambi;
        var azimuth, elevation, spread, radius, rX, rY, rZ;

        azimuth = Sanitize.kr(Lag.kr(In.kr(azimuthBus, 1), lag), 0);
        elevation = Sanitize.kr(Lag.kr(In.kr(elevationBus, 1), lag), 0);
        spread = Sanitize.kr(Lag.kr(In.kr(spreadBus, 1), lag), 1);
        radius = 1.5;

        rX = Sanitize.kr(Lag.kr(In.kr(rXbus, 1), lag), 0);
        rY = Sanitize.kr(Lag.kr(In.kr(rYbus, 1), lag), 0);
        rZ = Sanitize.kr(Lag.kr(In.kr(rZbus, 1), lag), 0);
        
        sigs = In.ar(inBus, 8);   // the 8 orbit channels from SuperDirt
        sub = BLowShelf.ar((sigs.sum)/4, freq: 120, rs: 0.7, db: 12);

        // ring of 8 virtual sources, 45° apart (theta in radians, 0 = front)
        ambi = sigs.collect { |chan, i| 
            HoaEncodeDirection.ar(
                chan,
                theta: (i / 8) * 2pi * spread + azimuth,
                phi: elevation,
                radius: radius,
                order: ~order
            );
        }.sum;

        ambi = HoaRTT.ar(ambi, rZ, rX, rY, ~order);
        
        ambi = HoaDecodeMatrix.ar(ambi, ~hoaDecoder);
        ambi = ambi.keep(~real_channels);
        ambi = ambi ++ sub;

        ReplaceOut.ar(out, Limiter.ar(ambi));
        
    }).add;

    s.sync;

    ~main =  Synth.after(s, \main_track, 
        [
            \outBus, ~mainTrack,
            \distBus, ~distortion,
            \lpfBus, ~lowpass,
            \compBus, ~compressor,
            \volBus, ~volume,
        ]
    );

    ~ambi = Synth.after(~main, \out_ambi,
        [
            \inBus,         ~mainTrack,
            \out,           0,
            \azimuthBus,    ~azimuth, 
            \elevationBus,  ~elevation, 
            \spreadBus,     ~spread,
            \rXbus,         ~rotateX,
            \rYbus,         ~rotateY,
            \rZbus,         ~rotateZ,
        ]
    );

    ~mainTrack.scope;
    s.meter;
    s.plotTree;
};


4.isNaN.not
