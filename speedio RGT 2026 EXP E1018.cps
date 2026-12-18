/**
  Copyright (C) 2012-2026 by Autodesk, Inc.
  All rights reserved.

  Brother Speedio post processor configuration.

  $Revision: 44214 1f74fb3c348cc93e66ee15e354e2015b2aaf19e6 $
  $Date: 2026-02-17 04:16:48 $

  FORKID {A315D718-308D-4857-A432-98E61546CDE0}
*/

description = "Brother Speedio RGT 2026 EXP E1018";
var postRevTag = "E1018"; // RGT EXP: test post for the S-machine update (machine checks, 4th-axis tool change). Not production.
vendor = "Brother";
vendorUrl = "http://www.brother.com";
legal = "Copyright (C) 2012-2026 by Autodesk, Inc.";
certificationLevel = 2;
minimumRevision = 45917;

longDescription = "Custom Brother Speedio RGT 2026 milling post based on Autodesk's generic Brother Speedio post.";

extension = "NC";
programNameIsInteger = false;
setCodePage("ascii");

capabilities = CAPABILITY_MILLING | CAPABILITY_MACHINE_SIMULATION;
tolerance = spatial(0.002, MM);
if (typeof revision == "number" && typeof supportedFeatures != "undefined") {
  supportedFeatures |= revision >= 50328 ? FEATURE_MACHINE_ROTARY_ANGLES : 0;
}

errorOnDuplicateTool = false;
productionMode = false;
measureToolMaxDiameter = toPreciseUnit(20, MM);
measureAllFlutes = true;
measureProbe = false;
measureTool = false;

minimumChordLength = spatial(0.25, MM);
minimumCircularRadius = spatial(0.01, MM);
maximumCircularRadius = spatial(1000, MM);
minimumCircularSweep = toRad(0.01);
maximumCircularSweep = toRad(180);
allowHelicalMoves = true;
allowedCircularPlanes = undefined;
highFeedrate = (unit == MM) ? 5000 : 200;
probeMultipleFeatures = true;
probeOutputAsOptional = false;

// user-defined properties
properties = {
  preloadTool: {
    title      : "Preload tool",
    description: "Preloads the next tool at a tool change (if any).",
    group      : "preferences",
    type       : "boolean",
    value      : false,
    scope      : "post"
  },
  showSequenceNumbers: {
    title      : "Use sequence numbers",
    description: "'Yes' outputs sequence numbers on each block, 'Only on tool change' outputs sequence numbers on tool change blocks only, and 'No' disables the output of sequence numbers.",
    group      : "formats",
    type       : "enum",
    values     : [
      {title:"Yes", id:"true"},
      {title:"No", id:"false"},
      {title:"Only on tool change", id:"toolChange"}
    ],
    value: "false",
    scope: "post"
  },
  sequenceNumberStart: {
    title      : "Start sequence number",
    description: "The number at which to start the sequence numbers.",
    group      : "formats",
    type       : "integer",
    value      : 10,
    scope      : "post"
  },
  sequenceNumberIncrement: {
    title      : "Sequence number increment",
    description: "The amount by which the sequence number is incremented by in each block.",
    group      : "formats",
    type       : "integer",
    value      : 5,
    scope      : "post"
  },
  optionalStop: {
    title      : "Optional stop",
    description: "Outputs optional stop code during when necessary in the code.",
    group      : "preferences",
    type       : "boolean",
    value      : true,
    scope      : "post"
  },
  optionalStopMoveToPosition: {
    title      : "Optional Stop Move to Inspection Position",
    description: "When enabled, performs the stop positioning move before M01 optional stops.",
    group      : "preferences",
    type       : "boolean",
    value      : false,
    scope      : "post"
  },
  outputM450BeforeStops: {
    title      : "Enable M450 Beep",
    description: "When enabled, outputs M450 before manual M00 stops and before M30 at program end.",
    group      : "preferences",
    type       : "boolean",
    value      : true,
    scope      : "post"
  },
  separateWordsWithSpace: {
    title      : "Separate words with space",
    description: "Adds spaces between words if 'yes' is selected.",
    group      : "formats",
    type       : "boolean",
    value      : true,
    scope      : "post"
  },
  useRadius: {
    title      : "Radius arcs",
    description: "If yes is selected, arcs are outputted using radius values rather than IJK.",
    group      : "preferences",
    type       : "boolean",
    value      : false,
    scope      : "post"
  },
  showNotes: {
    title      : "Show notes",
    description: "Writes operation notes as comments in the outputted code.",
    group      : "formats",
    type       : "boolean",
    value      : false,
    scope      : "post"
  },
  annotateGMCodes: {
    title      : "Annotate G/M codes",
    description: "Adds inline comments with quick descriptions for G and M codes to help troubleshooting.",
    group      : "formats",
    type       : "boolean",
    value      : false,
    scope      : "post"
  },
  partsCounter211: {
    title      : "Activate M211 parts counter",
    description: "Output M211 to activate parts counter",
    group      : "configuration",
    type       : "boolean",
    value      : true,
    scope      : "post"
  },
  partsCounter212: {
    title      : "Activate M212 parts counter",
    description: "Output M212 to activate parts counter",
    group      : "configuration",
    type       : "boolean",
    value      : false,
    scope      : "post"
  },
  partsCounter213: {
    title      : "Activate M213 parts counter",
    description: "Output M213 to activate parts counter",
    group      : "configuration",
    type       : "boolean",
    value      : false,
    scope      : "post"
  },
  partsCounter214: {
    title      : "Activate M214 parts counter",
    description: "Output M214 to activate parts counter",
    group      : "configuration",
    type       : "boolean",
    value      : false,
    scope      : "post"
  },
  targetMachine: {
    title      : "Target machine",
    description: "RGT: which Speedio this program is for. Auto = read it from the machine definition name (ID like S500X1-4 or colour like Orange). Drives the RPM / magazine / 4th-axis checks.",
    group      : "configuration",
    type       : "enum",
    values     : [
      {title:"Auto (from machine definition)", id:"auto"},
      {title:"S500X1-4 Orange (10k, 14 tools)", id:"S500X1-4"},
      {title:"S700X1-2 Black (16k, 21 tools)", id:"S700X1-2"},
      {title:"S700X2-1 Red (16k, 21 tools)", id:"S700X2-1"},
      {title:"S700X2-3 Yellow (16k, 21 tools)", id:"S700X2-3"},
      {title:"S700X2-6 Green (16k, 21 tools, 4th axis)", id:"S700X2-6"}
    ],
    value      : "auto",
    scope      : "post"
  },
  hasAAxis: {
    title      : "Use A-axis",
    description: "Specifies whether to use the A axis.",
    group      : "configuration",
    type       : "boolean",
    value      : false,
    scope      : "post"
  },
  useTrunnion: {
    title      : "Use AC-trunnion",
    description: "Enables a trunnion table with an A and C-axis.",
    group      : "configuration",
    type       : "boolean",
    value      : false,
    scope      : "post"
  },
  probingType: {
    title      : "Probing type",
    description: "Specified what probing cycles are used on the machine.",
    group      : "probing",
    type       : "enum",
    values     : [
      {title:"Renishaw", id:"Renishaw"},
      {title:"Blum", id:"Blum"}
    ],
    value: "Blum",
    scope: "post"
  },
  washdownCoolant: {
    title      : "Washdown coolant",
    description: "Specifies whether washdown coolant should be used and where it is output.",
    group      : "preferences",
    type       : "enum",
    values     : [
      {title:"Off", id:"off"},
      {title:"Always on", id:"always"},
      {title:"End of operation", id:"operationEnd"},
      {title:"Program end", id:"programEnd"}
    ],
    value: "always",
    scope: "post"
  },
  usePitchForTapping: {
    title      : "Use Pitch/TPI for tapping",
    description: "Enables the use of pitch and threads per inch instead of feed for tapping cycles. Using G77/78 instead of G84/74.",
    group      : "preferences",
    type       : "boolean",
    value      : true,
    scope      : "post"
  },
  doubleTapWithdrawSpeed: {
    title      : "Double the tap withdraw speed",
    description: "If enabled, an L value containing double the spindle speed (up to 6000) will be output in the G77 tapping cycle.",
    group      : "preferences",
    type       : "boolean",
    value      : true,
    scope      : "post"
  },
  tapAccel: {
    title      : "Override tap accelerations",
    description: "If the machine throws <<Servo error (overload)>>, then decrease tap accelerations.",
    group      : "preferences",
    type       : "enum",
    values     : [
      {title:"No Change", id:"-1"},
      {title:"High", id:"252"},
      {title:"Medium", id:"253"},
      {title:"Slow", id:"254"}
    ],
    value      : "-1",
    scope      : "post"
  },
  useClampCodes: {
    title      : "Use clamp codes",
    description: "Specifies whether clamp codes for rotary axes should be output. For simultaneous toolpaths rotary axes will always get unclamped.",
    group      : "multiAxis",
    type       : "boolean",
    value      : false,
    scope      : "post"
  },
  smoothingMode: {
    title      : "High accuracy mode",
    description: "Select the high accuracy mode supported by the control.",
    group      : "preferences",
    type       : "enum",
    values     : [
      {title:"A", id:"A"},
      {title:"B", id:"B"},
      {title:"M298", id:"M298"}
    ],
    value: "M298"
  },
  useSmoothing: {
    title      : "High accuracy level",
    description: "Select the high accuracy level to use for machining.",
    group      : "preferences",
    type       : "enum",
    values     : [
      {title:"Off", id:"-1"},
      {title:"Automatic", id:"9999"},
      {title:"Standard", id:"0"}, // 0
      {title:"Roughing", id:"1"}, // 5
      {title:"Medium rough", id:"2"}, // 3
      {title:"Medium rough high", id:"3"}, // 4
      {title:"Finishing", id:"4"}, // 1
      {title:"Finishing high", id:"5"} // 2
    ],
    value: "9999"
  },
  accuracyOverride: {
    title      : "Accuracy mode",
    description: "Override high accuracy mode for current operation",
    group      : 0,
    type       : "enum",
    values     : [
      {title:"No Change", id:"-9999"},
      {title:"Accuracy Off", id:"-1"},
      {title:"Automatic", id:"9999"},
      {title:"Standard", id:"1"},
      {title:"Roughing", id:"2"},
      {title:"Medium rough", id:"3"},
      {title:"Medium rough (S)", id:"4"},
      {title:"Finishing", id:"5"},
      {title:"Finishing (S)", id:"6"},
      {title:"Accuracy spec A", id:"21"},
      {title:"Accuracy spec B", id:"22"},
      {title:"Accuracy spec C", id:"23"}
    ],
    value      : "-9999",
    scope      : "operation",
    enabled    : "milling"
  },
  smoothingCriteria: {
    title      : "Smoothing Criteria",
    description: "Select whether Stock to Leave or Tolerance is used for determining the automatic smoothing mode. Only used when High accuracy level is set to Automatic.",
    group      : "preferences",
    type       : "enum",
    values     : [
      {title:"Stock to Leave", id:"stock"},
      {title:"Tolerance", id:"tolerance"}
    ],
    value      : "tolerance",
    scope      : "post"
  },
  rapidTransitions: {
    title      : "Disable smoothing during transitions",
    description: "Turn off accuracy modes during leads in/out and non cutting moves. Generally faster, but beware moves may deviate from simulation. ONLY useable with M298. Currently only affects Adaptive & 2D Pocket",
    group      : "preferences",
    type       : "boolean",
    value      : false,
    scope      : "post"
  },
  useMachiningLoadMonitor: {
    title      : "Machining Load Monitor",
    description: "Specifies if the Machining Load Monitor code (M341/M342/M343) should be output in nc code.",
    group      : "preferences",
    type       : "enum",
    values     : [
      {title:"Off", id:"-1"},
      {title:"M341 ON", id:"341"},
      {title:"M342 ON-MAX ONLY", id:"342"},
      {title:"M343 ON-MIN ONLY", id:"343"},
    ],
    value: "-1",
    scope: "post"
  },
  useInverseTime: {
    title      : "Use inverse time feedrates",
    description: "'Yes' enables inverse time feedrates, 'No' outputs DPM feedrates.",
    group      : "multiAxis",
    type       : "boolean",
    value      : false,
    scope      : "post"
  },
  safePositionMethod: {
    title      : "Safe Retracts",
    description: "Select your desired retract option. 'Clearance Height' retracts to the operation clearance height.",
    group      : "homePositions",
    type       : "enum",
    values     : [
      {title:"G53", id:"G53"},
      {title:"Clearance Height", id:"clearanceHeight"}
    ],
    value: "G53",
    scope: "post"
  },
  useTiltedWorkplane: {
    title      : "Use G68.2",
    description: "Enable to use G68.2 for 3+2 operations.",
    group      : "multiAxis",
    type       : "boolean",
    value      : false,
    scope      : "machine"
  },
  positionAtEnd: {
    title      : "Part position at cycle end",
    description: "'Center At Door' moves the part center under spindle at end of program. 'Home' uses machine home X.",
    group      : "homePositions",
    type       : "enum",
    values     : [
      {title:"Home", id:"home"},
      {title:"No Move", id:"noMove"},
      {title:"Center at Door", id:"centerAtDoor"}
    ],
    value      : "centerAtDoor",
    scope      : "post"
  },
  parkX: {
    title      : "Machine home X (G53, inch)",
    description: "RGT E1003: machine X for 'Part position at cycle end' = Home. 0 = machine home (where the home button goes). -27 = tool setter end. Kept separate from the Fusion machine-definition home, which is only for the sim.",
    group      : "homePositions",
    type       : "number",
    value      : 0,
    scope      : "post"
  },
  parkY: {
    title      : "Machine home Y (G53, inch)",
    description: "RGT E1003: machine Y for the end-of-program move (Home and Center at Door). 0 = table all the way to the front.",
    group      : "homePositions",
    type       : "number",
    value      : 0,
    scope      : "post"
  },
  simRotaryDirection: {
    title      : "Sim: A turns the shortest way / the programmed way",
    description: "RGT E1014: sim only. 'Shortest' = A takes the short way round (A315 to A0 = +45, never upside down). 'Programmed' = A counts through the numbers (A315 to A0 = back through 180). Set it to match what the machine does in MDI: G90 G00 A45. then A315.",
    group      : "homePositions",
    type       : "enum",
    values     : [
      {title:"Shortest way (machine default)", id:"shortest"},
      {title:"Programmed way (counts through the numbers)", id:"programmed"}
    ],
    value      : "shortest",
    scope      : "post"
  },
  lPlateGuard: {
    title      : "L plate on: A only 0 to 359.999 (never over the top)",
    description: "RGT E1011: posting stops if any op would put A below 0 or at/above 360. Turn OFF with the L plate off the machine (round parts, wrapping, full 360). Pair with the A range in the machine definition: 0 / 359.999 with the L plate, Unlimited without.",
    group      : "homePositions",
    type       : "boolean",
    value      : true,
    scope      : "post"
  },
  loadFirstToolAtEnd: {
    title      : "Load first tool at program end (G100 T_)",
    description: "RGT E1017: ON = after Z top and the Y-then-X park, G100 to the first tool so the next cycle starts with it (table is already out of the way). OFF = no tool change at the end.",
    group      : "homePositions",
    type       : "boolean",
    value      : true,
    scope      : "post"
  },
  rotaryZeroAtToolChange: {
    title      : "A0 before tool change / tool break (4th axis)",
    description: "RGT E1003: Z to machine top (G28), then G00 A0 before every tool break check and tool change, so the machine matches the Fusion sim (tool change position A0). Turn off to go back to the old way (A stays put, G100 indexes A).",
    group      : "homePositions",
    type       : "boolean",
    value      : true,
    scope      : "post"
  },
  toolSetterX: {
    title      : "Tool setter X, #701 (G53, inch) - sim only",
    description: "RGT E1007: machine X of the tool setter (#701). Used only to move the sim to the setter.",
    group      : "homePositions",
    type       : "number",
    value      : -26.59,
    scope      : "post"
  },
  toolSetterY: {
    title      : "Tool setter Y, #702 (G53, inch) - sim only",
    description: "RGT E1007: machine Y of the tool setter (#702). Used only to move the sim to the setter.",
    group      : "homePositions",
    type       : "number",
    value      : 0,
    scope      : "post"
  },
  toolSetterZ: {
    title      : "Tool setter Z, #704 (G53, inch) - sim only",
    description: "RGT E1006: machine Z of the tool setter (#704 on the control). Used only to simulate the O8000 touch.",
    group      : "homePositions",
    type       : "number",
    value      : 5.9406,
    scope      : "post"
  },
  toolSetterSimGap: {
    title      : "Tool setter touch gap (inch) - sim only",
    description: "RGT E1008: the sim stops this far above the setter instead of touching it, because contact counts as a collision. If the sim still hits the setter, the Fusion model's setter is higher than the real one: raise this, or lower 'Tool setter Z'.",
    group      : "homePositions",
    type       : "number",
    value      : 0.05,
    scope      : "post"
  },
  machineZTop: {
    title      : "Machine Z top (G53, inch) - sim only",
    description: "RGT E1006: machine Z at the top of travel (O8000 uses G53 Z18.8976). Lines Fusion's Z range maximum up with the machine.",
    group      : "homePositions",
    type       : "number",
    value      : 18.8976,
    scope      : "post"
  },
  safeToolChangeOrder: {
    title      : "4th-axis safe tool change (Z up, A, X, Y, Z down)",
    description: "RGT: G100 only changes the tool (spindle goes up to Z zero). Then A, then X, then Y are moved in separate G00 blocks, then G43 Z/H. Prevents the X/Y/A moves that G100 makes at the same time as the Z rise from swinging into the 4th axis. Use on the 4th-axis machine only.",
    group      : "homePositions",
    type       : "boolean",
    value      : false,
    scope      : "post"
  },
  separateZOnToolChange: {
    title      : "Tool change G100 moves in XY, then Z",
    description: "When true, output G100 XY move and output Z/H in a separate block.",
    group      : "homePositions",
    type       : "boolean",
    value      : false,
    scope      : "post"
  },
  measureTools: {
    title      : "Optionally measure tools at start",
    description: "Measure each tool used at the beginning of the program when block delete is turned off.",
    group      : "probing",
    type       : "boolean",
    value      : false,
    scope      : "post"
  },
  confirmToolLengths: {
    title      : "Confirm tool lengths",
    description: "Ensure that the actual tool lengths are equal or longer to that specified in CAM.",
    group      : "probing",
    type       : "boolean",
    value      : false,
    scope      : "post"
  },
  singleResultsFile: {
    title      : "Create single results file",
    description: "Set to false if you want to store the measurement results for each probe / inspection toolpath in a separate file",
    group      : "probing",
    type       : "boolean",
    value      : true,
    scope      : "post"
  },
  toolBreakageTolerance: {
    title      : "Tool breakage tolerance",
    description: "Specifies the tolerance for which tool break detection will raise an alarm.",
    group      : "preferences",
    type       : "spatial",
    value      : 0.05,
    scope      : "post"
  },
  toolBreakRoutine: {
    title      : "Tool break routine",
    description: "Select either the built-in Blum break check or the RGT Toolbreak subprogram. Default: RGT Toolbreak.",
    group      : "preferences",
    type       : "enum",
    values     : [
      {title:"Built in Blum", id:"builtInBlum"},
      {title:"RGT Toolbreak", id:"rgtToolbreak"}
    ],
    value      : "rgtToolbreak",
    scope      : "post"
  }
};

// wcs definiton
wcsDefinitions = {
  useZeroOffset: false,
  wcs          : [
    {name:"Standard", format:"G", range:[54, 59]},
    {name:"Extended", format:"G54.1 P", range:[1, 300]}
  ]
};

var gFormat = createFormat({prefix:"G", minDigitsLeft:2, decimals:1});
var mFormat = createFormat({prefix:"M", minDigitsLeft:2, decimals:1});
var hFormat = createFormat({prefix:"H", minDigitsLeft:2, decimals:1});
var diameterOffsetFormat = createFormat({prefix:"D", minDigitsLeft:2, decimals:1});
var probeWCSFormat = createFormat({decimals:0, type:FORMAT_REAL});

var xyzFormat = createFormat({decimals:(unit == MM ? 3 : 4)});
var ijkFormat = createFormat({decimals:6, type:FORMAT_REAL}); // unitless
var rFormat = xyzFormat; // radius
var abcFormat = createFormat({decimals:3, type:FORMAT_REAL, scale:DEG});
var feedFormat = createFormat({decimals:(unit == MM ? 0 : 1)});
var inverseTimeFormat = createFormat({decimals:3, type:FORMAT_REAL});
var toolFormat = createFormat({minDigitsLeft:2, decimals:1});
var rpmFormat = createFormat({decimals:0});
var secFormat = createFormat({decimals:3, type:FORMAT_REAL}); // seconds - range 0.001-99999.999
var taperFormat = createFormat({decimals:1, scale:DEG});

var xOutput = createOutputVariable({onchange:function() {state.retractedX = false;}, prefix:"X"}, xyzFormat);
var yOutput = createOutputVariable({onchange:function() {state.retractedY = false;}, prefix:"Y"}, xyzFormat);
var zOutput = createOutputVariable({onchange:function() {state.retractedZ = false;}, prefix:"Z"}, xyzFormat);
var aOutput = createOutputVariable({prefix:"A"}, abcFormat);
var bOutput = createOutputVariable({prefix:"B"}, abcFormat);
var cOutput = createOutputVariable({prefix:"C"}, abcFormat);
var feedOutput = createOutputVariable({prefix:"F"}, feedFormat);
var inverseTimeOutput = createOutputVariable({prefix:"F", control:CONTROL_FORCE}, inverseTimeFormat);
var cyclefeedOutput = createOutputVariable({prefix:"F", control:CONTROL_FORCE}, feedFormat);
var sOutput = createOutputVariable({prefix:"S", control:CONTROL_FORCE}, rpmFormat);

// circular output
var iOutput = createOutputVariable({prefix:"I", control:CONTROL_NONZERO}, xyzFormat);
var jOutput = createOutputVariable({prefix:"J", control:CONTROL_NONZERO}, xyzFormat);
var kOutput = createOutputVariable({prefix:"K", control:CONTROL_NONZERO}, xyzFormat);

var gMotionModal = createOutputVariable({control:CONTROL_FORCE}, gFormat); // modal group 1 // G0-G3, ...
var gPlaneModal = createOutputVariable({onchange:function () {gMotionModal.reset();}}, gFormat); // modal group 2 // G17-19
var gAbsIncModal = createOutputVariable({}, gFormat); // modal group 3 // G90-91
var gFeedModeModal = createOutputVariable({}, gFormat); // modal group 5 // G94-95
var gUnitModal = createOutputVariable({}, gFormat); // modal group 6 // G20-21
var gCycleModal = createOutputVariable({control:CONTROL_FORCE}, gFormat); // modal group 9 // G81, ...
var gRetractModal = createOutputVariable({}, gFormat); // modal group 10 // G98-99
var fourthAxisClamp = createOutputVariable({}, mFormat);
var fifthAxisClamp = createOutputVariable({}, mFormat);
var sixthAxisClamp = createOutputVariable({}, mFormat);
var washdownModal = createOutputVariable({}, mFormat);
var machineLoadMonitorOutput = createOutputVariable({current:340}, mFormat);

var settings = {
  coolant: {
    // samples:
    // {id: COOLANT_THROUGH_TOOL, on: 88, off: 89}
    // {id: COOLANT_THROUGH_TOOL, on: [8, 88], off: [9, 89]}
    // {id: COOLANT_THROUGH_TOOL, on: "M88 P3 (myComment)", off: "M89"}
    coolants: [
      {id:COOLANT_FLOOD, on:8},
      {id:COOLANT_MIST},
      {id:COOLANT_THROUGH_TOOL, on:494, off:495},
      {id:COOLANT_AIR},
      {id:COOLANT_AIR_THROUGH_TOOL},
      {id:COOLANT_SUCTION},
      {id:COOLANT_FLOOD_MIST},
      {id:COOLANT_FLOOD_THROUGH_TOOL, on:[8, 494], off:[9, 495]},
      {id:COOLANT_OFF, off:9}
    ],
    singleLineCoolant: false, // specifies to output multiple coolant codes in one line rather than in separate lines
  },
  smoothing: {
    roughing              : 2, // roughing level for smoothing in automatic mode
    semi                  : 3, // semi-roughing level for smoothing in automatic mode
    semifinishing         : 4, // semi-finishing level for smoothing in automatic mode
    finishing             : 5, // finishing level for smoothing in automatic mode
    thresholdRoughing     : toPreciseUnit(0.5, MM), // operations with stock/tolerance above that threshold will use roughing level in automatic mode
    thresholdFinishing    : toPreciseUnit(0.05, MM), // operations with stock/tolerance below that threshold will use finishing level in automatic mode
    thresholdSemiFinishing: toPreciseUnit(0.1, MM), // operations with stock/tolerance above finishing and below threshold roughing that threshold will use semi finishing level in automatic mode

    differenceCriteria: "level", // options: "level", "tolerance", "both". Specifies criteria when output smoothing codes
    autoLevelCriteria : "stock", // use "stock" or "tolerance" to determine levels in automatic mode
    cancelCompensation: false // tool length compensation must be canceled prior to changing the smoothing level
  },
  retract: {
    cancelRotationOnRetracting: false, // specifies that rotations (G68) need to be canceled prior to retracting
    methodXY                  : undefined, // special condition, overwrite retract behavior per axis
    methodZ                   : "G28", // special condition, overwrite retract behavior per axis
    useZeroValues             : ["G28", "G30"], // enter property value id(s) for using "0" value instead of machineConfiguration axes home position values (ie G30 Z0)
    homeXY                    : {onIndexing:false, onToolChange:false, onProgramEnd:{axes:[X, Y]}} // Specifies when XY should be homed in XY (sample: onIndexing:[X,Y]). Options can be combined
  },
  parametricFeeds: {
    firstFeedParameter    : 500, // specifies the initial parameter number to be used for parametric feedrate output
    feedAssignmentVariable: "#", // specifies the syntax to define a parameter
    feedOutputVariable    : "F#" // specifies the syntax to output the feedrate as parameter
  },
  machineAngles: { // refer to https://cam.autodesk.com/posts/reference/classMachineConfiguration.html#a14bcc7550639c482492b4ad05b1580c8
    controllingAxis: ABC,
    type           : PREFER_PREFERENCE,
    options        : ENABLE_ALL
  },
  workPlaneMethod: {
    useTiltedWorkplane    : false, // specifies that tilted workplanes should be used (ie. G68.2, G254, PLANE SPATIAL, CYCLE800), can be overwritten by property
    eulerConvention       : EULER_ZXZ_R, // specifies the euler convention (ie EULER_XYZ_R), set to undefined to use machine angles for TWP commands ('undefined' requires machine configuration)
    eulerCalculationMethod: "standard", // ('standard' / 'machine') 'machine' adjusts euler angles to match the machines ABC orientation, machine configuration required
    cancelTiltFirst       : true, // cancel tilted workplane prior to WCS (G54-G59) blocks
    forceMultiAxisIndexing: false, // force multi-axis indexing for 3D programs
    optimizeType          : OPTIMIZE_AXIS // can be set to OPTIMIZE_NONE, OPTIMIZE_BOTH, OPTIMIZE_TABLES, OPTIMIZE_HEADS, OPTIMIZE_AXIS. 'undefined' uses legacy rotations
  },
  comments: {
    permittedCommentChars: " abcdefghijklmnopqrstuvwxyz0123456789.,=_-", // letters are not case sensitive, use option 'outputFormat' below. Set to 'undefined' to allow any character
    prefix               : "(", // specifies the prefix for the comment
    suffix               : ")", // specifies the suffix for the comment
    outputFormat         : "upperCase", // can be set to "upperCase", "lowerCase" and "ignoreCase". Set to "ignoreCase" to write comments without upper/lower case formatting
    maximumLineLength    : 80 // the maximum number of characters allowed in a line, set to 0 to disable comment output
  },
  probing: {
    macroCall              : gFormat.format(65), // specifies the command to call a macro
    probeOn                : false, // tracks active probe state for probe spin on/off macros
    probeAngleMethod       : undefined, // supported options are: OFF, AXIS_ROT, G68, G54.4. 'undefined' uses automatic selection
    probeAngleVariables    : {x:"#135", y:"#136", z:0, i:0, j:0, k:1, r:"#144", baseParamG54x4:26000, baseParamAxisRot:5200, method:0}, // specifies variables for the angle compensation macros, method 0 = Fanuc, 1 = Haas
    allowIndexingWCSProbing: false // specifies that probe WCS with tool orientation is supported
  },
  maximumSequenceNumber: 999999, // the maximum sequence number (Nxxx), use 'undefined' for unlimited
  polarCycleExpandMode : 1 // 0=EXPAND_NONE: Does not expand any cycles. 1=EXPAND_TCP: Expands drilling cycles, when TCP is on. 2=EXPAND_NON_TCP: Expands drilling cycles, when TCP is off. 3=EXPAND_ALL: Expands all drilling cycles
};

var washdownCoolant = {on:400, off:401};
var currentToolNumber = undefined;
var toolChecked = false;
var jobDescription = "";
var firstNote = true;

var probeVariables = {
  outputRotationCodes: false, // determines if it is required to output rotation codes
  compensationXY     : undefined,
  probeAngleMethod   : undefined
};

