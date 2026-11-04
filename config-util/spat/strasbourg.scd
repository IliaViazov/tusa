s.options.sampleRate = 48000;
s.options.numBuffers = 1024 * 256; // increase this if you need to load more samples
s.options.memSize = 8192 * 128; // increase this if you get "alloc failed" messages
s.options.numWireBufs = 256; // increase this if you get "exceeded number of interconnect buffers" messages
s.options.maxNodes = 1024 * 64; // increase this if you are getting drop outs and the message "too many nodes"
s.options.numInputBusChannels = 0; // set this to your hardware output channel size, if necessary
s.options.numOutputBusChannels = 26; // set this to your hardware output channel size, if necessary
	        // adjust here if you use something else
s.options.inDevice = "Default";
s.options.outDevice = "Default";

Require('/Users/ilia_viazov/Desktop/Projects/tusa/config-util/spat/strasbourg/decoder-strasbourg.scd');

s.waitForBoot {

    ~dirt = SuperDirt(8, s);
    ~azimuth = Bus.control(s, 1);
    ~elevation = Bus.control(s, 1);
    ~spread = Bus.control(s, 1);
    ~radius = Bus.control(s, 1);
    
    s.sync;

    SynthDef(\spat, {
        arg az, el, spr, rad;

        Out.kr(~azimuth, az);
        Out.kr(~elevation, el);
        Out.kr(~spread, spr);
        Out.kr(~radius, rad);

    }).add;

    s.sync;

    SynthDef(\out_ambi, {
        arg out = 0, azimuthBus, elevationBus, spreadBus, radiusBus, lag = 0.05;
        var sigs, ambi, azimuth, elevation, spread, radius;

        azimuth = Sanitize.kr(Lag.kr(In.kr(azimuthBus, 1), lag), 0);
        elevation = Sanitize.kr(Lag.kr(In.kr(elevationBus, 1), lag), 0);
        spread = Sanitize.kr(Lag.kr(In.kr(spreadBus, 1), lag), 1);
        radius = Sanitize.kr(Lag.kr(In.kr(radiusBus, 1), lag), 1.5);
        
        sigs = In.ar(0, 8);   // the 8 orbit channels from SuperDirt

        // ring of 8 virtual sources, 45° apart (theta in radians, 0 = front)
        ambi = sigs.collect { |chan, i|
            HoaEncodeDirection.ar(
                chan,
                theta: (i / 8) * 2pi * spread + azimuth,
                phi: elevation,
                radius: radius,
            );
        }.sum;

        ambi = HoaDecodeMatrix.ar(ambi, ~hoaDecoder);

        ReplaceOut.ar(out, Limiter.ar(ambi));
        
    }).add;

    s.sync;

    ~ambi = Synth.after(s, \out_ambi, 
        [
            \azimuthBus, ~azimuth, 
            \elevationBus, ~elevation, 
            \spreadBus, ~spread,
            \radiusBus, ~radius,
        ]);
    
    s.meter;
};
