s.options.sampleRate = 48000;
s.options.numBuffers = 1024 * 256; // increase this if you need to load more samples
s.options.memSize = 8192 * 128; // increase this if you get "alloc failed" messages
s.options.numWireBufs = 256; // increase this if you get "exceeded number of interconnect buffers" messages
s.options.maxNodes = 1024 * 64; // increase this if you are getting drop outs and the message "too many nodes"
s.options.numInputBusChannels = 0; // set this to your hardware output channel size, if necessary
s.options.numOutputBusChannels = 8; // set this to your hardware output channel size, if necessary
	        // adjust here if you use something else
s.options.inDevice = "Default";
s.options.outDevice = "Default";

s.waitForBoot {

    ~dirt = SuperDirt(8, s);

    // SynthDef(\monitor, { 
    //     arg out;
    //     var sig;
    //     sig = In.ar(0, 8);
    //     sig = Splay.ar(sig);
    //     Out.ar(out, Limiter.ar(sig));
    // }).add;
    
    s.sync;

    // ~monitor  = Synth.after(s, \monitor, [\out, 8]);
    
    s.meter;
};

