(
var directions = [
    [0, 90],
    [-45, 60],
    [45, 60],
    [135, 60],
    [-135, 60],
    [-55, 30],
    [0, 30],
    [55, 30],
    [90, 30],
    [125, 30],
    [180, 30],
    [-125, 30],
    [-90, 30],
    [-40,  0],
    [-10,  0],
    [10,  0],
    [40,  0],
    [75,  0],
    [105,  0],
    [140,  0],
    [170,  0],
    [-170,  0],
    [-140,  0],
    [-105, 0],
    [-75, 0],
    [0, -90],
];

~order = 4;
~real_channels = 25;
AtkHoa.setDefaultOrder(~order);
//actual decoder
~hoaDecoder = HoaMatrixDecoder.newProjection(directions, beamShape: \energy, match: \rms);
)