function defineMachine() {
  if ((getProperty("useTrunnion") || getProperty("hasAAxis")) && (receivedMachineConfiguration && machineConfiguration.isMultiAxisConfiguration())) {
    error(localize("You can only select either a machine in the CAM setup or use the properties to define your kinematics."));
  }

  var useTCP = false;
  if (getProperty("useTrunnion")) {
    var aAxis = createAxis({coordinate:0, table:true, axis:[1, 0, 0], range:[-30, 120], preference:1, tcp:useTCP});
    var cAxis = createAxis({coordinate:2, table:true, axis:[0, 0, 1], cyclic:true, tcp:useTCP});
    machineConfiguration = new MachineConfiguration(aAxis, cAxis);
    setMachineConfiguration(machineConfiguration);
    if (receivedMachineConfiguration) {
      warning(localize("The provided CAM machine configuration is overwritten by the postprocessor."));
      receivedMachineConfiguration = false; // CAM provided machine configuration is overwritten
    }
  } else if (getProperty("hasAAxis")) { // note: setup your machine here
    var aAxis = createAxis({coordinate:0, table:true, axis:[1, 0, 0], range:[-360, 360], preference:1, tcp:useTCP});
    machineConfiguration = new MachineConfiguration(aAxis);
    setMachineConfiguration(machineConfiguration);
    if (receivedMachineConfiguration) {
      warning(localize("The provided CAM machine configuration is overwritten by the postprocessor."));
      receivedMachineConfiguration = false; // CAM provided machine configuration is overwritten
    }
  }

  if (!receivedMachineConfiguration) {
    // multiaxis settings
    if (machineConfiguration.isHeadConfiguration()) {
      machineConfiguration.setVirtualTooltip(false); // translate the pivot point to the virtual tool tip for nonTCP rotary heads
    }

    // retract / reconfigure
    var performRewinds = false; // set to true to enable the rewind/reconfigure logic
    if (performRewinds) {
      machineConfiguration.enableMachineRewinds(); // enables the retract/reconfigure logic
      safeRetractDistance = (unit == IN) ? 1 : 25; // additional distance to retract out of stock, can be overridden with a property
      safeRetractFeed = (unit == IN) ? 20 : 500; // retract feed rate
      safePlungeFeed = (unit == IN) ? 10 : 250; // plunge feed rate
      machineConfiguration.setSafeRetractDistance(safeRetractDistance);
      machineConfiguration.setSafeRetractFeedrate(safeRetractFeed);
      machineConfiguration.setSafePlungeFeedrate(safePlungeFeed);
      var stockExpansion = new Vector(toPreciseUnit(0.1, IN), toPreciseUnit(0.1, IN), toPreciseUnit(0.1, IN)); // expand stock XYZ values
      machineConfiguration.setRewindStockExpansion(stockExpansion);
    }

    // multi-axis feedrates
    if (machineConfiguration.isMultiAxisConfiguration()) {
      machineConfiguration.setMultiAxisFeedrate(
        useTCP ? FEED_FPM : getProperty("useInverseTime") ? FEED_INVERSE_TIME : FEED_DPM,
        9999.999, // maximum output value for inverse time feed rates
        getProperty("useInverseTime") ? INVERSE_MINUTES : DPM_COMBINATION, // INVERSE_MINUTES/INVERSE_SECONDS or DPM_COMBINATION/DPM_STANDARD
        0.5, // tolerance to determine when the DPM feed has changed
        0.1 // ratio of rotary accuracy to linear accuracy for DPM calculations
      );
      setMachineConfiguration(machineConfiguration);
    }

    /* home positions */
    // machineConfiguration.setHomePositionX(toPreciseUnit(0, IN));
    // machineConfiguration.setHomePositionY(toPreciseUnit(0, IN));
    // machineConfiguration.setRetractPlane(toPreciseUnit(0, IN));
  }
}

function ensurePositiveAngle(angle) {
  if (angle < 0) {
    return angle + 360.0;
  }
  return angle;
}

function noSpindle() {
  return isTappingCycle(currentSection) || tool.type == TOOL_PROBE;
}

// RGT EXP 2026-10-02: shop machine profiles and pre-post checks
var rgtMachines = {
  "S500X1-4": {name:"S500X1-4 Orange", color:"ORANGE", maxRPM:10000, tools:14, has4th:false, ctsBroken:false},
  "S700X1-2": {name:"S700X1-2 Black",  color:"BLACK",  maxRPM:16000, tools:21, has4th:false, ctsBroken:true},
  "S700X2-1": {name:"S700X2-1 Red",    color:"RED",    maxRPM:16000, tools:21, has4th:false, ctsBroken:false},
  "S700X2-3": {name:"S700X2-3 Yellow", color:"YELLOW", maxRPM:16000, tools:21, has4th:false, ctsBroken:false},
  "S700X2-6": {name:"S700X2-6 Green",  color:"GREEN",  maxRPM:16000, tools:21, has4th:true,  ctsBroken:false}
};
var rgtMachineText = "";
function rgtFindMachine() {
  var id = getProperty("targetMachine");
  if (id && id != "auto") {
    return rgtMachines[id];
  }
  var text = rgtMachineText.toUpperCase();
  for (var key in rgtMachines) { // full ID first, e.g. S700X2-6
    if (text.indexOf(key) != -1) { return rgtMachines[key]; }
  }
  for (var key2 in rgtMachines) { // then colour word
    if (text.indexOf(rgtMachines[key2].color) != -1) { return rgtMachines[key2]; }
  }
  if (text.indexOf("S500X1") != -1) { return rgtMachines["S500X1-4"]; } // only S500
  if (text.indexOf("S700X1") != -1) { return rgtMachines["S700X1-2"]; } // only S700X1
  return undefined;
}
// RGT E1015: the machine indexes A the shortest way (rollover), like the old RGTSPD posts (always 0-359.999).
// With the L plate on, fold index angles into 0-359.999: A360 -> A0, A-90 -> A270, A450 -> A90. Same physical spot.
// Not applied inside 4/5-axis ops, where folding would break the continuous motion.
function rgtA(x) {
  if (!getProperty("lPlateGuard") || (typeof currentSection != "undefined" && currentSection && currentSection.isMultiAxis())) {
    return x;
  }
  var full = 2 * Math.PI;
  var v = x % full;
  if (v < 0) {
    v += full;
  }
  if (v > full - toRad(0.0005)) {
    v = 0;
  }
  return v;
}
// RGT E1018: with the L plate on, an index whose short way passes A180 (upside down) - or is exactly 180,
// where the direction is a coin toss (A90 -> A270) - is split into two moves through A0.
function rgtIndexCrossesBottom(target) {
  if (!getProperty("lPlateGuard") || !machineConfiguration.isMultiAxisConfiguration()) {
    return false;
  }
  var full = 2 * Math.PI;
  var cur = rgtA(getCurrentABC().x);
  var tgt = rgtA(target);
  if (Math.abs(cur) < 1e-6 || Math.abs(tgt) < 1e-6) {
    return false; // one end is A0 already
  }
  var d = tgt - cur;
  while (d > Math.PI) { d -= full; }
  while (d < -Math.PI) { d += full; }
  if (Math.abs(Math.abs(d) - Math.PI) < toRad(0.01)) {
    return true; // exactly 180 apart
  }
  var lo = Math.min(cur, cur + d), hi = Math.max(cur, cur + d);
  return (lo < Math.PI && hi > Math.PI) || (lo < -Math.PI && hi > -Math.PI) || (lo < 3 * Math.PI && hi > 3 * Math.PI);
}
function rgtRotaryToZero() { // RGT E1003: Z up (positionABC retracts first), then A0
  if (getProperty("rotaryZeroAtToolChange") && machineConfiguration.isMultiAxisConfiguration()) {
    positionABC(new Vector(0, 0, 0));
  }
}
// RGT E1006: simulate O8000's touch: G53 Z[#704 + tool length + 1] rapid, G31 down to #704 + tool length, back to Z top.
// Fusion's Z axis numbers are lined up with the machine by matching Fusion's Z range maximum to the machine Z top.
function rgtSimToolSetterTouch() {
  var zAxis = machineConfiguration.getAxisZ();
  if (!zAxis || zAxis.getRange().isNonRange()) {
    warningOnce(localize("RGT: set a Limited Z range (max = top of travel) in the machine definition to simulate the tool setter touch."), WARNING_NON_RANGE[2]);
    return;
  }
  var xAxis = machineConfiguration.getAxisX();
  var yAxis = machineConfiguration.getAxisY();
  machineSimulation({z:MAX, coordinates:MACHINE}); // O8000: G53 Z top
  if (xAxis && yAxis && !xAxis.getRange().isNonRange() && !yAxis.getRange().isNonRange()) { // machine X0/Y0 = Fusion range max (home end)
    machineSimulation({
      x          : toPreciseUnit(getProperty("toolSetterX"), IN) + xAxis.getRange().maximum,
      y          : toPreciseUnit(getProperty("toolSetterY"), IN) + yAxis.getRange().maximum,
      coordinates: MACHINE
    }); // O8000: G53 X#701 Y#702
  }
  var gauge = currentSection.getParameter("operation:tool_assemblyGaugeLength", tool.bodyLength + tool.holderLength);
  var toFusion = zAxis.getRange().maximum - toPreciseUnit(getProperty("machineZTop"), IN);
  var touch = toPreciseUnit(getProperty("toolSetterZ"), IN) + gauge + toFusion;
  machineSimulation({z:touch + toPreciseUnit(1, IN), coordinates:MACHINE});
  machineSimulation({z:touch + toPreciseUnit(getProperty("toolSetterSimGap"), IN), coordinates:MACHINE, feed:toPreciseUnit(400, IN)}); // RGT E1008: stop just above, a real touch would always read as a collision
  machineSimulation({z:MAX, coordinates:MACHINE});
}
function rgtCheckMachine() {
  var m = rgtFindMachine();
  if (!m) {
    error(localize("RGT: can't tell which Speedio this is (machine definition: \"" + rgtMachineText + "\"). Set post property 'Target machine', or put the machine ID / colour in the machine definition name."));
    return;
  }
  writeComment("TARGET MACHINE " + m.name.toUpperCase());
  if (getProperty("hasAAxis") && !m.has4th) {
    error(localize("RGT: 'Use A-axis' is on, but " + m.name + " has no 4th axis."));
  }
  var toolNumbers = [];
  for (var i = 0; i < getNumberOfSections(); ++i) {
    var section = getSection(i);
    var t = section.getTool();
    var opName = section.hasParameter("operation-comment") ? section.getParameter("operation-comment") : ("operation " + (i + 1));
    var rpm = Math.max(t.spindleRPM || 0, t.rampingSpindleRPM || 0);
    if (rpm > m.maxRPM) {
      error(localize("RGT: " + opName + " (T" + t.number + ") runs " + rpm + " RPM, " + m.name + " max is " + m.maxRPM + " RPM."));
    }
    if (toolNumbers.indexOf(t.number) == -1) {
      toolNumbers.push(t.number);
    }
    if (!m.has4th && (section.isMultiAxis() || !isSameDirection(section.workPlane.forward, new Vector(0, 0, 1)))) {
      error(localize("RGT: " + opName + " needs a rotary axis, " + m.name + " is 3-axis."));
    }
    if (m.ctsBroken && (t.coolant == COOLANT_THROUGH_TOOL || t.coolant == COOLANT_AIR_THROUGH_TOOL || t.coolant == COOLANT_FLOOD_THROUGH_TOOL)) {
      warning(localize("RGT: " + opName + " uses through-spindle coolant, CTS on " + m.name + " is out of service."));
    }
  }
  if (m.has4th && getProperty("lPlateGuard")) { // RGT E1003 / E1011: only with the L plate on: keep A in 0-360 so the L plate never swings over the top (through A0)
    for (var j = 0; j < getNumberOfSections(); ++j) {
      var sec = getSection(j);
      if (!sec.isOptimizedForMachine() || !sec.isMultiAxis()) { // RGT E1015: index (3+2) angles are folded into 0-359.999 by rgtA(), only check 4/5-axis ops
        continue;
      }
      var name = sec.hasParameter("operation-comment") ? sec.getParameter("operation-comment") : ("operation " + (j + 1));
      var angles = [sec.getInitialToolAxisABC(), sec.getFinalToolAxisABC()];
      for (var k = 0; k < angles.length; ++k) {
        var aDeg = toDeg(angles[k].x);
        if (aDeg < -0.001 || aDeg > 359.999) { // RGT E1010: A360 counts too - it goes over the top and then needs a full turn back to A0
          error(localize("RGT: " + name + " posts A" + abcFormat.format(angles[k].x) + ". A must stay 0 to 359.999 or the L plate swings over the top. Set A 'Preference' to Positive and Range to 0 / 359.999 in the machine definition."));
          break;
        }
      }
    }
  }
  if (toolNumbers.length > m.tools) {
    error(localize("RGT: program uses " + toolNumbers.length + " different tools, " + m.name + " magazine holds " + m.tools + "."));
  }
}

function onOpen() {
  // define and enable machine configuration
  rgtMachineText = [machineConfiguration.getVendor(), machineConfiguration.getModel(), machineConfiguration.getDescription()].join(" "); // RGT EXP: read before defineMachine() can replace it
  receivedMachineConfiguration = machineConfiguration.isReceived();
  if (typeof defineMachine == "function") {
    defineMachine(); // hardcoded machine configuration
  }
  if (machineConfiguration.isHeadConfiguration()) {
    error(localize("This post processor does not support head configuration machines."));
  }
  activateMachine(); // enable the machine optimizations and settings

  setAllowedCircularPlanes(-1);

  if (!getProperty("separateWordsWithSpace")) {
    setWordSeparator("");
  }

  if (getProperty("useRadius")) {
    maximumCircularSweep = toRad(90); // avoid potential center calculation errors for CNC
  }
  washdownModal.format(washdownCoolant.off);

  // setup for proper smoothing mode
  switch (getProperty("smoothingMode")) {
  case "A":
  case "B":
    settings.smoothing.roughing = 5;
    settings.smoothing.semi = 3;
    settings.smoothing.semifinishing = 1;
    settings.smoothing.finishing = 2;
    break;
  }
  settings.smoothing.autoLevelCriteria = getProperty("smoothingCriteria");

  fourthAxisClamp.format(443); // Default 4th axis modal code to be clamped
  fifthAxisClamp.format(441); // Default 5th axis modal code to be clamped
  sixthAxisClamp.format(445); // Default 6th axis modal code to be clamped

  if (programName) {
    writeComment(programName + conditional(programComment, SP + formatComment(programComment)) + SP + postRevTag); // RGT EXP: rev tag
  } else {
    error(localize("Program name has not been specified."));
  }
  writeProgramHeader();
  rgtCheckMachine(); // RGT EXP: RPM / magazine / 4th-axis / CTS checks

  if (typeof inspectionWriteVariables == "function") {
    inspectionWriteVariables();
  }
  writeMeasureTools();

  // absolute coordinates and feed per min
  writeBlock(gMotionModal.format(0), gAbsIncModal.format(90), gFormat.format(40), gFormat.format(80));
  writeBlock(gFeedModeModal.format(94), toolLengthCompOutput.format(49));

  writeComment("File output in " + (unit == 1 ? "MM" : "inches") + ". Please ensure the unit is set correctly on the control");
  validateCommonParameters();

  var tapAccel = parseInt(getProperty("tapAccel", "-1"), 10);
  if (!isNaN(tapAccel) && (tapAccel > 0)) {
    writeBlock(mFormat.format(tapAccel));
  }
}

function setSmoothing(mode) {
  if (mode == smoothing.isActive && (!mode || !smoothing.isDifferent) && !smoothing.force) {
    return; // return if smoothing is already active or is not different
  }
  if (validateLengthCompensation && settings.smoothing.cancelCompensation) {
    validate(!state.lengthCompensationActive, "Length compensation is active while trying to update smoothing.");
  }

  // for smoothingModes A and B mapping is required for smoothing level value
  var propertyBaseLevel = parseInt(getProperty("useSmoothing"), 10);
  propertyBaseLevel = isNaN(propertyBaseLevel) ? -1 : propertyBaseLevel;
  var mappedLevel = (propertyBaseLevel >= 0 && propertyBaseLevel <= 5) ? [0, 5, 3, 4, 1, 2][propertyBaseLevel] : smoothing.level;
  switch (getProperty("smoothingMode")) {
  case "A":
    writeBlock(mFormat.format(mode ? 260 + mappedLevel : 269));
    break;
  case "B":
    writeBlock(mFormat.format(mode ? 280 + mappedLevel : 289));
    break;
  default:
    writeBlock(mFormat.format(298), mode ? "L" + smoothing.level : "L0");
    break;
  }
  smoothing.isActive = mode;
  smoothing.force = false;
  smoothing.isDifferent = false;
}

function printProbeResults() {
  return ((currentSection.getParameter("printResults", 0) == 1) && (getProperty("probingType") == "Renishaw"));
}

function onSection() {
  var forceSectionRestart = optionalSection && !currentSection.isOptional();
  optionalSection = currentSection.isOptional() || (isProbeOperation() && probeOutputAsOptional);
  var insertToolCall = isToolChangeNeeded("number") || forceSectionRestart;
  var newWorkOffset = isNewWorkOffset() || forceSectionRestart;
  var newWorkPlane = isNewWorkPlane() || forceSectionRestart || (typeof defineWorkPlane == "function" &&
    Vector.diff(defineWorkPlane(getPreviousSection(), false), defineWorkPlane(currentSection, false)).length > 1e-4);
  initializeSmoothing(); // initialize smoothing mode

  var rgtSpindleStoppedByBreak = toolChecked; // RGT E1003: break check already stopped the spindle
  if (toolChecked) {
    forceSpindleSpeed = true;
    toolChecked = false;
  }

  if (insertToolCall || newWorkOffset || newWorkPlane || smoothing.cancel || state.tcpIsActive || currentSection.isMultiAxis()) {
    if (insertToolCall && !isFirstSection()) {
      onCommand(COMMAND_COOLANT_OFF); // turn off coolant before retract during tool change
      if (!rgtSpindleStoppedByBreak) { // RGT E1003: no second M05 after the tool break check
        onCommand(COMMAND_STOP_SPINDLE); // stop spindle before retract during tool change
      }
    }
    writeRetract(Z); // retract
    if (insertToolCall && !isFirstSection()) {
      rgtRotaryToZero(); // RGT E1003
    }
    disableLengthCompensation();
    if (isFirstSection()) {
      cancelWorkPlane(machineConfiguration.isMultiAxisConfiguration() && settings.workPlaneMethod.useTiltedWorkplane);
      if (machineConfiguration.isMultiAxisConfiguration()) {
        positionABC(new Vector(0, 0, 0));
      }
      forceABC();
    } else {
      if (insertToolCall || newWorkPlane) {
        cancelWorkPlane();
      }
      if (insertToolCall || smoothing.cancel) {
        setSmoothing(false);
        if (smoothing.cancel && tool.breakControl) {
          onCommand(COMMAND_BREAK_CONTROL);
        }
      }
    }
  }

  writeln("");
  writeComment(getParameter("operation-comment", ""));

  if (getProperty("showNotes")) {
    writeSectionNotes();
  }

  // set wcs
  var wcsIsRequired = true;
  if (insertToolCall) {
    currentWorkOffset = undefined; // force work offset when changing tool
    wcsIsRequired = newWorkOffset || insertToolCall;
  }
  writeWCS(currentSection, wcsIsRequired);

  if (insertToolCall) {
    if (tool.manualToolChange) {
      error(localize("Manual tool change is not supported by this postprocessor."));
    }
    if (settings.workPlaneMethod.useTiltedWorkplane) {
      defineWorkPlane(currentSection, true);
    }
    // G100 tool call macro does handle retract, initial positioning XYZABC and starts the spindle
    state.retractedZ = true;
    writeToolCall(tool, insertToolCall);
    formatWords(gPlaneModal.format(17), gAbsIncModal.format(90), gFeedModeModal.format(94)); // re-apply modal format
  } else {
    defineWorkPlane(currentSection, true);
    startSpindle(tool, insertToolCall);
  }
  // write parametric feedrate table
  if (typeof initializeParametricFeeds == "function") {
    initializeParametricFeeds(insertToolCall);
  }
  writeBlock(gPlaneModal.format(17), gAbsIncModal.format(90), gFeedModeModal.format(94));

  onCommand(COMMAND_START_CHIP_TRANSPORT);

  forceAny();

  if (!isProbeOperation()) {
    setProbeAngle(); // output probe angle rotations if required
  }

  setCoolant(tool.coolant); // writes the required coolant codes
  // add dwell for through coolant if needed
  if (tool.coolant == COOLANT_THROUGH_TOOL || tool.coolant == COOLANT_AIR_THROUGH_TOOL || tool.coolant == COOLANT_FLOOD_THROUGH_TOOL) {
    if (isFirstSection()) {
      onDwell(1);
    } else {
      var lastCoolant = getPreviousSection().getTool().coolant;
      if (!(lastCoolant == COOLANT_THROUGH_TOOL || lastCoolant == COOLANT_AIR_THROUGH_TOOL || lastCoolant == COOLANT_FLOOD_THROUGH_TOOL)) {
        onDwell(1);
      }
    }
  }

  setSmoothing(smoothing.isAllowed);

  if (getProperty("washdownCoolant") == "always") {
    writeBlock(washdownModal.format(tool.type == TOOL_PROBE ? washdownCoolant.off : washdownCoolant.on));
  }

  // prepositioning
  var initialPosition = getFramePosition(currentSection.getInitialPosition());
  if (!insertToolCall) { // G100 tool call macro does handle initial positioning
    var isRequired = state.retractedZ || !state.lengthCompensationActive || (!isFirstSection() && getPreviousSection().isMultiAxis());
    if (currentSection.isMultiAxis() || (currentSection.isOptimizedForMachine() && isTCPSupportedByOperation(currentSection))) {
      onCommand(COMMAND_LOAD_TOOL);
      forceAny();
    } else {
      writeInitialPositioning(initialPosition, isRequired);
    }
  }

  // output the Machining Load Monitor code
  setMachineLoadMonitor(true, insertToolCall);

  if (isProbeOperation()) {
    validate(probeVariables.probeAngleMethod != "G54.4", "You cannot probe while workpiece setting error compensation G54.4 is enabled.");
    if (!settings.probing.probeOn) {
      if (getProperty("probingType") == "Renishaw") {
        writeBlock(settings.probing.macroCall, "P" + 8832); // spin the probe on
      } else {
        writeBlock(gFormat.format(65), "P" + 8703, "A1", "M1", "X[#5001]"); // zero move to turn on probe
      }
      settings.probing.probeOn = true;
    }
    inspectionCreateResultsFileHeader();
  }
  if (typeof inspectionProcessSectionStart == "function") {
    inspectionProcessSectionStart();
  }
}

function setMachineLoadMonitor(enable, insertToolCall) {
  if (getProperty("useMachiningLoadMonitor") == "-1") {
    return;
  }
  var loadMonitorCode;
  if (enable && tool.type != TOOL_PROBE) { // enable machine load monitoring
    if (insertToolCall || forceSpindleSpeed || isSpindleSpeedDifferent()) {
      machineLoadMonitorOutput.reset();
    }
    loadMonitorCode = machineLoadMonitorOutput.format(parseInt(getProperty("useMachiningLoadMonitor"), 10));
  } else { // disable machine load monitoring
    loadMonitorCode = machineLoadMonitorOutput.format(340);
  }
  if (loadMonitorCode) {
    writeBlock(loadMonitorCode, formatComment("MACHINING LOAD MONITOR " + (machineLoadMonitorOutput.getCurrent() == 340 ? "OFF" : "ON")));
  }
}

function onDwell(seconds) {
  var maxValue = 99999.999;
  if (seconds > maxValue) {
    warning(subst(localize("Dwelling time of '%1' exceeds the maximum value of '%2' in operation '%3'"), seconds, maxValue, getParameter("operation-comment", "")));
  }
  seconds = clamp(1, seconds, 99999999);
  writeBlock(gFormat.format(4), "P" + secFormat.format(seconds));
}

function onSpindleSpeed(spindleSpeed) {
  writeBlock(sOutput.format(spindleSpeed));
}

function getTapWithdrawSpeed(spindleSpeed) {
  var withdrawSpeed = Math.min(spindleSpeed * 2, 6000);
  return Math.round(withdrawSpeed / 2) * 2; // Brother expects an even L value
}

function onCycle() {
  writeBlock(gPlaneModal.format(17));
}

function getCommonCycle(x, y, z, r) {
  forceXYZ(); // force xyz on first drill hole of any cycle
  if ((currentSection.getPolarMode && currentSection.getPolarMode() != POLAR_MODE_OFF) && currentSection.isMultiAxis()) {
    var polarPosition = getPolarPosition(x, y, z);
    return [xOutput.format(polarPosition.first.x), yOutput.format(polarPosition.first.y), zOutput.format(polarPosition.first.z),
      aOutput.format(polarPosition.second.x), bOutput.format(polarPosition.second.y), cOutput.format(polarPosition.second.z),
      "R" + xyzFormat.format(r)];
  } else {
    return [xOutput.format(x), yOutput.format(y), zOutput.format(z), "R" + xyzFormat.format(r)];
  }
}

/** Convert approach to sign. */
function approach(value) {
  validate((value == "positive") || (value == "negative"), "Invalid approach.");
  return (value == "positive") ? 1 : -1;
}

function protectedProbeMove(_cycle, x, y, z) {
  var _x = xOutput.format(x);
  var _y = yOutput.format(y);
  var _z = zOutput.format(z);
  var cycleFeedrate = _cycle ? _cycle.feedrate : highFeedrate;
  var _code = getProperty("probingType") == "Renishaw" ? 8810 : 8703;
  var _probeParams = getProperty("probingType") == "Renishaw" ? "" : "A1 M3";
  if (_z && z >= getCurrentPosition().z) {
    writeBlock(gFormat.format(65), "P" + _code, _probeParams, _z, getFeed(highFeedrate)); // protected positioning move
  }
  if (_x || _y) {
    writeBlock(gFormat.format(65), "P" + _code, _probeParams, _x, _y, getFeed(cycleFeedrate)); // protected positioning move
  }
  if (_z && z < getCurrentPosition().z) {
    writeBlock(gFormat.format(65), "P" + _code, _probeParams, _z, getFeed(cycleFeedrate)); // protected positioning move
  }
}

function onCyclePoint(x, y, z) {
  if (isInspectionOperation()) {
    if (typeof inspectionCycleInspect == "function") {
      inspectionCycleInspect(cycle, x, y, z);
      return;
    } else {
      cycleNotSupported();
    }
  } else if (isProbeOperation()) {
    writeProbeCycle(cycle, x, y, z);
  } else {
    writeDrillCycle(cycle, x, y, z);
  }
}

