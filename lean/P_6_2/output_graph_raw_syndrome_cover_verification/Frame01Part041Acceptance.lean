import P_6_2.output_graph_raw_syndrome_cover_verification.Frame01Part041
import P_6_2.output_graph_raw_syndrome_cover_verification.Frames
import P_6_2.output_graph_raw_syndrome_cover_verification.NormalizedTargets
import P_6_2.output_graph_raw_syndrome_cover_verification.Checks
import P_6_2.output_graph_raw_syndrome_cover_verification.AdjacentListEvaluation
import P_6_2.output_graph_raw_syndrome_cover_verification.Frame01Part040
namespace TanukiP62.RawSyndromeCover.CertificateData
open CoordinateSwapEvaluation
set_option maxHeartbeats 0
set_option maxRecDepth 100000

theorem rawFrame01Block1312_adjacent_checked : adjacentBlockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) (familyProgram 1) rawFrame01Block1312=true := by decide +kernel
theorem rawFrame01Block1312_checked : blockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) rawFrame01Block1312=true := adjacent_block_sound 1 (by decide) rawFrame01Block1312 rawFrame01Block1312_adjacent_checked
theorem rawFrame01Block1312_size_checked : (rawFrame01Block1312.size==256)=true := by decide +kernel
theorem rawFrame01Block1312_boundary_checked : decide (rawFrame01Block1311[rawFrame01Block1311.size-1]!.singletonWord < rawFrame01Block1312[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame01Block1312_checked

theorem rawFrame01Block1313_adjacent_checked : adjacentBlockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) (familyProgram 1) rawFrame01Block1313=true := by decide +kernel
theorem rawFrame01Block1313_checked : blockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) rawFrame01Block1313=true := adjacent_block_sound 1 (by decide) rawFrame01Block1313 rawFrame01Block1313_adjacent_checked
theorem rawFrame01Block1313_size_checked : (rawFrame01Block1313.size==256)=true := by decide +kernel
theorem rawFrame01Block1313_boundary_checked : decide (rawFrame01Block1312[rawFrame01Block1312.size-1]!.singletonWord < rawFrame01Block1313[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame01Block1313_checked

theorem rawFrame01Block1314_adjacent_checked : adjacentBlockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) (familyProgram 1) rawFrame01Block1314=true := by decide +kernel
theorem rawFrame01Block1314_checked : blockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) rawFrame01Block1314=true := adjacent_block_sound 1 (by decide) rawFrame01Block1314 rawFrame01Block1314_adjacent_checked
theorem rawFrame01Block1314_size_checked : (rawFrame01Block1314.size==256)=true := by decide +kernel
theorem rawFrame01Block1314_boundary_checked : decide (rawFrame01Block1313[rawFrame01Block1313.size-1]!.singletonWord < rawFrame01Block1314[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame01Block1314_checked

theorem rawFrame01Block1315_adjacent_checked : adjacentBlockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) (familyProgram 1) rawFrame01Block1315=true := by decide +kernel
theorem rawFrame01Block1315_checked : blockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) rawFrame01Block1315=true := adjacent_block_sound 1 (by decide) rawFrame01Block1315 rawFrame01Block1315_adjacent_checked
theorem rawFrame01Block1315_size_checked : (rawFrame01Block1315.size==256)=true := by decide +kernel
theorem rawFrame01Block1315_boundary_checked : decide (rawFrame01Block1314[rawFrame01Block1314.size-1]!.singletonWord < rawFrame01Block1315[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame01Block1315_checked

theorem rawFrame01Block1316_adjacent_checked : adjacentBlockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) (familyProgram 1) rawFrame01Block1316=true := by decide +kernel
theorem rawFrame01Block1316_checked : blockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) rawFrame01Block1316=true := adjacent_block_sound 1 (by decide) rawFrame01Block1316 rawFrame01Block1316_adjacent_checked
theorem rawFrame01Block1316_size_checked : (rawFrame01Block1316.size==256)=true := by decide +kernel
theorem rawFrame01Block1316_boundary_checked : decide (rawFrame01Block1315[rawFrame01Block1315.size-1]!.singletonWord < rawFrame01Block1316[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame01Block1316_checked

theorem rawFrame01Block1317_adjacent_checked : adjacentBlockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) (familyProgram 1) rawFrame01Block1317=true := by decide +kernel
theorem rawFrame01Block1317_checked : blockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) rawFrame01Block1317=true := adjacent_block_sound 1 (by decide) rawFrame01Block1317 rawFrame01Block1317_adjacent_checked
theorem rawFrame01Block1317_size_checked : (rawFrame01Block1317.size==256)=true := by decide +kernel
theorem rawFrame01Block1317_boundary_checked : decide (rawFrame01Block1316[rawFrame01Block1316.size-1]!.singletonWord < rawFrame01Block1317[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame01Block1317_checked

theorem rawFrame01Block1318_adjacent_checked : adjacentBlockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) (familyProgram 1) rawFrame01Block1318=true := by decide +kernel
theorem rawFrame01Block1318_checked : blockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) rawFrame01Block1318=true := adjacent_block_sound 1 (by decide) rawFrame01Block1318 rawFrame01Block1318_adjacent_checked
theorem rawFrame01Block1318_size_checked : (rawFrame01Block1318.size==256)=true := by decide +kernel
theorem rawFrame01Block1318_boundary_checked : decide (rawFrame01Block1317[rawFrame01Block1317.size-1]!.singletonWord < rawFrame01Block1318[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame01Block1318_checked

theorem rawFrame01Block1319_adjacent_checked : adjacentBlockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) (familyProgram 1) rawFrame01Block1319=true := by decide +kernel
theorem rawFrame01Block1319_checked : blockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) rawFrame01Block1319=true := adjacent_block_sound 1 (by decide) rawFrame01Block1319 rawFrame01Block1319_adjacent_checked
theorem rawFrame01Block1319_size_checked : (rawFrame01Block1319.size==256)=true := by decide +kernel
theorem rawFrame01Block1319_boundary_checked : decide (rawFrame01Block1318[rawFrame01Block1318.size-1]!.singletonWord < rawFrame01Block1319[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame01Block1319_checked

theorem rawFrame01Block1320_adjacent_checked : adjacentBlockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) (familyProgram 1) rawFrame01Block1320=true := by decide +kernel
theorem rawFrame01Block1320_checked : blockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) rawFrame01Block1320=true := adjacent_block_sound 1 (by decide) rawFrame01Block1320 rawFrame01Block1320_adjacent_checked
theorem rawFrame01Block1320_size_checked : (rawFrame01Block1320.size==256)=true := by decide +kernel
theorem rawFrame01Block1320_boundary_checked : decide (rawFrame01Block1319[rawFrame01Block1319.size-1]!.singletonWord < rawFrame01Block1320[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame01Block1320_checked

theorem rawFrame01Block1321_adjacent_checked : adjacentBlockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) (familyProgram 1) rawFrame01Block1321=true := by decide +kernel
theorem rawFrame01Block1321_checked : blockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) rawFrame01Block1321=true := adjacent_block_sound 1 (by decide) rawFrame01Block1321 rawFrame01Block1321_adjacent_checked
theorem rawFrame01Block1321_size_checked : (rawFrame01Block1321.size==256)=true := by decide +kernel
theorem rawFrame01Block1321_boundary_checked : decide (rawFrame01Block1320[rawFrame01Block1320.size-1]!.singletonWord < rawFrame01Block1321[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame01Block1321_checked

theorem rawFrame01Block1322_adjacent_checked : adjacentBlockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) (familyProgram 1) rawFrame01Block1322=true := by decide +kernel
theorem rawFrame01Block1322_checked : blockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) rawFrame01Block1322=true := adjacent_block_sound 1 (by decide) rawFrame01Block1322 rawFrame01Block1322_adjacent_checked
theorem rawFrame01Block1322_size_checked : (rawFrame01Block1322.size==256)=true := by decide +kernel
theorem rawFrame01Block1322_boundary_checked : decide (rawFrame01Block1321[rawFrame01Block1321.size-1]!.singletonWord < rawFrame01Block1322[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame01Block1322_checked

theorem rawFrame01Block1323_adjacent_checked : adjacentBlockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) (familyProgram 1) rawFrame01Block1323=true := by decide +kernel
theorem rawFrame01Block1323_checked : blockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) rawFrame01Block1323=true := adjacent_block_sound 1 (by decide) rawFrame01Block1323 rawFrame01Block1323_adjacent_checked
theorem rawFrame01Block1323_size_checked : (rawFrame01Block1323.size==256)=true := by decide +kernel
theorem rawFrame01Block1323_boundary_checked : decide (rawFrame01Block1322[rawFrame01Block1322.size-1]!.singletonWord < rawFrame01Block1323[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame01Block1323_checked

theorem rawFrame01Block1324_adjacent_checked : adjacentBlockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) (familyProgram 1) rawFrame01Block1324=true := by decide +kernel
theorem rawFrame01Block1324_checked : blockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) rawFrame01Block1324=true := adjacent_block_sound 1 (by decide) rawFrame01Block1324 rawFrame01Block1324_adjacent_checked
theorem rawFrame01Block1324_size_checked : (rawFrame01Block1324.size==256)=true := by decide +kernel
theorem rawFrame01Block1324_boundary_checked : decide (rawFrame01Block1323[rawFrame01Block1323.size-1]!.singletonWord < rawFrame01Block1324[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame01Block1324_checked

theorem rawFrame01Block1325_adjacent_checked : adjacentBlockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) (familyProgram 1) rawFrame01Block1325=true := by decide +kernel
theorem rawFrame01Block1325_checked : blockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) rawFrame01Block1325=true := adjacent_block_sound 1 (by decide) rawFrame01Block1325 rawFrame01Block1325_adjacent_checked
theorem rawFrame01Block1325_size_checked : (rawFrame01Block1325.size==256)=true := by decide +kernel
theorem rawFrame01Block1325_boundary_checked : decide (rawFrame01Block1324[rawFrame01Block1324.size-1]!.singletonWord < rawFrame01Block1325[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame01Block1325_checked

theorem rawFrame01Block1326_adjacent_checked : adjacentBlockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) (familyProgram 1) rawFrame01Block1326=true := by decide +kernel
theorem rawFrame01Block1326_checked : blockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) rawFrame01Block1326=true := adjacent_block_sound 1 (by decide) rawFrame01Block1326 rawFrame01Block1326_adjacent_checked
theorem rawFrame01Block1326_size_checked : (rawFrame01Block1326.size==256)=true := by decide +kernel
theorem rawFrame01Block1326_boundary_checked : decide (rawFrame01Block1325[rawFrame01Block1325.size-1]!.singletonWord < rawFrame01Block1326[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame01Block1326_checked

theorem rawFrame01Block1327_adjacent_checked : adjacentBlockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) (familyProgram 1) rawFrame01Block1327=true := by decide +kernel
theorem rawFrame01Block1327_checked : blockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) rawFrame01Block1327=true := adjacent_block_sound 1 (by decide) rawFrame01Block1327 rawFrame01Block1327_adjacent_checked
theorem rawFrame01Block1327_size_checked : (rawFrame01Block1327.size==256)=true := by decide +kernel
theorem rawFrame01Block1327_boundary_checked : decide (rawFrame01Block1326[rawFrame01Block1326.size-1]!.singletonWord < rawFrame01Block1327[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame01Block1327_checked

theorem rawFrame01Block1328_adjacent_checked : adjacentBlockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) (familyProgram 1) rawFrame01Block1328=true := by decide +kernel
theorem rawFrame01Block1328_checked : blockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) rawFrame01Block1328=true := adjacent_block_sound 1 (by decide) rawFrame01Block1328 rawFrame01Block1328_adjacent_checked
theorem rawFrame01Block1328_size_checked : (rawFrame01Block1328.size==256)=true := by decide +kernel
theorem rawFrame01Block1328_boundary_checked : decide (rawFrame01Block1327[rawFrame01Block1327.size-1]!.singletonWord < rawFrame01Block1328[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame01Block1328_checked

theorem rawFrame01Block1329_adjacent_checked : adjacentBlockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) (familyProgram 1) rawFrame01Block1329=true := by decide +kernel
theorem rawFrame01Block1329_checked : blockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) rawFrame01Block1329=true := adjacent_block_sound 1 (by decide) rawFrame01Block1329 rawFrame01Block1329_adjacent_checked
theorem rawFrame01Block1329_size_checked : (rawFrame01Block1329.size==256)=true := by decide +kernel
theorem rawFrame01Block1329_boundary_checked : decide (rawFrame01Block1328[rawFrame01Block1328.size-1]!.singletonWord < rawFrame01Block1329[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame01Block1329_checked

theorem rawFrame01Block1330_adjacent_checked : adjacentBlockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) (familyProgram 1) rawFrame01Block1330=true := by decide +kernel
theorem rawFrame01Block1330_checked : blockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) rawFrame01Block1330=true := adjacent_block_sound 1 (by decide) rawFrame01Block1330 rawFrame01Block1330_adjacent_checked
theorem rawFrame01Block1330_size_checked : (rawFrame01Block1330.size==256)=true := by decide +kernel
theorem rawFrame01Block1330_boundary_checked : decide (rawFrame01Block1329[rawFrame01Block1329.size-1]!.singletonWord < rawFrame01Block1330[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame01Block1330_checked

theorem rawFrame01Block1331_adjacent_checked : adjacentBlockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) (familyProgram 1) rawFrame01Block1331=true := by decide +kernel
theorem rawFrame01Block1331_checked : blockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) rawFrame01Block1331=true := adjacent_block_sound 1 (by decide) rawFrame01Block1331 rawFrame01Block1331_adjacent_checked
theorem rawFrame01Block1331_size_checked : (rawFrame01Block1331.size==256)=true := by decide +kernel
theorem rawFrame01Block1331_boundary_checked : decide (rawFrame01Block1330[rawFrame01Block1330.size-1]!.singletonWord < rawFrame01Block1331[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame01Block1331_checked

theorem rawFrame01Block1332_adjacent_checked : adjacentBlockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) (familyProgram 1) rawFrame01Block1332=true := by decide +kernel
theorem rawFrame01Block1332_checked : blockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) rawFrame01Block1332=true := adjacent_block_sound 1 (by decide) rawFrame01Block1332 rawFrame01Block1332_adjacent_checked
theorem rawFrame01Block1332_size_checked : (rawFrame01Block1332.size==256)=true := by decide +kernel
theorem rawFrame01Block1332_boundary_checked : decide (rawFrame01Block1331[rawFrame01Block1331.size-1]!.singletonWord < rawFrame01Block1332[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame01Block1332_checked

theorem rawFrame01Block1333_adjacent_checked : adjacentBlockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) (familyProgram 1) rawFrame01Block1333=true := by decide +kernel
theorem rawFrame01Block1333_checked : blockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) rawFrame01Block1333=true := adjacent_block_sound 1 (by decide) rawFrame01Block1333 rawFrame01Block1333_adjacent_checked
theorem rawFrame01Block1333_size_checked : (rawFrame01Block1333.size==256)=true := by decide +kernel
theorem rawFrame01Block1333_boundary_checked : decide (rawFrame01Block1332[rawFrame01Block1332.size-1]!.singletonWord < rawFrame01Block1333[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame01Block1333_checked

theorem rawFrame01Block1334_adjacent_checked : adjacentBlockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) (familyProgram 1) rawFrame01Block1334=true := by decide +kernel
theorem rawFrame01Block1334_checked : blockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) rawFrame01Block1334=true := adjacent_block_sound 1 (by decide) rawFrame01Block1334 rawFrame01Block1334_adjacent_checked
theorem rawFrame01Block1334_size_checked : (rawFrame01Block1334.size==256)=true := by decide +kernel
theorem rawFrame01Block1334_boundary_checked : decide (rawFrame01Block1333[rawFrame01Block1333.size-1]!.singletonWord < rawFrame01Block1334[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame01Block1334_checked

theorem rawFrame01Block1335_adjacent_checked : adjacentBlockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) (familyProgram 1) rawFrame01Block1335=true := by decide +kernel
theorem rawFrame01Block1335_checked : blockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) rawFrame01Block1335=true := adjacent_block_sound 1 (by decide) rawFrame01Block1335 rawFrame01Block1335_adjacent_checked
theorem rawFrame01Block1335_size_checked : (rawFrame01Block1335.size==256)=true := by decide +kernel
theorem rawFrame01Block1335_boundary_checked : decide (rawFrame01Block1334[rawFrame01Block1334.size-1]!.singletonWord < rawFrame01Block1335[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame01Block1335_checked

theorem rawFrame01Block1336_adjacent_checked : adjacentBlockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) (familyProgram 1) rawFrame01Block1336=true := by decide +kernel
theorem rawFrame01Block1336_checked : blockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) rawFrame01Block1336=true := adjacent_block_sound 1 (by decide) rawFrame01Block1336 rawFrame01Block1336_adjacent_checked
theorem rawFrame01Block1336_size_checked : (rawFrame01Block1336.size==256)=true := by decide +kernel
theorem rawFrame01Block1336_boundary_checked : decide (rawFrame01Block1335[rawFrame01Block1335.size-1]!.singletonWord < rawFrame01Block1336[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame01Block1336_checked

theorem rawFrame01Block1337_adjacent_checked : adjacentBlockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) (familyProgram 1) rawFrame01Block1337=true := by decide +kernel
theorem rawFrame01Block1337_checked : blockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) rawFrame01Block1337=true := adjacent_block_sound 1 (by decide) rawFrame01Block1337 rawFrame01Block1337_adjacent_checked
theorem rawFrame01Block1337_size_checked : (rawFrame01Block1337.size==256)=true := by decide +kernel
theorem rawFrame01Block1337_boundary_checked : decide (rawFrame01Block1336[rawFrame01Block1336.size-1]!.singletonWord < rawFrame01Block1337[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame01Block1337_checked

theorem rawFrame01Block1338_adjacent_checked : adjacentBlockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) (familyProgram 1) rawFrame01Block1338=true := by decide +kernel
theorem rawFrame01Block1338_checked : blockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) rawFrame01Block1338=true := adjacent_block_sound 1 (by decide) rawFrame01Block1338 rawFrame01Block1338_adjacent_checked
theorem rawFrame01Block1338_size_checked : (rawFrame01Block1338.size==256)=true := by decide +kernel
theorem rawFrame01Block1338_boundary_checked : decide (rawFrame01Block1337[rawFrame01Block1337.size-1]!.singletonWord < rawFrame01Block1338[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame01Block1338_checked

theorem rawFrame01Block1339_adjacent_checked : adjacentBlockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) (familyProgram 1) rawFrame01Block1339=true := by decide +kernel
theorem rawFrame01Block1339_checked : blockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) rawFrame01Block1339=true := adjacent_block_sound 1 (by decide) rawFrame01Block1339 rawFrame01Block1339_adjacent_checked
theorem rawFrame01Block1339_size_checked : (rawFrame01Block1339.size==256)=true := by decide +kernel
theorem rawFrame01Block1339_boundary_checked : decide (rawFrame01Block1338[rawFrame01Block1338.size-1]!.singletonWord < rawFrame01Block1339[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame01Block1339_checked

theorem rawFrame01Block1340_adjacent_checked : adjacentBlockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) (familyProgram 1) rawFrame01Block1340=true := by decide +kernel
theorem rawFrame01Block1340_checked : blockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) rawFrame01Block1340=true := adjacent_block_sound 1 (by decide) rawFrame01Block1340 rawFrame01Block1340_adjacent_checked
theorem rawFrame01Block1340_size_checked : (rawFrame01Block1340.size==256)=true := by decide +kernel
theorem rawFrame01Block1340_boundary_checked : decide (rawFrame01Block1339[rawFrame01Block1339.size-1]!.singletonWord < rawFrame01Block1340[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame01Block1340_checked

theorem rawFrame01Block1341_adjacent_checked : adjacentBlockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) (familyProgram 1) rawFrame01Block1341=true := by decide +kernel
theorem rawFrame01Block1341_checked : blockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) rawFrame01Block1341=true := adjacent_block_sound 1 (by decide) rawFrame01Block1341 rawFrame01Block1341_adjacent_checked
theorem rawFrame01Block1341_size_checked : (rawFrame01Block1341.size==256)=true := by decide +kernel
theorem rawFrame01Block1341_boundary_checked : decide (rawFrame01Block1340[rawFrame01Block1340.size-1]!.singletonWord < rawFrame01Block1341[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame01Block1341_checked

theorem rawFrame01Block1342_adjacent_checked : adjacentBlockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) (familyProgram 1) rawFrame01Block1342=true := by decide +kernel
theorem rawFrame01Block1342_checked : blockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) rawFrame01Block1342=true := adjacent_block_sound 1 (by decide) rawFrame01Block1342 rawFrame01Block1342_adjacent_checked
theorem rawFrame01Block1342_size_checked : (rawFrame01Block1342.size==256)=true := by decide +kernel
theorem rawFrame01Block1342_boundary_checked : decide (rawFrame01Block1341[rawFrame01Block1341.size-1]!.singletonWord < rawFrame01Block1342[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame01Block1342_checked

theorem rawFrame01Block1343_adjacent_checked : adjacentBlockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) (familyProgram 1) rawFrame01Block1343=true := by decide +kernel
theorem rawFrame01Block1343_checked : blockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) rawFrame01Block1343=true := adjacent_block_sound 1 (by decide) rawFrame01Block1343 rawFrame01Block1343_adjacent_checked
theorem rawFrame01Block1343_size_checked : (rawFrame01Block1343.size==256)=true := by decide +kernel
theorem rawFrame01Block1343_boundary_checked : decide (rawFrame01Block1342[rawFrame01Block1342.size-1]!.singletonWord < rawFrame01Block1343[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame01Block1343_checked

end TanukiP62.RawSyndromeCover.CertificateData
