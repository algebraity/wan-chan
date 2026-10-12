import P_6_2.output_graph_raw_syndrome_cover_verification.Frame01Part042
import P_6_2.output_graph_raw_syndrome_cover_verification.Frames
import P_6_2.output_graph_raw_syndrome_cover_verification.NormalizedTargets
import P_6_2.output_graph_raw_syndrome_cover_verification.Checks
import P_6_2.output_graph_raw_syndrome_cover_verification.AdjacentListEvaluation
import P_6_2.output_graph_raw_syndrome_cover_verification.Frame01Part041
namespace TanukiP62.RawSyndromeCover.CertificateData
open CoordinateSwapEvaluation
set_option maxHeartbeats 0
set_option maxRecDepth 100000

theorem rawFrame01Block1344_adjacent_checked : adjacentBlockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) (familyProgram 1) rawFrame01Block1344=true := by decide +kernel
theorem rawFrame01Block1344_checked : blockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) rawFrame01Block1344=true := adjacent_block_sound 1 (by decide) rawFrame01Block1344 rawFrame01Block1344_adjacent_checked
theorem rawFrame01Block1344_size_checked : (rawFrame01Block1344.size==256)=true := by decide +kernel
theorem rawFrame01Block1344_boundary_checked : decide (rawFrame01Block1343[rawFrame01Block1343.size-1]!.singletonWord < rawFrame01Block1344[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame01Block1344_checked

theorem rawFrame01Block1345_adjacent_checked : adjacentBlockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) (familyProgram 1) rawFrame01Block1345=true := by decide +kernel
theorem rawFrame01Block1345_checked : blockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) rawFrame01Block1345=true := adjacent_block_sound 1 (by decide) rawFrame01Block1345 rawFrame01Block1345_adjacent_checked
theorem rawFrame01Block1345_size_checked : (rawFrame01Block1345.size==256)=true := by decide +kernel
theorem rawFrame01Block1345_boundary_checked : decide (rawFrame01Block1344[rawFrame01Block1344.size-1]!.singletonWord < rawFrame01Block1345[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame01Block1345_checked

theorem rawFrame01Block1346_adjacent_checked : adjacentBlockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) (familyProgram 1) rawFrame01Block1346=true := by decide +kernel
theorem rawFrame01Block1346_checked : blockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) rawFrame01Block1346=true := adjacent_block_sound 1 (by decide) rawFrame01Block1346 rawFrame01Block1346_adjacent_checked
theorem rawFrame01Block1346_size_checked : (rawFrame01Block1346.size==256)=true := by decide +kernel
theorem rawFrame01Block1346_boundary_checked : decide (rawFrame01Block1345[rawFrame01Block1345.size-1]!.singletonWord < rawFrame01Block1346[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame01Block1346_checked

theorem rawFrame01Block1347_adjacent_checked : adjacentBlockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) (familyProgram 1) rawFrame01Block1347=true := by decide +kernel
theorem rawFrame01Block1347_checked : blockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) rawFrame01Block1347=true := adjacent_block_sound 1 (by decide) rawFrame01Block1347 rawFrame01Block1347_adjacent_checked
theorem rawFrame01Block1347_size_checked : (rawFrame01Block1347.size==256)=true := by decide +kernel
theorem rawFrame01Block1347_boundary_checked : decide (rawFrame01Block1346[rawFrame01Block1346.size-1]!.singletonWord < rawFrame01Block1347[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame01Block1347_checked

theorem rawFrame01Block1348_adjacent_checked : adjacentBlockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) (familyProgram 1) rawFrame01Block1348=true := by decide +kernel
theorem rawFrame01Block1348_checked : blockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) rawFrame01Block1348=true := adjacent_block_sound 1 (by decide) rawFrame01Block1348 rawFrame01Block1348_adjacent_checked
theorem rawFrame01Block1348_size_checked : (rawFrame01Block1348.size==256)=true := by decide +kernel
theorem rawFrame01Block1348_boundary_checked : decide (rawFrame01Block1347[rawFrame01Block1347.size-1]!.singletonWord < rawFrame01Block1348[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame01Block1348_checked

theorem rawFrame01Block1349_adjacent_checked : adjacentBlockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) (familyProgram 1) rawFrame01Block1349=true := by decide +kernel
theorem rawFrame01Block1349_checked : blockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) rawFrame01Block1349=true := adjacent_block_sound 1 (by decide) rawFrame01Block1349 rawFrame01Block1349_adjacent_checked
theorem rawFrame01Block1349_size_checked : (rawFrame01Block1349.size==256)=true := by decide +kernel
theorem rawFrame01Block1349_boundary_checked : decide (rawFrame01Block1348[rawFrame01Block1348.size-1]!.singletonWord < rawFrame01Block1349[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame01Block1349_checked

theorem rawFrame01Block1350_adjacent_checked : adjacentBlockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) (familyProgram 1) rawFrame01Block1350=true := by decide +kernel
theorem rawFrame01Block1350_checked : blockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) rawFrame01Block1350=true := adjacent_block_sound 1 (by decide) rawFrame01Block1350 rawFrame01Block1350_adjacent_checked
theorem rawFrame01Block1350_size_checked : (rawFrame01Block1350.size==256)=true := by decide +kernel
theorem rawFrame01Block1350_boundary_checked : decide (rawFrame01Block1349[rawFrame01Block1349.size-1]!.singletonWord < rawFrame01Block1350[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame01Block1350_checked

theorem rawFrame01Block1351_adjacent_checked : adjacentBlockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) (familyProgram 1) rawFrame01Block1351=true := by decide +kernel
theorem rawFrame01Block1351_checked : blockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) rawFrame01Block1351=true := adjacent_block_sound 1 (by decide) rawFrame01Block1351 rawFrame01Block1351_adjacent_checked
theorem rawFrame01Block1351_size_checked : (rawFrame01Block1351.size==256)=true := by decide +kernel
theorem rawFrame01Block1351_boundary_checked : decide (rawFrame01Block1350[rawFrame01Block1350.size-1]!.singletonWord < rawFrame01Block1351[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame01Block1351_checked

theorem rawFrame01Block1352_adjacent_checked : adjacentBlockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) (familyProgram 1) rawFrame01Block1352=true := by decide +kernel
theorem rawFrame01Block1352_checked : blockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) rawFrame01Block1352=true := adjacent_block_sound 1 (by decide) rawFrame01Block1352 rawFrame01Block1352_adjacent_checked
theorem rawFrame01Block1352_size_checked : (rawFrame01Block1352.size==256)=true := by decide +kernel
theorem rawFrame01Block1352_boundary_checked : decide (rawFrame01Block1351[rawFrame01Block1351.size-1]!.singletonWord < rawFrame01Block1352[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame01Block1352_checked

theorem rawFrame01Block1353_adjacent_checked : adjacentBlockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) (familyProgram 1) rawFrame01Block1353=true := by decide +kernel
theorem rawFrame01Block1353_checked : blockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) rawFrame01Block1353=true := adjacent_block_sound 1 (by decide) rawFrame01Block1353 rawFrame01Block1353_adjacent_checked
theorem rawFrame01Block1353_size_checked : (rawFrame01Block1353.size==256)=true := by decide +kernel
theorem rawFrame01Block1353_boundary_checked : decide (rawFrame01Block1352[rawFrame01Block1352.size-1]!.singletonWord < rawFrame01Block1353[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame01Block1353_checked

theorem rawFrame01Block1354_adjacent_checked : adjacentBlockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) (familyProgram 1) rawFrame01Block1354=true := by decide +kernel
theorem rawFrame01Block1354_checked : blockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) rawFrame01Block1354=true := adjacent_block_sound 1 (by decide) rawFrame01Block1354 rawFrame01Block1354_adjacent_checked
theorem rawFrame01Block1354_size_checked : (rawFrame01Block1354.size==256)=true := by decide +kernel
theorem rawFrame01Block1354_boundary_checked : decide (rawFrame01Block1353[rawFrame01Block1353.size-1]!.singletonWord < rawFrame01Block1354[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame01Block1354_checked

theorem rawFrame01Block1355_adjacent_checked : adjacentBlockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) (familyProgram 1) rawFrame01Block1355=true := by decide +kernel
theorem rawFrame01Block1355_checked : blockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) rawFrame01Block1355=true := adjacent_block_sound 1 (by decide) rawFrame01Block1355 rawFrame01Block1355_adjacent_checked
theorem rawFrame01Block1355_size_checked : (rawFrame01Block1355.size==256)=true := by decide +kernel
theorem rawFrame01Block1355_boundary_checked : decide (rawFrame01Block1354[rawFrame01Block1354.size-1]!.singletonWord < rawFrame01Block1355[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame01Block1355_checked

theorem rawFrame01Block1356_adjacent_checked : adjacentBlockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) (familyProgram 1) rawFrame01Block1356=true := by decide +kernel
theorem rawFrame01Block1356_checked : blockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) rawFrame01Block1356=true := adjacent_block_sound 1 (by decide) rawFrame01Block1356 rawFrame01Block1356_adjacent_checked
theorem rawFrame01Block1356_size_checked : (rawFrame01Block1356.size==256)=true := by decide +kernel
theorem rawFrame01Block1356_boundary_checked : decide (rawFrame01Block1355[rawFrame01Block1355.size-1]!.singletonWord < rawFrame01Block1356[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame01Block1356_checked

theorem rawFrame01Block1357_adjacent_checked : adjacentBlockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) (familyProgram 1) rawFrame01Block1357=true := by decide +kernel
theorem rawFrame01Block1357_checked : blockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) rawFrame01Block1357=true := adjacent_block_sound 1 (by decide) rawFrame01Block1357 rawFrame01Block1357_adjacent_checked
theorem rawFrame01Block1357_size_checked : (rawFrame01Block1357.size==256)=true := by decide +kernel
theorem rawFrame01Block1357_boundary_checked : decide (rawFrame01Block1356[rawFrame01Block1356.size-1]!.singletonWord < rawFrame01Block1357[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame01Block1357_checked

theorem rawFrame01Block1358_adjacent_checked : adjacentBlockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) (familyProgram 1) rawFrame01Block1358=true := by decide +kernel
theorem rawFrame01Block1358_checked : blockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) rawFrame01Block1358=true := adjacent_block_sound 1 (by decide) rawFrame01Block1358 rawFrame01Block1358_adjacent_checked
theorem rawFrame01Block1358_size_checked : (rawFrame01Block1358.size==256)=true := by decide +kernel
theorem rawFrame01Block1358_boundary_checked : decide (rawFrame01Block1357[rawFrame01Block1357.size-1]!.singletonWord < rawFrame01Block1358[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame01Block1358_checked

theorem rawFrame01Block1359_adjacent_checked : adjacentBlockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) (familyProgram 1) rawFrame01Block1359=true := by decide +kernel
theorem rawFrame01Block1359_checked : blockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) rawFrame01Block1359=true := adjacent_block_sound 1 (by decide) rawFrame01Block1359 rawFrame01Block1359_adjacent_checked
theorem rawFrame01Block1359_size_checked : (rawFrame01Block1359.size==256)=true := by decide +kernel
theorem rawFrame01Block1359_boundary_checked : decide (rawFrame01Block1358[rawFrame01Block1358.size-1]!.singletonWord < rawFrame01Block1359[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame01Block1359_checked

theorem rawFrame01Block1360_adjacent_checked : adjacentBlockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) (familyProgram 1) rawFrame01Block1360=true := by decide +kernel
theorem rawFrame01Block1360_checked : blockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) rawFrame01Block1360=true := adjacent_block_sound 1 (by decide) rawFrame01Block1360 rawFrame01Block1360_adjacent_checked
theorem rawFrame01Block1360_size_checked : (rawFrame01Block1360.size==256)=true := by decide +kernel
theorem rawFrame01Block1360_boundary_checked : decide (rawFrame01Block1359[rawFrame01Block1359.size-1]!.singletonWord < rawFrame01Block1360[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame01Block1360_checked

theorem rawFrame01Block1361_adjacent_checked : adjacentBlockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) (familyProgram 1) rawFrame01Block1361=true := by decide +kernel
theorem rawFrame01Block1361_checked : blockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) rawFrame01Block1361=true := adjacent_block_sound 1 (by decide) rawFrame01Block1361 rawFrame01Block1361_adjacent_checked
theorem rawFrame01Block1361_size_checked : (rawFrame01Block1361.size==256)=true := by decide +kernel
theorem rawFrame01Block1361_boundary_checked : decide (rawFrame01Block1360[rawFrame01Block1360.size-1]!.singletonWord < rawFrame01Block1361[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame01Block1361_checked

theorem rawFrame01Block1362_adjacent_checked : adjacentBlockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) (familyProgram 1) rawFrame01Block1362=true := by decide +kernel
theorem rawFrame01Block1362_checked : blockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) rawFrame01Block1362=true := adjacent_block_sound 1 (by decide) rawFrame01Block1362 rawFrame01Block1362_adjacent_checked
theorem rawFrame01Block1362_size_checked : (rawFrame01Block1362.size==256)=true := by decide +kernel
theorem rawFrame01Block1362_boundary_checked : decide (rawFrame01Block1361[rawFrame01Block1361.size-1]!.singletonWord < rawFrame01Block1362[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame01Block1362_checked

theorem rawFrame01Block1363_adjacent_checked : adjacentBlockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) (familyProgram 1) rawFrame01Block1363=true := by decide +kernel
theorem rawFrame01Block1363_checked : blockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) rawFrame01Block1363=true := adjacent_block_sound 1 (by decide) rawFrame01Block1363 rawFrame01Block1363_adjacent_checked
theorem rawFrame01Block1363_size_checked : (rawFrame01Block1363.size==256)=true := by decide +kernel
theorem rawFrame01Block1363_boundary_checked : decide (rawFrame01Block1362[rawFrame01Block1362.size-1]!.singletonWord < rawFrame01Block1363[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame01Block1363_checked

theorem rawFrame01Block1364_adjacent_checked : adjacentBlockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) (familyProgram 1) rawFrame01Block1364=true := by decide +kernel
theorem rawFrame01Block1364_checked : blockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) rawFrame01Block1364=true := adjacent_block_sound 1 (by decide) rawFrame01Block1364 rawFrame01Block1364_adjacent_checked
theorem rawFrame01Block1364_size_checked : (rawFrame01Block1364.size==256)=true := by decide +kernel
theorem rawFrame01Block1364_boundary_checked : decide (rawFrame01Block1363[rawFrame01Block1363.size-1]!.singletonWord < rawFrame01Block1364[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame01Block1364_checked

theorem rawFrame01Block1365_adjacent_checked : adjacentBlockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) (familyProgram 1) rawFrame01Block1365=true := by decide +kernel
theorem rawFrame01Block1365_checked : blockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) rawFrame01Block1365=true := adjacent_block_sound 1 (by decide) rawFrame01Block1365 rawFrame01Block1365_adjacent_checked
theorem rawFrame01Block1365_size_checked : (rawFrame01Block1365.size==256)=true := by decide +kernel
theorem rawFrame01Block1365_boundary_checked : decide (rawFrame01Block1364[rawFrame01Block1364.size-1]!.singletonWord < rawFrame01Block1365[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame01Block1365_checked

theorem rawFrame01Block1366_adjacent_checked : adjacentBlockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) (familyProgram 1) rawFrame01Block1366=true := by decide +kernel
theorem rawFrame01Block1366_checked : blockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) rawFrame01Block1366=true := adjacent_block_sound 1 (by decide) rawFrame01Block1366 rawFrame01Block1366_adjacent_checked
theorem rawFrame01Block1366_size_checked : (rawFrame01Block1366.size==256)=true := by decide +kernel
theorem rawFrame01Block1366_boundary_checked : decide (rawFrame01Block1365[rawFrame01Block1365.size-1]!.singletonWord < rawFrame01Block1366[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame01Block1366_checked

theorem rawFrame01Block1367_adjacent_checked : adjacentBlockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) (familyProgram 1) rawFrame01Block1367=true := by decide +kernel
theorem rawFrame01Block1367_checked : blockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) rawFrame01Block1367=true := adjacent_block_sound 1 (by decide) rawFrame01Block1367 rawFrame01Block1367_adjacent_checked
theorem rawFrame01Block1367_size_checked : (rawFrame01Block1367.size==256)=true := by decide +kernel
theorem rawFrame01Block1367_boundary_checked : decide (rawFrame01Block1366[rawFrame01Block1366.size-1]!.singletonWord < rawFrame01Block1367[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame01Block1367_checked

theorem rawFrame01Block1368_adjacent_checked : adjacentBlockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) (familyProgram 1) rawFrame01Block1368=true := by decide +kernel
theorem rawFrame01Block1368_checked : blockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) rawFrame01Block1368=true := adjacent_block_sound 1 (by decide) rawFrame01Block1368 rawFrame01Block1368_adjacent_checked
theorem rawFrame01Block1368_size_checked : (rawFrame01Block1368.size==256)=true := by decide +kernel
theorem rawFrame01Block1368_boundary_checked : decide (rawFrame01Block1367[rawFrame01Block1367.size-1]!.singletonWord < rawFrame01Block1368[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame01Block1368_checked

theorem rawFrame01Block1369_adjacent_checked : adjacentBlockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) (familyProgram 1) rawFrame01Block1369=true := by decide +kernel
theorem rawFrame01Block1369_checked : blockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) rawFrame01Block1369=true := adjacent_block_sound 1 (by decide) rawFrame01Block1369 rawFrame01Block1369_adjacent_checked
theorem rawFrame01Block1369_size_checked : (rawFrame01Block1369.size==256)=true := by decide +kernel
theorem rawFrame01Block1369_boundary_checked : decide (rawFrame01Block1368[rawFrame01Block1368.size-1]!.singletonWord < rawFrame01Block1369[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame01Block1369_checked

theorem rawFrame01Block1370_adjacent_checked : adjacentBlockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) (familyProgram 1) rawFrame01Block1370=true := by decide +kernel
theorem rawFrame01Block1370_checked : blockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) rawFrame01Block1370=true := adjacent_block_sound 1 (by decide) rawFrame01Block1370 rawFrame01Block1370_adjacent_checked
theorem rawFrame01Block1370_size_checked : (rawFrame01Block1370.size==256)=true := by decide +kernel
theorem rawFrame01Block1370_boundary_checked : decide (rawFrame01Block1369[rawFrame01Block1369.size-1]!.singletonWord < rawFrame01Block1370[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame01Block1370_checked

theorem rawFrame01Block1371_adjacent_checked : adjacentBlockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) (familyProgram 1) rawFrame01Block1371=true := by decide +kernel
theorem rawFrame01Block1371_checked : blockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) rawFrame01Block1371=true := adjacent_block_sound 1 (by decide) rawFrame01Block1371 rawFrame01Block1371_adjacent_checked
theorem rawFrame01Block1371_size_checked : (rawFrame01Block1371.size==256)=true := by decide +kernel
theorem rawFrame01Block1371_boundary_checked : decide (rawFrame01Block1370[rawFrame01Block1370.size-1]!.singletonWord < rawFrame01Block1371[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame01Block1371_checked

theorem rawFrame01Block1372_adjacent_checked : adjacentBlockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) (familyProgram 1) rawFrame01Block1372=true := by decide +kernel
theorem rawFrame01Block1372_checked : blockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) rawFrame01Block1372=true := adjacent_block_sound 1 (by decide) rawFrame01Block1372 rawFrame01Block1372_adjacent_checked
theorem rawFrame01Block1372_size_checked : (rawFrame01Block1372.size==256)=true := by decide +kernel
theorem rawFrame01Block1372_boundary_checked : decide (rawFrame01Block1371[rawFrame01Block1371.size-1]!.singletonWord < rawFrame01Block1372[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame01Block1372_checked

theorem rawFrame01Block1373_adjacent_checked : adjacentBlockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) (familyProgram 1) rawFrame01Block1373=true := by decide +kernel
theorem rawFrame01Block1373_checked : blockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) rawFrame01Block1373=true := adjacent_block_sound 1 (by decide) rawFrame01Block1373 rawFrame01Block1373_adjacent_checked
theorem rawFrame01Block1373_size_checked : (rawFrame01Block1373.size==256)=true := by decide +kernel
theorem rawFrame01Block1373_boundary_checked : decide (rawFrame01Block1372[rawFrame01Block1372.size-1]!.singletonWord < rawFrame01Block1373[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame01Block1373_checked

theorem rawFrame01Block1374_adjacent_checked : adjacentBlockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) (familyProgram 1) rawFrame01Block1374=true := by decide +kernel
theorem rawFrame01Block1374_checked : blockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) rawFrame01Block1374=true := adjacent_block_sound 1 (by decide) rawFrame01Block1374 rawFrame01Block1374_adjacent_checked
theorem rawFrame01Block1374_size_checked : (rawFrame01Block1374.size==256)=true := by decide +kernel
theorem rawFrame01Block1374_boundary_checked : decide (rawFrame01Block1373[rawFrame01Block1373.size-1]!.singletonWord < rawFrame01Block1374[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame01Block1374_checked

theorem rawFrame01Block1375_adjacent_checked : adjacentBlockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) (familyProgram 1) rawFrame01Block1375=true := by decide +kernel
theorem rawFrame01Block1375_checked : blockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) rawFrame01Block1375=true := adjacent_block_sound 1 (by decide) rawFrame01Block1375 rawFrame01Block1375_adjacent_checked
theorem rawFrame01Block1375_size_checked : (rawFrame01Block1375.size==256)=true := by decide +kernel
theorem rawFrame01Block1375_boundary_checked : decide (rawFrame01Block1374[rawFrame01Block1374.size-1]!.singletonWord < rawFrame01Block1375[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame01Block1375_checked

end TanukiP62.RawSyndromeCover.CertificateData