function writeDrillCycle(cycle, x, y, z) {
  if (!isSameDirection(machineConfiguration.getSpindleAxis(), getForwardDirection(currentSection))) {
    expandCyclePoint(x, y, z);
    return;
  }

  if (isFirstCyclePoint() || isProbeOperation()) {
    if (!isProbeOperation()) {
      // return to initial Z which is clearance plane and set absolute mode
      repositionToCycleClearance(cycle, x, y, z);
    }

    writeBlock(gFeedModeModal.format(94));
    var F = cycle.feedrate;
    var P = !cycle.dwell ? 0 : clamp(1, cycle.dwell, 99999999); // in seconds

    // tapping variables
    var threadPitch = tool.threadPitch;
    var threadsPerInch = 1.0 / threadPitch;

    switch (cycleType) {
    case "drilling":
      writeBlock(
        gRetractModal.format(98), gCycleModal.format(81),
        getCommonCycle(x, y, z, cycle.retract),
        cyclefeedOutput.format(F)
      );
      break;
    case "counter-boring":
      if (P > 0) {
        writeBlock(
          gRetractModal.format(98), gCycleModal.format(82),
          getCommonCycle(x, y, z, cycle.retract),
          "P" + secFormat.format(P),
          cyclefeedOutput.format(F)
        );
      } else {
        writeBlock(
          gRetractModal.format(98), gCycleModal.format(81),
          getCommonCycle(x, y, cycle.bottom, cycle.retract),
          cyclefeedOutput.format(F)
        );
      }
      break;
    case "chip-breaking":
      if ((cycle.accumulatedDepth < cycle.depth) || (P > 0)) {
        expandCyclePoint(x, y, z);
      } else {
        writeBlock(
          gRetractModal.format(98), gCycleModal.format(73),
          getCommonCycle(x, y, cycle.bottom, cycle.retract),
          "Q" + xyzFormat.format(cycle.incrementalDepth),
          cyclefeedOutput.format(F)
        );
      }
      break;
    case "deep-drilling":
      if (P > 0) {
        expandCyclePoint(x, y, z);
      } else {
        writeBlock(
          gRetractModal.format(98), gCycleModal.format(83),
          getCommonCycle(x, y, cycle.bottom, cycle.retract),
          "Q" + xyzFormat.format(cycle.incrementalDepth),
          // conditional(P > 0, "P" + secFormat.format(P)),
          cyclefeedOutput.format(F)
        );
      }
      break;
    case "tapping":
      if (!F) {
        F = tool.getTappingFeedrate();
      }
      if (getProperty("usePitchForTapping")) {
        writeBlock(
          gRetractModal.format(98), gCycleModal.format((tool.type == TOOL_TAP_LEFT_HAND) ? 78 : 77),
          getCommonCycle(x, y, cycle.bottom, cycle.retract),
          unit == IN ? "J" + xyzFormat.format(threadsPerInch) : "",
          unit == MM ? "I" + xyzFormat.format(threadPitch) : "",
          sOutput.format(spindleSpeed),
          getProperty("doubleTapWithdrawSpeed") ? "L" + getTapWithdrawSpeed(spindleSpeed) : ""
        );
      } else {
        writeBlock(
          gRetractModal.format(98), gCycleModal.format((tool.type == TOOL_TAP_LEFT_HAND) ? 74 : 84),
          getCommonCycle(x, y, cycle.bottom, cycle.retract),
          "P" + secFormat.format(P),
          sOutput.format(spindleSpeed),
          cyclefeedOutput.format(F)
        );
      }
      break;
    case "left-tapping":
      if (!F) {
        F = tool.getTappingFeedrate();
      }
      if (getProperty("usePitchForTapping")) {
        writeBlock(
          gRetractModal.format(98), gCycleModal.format(78),
          getCommonCycle(x, y, cycle.bottom, cycle.retract),
          unit == IN ? "J" + xyzFormat.format(threadsPerInch) : "",
          unit == MM ? "I" + xyzFormat.format(threadPitch) : "",
          sOutput.format(spindleSpeed),
          getProperty("doubleTapWithdrawSpeed") ? "L" + getTapWithdrawSpeed(spindleSpeed) : ""
        );
      } else {
        writeBlock(
          gRetractModal.format(98), gCycleModal.format(74),
          getCommonCycle(x, y, z, cycle.retract),
          "P" + secFormat.format(P),
          sOutput.format(spindleSpeed),
          cyclefeedOutput.format(F)
        );
      }
      break;
    case "right-tapping":
      if (!F) {
        F = tool.getTappingFeedrate();
      }
      if (getProperty("usePitchForTapping")) {
        writeBlock(
          gRetractModal.format(98), gCycleModal.format(77),
          getCommonCycle(x, y, cycle.bottom, cycle.retract),
          unit == IN ? "J" + xyzFormat.format(threadsPerInch) : "",
          unit == MM ? "I" + xyzFormat.format(threadPitch) : "",
          sOutput.format(spindleSpeed),
          getProperty("doubleTapWithdrawSpeed") ? "L" + getTapWithdrawSpeed(spindleSpeed) : ""
        );
      } else {
        writeBlock(
          gRetractModal.format(98), gCycleModal.format(84),
          getCommonCycle(x, y, z, cycle.retract),
          "P" + secFormat.format(P),
          sOutput.format(spindleSpeed),
          cyclefeedOutput.format(F)
        );
      }
      break;
    case "tapping-with-chip-breaking":
    case "left-tapping-with-chip-breaking":
    case "right-tapping-with-chip-breaking":
      if (!F) {
        F = tool.getTappingFeedrate();
      }
      if (getProperty("usePitchForTapping")) {
        writeBlock(
          gRetractModal.format(98), gCycleModal.format((tool.type == TOOL_TAP_LEFT_HAND) ? 278 : 277),
          getCommonCycle(x, y, cycle.bottom, cycle.retract),
          "Q" + xyzFormat.format(cycle.incrementalDepth),
          unit == IN ? "J" + xyzFormat.format(threadsPerInch) : "",
          unit == MM ? "I" + xyzFormat.format(threadPitch) : "",
          sOutput.format(spindleSpeed),
          getProperty("doubleTapWithdrawSpeed") ? "L" + getTapWithdrawSpeed(spindleSpeed) : ""
        );
      } else { // G84/G74 does not support chip breaking
        error(localize("Tapping with chip breaking is not supported by the G74/G84 cycle."));
      }
      break;
    case "fine-boring":
      writeBlock(
        gRetractModal.format(98), gCycleModal.format(76),
        getCommonCycle(x, y, z, cycle.retract),
        "P" + secFormat.format(P), // not optional
        "Q" + xyzFormat.format(cycle.shift),
        feedOutput.format(F)
      );
      break;
    case "back-boring":
      var dx = (gPlaneModal.getCurrent() == 19) ? cycle.backBoreDistance : 0;
      var dy = (gPlaneModal.getCurrent() == 18) ? cycle.backBoreDistance : 0;
      var dz = (gPlaneModal.getCurrent() == 17) ? cycle.backBoreDistance : 0;
      writeBlock(
        gRetractModal.format(98), gCycleModal.format(87),
        getCommonCycle(x, y, z + dz, cycle.bottom), // RGT E1003: Autodesk 44242 back-bore fix
        "Q" + xyzFormat.format(cycle.shift),
        "P" + secFormat.format(P), // not optional
        cyclefeedOutput.format(F)
      );
      break;
    case "reaming":
      if (feedFormat.getResultingValue(cycle.feedrate) != feedFormat.getResultingValue(cycle.retractFeedrate)) {
        expandCyclePoint(x, y, z);
        break;
      }
      if (P > 0) {
        writeBlock(
          gRetractModal.format(98), gCycleModal.format(89),
          getCommonCycle(x, y, z, cycle.retract),
          "P" + secFormat.format(P),
          cyclefeedOutput.format(F)
        );
      } else {
        writeBlock(
          gRetractModal.format(98), gCycleModal.format(85),
          getCommonCycle(x, y, z, cycle.retract),
          cyclefeedOutput.format(F)
        );
      }
      break;
    case "stop-boring":
      if (P > 0) {
        expandCyclePoint(x, y, z);
      } else {
        writeBlock(
          gRetractModal.format(98), gCycleModal.format(86),
          getCommonCycle(x, y, z, cycle.retract),
          cyclefeedOutput.format(F)
        );
      }
      break;
    case "manual-boring":
      writeBlock(
        gRetractModal.format(98), gCycleModal.format(88),
        getCommonCycle(x, y, z, cycle.retract),
        "P" + secFormat.format(P), // not optional
        cyclefeedOutput.format(F)
      );
      break;
    case "boring":
      if (feedFormat.getResultingValue(cycle.feedrate) != feedFormat.getResultingValue(cycle.retractFeedrate)) {
        expandCyclePoint(x, y, z);
        break;
      }
      if (P > 0) {
        writeBlock(
          gRetractModal.format(98), gCycleModal.format(89),
          getCommonCycle(x, y, z, cycle.retract),
          "P" + secFormat.format(P), // not optional
          cyclefeedOutput.format(F)
        );
      } else {
        writeBlock(
          gRetractModal.format(98), gCycleModal.format(85),
          getCommonCycle(x, y, z, cycle.retract),
          cyclefeedOutput.format(F)
        );
      }
      break;
    default:
      expandCyclePoint(x, y, z);
    }
  } else {
    if (cycleExpanded) {
      expandCyclePoint(x, y, z);
    } else {
      if (!xyzFormat.areDifferent(x, xOutput.getCurrent()) && !xyzFormat.areDifferent(y, yOutput.getCurrent())) {
        xOutput.reset(); // at least one axis is required
      }
      if ((currentSection.getPolarMode && currentSection.getPolarMode() != POLAR_MODE_OFF) && currentSection.isMultiAxis()) {
        var polarPosition = getPolarPosition(x, y, z);
        setCurrentPositionAndDirection(polarPosition);
        writeBlock(xOutput.format(polarPosition.first.x), yOutput.format(polarPosition.first.y),
          aOutput.format(polarPosition.second.x), bOutput.format(polarPosition.second.y), cOutput.format(polarPosition.second.z));
      } else {
        writeBlock(xOutput.format(x), yOutput.format(y));
      }
    }
  }
}

function writeProbeCycle(cycle, x, y, z) {
  if (!isSameDirection(currentSection.workPlane.forward, new Vector(0, 0, 1))) {
    if (!settings.probing.allowIndexingWCSProbing && currentSection.strategy == "probe") {
      error(localize("Updating WCS / work offset using probing is only supported by the CNC in the WCS frame (no tilted workplane indexing)."));
    }
  }
  var isMirrored = currentSection.getInternalPatternId && currentSection.getInternalPatternId() != currentSection.getPatternId();
  validate(!isMirrored, "Mirror pattern is not supported for Probing toolpaths.");
  if (currentSection.isPatterned && currentSection.isPatterned()) {
    // probe cycles that cannot be used with patterns
    var unsupportedCycleTypes = ["probing-x", "probing-y", "probing-xy-inner-corner", "probing-xy-outer-corner", "probing-x-plane-angle", "probing-y-plane-angle"];
    if (unsupportedCycleTypes.indexOf(cycleType) > -1 && (!Matrix.diff(new Matrix(), currentSection.workPlane).isZero())) {
      error(subst("Rotary type patterns are not supported for the Probing cycle type '%1'.", cycleType));
    }
  }
  if (printProbeResults()) {
    writeProbingToolpathInformation(z - cycle.depth + tool.diameter / 2);
    inspectionWriteCADTransform();
    inspectionWriteWorkplaneTransform();
    if (typeof inspectionWriteVariables == "function") {
      inspectionVariables.pointNumber += 1;
    }
  }

  if (getProperty("probingType") == "Blum") {
    writeProbeCycleBlum(cycle, x, y, z);
    return;
  }

  protectedProbeMove(cycle, x, y, z);
  switch (cycleType) {
  case "probing-x":
    protectedProbeMove(cycle, x, y, z - cycle.depth);
    writeBlock(
      gFormat.format(65), "P" + (getProperty("probingType") == "Renishaw" ? 8811 : 8700),
      conditional(getProperty("probingType") == "Blum", "A1"),
      "X" + xyzFormat.format(x + approach(cycle.approach1) * (cycle.probeClearance + tool.diameter / 2)),
      "Q" + xyzFormat.format(cycle.probeOvertravel),
      getProbingArguments(cycle, true)
    );
    break;
  case "probing-y":
    protectedProbeMove(cycle, x, y, z - cycle.depth);
    writeBlock(
      gFormat.format(65), "P" + (getProperty("probingType") == "Renishaw" ? 8811 : 8700),
      conditional(getProperty("probingType") == "Blum", "A1"),
      "Y" + xyzFormat.format(y + approach(cycle.approach1) * (cycle.probeClearance + tool.diameter / 2)),
      "Q" + xyzFormat.format(cycle.probeOvertravel),
      getProbingArguments(cycle, true)
    );
    break;
  case "probing-z":
    protectedProbeMove(cycle, x, y, Math.min(z - cycle.depth + cycle.probeClearance, cycle.retract));
    writeBlock(
      gFormat.format(65), "P" + (getProperty("probingType") == "Renishaw" ? 8811 : 8700),
      conditional(getProperty("probingType") == "Blum", "A1"),
      "Z" + xyzFormat.format(z - cycle.depth),
      "Q" + xyzFormat.format(cycle.probeOvertravel),
      getProbingArguments(cycle, true)
    );
    break;
  case "probing-x-wall":
    protectedProbeMove(cycle, x, y, z);
    if (getProperty("probingType") == "Renishaw") {
      writeBlock(
        gFormat.format(65), "P" + 8812,
        "X" + xyzFormat.format(cycle.width1),
        "Z" + xyzFormat.format(z - cycle.depth),
        "Q" + xyzFormat.format(cycle.probeOvertravel),
        "R" + xyzFormat.format(cycle.probeClearance),
        getProbingArguments(cycle, true)
      );
    } else {
      writeBlock(
        gFormat.format(65), "P" + 8700,
        "A1",
        "S" + xyzFormat.format(cycle.width1),
        "X1",
        "Z" + xyzFormat.format(z - cycle.depth),
        "Q" + xyzFormat.format(cycle.probeOvertravel),
        "R" + xyzFormat.format(cycle.probeClearance),
        getProbingArguments(cycle, true)
      );
    }
    break;
  case "probing-y-wall":
    protectedProbeMove(cycle, x, y, z);
    if (getProperty("probingType") == "Renishaw") {
      writeBlock(
        gFormat.format(65), "P" + 8812,
        "Y" + xyzFormat.format(cycle.width1),
        "Z" + xyzFormat.format(z - cycle.depth),
        "Q" + xyzFormat.format(cycle.probeOvertravel),
        "R" + xyzFormat.format(cycle.probeClearance),
        getProbingArguments(cycle, true)
      );
    } else {
      writeBlock(
        gFormat.format(65), "P" + 8700,
        "A1",
        "S" + xyzFormat.format(cycle.width1),
        "Z" + xyzFormat.format(z - cycle.depth),
        "Y1",
        "Q" + xyzFormat.format(cycle.probeOvertravel),
        "R" + xyzFormat.format(cycle.probeClearance),
        getProbingArguments(cycle, true)
      );
    }
    break;
  case "probing-x-channel":
    protectedProbeMove(cycle, x, y, z - cycle.depth);
    if (getProperty("probingType") == "Renishaw") {
      writeBlock(
        gFormat.format(65), "P" + 8812,
        "X" + xyzFormat.format(cycle.width1),
        "Q" + xyzFormat.format(cycle.probeOvertravel),
        // not required "R" + xyzFormat.format(cycle.probeClearance),
        getProbingArguments(cycle, true)
      );
    } else {
      writeBlock(
        gFormat.format(65), "P" + 8700,
        "A1",
        "S" + xyzFormat.format(cycle.width1),
        "X1",
        "Q" + xyzFormat.format(cycle.probeOvertravel),
        getProbingArguments(cycle, true)
      );
    }
    break;
  case "probing-x-channel-with-island":
    protectedProbeMove(cycle, x, y, z);
    if (getProperty("probingType") == "Renishaw") {
      writeBlock(
        gFormat.format(65), "P" + 8812,
        "X" + xyzFormat.format(cycle.width1),
        "Z" + xyzFormat.format(z - cycle.depth),
        "Q" + xyzFormat.format(cycle.probeOvertravel),
        "R" + xyzFormat.format(-cycle.probeClearance),
        getProbingArguments(cycle, true)
      );
    } else {
      writeBlock(
        gFormat.format(65), "P" + 8700,
        "A1",
        "R" + xyzFormat.format(-cycle.probeClearance),
        "S" + xyzFormat.format(cycle.width1),
        "Z" + xyzFormat.format(z - cycle.depth),
        "X1",
        "Q" + xyzFormat.format(cycle.probeOvertravel),
        getProbingArguments(cycle, true)
      );
    }
    break;
  case "probing-y-channel":
    protectedProbeMove(cycle, x, y, z - cycle.depth);
    if (getProperty("probingType") == "Renishaw") {
      writeBlock(
        gFormat.format(65), "P" + 8812,
        "Y" + xyzFormat.format(cycle.width1),
        "Q" + xyzFormat.format(cycle.probeOvertravel),
        // not required "R" + xyzFormat.format(cycle.probeClearance),
        getProbingArguments(cycle, true)
      );
    } else {
      writeBlock(
        gFormat.format(65), "P" + 8700,
        "A1",
        "S" + xyzFormat.format(cycle.width1),
        "Y1",
        "Q" + xyzFormat.format(cycle.probeOvertravel),
        getProbingArguments(cycle, true)
      );
    }
    break;
  case "probing-y-channel-with-island":
    protectedProbeMove(cycle, x, y, z);
    if (getProperty("probingType") == "Renishaw") {
      writeBlock(
        gFormat.format(65), "P" + 8812,
        "Y" + xyzFormat.format(cycle.width1),
        "Z" + xyzFormat.format(z - cycle.depth),
        "Q" + xyzFormat.format(cycle.probeOvertravel),
        "R" + xyzFormat.format(-cycle.probeClearance),
        getProbingArguments(cycle, true)
      );
    } else {
      writeBlock(
        gFormat.format(65), "P" + 8700,
        "A1",
        "R" + xyzFormat.format(-cycle.probeClearance),
        "S" + xyzFormat.format(cycle.width1),
        "Z" + xyzFormat.format(z - cycle.depth),
        "Y1",
        "Q" + xyzFormat.format(cycle.probeOvertravel),
        getProbingArguments(cycle, true)
      );
    }
    break;
  case "probing-xy-circular-boss":
    protectedProbeMove(cycle, x, y, z);
    if (getProperty("probingType") == "Renishaw") {
      writeBlock(
        gFormat.format(65), "P" + 8814,
        "D" + xyzFormat.format(cycle.width1),
        "Z" + xyzFormat.format(z - cycle.depth),
        "Q" + xyzFormat.format(cycle.probeOvertravel),
        "R" + xyzFormat.format(cycle.probeClearance),
        getProbingArguments(cycle, true)
      );
    } else {
      writeBlock(
        gFormat.format(65), "P" + 8700,
        "A1",
        "S" + xyzFormat.format(cycle.width1),
        "Z" + xyzFormat.format(z - cycle.depth),
        "Q" + xyzFormat.format(cycle.probeOvertravel),
        "R" + xyzFormat.format(cycle.probeClearance),
        getProbingArguments(cycle, true)
      );
    }
    break;
  case "probing-xy-circular-partial-boss":
    protectedProbeMove(cycle, x, y, z);
    if (getProperty("probingType") == "Renishaw") {
      writeBlock(
        gFormat.format(65), "P" + 8823,
        "A" + xyzFormat.format(cycle.partialCircleAngleA),
        "B" + xyzFormat.format(cycle.partialCircleAngleB),
        "C" + xyzFormat.format(cycle.partialCircleAngleC),
        "D" + xyzFormat.format(cycle.width1),
        "Z" + xyzFormat.format(z - cycle.depth),
        "Q" + xyzFormat.format(cycle.probeOvertravel),
        "R" + xyzFormat.format(cycle.probeClearance),
        getProbingArguments(cycle, true)
      );
    } else {
      error(localize("XY circular partial boss probing is not supported."));
    }
    break;
  case "probing-xy-circular-hole":
    protectedProbeMove(cycle, x, y, z - cycle.depth);
    if (getProperty("probingType") == "Renishaw") {
      writeBlock(
        gFormat.format(65), "P" + 8814,
        "D" + xyzFormat.format(cycle.width1),
        "Q" + xyzFormat.format(cycle.probeOvertravel),
        // not required "R" + xyzFormat.format(cycle.probeClearance),
        getProbingArguments(cycle, true)
      );
    } else {
      writeBlock(
        gFormat.format(65), "P" + 8700,
        "A1",
        "S" + xyzFormat.format(cycle.width1),
        "Q" + xyzFormat.format(cycle.probeOvertravel),
        getProbingArguments(cycle, true)
      );
    }
    break;
  case "probing-xy-circular-partial-hole":
    protectedProbeMove(cycle, x, y, z - cycle.depth);
    if (getProperty("probingType") == "Renishaw") {
      writeBlock(
        gFormat.format(65), "P" + 8823,
        "A" + xyzFormat.format(cycle.partialCircleAngleA),
        "B" + xyzFormat.format(cycle.partialCircleAngleB),
        "C" + xyzFormat.format(cycle.partialCircleAngleC),
        "D" + xyzFormat.format(cycle.width1),
        "Q" + xyzFormat.format(cycle.probeOvertravel),
        getProbingArguments(cycle, true)
      );
    } else {
      error(localize("XY circular partial hole probing is not supported."));
    }
    break;
  case "probing-xy-circular-hole-with-island":
    protectedProbeMove(cycle, x, y, z);
    if (getProperty("probingType") == "Renishaw") {
      writeBlock(
        gFormat.format(65), "P" + 8814,
        "Z" + xyzFormat.format(z - cycle.depth),
        "D" + xyzFormat.format(cycle.width1),
        "Q" + xyzFormat.format(cycle.probeOvertravel),
        "R" + xyzFormat.format(-cycle.probeClearance),
        getProbingArguments(cycle, true)
      );
    } else {
      writeBlock(
        gFormat.format(65), "P" + 8700,
        "A1",
        "R" + xyzFormat.format(-cycle.probeClearance),
        "S" + xyzFormat.format(cycle.width1),
        "Q" + xyzFormat.format(cycle.probeOvertravel),
        "Z" + xyzFormat.format(z - cycle.depth),
        getProbingArguments(cycle, true)
      );
    }
    break;
  case "probing-xy-circular-partial-hole-with-island":
    protectedProbeMove(cycle, x, y, z);
    if (getProperty("probingType") == "Renishaw") {
      writeBlock(
        gFormat.format(65), "P" + 8823,
        "Z" + xyzFormat.format(z - cycle.depth),
        "A" + xyzFormat.format(cycle.partialCircleAngleA),
        "B" + xyzFormat.format(cycle.partialCircleAngleB),
        "C" + xyzFormat.format(cycle.partialCircleAngleC),
        "D" + xyzFormat.format(cycle.width1),
        "Q" + xyzFormat.format(cycle.probeOvertravel),
        "R" + xyzFormat.format(-cycle.probeClearance),
        getProbingArguments(cycle, true)
      );
    } else {
      error(localize("XY circular partial hole with island probing is not supported."));
    }
    break;
  case "probing-xy-rectangular-hole":
    protectedProbeMove(cycle, x, y, z - cycle.depth);
    if (getProperty("probingType") == "Renishaw") {
      writeBlock(
        gFormat.format(65), "P" + 8812,
        "X" + xyzFormat.format(cycle.width1),
        "Q" + xyzFormat.format(cycle.probeOvertravel),
        // not required "R" + xyzFormat.format(-cycle.probeClearance),
        getProbingArguments(cycle, true)
      );
      writeBlock(
        gFormat.format(65), "P" + 8812,
        "Y" + xyzFormat.format(cycle.width2),
        "Q" + xyzFormat.format(cycle.probeOvertravel),
        // not required "R" + xyzFormat.format(-cycle.probeClearance),
        getProbingArguments(cycle, true)
      );
    } else {
      error(localize("XY rectangular hole probing is not supported."));
    }
    break;
  case "probing-xy-rectangular-boss":
    protectedProbeMove(cycle, x, y, z);
    if (getProperty("probingType") == "Renishaw") {
      writeBlock(
        gFormat.format(65), "P" + 8812,
        "Z" + xyzFormat.format(z - cycle.depth),
        "X" + xyzFormat.format(cycle.width1),
        "R" + xyzFormat.format(cycle.probeClearance),
        "Q" + xyzFormat.format(cycle.probeOvertravel),
        getProbingArguments(cycle, true)
      );
      writeBlock(
        gFormat.format(65), "P" + 8812,
        "Z" + xyzFormat.format(z - cycle.depth),
        "Y" + xyzFormat.format(cycle.width2),
        "R" + xyzFormat.format(cycle.probeClearance),
        "Q" + xyzFormat.format(cycle.probeOvertravel),
        getProbingArguments(cycle, true)
      );
    } else {
      zOutput.reset();
      writeBlock(
        gFormat.format(65), "P" + 8700,
        "A1",
        "S" + xyzFormat.format(cycle.width1),
        "X1",
        "Z" + xyzFormat.format(z - cycle.depth),
        "Q" + xyzFormat.format(cycle.probeOvertravel),
        "R" + xyzFormat.format(cycle.probeClearance),
        getProbingArguments(cycle, true)
      );
      zOutput.reset();
      writeBlock(
        gFormat.format(65), "P" + 8700,
        "A1",
        "S" + xyzFormat.format(cycle.width2),
        "Y1",
        "Z" + xyzFormat.format(z - cycle.depth),
        "Q" + xyzFormat.format(cycle.probeOvertravel),
        "R" + xyzFormat.format(cycle.probeClearance),
        getProbingArguments(cycle, true)
      );
    }
    break;
  case "probing-xy-rectangular-hole-with-island":
    protectedProbeMove(cycle, x, y, z);
    if (getProperty("probingType") == "Renishaw") {
      writeBlock(
        gFormat.format(65), "P" + 8812,
        "Z" + xyzFormat.format(z - cycle.depth),
        "X" + xyzFormat.format(cycle.width1),
        "Q" + xyzFormat.format(cycle.probeOvertravel),
        "R" + xyzFormat.format(-cycle.probeClearance),
        getProbingArguments(cycle, true)
      );
      writeBlock(
        gFormat.format(65), "P" + 8812,
        "Z" + xyzFormat.format(z - cycle.depth),
        "Y" + xyzFormat.format(cycle.width2),
        "Q" + xyzFormat.format(cycle.probeOvertravel),
        "R" + xyzFormat.format(-cycle.probeClearance),
        getProbingArguments(cycle, true)
      );
    } else {
      error(localize("XY rectangular hole with island probing is not supported."));
    }
    break;
  case "probing-xy-inner-corner":
    if (getProperty("probingType") == "Renishaw") {
      var cornerX = x + approach(cycle.approach1) * (cycle.probeClearance + tool.diameter / 2);
      var cornerY = y + approach(cycle.approach2) * (cycle.probeClearance + tool.diameter / 2);
      var cornerI = 0;
      var cornerJ = 0;
      if (cycle.probeSpacing !== undefined) {
        cornerI = cycle.probeSpacing;
        cornerJ = cycle.probeSpacing;
      }
      if ((cornerI != 0) && (cornerJ != 0)) {
        if (currentSection.strategy == "probe") {
          setProbeAngleMethod();
        }
      }
      protectedProbeMove(cycle, x, y, z - cycle.depth);
      writeBlock(
        gFormat.format(65), "P" + 8815, xOutput.format(cornerX), yOutput.format(cornerY),
        cornerI != 0 ? "I" + xyzFormat.format(cornerI) : "",
        cornerJ != 0 ? "J" + xyzFormat.format(cornerJ) : "",
        "Q" + xyzFormat.format(cycle.probeOvertravel),
        getProbingArguments(cycle, true)
      );
    } else {
      error(localize("XY inner corner probing is not supported."));
    }
    break;
  case "probing-xy-outer-corner":
    var cornerX = x + approach(cycle.approach1) * (cycle.probeClearance + tool.diameter / 2);
    var cornerY = y + approach(cycle.approach2) * (cycle.probeClearance + tool.diameter / 2);
    var cornerI = 0;
    var cornerJ = 0;
    if (cycle.probeSpacing !== undefined) {
      cornerI = cycle.probeSpacing;
      cornerJ = cycle.probeSpacing;
    }
    if ((cornerI != 0) && (cornerJ != 0)) {
      if (currentSection.strategy == "probe") {
        setProbeAngleMethod();
      }
    }
    protectedProbeMove(cycle, x, y, z - cycle.depth);
    if (getProperty("probingType") == "Renishaw") {
      writeBlock(
        gFormat.format(65), "P" + 8816, xOutput.format(cornerX), yOutput.format(cornerY),
        cornerI != 0 ? "I" + xyzFormat.format(cornerI) : "",
        cornerJ != 0 ? "J" + xyzFormat.format(cornerJ) : "",
        "Q" + xyzFormat.format(cycle.probeOvertravel),
        getProbingArguments(cycle, true)
      );
    } else {
      writeBlock(
        gFormat.format(65), "P" + 8700,
        "A1",
        xOutput.format(cornerX),
        yOutput.format(cornerY),
        "Q" + xyzFormat.format(cycle.probeOvertravel),
        getProbingArguments(cycle, true)
      );
    }
    break;
  case "probing-x-plane-angle":
    protectedProbeMove(cycle, x, y, z - cycle.depth);
    if (getProperty("probingType") == "Renishaw") {
      writeBlock(
        gFormat.format(65), "P" + 8843,
        "X" + xyzFormat.format(x + approach(cycle.approach1) * (cycle.probeClearance + tool.diameter / 2)),
        "D" + xyzFormat.format(cycle.probeSpacing),
        "Q" + xyzFormat.format(cycle.probeOvertravel),
        "A" + xyzFormat.format(cycle.nominalAngle != undefined ? cycle.nominalAngle : 90),
        getProbingArguments(cycle, false)
      );
      if (currentSection.strategy == "probe") {
        setProbeAngleMethod();
        probeVariables.compensationXY = "X" + xyzFormat.format(0) + " Y" + xyzFormat.format(0);
      }
    } else {
      error(localize("X angle probing is not supported."));
    }
    break;
  case "probing-y-plane-angle":
    protectedProbeMove(cycle, x, y, z - cycle.depth);
    if (getProperty("probingType") == "Renishaw") {
      writeBlock(
        gFormat.format(65), "P" + 8843,
        "Y" + xyzFormat.format(y + approach(cycle.approach1) * (cycle.probeClearance + tool.diameter / 2)),
        "D" + xyzFormat.format(cycle.probeSpacing),
        "Q" + xyzFormat.format(cycle.probeOvertravel),
        "A" + xyzFormat.format(cycle.nominalAngle != undefined ? cycle.nominalAngle : 0),
        getProbingArguments(cycle, false)
      );
      if (currentSection.strategy == "probe") {
        setProbeAngleMethod();
        probeVariables.compensationXY = "X" + xyzFormat.format(0) + " Y" + xyzFormat.format(0);
      }
    } else {
      error(localize("Y angle probing is not supported."));
    }
    break;
  case "probing-xy-pcd-hole":
    protectedProbeMove(cycle, x, y, z);
    if (getProperty("probingType") == "Renishaw") {
      writeBlock(
        gFormat.format(65), "P" + 8819,
        "A" + xyzFormat.format(cycle.pcdStartingAngle),
        "B" + xyzFormat.format(cycle.numberOfSubfeatures),
        "C" + xyzFormat.format(cycle.widthPCD),
        "D" + xyzFormat.format(cycle.widthFeature),
        "K" + xyzFormat.format(z - cycle.depth),
        "Q" + xyzFormat.format(cycle.probeOvertravel),
        getProbingArguments(cycle, false)
      );
      if (cycle.updateToolWear) {
        error(localize("Action -Update Tool Wear- is not supported with this cycle."));
      }
    } else {
      error(localize("XY PCD hole probing is not supported."));
    }
    break;
  case "probing-xy-pcd-boss":
    protectedProbeMove(cycle, x, y, z);
    if (getProperty("probingType") == "Renishaw") {
      writeBlock(
        gFormat.format(65), "P" + 8819,
        "A" + xyzFormat.format(cycle.pcdStartingAngle),
        "B" + xyzFormat.format(cycle.numberOfSubfeatures),
        "C" + xyzFormat.format(cycle.widthPCD),
        "D" + xyzFormat.format(cycle.widthFeature),
        "Z" + xyzFormat.format(z - cycle.depth),
        "Q" + xyzFormat.format(cycle.probeOvertravel),
        "R" + xyzFormat.format(cycle.probeClearance),
        getProbingArguments(cycle, false)
      );
      if (cycle.updateToolWear) {
        error(localize("Action -Update Tool Wear- is not supported with this cycle."));
      }
    } else {
      error(localize("XY PCD boss probing is not supported."));
    }
    break;
  default:
    cycleNotSupported();
  }
}

