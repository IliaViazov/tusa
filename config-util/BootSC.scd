(
s.reboot {

    ~mlFile   = thisProcess.argv[0];
    ~spatFile = thisProcess.argv[1];
    // ~spatFile = "/Users/ilia_viazov/Desktop/Projects/tusa/config-util/spat/8ch.scd";
	~moduleFiles = thisProcess.argv[2..];

    if (~spatFile.notNil and: { ~spatFile != "!" } ) {
        ("Loading Spat file: " ++ ~spatFile).postln;
        if (File.exists(~spatFile)) {
            Require(~spatFile.standardizePath);
        } {
            ("ERROR: Spat file not found: " ++ ~spatFile).warn;
        };
    }
    {
        s.options.sampleRate = 48000;
        s.options.numBuffers = 1024 * 256; // increase this if you need to load more samples
        s.options.memSize = 8192 * 128; // increase this if you get "alloc failed" messages
        s.options.numWireBufs = 256; // increase this if you get "exceeded number of interconnect buffers" messages
        s.options.maxNodes = 1024 * 64; // increase this if you are getting drop outs and the message "too many nodes"
        s.options.numInputBusChannels = 0; // set this to your hardware output channel size, if necessary
        s.options.numOutputBusChannels = 2; // set this to your hardware output channel size, if necessary
	    // adjust here if you use something else
	    s.options.inDevice = "Default";
	    s.options.outDevice = "Default";
    };

    s.waitForBoot {
        //dirt synth has to be defined in the spatialisation file, otherwise it will be defined in a standard configuration of two channels. It happens only if you don't provide spat file. If you provide the file it assumes that ~dirt was created
        if (~dirt.isNil) {
            ~dirt = SuperDirt(2, s);
        };
        ~dirt.loadSoundFiles;   // load samples (path containing a wildcard can be passed in)
		~dirt.loadSynthDefs;
		~dirt.startSendRMS;
        // for example: ~dirt.loadSoundFiles("/Users/myUserName/Dirt/samples/*");
        // s.sync; // optionally: wait for samples to be read
        ~dirt.start(57120, 0 ! 12);   // start listening on port 57120, create two busses each sending audio to channel 0

        // optional, needed for convenient access from sclang:
        (
            ~d1 = ~dirt.orbits[0]; ~d2 = ~dirt.orbits[1]; ~d3 = ~dirt.orbits[2];
            ~d4 = ~dirt.orbits[3]; ~d5 = ~dirt.orbits[4]; ~d6 = ~dirt.orbits[5];
            ~d7 = ~dirt.orbits[6]; ~d8 = ~dirt.orbits[7]; ~d9 = ~dirt.orbits[8];
            ~d10 = ~dirt.orbits[9]; ~d11 = ~dirt.orbits[10]; ~d12 = ~dirt.orbits[11];
        );
		///here the spat
    };

    s.latency = 0.3; // increase this if you get "late" messages
};

s.doWhenBooted(onComplete: {

    if (~mlFile.notNil and: { ~mlFile != "!"  } ) {
        ("Loading ML file: " ++ ~mlFile).postln;
        if (File.exists(~mlFile)) {
            Require(~mlFile.standardizePath);
        } {
            ("ERROR: ML file not found: " ++ ~mlFile).warn;
        };
    };

    s.sync;

    // Load Module files if provided
    if (~moduleFiles.notNil and: { ~moduleFiles.size > 0 }) {
        ~moduleFiles.do { |module|
            if (module.notNil and: { module != "!" }) {
                ("Loading Module file: " ++ module).postln;
                if (File.exists(module)) {
                    Require(module.standardizePath);
                    s.sync;
                } {
                    ("ERROR: Module file not found: " ++ module).warn;
                };
            };
        };
    };
    
    s.sync;
    "=== All files loaded ===".postln;
}
);

OSCFunc({|msg| msg.postln; }, 'status.reply', s.addr);
s.status;

);
