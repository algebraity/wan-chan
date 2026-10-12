import P_6_2.output_graph_raw_syndrome_cover_verification.Frame01Part040
import P_6_2.output_graph_raw_syndrome_cover_verification.Frames
import P_6_2.output_graph_raw_syndrome_cover_verification.NormalizedTargets
import P_6_2.output_graph_raw_syndrome_cover_verification.Checks
import P_6_2.output_graph_raw_syndrome_cover_verification.AdjacentListEvaluation
import P_6_2.output_graph_raw_syndrome_cover_verification.Frame01Part039
namespace TanukiP62.RawSyndromeCover.CertificateData
open CoordinateSwapEvaluation
set_option maxHeartbeats 0
set_option maxRecDepth 100000

theorem rawFrame01Block1280_adjacent_checked : adjacentBlockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) (familyProgram 1) rawFrame01Block1280=true := by decide +kernel
theorem rawFrame01Block1280_checked : blockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) rawFrame01Block1280=true := adjacent_block_sound 1 (by decide) rawFrame01Block1280 rawFrame01Block1280_adjacent_checked
theorem rawFrame01Block1280_size_checked : (rawFrame01Block1280.size==256)=true := by decide +kernel
theorem rawFrame01Block1280_boundary_checked : decide (rawFrame01Block1279[rawFrame01Block1279.size-1]!.singletonWord < rawFrame01Block1280[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame01Block1280_checked

theorem rawFrame01Block1281_adjacent_checked : adjacentBlockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) (familyProgram 1) rawFrame01Block1281=true := by decide +kernel
theorem rawFrame01Block1281_checked : blockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) rawFrame01Block1281=true := adjacent_block_sound 1 (by decide) rawFrame01Block1281 rawFrame01Block1281_adjacent_checked
theorem rawFrame01Block1281_size_checked : (rawFrame01Block1281.size==256)=true := by decide +kernel
theorem rawFrame01Block1281_boundary_checked : decide (rawFrame01Block1280[rawFrame01Block1280.size-1]!.singletonWord < rawFrame01Block1281[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame01Block1281_checked

theorem rawFrame01Block1282_adjacent_checked : adjacentBlockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) (familyProgram 1) rawFrame01Block1282=true := by decide +kernel
theorem rawFrame01Block1282_checked : blockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) rawFrame01Block1282=true := adjacent_block_sound 1 (by decide) rawFrame01Block1282 rawFrame01Block1282_adjacent_checked
theorem rawFrame01Block1282_size_checked : (rawFrame01Block1282.size==256)=true := by decide +kernel
theorem rawFrame01Block1282_boundary_checked : decide (rawFrame01Block1281[rawFrame01Block1281.size-1]!.singletonWord < rawFrame01Block1282[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame01Block1282_checked

theorem rawFrame01Block1283_adjacent_checked : adjacentBlockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) (familyProgram 1) rawFrame01Block1283=true := by decide +kernel
theorem rawFrame01Block1283_checked : blockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) rawFrame01Block1283=true := adjacent_block_sound 1 (by decide) rawFrame01Block1283 rawFrame01Block1283_adjacent_checked
theorem rawFrame01Block1283_size_checked : (rawFrame01Block1283.size==256)=true := by decide +kernel
theorem rawFrame01Block1283_boundary_checked : decide (rawFrame01Block1282[rawFrame01Block1282.size-1]!.singletonWord < rawFrame01Block1283[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame01Block1283_checked

theorem rawFrame01Block1284_adjacent_checked : adjacentBlockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) (familyProgram 1) rawFrame01Block1284=true := by decide +kernel
theorem rawFrame01Block1284_checked : blockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) rawFrame01Block1284=true := adjacent_block_sound 1 (by decide) rawFrame01Block1284 rawFrame01Block1284_adjacent_checked
theorem rawFrame01Block1284_size_checked : (rawFrame01Block1284.size==256)=true := by decide +kernel
theorem rawFrame01Block1284_boundary_checked : decide (rawFrame01Block1283[rawFrame01Block1283.size-1]!.singletonWord < rawFrame01Block1284[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame01Block1284_checked

theorem rawFrame01Block1285_adjacent_checked : adjacentBlockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) (familyProgram 1) rawFrame01Block1285=true := by decide +kernel
theorem rawFrame01Block1285_checked : blockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) rawFrame01Block1285=true := adjacent_block_sound 1 (by decide) rawFrame01Block1285 rawFrame01Block1285_adjacent_checked
theorem rawFrame01Block1285_size_checked : (rawFrame01Block1285.size==256)=true := by decide +kernel
theorem rawFrame01Block1285_boundary_checked : decide (rawFrame01Block1284[rawFrame01Block1284.size-1]!.singletonWord < rawFrame01Block1285[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame01Block1285_checked

theorem rawFrame01Block1286_adjacent_checked : adjacentBlockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) (familyProgram 1) rawFrame01Block1286=true := by decide +kernel
theorem rawFrame01Block1286_checked : blockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) rawFrame01Block1286=true := adjacent_block_sound 1 (by decide) rawFrame01Block1286 rawFrame01Block1286_adjacent_checked
theorem rawFrame01Block1286_size_checked : (rawFrame01Block1286.size==256)=true := by decide +kernel
theorem rawFrame01Block1286_boundary_checked : decide (rawFrame01Block1285[rawFrame01Block1285.size-1]!.singletonWord < rawFrame01Block1286[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame01Block1286_checked

theorem rawFrame01Block1287_adjacent_checked : adjacentBlockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) (familyProgram 1) rawFrame01Block1287=true := by decide +kernel
theorem rawFrame01Block1287_checked : blockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) rawFrame01Block1287=true := adjacent_block_sound 1 (by decide) rawFrame01Block1287 rawFrame01Block1287_adjacent_checked
theorem rawFrame01Block1287_size_checked : (rawFrame01Block1287.size==256)=true := by decide +kernel
theorem rawFrame01Block1287_boundary_checked : decide (rawFrame01Block1286[rawFrame01Block1286.size-1]!.singletonWord < rawFrame01Block1287[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame01Block1287_checked

theorem rawFrame01Block1288_adjacent_checked : adjacentBlockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) (familyProgram 1) rawFrame01Block1288=true := by decide +kernel
theorem rawFrame01Block1288_checked : blockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) rawFrame01Block1288=true := adjacent_block_sound 1 (by decide) rawFrame01Block1288 rawFrame01Block1288_adjacent_checked
theorem rawFrame01Block1288_size_checked : (rawFrame01Block1288.size==256)=true := by decide +kernel
theorem rawFrame01Block1288_boundary_checked : decide (rawFrame01Block1287[rawFrame01Block1287.size-1]!.singletonWord < rawFrame01Block1288[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame01Block1288_checked

theorem rawFrame01Block1289_adjacent_checked : adjacentBlockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) (familyProgram 1) rawFrame01Block1289=true := by decide +kernel
theorem rawFrame01Block1289_checked : blockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) rawFrame01Block1289=true := adjacent_block_sound 1 (by decide) rawFrame01Block1289 rawFrame01Block1289_adjacent_checked
theorem rawFrame01Block1289_size_checked : (rawFrame01Block1289.size==256)=true := by decide +kernel
theorem rawFrame01Block1289_boundary_checked : decide (rawFrame01Block1288[rawFrame01Block1288.size-1]!.singletonWord < rawFrame01Block1289[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame01Block1289_checked

theorem rawFrame01Block1290_adjacent_checked : adjacentBlockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) (familyProgram 1) rawFrame01Block1290=true := by decide +kernel
theorem rawFrame01Block1290_checked : blockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) rawFrame01Block1290=true := adjacent_block_sound 1 (by decide) rawFrame01Block1290 rawFrame01Block1290_adjacent_checked
theorem rawFrame01Block1290_size_checked : (rawFrame01Block1290.size==256)=true := by decide +kernel
theorem rawFrame01Block1290_boundary_checked : decide (rawFrame01Block1289[rawFrame01Block1289.size-1]!.singletonWord < rawFrame01Block1290[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame01Block1290_checked

theorem rawFrame01Block1291_adjacent_checked : adjacentBlockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) (familyProgram 1) rawFrame01Block1291=true := by decide +kernel
theorem rawFrame01Block1291_checked : blockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) rawFrame01Block1291=true := adjacent_block_sound 1 (by decide) rawFrame01Block1291 rawFrame01Block1291_adjacent_checked
theorem rawFrame01Block1291_size_checked : (rawFrame01Block1291.size==256)=true := by decide +kernel
theorem rawFrame01Block1291_boundary_checked : decide (rawFrame01Block1290[rawFrame01Block1290.size-1]!.singletonWord < rawFrame01Block1291[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame01Block1291_checked

theorem rawFrame01Block1292_adjacent_checked : adjacentBlockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) (familyProgram 1) rawFrame01Block1292=true := by decide +kernel
theorem rawFrame01Block1292_checked : blockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) rawFrame01Block1292=true := adjacent_block_sound 1 (by decide) rawFrame01Block1292 rawFrame01Block1292_adjacent_checked
theorem rawFrame01Block1292_size_checked : (rawFrame01Block1292.size==256)=true := by decide +kernel
theorem rawFrame01Block1292_boundary_checked : decide (rawFrame01Block1291[rawFrame01Block1291.size-1]!.singletonWord < rawFrame01Block1292[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame01Block1292_checked

theorem rawFrame01Block1293_adjacent_checked : adjacentBlockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) (familyProgram 1) rawFrame01Block1293=true := by decide +kernel
theorem rawFrame01Block1293_checked : blockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) rawFrame01Block1293=true := adjacent_block_sound 1 (by decide) rawFrame01Block1293 rawFrame01Block1293_adjacent_checked
theorem rawFrame01Block1293_size_checked : (rawFrame01Block1293.size==256)=true := by decide +kernel
theorem rawFrame01Block1293_boundary_checked : decide (rawFrame01Block1292[rawFrame01Block1292.size-1]!.singletonWord < rawFrame01Block1293[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame01Block1293_checked

theorem rawFrame01Block1294_adjacent_checked : adjacentBlockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) (familyProgram 1) rawFrame01Block1294=true := by decide +kernel
theorem rawFrame01Block1294_checked : blockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) rawFrame01Block1294=true := adjacent_block_sound 1 (by decide) rawFrame01Block1294 rawFrame01Block1294_adjacent_checked
theorem rawFrame01Block1294_size_checked : (rawFrame01Block1294.size==256)=true := by decide +kernel
theorem rawFrame01Block1294_boundary_checked : decide (rawFrame01Block1293[rawFrame01Block1293.size-1]!.singletonWord < rawFrame01Block1294[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame01Block1294_checked

theorem rawFrame01Block1295_adjacent_checked : adjacentBlockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) (familyProgram 1) rawFrame01Block1295=true := by decide +kernel
theorem rawFrame01Block1295_checked : blockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) rawFrame01Block1295=true := adjacent_block_sound 1 (by decide) rawFrame01Block1295 rawFrame01Block1295_adjacent_checked
theorem rawFrame01Block1295_size_checked : (rawFrame01Block1295.size==256)=true := by decide +kernel
theorem rawFrame01Block1295_boundary_checked : decide (rawFrame01Block1294[rawFrame01Block1294.size-1]!.singletonWord < rawFrame01Block1295[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame01Block1295_checked

theorem rawFrame01Block1296_adjacent_checked : adjacentBlockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) (familyProgram 1) rawFrame01Block1296=true := by decide +kernel
theorem rawFrame01Block1296_checked : blockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) rawFrame01Block1296=true := adjacent_block_sound 1 (by decide) rawFrame01Block1296 rawFrame01Block1296_adjacent_checked
theorem rawFrame01Block1296_size_checked : (rawFrame01Block1296.size==256)=true := by decide +kernel
theorem rawFrame01Block1296_boundary_checked : decide (rawFrame01Block1295[rawFrame01Block1295.size-1]!.singletonWord < rawFrame01Block1296[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame01Block1296_checked

theorem rawFrame01Block1297_adjacent_checked : adjacentBlockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) (familyProgram 1) rawFrame01Block1297=true := by decide +kernel
theorem rawFrame01Block1297_checked : blockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) rawFrame01Block1297=true := adjacent_block_sound 1 (by decide) rawFrame01Block1297 rawFrame01Block1297_adjacent_checked
theorem rawFrame01Block1297_size_checked : (rawFrame01Block1297.size==256)=true := by decide +kernel
theorem rawFrame01Block1297_boundary_checked : decide (rawFrame01Block1296[rawFrame01Block1296.size-1]!.singletonWord < rawFrame01Block1297[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame01Block1297_checked

theorem rawFrame01Block1298_adjacent_checked : adjacentBlockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) (familyProgram 1) rawFrame01Block1298=true := by decide +kernel
theorem rawFrame01Block1298_checked : blockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) rawFrame01Block1298=true := adjacent_block_sound 1 (by decide) rawFrame01Block1298 rawFrame01Block1298_adjacent_checked
theorem rawFrame01Block1298_size_checked : (rawFrame01Block1298.size==256)=true := by decide +kernel
theorem rawFrame01Block1298_boundary_checked : decide (rawFrame01Block1297[rawFrame01Block1297.size-1]!.singletonWord < rawFrame01Block1298[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame01Block1298_checked

theorem rawFrame01Block1299_adjacent_checked : adjacentBlockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) (familyProgram 1) rawFrame01Block1299=true := by decide +kernel
theorem rawFrame01Block1299_checked : blockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) rawFrame01Block1299=true := adjacent_block_sound 1 (by decide) rawFrame01Block1299 rawFrame01Block1299_adjacent_checked
theorem rawFrame01Block1299_size_checked : (rawFrame01Block1299.size==256)=true := by decide +kernel
theorem rawFrame01Block1299_boundary_checked : decide (rawFrame01Block1298[rawFrame01Block1298.size-1]!.singletonWord < rawFrame01Block1299[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame01Block1299_checked

theorem rawFrame01Block1300_adjacent_checked : adjacentBlockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) (familyProgram 1) rawFrame01Block1300=true := by decide +kernel
theorem rawFrame01Block1300_checked : blockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) rawFrame01Block1300=true := adjacent_block_sound 1 (by decide) rawFrame01Block1300 rawFrame01Block1300_adjacent_checked
theorem rawFrame01Block1300_size_checked : (rawFrame01Block1300.size==256)=true := by decide +kernel
theorem rawFrame01Block1300_boundary_checked : decide (rawFrame01Block1299[rawFrame01Block1299.size-1]!.singletonWord < rawFrame01Block1300[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame01Block1300_checked

theorem rawFrame01Block1301_adjacent_checked : adjacentBlockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) (familyProgram 1) rawFrame01Block1301=true := by decide +kernel
theorem rawFrame01Block1301_checked : blockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) rawFrame01Block1301=true := adjacent_block_sound 1 (by decide) rawFrame01Block1301 rawFrame01Block1301_adjacent_checked
theorem rawFrame01Block1301_size_checked : (rawFrame01Block1301.size==256)=true := by decide +kernel
theorem rawFrame01Block1301_boundary_checked : decide (rawFrame01Block1300[rawFrame01Block1300.size-1]!.singletonWord < rawFrame01Block1301[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame01Block1301_checked

theorem rawFrame01Block1302_adjacent_checked : adjacentBlockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) (familyProgram 1) rawFrame01Block1302=true := by decide +kernel
theorem rawFrame01Block1302_checked : blockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) rawFrame01Block1302=true := adjacent_block_sound 1 (by decide) rawFrame01Block1302 rawFrame01Block1302_adjacent_checked
theorem rawFrame01Block1302_size_checked : (rawFrame01Block1302.size==256)=true := by decide +kernel
theorem rawFrame01Block1302_boundary_checked : decide (rawFrame01Block1301[rawFrame01Block1301.size-1]!.singletonWord < rawFrame01Block1302[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame01Block1302_checked

theorem rawFrame01Block1303_adjacent_checked : adjacentBlockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) (familyProgram 1) rawFrame01Block1303=true := by decide +kernel
theorem rawFrame01Block1303_checked : blockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) rawFrame01Block1303=true := adjacent_block_sound 1 (by decide) rawFrame01Block1303 rawFrame01Block1303_adjacent_checked
theorem rawFrame01Block1303_size_checked : (rawFrame01Block1303.size==256)=true := by decide +kernel
theorem rawFrame01Block1303_boundary_checked : decide (rawFrame01Block1302[rawFrame01Block1302.size-1]!.singletonWord < rawFrame01Block1303[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame01Block1303_checked

theorem rawFrame01Block1304_adjacent_checked : adjacentBlockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) (familyProgram 1) rawFrame01Block1304=true := by decide +kernel
theorem rawFrame01Block1304_checked : blockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) rawFrame01Block1304=true := adjacent_block_sound 1 (by decide) rawFrame01Block1304 rawFrame01Block1304_adjacent_checked
theorem rawFrame01Block1304_size_checked : (rawFrame01Block1304.size==256)=true := by decide +kernel
theorem rawFrame01Block1304_boundary_checked : decide (rawFrame01Block1303[rawFrame01Block1303.size-1]!.singletonWord < rawFrame01Block1304[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame01Block1304_checked

theorem rawFrame01Block1305_adjacent_checked : adjacentBlockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) (familyProgram 1) rawFrame01Block1305=true := by decide +kernel
theorem rawFrame01Block1305_checked : blockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) rawFrame01Block1305=true := adjacent_block_sound 1 (by decide) rawFrame01Block1305 rawFrame01Block1305_adjacent_checked
theorem rawFrame01Block1305_size_checked : (rawFrame01Block1305.size==256)=true := by decide +kernel
theorem rawFrame01Block1305_boundary_checked : decide (rawFrame01Block1304[rawFrame01Block1304.size-1]!.singletonWord < rawFrame01Block1305[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame01Block1305_checked

theorem rawFrame01Block1306_adjacent_checked : adjacentBlockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) (familyProgram 1) rawFrame01Block1306=true := by decide +kernel
theorem rawFrame01Block1306_checked : blockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) rawFrame01Block1306=true := adjacent_block_sound 1 (by decide) rawFrame01Block1306 rawFrame01Block1306_adjacent_checked
theorem rawFrame01Block1306_size_checked : (rawFrame01Block1306.size==256)=true := by decide +kernel
theorem rawFrame01Block1306_boundary_checked : decide (rawFrame01Block1305[rawFrame01Block1305.size-1]!.singletonWord < rawFrame01Block1306[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame01Block1306_checked

theorem rawFrame01Block1307_adjacent_checked : adjacentBlockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) (familyProgram 1) rawFrame01Block1307=true := by decide +kernel
theorem rawFrame01Block1307_checked : blockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) rawFrame01Block1307=true := adjacent_block_sound 1 (by decide) rawFrame01Block1307 rawFrame01Block1307_adjacent_checked
theorem rawFrame01Block1307_size_checked : (rawFrame01Block1307.size==256)=true := by decide +kernel
theorem rawFrame01Block1307_boundary_checked : decide (rawFrame01Block1306[rawFrame01Block1306.size-1]!.singletonWord < rawFrame01Block1307[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame01Block1307_checked

theorem rawFrame01Block1308_adjacent_checked : adjacentBlockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) (familyProgram 1) rawFrame01Block1308=true := by decide +kernel
theorem rawFrame01Block1308_checked : blockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) rawFrame01Block1308=true := adjacent_block_sound 1 (by decide) rawFrame01Block1308 rawFrame01Block1308_adjacent_checked
theorem rawFrame01Block1308_size_checked : (rawFrame01Block1308.size==256)=true := by decide +kernel
theorem rawFrame01Block1308_boundary_checked : decide (rawFrame01Block1307[rawFrame01Block1307.size-1]!.singletonWord < rawFrame01Block1308[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame01Block1308_checked

theorem rawFrame01Block1309_adjacent_checked : adjacentBlockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) (familyProgram 1) rawFrame01Block1309=true := by decide +kernel
theorem rawFrame01Block1309_checked : blockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) rawFrame01Block1309=true := adjacent_block_sound 1 (by decide) rawFrame01Block1309 rawFrame01Block1309_adjacent_checked
theorem rawFrame01Block1309_size_checked : (rawFrame01Block1309.size==256)=true := by decide +kernel
theorem rawFrame01Block1309_boundary_checked : decide (rawFrame01Block1308[rawFrame01Block1308.size-1]!.singletonWord < rawFrame01Block1309[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame01Block1309_checked

theorem rawFrame01Block1310_adjacent_checked : adjacentBlockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) (familyProgram 1) rawFrame01Block1310=true := by decide +kernel
theorem rawFrame01Block1310_checked : blockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) rawFrame01Block1310=true := adjacent_block_sound 1 (by decide) rawFrame01Block1310 rawFrame01Block1310_adjacent_checked
theorem rawFrame01Block1310_size_checked : (rawFrame01Block1310.size==256)=true := by decide +kernel
theorem rawFrame01Block1310_boundary_checked : decide (rawFrame01Block1309[rawFrame01Block1309.size-1]!.singletonWord < rawFrame01Block1310[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame01Block1310_checked

theorem rawFrame01Block1311_adjacent_checked : adjacentBlockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) (familyProgram 1) rawFrame01Block1311=true := by decide +kernel
theorem rawFrame01Block1311_checked : blockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) rawFrame01Block1311=true := adjacent_block_sound 1 (by decide) rawFrame01Block1311 rawFrame01Block1311_adjacent_checked
theorem rawFrame01Block1311_size_checked : (rawFrame01Block1311.size==256)=true := by decide +kernel
theorem rawFrame01Block1311_boundary_checked : decide (rawFrame01Block1310[rawFrame01Block1310.size-1]!.singletonWord < rawFrame01Block1311[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame01Block1311_checked

end TanukiP62.RawSyndromeCover.CertificateData