function writeProbeCycleBlum(cycle, x, y, z) {
  protectedProbeMove(cycle, x, y, z);
  switch (cycleType) {
  case "probing-x":
    var edgeCoord = x + approach(cycle.approach1) * (cycle.probeClearance + tool.diameter / 2);
    protectedProbeMove(cycle, x, y, z - cycle.depth);
    writeBlock(gFormat.format(65), "P8700", "A1", "M3", "I" + xyzFormat.format(edgeCoord), "X" + xyzFormat.format(edgeCoord), "Q" + xyzFormat.format(cycle.probeOvertravel), getProbingArguments(cycle, true));
    writeExtraBlumProbing(cycle);
    break;
  case "probing-y":
    var edgeCoord = y + approach(cycle.approach1) * (cycle.probeClearance + tool.diameter / 2);
    protectedProbeMove(cycle, x, y, z - cycle.depth);
    writeBlock(gFormat.format(65), "P8700", "A1", "M3", "J" + xyzFormat.format(edgeCoord), "Y" + xyzFormat.format(edgeCoord), "Q" + xyzFormat.format(cycle.probeOvertravel), getProbingArguments(cycle, true));
    writeExtraBlumProbing(cycle);
    break;
  case "probing-z":
    protectedProbeMove(cycle, x, y, Math.min(z - cycle.depth + cycle.probeClearance, cycle.retract));
    writeBlock(gFormat.format(65), "P8700", "A1", "M3", "K" + xyzFormat.format(z - cycle.depth), "Z" + xyzFormat.format(z - cycle.depth), "Q" + xyzFormat.format(cycle.probeOvertravel), getProbingArguments(cycle, true));
    writeExtraBlumProbing(cycle);
    break;
  case "probing-x-wall":
    protectedProbeMove(cycle, x, y, z);
    writeBlock(gFormat.format(65), "P8700", "A1", "M3", "I" + xyzFormat.format(x), "S" + xyzFormat.format(cycle.width1), "X1", "Z" + xyzFormat.format(z - cycle.depth + (tool.diameter / 2)), "Q" + xyzFormat.format(cycle.probeOvertravel), "R" + xyzFormat.format(cycle.probeClearance), getProbingArguments(cycle, true));
    writeExtraBlumProbing(cycle);
    break;
  case "probing-y-wall":
    protectedProbeMove(cycle, x, y, z);
    writeBlock(gFormat.format(65), "P8700", "A1", "M3", "J" + xyzFormat.format(y), "S" + xyzFormat.format(cycle.width1), "Z" + xyzFormat.format(z - cycle.depth + (tool.diameter / 2)), "Y1", "Q" + xyzFormat.format(cycle.probeOvertravel), "R" + xyzFormat.format(cycle.probeClearance), getProbingArguments(cycle, true));
    writeExtraBlumProbing(cycle);
    break;
  case "probing-x-channel":
    protectedProbeMove(cycle, x, y, z - cycle.depth);
    writeBlock(gFormat.format(65), "P8700", "A1", "M3", "I" + xyzFormat.format(x), "S" + xyzFormat.format(cycle.width1), "X1", "Q" + xyzFormat.format(cycle.probeOvertravel), getProbingArguments(cycle, true));
    writeExtraBlumProbing(cycle);
    break;
  case "probing-x-channel-with-island":
    protectedProbeMove(cycle, x, y, z);
    writeBlock(gFormat.format(65), "P8700", "A1", "M3", "I" + xyzFormat.format(x), "R" + xyzFormat.format(-cycle.probeClearance), "S" + xyzFormat.format(cycle.width1), "Z" + xyzFormat.format(z - cycle.depth + (tool.diameter / 2)), "X1", "Q" + xyzFormat.format(cycle.probeOvertravel), getProbingArguments(cycle, true));
    writeExtraBlumProbing(cycle);
    break;
  case "probing-y-channel":
    protectedProbeMove(cycle, x, y, z - cycle.depth);
    writeBlock(gFormat.format(65), "P8700", "A1", "M3", "J" + xyzFormat.format(y), "S" + xyzFormat.format(cycle.width1), "Y1", "Q" + xyzFormat.format(cycle.probeOvertravel), getProbingArguments(cycle, true));
    writeExtraBlumProbing(cycle);
    break;
  case "probing-y-channel-with-island":
    protectedProbeMove(cycle, x, y, z);
    writeBlock(gFormat.format(65), "P8700", "A1", "M3", "J" + xyzFormat.format(y), "R" + xyzFormat.format(-cycle.probeClearance), "S" + xyzFormat.format(cycle.width1), "Z" + xyzFormat.format(z - cycle.depth), "Y1", "Q" + xyzFormat.format(cycle.probeOvertravel), getProbingArguments(cycle, true));
    writeExtraBlumProbing(cycle);
    break;
  case "probing-xy-circular-boss":
    protectedProbeMove(cycle, x, y, z);
    writeBlock(gFormat.format(65), "P8700", "A1", "M3", "I" + xyzFormat.format(x), "J" + xyzFormat.format(y), "S" + xyzFormat.format(cycle.width1), "Z" + xyzFormat.format(z - cycle.depth), "Q" + xyzFormat.format(cycle.probeOvertravel), "R" + xyzFormat.format(cycle.probeClearance), getProbingArguments(cycle, true));
    writeExtraBlumProbing(cycle);
    break;
  case "probing-xy-circular-partial-boss":
    protectedProbeMove(cycle, x, y, z);
    writeBlock(gFormat.format(65), "P8700", "A1", "M3", "H" + xyzFormat.format(ensurePositiveAngle(cycle.partialCircleAngleA)), "U" + xyzFormat.format(ensurePositiveAngle(cycle.partialCircleAngleB)), "V" + xyzFormat.format(ensurePositiveAngle(cycle.partialCircleAngleC)), "I" + xyzFormat.format(x), "J" + xyzFormat.format(y), "S" + xyzFormat.format(cycle.width1), "Z" + xyzFormat.format(z - cycle.depth), "Q" + xyzFormat.format(cycle.probeOvertravel), "R" + xyzFormat.format(cycle.probeClearance), getProbingArguments(cycle, true));
    writeExtraBlumProbing(cycle);
    break;
  case "probing-xy-circular-hole":
    protectedProbeMove(cycle, x, y, z - cycle.depth);
    writeBlock(gFormat.format(65), "P8700", "A1", "M3", "I" + xyzFormat.format(x), "J" + xyzFormat.format(y), "S" + xyzFormat.format(cycle.width1), "Q" + xyzFormat.format(cycle.probeOvertravel), getProbingArguments(cycle, true));
    writeExtraBlumProbing(cycle);
    break;
  case "probing-xy-circular-partial-hole":
    protectedProbeMove(cycle, x, y, z - cycle.depth);
    writeBlock(gFormat.format(65), "P8700", "A1", "M3", "H" + xyzFormat.format(ensurePositiveAngle(cycle.partialCircleAngleA)), "U" + xyzFormat.format(ensurePositiveAngle(cycle.partialCircleAngleB)), "V" + xyzFormat.format(ensurePositiveAngle(cycle.partialCircleAngleC)), "I" + xyzFormat.format(x), "J" + xyzFormat.format(y), "S" + xyzFormat.format(cycle.width1), "Q" + xyzFormat.format(cycle.probeOvertravel), getProbingArguments(cycle, true));
    writeExtraBlumProbing(cycle);
    break;
  case "probing-xy-circular-hole-with-island":
    protectedProbeMove(cycle, x, y, z);
    writeBlock(gFormat.format(65), "P8700", "A1", "M3", "I" + xyzFormat.format(x), "J" + xyzFormat.format(y), "R" + xyzFormat.format(-cycle.probeClearance), "S" + xyzFormat.format(cycle.width1), "Q" + xyzFormat.format(cycle.probeOvertravel), "Z" + xyzFormat.format(z - cycle.depth + (tool.diameter / 2)), getProbingArguments(cycle, true));
    writeExtraBlumProbing(cycle);
    break;
  case "probing-xy-circular-partial-hole-with-island":
    protectedProbeMove(cycle, x, y, z);
    writeBlock(gFormat.format(65), "P8700", "A1", "M3", "H" + xyzFormat.format(ensurePositiveAngle(cycle.partialCircleAngleA)), "U" + xyzFormat.format(ensurePositiveAngle(cycle.partialCircleAngleB)), "V" + xyzFormat.format(ensurePositiveAngle(cycle.partialCircleAngleC)), "I" + xyzFormat.format(x), "J" + xyzFormat.format(y), "R" + xyzFormat.format(-cycle.probeClearance), "S" + xyzFormat.format(cycle.width1), "Q" + xyzFormat.format(cycle.probeOvertravel), "Z" + xyzFormat.format(z - cycle.depth + (tool.diameter / 2)), getProbingArguments(cycle, true));
    writeExtraBlumProbing(cycle);
    break;
  case "probing-xy-rectangular-hole":
    protectedProbeMove(cycle, x, y, z - cycle.depth);
    zOutput.reset();
    writeBlock(gFormat.format(65), "P8700", "A1", "M3", "I" + xyzFormat.format(x), "S" + xyzFormat.format(cycle.width1), "X1", "Q" + xyzFormat.format(cycle.probeOvertravel), getProbingArguments(cycle, true));
    writeExtraBlumProbing(cycle);
    zOutput.reset();
    writeBlock(gFormat.format(65), "P8700", "A1", "M3", "J" + xyzFormat.format(y), "S" + xyzFormat.format(cycle.width2), "Y1", "Q" + xyzFormat.format(cycle.probeOvertravel), getProbingArguments(cycle, true));
    writeExtraBlumProbing(cycle);
    break;
  case "probing-xy-rectangular-boss":
    protectedProbeMove(cycle, x, y, z);
    zOutput.reset();
    writeBlock(gFormat.format(65), "P8700", "A1", "M3", "I" + xyzFormat.format(x), "S" + xyzFormat.format(cycle.width1), "X1", "Z" + xyzFormat.format(z - cycle.depth), "Q" + xyzFormat.format(cycle.probeOvertravel), "R" + xyzFormat.format(cycle.probeClearance), getProbingArguments(cycle, true));
    writeExtraBlumProbing(cycle);
    zOutput.reset();
    writeBlock(gFormat.format(65), "P8700", "A1", "M3", "J" + xyzFormat.format(y), "S" + xyzFormat.format(cycle.width2), "Y1", "Z" + xyzFormat.format(z - cycle.depth), "Q" + xyzFormat.format(cycle.probeOvertravel), "R" + xyzFormat.format(cycle.probeClearance), getProbingArguments(cycle, true));
    writeExtraBlumProbing(cycle);
    break;
  case "probing-xy-rectangular-hole-with-island":
    protectedProbeMove(cycle, x, y, z);
    zOutput.reset();
    writeBlock(gFormat.format(65), "P8700", "A1", "M3", "I" + xyzFormat.format(x), "S" + xyzFormat.format(cycle.width1), "X1", "Z" + xyzFormat.format(z - cycle.depth + (tool.diameter / 2)), "Q" + xyzFormat.format(cycle.probeOvertravel), "R" + xyzFormat.format(-cycle.probeClearance), getProbingArguments(cycle, true));
    writeExtraBlumProbing(cycle);
    zOutput.reset();
    writeBlock(gFormat.format(65), "P8700", "A1", "M3", "J" + xyzFormat.format(y), "S" + xyzFormat.format(cycle.width2), "Y1", "Z" + xyzFormat.format(z - cycle.depth + (tool.diameter / 2)), "Q" + xyzFormat.format(cycle.probeOvertravel), "R" + xyzFormat.format(-cycle.probeClearance), getProbingArguments(cycle, true));
    writeExtraBlumProbing(cycle);
    break;
  case "probing-xy-inner-corner":
    var cornerX = x + approach(cycle.approach1) * (cycle.probeClearance + tool.diameter / 2);
    var cornerY = y + approach(cycle.approach2) * (cycle.probeClearance + tool.diameter / 2);
    protectedProbeMove(cycle, x, y, z - cycle.depth);
    writeBlock(gFormat.format(65), "P8700", "A1", "M3", "I" + xyzFormat.format(cornerX), "X" + xyzFormat.format(cornerX), "Q" + xyzFormat.format(cycle.probeOvertravel), getProbingArguments(cycle, true));
    writeExtraBlumProbing(cycle);
    writeBlock(gFormat.format(65), "P8700", "A1", "M3", "J" + xyzFormat.format(cornerY), "Y" + xyzFormat.format(cornerY), "Q" + xyzFormat.format(cycle.probeOvertravel), getProbingArguments(cycle, true));
    writeExtraBlumProbing(cycle);
    break;
  case "probing-xy-outer-corner":
    var cornerX = approach(cycle.approach1) * (cycle.probeClearance + tool.diameter / 2);
    var cornerY = approach(cycle.approach2) * (cycle.probeClearance + tool.diameter / 2);
    protectedProbeMove(cycle, x, y, z - cycle.depth);
    writeBlock(gFormat.format(65), "P8700", "A1", "M3", "I" + xyzFormat.format(x + cornerX), "J" + xyzFormat.format(y + cornerY), "X" + xyzFormat.format(x + (2 * cornerX)), "Y" + xyzFormat.format(y + (2 * cornerY)), "Q" + xyzFormat.format(cycle.probeOvertravel), getProbingArguments(cycle, true));
    writeExtraBlumProbing(cycle);
    break;
  case "probing-x-plane-angle":
    var edgeCoord = x + approach(cycle.approach1) * (cycle.probeClearance + tool.diameter / 2);
    var nominalAngle = (cycle.nominalAngle > 90 ? 90.0 - cycle.nominalAngle : -(360.0 + cycle.nominalAngle - 90.0));
    protectedProbeMove(cycle, x, y - 0.5 * cycle.probeSpacing, z - cycle.depth);
    writeBlock(gFormat.format(65), "P8700", "A1", "M3", "X" + xyzFormat.format(edgeCoord), "Q" + xyzFormat.format(cycle.probeOvertravel), getProbingArguments(cycle, false));
    protectedProbeMove(cycle, x, y + 0.5 * cycle.probeSpacing, z - cycle.depth);
    writeBlock(gFormat.format(65), "P8700", "A1", "M3", "D" + xyzFormat.format(nominalAngle), "X" + xyzFormat.format(edgeCoord), "Q" + xyzFormat.format(cycle.probeOvertravel), getProbingArguments(cycle, false));
    protectedProbeMove(cycle, x, y, z - cycle.depth);
    writeExtraBlumProbing(cycle);
    if (currentSection.strategy == "probe") {
      setProbeAngleMethod();
      probeVariables.compensationXY = "X" + xyzFormat.format(0) + " Y" + xyzFormat.format(0);
    }
    break;
  case "probing-y-plane-angle":
    var edgeCoord = y + approach(cycle.approach1) * (cycle.probeClearance + tool.diameter / 2);
    var nominalAngle = (cycle.nominalAngle > 0 ? -cycle.nominalAngle : -(360.0 + cycle.nominalAngle));
    protectedProbeMove(cycle, x - 0.5 * cycle.probeSpacing, y, z - cycle.depth);
    writeBlock(gFormat.format(65), "P8700", "A1", "M3", "Y" + xyzFormat.format(edgeCoord), "Q" + xyzFormat.format(cycle.probeOvertravel), getProbingArguments(cycle, false));
    protectedProbeMove(cycle, x + 0.5 * cycle.probeSpacing, y, z - cycle.depth);
    writeBlock(gFormat.format(65), "P8700", "A1", "M3", "D" + xyzFormat.format(nominalAngle), "Y" + xyzFormat.format(edgeCoord), "Q" + xyzFormat.format(cycle.probeOvertravel), getProbingArguments(cycle, false));
    protectedProbeMove(cycle, x, y, z - cycle.depth);
    writeExtraBlumProbing(cycle);
    if (currentSection.strategy == "probe") {
      setProbeAngleMethod();
      probeVariables.compensationXY = "X" + xyzFormat.format(0) + " Y" + xyzFormat.format(0);
    }
    break;
  case "probing-xy-pcd-hole":
    error(localize("XY PCD hole probing is not supported."));
    break;
  case "probing-xy-pcd-boss":
    error(localize("XY PCD boss probing is not supported."));
    break;
  default:
    cycleNotSupported();
  }
}

function writeExtraBlumProbing(cycle) {
  var toleranceArgs = [];
  if (cycle.wrongSizeAction && cycle.wrongSizeAction == "stop-message" && cycle.toleranceSize) {
    toleranceArgs.push(["T" + xyzFormat.format(cycle.toleranceSize), "U" + xyzFormat.format(-cycle.toleranceSize)]);
  }
  if (cycle.outOfPositionAction && cycle.outOfPositionAction == "stop-message" && cycle.tolerancePosition) {
    toleranceArgs.push(["I" + xyzFormat.format(cycle.tolerancePosition), "J" + xyzFormat.format(-cycle.tolerancePosition)]);
  }
  if (toleranceArgs.length > 0) {
    writeBlock(gFormat.format(65), "P" + 8707, toleranceArgs);
  }

  if (cycle.updateToolWear) {
    var wearArgs = [
      conditional(cycle.toolWearErrorCorrection < 100, "K" + xyzFormat.format(cycle.toolWearErrorCorrection)),
      "E" + ((cycleType == "probing-z") ? xyzFormat.format(cycle.toolLengthOffset) : xyzFormat.format(cycle.toolDiameterOffset)),
      conditional(cycle.updateToolWear, "I" + xyzFormat.format(cycle.toolWearUpdateThreshold))
    ];
    writeBlock(gFormat.format(65), "P" + 8706, wearArgs);
  }
}

function getProbingArguments(cycle, updateWCS) {
  var outputWCSCode = updateWCS && currentSection.strategy == "probe";
  var probeOutputWorkOffset = currentSection.probeWorkOffset;
  if (outputWCSCode) {
    validate(probeOutputWorkOffset > 0 && probeOutputWorkOffset <= 306 + (6 * 8), "Work offset is out of range.");
    var nextWorkOffset = hasNextSection() ? getNextSection().workOffset == 0 ? 1 : getNextSection().workOffset : -1;
    if (probeOutputWorkOffset == nextWorkOffset) {
      currentWorkOffset = undefined;
    }
  }
  if (getProperty("probingType") == "Renishaw") {
    return [
      (cycle.angleAskewAction == "stop-message" ? "B" + xyzFormat.format(cycle.toleranceAngle ? cycle.toleranceAngle : 0) : undefined),
      ((cycle.updateToolWear && cycle.toolWearErrorCorrection < 100) ? "F" + xyzFormat.format(cycle.toolWearErrorCorrection ? cycle.toolWearErrorCorrection / 100 : 100) : undefined),
      (cycle.wrongSizeAction == "stop-message" ? "H" + xyzFormat.format(cycle.toleranceSize ? cycle.toleranceSize : 0) : undefined),
      (cycle.outOfPositionAction == "stop-message" ? "M" + xyzFormat.format(cycle.tolerancePosition ? cycle.tolerancePosition : 0) : undefined),
      ((cycle.updateToolWear && cycleType == "probing-z") ? "T" + xyzFormat.format(cycle.toolLengthOffset) : undefined),
      ((cycle.updateToolWear && cycleType !== "probing-z") ? "T" + xyzFormat.format(cycle.toolDiameterOffset) : undefined),
      (cycle.updateToolWear ? "V" + xyzFormat.format(cycle.toolWearUpdateThreshold ? cycle.toolWearUpdateThreshold : 0) : undefined),
      (cycle.printResults ? "W" + xyzFormat.format(1 + cycle.incrementComponent) : undefined), // 1 for advance feature, 2 for reset feature count and advance component number. first reported result in a program should use W2.
      conditional(outputWCSCode, "S" + probeWCSFormat.format(probeOutputWorkOffset > 6 ? (probeOutputWorkOffset - 6 + 100) : probeOutputWorkOffset))
    ];
  } else {
    return [
      conditional(outputWCSCode, "W" + probeWCSFormat.format(decodeProbeWCSBlum(probeOutputWorkOffset)))
    ];
  }
}

function decodeProbeWCSBlum(probeOutputWorkOffset) {
  if (probeOutputWorkOffset >= 0) {
    if (probeOutputWorkOffset == 0) {
      return 54;
    } else if (probeOutputWorkOffset <= 6) {
      return probeOutputWorkOffset + 53;
    } else if (probeOutputWorkOffset <= 306) {
      return -1 * (probeOutputWorkOffset - 6);
    }
    return ((probeOutputWorkOffset - 307) % 8) + 1;
  }
  error(localize("Unknown probeOutputWorkOffset value:" + probeOutputWorkOffset));
  return 0;
}

function onCycleEnd() {
  if (isProbeOperation()) {
    zOutput.reset();
    gMotionModal.reset();
    var feed = getFeed(highFeedrate);
    if (getProperty("probingType") == "Renishaw") {
      writeBlock(gFormat.format(65), "P" + 8810, zOutput.format(cycle.retract), feed); // protected retract move
    } else {
      writeBlock(gFormat.format(65), "P" + 8703, "A1", "M3", zOutput.format(cycle.retract), feed); // protected retract move
    }
  } else if (!cycleExpanded) {
    writeBlock(gCycleModal.format(80));
    zOutput.reset();
  }
}

function writeMeasureTools() {
  var show = getProperty("showSequenceNumbers");
  setProperty("showSequenceNumbers", "false");
  if (sequenceNumber == undefined) {
    sequenceNumber = getProperty("sequenceNumberStart");
  }

  var tools = getToolTable();

  if (getProperty("measureTools")) {
    optionalSection = true;
    if (tools.getNumberOfTools() > 0) {
      writeBlock(mFormat.format(0), formatComment(localize("Read note")));
      writeComment(localize("With B SKIP turned off each tool be automatically measured"));
      writeComment(localize("Once the tools are verified turn B SKIP on to skip verification"));
      for (var i = 0; i < tools.getNumberOfTools(); ++i) {
        var t = tools.getTool(i);
        if ((t.type == TOOL_PROBE) && !measureProbe) {
          continue;
        }
        var comment = "T" + toolFormat.format(t.number) + " " +
          "D=" + xyzFormat.format(t.diameter) + " " +
          localize("CR") + "=" + xyzFormat.format(t.cornerRadius);
        if ((t.taperAngle > 0) && (t.taperAngle < Math.PI)) {
          comment += " " + localize("TAPER") + "=" + taperFormat.format(t.taperAngle) + localize("deg");
        }
        comment += " - " + getToolTypeName(t.type);
        writeComment(comment);
        writeToolMeasureBlock(t, true);
      }
      writeComment("Reload initial tool");
      writeBlock("T" + toolFormat.format(getSection(0).getTool().number), mFormat.format(6));
    }
    optionalSection = false;
    writeln("");
  }

  if (getProperty("confirmToolLengths")) {
    var toolLenBase = 11000;
    optionalSection = true;
    if (tools.getNumberOfTools() > 0) {
      for (var j = 0; j < tools.getNumberOfTools(); ++j) {
        var toolToCheck = tools.getTool(j);
        if (toolToCheck.type == TOOL_PROBE) {
          continue;
        }
        var camLen = xyzFormat.format(toolToCheck.bodyLength + toolToCheck.holderLength);
        var toolTableLen = "#" + (toolLenBase + toolToCheck.number);
        var seq = sequenceNumber;
        sequenceNumber += getProperty("sequenceNumberIncrement");
        writeComment("Checking lengths of tool: " + toolToCheck.number);
        writeBlock("N" + seq + " IF [" + toolTableLen + " GE " + camLen + "] GOTO " + sequenceNumber);
        writeBlock("#3006=(TOOL " + toolToCheck.number + " TOO SHORT)");
      }
      writeBlock("N" + sequenceNumber);
      sequenceNumber += getProperty("sequenceNumberIncrement");
    }
    optionalSection = false;
    writeln("");
  }

  if (getProperty("measureTools") && (tools.getNumberOfTools() > 0)) {
    optionalSection = true;
    writeBlock(mFormat.format(0), formatComment(localize("Ready to run")));
    optionalSection = false;
    writeln("");
  }

  setProperty("showSequenceNumbers", show);
}

function writeToolMeasureBlock(toolToMeasure, preMeasure) {
  var comment = measureTool ? formatComment("MEASURE TOOL") : "";
  if (!preMeasure) {
    prepareForToolCheck();
  }
  var offsetTool = (toolToMeasure.type == TOOL_MILLING_SLOT || toolToMeasure.type == TOOL_MILLING_FACE) && (toolToMeasure.diameter > measureToolMaxDiameter);
  if (getProperty("probingType") == "Renishaw") {
    writeBlock(
      gFormat.format(65),
      "P9921",
      "M22.",
      "T" + toolFormat.format(toolToMeasure.number),
      "D" + xyzFormat.format(toolToMeasure.diameter) + ".",
      comment
    );
  } else {
    writeBlock("T" + toolFormat.format(toolToMeasure.number), mFormat.format(6));
    writeBlock(mFormat.format(19));
    writeBlock(
      gFormat.format(65),
      "P8915",
      "B0.",
      "H" + toolFormat.format(toolToMeasure.number),
      conditional(offsetTool, "R" + xyzFormat.format(toolToMeasure.diameter / 2)),
      conditional(toolToMeasure.type == TOOL_MILLING_FACE && measureAllFlutes && offsetTool, "D" + toolToMeasure.numberOfFlutes),
      comment
    );
  }
  measureTool = false;
}

var mapCommand = {
  COMMAND_STOP_SPINDLE     : 5,
  COMMAND_ORIENTATE_SPINDLE: 19
};

function moveToStopPosition() {
  if (!state.retractedZ) {
    writeRetract(Z);
  }
  if (getProperty("positionAtEnd") != "noMove") {
    state.retractedZ = true;
    writeRetract(X, Y);
  }
}

function restoreWCSAfterStop() {
  if (currentSection && currentSection.wcs) {
    writeBlock(currentSection.wcs);
  }
}

