import P_6_2.output_graph_raw_syndrome_cover_verification.Frame01Part044
import P_6_2.output_graph_raw_syndrome_cover_verification.Frames
import P_6_2.output_graph_raw_syndrome_cover_verification.NormalizedTargets
import P_6_2.output_graph_raw_syndrome_cover_verification.Checks
import P_6_2.output_graph_raw_syndrome_cover_verification.AdjacentListEvaluation
import P_6_2.output_graph_raw_syndrome_cover_verification.Frame01Part043
namespace TanukiP62.RawSyndromeCover.CertificateData
open CoordinateSwapEvaluation
set_option maxHeartbeats 0
set_option maxRecDepth 100000

theorem rawFrame01Block1408_adjacent_checked : adjacentBlockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) (familyProgram 1) rawFrame01Block1408=true := by decide +kernel
theorem rawFrame01Block1408_checked : blockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) rawFrame01Block1408=true := adjacent_block_sound 1 (by decide) rawFrame01Block1408 rawFrame01Block1408_adjacent_checked
theorem rawFrame01Block1408_size_checked : (rawFrame01Block1408.size==256)=true := by decide +kernel
theorem rawFrame01Block1408_boundary_checked : decide (rawFrame01Block1407[rawFrame01Block1407.size-1]!.singletonWord < rawFrame01Block1408[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame01Block1408_checked

theorem rawFrame01Block1409_adjacent_checked : adjacentBlockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) (familyProgram 1) rawFrame01Block1409=true := by decide +kernel
theorem rawFrame01Block1409_checked : blockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) rawFrame01Block1409=true := adjacent_block_sound 1 (by decide) rawFrame01Block1409 rawFrame01Block1409_adjacent_checked
theorem rawFrame01Block1409_size_checked : (rawFrame01Block1409.size==256)=true := by decide +kernel
theorem rawFrame01Block1409_boundary_checked : decide (rawFrame01Block1408[rawFrame01Block1408.size-1]!.singletonWord < rawFrame01Block1409[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame01Block1409_checked

theorem rawFrame01Block1410_adjacent_checked : adjacentBlockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) (familyProgram 1) rawFrame01Block1410=true := by decide +kernel
theorem rawFrame01Block1410_checked : blockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) rawFrame01Block1410=true := adjacent_block_sound 1 (by decide) rawFrame01Block1410 rawFrame01Block1410_adjacent_checked
theorem rawFrame01Block1410_size_checked : (rawFrame01Block1410.size==256)=true := by decide +kernel
theorem rawFrame01Block1410_boundary_checked : decide (rawFrame01Block1409[rawFrame01Block1409.size-1]!.singletonWord < rawFrame01Block1410[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame01Block1410_checked

theorem rawFrame01Block1411_adjacent_checked : adjacentBlockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) (familyProgram 1) rawFrame01Block1411=true := by decide +kernel
theorem rawFrame01Block1411_checked : blockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) rawFrame01Block1411=true := adjacent_block_sound 1 (by decide) rawFrame01Block1411 rawFrame01Block1411_adjacent_checked
theorem rawFrame01Block1411_size_checked : (rawFrame01Block1411.size==256)=true := by decide +kernel
theorem rawFrame01Block1411_boundary_checked : decide (rawFrame01Block1410[rawFrame01Block1410.size-1]!.singletonWord < rawFrame01Block1411[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame01Block1411_checked

theorem rawFrame01Block1412_adjacent_checked : adjacentBlockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) (familyProgram 1) rawFrame01Block1412=true := by decide +kernel
theorem rawFrame01Block1412_checked : blockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) rawFrame01Block1412=true := adjacent_block_sound 1 (by decide) rawFrame01Block1412 rawFrame01Block1412_adjacent_checked
theorem rawFrame01Block1412_size_checked : (rawFrame01Block1412.size==256)=true := by decide +kernel
theorem rawFrame01Block1412_boundary_checked : decide (rawFrame01Block1411[rawFrame01Block1411.size-1]!.singletonWord < rawFrame01Block1412[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame01Block1412_checked

theorem rawFrame01Block1413_adjacent_checked : adjacentBlockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) (familyProgram 1) rawFrame01Block1413=true := by decide +kernel
theorem rawFrame01Block1413_checked : blockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) rawFrame01Block1413=true := adjacent_block_sound 1 (by decide) rawFrame01Block1413 rawFrame01Block1413_adjacent_checked
theorem rawFrame01Block1413_size_checked : (rawFrame01Block1413.size==256)=true := by decide +kernel
theorem rawFrame01Block1413_boundary_checked : decide (rawFrame01Block1412[rawFrame01Block1412.size-1]!.singletonWord < rawFrame01Block1413[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame01Block1413_checked

theorem rawFrame01Block1414_adjacent_checked : adjacentBlockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) (familyProgram 1) rawFrame01Block1414=true := by decide +kernel
theorem rawFrame01Block1414_checked : blockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) rawFrame01Block1414=true := adjacent_block_sound 1 (by decide) rawFrame01Block1414 rawFrame01Block1414_adjacent_checked
theorem rawFrame01Block1414_size_checked : (rawFrame01Block1414.size==256)=true := by decide +kernel
theorem rawFrame01Block1414_boundary_checked : decide (rawFrame01Block1413[rawFrame01Block1413.size-1]!.singletonWord < rawFrame01Block1414[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame01Block1414_checked

theorem rawFrame01Block1415_adjacent_checked : adjacentBlockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) (familyProgram 1) rawFrame01Block1415=true := by decide +kernel
theorem rawFrame01Block1415_checked : blockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) rawFrame01Block1415=true := adjacent_block_sound 1 (by decide) rawFrame01Block1415 rawFrame01Block1415_adjacent_checked
theorem rawFrame01Block1415_size_checked : (rawFrame01Block1415.size==256)=true := by decide +kernel
theorem rawFrame01Block1415_boundary_checked : decide (rawFrame01Block1414[rawFrame01Block1414.size-1]!.singletonWord < rawFrame01Block1415[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame01Block1415_checked

theorem rawFrame01Block1416_adjacent_checked : adjacentBlockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) (familyProgram 1) rawFrame01Block1416=true := by decide +kernel
theorem rawFrame01Block1416_checked : blockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) rawFrame01Block1416=true := adjacent_block_sound 1 (by decide) rawFrame01Block1416 rawFrame01Block1416_adjacent_checked
theorem rawFrame01Block1416_size_checked : (rawFrame01Block1416.size==256)=true := by decide +kernel
theorem rawFrame01Block1416_boundary_checked : decide (rawFrame01Block1415[rawFrame01Block1415.size-1]!.singletonWord < rawFrame01Block1416[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame01Block1416_checked

theorem rawFrame01Block1417_adjacent_checked : adjacentBlockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) (familyProgram 1) rawFrame01Block1417=true := by decide +kernel
theorem rawFrame01Block1417_checked : blockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) rawFrame01Block1417=true := adjacent_block_sound 1 (by decide) rawFrame01Block1417 rawFrame01Block1417_adjacent_checked
theorem rawFrame01Block1417_size_checked : (rawFrame01Block1417.size==256)=true := by decide +kernel
theorem rawFrame01Block1417_boundary_checked : decide (rawFrame01Block1416[rawFrame01Block1416.size-1]!.singletonWord < rawFrame01Block1417[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame01Block1417_checked

theorem rawFrame01Block1418_adjacent_checked : adjacentBlockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) (familyProgram 1) rawFrame01Block1418=true := by decide +kernel
theorem rawFrame01Block1418_checked : blockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) rawFrame01Block1418=true := adjacent_block_sound 1 (by decide) rawFrame01Block1418 rawFrame01Block1418_adjacent_checked
theorem rawFrame01Block1418_size_checked : (rawFrame01Block1418.size==256)=true := by decide +kernel
theorem rawFrame01Block1418_boundary_checked : decide (rawFrame01Block1417[rawFrame01Block1417.size-1]!.singletonWord < rawFrame01Block1418[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame01Block1418_checked

theorem rawFrame01Block1419_adjacent_checked : adjacentBlockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) (familyProgram 1) rawFrame01Block1419=true := by decide +kernel
theorem rawFrame01Block1419_checked : blockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) rawFrame01Block1419=true := adjacent_block_sound 1 (by decide) rawFrame01Block1419 rawFrame01Block1419_adjacent_checked
theorem rawFrame01Block1419_size_checked : (rawFrame01Block1419.size==256)=true := by decide +kernel
theorem rawFrame01Block1419_boundary_checked : decide (rawFrame01Block1418[rawFrame01Block1418.size-1]!.singletonWord < rawFrame01Block1419[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame01Block1419_checked

theorem rawFrame01Block1420_adjacent_checked : adjacentBlockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) (familyProgram 1) rawFrame01Block1420=true := by decide +kernel
theorem rawFrame01Block1420_checked : blockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) rawFrame01Block1420=true := adjacent_block_sound 1 (by decide) rawFrame01Block1420 rawFrame01Block1420_adjacent_checked
theorem rawFrame01Block1420_size_checked : (rawFrame01Block1420.size==256)=true := by decide +kernel
theorem rawFrame01Block1420_boundary_checked : decide (rawFrame01Block1419[rawFrame01Block1419.size-1]!.singletonWord < rawFrame01Block1420[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame01Block1420_checked

theorem rawFrame01Block1421_adjacent_checked : adjacentBlockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) (familyProgram 1) rawFrame01Block1421=true := by decide +kernel
theorem rawFrame01Block1421_checked : blockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) rawFrame01Block1421=true := adjacent_block_sound 1 (by decide) rawFrame01Block1421 rawFrame01Block1421_adjacent_checked
theorem rawFrame01Block1421_size_checked : (rawFrame01Block1421.size==256)=true := by decide +kernel
theorem rawFrame01Block1421_boundary_checked : decide (rawFrame01Block1420[rawFrame01Block1420.size-1]!.singletonWord < rawFrame01Block1421[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame01Block1421_checked

theorem rawFrame01Block1422_adjacent_checked : adjacentBlockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) (familyProgram 1) rawFrame01Block1422=true := by decide +kernel
theorem rawFrame01Block1422_checked : blockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) rawFrame01Block1422=true := adjacent_block_sound 1 (by decide) rawFrame01Block1422 rawFrame01Block1422_adjacent_checked
theorem rawFrame01Block1422_size_checked : (rawFrame01Block1422.size==256)=true := by decide +kernel
theorem rawFrame01Block1422_boundary_checked : decide (rawFrame01Block1421[rawFrame01Block1421.size-1]!.singletonWord < rawFrame01Block1422[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame01Block1422_checked

theorem rawFrame01Block1423_adjacent_checked : adjacentBlockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) (familyProgram 1) rawFrame01Block1423=true := by decide +kernel
theorem rawFrame01Block1423_checked : blockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) rawFrame01Block1423=true := adjacent_block_sound 1 (by decide) rawFrame01Block1423 rawFrame01Block1423_adjacent_checked
theorem rawFrame01Block1423_size_checked : (rawFrame01Block1423.size==256)=true := by decide +kernel
theorem rawFrame01Block1423_boundary_checked : decide (rawFrame01Block1422[rawFrame01Block1422.size-1]!.singletonWord < rawFrame01Block1423[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame01Block1423_checked

theorem rawFrame01Block1424_adjacent_checked : adjacentBlockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) (familyProgram 1) rawFrame01Block1424=true := by decide +kernel
theorem rawFrame01Block1424_checked : blockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) rawFrame01Block1424=true := adjacent_block_sound 1 (by decide) rawFrame01Block1424 rawFrame01Block1424_adjacent_checked
theorem rawFrame01Block1424_size_checked : (rawFrame01Block1424.size==256)=true := by decide +kernel
theorem rawFrame01Block1424_boundary_checked : decide (rawFrame01Block1423[rawFrame01Block1423.size-1]!.singletonWord < rawFrame01Block1424[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame01Block1424_checked

theorem rawFrame01Block1425_adjacent_checked : adjacentBlockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) (familyProgram 1) rawFrame01Block1425=true := by decide +kernel
theorem rawFrame01Block1425_checked : blockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) rawFrame01Block1425=true := adjacent_block_sound 1 (by decide) rawFrame01Block1425 rawFrame01Block1425_adjacent_checked
theorem rawFrame01Block1425_size_checked : (rawFrame01Block1425.size==256)=true := by decide +kernel
theorem rawFrame01Block1425_boundary_checked : decide (rawFrame01Block1424[rawFrame01Block1424.size-1]!.singletonWord < rawFrame01Block1425[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame01Block1425_checked

theorem rawFrame01Block1426_adjacent_checked : adjacentBlockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) (familyProgram 1) rawFrame01Block1426=true := by decide +kernel
theorem rawFrame01Block1426_checked : blockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) rawFrame01Block1426=true := adjacent_block_sound 1 (by decide) rawFrame01Block1426 rawFrame01Block1426_adjacent_checked
theorem rawFrame01Block1426_size_checked : (rawFrame01Block1426.size==256)=true := by decide +kernel
theorem rawFrame01Block1426_boundary_checked : decide (rawFrame01Block1425[rawFrame01Block1425.size-1]!.singletonWord < rawFrame01Block1426[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame01Block1426_checked

theorem rawFrame01Block1427_adjacent_checked : adjacentBlockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) (familyProgram 1) rawFrame01Block1427=true := by decide +kernel
theorem rawFrame01Block1427_checked : blockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) rawFrame01Block1427=true := adjacent_block_sound 1 (by decide) rawFrame01Block1427 rawFrame01Block1427_adjacent_checked
theorem rawFrame01Block1427_size_checked : (rawFrame01Block1427.size==256)=true := by decide +kernel
theorem rawFrame01Block1427_boundary_checked : decide (rawFrame01Block1426[rawFrame01Block1426.size-1]!.singletonWord < rawFrame01Block1427[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame01Block1427_checked

theorem rawFrame01Block1428_adjacent_checked : adjacentBlockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) (familyProgram 1) rawFrame01Block1428=true := by decide +kernel
theorem rawFrame01Block1428_checked : blockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) rawFrame01Block1428=true := adjacent_block_sound 1 (by decide) rawFrame01Block1428 rawFrame01Block1428_adjacent_checked
theorem rawFrame01Block1428_size_checked : (rawFrame01Block1428.size==256)=true := by decide +kernel
theorem rawFrame01Block1428_boundary_checked : decide (rawFrame01Block1427[rawFrame01Block1427.size-1]!.singletonWord < rawFrame01Block1428[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame01Block1428_checked

theorem rawFrame01Block1429_adjacent_checked : adjacentBlockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) (familyProgram 1) rawFrame01Block1429=true := by decide +kernel
theorem rawFrame01Block1429_checked : blockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) rawFrame01Block1429=true := adjacent_block_sound 1 (by decide) rawFrame01Block1429 rawFrame01Block1429_adjacent_checked
theorem rawFrame01Block1429_size_checked : (rawFrame01Block1429.size==256)=true := by decide +kernel
theorem rawFrame01Block1429_boundary_checked : decide (rawFrame01Block1428[rawFrame01Block1428.size-1]!.singletonWord < rawFrame01Block1429[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame01Block1429_checked

theorem rawFrame01Block1430_adjacent_checked : adjacentBlockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) (familyProgram 1) rawFrame01Block1430=true := by decide +kernel
theorem rawFrame01Block1430_checked : blockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) rawFrame01Block1430=true := adjacent_block_sound 1 (by decide) rawFrame01Block1430 rawFrame01Block1430_adjacent_checked
theorem rawFrame01Block1430_size_checked : (rawFrame01Block1430.size==256)=true := by decide +kernel
theorem rawFrame01Block1430_boundary_checked : decide (rawFrame01Block1429[rawFrame01Block1429.size-1]!.singletonWord < rawFrame01Block1430[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame01Block1430_checked

theorem rawFrame01Block1431_adjacent_checked : adjacentBlockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) (familyProgram 1) rawFrame01Block1431=true := by decide +kernel
theorem rawFrame01Block1431_checked : blockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) rawFrame01Block1431=true := adjacent_block_sound 1 (by decide) rawFrame01Block1431 rawFrame01Block1431_adjacent_checked
theorem rawFrame01Block1431_size_checked : (rawFrame01Block1431.size==256)=true := by decide +kernel
theorem rawFrame01Block1431_boundary_checked : decide (rawFrame01Block1430[rawFrame01Block1430.size-1]!.singletonWord < rawFrame01Block1431[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame01Block1431_checked

theorem rawFrame01Block1432_adjacent_checked : adjacentBlockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) (familyProgram 1) rawFrame01Block1432=true := by decide +kernel
theorem rawFrame01Block1432_checked : blockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) rawFrame01Block1432=true := adjacent_block_sound 1 (by decide) rawFrame01Block1432 rawFrame01Block1432_adjacent_checked
theorem rawFrame01Block1432_size_checked : (rawFrame01Block1432.size==256)=true := by decide +kernel
theorem rawFrame01Block1432_boundary_checked : decide (rawFrame01Block1431[rawFrame01Block1431.size-1]!.singletonWord < rawFrame01Block1432[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame01Block1432_checked

theorem rawFrame01Block1433_adjacent_checked : adjacentBlockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) (familyProgram 1) rawFrame01Block1433=true := by decide +kernel
theorem rawFrame01Block1433_checked : blockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) rawFrame01Block1433=true := adjacent_block_sound 1 (by decide) rawFrame01Block1433 rawFrame01Block1433_adjacent_checked
theorem rawFrame01Block1433_size_checked : (rawFrame01Block1433.size==256)=true := by decide +kernel
theorem rawFrame01Block1433_boundary_checked : decide (rawFrame01Block1432[rawFrame01Block1432.size-1]!.singletonWord < rawFrame01Block1433[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame01Block1433_checked

theorem rawFrame01Block1434_adjacent_checked : adjacentBlockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) (familyProgram 1) rawFrame01Block1434=true := by decide +kernel
theorem rawFrame01Block1434_checked : blockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) rawFrame01Block1434=true := adjacent_block_sound 1 (by decide) rawFrame01Block1434 rawFrame01Block1434_adjacent_checked
theorem rawFrame01Block1434_size_checked : (rawFrame01Block1434.size==256)=true := by decide +kernel
theorem rawFrame01Block1434_boundary_checked : decide (rawFrame01Block1433[rawFrame01Block1433.size-1]!.singletonWord < rawFrame01Block1434[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame01Block1434_checked

theorem rawFrame01Block1435_adjacent_checked : adjacentBlockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) (familyProgram 1) rawFrame01Block1435=true := by decide +kernel
theorem rawFrame01Block1435_checked : blockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) rawFrame01Block1435=true := adjacent_block_sound 1 (by decide) rawFrame01Block1435 rawFrame01Block1435_adjacent_checked
theorem rawFrame01Block1435_size_checked : (rawFrame01Block1435.size==256)=true := by decide +kernel
theorem rawFrame01Block1435_boundary_checked : decide (rawFrame01Block1434[rawFrame01Block1434.size-1]!.singletonWord < rawFrame01Block1435[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame01Block1435_checked

theorem rawFrame01Block1436_adjacent_checked : adjacentBlockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) (familyProgram 1) rawFrame01Block1436=true := by decide +kernel
theorem rawFrame01Block1436_checked : blockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) rawFrame01Block1436=true := adjacent_block_sound 1 (by decide) rawFrame01Block1436 rawFrame01Block1436_adjacent_checked
theorem rawFrame01Block1436_size_checked : (rawFrame01Block1436.size==256)=true := by decide +kernel
theorem rawFrame01Block1436_boundary_checked : decide (rawFrame01Block1435[rawFrame01Block1435.size-1]!.singletonWord < rawFrame01Block1436[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame01Block1436_checked

theorem rawFrame01Block1437_adjacent_checked : adjacentBlockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) (familyProgram 1) rawFrame01Block1437=true := by decide +kernel
theorem rawFrame01Block1437_checked : blockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) rawFrame01Block1437=true := adjacent_block_sound 1 (by decide) rawFrame01Block1437 rawFrame01Block1437_adjacent_checked
theorem rawFrame01Block1437_size_checked : (rawFrame01Block1437.size==256)=true := by decide +kernel
theorem rawFrame01Block1437_boundary_checked : decide (rawFrame01Block1436[rawFrame01Block1436.size-1]!.singletonWord < rawFrame01Block1437[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame01Block1437_checked

theorem rawFrame01Block1438_adjacent_checked : adjacentBlockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) (familyProgram 1) rawFrame01Block1438=true := by decide +kernel
theorem rawFrame01Block1438_checked : blockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) rawFrame01Block1438=true := adjacent_block_sound 1 (by decide) rawFrame01Block1438 rawFrame01Block1438_adjacent_checked
theorem rawFrame01Block1438_size_checked : (rawFrame01Block1438.size==256)=true := by decide +kernel
theorem rawFrame01Block1438_boundary_checked : decide (rawFrame01Block1437[rawFrame01Block1437.size-1]!.singletonWord < rawFrame01Block1438[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame01Block1438_checked

theorem rawFrame01Block1439_adjacent_checked : adjacentBlockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) (familyProgram 1) rawFrame01Block1439=true := by decide +kernel
theorem rawFrame01Block1439_checked : blockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) rawFrame01Block1439=true := adjacent_block_sound 1 (by decide) rawFrame01Block1439 rawFrame01Block1439_adjacent_checked
theorem rawFrame01Block1439_size_checked : (rawFrame01Block1439.size==256)=true := by decide +kernel
theorem rawFrame01Block1439_boundary_checked : decide (rawFrame01Block1438[rawFrame01Block1438.size-1]!.singletonWord < rawFrame01Block1439[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame01Block1439_checked

end TanukiP62.RawSyndromeCover.CertificateData