function onCommand(command) {
  switch (command) {
  case COMMAND_CLEAN:
    writeBlock(mFormat.format(washdownCoolant.on));
    writeBlock(mFormat.format(washdownCoolant.off));
    return;
  case COMMAND_COOLANT_OFF:
    setCoolant(COOLANT_OFF);
    return;
  case COMMAND_COOLANT_ON:
    setCoolant(tool.coolant);
    return;
  case COMMAND_STOP:
    writeln("");
    writeComment("Manual command stop");
    moveToStopPosition();
    if (getProperty("outputM450BeforeStops")) {
      writeBlock(mFormat.format(450));
    }
    writeBlock(mFormat.format(0));
    restoreWCSAfterStop();
    forceSpindleSpeed = true;
    forceCoolant = true;
    return;
  case COMMAND_OPTIONAL_STOP:
    if (getProperty("optionalStopMoveToPosition")) {
      moveToStopPosition();
    }
    writeBlock(mFormat.format(1));
    if (getProperty("optionalStopMoveToPosition")) {
      restoreWCSAfterStop();
    }
    forceSpindleSpeed = true;
    forceCoolant = true;
    return;
  case COMMAND_START_SPINDLE:
    forceSpindleSpeed = false;
    writeBlock(sOutput.format(spindleSpeed), mFormat.format(tool.clockwise ? 3 : 4));
    return;
  case COMMAND_LOAD_TOOL:
    setMachineLoadMonitor(false); // disable machine load monitoring
    // Output modal commands here
    forceModals();
    writeBlock(gPlaneModal.format(17), gAbsIncModal.format(90), gFeedModeModal.format(94));

    var rotateSpindle = !noSpindle();
    var abc = settings.workPlaneMethod.useTiltedWorkplane ? undefined : defineWorkPlane(currentSection, false);
    var start = getFramePosition(currentSection.getInitialPosition());
    var preloadTool = getNextTool(tool.number != getFirstTool().number);
    var separateZOnToolChange = getProperty("separateZOnToolChange");
    var safeToolChangeOrder = getProperty("safeToolChangeOrder"); // RGT 2026-10-02: Z up (G100), then A, X, Y, then Z down. Return path (Z up, Y rear, X) NOT done yet
    if (safeToolChangeOrder) {
      writeToolBlock(gFormat.format(100),
        "T" + toolFormat.format(tool.number),
        (getProperty("preloadTool") && preloadTool) ? "L" + toolFormat.format(preloadTool.number) : undefined,
        conditional(rotateSpindle, diameterOffsetFormat.format(tool.diameterOffset)),
        conditional(rotateSpindle, sOutput.format(spindleSpeed)),
        conditional(rotateSpindle, mFormat.format(tool.clockwise ? 3 : 4))
      );
      if (abc) {
        aOutput.reset(); bOutput.reset(); cOutput.reset();
        writeBlock(gMotionModal.format(0), aOutput.format(rgtA(abc.x)), bOutput.format(abc.y), cOutput.format(abc.z));
        setCurrentABC(abc);
        machineSimulation({a:abc.x, b:abc.y, c:abc.z, coordinates:MACHINE}); // RGT E1003: sim the same order
      }
      xOutput.reset();
      writeBlock(gMotionModal.format(0), xOutput.format(start.x)); // X first: clear the L plate / trunnion
      machineSimulation({x:start.x}); // RGT E1003
      yOutput.reset();
      writeBlock(gMotionModal.format(0), yOutput.format(start.y)); // then Y forward
      machineSimulation({y:start.y}); // RGT E1003
      writeBlock(getOffsetCode(), zOutput.format(start.z), hFormat.format(tool.lengthOffset));
    } else {
    writeToolBlock(gFormat.format(100),
      "T" + toolFormat.format(tool.number),
      xOutput.format(start.x),
      yOutput.format(start.y),
      getOffsetCode(),
      !separateZOnToolChange ? zOutput.format(start.z) : undefined,
      abc ? aOutput.format(rgtA(abc.x)) : undefined,
      abc ? bOutput.format(abc.y) : undefined,
      abc ? cOutput.format(abc.z) : undefined,
      (getProperty("preloadTool") && preloadTool) ? "L" + toolFormat.format(preloadTool.number) : undefined,
      !separateZOnToolChange ? hFormat.format(tool.lengthOffset) : undefined,
      conditional(rotateSpindle, diameterOffsetFormat.format(tool.diameterOffset)),
      conditional(rotateSpindle, sOutput.format(spindleSpeed)),
      conditional(rotateSpindle, mFormat.format(tool.clockwise ? 3 : 4))
    );
    if (separateZOnToolChange) {
      writeBlock(getOffsetCode(), zOutput.format(start.z), hFormat.format(tool.lengthOffset));
    }
    } // end safeToolChangeOrder else
    writeComment(tool.comment);
    currentWorkPlaneABC = abc ? abc : currentWorkPlaneABC; // workplane is set with the G100 command
    forceSpindleSpeed = false;

    // for machine simulation, with TCP enabled G100 acts like prepositionWithTWP
    if (abc != undefined) {
      setCurrentABC(abc); // required for machine simulation
      machineSimulation({a:getCurrentABC().x, b:getCurrentABC().y, c:getCurrentABC().z, coordinates:MACHINE, mode:TCPOFF});
    }
    var W = currentSection.workPlane;
    var prePosition = start;
    var angles = undefined;
    if (tcp.isSupportedByOperation) {
      W = machineConfiguration.isMultiAxisConfiguration() ? machineConfiguration.getOrientation(getCurrentABC()) :
        Matrix.getOrientationFromDirection(getCurrentABC());
      prePosition = W.getTransposed().multiply(start);
      angles = W.getEuler2(settings.workPlaneMethod.eulerConvention);
    }
    machineSimulation({mode:tcp.isSupportedByOperation ? TCPOFF : undefined});
    machineSimulation({x:prePosition.x, y:prePosition.y, mode:tcp.isSupportedByOperation ? TWPON : undefined, eulerAngles:angles});
    machineSimulation(tcp.isSupportedByOperation ? {x:start.x, y:start.y, z:start.z} : {z:start.z});
    if (measureTool) {
      writeToolMeasureBlock(tool, false);
      setCoolant(tool.coolant);
      startSpindle(tool, true);
    }
    currentToolNumber = tool.number;
    return;
  case COMMAND_LOCK_MULTI_AXIS:
    if (machineConfiguration.isMultiAxisConfiguration()) {
      if (aOutput.isEnabled()) {
        writeBlock(fourthAxisClamp.format(443)); // lock A-axis
      }
      if (bOutput.isEnabled()) {
        writeBlock(fifthAxisClamp.format(441)); // lock B-axis
      }
      if (cOutput.isEnabled()) {
        writeBlock(sixthAxisClamp.format(445)); // lock C-axis
      }
    }
    return;
  case COMMAND_UNLOCK_MULTI_AXIS:
    var outputClampCodes = getProperty("useClampCodes") || currentSection.isMultiAxis();
    if (outputClampCodes && machineConfiguration.isMultiAxisConfiguration()) {
      if (aOutput.isEnabled()) {
        writeBlock(fourthAxisClamp.format(442)); // unlock A-axis
      }
      if (bOutput.isEnabled()) {
        writeBlock(fifthAxisClamp.format(440)); // unlock B-axis
      }
      if (cOutput.isEnabled()) {
        writeBlock(sixthAxisClamp.format(444)); // unlock C-axis
      }
    }
    return;
  case COMMAND_START_CHIP_TRANSPORT:
    return;
  case COMMAND_STOP_CHIP_TRANSPORT:
    return;
  case COMMAND_BREAK_CONTROL:
    if (!toolChecked) {
      writeln("");
      writeComment("Performing tool break detection");
      prepareForToolCheck();
      rgtRotaryToZero(); // RGT E1003: Z up, A0 before going to the tool setter
      var breakRoutine = getProperty("toolBreakRoutine");
      var runBuiltInBreak = (breakRoutine == "builtInBlum");
      var runCustomP8000 = (breakRoutine == "rgtToolbreak");

      if (runBuiltInBreak) {
        var offsetTool = (tool.type == TOOL_MILLING_SLOT || tool.type == TOOL_MILLING_FACE) && (tool.diameter > measureToolMaxDiameter);
        if (getProperty("probingType") == "Renishaw") {
          writeBlock(
            gFormat.format(65),
            "P" + 8858,
            "B1",
            "H" + xyzFormat.format(getProperty("toolBreakageTolerance")),
            "T" + toolFormat.format(tool.number)
          );
        } else {
          writeBlock(
            gFormat.format(65),
            "P" + 8915,
            "B2",
            "Q" + xyzFormat.format(getProperty("toolBreakageTolerance")),
            conditional(offsetTool, "R" + xyzFormat.format(tool.diameter / 2)),
            conditional(tool.type == TOOL_MILLING_FACE && measureAllFlutes && offsetTool, "D" + tool.numberOfFlutes)
          );
        }
      }

      if (runCustomP8000) {
        writeBlock("M98", "P8000");
        // RGT E1005: O8000 goes G53 Z top, then G53 X#701 Y#702 (tool setter). Show that in the sim by sending it to the
        // machine-definition tool change position (set to the tool setter, Z top). The short Z dip onto the setter is not simulated.
        rgtSimToolSetterTouch(); // RGT E1007: Z top, over to the setter, Z dip, back up (no sim tool change - only one allowed per connection)
      }

      toolChecked = true;
      state.lengthCompensationActive = false;
    }
    return;
  case COMMAND_TOOL_MEASURE:
    measureTool = true;
    return;
  case COMMAND_VERIFY:
    writeln("");
    writeComment("Stop for verification");
    optionalSection = true;
    forceSpindleSpeed = true;
    forceCoolant = true;
    moveToStopPosition();
    if (getProperty("outputM450BeforeStops")) {
      writeBlock(mFormat.format(450));
    }
    writeBlock(mFormat.format(0));
    restoreWCSAfterStop();
    optionalSection = false;
    return;
  case COMMAND_PROBE_ON:
    return;
  case COMMAND_PROBE_OFF:
    return;
  }

  var stringId = getCommandStringId(command);
  var mcode = mapCommand[stringId];
  if (mcode != undefined) {
    writeBlock(mFormat.format(mcode));
  } else {
    onUnsupportedCommand(command);
  }
}

function onSectionEnd() {
  if (currentSection.isMultiAxis()) {
    writeBlock(gFeedModeModal.format(94)); // inverse time feed off
  }
  if (isInspectionOperation() && !isLastSection()) {
    writeBlock(getProperty("commissioningMode") ? onCommand(COMMAND_STOP) : "");
  }
  writeBlock(gPlaneModal.format(17));

  if (tool.type != TOOL_PROBE && getProperty("washdownCoolant") == "operationEnd") {
    writeBlock(washdownModal.format(washdownCoolant.on));
    writeBlock(washdownModal.format(washdownCoolant.off));
  }
  if (!isLastSection()) {
    if (getNextSection().getTool().coolant != tool.coolant) {
      setCoolant(COOLANT_OFF);
    }
    var nextTool = getNextSection().getTool();
    var breakOnToolChange = getProperty("toolAsName") ? (nextTool.description != tool.description) : (nextTool.number != tool.number);
    if (tool.breakControl && breakOnToolChange) {
      onCommand(COMMAND_BREAK_CONTROL);
    }
  }
  if (isProbeOperation()) {
    if (!hasNextSection() || !(isProbeOperation(getNextSection()) && (getNextSection().getTool().number == tool.number))) {
      if (getProperty("probingType") == "Renishaw") {
        writeBlock(settings.probing.macroCall, "P" + 8833); // spin the probe off
      } else {
        writeBlock(gFormat.format(65), "P" + 8703, "A1", "M2", "X[#5001]"); // zero move to turn off probe
      }
      settings.probing.probeOn = false;

      if (probeVariables.probeAngleMethod != "G68") {
        setProbeAngle(); // output probe angle rotations if required
      }
    }
  }
  if (typeof inspectionProcessSectionEnd == "function") {
    inspectionProcessSectionEnd();
  }
  forceAny();
  setAllowedCircularPlanes(currentSection.getId());
}

function setAllowedCircularPlanes(sectionId) {
  if ((sectionId + 1) < getNumberOfSections()) {
    var section = getSection(sectionId + 1);
    allowedCircularPlanes = ((section.getType() == TYPE_MILLING) && getSetting("workPlaneMethod.useTiltedWorkplane", false) && defineWorkPlane(section, false).isNonZero()) ?
      1 << PLANE_XY : undefined; // only XY plane is supported for 3+2 in TWP state
  }
}

function writeRetract() {
  var retract = getRetractParameters.apply(this, arguments);
  if (retract && retract.words.length > 0) {
    if (typeof cancelWCSRotation == "function" && getSetting("retract.cancelRotationOnRetracting", false)) { // cancel rotation before retracting
      cancelWCSRotation();
    }
    if (typeof disableLengthCompensation == "function" && getSetting("allowCancelTCPBeforeRetracting", false) && state.tcpIsActive) {
      disableLengthCompensation(); // cancel TCP before retracting
    }
    if (retract.retractAxes[2] && state.tcpIsActive) {
      writeBlock(gFormat.format(100), "T" + toolFormat.format(currentToolNumber));
      machineSimulation({mode:RETRACTTOOLAXIS});
      return;
    }
    for (var i in retract.words) {
      var words = retract.singleLine ? retract.words : retract.words[i];
      switch (retract.method) {
      case "G28":
        forceModals(gMotionModal, gAbsIncModal);
        writeBlock(gFormat.format(28), gAbsIncModal.format(91), words);
        writeBlock(gAbsIncModal.format(90));
        break;
      case "G53":
        forceModals(gMotionModal);
        writeBlock(gAbsIncModal.format(90), gFormat.format(53), gMotionModal.format(0), words);
        break;
      default:
        if (typeof writeRetractCustom == "function") {
          writeRetractCustom(retract);
          return;
        } else {
          error(subst(localize("Unsupported safe position method '%1'"), retract.method));
        }
      }
      machineSimulation({
        x          : retract.singleLine || words.indexOf("X") != -1 ? retract.positions.x : undefined,
        y          : retract.singleLine || words.indexOf("Y") != -1 ? retract.positions.y : undefined,
        z          : retract.singleLine || words.indexOf("Z") != -1 ? retract.positions.z : undefined,
        coordinates: MACHINE
      });
      if (retract.singleLine) {
        break;
      }
    }
  }
}

function onClose() {
  optionalSection = false;
  if (isDPRNTopen) {
    writeln("DPRNT[END]");
    writeBlock("PCLOS");
    isDPRNTopen = false;
  }
  writeRetract(Z); // retract
  disableLengthCompensation(true);

  if (probeVariables.probeAngleMethod == "G68") {
    cancelWCSRotation();
  }
  writeln("");

  setCoolant(COOLANT_OFF);
  if (tool.type != TOOL_PROBE) {
    setMachineLoadMonitor(false); // disable machine load monitoring
    if (getProperty("washdownCoolant") == "programEnd") {
      writeBlock(washdownModal.format(washdownCoolant.on));
    }
    writeBlock(washdownModal.format(washdownCoolant.off));
  }

  if (getProperty("positionAtEnd") != "noMove") {
    state.retractedZ = true; // Z is already at the top from writeRetract(Z) (G28 G91 Z0) above
    writeRetract(Y); // RGT E1016: Y first (table to the front, Y0 = nothing to hit) ...
    writeRetract(X); // ... then X
  }
  if (getProperty("loadFirstToolAtEnd")) { // RGT E1017: tool change AFTER the table is parked front / at the door
    var firstToolNumber = getSection(0).getTool().number;
    writeBlock(gFormat.format(100), "T" + toolFormat.format(firstToolNumber));
  }
  if (getSetting("retract.homeXY.onProgramEnd", false)) {
    writeRetract(settings.retract.homeXY.onProgramEnd);
  }
  if (getProperty("partsCounter211")) {
    writeComment("ACTIVATE PARTS COUNTER");
    writeBlock("M211");
  }
  if (getProperty("partsCounter212")) {
    writeComment("ACTIVATE PARTS COUNTER 2");
    writeBlock("M212");
  }
  if (getProperty("partsCounter213")) {
    writeComment("ACTIVATE PARTS COUNTER 3");
    writeBlock("M213");
  }
  if (getProperty("partsCounter214")) {
    writeComment("ACTIVATE PARTS COUNTER 4");
    writeBlock("M214");
  }
  setSmoothing(false);
  setWorkPlane(new Vector(0, 0, 0)); // reset working plane
  if (typeof inspectionProcessSectionEnd == "function") {
    inspectionProcessSectionEnd();
  }
  if (getProperty("outputM450BeforeStops")) {
    writeBlock(mFormat.format(450));
  }
  writeBlock(mFormat.format(30)); // stop program, spindle stop, coolant off
}

// >>>>> INCLUDED FROM include_files/commonFunctions.cpi
// internal variables, do not change
var receivedMachineConfiguration;
var tcp = {isSupportedByControl:getSetting("supportsTCP", true), isSupportedByMachine:false, isSupportedByOperation:false};
var state = {
  retractedX              : false, // specifies that the machine has been retracted in X
  retractedY              : false, // specifies that the machine has been retracted in Y
  retractedZ              : false, // specifies that the machine has been retracted in Z
  tcpIsActive             : false, // specifies that TCP is currently active
  twpIsActive             : false, // specifies that TWP is currently active
  lengthCompensationActive: !getSetting("outputToolLengthCompensation", true), // specifies that tool length compensation is active
  mainState               : true // specifies the current context of the state (true = main, false = optional)
};
var validateLengthCompensation = getSetting("outputToolLengthCompensation", true); // disable validation when outputToolLengthCompensation is disabled
var multiAxisFeedrate;
var sequenceNumber;
var optionalSection = false;
var currentWorkOffset;
var forceSpindleSpeed = false;
var operationNeedsSafeStart = false; // used to convert blocks to optional for safeStartAllOperations

function activateMachine() {
  // disable unsupported rotary axes output
  if (!machineConfiguration.isMachineCoordinate(0) && (typeof aOutput != "undefined")) {
    aOutput.disable();
  }
  if (!machineConfiguration.isMachineCoordinate(1) && (typeof bOutput != "undefined")) {
    bOutput.disable();
  }
  if (!machineConfiguration.isMachineCoordinate(2) && (typeof cOutput != "undefined")) {
    cOutput.disable();
  }

  // setup usage of useTiltedWorkplane
  settings.workPlaneMethod.useTiltedWorkplane = getProperty("useTiltedWorkplane") != undefined ? getProperty("useTiltedWorkplane") :
    getSetting("workPlaneMethod.useTiltedWorkplane", false);
  settings.workPlaneMethod.useABCPrepositioning = getSetting("workPlaneMethod.useABCPrepositioning", true);

  if (!machineConfiguration.isMultiAxisConfiguration()) {
    return; // don't need to modify any settings for 3-axis machines
  }

  // identify if any of the rotary axes has TCP enabled
  var axes = [machineConfiguration.getAxisU(), machineConfiguration.getAxisV(), machineConfiguration.getAxisW()];
  tcp.isSupportedByMachine = axes.some(function(axis) {return axis.isEnabled() && axis.isTCPEnabled();}); // true if TCP is enabled on any rotary axis
  if (tcp.isSupportedByMachine) {
    bufferRotaryMoves = false; // disable bufferRotaryMoves if TCP is enabled on any rotary axis
  }

  // save multi-axis feedrate settings from machine configuration
  var mode = machineConfiguration.getMultiAxisFeedrateMode();
  var type = mode == FEED_INVERSE_TIME ? machineConfiguration.getMultiAxisFeedrateInverseTimeUnits() :
    (mode == FEED_DPM ? machineConfiguration.getMultiAxisFeedrateDPMType() : DPM_STANDARD);
  multiAxisFeedrate = {
    mode     : mode,
    maximum  : machineConfiguration.getMultiAxisFeedrateMaximum(),
    type     : type,
    tolerance: mode == FEED_DPM ? machineConfiguration.getMultiAxisFeedrateOutputTolerance() : 0,
    bpwRatio : mode == FEED_DPM ? machineConfiguration.getMultiAxisFeedrateBpwRatio() : 1
  };

  // setup of retract/reconfigure  TAG: Only needed until post kernel supports these machine config settings
  if (receivedMachineConfiguration && machineConfiguration.performRewinds()) {
    safeRetractDistance = machineConfiguration.getSafeRetractDistance();
    safePlungeFeed = machineConfiguration.getSafePlungeFeedrate();
    safeRetractFeed = machineConfiguration.getSafeRetractFeedrate();
  }
  if (typeof safeRetractDistance == "number" && getProperty("safeRetractDistance") != undefined && getProperty("safeRetractDistance") != 0) {
    safeRetractDistance = getProperty("safeRetractDistance");
  }

  if (revision >= 50294) {
    activateAutoPolarMode({tolerance:tolerance / 2, optimizeType:OPTIMIZE_AXIS, expandCycles:getSetting("polarCycleExpandMode", EXPAND_ALL)});
  }

  if (machineConfiguration.isHeadConfiguration() && getSetting("workPlaneMethod.compensateToolLength", false)) {
    for (var i = 0; i < getNumberOfSections(); ++i) {
      var section = getSection(i);
      if (section.isMultiAxis()) {
        machineConfiguration.setToolLength(getBodyLength(section.getTool())); // define the tool length for head adjustments
        section.optimizeMachineAnglesByMachine(machineConfiguration, OPTIMIZE_AXIS);
      }
    }
  } else {
    optimizeMachineAngles2(OPTIMIZE_AXIS);
  }
}

function getBodyLength(tool) {
  for (var i = 0; i < getNumberOfSections(); ++i) {
    var section = getSection(i);
    if (tool.number == section.getTool().number) {
      if (section.hasParameter("operation:tool_assemblyGaugeLength")) { // For Fusion
        return section.getParameter("operation:tool_assemblyGaugeLength", tool.bodyLength + tool.holderLength);
      } else { // Legacy products
        return section.getParameter("operation:tool_overallLength", tool.bodyLength + tool.holderLength);
      }
    }
  }
  return tool.bodyLength + tool.holderLength;
}

function getFeed(f) {
  if (getProperty("useG95")) {
    return feedOutput.format(f / spindleSpeed); // use feed value
  }
  if (typeof activeMovements != "undefined" && activeMovements) {
    var feedContext = activeMovements[movement];
    if (feedContext != undefined) {
      if (!feedFormat.areDifferent(feedContext.feed, f)) {
        if (feedContext.id == currentFeedId) {
          return ""; // nothing has changed
        }
        forceFeed();
        currentFeedId = feedContext.id;
        return settings.parametricFeeds.feedOutputVariable + (settings.parametricFeeds.firstFeedParameter + feedContext.id);
      }
    }
    currentFeedId = undefined; // force parametric feed next time
  }
  return feedOutput.format(f); // use feed value
}

function validateCommonParameters() {
  validateToolData();
  for (var i = 0; i < getNumberOfSections(); ++i) {
    var section = getSection(i);
    if (getSection(0).workOffset == 0 && section.workOffset > 0) {
      if (!(typeof wcsDefinitions != "undefined" && wcsDefinitions.useZeroOffset)) {
        error(localize("Using multiple work offsets is not possible if the initial work offset is 0."));
      }
    }
    if (section.isMultiAxis()) {
      if (!section.isOptimizedForMachine() &&
        (!getSetting("workPlaneMethod.useTiltedWorkplane", false) || !getSetting("supportsToolVectorOutput", false))) {
        error(localize("This postprocessor requires a machine configuration for 5-axis simultaneous toolpath."));
      }
      if (machineConfiguration.getMultiAxisFeedrateMode() == FEED_INVERSE_TIME && !getSetting("supportsInverseTimeFeed", true)) {
        error(localize("This postprocessor does not support inverse time feedrates."));
      }
      if (getSetting("supportsToolVectorOutput", false) && !tcp.isSupportedByControl) {
        error(localize("Incompatible postprocessor settings detected." + EOL +
        "Setting 'supportsToolVectorOutput' requires setting 'supportsTCP' to be enabled as well."));
      }
    }
  }
  if (!tcp.isSupportedByControl && tcp.isSupportedByMachine) {
    error(localize("The machine configuration has TCP enabled which is not supported by this postprocessor."));
  }
  if (getProperty("safePositionMethod") == "clearanceHeight") {
    var msg = "-Attention- Property 'Safe Retracts' is set to 'Clearance Height'." + EOL +
      "Ensure the clearance height will clear the part and or fixtures." + EOL +
      "Raise the Z-axis to a safe height before starting the program.";
    warning(msg);
    writeComment(msg);
  }
}

function validateToolData() {
  var _default = 99999;
  var _maximumSpindleRPM = machineConfiguration.getMaximumSpindleSpeed() > 0 ? machineConfiguration.getMaximumSpindleSpeed() :
    settings.maximumSpindleRPM == undefined ? _default : settings.maximumSpindleRPM;
  var _maximumToolNumber = machineConfiguration.isReceived() && machineConfiguration.getNumberOfTools() > 0 ? machineConfiguration.getNumberOfTools() :
    settings.maximumToolNumber == undefined ? _default : settings.maximumToolNumber;
  var _maximumToolLengthOffset = settings.maximumToolLengthOffset == undefined ? _default : settings.maximumToolLengthOffset;
  var _maximumToolDiameterOffset = settings.maximumToolDiameterOffset == undefined ? _default : settings.maximumToolDiameterOffset;

  var header = ["Detected maximum values are out of range.", "Maximum values:"];
  var warnings = {
    toolNumber    : {msg:"Tool number value exceeds the maximum value for tool: " + EOL, max:" Tool number: " + _maximumToolNumber, values:[]},
    lengthOffset  : {msg:"Tool length offset value exceeds the maximum value for tool: " + EOL, max:" Tool length offset: " + _maximumToolLengthOffset, values:[]},
    diameterOffset: {msg:"Tool diameter offset value exceeds the maximum value for tool: " + EOL, max:" Tool diameter offset: " + _maximumToolDiameterOffset, values:[]},
    spindleSpeed  : {msg:"Spindle speed exceeds the maximum value for operation: " + EOL, max:" Spindle speed: " + _maximumSpindleRPM, values:[]}
  };

  var toolIds = [];
  for (var i = 0; i < getNumberOfSections(); ++i) {
    var section = getSection(i);
    if (toolIds.indexOf(section.getTool().getToolId()) === -1) { // loops only through sections which have a different tool ID
      var toolNumber = section.getTool().number;
      var lengthOffset = section.getTool().lengthOffset;
      var diameterOffset = section.getTool().diameterOffset;
      var comment = section.getParameter("operation-comment", "");

      if (toolNumber > _maximumToolNumber && !getProperty("toolAsName")) {
        warnings.toolNumber.values.push(SP + toolNumber + EOL);
      }
      if (lengthOffset > _maximumToolLengthOffset) {
        warnings.lengthOffset.values.push(SP + "Tool " + toolNumber + " (" + comment + "," + " Length offset: " + lengthOffset + ")" + EOL);
      }
      if (diameterOffset > _maximumToolDiameterOffset) {
        warnings.diameterOffset.values.push(SP + "Tool " + toolNumber + " (" + comment + "," + " Diameter offset: " + diameterOffset + ")" + EOL);
      }
      toolIds.push(section.getTool().getToolId());
    }
    // loop through all sections regardless of tool id for idenitfying spindle speeds

    // identify if movement ramp is used in current toolpath, use ramp spindle speed for comparisons
    var ramp = section.getMovements() & ((1 << MOVEMENT_RAMP) | (1 << MOVEMENT_RAMP_ZIG_ZAG) | (1 << MOVEMENT_RAMP_PROFILE) | (1 << MOVEMENT_RAMP_HELIX));
    var _sectionSpindleSpeed = Math.max(section.getTool().spindleRPM, ramp ? section.getTool().rampingSpindleRPM : 0, 0);
    if (_sectionSpindleSpeed > _maximumSpindleRPM) {
      warnings.spindleSpeed.values.push(SP + section.getParameter("operation-comment", "") + " (" + _sectionSpindleSpeed + " RPM" + ")" + EOL);
    }
  }

  // sort lists by tool number
  warnings.toolNumber.values.sort(function(a, b) {return a - b;});
  warnings.lengthOffset.values.sort(function(a, b) {return a.localeCompare(b);});
  warnings.diameterOffset.values.sort(function(a, b) {return a.localeCompare(b);});

  var warningMessages = [];
  for (var key in warnings) {
    if (warnings[key].values != "") {
      header.push(warnings[key].max); // add affected max values to the header
      warningMessages.push(warnings[key].msg + warnings[key].values.join(""));
    }
  }
  if (warningMessages.length != 0) {
    warningMessages.unshift(header.join(EOL) + EOL);
    warning(warningMessages.join(EOL));
  }
}

function forceFeed() {
  currentFeedId = undefined;
  feedOutput.reset();
}

/** Force output of X, Y, and Z. */
function forceXYZ() {
  xOutput.reset();
  yOutput.reset();
  zOutput.reset();
}

/** Force output of A, B, and C. */
function forceABC() {
  aOutput.reset();
  bOutput.reset();
  cOutput.reset();
}

/** Force output of X, Y, Z, A, B, C, and F on next output. */
function forceAny() {
  forceXYZ();
  forceABC();
  forceFeed();
}

function prepareForToolCheck() {
  setCoolant(COOLANT_OFF);
  onCommand(COMMAND_STOP_SPINDLE);
}

var codeDescriptions = {
  "G0":"rapid move",
  "G1":"linear feed move",
  "G2":"clockwise arc",
  "G3":"counterclockwise arc",
  "G4":"dwell",
  "G17":"XY plane",
  "G18":"ZX plane",
  "G19":"YZ plane",
  "G20":"inch units",
  "G21":"mm units",
  "G28":"reference return",
  "G40":"cutter comp cancel",
  "G41":"cutter comp left",
  "G42":"cutter comp right",
  "G43":"tool length comp on",
  "G43.4":"TCP/tool center control on",
  "G43.5":"tool vector comp on",
  "G49":"tool length comp cancel",
  "G53":"machine coordinate move",
  "G54":"work offset G54",
  "G55":"work offset G55",
  "G56":"work offset G56",
  "G57":"work offset G57",
  "G58":"work offset G58",
  "G59":"work offset G59",
  "G54.1":"extended work offset",
  "G65":"macro call",
  "G68.2":"tilted work plane on",
  "G69":"rotation cancel",
  "G80":"canned cycle cancel",
  "G81":"drill cycle",
  "G82":"spot/counterbore cycle",
  "G83":"peck drill cycle",
  "G84":"tap cycle",
  "G90":"absolute mode",
  "G91":"incremental mode",
  "G94":"feed per minute",
  "G95":"feed per rev",
  "G98":"canned cycle initial plane return",
  "G99":"canned cycle R-plane return",
  "G100":"tool call macro",
  "M0":"program stop",
  "M1":"optional stop",
  "M3":"spindle CW",
  "M4":"spindle CCW",
  "M5":"spindle stop",
  "M6":"tool change",
  "M8":"coolant on",
  "M9":"coolant off",
  "M19":"spindle orient",
  "M30":"end and rewind",
  "M98":"subprogram call",
  "M211":"parts counter 1",
  "M212":"parts counter 2",
  "M213":"parts counter 3",
  "M214":"parts counter 4",
  "M260":"high accuracy mode A",
  "M269":"high accuracy mode A off",
  "M280":"high accuracy mode B",
  "M289":"high accuracy mode B off",
  "M298":"high accuracy mode M298"
};

function getCodeDescription(letter, value) {
  var key = letter + value;
  if (codeDescriptions[key]) {
    return codeDescriptions[key];
  }
  if (letter == "G") {
    return "G-code";
  }
  return "M-code";
}

function getBlockAnnotation(text) {
  if (!getProperty("annotateGMCodes")) {
    return "";
  }
  if (!text || text.charAt(0) == "(") {
    return "";
  }

  var found = {};
  var annotations = [];
  var re = /\b([GM])(\d+(?:\.\d+)?)\b/g;
  var match;
  while ((match = re.exec(text)) !== null) {
    var code = match[1] + match[2];
    if (found[code]) {
      continue;
    }
    found[code] = true;
    annotations.push(code + "=" + getCodeDescription(match[1], match[2]));
  }

  if (annotations.length == 0) {
    return "";
  }
  return formatComment(annotations.join("; "));
}

/**
  Writes the specified block.
*/
function writeBlock() {
  var text = formatWords(arguments);
  if (!text) {
    return;
  }
  var prefix = getSetting("sequenceNumberPrefix", "N");
  var suffix = getSetting("writeBlockSuffix", "");
  var annotation = getBlockAnnotation(text);
  var outputText = text + suffix + (annotation ? " " + annotation : "");
  if ((optionalSection || skipBlocks) && !getSetting("supportsOptionalBlocks", true)) {
    error(localize("Optional blocks are not supported by this post."));
  }
  if (getProperty("showSequenceNumbers") == "true") {
    if (sequenceNumber == undefined || sequenceNumber >= settings.maximumSequenceNumber) {
      sequenceNumber = getProperty("sequenceNumberStart");
    }
    if (optionalSection || skipBlocks) {
      writeWords2("/", prefix + sequenceNumber, outputText);
    } else {
      writeWords2(prefix + sequenceNumber, outputText);
    }
    sequenceNumber += getProperty("sequenceNumberIncrement");
  } else {
    if (optionalSection || skipBlocks) {
      writeWords2("/", outputText);
    } else {
      writeWords(outputText);
    }
  }
}

validate(settings.comments, "Setting 'comments' is required but not defined.");
function formatComment(text) {
  var prefix = settings.comments.prefix;
  var suffix = settings.comments.suffix;
  var _permittedCommentChars = settings.comments.permittedCommentChars == undefined ? "" : settings.comments.permittedCommentChars;
  switch (settings.comments.outputFormat) {
  case "upperCase":
    text = text.toUpperCase();
    _permittedCommentChars = _permittedCommentChars.toUpperCase();
    break;
  case "lowerCase":
    text = text.toLowerCase();
    _permittedCommentChars = _permittedCommentChars.toLowerCase();
    break;
  case "ignoreCase":
    _permittedCommentChars = _permittedCommentChars.toUpperCase() + _permittedCommentChars.toLowerCase();
    break;
  default:
    error(localize("Unsupported option specified for setting 'comments.outputFormat'."));
  }
  if (_permittedCommentChars != "") {
    text = filterText(String(text), _permittedCommentChars);
  }
  text = String(text).substring(0, settings.comments.maximumLineLength - prefix.length - suffix.length);
  return text != "" ? prefix + text + suffix : "";
}

/**
  Output a comment.
*/
function writeComment(text) {
  if (!text) {
    return;
  }
  var comments = String(text).split(/\r?\n/);
  for (comment in comments) {
    var _comment = formatComment(comments[comment]);
    if (_comment) {
      if (getSetting("comments.showSequenceNumbers", false)) {
        writeBlock(_comment);
      } else {
        writeln(_comment);
      }
    }
  }
}

function onComment(text) {
  writeComment(text);
}

/**
  Writes the specified block - used for tool changes only.
*/
function writeToolBlock() {
  var show = getProperty("showSequenceNumbers");
  setProperty("showSequenceNumbers", (show == "true" || show == "toolChange") ? "true" : "false");
  writeBlock(arguments);
  setProperty("showSequenceNumbers", show);
  machineSimulation({/*x:toPreciseUnit(200, MM), y:toPreciseUnit(200, MM), coordinates:MACHINE,*/ mode:TOOLCHANGE}); // move machineSimulation to a tool change position
}

var skipBlocks = false;
var initialState = JSON.parse(JSON.stringify(state)); // save initial state
var optionalState = JSON.parse(JSON.stringify(state));
var saveCurrentSectionId = undefined;
function writeStartBlocks(isRequired, code) {
  var saveSkipBlocks = skipBlocks;
  var saveMainState = state; // save main state

  if (!isRequired) {
    if (!getProperty("safeStartAllOperations", false)) {
      return; // when safeStartAllOperations is disabled, dont output code and return
    }
    if (saveCurrentSectionId != getCurrentSectionId()) {
      saveCurrentSectionId = getCurrentSectionId();
      forceModals(); // force all modal variables when entering a new section
      optionalState = Object.create(initialState); // reset optionalState to initialState when entering a new section
    }
    skipBlocks = true; // if values are not required, but safeStartAllOperations is enabled - write following blocks as optional
    state = optionalState; // set state to optionalState if skipBlocks is true
    state.mainState = false;
  }
  code(); // writes out the code which is passed to this function as an argument

  state = saveMainState; // restore main state
  skipBlocks = saveSkipBlocks; // restore skipBlocks value
}

var pendingRadiusCompensation = -1;
function onRadiusCompensation() {
  pendingRadiusCompensation = radiusCompensation;
  if (pendingRadiusCompensation >= 0 && !getSetting("supportsRadiusCompensation", true)) {
    error(localize("Radius compensation mode is not supported."));
    return;
  }
}

function onPassThrough(text) {
  var commands = String(text).split(",");
  for (text in commands) {
    writeBlock(commands[text]);
  }
}

function forceModals() {
  if (arguments.length == 0) { // reset all modal variables listed below
    var modals = [
      "gMotionModal",
      "gPlaneModal",
      "gAbsIncModal",
      "gFeedModeModal",
      "feedOutput"
    ];
    if (operationNeedsSafeStart && (typeof currentSection != "undefined" && currentSection.isMultiAxis())) {
      modals.push("fourthAxisClamp", "fifthAxisClamp", "sixthAxisClamp");
    }
    for (var i = 0; i < modals.length; ++i) {
      if (typeof this[modals[i]] != "undefined") {
        this[modals[i]].reset();
      }
    }
  } else {
    for (var i in arguments) {
      arguments[i].reset(); // only reset the modal variable passed to this function
    }
  }
}

/** Helper function to be able to use a default value for settings which do not exist. */
function getSetting(setting, defaultValue) {
  var result = defaultValue;
  var keys = setting.split(".");
  var obj = settings;
  for (var i in keys) {
    if (obj[keys[i]] != undefined) { // setting does exist
      result = obj[keys[i]];
      if (typeof [keys[i]] === "object") {
        obj = obj[keys[i]];
        continue;
      }
    } else { // setting does not exist, use default value
      if (defaultValue != undefined) {
        result = defaultValue;
      } else {
        error("Setting '" + keys[i] + "' has no default value and/or does not exist.");
        return undefined;
      }
    }
  }
  return result;
}

function getForwardDirection(_section) {
  var forward = undefined;
  var _optimizeType = settings.workPlaneMethod && settings.workPlaneMethod.optimizeType;
  if (_section.isMultiAxis()) {
    forward = _section.workPlane.forward;
  } else if (!getSetting("workPlaneMethod.useTiltedWorkplane", false) && machineConfiguration.isMultiAxisConfiguration()) {
    if (_optimizeType == undefined) {
      var saveRotation = getRotation();
      getWorkPlaneMachineABC(_section, true);
      forward = getRotation().forward;
      setRotation(saveRotation); // reset rotation
    } else {
      var abc = getWorkPlaneMachineABC(_section, false);
      var forceAdjustment = settings.workPlaneMethod.optimizeType == OPTIMIZE_TABLES || settings.workPlaneMethod.optimizeType == OPTIMIZE_BOTH;
      forward = machineConfiguration.getOptimizedDirection(_section.workPlane.forward, abc, false, forceAdjustment);
    }
  } else {
    forward = getRotation().forward;
  }
  return forward;
}

function getRetractParameters() {
  var _arguments = typeof arguments[0] === "object" ? arguments[0].axes : arguments;
  var singleLine = arguments[0].singleLine == undefined ? true : arguments[0].singleLine;
  var words = []; // store all retracted axes in an array
  var retractAxes = new Array(false, false, false);
  var method = getProperty("safePositionMethod", "undefined");
  if (method == "clearanceHeight") {
    if (!is3D()) {
      error(localize("Safe retract option 'Clearance Height' is only supported when all operations are along the setup Z-axis."));
    }
    return undefined;
  }
  validate(settings.retract, "Setting 'retract' is required but not defined.");
  validate(_arguments.length != 0, "No axis specified for getRetractParameters().");
  for (i in _arguments) {
    retractAxes[_arguments[i]] = true;
  }
  if ((retractAxes[0] || retractAxes[1]) && !state.retractedZ) { // retract Z first before moving to X/Y home
    error(localize("Retracting in X/Y is not possible without being retracted in Z."));
    return undefined;
  }
  // special conditions
  if (retractAxes[0] || retractAxes[1]) {
    method = getSetting("retract.methodXY", method);
  }
  if (retractAxes[2]) {
    method = getSetting("retract.methodZ", method);
  }
  // define home positions
  var useZeroValues = (settings.retract.useZeroValues && settings.retract.useZeroValues.indexOf(method) != -1);
  var _xHome;
  var rgtPark = (getProperty("positionAtEnd") == "home" || getProperty("positionAtEnd") == "centerAtDoor") && !useZeroValues; // RGT E1003: end Y from post property, not the Fusion machine home (sim only)
  if (getProperty("positionAtEnd") == "home") {
    _xHome = !useZeroValues ? xyzFormat.format(toPreciseUnit(getProperty("parkX"), IN)) : toPreciseUnit(0, MM); // string: posted as-is, skipped by the sim
  } else if (getProperty("positionAtEnd") == "centerAtDoor" && hasParameter("part-upper-x") && hasParameter("part-lower-x")) {
    _xHome = "[#5021-#5041+" + xyzFormat.format((getParameter("part-upper-x") + getParameter("part-lower-x")) / 2) + "]";
  } else {
    _xHome = toPreciseUnit(0, MM);
  }
  var _yHome = rgtPark ? xyzFormat.format(toPreciseUnit(getProperty("parkY"), IN)) : (machineConfiguration.hasHomePositionY() && !useZeroValues ? machineConfiguration.getHomePositionY() : toPreciseUnit(0, MM));
  var _zHome = machineConfiguration.getRetractPlane() != 0 && !useZeroValues ? machineConfiguration.getRetractPlane() : toPreciseUnit(0, MM);
  for (var i = 0; i < _arguments.length; ++i) {
    switch (_arguments[i]) {
    case X:
      if (!state.retractedX) {
        words.push("X" + (typeof _xHome == "string" ? _xHome : xyzFormat.format(_xHome)));
        xOutput.reset();
        state.retractedX = true;
      }
      break;
    case Y:
      if (!state.retractedY) {
        words.push("Y" + (typeof _yHome == "string" ? _yHome : xyzFormat.format(_yHome)));
        yOutput.reset();
        state.retractedY = true;
      }
      break;
    case Z:
      if (!state.retractedZ) {
        words.push("Z" + xyzFormat.format(_zHome));
        zOutput.reset();
        state.retractedZ = true;
      }
      break;
    default:
      error(localize("Unsupported axis specified for getRetractParameters()."));
      return undefined;
    }
  }
  return {
    method     : method,
    retractAxes: retractAxes,
    words      : words,
    positions  : {
      x: retractAxes[0] ? _xHome : undefined,
      y: retractAxes[1] ? _yHome : undefined,
      z: retractAxes[2] ? _zHome : undefined},
    singleLine: singleLine};
}

/** Returns true when subprogram logic does exist into the post. */
function subprogramsAreSupported() {
  return typeof subprogramState != "undefined";
}

// Start of machine simulation connection move support
var debugSimulation = false; // enable to output debug information for connection move support in the NC program
var TCPON = "TCP ON";
var TCPOFF = "TCP OFF";
var TWPON = "TWP ON";
var TWPOFF = "TWP OFF";
var TOOLCHANGE = "TOOL CHANGE";
var RETRACTTOOLAXIS = "RETRACT TOOLAXIS";
var WORK = "WORK CS";
var MACHINE = "MACHINE CS";
var MIN = "MIN";
var MAX = "MAX";
var WARNING_NON_RANGE = [0, 1, 2];
var isTwpOn;
var isTcpOn;
/**
 * Helper function for connection moves in machine simulation.
 * @param {Object} parameters An object containing the desired options for machine simulation.
 * @note Available properties are:
 * @param {Number} x X axis position, alternatively use MIN or MAX to move to the axis limit
 * @param {Number} y Y axis position, alternatively use MIN or MAX to move to the axis limit
 * @param {Number} z Z axis position, alternatively use MIN or MAX to move to the axis limit
 * @param {Number} a A axis position (in radians)
 * @param {Number} b B axis position (in radians)
 * @param {Number} c C axis position (in radians)
 * @param {Number} feed desired feedrate, automatically set to high/current feedrate if not specified
 * @param {String} mode mode TCPON | TCPOFF | TWPON | TWPOFF | TOOLCHANGE | RETRACTTOOLAXIS
 * @param {String} coordinates WORK | MACHINE - if undefined, work coordinates will be used by default
 * @param {Number} eulerAngles the calculated Euler angles for the workplane
 * @example
  machineSimulation({a:abc.x, b:abc.y, c:abc.z, coordinates:MACHINE});
  machineSimulation({x:toPreciseUnit(200, MM), y:toPreciseUnit(200, MM), coordinates:MACHINE, mode:TOOLCHANGE});
*/
var rgtSimRotaryProgrammed = false; // RGT E1003
var rgtLastSimA = undefined; // RGT E1012: last A sent to the sim
function machineSimulation(parameters) {
  if (revision < 50198 || skipBlocks || (getSimulationStreamPath() == "" && !debugSimulation)) {
    return; // return when post kernel revision is lower than 50198 or when skipBlocks is enabled
  }
  // RGT E1003: the control moves A by the programmed number (A315 -> A45 goes back through 180, never over the top).
  // Fusion's sim defaults to the shortest way round, which shows A going over the top. Make the sim follow the program.
  // RGT E1014: direction is now a property. Default "shortest" = the way Steve's machine has always indexed (never upside down).
  var rgtProgrammed = getProperty("simRotaryDirection") == "programmed";
  if (!rgtProgrammed && typeof simulation.setRotaryToGoShortestDirection == "function") {
    simulation.setRotaryToGoShortestDirection();
    rgtSimRotaryProgrammed = true;
  } else if (rgtProgrammed && typeof simulation.setRotaryToGoProgrammedDirection == "function") { // RGT E1009: set on every sim call
    simulation.setRotaryToGoProgrammedDirection();
    rgtSimRotaryProgrammed = true;
  } else if (!rgtSimRotaryProgrammed) {
    warningOnce(localize("RGT: this Fusion version can't make the sim turn A the programmed way. The sim may show A going over the top even though the machine does not."), 9901);
    rgtSimRotaryProgrammed = true;
  }
  // RGT FIX 2026-10-02: Center-at-Door posts X as a macro expression ([#5021-#5041+...]) that only the control can evaluate.
  // Simulation cannot use a string, so skip that axis in the simulated move instead of erroring out.
  ["x", "y", "z"].forEach(function(k) {
    if (typeof parameters[k] == "string" && parameters[k] != MIN && parameters[k] != MAX) {
      parameters[k] = undefined;
    }
  });
  getAxisLimit = function(axis, limit) {
    validate(limit == MIN || limit == MAX, subst(localize("Invalid argument \"%1\" passed to the machineSimulation function."), limit));
    var range = axis.getRange();
    if (range.isNonRange()) {
      var axisLetters = ["X", "Y", "Z"];
      var warningMessage = subst(localize("An attempt was made to move the \"%1\" axis to its MIN/MAX limits during machine simulation, but its range is set to \"unlimited\"." + EOL +
        "A limited range must be set for the \"%1\" axis in the machine definition, or these motions will not be shown in machine simulation."), axisLetters[axis.getCoordinate()]);
      warningOnce(warningMessage, WARNING_NON_RANGE[axis.getCoordinate()]);
      return undefined;
    }
    return limit == MIN ? range.minimum : range.maximum;
  };
  var x = (isNaN(parameters.x) && parameters.x) ? getAxisLimit(machineConfiguration.getAxisX(), parameters.x) : parameters.x;
  var y = (isNaN(parameters.y) && parameters.y) ? getAxisLimit(machineConfiguration.getAxisY(), parameters.y) : parameters.y;
  var z = (isNaN(parameters.z) && parameters.z) ? getAxisLimit(machineConfiguration.getAxisZ(), parameters.z) : parameters.z;
  var rotaryAxesErrorMessage = localize("Invalid argument for rotary axes passed to the machineSimulation function. Only numerical values are supported.");
  var a = (isNaN(parameters.a) && parameters.a) ? error(rotaryAxesErrorMessage) : parameters.a;
  var b = (isNaN(parameters.b) && parameters.b) ? error(rotaryAxesErrorMessage) : parameters.b;
  var c = (isNaN(parameters.c) && parameters.c) ? error(rotaryAxesErrorMessage) : parameters.c;
  var coordinates = parameters.coordinates;
  var eulerAngles = parameters.eulerAngles;
  var feed = parameters.feed;
  if (feed === undefined && typeof gMotionModal !== "undefined") {
    feed = gMotionModal.getCurrent() !== 0;
  }
  var mode = parameters.mode;
  var performToolChange = mode == TOOLCHANGE;
  if (mode !== undefined && ![TCPON, TCPOFF, TWPON, TWPOFF, TOOLCHANGE, RETRACTTOOLAXIS].includes(mode)) {
    error(subst("Mode '%1' is not supported.", mode));
  }

  // mode takes precedence over TCP/TWP states
  var enableTCP = isTcpOn;
  var enableTWP = isTwpOn;
  if (mode === TCPON || mode === TCPOFF) {
    enableTCP = mode === TCPON;
  } else if (mode === TWPON || mode === TWPOFF) {
    enableTWP = mode === TWPON;
  } else {
    enableTCP = typeof state !== "undefined" && state.tcpIsActive;
    enableTWP = typeof state !== "undefined" && state.twpIsActive;
  }
  var disableTCP = !enableTCP;
  var disableTWP = !enableTWP;
  if (disableTWP) {
    simulation.setTWPModeOff();
    isTwpOn = false;
  }
  if (disableTCP) {
    simulation.setTCPModeOff();
    isTcpOn = false;
  }
  if (enableTCP) {
    simulation.setTCPModeOn();
    isTcpOn = true;
  }
  if (enableTWP) {
    if (settings.workPlaneMethod.eulerConvention == undefined) {
      simulation.setTWPModeAlignToCurrentPose();
    } else if (eulerAngles) {
      simulation.setTWPModeByEulerAngles(settings.workPlaneMethod.eulerConvention, eulerAngles.x, eulerAngles.y, eulerAngles.z);
    }
    isTwpOn = true;
  }
  if (mode == RETRACTTOOLAXIS) {
    simulation.retractAlongToolAxisToLimit();
  }

  if (debugSimulation) {
    writeln("  DEBUG" + JSON.stringify(parameters));
    writeln("  DEBUG" + JSON.stringify({isTwpOn:isTwpOn, isTcpOn:isTcpOn, feed:feed}));
  }

  // RGT E1012: the sim still takes the short way round on big A moves (A315 -> A0 shows +45 over the top).
  // Break any A move over 170 deg into steps of 90 deg or less, so even the short way follows the programmed direction.
  // Sim only - the posted program is unchanged.
  if (rgtProgrammed && a !== undefined && rgtLastSimA !== undefined && Math.abs(a - rgtLastSimA) > toRad(170)) { // RGT E1014: only in "programmed" mode
    var rgtSteps = Math.ceil(Math.abs(a - rgtLastSimA) / toRad(90));
    for (var rgtI = 1; rgtI < rgtSteps; ++rgtI) {
      simulation.setTargetA(rgtLastSimA + (a - rgtLastSimA) * rgtI / rgtSteps);
      simulation.setMotionToRapid();
      simulation.moveToTargetInMachineCoords();
    }
  }
  if (a !== undefined) {
    rgtLastSimA = a;
  }
  if (x !== undefined || y !== undefined || z !== undefined || a !== undefined || b !== undefined || c !== undefined) {
    if (x !== undefined) {simulation.setTargetX(x);}
    if (y !== undefined) {simulation.setTargetY(y);}
    if (z !== undefined) {simulation.setTargetZ(z);}
    if (a !== undefined) {simulation.setTargetA(a);}
    if (b !== undefined) {simulation.setTargetB(b);}
    if (c !== undefined) {simulation.setTargetC(c);}

    if (feed != undefined && feed) {
      simulation.setMotionToLinear();
      simulation.setFeedrate(typeof feed == "number" ? feed : feedOutput.getCurrent() == 0 ? highFeedrate : feedOutput.getCurrent());
    } else {
      simulation.setMotionToRapid();
    }

    if (coordinates != undefined && coordinates == MACHINE) {
      simulation.moveToTargetInMachineCoords();
    } else {
      simulation.moveToTargetInWorkCoords();
    }
  }
  if (performToolChange) {
    simulation.performToolChangeCycle();
    simulation.moveToTargetInMachineCoords();
  }
}
// <<<<< INCLUDED FROM include_files/commonFunctions.cpi
// >>>>> INCLUDED FROM include_files/defineWorkPlane.cpi
validate(settings.workPlaneMethod, "Setting 'workPlaneMethod' is required but not defined.");
function defineWorkPlane(_section, _setWorkPlane) {
  var abc = new Vector(0, 0, 0);
  if (settings.workPlaneMethod.forceMultiAxisIndexing || !is3D() || machineConfiguration.isMultiAxisConfiguration()) {
    if (isPolarModeActive()) {
      abc = getCurrentDirection();
    } else if (_section.isMultiAxis()) {
      forceWorkPlane();
      cancelTransformation();
      abc = _section.isOptimizedForMachine() ? _section.getInitialToolAxisABC() : _section.getGlobalInitialToolAxis();
    } else if (settings.workPlaneMethod.useTiltedWorkplane && settings.workPlaneMethod.eulerConvention != undefined) {
      if (settings.workPlaneMethod.eulerCalculationMethod == "machine" && machineConfiguration.isMultiAxisConfiguration()) {
        abc = machineConfiguration.getOrientation(getWorkPlaneMachineABC(_section, true)).getEuler2(settings.workPlaneMethod.eulerConvention);
      } else {
        abc = _section.workPlane.getEuler2(settings.workPlaneMethod.eulerConvention);
      }
    } else {
      abc = getWorkPlaneMachineABC(_section, true);
    }

    if (_setWorkPlane) {
      if (_section.isMultiAxis() || isPolarModeActive()) { // 4-5x simultaneous operations
        cancelWorkPlane();
        if (_section.isOptimizedForMachine()) {
          positionABC(abc, true);
        } else {
          setCurrentDirection(abc);
        }
      } else { // 3x and/or 3+2x operations
        setWorkPlane(abc);
      }
    }
  } else {
    var remaining = _section.workPlane;
    if (!isSameDirection(remaining.forward, new Vector(0, 0, 1))) {
      error(localize("Tool orientation is not supported."));
      return abc;
    }
    setRotation(remaining);
  }
  tcp.isSupportedByOperation = isTCPSupportedByOperation(_section);
  return abc;
}

function isTCPSupportedByOperation(_section) {
  var _tcp = _section.getOptimizedTCPMode() == OPTIMIZE_NONE;
  if (!_section.isMultiAxis() && (settings.workPlaneMethod.useTiltedWorkplane ||
    (machineConfiguration.isMultiAxisConfiguration() && settings.workPlaneMethod.optimizeType != undefined ?
      getWorkPlaneMachineABC(_section, false).isZero() : isSameDirection(machineConfiguration.getSpindleAxis(), getForwardDirection(_section))) ||
    settings.workPlaneMethod.optimizeType == OPTIMIZE_HEADS ||
    settings.workPlaneMethod.optimizeType == OPTIMIZE_TABLES ||
    settings.workPlaneMethod.optimizeType == OPTIMIZE_BOTH)) {
    _tcp = false;
  }
  return _tcp;
}
// <<<<< INCLUDED FROM include_files/defineWorkPlane.cpi
// >>>>> INCLUDED FROM include_files/getWorkPlaneMachineABC.cpi
validate(settings.machineAngles, "Setting 'machineAngles' is required but not defined.");
function getWorkPlaneMachineABC(_section, rotate) {
  var currentABC = isFirstSection() ? new Vector(0, 0, 0) : getCurrentABC();
  var abc = _section.getABCByPreference(machineConfiguration, _section.workPlane, currentABC, settings.machineAngles.controllingAxis, settings.machineAngles.type, settings.machineAngles.options);
  if (!isSameDirection(machineConfiguration.getDirection(abc), _section.workPlane.forward)) {
    error(localize("Orientation not supported."));
  }
  if (rotate) {
    if (settings.workPlaneMethod.optimizeType == undefined || settings.workPlaneMethod.useTiltedWorkplane) { // legacy
      var useTCP = false;
      var R = machineConfiguration.getRemainingOrientation(abc, _section.workPlane);
      setRotation(useTCP ? _section.workPlane : R);
    } else {
      if (!_section.isOptimizedForMachine()) {
        machineConfiguration.setToolLength(getSetting("workPlaneMethod.compensateToolLength", false) ? getBodyLength(_section.getTool()) : 0); // define the tool length for head adjustments
        _section.optimize3DPositionsByMachine(machineConfiguration, abc, settings.workPlaneMethod.optimizeType);
      }
    }
  }
  return abc;
}
// <<<<< INCLUDED FROM include_files/getWorkPlaneMachineABC.cpi
// >>>>> INCLUDED FROM include_files/positionABC.cpi
function positionABC(abc, force) {
  if (!machineConfiguration.isMultiAxisConfiguration()) {
    error("Function 'positionABC' can only be used with multi-axis machine configurations.");
  }
  if (typeof unwindABC == "function") {
    unwindABC(abc);
  }
  if (force) {
    forceABC();
  }
  if (rgtIndexCrossesBottom(abc.x)) { // RGT E1018: never let an index swing the L plate upside down
    positionABC(new Vector(0, abc.y, abc.z), true); // go through A0 (part up) first
  }
  var a = aOutput.format(rgtA(abc.x));
  var b = bOutput.format(abc.y);
  var c = cOutput.format(abc.z);
  if (a || b || c) {
    writeRetract(Z);
    if (getSetting("retract.homeXY.onIndexing", false)) {
      writeRetract(settings.retract.homeXY.onIndexing);
    }
    onCommand(COMMAND_UNLOCK_MULTI_AXIS);
    gMotionModal.reset();
    writeBlock(gMotionModal.format(0), a, b, c);
    setCurrentABC(abc); // required for machine simulation
    machineSimulation({a:abc.x, b:abc.y, c:abc.z, coordinates:MACHINE});
  }
}
// <<<<< INCLUDED FROM include_files/positionABC.cpi
// >>>>> INCLUDED FROM include_files/writeWCS.cpi
function writeWCS(section, wcsIsRequired) {
  if (section.workOffset != currentWorkOffset) {
    if (getSetting("workPlaneMethod.cancelTiltFirst", false) && wcsIsRequired) {
      cancelWorkPlane();
    }
    if (typeof forceWorkPlane == "function" && wcsIsRequired) {
      forceWorkPlane();
    }
    writeStartBlocks(wcsIsRequired, function () {
      writeBlock(section.wcs);
    });
    currentWorkOffset = section.workOffset;
    if (false && revision >= 50338 && getCurrentSectionId() > 0 && section.workOffset != getPreviousSection().workOffset) { // RGT E1013: OFF - same 44242 sim call broke sim/machining time on the U500 fork (X0929)
      simulation.activateWorkCoordsForNextOperation();
    }
  }
}
// <<<<< INCLUDED FROM include_files/writeWCS.cpi
// >>>>> INCLUDED FROM include_files/writeToolCall.cpi
function writeToolCall(tool, insertToolCall) {
  if (!isFirstSection()) {
    writeStartBlocks(!getProperty("safeStartAllOperations") && insertToolCall, function () {
      writeRetract(Z); // write optional Z retract before tool change if safeStartAllOperations is enabled
    });
  }
  writeStartBlocks(insertToolCall, function () {
    writeRetract(Z);
    if (getSetting("retract.homeXY.onToolChange", false)) {
      writeRetract(settings.retract.homeXY.onToolChange);
    }
    if (!isFirstSection() && insertToolCall) {
      if (typeof forceWorkPlane == "function") {
        forceWorkPlane();
      }
      onCommand(COMMAND_COOLANT_OFF); // turn off coolant on tool change
      if (typeof disableLengthCompensation == "function") {
        disableLengthCompensation(false);
      }
    }

    if (tool.manualToolChange) {
      onCommand(COMMAND_STOP);
      writeComment("MANUAL TOOL CHANGE TO T" + toolFormat.format(tool.number));
    } else {
      if (!isFirstSection() && getProperty("optionalStop") && insertToolCall) {
        onCommand(COMMAND_OPTIONAL_STOP);
      }
      onCommand(COMMAND_LOAD_TOOL);
    }
  });
  if (typeof forceModals == "function" && (insertToolCall || getProperty("safeStartAllOperations"))) {
    forceModals();
  }
}
// <<<<< INCLUDED FROM include_files/writeToolCall.cpi
// >>>>> INCLUDED FROM include_files/startSpindle.cpi
function startSpindle(tool, insertToolCall) {
  if (!noSpindle()) {
    var spindleSpeedIsRequired = insertToolCall || forceSpindleSpeed || isFirstSection() ||
      rpmFormat.areDifferent(spindleSpeed, sOutput.getCurrent()) ||
      (tool.clockwise != getPreviousSection().getTool().clockwise);

    writeStartBlocks(spindleSpeedIsRequired, function () {
      if (spindleSpeedIsRequired || operationNeedsSafeStart) {
        onCommand(COMMAND_START_SPINDLE);
      }
    });
  }
}
// <<<<< INCLUDED FROM include_files/startSpindle.cpi
// >>>>> INCLUDED FROM include_files/parametricFeeds.cpi
properties.useParametricFeed = {
  title      : "Parametric feed",
  description: "Specifies that the feedrates should be output using parameters.",
  group      : "preferences",
  type       : "boolean",
  value      : false,
  scope      : "post"
};
var activeMovements;
var currentFeedId;
validate(settings.parametricFeeds, "Setting 'parametricFeeds' is required but not defined.");
function initializeParametricFeeds(insertToolCall) {
  if (getProperty("useParametricFeed") && getParameter("operation-strategy") != "drill" && !currentSection.hasAnyCycle()) {
    if (!insertToolCall && activeMovements && (getCurrentSectionId() > 0) &&
      ((getPreviousSection().getPatternId() == currentSection.getPatternId()) && (currentSection.getPatternId() != 0))) {
      return; // use the current feeds
    }
  } else {
    activeMovements = undefined;
    return;
  }

  activeMovements = new Array();
  var movements = currentSection.getMovements();

  var id = 0;
  var activeFeeds = new Array();
  if (hasParameter("operation:tool_feedCutting")) {
    if (movements & ((1 << MOVEMENT_CUTTING) | (1 << MOVEMENT_LINK_TRANSITION) | (1 << MOVEMENT_EXTENDED))) {
      var feedContext = new FeedContext(id, localize("Cutting"), getParameter("operation:tool_feedCutting"));
      activeFeeds.push(feedContext);
      activeMovements[MOVEMENT_CUTTING] = feedContext;
      if (!hasParameter("operation:tool_feedTransition")) {
        activeMovements[MOVEMENT_LINK_TRANSITION] = feedContext;
      }
      activeMovements[MOVEMENT_EXTENDED] = feedContext;
    }
    ++id;
    if (movements & (1 << MOVEMENT_PREDRILL)) {
      feedContext = new FeedContext(id, localize("Predrilling"), getParameter("operation:tool_feedCutting"));
      activeMovements[MOVEMENT_PREDRILL] = feedContext;
      activeFeeds.push(feedContext);
    }
    ++id;
  }
  if (hasParameter("operation:finishFeedrate")) {
    if (movements & (1 << MOVEMENT_FINISH_CUTTING)) {
      var feedContext = new FeedContext(id, localize("Finish"), getParameter("operation:finishFeedrate"));
      activeFeeds.push(feedContext);
      activeMovements[MOVEMENT_FINISH_CUTTING] = feedContext;
    }
    ++id;
  } else if (hasParameter("operation:tool_feedCutting")) {
    if (movements & (1 << MOVEMENT_FINISH_CUTTING)) {
      var feedContext = new FeedContext(id, localize("Finish"), getParameter("operation:tool_feedCutting"));
      activeFeeds.push(feedContext);
      activeMovements[MOVEMENT_FINISH_CUTTING] = feedContext;
    }
    ++id;
  }
  if (hasParameter("operation:tool_feedEntry")) {
    if (movements & (1 << MOVEMENT_LEAD_IN)) {
      var feedContext = new FeedContext(id, localize("Entry"), getParameter("operation:tool_feedEntry"));
      activeFeeds.push(feedContext);
      activeMovements[MOVEMENT_LEAD_IN] = feedContext;
    }
    ++id;
  }
  if (hasParameter("operation:tool_feedExit")) {
    if (movements & (1 << MOVEMENT_LEAD_OUT)) {
      var feedContext = new FeedContext(id, localize("Exit"), getParameter("operation:tool_feedExit"));
      activeFeeds.push(feedContext);
      activeMovements[MOVEMENT_LEAD_OUT] = feedContext;
    }
    ++id;
  }
  if (hasParameter("operation:noEngagementFeedrate")) {
    if (movements & (1 << MOVEMENT_LINK_DIRECT)) {
      var feedContext = new FeedContext(id, localize("Direct"), getParameter("operation:noEngagementFeedrate"));
      activeFeeds.push(feedContext);
      activeMovements[MOVEMENT_LINK_DIRECT] = feedContext;
    }
    ++id;
  } else if (hasParameter("operation:tool_feedCutting") &&
             hasParameter("operation:tool_feedEntry") &&
             hasParameter("operation:tool_feedExit")) {
    if (movements & (1 << MOVEMENT_LINK_DIRECT)) {
      var feedContext = new FeedContext(id, localize("Direct"), Math.max(getParameter("operation:tool_feedCutting"), getParameter("operation:tool_feedEntry"), getParameter("operation:tool_feedExit")));
      activeFeeds.push(feedContext);
      activeMovements[MOVEMENT_LINK_DIRECT] = feedContext;
    }
    ++id;
  }
  if (hasParameter("operation:reducedFeedrate")) {
    if (movements & (1 << MOVEMENT_REDUCED)) {
      var feedContext = new FeedContext(id, localize("Reduced"), getParameter("operation:reducedFeedrate"));
      activeFeeds.push(feedContext);
      activeMovements[MOVEMENT_REDUCED] = feedContext;
    }
    ++id;
  }
  if (hasParameter("operation:tool_feedRamp")) {
    if (movements & ((1 << MOVEMENT_RAMP) | (1 << MOVEMENT_RAMP_HELIX) | (1 << MOVEMENT_RAMP_PROFILE) | (1 << MOVEMENT_RAMP_ZIG_ZAG))) {
      var feedContext = new FeedContext(id, localize("Ramping"), getParameter("operation:tool_feedRamp"));
      activeFeeds.push(feedContext);
      activeMovements[MOVEMENT_RAMP] = feedContext;
      activeMovements[MOVEMENT_RAMP_HELIX] = feedContext;
      activeMovements[MOVEMENT_RAMP_PROFILE] = feedContext;
      activeMovements[MOVEMENT_RAMP_ZIG_ZAG] = feedContext;
    }
    ++id;
  }
  if (hasParameter("operation:tool_feedPlunge")) {
    if (movements & (1 << MOVEMENT_PLUNGE)) {
      var feedContext = new FeedContext(id, localize("Plunge"), getParameter("operation:tool_feedPlunge"));
      activeFeeds.push(feedContext);
      activeMovements[MOVEMENT_PLUNGE] = feedContext;
    }
    ++id;
  }
  if (true) { // high feed
    if ((movements & (1 << MOVEMENT_HIGH_FEED)) || (highFeedMapping != HIGH_FEED_NO_MAPPING)) {
      var feed;
      if (hasParameter("operation:highFeedrateMode") && getParameter("operation:highFeedrateMode") != "disabled") {
        feed = getParameter("operation:highFeedrate");
      } else {
        feed = this.highFeedrate;
      }
      var feedContext = new FeedContext(id, localize("High Feed"), feed);
      activeFeeds.push(feedContext);
      activeMovements[MOVEMENT_HIGH_FEED] = feedContext;
      activeMovements[MOVEMENT_RAPID] = feedContext;
    }
    ++id;
  }
  if (hasParameter("operation:tool_feedTransition")) {
    if (movements & (1 << MOVEMENT_LINK_TRANSITION)) {
      var feedContext = new FeedContext(id, localize("Transition"), getParameter("operation:tool_feedTransition"));
      activeFeeds.push(feedContext);
      activeMovements[MOVEMENT_LINK_TRANSITION] = feedContext;
    }
    ++id;
  }

  for (var i = 0; i < activeFeeds.length; ++i) {
    var feedContext = activeFeeds[i];
    var feedDescription = typeof formatComment == "function" ? formatComment(feedContext.description) : feedContext.description;
    writeBlock(settings.parametricFeeds.feedAssignmentVariable + (settings.parametricFeeds.firstFeedParameter + feedContext.id) + "=" + feedFormat.format(feedContext.feed) + SP + feedDescription);
  }
}

function FeedContext(id, description, feed) {
  this.id = id;
  this.description = description;
  this.feed = feed;
}
// <<<<< INCLUDED FROM include_files/parametricFeeds.cpi
// >>>>> INCLUDED FROM include_files/coolant.cpi
var currentCoolantMode = COOLANT_OFF;
var coolantOff = undefined;
var isOptionalCoolant = false;
var forceCoolant = false;

function setCoolant(coolant) {
  var coolantCodes = getCoolantCodes(coolant);
  if (Array.isArray(coolantCodes)) {
    writeStartBlocks(!isOptionalCoolant, function () {
      if (settings.coolant.singleLineCoolant) {
        writeBlock(coolantCodes.join(getWordSeparator()));
      } else {
        for (var c in coolantCodes) {
          writeBlock(coolantCodes[c]);
        }
      }
    });
    return undefined;
  }
  return coolantCodes;
}

function getCoolantCodes(coolant, format) {
  if (!getProperty("useCoolant", true)) {
    return undefined; // coolant output is disabled by property if it exists
  }
  isOptionalCoolant = false;
  if (typeof operationNeedsSafeStart == "undefined") {
    operationNeedsSafeStart = false;
  }
  var multipleCoolantBlocks = new Array(); // create a formatted array to be passed into the outputted line
  var coolants = settings.coolant.coolants;
  if (!coolants) {
    error(localize("Coolants have not been defined."));
  }
  if (tool.type && tool.type == TOOL_PROBE) { // avoid coolant output for probing
    coolant = COOLANT_OFF;
  }
  if (coolant == currentCoolantMode) {
    if (operationNeedsSafeStart && coolant != COOLANT_OFF) {
      isOptionalCoolant = true;
    } else if (!forceCoolant || coolant == COOLANT_OFF) {
      return undefined; // coolant is already active
    }
  }
  if ((coolant != COOLANT_OFF) && (currentCoolantMode != COOLANT_OFF) && (coolantOff != undefined) && !forceCoolant && !isOptionalCoolant) {
    if (Array.isArray(coolantOff)) {
      for (var i in coolantOff) {
        multipleCoolantBlocks.push(coolantOff[i]);
      }
    } else {
      multipleCoolantBlocks.push(coolantOff);
    }
  }
  forceCoolant = false;

  var m;
  var coolantCodes = {};
  for (var c in coolants) { // find required coolant codes into the coolants array
    if (coolants[c].id == coolant) {
      coolantCodes.on = coolants[c].on;
      if (coolants[c].off != undefined) {
        coolantCodes.off = coolants[c].off;
        break;
      } else {
        for (var i in coolants) {
          if (coolants[i].id == COOLANT_OFF) {
            coolantCodes.off = coolants[i].off;
            break;
          }
        }
      }
    }
  }
  if (coolant == COOLANT_OFF) {
    m = !coolantOff ? coolantCodes.off : coolantOff; // use the default coolant off command when an 'off' value is not specified
  } else {
    coolantOff = coolantCodes.off;
    m = coolantCodes.on;
  }

  if (!m) {
    onUnsupportedCoolant(coolant);
    m = 9;
  } else {
    if (Array.isArray(m)) {
      for (var i in m) {
        multipleCoolantBlocks.push(m[i]);
      }
    } else {
      multipleCoolantBlocks.push(m);
    }
    currentCoolantMode = coolant;
    for (var i in multipleCoolantBlocks) {
      if (typeof multipleCoolantBlocks[i] == "number") {
        multipleCoolantBlocks[i] = mFormat.format(multipleCoolantBlocks[i]);
      }
    }
    if (format == undefined || format) {
      return multipleCoolantBlocks; // return the single formatted coolant value
    } else {
      return m; // return unformatted coolant value
    }
  }
  return undefined;
}
// <<<<< INCLUDED FROM include_files/coolant.cpi
// >>>>> INCLUDED FROM include_files/smoothing.cpi
// collected state below, do not edit
validate(settings.smoothing, "Setting 'smoothing' is required but not defined.");
var smoothing = {
  cancel     : false, // cancel tool length prior to update smoothing for this operation
  isActive   : false, // the current state of smoothing
  isAllowed  : false, // smoothing is allowed for this operation
  isDifferent: false, // tells if smoothing levels/tolerances/both are different between operations
  level      : -1, // the active level of smoothing
  tolerance  : -1, // the current operation tolerance
  force      : false // smoothing needs to be forced out in this operation
};

function initializeSmoothing() {
  var smoothingSettings = settings.smoothing;
  var previousLevel = smoothing.level;
  var previousTolerance = xyzFormat.getResultingValue(smoothing.tolerance);

  // format threshold parameters
  var thresholdRoughing = xyzFormat.getResultingValue(smoothingSettings.thresholdRoughing);
  var thresholdSemiFinishing = xyzFormat.getResultingValue(smoothingSettings.thresholdSemiFinishing);
  var thresholdFinishing = xyzFormat.getResultingValue(smoothingSettings.thresholdFinishing);

  // determine new smoothing levels and tolerances
  smoothing.level = parseInt(getProperty("accuracyOverride", "-9999"), 10);
  if ((smoothing.level == -9999) || isNaN(smoothing.level)) {
    smoothing.level = parseInt(getProperty("useSmoothing", "-1"), 10);
  }
  smoothing.level = isNaN(smoothing.level) ? -1 : smoothing.level;
  smoothing.tolerance = xyzFormat.getResultingValue(Math.max(getParameter("operation:tolerance", thresholdFinishing), 0));

  if (smoothing.level == 9999) {
    if (smoothingSettings.autoLevelCriteria == "stock") { // determine auto smoothing level based on stockToLeave
      var stockToLeave = xyzFormat.getResultingValue(getParameter("operation:stockToLeave", getParameter("operation:verticalStockToLeave", 0)));
      var verticalStockToLeave = xyzFormat.getResultingValue(getParameter("operation:verticalStockToLeave", stockToLeave));
      if (((stockToLeave >= thresholdRoughing) && (verticalStockToLeave >= thresholdRoughing)) || getParameter("operation:strategy", "") == "face") {
        smoothing.level = smoothingSettings.roughing; // set roughing level
      } else {
        if (((stockToLeave >= thresholdSemiFinishing) && (stockToLeave < thresholdRoughing)) &&
          ((verticalStockToLeave >= thresholdSemiFinishing) && (verticalStockToLeave < thresholdRoughing))) {
          smoothing.level = smoothingSettings.semi; // set semi level
        } else if (((stockToLeave >= thresholdFinishing) && (stockToLeave < thresholdSemiFinishing)) &&
          ((verticalStockToLeave >= thresholdFinishing) && (verticalStockToLeave < thresholdSemiFinishing))) {
          smoothing.level = smoothingSettings.semifinishing; // set semi-finishing level
        } else {
          smoothing.level = smoothingSettings.finishing; // set finishing level
        }
      }
    } else { // detemine auto smoothing level based on operation tolerance instead of stockToLeave
      if (smoothing.tolerance >= thresholdRoughing || getParameter("operation:strategy", "") == "face") {
        smoothing.level = smoothingSettings.roughing; // set roughing level
      } else {
        if (((smoothing.tolerance >= thresholdSemiFinishing) && (smoothing.tolerance < thresholdRoughing))) {
          smoothing.level = smoothingSettings.semi; // set semi level
        } else if (((smoothing.tolerance >= thresholdFinishing) && (smoothing.tolerance < thresholdSemiFinishing))) {
          smoothing.level = smoothingSettings.semifinishing; // set semi-finishing level
        } else {
          smoothing.level = smoothingSettings.finishing; // set finishing level
        }
      }
    }
  }

  if (smoothing.level == -1) { // useSmoothing is disabled
    smoothing.isAllowed = false;
  } else { // do not output smoothing for the following operations
    smoothing.isAllowed = !(currentSection.getTool().type == TOOL_PROBE || isDrillingCycle());
  }
  if (!smoothing.isAllowed) {
    smoothing.level = -1;
    smoothing.tolerance = -1;
  }

  switch (smoothingSettings.differenceCriteria) {
  case "level":
    smoothing.isDifferent = smoothing.level != previousLevel;
    break;
  case "tolerance":
    smoothing.isDifferent = smoothing.tolerance != previousTolerance;
    break;
  case "both":
    smoothing.isDifferent = smoothing.level != previousLevel || smoothing.tolerance != previousTolerance;
    break;
  default:
    error(localize("Unsupported smoothing criteria."));
    return;
  }

  // tool length compensation needs to be canceled when smoothing state/level changes
  if (smoothingSettings.cancelCompensation) {
    smoothing.cancel = !isFirstSection() && smoothing.isDifferent;
  }
}

function onMovement(movement) {
  if ((currentSection.strategy == "adaptive" || currentSection.strategy == "adaptive2d" || currentSection.strategy == "pocket2d") && getProperty("rapidTransitions")) {
    if (getProperty("smoothingMode") != "M298") {
      error(localize("Rapid transitions can only be used in M298 accuracy mode"));
    }
    if (movement == MOVEMENT_LEAD_IN || movement == MOVEMENT_LEAD_OUT || movement == MOVEMENT_LINK_DIRECT || movement == MOVEMENT_LINK_TRANSITION) {
      setSmoothing(false);
    } else {
      setSmoothing(smoothing.isAllowed);
    }
  }
}

function onParameter(name, value) {
  switch (name) {
  case "job-description":
    jobDescription = value;
    break;
  case "job-notes":
    if (!firstNote && getProperty("showNotes")) {
      writeln("");
      writeNotes("Setup. " + jobDescription);
      writeNotes(value);
    }
    firstNote = false;
    break;
  case "action":
    onAction(value);
    break;
  default:
    break;
  }
}

function onAction(action) {
  var sText = String(action).toUpperCase().split(":");
  if (sText.length != 2) {
    error(localize("Invalid action command: ") + action);
    return;
  }
  var param = sText[1];
  writeln("");

  switch (sText[0]) {
  case "ROTATE_WCS":
    param = parseChoice(param, "YES", "NO", "TRUE", "FALSE");
    if (param == undefined) {
      error(localize("Invalid ROTATE_WCS param. Use TRUE/FALSE"));
      return;
    } else if (param) {
      writeComment("ENABLE WCS ROTATION. ENSURE ROTATION PARAM UPDATED BEFORE THIS LINE");
      setProbeAngleMethod();
      if (probeVariables.compensationXY == undefined) {
        probeVariables.compensationXY = "X" + xyzFormat.format(0) + " Y" + xyzFormat.format(0);
      }
    } else {
      writeComment("DISABLE WCS ROTATION");
      probeVariables.outputRotationCodes = false;
      cancelWorkPlane();
    }
    break;
  default:
    error(localize("Invalid action parameter: ") + sText[0] + ":" + param);
    return;
  }
}

function parseChoice() {
  var stat = undefined;
  for (var i = 1; i < arguments.length; i++) {
    if (String(arguments[0]).toUpperCase() == String(arguments[i]).toUpperCase()) {
      if ((String(arguments[i]).toUpperCase() == "YES") || (String(arguments[i]).toUpperCase() == "TRUE")) {
        stat = true;
      } else if ((String(arguments[i]).toUpperCase() == "NO") || (String(arguments[i]).toUpperCase() == "FALSE")) {
        stat = false;
      } else {
        stat = i - 1;
        break;
      }
    }
  }
  return stat;
}

function writeStock() {
  if (hasGlobalParameter("stock")) {
    var x = xyzFormat.format(getGlobalParameter("stock-upper-x") - getGlobalParameter("stock-lower-x"));
    var y = xyzFormat.format(getGlobalParameter("stock-upper-y") - getGlobalParameter("stock-lower-y"));
    var z = xyzFormat.format(getGlobalParameter("stock-upper-z") - getGlobalParameter("stock-lower-z"));
    writeComment("Stock Size");
    writeComment("X" + x + " Y" + y + " Z" + z);
    writeln("");
    writeComment("WCS Location");
    writeComment("X Min " + xyzFormat.format(getGlobalParameter("stock-lower-x")) + " Max " + xyzFormat.format(getGlobalParameter("stock-upper-x")));
    writeComment("Y Min " + xyzFormat.format(getGlobalParameter("stock-lower-y")) + " Max " + xyzFormat.format(getGlobalParameter("stock-upper-y")));
    writeComment("Z Min " + xyzFormat.format(getGlobalParameter("stock-lower-z")) + " Max " + xyzFormat.format(getGlobalParameter("stock-upper-z")));
    writeln("");
  }
}

function writeNotes(text) {
  if (text) {
    var lines = String(text).split("\n");
    var r1 = new RegExp("^[\\s]+", "g");
    var r2 = new RegExp("[\\s]+$", "g");
    for (var line in lines) {
      var comment = lines[line].replace(r1, "").replace(r2, "");
      if (comment) {
        writeComment(comment);
      }
    }
  }
}
// <<<<< INCLUDED FROM include_files/smoothing.cpi
// >>>>> INCLUDED FROM include_files/writeProgramHeader.cpi
properties.writeMachine = {
  title      : "Write machine",
  description: "Output the machine settings in the header of the program.",
  group      : "formats",
  type       : "boolean",
  value      : true,
  scope      : "post"
};
properties.writeTools = {
  title      : "Write tool list",
  description: "Output a tool list in the header of the program.",
  group      : "formats",
  type       : "boolean",
  value      : true,
  scope      : "post"
};
function writeProgramHeader() {
  // dump machine configuration
  var vendor = machineConfiguration.getVendor();
  var model = machineConfiguration.getModel();
  var mDescription = machineConfiguration.getDescription();
  if (getProperty("writeMachine") && (vendor || model || mDescription)) {
    writeComment(localize("Machine"));
    if (vendor) {
      writeComment("  " + localize("vendor") + ": " + vendor);
    }
    if (model) {
      writeComment("  " + localize("model") + ": " + model);
    }
    if (mDescription) {
      writeComment("  " + localize("description") + ": " + mDescription);
    }
  }

  // dump tool information
  if (getProperty("writeTools")) {
    if (false) { // set to true to use the post kernel version of the tool list
      writeToolTable(TOOL_NUMBER_COL);
    } else {
      var zRanges = {};
      if (is3D()) {
        var numberOfSections = getNumberOfSections();
        for (var i = 0; i < numberOfSections; ++i) {
          var section = getSection(i);
          var zRange = section.getGlobalZRange();
          var tool = section.getTool();
          if (zRanges[tool.number]) {
            zRanges[tool.number].expandToRange(zRange);
          } else {
            zRanges[tool.number] = zRange;
          }
        }
      }
      var tools = getToolTable();
      if (tools.getNumberOfTools() > 0) {
        for (var i = 0; i < tools.getNumberOfTools(); ++i) {
          var tool = tools.getTool(i);
          var comment = (getProperty("toolAsName") ? "\"" + tool.description.toUpperCase() + "\"" : "T" + toolFormat.format(tool.number)) + " " +
          "D=" + xyzFormat.format(tool.diameter) + " " +
          localize("CR") + "=" + xyzFormat.format(tool.cornerRadius);
          if ((tool.taperAngle > 0) && (tool.taperAngle < Math.PI)) {
            comment += " " + localize("TAPER") + "=" + taperFormat.format(tool.taperAngle) + localize("deg");
          }
          if (zRanges[tool.number]) {
            comment += " - " + localize("ZMIN") + "=" + xyzFormat.format(zRanges[tool.number].getMinimum());
          }
          comment += " - " + getToolTypeName(tool.type);
          writeComment(comment);
        }
      }
    }
  }

  writeStock();
}
// <<<<< INCLUDED FROM include_files/writeProgramHeader.cpi

// >>>>> INCLUDED FROM include_files/onRapid_fanuc.cpi
function onRapid(_x, _y, _z) {
  var x = xOutput.format(_x);
  var y = yOutput.format(_y);
  var z = zOutput.format(_z);
  if (x || y || z) {
    if (pendingRadiusCompensation >= 0) {
      error(localize("Radius compensation mode cannot be changed at rapid traversal."));
      return;
    }
    if (settings.probing.probeOn && !productionMode) {
      protectedProbeMove(undefined, _x, _y, _z);
    } else {
      writeBlock(gMotionModal.format(0), x, y, z);
    }
    forceFeed();
  }
}
// <<<<< INCLUDED FROM include_files/onRapid_fanuc.cpi
// >>>>> INCLUDED FROM include_files/onLinear_fanuc.cpi
function onLinear(_x, _y, _z, feed) {
  if (pendingRadiusCompensation >= 0) {
    xOutput.reset();
    yOutput.reset();
  }
  var x = xOutput.format(_x);
  var y = yOutput.format(_y);
  var z = zOutput.format(_z);
  var f = getFeed(feed);
  if (x || y || z) {
    if (pendingRadiusCompensation >= 0) {
      pendingRadiusCompensation = -1;
      var d = getSetting("outputToolDiameterOffset", true) ? diameterOffsetFormat.format(tool.diameterOffset) : "";
      writeBlock(gPlaneModal.format(17));
      switch (radiusCompensation) {
      case RADIUS_COMPENSATION_LEFT:
        writeBlock(gMotionModal.format(1), gFormat.format(41), x, y, z, d, f);
        break;
      case RADIUS_COMPENSATION_RIGHT:
        writeBlock(gMotionModal.format(1), gFormat.format(42), x, y, z, d, f);
        break;
      default:
        writeBlock(gMotionModal.format(1), gFormat.format(40), x, y, z, f);
      }
    } else {
      writeBlock(gMotionModal.format(1), x, y, z, f);
    }
  } else if (f) {
    if (getNextRecord().isMotion()) { // try not to output feed without motion
      forceFeed(); // force feed on next line
    } else {
      writeBlock(gMotionModal.format(1), f);
    }
  }
}
// <<<<< INCLUDED FROM include_files/onLinear_fanuc.cpi
// >>>>> INCLUDED FROM include_files/onRapid5D_fanuc.cpi
function onRapid5D(_x, _y, _z, _a, _b, _c) {
  if (pendingRadiusCompensation >= 0) {
    error(localize("Radius compensation mode cannot be changed at rapid traversal."));
    return;
  }
  if (!currentSection.isOptimizedForMachine()) {
    forceXYZ();
  }
  var x = xOutput.format(_x);
  var y = yOutput.format(_y);
  var z = zOutput.format(_z);
  var a = currentSection.isOptimizedForMachine() ? aOutput.format(_a) : toolVectorOutputI.format(_a);
  var b = currentSection.isOptimizedForMachine() ? bOutput.format(_b) : toolVectorOutputJ.format(_b);
  var c = currentSection.isOptimizedForMachine() ? cOutput.format(_c) : toolVectorOutputK.format(_c);

  if (x || y || z || a || b || c) {
    writeBlock(gMotionModal.format(0), x, y, z, a, b, c);
    forceFeed();
  }
}
// <<<<< INCLUDED FROM include_files/onRapid5D_fanuc.cpi
// >>>>> INCLUDED FROM include_files/onLinear5D_fanuc.cpi
function onLinear5D(_x, _y, _z, _a, _b, _c, feed, feedMode) {
  if (pendingRadiusCompensation >= 0) {
    error(localize("Radius compensation cannot be activated/deactivated for 5-axis move."));
    return;
  }
  if (!currentSection.isOptimizedForMachine()) {
    forceXYZ();
  }
  var x = xOutput.format(_x);
  var y = yOutput.format(_y);
  var z = zOutput.format(_z);
  var a = currentSection.isOptimizedForMachine() ? aOutput.format(_a) : toolVectorOutputI.format(_a);
  var b = currentSection.isOptimizedForMachine() ? bOutput.format(_b) : toolVectorOutputJ.format(_b);
  var c = currentSection.isOptimizedForMachine() ? cOutput.format(_c) : toolVectorOutputK.format(_c);
  if (feedMode == FEED_INVERSE_TIME) {
    forceFeed();
  }
  var f = feedMode == FEED_INVERSE_TIME ? inverseTimeOutput.format(feed) : getFeed(feed);
  var fMode = feedMode == FEED_INVERSE_TIME ? 93 : getProperty("useG95") ? 95 : 94;

  if (x || y || z || a || b || c) {
    writeBlock(gFeedModeModal.format(fMode), gMotionModal.format(1), x, y, z, a, b, c, f);
  } else if (f) {
    if (getNextRecord().isMotion()) { // try not to output feed without motion
      forceFeed(); // force feed on next line
    } else {
      writeBlock(gFeedModeModal.format(fMode), gMotionModal.format(1), f);
    }
  }
}
// <<<<< INCLUDED FROM include_files/onLinear5D_fanuc.cpi
// >>>>> INCLUDED FROM include_files/onCircular_fanuc.cpi
function onCircular(clockwise, cx, cy, cz, x, y, z, feed) {
  if (pendingRadiusCompensation >= 0) {
    error(localize("Radius compensation cannot be activated/deactivated for a circular move."));
    return;
  }

  var start = getCurrentPosition();

  if (isFullCircle()) {
    if (getProperty("useRadius") || isHelical()) { // radius mode does not support full arcs
      linearize(tolerance);
      return;
    }
    switch (getCircularPlane()) {
    case PLANE_XY:
      writeBlock(gPlaneModal.format(17), gMotionModal.format(clockwise ? 2 : 3), iOutput.format(cx - start.x), jOutput.format(cy - start.y), getFeed(feed));
      break;
    case PLANE_ZX:
      writeBlock(gPlaneModal.format(18), gMotionModal.format(clockwise ? 2 : 3), iOutput.format(cx - start.x), kOutput.format(cz - start.z), getFeed(feed));
      break;
    case PLANE_YZ:
      writeBlock(gPlaneModal.format(19), gMotionModal.format(clockwise ? 2 : 3), jOutput.format(cy - start.y), kOutput.format(cz - start.z), getFeed(feed));
      break;
    default:
      linearize(tolerance);
    }
  } else if (!getProperty("useRadius")) {
    switch (getCircularPlane()) {
    case PLANE_XY:
      writeBlock(gPlaneModal.format(17), gMotionModal.format(clockwise ? 2 : 3), xOutput.format(x), yOutput.format(y), zOutput.format(z), iOutput.format(cx - start.x), jOutput.format(cy - start.y), getFeed(feed));
      break;
    case PLANE_ZX:
      writeBlock(gPlaneModal.format(18), gMotionModal.format(clockwise ? 2 : 3), xOutput.format(x), yOutput.format(y), zOutput.format(z), iOutput.format(cx - start.x), kOutput.format(cz - start.z), getFeed(feed));
      break;
    case PLANE_YZ:
      writeBlock(gPlaneModal.format(19), gMotionModal.format(clockwise ? 2 : 3), xOutput.format(x), yOutput.format(y), zOutput.format(z), jOutput.format(cy - start.y), kOutput.format(cz - start.z), getFeed(feed));
      break;
    default:
      if (getProperty("allow3DArcs")) {
        // make sure maximumCircularSweep is well below 360deg
        // we could use G02.4 or G03.4 - direction is calculated
        var ip = getPositionU(0.5);
        writeBlock(gMotionModal.format(clockwise ? 2.4 : 3.4), xOutput.format(ip.x), yOutput.format(ip.y), zOutput.format(ip.z), getFeed(feed));
        writeBlock(xOutput.format(x), yOutput.format(y), zOutput.format(z));
      } else {
        linearize(tolerance);
      }
    }
  } else { // use radius mode
    var r = getCircularRadius();
    if (toDeg(getCircularSweep()) > (180 + 1e-9)) {
      r = -r; // allow up to <360 deg arcs
    }
    switch (getCircularPlane()) {
    case PLANE_XY:
      writeBlock(gPlaneModal.format(17), gMotionModal.format(clockwise ? 2 : 3), xOutput.format(x), yOutput.format(y), zOutput.format(z), "R" + rFormat.format(r), getFeed(feed));
      break;
    case PLANE_ZX:
      writeBlock(gPlaneModal.format(18), gMotionModal.format(clockwise ? 2 : 3), xOutput.format(x), yOutput.format(y), zOutput.format(z), "R" + rFormat.format(r), getFeed(feed));
      break;
    case PLANE_YZ:
      writeBlock(gPlaneModal.format(19), gMotionModal.format(clockwise ? 2 : 3), xOutput.format(x), yOutput.format(y), zOutput.format(z), "R" + rFormat.format(r), getFeed(feed));
      break;
    default:
      if (getProperty("allow3DArcs")) {
        // make sure maximumCircularSweep is well below 360deg
        // we could use G02.4 or G03.4 - direction is calculated
        var ip = getPositionU(0.5);
        writeBlock(gMotionModal.format(clockwise ? 2.4 : 3.4), xOutput.format(ip.x), yOutput.format(ip.y), zOutput.format(ip.z), getFeed(feed));
        writeBlock(xOutput.format(x), yOutput.format(y), zOutput.format(z));
      } else {
        linearize(tolerance);
      }
    }
  }
}
// <<<<< INCLUDED FROM include_files/onCircular_fanuc.cpi
// >>>>> INCLUDED FROM include_files/workPlaneFunctions_fanuc.cpi
var gRotationModal = createOutputVariable({current : 69,
  onchange: function () {
    state.twpIsActive = gRotationModal.getCurrent() != 69;
    if (typeof probeVariables != "undefined") {
      probeVariables.outputRotationCodes = probeVariables.probeAngleMethod == "G68";
    }
    machineSimulation({}); // update machine simulation TWP state
  }}, gFormat);

var currentWorkPlaneABC = undefined;
function forceWorkPlane() {
  currentWorkPlaneABC = undefined;
}

function cancelWCSRotation() {
  if (typeof gRotationModal != "undefined" && gRotationModal.getCurrent() == 68) {
    cancelWorkPlane(true);
  }
}

function cancelWorkPlane(force) {
  if (typeof gRotationModal != "undefined") {
    if (force) {
      gRotationModal.reset();
    }
    var command = gRotationModal.format(69);
    if (command) {
      writeBlock(command); // cancel frame
      forceWorkPlane();
    }
  }
}

function setWorkPlane(abc) {
  if (!settings.workPlaneMethod.forceMultiAxisIndexing && is3D() && !machineConfiguration.isMultiAxisConfiguration()) {
    return; // ignore
  }
  var workplaneIsRequired = (currentWorkPlaneABC == undefined) ||
    abcFormat.areDifferent(abc.x, currentWorkPlaneABC.x) ||
    abcFormat.areDifferent(abc.y, currentWorkPlaneABC.y) ||
    abcFormat.areDifferent(abc.z, currentWorkPlaneABC.z);

  writeStartBlocks(workplaneIsRequired, function () {
    writeRetract(Z);
    if (getSetting("retract.homeXY.onIndexing", false)) {
      writeRetract(settings.retract.homeXY.onIndexing);
    }
    if ((state.lengthCompensationActive || state.tcpIsActive) && typeof disableLengthCompensation == "function") {
      disableLengthCompensation(); // cancel tool lenght compensation / TCP prior to output TWP
    }
    if (settings.workPlaneMethod.useTiltedWorkplane) {
      onCommand(COMMAND_UNLOCK_MULTI_AXIS);
      cancelWorkPlane();
      if (machineConfiguration.isMultiAxisConfiguration()) {
        var machineABC = abc.isNonZero() ? (currentSection.isMultiAxis() ? getCurrentDirection() : getWorkPlaneMachineABC(currentSection, false)) : abc;
        if (settings.workPlaneMethod.useABCPrepositioning || machineABC.isZero()) {
          positionABC(machineABC);
        } else {
          setCurrentABC(machineABC);
        }
      }
      if (abc.isNonZero() || !machineConfiguration.isMultiAxisConfiguration()) {
        gRotationModal.reset();
        writeBlock(
          gRotationModal.format(68.2), "X" + xyzFormat.format(currentSection.workOrigin.x), "Y" + xyzFormat.format(currentSection.workOrigin.y), "Z" + xyzFormat.format(currentSection.workOrigin.z),
          "I" + abcFormat.format(abc.x), "J" + abcFormat.format(abc.y), "K" + abcFormat.format(abc.z)
        ); // set frame
        writeBlock(gFormat.format(53.1)); // turn machine
        machineSimulation({a:getCurrentABC().x, b:getCurrentABC().y, c:getCurrentABC().z, coordinates:MACHINE, eulerAngles:abc});
      }
    } else {
      positionABC(abc, true);
    }
    if (!currentSection.isMultiAxis()) {
      onCommand(COMMAND_LOCK_MULTI_AXIS);
    }
    currentWorkPlaneABC = abc;
  });
}
// <<<<< INCLUDED FROM include_files/workPlaneFunctions_fanuc.cpi
// >>>>> INCLUDED FROM include_files/initialPositioning_fanuc.cpi
/**
 * Writes the initial positioning procedure for a section to get to the start position of the toolpath.
 * @param {Vector} position The initial position to move to
 * @param {boolean} isRequired true: Output full positioning, false: Output full positioning in optional state or output simple positioning only
 * @param {String} codes1 Allows to add additional code to the first positioning line
 * @param {String} codes2 Allows to add additional code to the second positioning line (if applicable)
 * @example
  var myVar1 = formatWords("T" + tool.number, currentSection.wcs);
  var myVar2 = getCoolantCodes(tool.coolant);
  writeInitialPositioning(initialPosition, isRequired, myVar1, myVar2);
*/
function writeInitialPositioning(position, isRequired, codes1, codes2) {
  var motionCode = {single:0, multi:0};
  switch (highFeedMapping) {
  case HIGH_FEED_MAP_ANY:
    motionCode = {single:1, multi:1}; // map all rapid traversals to high feed
    break;
  case HIGH_FEED_MAP_MULTI:
    motionCode = {single:0, multi:1}; // map rapid traversal along more than one axis to high feed
    break;
  }
  var feed = (highFeedMapping != HIGH_FEED_NO_MAPPING) ? getFeed(highFeedrate) : "";
  var hOffset = getSetting("outputToolLengthOffset", true) ? hFormat.format(tool.lengthOffset) : "";
  var additionalCodes = [formatWords(codes1), formatWords(codes2)];

  forceModals(gMotionModal);
  writeStartBlocks(isRequired, function() {
    var modalCodes = formatWords(gAbsIncModal.format(90), gPlaneModal.format(17));
    if (typeof disableLengthCompensation == "function") {
      disableLengthCompensation(!isRequired); // cancel tool length compensation prior to enabling it, required when switching G43/G43.4 modes
    }

    if (machineConfiguration.isHeadConfiguration()) { // head/head head/table kinematics
      cancelTransformation();
      var machineABC = currentSection.isMultiAxis() ? defineWorkPlane(currentSection, false) : getWorkPlaneMachineABC(currentSection, false);
      machineConfiguration.setToolLength(getSetting("workPlaneMethod.compensateToolLength", false) ? getBodyLength(currentSection.getTool()) : 0); // define the tool length for head adjustments
      var mode = currentSection.isOptimizedForMachine() ? TCP_XYZ_OPTIMIZED : TCP_XYZ;
      var globalPosition = getGlobalPosition(currentSection.getInitialPosition());
      var machinePosition = machineConfiguration.getOptimizedPosition(globalPosition, machineABC, mode, OPTIMIZE_BOTH, true);
      var prePosition = (currentSection.isOptimizedForMachine() || currentSection.isMultiAxis()) ? position :
        (settings.workPlaneMethod.useTiltedWorkplane && !tcp.isSupportedByMachine) ? machinePosition : globalPosition;

      cancelWorkPlane();
      positionABC(machineABC);
      if ((getSetting("workPlaneMethod.useTiltedWorkplane", false) && tcp.isSupportedByMachine && getCurrentDirection().isNonZero()) || tcp.isSupportedByOperation) {
        writeBlock(getOffsetCode(true), hOffset); // force TCP for prepositioning although the operation may not require it
      }
      writeBlock(modalCodes, gMotionModal.format(motionCode.multi), xOutput.format(prePosition.x), yOutput.format(prePosition.y), feed, additionalCodes[0]);
      machineSimulation({x:prePosition.x, y:prePosition.y});
      if (currentSection.isMultiAxis() || getSetting("headPositioningMethod", 0) == 1) {
        var lengthComp = state.lengthCompensationActive ? {code:undefined, hOffset:undefined} : {code:getOffsetCode(), hOffset:hOffset};
        writeBlock(modalCodes, gMotionModal.format(motionCode.single), lengthComp.code, zOutput.format(prePosition.z), lengthComp.hOffset, additionalCodes[1]);
        machineSimulation({z:prePosition.z});
      }

      if (!currentSection.isMultiAxis()) {
        if (state.tcpIsActive && !tcp.isSupportedByOperation && typeof disableLengthCompensation == "function") {
          disableLengthCompensation();
        }
        if (getSetting("workPlaneMethod.useTiltedWorkplane", false) && getCurrentDirection().isNonZero()) {
          var saveRetractedState = [state.retractedX, state.retractedY, state.retractedZ];
          state.retractedX = state.retractedY = state.retractedZ = true; // set retracted states to true to avoid retraction
          defineWorkPlane(currentSection, true); // apply workplane for the operation if TWP is supported
          [state.retractedX, state.retractedY, state.retractedZ] = saveRetractedState; // restore retracted states
        }
        if (!state.lengthCompensationActive) {
          if (state.twpIsActive) {
            forceXYZ();
          }
          if (getSetting("headPositioningMethod", 0) == 1) {
            writeBlock(modalCodes, gMotionModal.format(motionCode.multi), xOutput.format(position.x), yOutput.format(position.y));
            machineSimulation({x:position.x, y:position.y});
            writeBlock(modalCodes, gMotionModal.format(motionCode.single), getOffsetCode(), zOutput.format(position.z), hOffset);
            machineSimulation({z:position.z});
          } else {
            writeBlock(modalCodes, getOffsetCode(), gMotionModal.format(motionCode.single), xOutput.format(position.x), yOutput.format(position.y), zOutput.format(position.z), hOffset);
            machineSimulation({x:position.x, y:position.y, z:position.z});
          }
        }
      }
      forceFeed();
    } else {
      // multi axis prepositioning with TWP
      if (currentSection.isMultiAxis() && getSetting("workPlaneMethod.prepositionWithTWP", true) && getSetting("workPlaneMethod.useTiltedWorkplane", false) &&
        tcp.isSupportedByOperation && getCurrentDirection().isNonZero()) {
        var W = machineConfiguration.isMultiAxisConfiguration() ? machineConfiguration.getOrientation(getCurrentDirection()) :
          Matrix.getOrientationFromDirection(getCurrentDirection());
        var prePosition = W.getTransposed().multiply(position);
        var angles = W.getEuler2(settings.workPlaneMethod.eulerConvention);
        setWorkPlane(angles);
        writeBlock(modalCodes, gMotionModal.format(motionCode.multi), xOutput.format(prePosition.x), yOutput.format(prePosition.y), feed, additionalCodes[0]);
        machineSimulation({x:prePosition.x, y:prePosition.y});
        cancelWorkPlane();
        writeBlock(getOffsetCode(), hOffset, additionalCodes[1]); // omit Z-axis output is desired
        forceAny(); // required to output XYZ coordinates in the following line
      } else {
        writeBlock(modalCodes, gMotionModal.format(motionCode.multi), xOutput.format(position.x), yOutput.format(position.y), feed, additionalCodes[0]);
        machineSimulation({x:position.x, y:position.y});
        writeBlock(gMotionModal.format(motionCode.single), getOffsetCode(), zOutput.format(position.z), hOffset, additionalCodes[1]);
        machineSimulation(tcp.isSupportedByOperation ? {x:position.x, y:position.y, z:position.z} : {z:position.z});
      }
    }
    forceModals(gMotionModal);
    if (isRequired) {
      additionalCodes = []; // clear additionalCodes buffer
    }
  });

  validate(!validateLengthCompensation || state.lengthCompensationActive, "Tool length compensation is not active."); // make sure that lenght compensation is enabled
  if (!isRequired) { // simple positioning
    var modalCodes = formatWords(gAbsIncModal.format(90), gPlaneModal.format(17));
    if (!settings.probing.probeOn || productionMode) {
      forceXYZ();
      if (!state.retractedZ && xyzFormat.getResultingValue(getCurrentPosition().z) < xyzFormat.getResultingValue(position.z)) {
        writeBlock(modalCodes, gMotionModal.format(motionCode.single), zOutput.format(position.z), feed);
        machineSimulation({z:position.z});
      }
      writeBlock(modalCodes, gMotionModal.format(motionCode.multi), xOutput.format(position.x), yOutput.format(position.y), feed, additionalCodes);
      machineSimulation({x:position.x, y:position.y});
    } else {
      forceXYZ();
      writeBlock(modalCodes, feed, additionalCodes);
      protectedProbeMove(undefined, position.x, position.y, position.z);
      machineSimulation({x:position.x, y:position.y, z:position.z});
    }
  }
  if (machineConfiguration.isMultiAxisConfiguration() && !currentSection.isMultiAxis()) {
    onCommand(COMMAND_LOCK_MULTI_AXIS);
  }
}

Matrix.getOrientationFromDirection = function (ijk) {
  var forward = ijk;
  var unitZ = new Vector(0, 0, 1);
  var W;
  if (Math.abs(Vector.dot(forward, unitZ)) < 0.5) {
    var imX = Vector.cross(forward, unitZ).getNormalized();
    W = new Matrix(imX, Vector.cross(forward, imX), forward);
  } else {
    var imX = Vector.cross(new Vector(0, 1, 0), forward).getNormalized();
    W = new Matrix(imX, Vector.cross(forward, imX), forward);
  }
  return W;
};
// <<<<< INCLUDED FROM include_files/initialPositioning_fanuc.cpi
// >>>>> INCLUDED FROM include_files/getOffsetCode_fanuc.cpi
var toolLengthCompOutput = createOutputVariable({control : CONTROL_FORCE,
  onchange: function() {
    state.tcpIsActive = toolLengthCompOutput.getCurrent() == 43.4 || toolLengthCompOutput.getCurrent() == 43.5;
    state.lengthCompensationActive = toolLengthCompOutput.getCurrent() != 49;
    machineSimulation({}); // update machine simulation TCP state
  }
}, gFormat);

function getOffsetCode(forceTCP) {
  if (!getSetting("outputToolLengthCompensation", true) && toolLengthCompOutput.isEnabled()) {
    state.lengthCompensationActive = true; // always assume that length compensation is active
    toolLengthCompOutput.disable();
  }
  var offsetCode = 43;
  if (tcp.isSupportedByOperation || forceTCP) {
    offsetCode = machineConfiguration.isMultiAxisConfiguration() ? 43.4 : 43.5;
  }
  return toolLengthCompOutput.format(offsetCode);
}
// <<<<< INCLUDED FROM include_files/getOffsetCode_fanuc.cpi
// >>>>> INCLUDED FROM include_files/disableLengthCompensation_fanuc.cpi
function disableLengthCompensation(force) {
  if (state.lengthCompensationActive || force) {
    if (force) {
      toolLengthCompOutput.reset();
    }
    if (!getSetting("allowCancelTCPBeforeRetracting", false)) {
      validate(state.retractedZ, "Cannot cancel tool length compensation if the machine is not fully retracted.");
    }
    writeBlock(toolLengthCompOutput.format(49));
  }
}
// <<<<< INCLUDED FROM include_files/disableLengthCompensation_fanuc.cpi
// >>>>> INCLUDED FROM include_files/rewind.cpi
function onRewindMachineEntry(_a, _b, _c) {
  return false;
}

function onMoveToSafeRetractPosition() {
  if (!getSetting("allowCancelTCPBeforeRetracting", false)) {
    writeRetract(Z);
  }
  if (state.tcpIsActive) { // cancel TCP so that tool doesn't follow rotaries
    if (typeof setTCP == "function") {
      setTCP(false);
    } else {
      disableLengthCompensation(false);
    }
  }
  writeRetract(Z);
  if (getSetting("retract.homeXY.onIndexing", false)) {
    writeRetract(settings.retract.homeXY.onIndexing);
  }
}

/** Rotate axes to new position above reentry position */
function onRotateAxes(_x, _y, _z, _a, _b, _c) {
  // position rotary axes
  xOutput.disable();
  yOutput.disable();
  zOutput.disable();
  if (typeof unwindABC == "function") {
    unwindABC(new Vector(_a, _b, _c), false);
  }
  onRapid5D(_x, _y, _z, _a, _b, _c);
  setCurrentABC(new Vector(_a, _b, _c));
  machineSimulation({a:_a, b:_b, c:_c, coordinates:MACHINE});
  xOutput.enable();
  yOutput.enable();
  zOutput.enable();
  forceXYZ();
}

/** Return from safe position after indexing rotaries. */
function onReturnFromSafeRetractPosition(_x, _y, _z) {
  if (!machineConfiguration.isHeadConfiguration()) {
    writeInitialPositioning(new Vector(_x, _y, _z), true);
    if (highFeedMapping != HIGH_FEED_NO_MAPPING) {
      onLinear5D(_x, _y, _z, getCurrentDirection().x, getCurrentDirection().y, getCurrentDirection().z, highFeedrate);
    } else {
      onRapid5D(_x, _y, _z, getCurrentDirection().x, getCurrentDirection().y, getCurrentDirection().z);
    }
    machineSimulation({x:_x, y:_y, z:_z, a:getCurrentDirection().x, b:getCurrentDirection().y, c:getCurrentDirection().z});
  } else {
    if (tcp.isSupportedByOperation) {
      if (typeof setTCP == "function") {
        setTCP(true);
      } else {
        writeBlock(getOffsetCode(), hFormat.format(tool.lengthOffset));
      }
    }
    forceXYZ();
    xOutput.reset();
    yOutput.reset();
    zOutput.disable();
    if (highFeedMapping != HIGH_FEED_NO_MAPPING) {
      onLinear(_x, _y, _z, highFeedrate);
    } else {
      onRapid(_x, _y, _z);
    }
    machineSimulation({x:_x, y:_y});
    zOutput.enable();
    invokeOnRapid(_x, _y, _z);
  }
}
// <<<<< INCLUDED FROM include_files/rewind.cpi
// >>>>> INCLUDED FROM include_files/commonInspectionFunctions_fanuc.cpi
var macroFormat = createFormat({prefix:(typeof inspectionVariables == "undefined" ? "#" : inspectionVariables.localVariablePrefix), decimals:0});
var macroRoundingFormat = (unit == MM) ? "[53]" : "[44]";
var isDPRNTopen = false;

var WARNING_OUTDATED = 0;
var toolpathIdFormat = createFormat({decimals:5, type:FORMAT_REAL});
var patternInstances = new Array();
var initializePatternInstances = true; // initialize patternInstances array the first time inspectionGetToolpathId is called
function inspectionGetToolpathId(section) {
  if (initializePatternInstances) {
    for (var i = 0; i < getNumberOfSections(); ++i) {
      var _section = getSection(i);
      if (_section.getInternalPatternId) {
        var sectionId = _section.getId();
        var patternId = _section.getInternalPatternId();
        var isPatterned = _section.isPatterned && _section.isPatterned();
        var isMirrored = patternId != _section.getPatternId();
        if (isPatterned || isMirrored) {
          var isKnownPatternId = false;
          for (var j = 0; j < patternInstances.length; j++) {
            if (patternId == patternInstances[j].patternId) {
              patternInstances[j].patternIndex++;
              patternInstances[j].sections.push(sectionId);
              isKnownPatternId = true;
              break;
            }
          }
          if (!isKnownPatternId) {
            patternInstances.push({patternId:patternId, patternIndex:1, sections:[sectionId]});
          }
        }
      }
    }
    initializePatternInstances = false;
  }

  var _operationId = section.getParameter("autodeskcam:operation-id", "");
  var key = -1;
  for (k in patternInstances) {
    if (patternInstances[k].patternId == _operationId) {
      key = k;
      break;
    }
  }
  var _patternId = (key > -1) ? patternInstances[key].sections.indexOf(section.getId()) + 1 : 0;
  var _cycleId = cycle && ("cycleID" in cycle) ? cycle.cycleID : section.getParameter("cycleID", 0);
  if (isProbeOperation(section) && _cycleId == 0 && getGlobalParameter("product-id").toLowerCase().indexOf("fusion") > -1) {
    // we expect the cycleID to be non zero always for macro probing toolpaths, Fusion only
    warningOnce(localize("Outdated macro probing operations detected. Please regenerate all macro probing operations."), WARNING_OUTDATED);
  }
  if (_patternId > 99) {
    error(subst(localize("The maximum number of pattern instances is limited to 99" + EOL +
      "You need to split operation '%1' into separate pattern groups."
    ), section.getParameter("operation-comment", "")));
  }
  if (_cycleId > 99) {
    error(subst(localize("The maximum number of probing cycles is limited to 99" + EOL +
      "You need to split operation '%1' to multiple operations with less than 100 cycles in each operation."
    ), section.getParameter("operation-comment", "")));
  }
  return toolpathIdFormat.format(_operationId + (_cycleId * 0.01) + (_patternId * 0.0001) + 0.00001);
}

var localVariableStart = 19;
var localVariable = [
  macroFormat.format(localVariableStart + 1),
  macroFormat.format(localVariableStart + 2),
  macroFormat.format(localVariableStart + 3),
  macroFormat.format(localVariableStart + 4),
  macroFormat.format(localVariableStart + 5),
  macroFormat.format(localVariableStart + 6)
];

function defineLocalVariable(indx, value) {
  writeln(localVariable[indx - 1] + " = " + value);
}

function formatLocalVariable(prefix, indx, rnd) {
  return prefix + localVariable[indx - 1] + rnd;
}

function inspectionCreateResultsFileHeader() {
  if (isDPRNTopen) {
    if (!getProperty("singleResultsFile")) {
      writeln("DPRNT[END]");
      writeBlock("PCLOS");
      isDPRNTopen = false;
    }
  }

  if (isProbeOperation() && !printProbeResults()) {
    return; // if print results is not desired by probe/ probeWCS
  }

  if (!isDPRNTopen) {
    writeBlock("PCLOS");
    writeBlock("POPEN");
    // check for existence of none alphanumeric characters but not spaces
    var resFile;
    if (getProperty("singleResultsFile")) {
      resFile = getParameter("job-description") + "-RESULTS";
    } else {
      resFile = getParameter("operation-comment") + "-RESULTS";
    }
    resFile = resFile.replace(/:/g, "-");
    resFile = resFile.replace(/[^a-zA-Z0-9 -]/g, "");
    resFile = resFile.replace(/\s/g, "-");
    resFile = resFile.toUpperCase();
    writeln("DPRNT[START]");
    writeln("DPRNT[RESULTSFILE*" + resFile + "]");
    if (hasGlobalParameter("document-id")) {
      writeln("DPRNT[DOCUMENTID*" + getGlobalParameter("document-id").toUpperCase() + "]");
    }
    if (hasGlobalParameter("model-version")) {
      writeln("DPRNT[MODELVERSION*" + getGlobalParameter("model-version").toUpperCase() + "]");
    }
  }
  if (isProbeOperation() && printProbeResults()) {
    isDPRNTopen = true;
  }
}

function getPointNumber() {
  if (typeof inspectionWriteVariables == "function") {
    return (inspectionVariables.pointNumber);
  } else {
    return ("#122[60]");
  }
}

function inspectionWriteCADTransform() {
  var cadOrigin = currentSection.getModelOrigin();
  var cadWorkPlane = currentSection.getModelPlane().getTransposed();
  var cadEuler = cadWorkPlane.getEuler2(EULER_XYZ_S);
  defineLocalVariable(1, abcFormat.format(cadEuler.x));
  defineLocalVariable(2, abcFormat.format(cadEuler.y));
  defineLocalVariable(3, abcFormat.format(cadEuler.z));
  defineLocalVariable(4, xyzFormat.format(-cadOrigin.x));
  defineLocalVariable(5, xyzFormat.format(-cadOrigin.y));
  defineLocalVariable(6, xyzFormat.format(-cadOrigin.z));
  writeln(
    "DPRNT[G331" +
    "*N" + getPointNumber() +
    formatLocalVariable("*A", 1, macroRoundingFormat) +
    formatLocalVariable("*B", 2, macroRoundingFormat) +
    formatLocalVariable("*C", 3, macroRoundingFormat) +
    formatLocalVariable("*X", 4, macroRoundingFormat) +
    formatLocalVariable("*Y", 5, macroRoundingFormat) +
    formatLocalVariable("*Z", 6, macroRoundingFormat) +
    "]"
  );
}

function inspectionWriteWorkplaneTransform() {
  var orientation = machineConfiguration.isMultiAxisConfiguration() ? machineConfiguration.getOrientation(getCurrentDirection()) : currentSection.workPlane;
  var abc = orientation.getEuler2(EULER_XYZ_S);
  if (getProperty("useLiveConnection")) {
    liveConnectorInterface("WORKPLANE");
    writeln(inspectionVariables.liveConnectionWPA + " = " + abcFormat.format(abc.x));
    writeln(inspectionVariables.liveConnectionWPB + " = " + abcFormat.format(abc.y));
    writeln(inspectionVariables.liveConnectionWPC + " = " + abcFormat.format(abc.z));
    writeBlock("IF [" + inspectionVariables.workplaneStartAddress, "NE -1] GOTO" + skipNLines(2));
    writeBlock(inspectionVariables.workplaneStartAddress, "=", inspectionGetToolpathId(currentSection));
    writeBlock(" "); // do not remove, required for GOTO functionality
  }

  defineLocalVariable(1, abcFormat.format(abc.x));
  defineLocalVariable(2, abcFormat.format(abc.y));
  defineLocalVariable(3, abcFormat.format(abc.z));
  writeln("DPRNT[G330" +
    "*N" + getPointNumber() +
    formatLocalVariable("*A", 1, macroRoundingFormat) +
    formatLocalVariable("*B", 2, macroRoundingFormat) +
    formatLocalVariable("*C", 3, macroRoundingFormat) +
    "*X0*Y0*Z0*I0*R0]"
  );
}

function writeProbingToolpathInformation(cycleDepth) {
  writeln("DPRNT[TOOLPATHID*" + inspectionGetToolpathId(currentSection) + "]");
  if (isInspectionOperation()) {
    writeln("DPRNT[TOOLPATH*" + getParameter("operation-comment").toUpperCase().replace(/[()]/g, "") + "]");
  } else {
    defineLocalVariable(2, xyzFormat.format(cycleDepth));
    writeln(formatLocalVariable("DPRNT[CYCLEDEPTH*", 2, macroRoundingFormat + "]"));
  }
}
// <<<<< INCLUDED FROM include_files/commonInspectionFunctions_fanuc.cpi
// >>>>> INCLUDED FROM include_files/setProbeAngle_fanuc.cpi
function setProbeAngle() {
  if (probeVariables.outputRotationCodes) {
    validate(settings.probing.probeAngleVariables, localize("Setting 'probing.probeAngleVariables' is required for angular probing."));
    var probeAngleVariables = settings.probing.probeAngleVariables;
    var px = probeAngleVariables.x;
    var py = probeAngleVariables.y;
    var pz = probeAngleVariables.z;
    var pi = probeAngleVariables.i;
    var pj = probeAngleVariables.j;
    var pk = probeAngleVariables.k;
    var pr = probeAngleVariables.r;
    var baseParamG54x4 = probeAngleVariables.baseParamG54x4;
    var baseParamAxisRot = probeAngleVariables.baseParamAxisRot;
    var probeOutputWorkOffset = currentSection.probeWorkOffset;

    validate(probeOutputWorkOffset <= 6, "Angular Probing only supports work offsets 1-6.");
    if (probeVariables.probeAngleMethod == "G68" && (Vector.diff(currentSection.getGlobalInitialToolAxis(), new Vector(0, 0, 1)).length > 1e-4)) {
      error(localize("You cannot use multi axis toolpaths while G68 Rotation is in effect."));
    }
    var validateWorkOffset = false;
    switch (probeVariables.probeAngleMethod) {
    case "G54.4":
      var param = baseParamG54x4 + (probeOutputWorkOffset * 10);
      writeBlock("#" + param + "=" + px);
      writeBlock("#" + (param + 1) + "=" + py);
      writeBlock("#" + (param + 5) + "=" + pr);
      writeBlock(gFormat.format(54.4), "P" + probeOutputWorkOffset);
      break;
    case "G68":
      gRotationModal.reset();
      gAbsIncModal.reset();
      var xy = probeVariables.compensationXY || formatWords(formatCompensationParameter("X", px), formatCompensationParameter("Y", py));
      var probeRotationVariable = getProperty("probingType") == "Blum" ? "#143" : pr;
      writeBlock(
        gRotationModal.format(68), gAbsIncModal.format(90),
        xy,
        formatCompensationParameter("Z", pz),
        formatCompensationParameter("I", pi),
        formatCompensationParameter("J", pj),
        formatCompensationParameter("K", pk),
        formatCompensationParameter("R", probeRotationVariable)
      );
      validateWorkOffset = true;
      break;
    case "AXIS_ROT":
      var param = baseParamAxisRot + probeOutputWorkOffset * 20 + probeVariables.rotaryTableAxis + 4;
      writeBlock("#" + param + " = " + "[#" + param + " + " + pr + "]");
      forceWorkPlane(); // force workplane to rotate ABC in order to apply rotation offsets
      currentWorkOffset = undefined; // force WCS output to make use of updated parameters
      validateWorkOffset = true;
      break;
    default:
      error(localize("Angular Probing is not supported for this machine configuration."));
      return;
    }
    if (validateWorkOffset) {
      for (var i = currentSection.getId(); i < getNumberOfSections(); ++i) {
        if (getSection(i).workOffset != currentSection.workOffset) {
          error(localize("WCS offset cannot change while using angle rotation compensation."));
          return;
        }
      }
    }
    probeVariables.outputRotationCodes = false;
  }
}

function formatCompensationParameter(label, value) {
  return typeof value == "string" ? label + "[" + value + "]" : typeof value == "number" ? label + xyzFormat.format(value) : "";
}
// <<<<< INCLUDED FROM include_files/setProbeAngle_fanuc.cpi
// >>>>> INCLUDED FROM include_files/setProbeAngleMethod.cpi
function setProbeAngleMethod() {
  var axisRotIsSupported = false;
  var axes = [machineConfiguration.getAxisU(), machineConfiguration.getAxisV(), machineConfiguration.getAxisW()];
  for (var i = 0; i < axes.length; ++i) {
    if (axes[i].isEnabled() && isSameDirection((axes[i].getAxis()).getAbsolute(), new Vector(0, 0, 1)) && axes[i].isTable()) {
      axisRotIsSupported = true;
      if (settings.probing.probeAngleVariables.method == 0) { // Fanuc
        validate(i < 2, localize("Rotary table axis is invalid."));
        probeVariables.rotaryTableAxis = i;
      } else { // Haas
        probeVariables.rotaryTableAxis = axes[i].getCoordinate();
      }
      break;
    }
  }
  if (settings.probing.probeAngleMethod == undefined) {
    probeVariables.probeAngleMethod = axisRotIsSupported ? "AXIS_ROT" : getProperty("useG54x4") ? "G54.4" : "G68"; // automatic selection
  } else {
    probeVariables.probeAngleMethod = settings.probing.probeAngleMethod; // use probeAngleMethod from settings
    if (probeVariables.probeAngleMethod == "AXIS_ROT" && !axisRotIsSupported) {
      error(localize("Setting probeAngleMethod 'AXIS_ROT' is not supported on this machine."));
    }
  }
  probeVariables.outputRotationCodes = true;
}
// <<<<< INCLUDED FROM include_files/setProbeAngleMethod.cpi
