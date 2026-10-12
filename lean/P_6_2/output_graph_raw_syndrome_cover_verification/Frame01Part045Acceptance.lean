import P_6_2.output_graph_raw_syndrome_cover_verification.Frame01Part045
import P_6_2.output_graph_raw_syndrome_cover_verification.Frames
import P_6_2.output_graph_raw_syndrome_cover_verification.NormalizedTargets
import P_6_2.output_graph_raw_syndrome_cover_verification.Checks
import P_6_2.output_graph_raw_syndrome_cover_verification.AdjacentListEvaluation
import P_6_2.output_graph_raw_syndrome_cover_verification.Frame01Part044
namespace TanukiP62.RawSyndromeCover.CertificateData
open CoordinateSwapEvaluation
set_option maxHeartbeats 0
set_option maxRecDepth 100000

theorem rawFrame01Block1440_adjacent_checked : adjacentBlockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) (familyProgram 1) rawFrame01Block1440=true := by decide +kernel
theorem rawFrame01Block1440_checked : blockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) rawFrame01Block1440=true := adjacent_block_sound 1 (by decide) rawFrame01Block1440 rawFrame01Block1440_adjacent_checked
theorem rawFrame01Block1440_size_checked : (rawFrame01Block1440.size==256)=true := by decide +kernel
theorem rawFrame01Block1440_boundary_checked : decide (rawFrame01Block1439[rawFrame01Block1439.size-1]!.singletonWord < rawFrame01Block1440[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame01Block1440_checked

theorem rawFrame01Block1441_adjacent_checked : adjacentBlockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) (familyProgram 1) rawFrame01Block1441=true := by decide +kernel
theorem rawFrame01Block1441_checked : blockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) rawFrame01Block1441=true := adjacent_block_sound 1 (by decide) rawFrame01Block1441 rawFrame01Block1441_adjacent_checked
theorem rawFrame01Block1441_size_checked : (rawFrame01Block1441.size==256)=true := by decide +kernel
theorem rawFrame01Block1441_boundary_checked : decide (rawFrame01Block1440[rawFrame01Block1440.size-1]!.singletonWord < rawFrame01Block1441[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame01Block1441_checked

theorem rawFrame01Block1442_adjacent_checked : adjacentBlockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) (familyProgram 1) rawFrame01Block1442=true := by decide +kernel
theorem rawFrame01Block1442_checked : blockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) rawFrame01Block1442=true := adjacent_block_sound 1 (by decide) rawFrame01Block1442 rawFrame01Block1442_adjacent_checked
theorem rawFrame01Block1442_size_checked : (rawFrame01Block1442.size==256)=true := by decide +kernel
theorem rawFrame01Block1442_boundary_checked : decide (rawFrame01Block1441[rawFrame01Block1441.size-1]!.singletonWord < rawFrame01Block1442[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame01Block1442_checked

theorem rawFrame01Block1443_adjacent_checked : adjacentBlockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) (familyProgram 1) rawFrame01Block1443=true := by decide +kernel
theorem rawFrame01Block1443_checked : blockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) rawFrame01Block1443=true := adjacent_block_sound 1 (by decide) rawFrame01Block1443 rawFrame01Block1443_adjacent_checked
theorem rawFrame01Block1443_size_checked : (rawFrame01Block1443.size==256)=true := by decide +kernel
theorem rawFrame01Block1443_boundary_checked : decide (rawFrame01Block1442[rawFrame01Block1442.size-1]!.singletonWord < rawFrame01Block1443[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame01Block1443_checked

theorem rawFrame01Block1444_adjacent_checked : adjacentBlockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) (familyProgram 1) rawFrame01Block1444=true := by decide +kernel
theorem rawFrame01Block1444_checked : blockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) rawFrame01Block1444=true := adjacent_block_sound 1 (by decide) rawFrame01Block1444 rawFrame01Block1444_adjacent_checked
theorem rawFrame01Block1444_size_checked : (rawFrame01Block1444.size==256)=true := by decide +kernel
theorem rawFrame01Block1444_boundary_checked : decide (rawFrame01Block1443[rawFrame01Block1443.size-1]!.singletonWord < rawFrame01Block1444[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame01Block1444_checked

theorem rawFrame01Block1445_adjacent_checked : adjacentBlockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) (familyProgram 1) rawFrame01Block1445=true := by decide +kernel
theorem rawFrame01Block1445_checked : blockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) rawFrame01Block1445=true := adjacent_block_sound 1 (by decide) rawFrame01Block1445 rawFrame01Block1445_adjacent_checked
theorem rawFrame01Block1445_size_checked : (rawFrame01Block1445.size==256)=true := by decide +kernel
theorem rawFrame01Block1445_boundary_checked : decide (rawFrame01Block1444[rawFrame01Block1444.size-1]!.singletonWord < rawFrame01Block1445[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame01Block1445_checked

theorem rawFrame01Block1446_adjacent_checked : adjacentBlockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) (familyProgram 1) rawFrame01Block1446=true := by decide +kernel
theorem rawFrame01Block1446_checked : blockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) rawFrame01Block1446=true := adjacent_block_sound 1 (by decide) rawFrame01Block1446 rawFrame01Block1446_adjacent_checked
theorem rawFrame01Block1446_size_checked : (rawFrame01Block1446.size==256)=true := by decide +kernel
theorem rawFrame01Block1446_boundary_checked : decide (rawFrame01Block1445[rawFrame01Block1445.size-1]!.singletonWord < rawFrame01Block1446[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame01Block1446_checked

theorem rawFrame01Block1447_adjacent_checked : adjacentBlockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) (familyProgram 1) rawFrame01Block1447=true := by decide +kernel
theorem rawFrame01Block1447_checked : blockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) rawFrame01Block1447=true := adjacent_block_sound 1 (by decide) rawFrame01Block1447 rawFrame01Block1447_adjacent_checked
theorem rawFrame01Block1447_size_checked : (rawFrame01Block1447.size==256)=true := by decide +kernel
theorem rawFrame01Block1447_boundary_checked : decide (rawFrame01Block1446[rawFrame01Block1446.size-1]!.singletonWord < rawFrame01Block1447[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame01Block1447_checked

theorem rawFrame01Block1448_adjacent_checked : adjacentBlockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) (familyProgram 1) rawFrame01Block1448=true := by decide +kernel
theorem rawFrame01Block1448_checked : blockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) rawFrame01Block1448=true := adjacent_block_sound 1 (by decide) rawFrame01Block1448 rawFrame01Block1448_adjacent_checked
theorem rawFrame01Block1448_size_checked : (rawFrame01Block1448.size==256)=true := by decide +kernel
theorem rawFrame01Block1448_boundary_checked : decide (rawFrame01Block1447[rawFrame01Block1447.size-1]!.singletonWord < rawFrame01Block1448[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame01Block1448_checked

theorem rawFrame01Block1449_adjacent_checked : adjacentBlockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) (familyProgram 1) rawFrame01Block1449=true := by decide +kernel
theorem rawFrame01Block1449_checked : blockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) rawFrame01Block1449=true := adjacent_block_sound 1 (by decide) rawFrame01Block1449 rawFrame01Block1449_adjacent_checked
theorem rawFrame01Block1449_size_checked : (rawFrame01Block1449.size==256)=true := by decide +kernel
theorem rawFrame01Block1449_boundary_checked : decide (rawFrame01Block1448[rawFrame01Block1448.size-1]!.singletonWord < rawFrame01Block1449[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame01Block1449_checked

theorem rawFrame01Block1450_adjacent_checked : adjacentBlockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) (familyProgram 1) rawFrame01Block1450=true := by decide +kernel
theorem rawFrame01Block1450_checked : blockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) rawFrame01Block1450=true := adjacent_block_sound 1 (by decide) rawFrame01Block1450 rawFrame01Block1450_adjacent_checked
theorem rawFrame01Block1450_size_checked : (rawFrame01Block1450.size==256)=true := by decide +kernel
theorem rawFrame01Block1450_boundary_checked : decide (rawFrame01Block1449[rawFrame01Block1449.size-1]!.singletonWord < rawFrame01Block1450[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame01Block1450_checked

theorem rawFrame01Block1451_adjacent_checked : adjacentBlockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) (familyProgram 1) rawFrame01Block1451=true := by decide +kernel
theorem rawFrame01Block1451_checked : blockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) rawFrame01Block1451=true := adjacent_block_sound 1 (by decide) rawFrame01Block1451 rawFrame01Block1451_adjacent_checked
theorem rawFrame01Block1451_size_checked : (rawFrame01Block1451.size==256)=true := by decide +kernel
theorem rawFrame01Block1451_boundary_checked : decide (rawFrame01Block1450[rawFrame01Block1450.size-1]!.singletonWord < rawFrame01Block1451[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame01Block1451_checked

theorem rawFrame01Block1452_adjacent_checked : adjacentBlockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) (familyProgram 1) rawFrame01Block1452=true := by decide +kernel
theorem rawFrame01Block1452_checked : blockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) rawFrame01Block1452=true := adjacent_block_sound 1 (by decide) rawFrame01Block1452 rawFrame01Block1452_adjacent_checked
theorem rawFrame01Block1452_size_checked : (rawFrame01Block1452.size==256)=true := by decide +kernel
theorem rawFrame01Block1452_boundary_checked : decide (rawFrame01Block1451[rawFrame01Block1451.size-1]!.singletonWord < rawFrame01Block1452[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame01Block1452_checked

theorem rawFrame01Block1453_adjacent_checked : adjacentBlockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) (familyProgram 1) rawFrame01Block1453=true := by decide +kernel
theorem rawFrame01Block1453_checked : blockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) rawFrame01Block1453=true := adjacent_block_sound 1 (by decide) rawFrame01Block1453 rawFrame01Block1453_adjacent_checked
theorem rawFrame01Block1453_size_checked : (rawFrame01Block1453.size==256)=true := by decide +kernel
theorem rawFrame01Block1453_boundary_checked : decide (rawFrame01Block1452[rawFrame01Block1452.size-1]!.singletonWord < rawFrame01Block1453[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame01Block1453_checked

theorem rawFrame01Block1454_adjacent_checked : adjacentBlockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) (familyProgram 1) rawFrame01Block1454=true := by decide +kernel
theorem rawFrame01Block1454_checked : blockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) rawFrame01Block1454=true := adjacent_block_sound 1 (by decide) rawFrame01Block1454 rawFrame01Block1454_adjacent_checked
theorem rawFrame01Block1454_size_checked : (rawFrame01Block1454.size==256)=true := by decide +kernel
theorem rawFrame01Block1454_boundary_checked : decide (rawFrame01Block1453[rawFrame01Block1453.size-1]!.singletonWord < rawFrame01Block1454[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame01Block1454_checked

theorem rawFrame01Block1455_adjacent_checked : adjacentBlockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) (familyProgram 1) rawFrame01Block1455=true := by decide +kernel
theorem rawFrame01Block1455_checked : blockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) rawFrame01Block1455=true := adjacent_block_sound 1 (by decide) rawFrame01Block1455 rawFrame01Block1455_adjacent_checked
theorem rawFrame01Block1455_size_checked : (rawFrame01Block1455.size==256)=true := by decide +kernel
theorem rawFrame01Block1455_boundary_checked : decide (rawFrame01Block1454[rawFrame01Block1454.size-1]!.singletonWord < rawFrame01Block1455[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame01Block1455_checked

theorem rawFrame01Block1456_adjacent_checked : adjacentBlockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) (familyProgram 1) rawFrame01Block1456=true := by decide +kernel
theorem rawFrame01Block1456_checked : blockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) rawFrame01Block1456=true := adjacent_block_sound 1 (by decide) rawFrame01Block1456 rawFrame01Block1456_adjacent_checked
theorem rawFrame01Block1456_size_checked : (rawFrame01Block1456.size==256)=true := by decide +kernel
theorem rawFrame01Block1456_boundary_checked : decide (rawFrame01Block1455[rawFrame01Block1455.size-1]!.singletonWord < rawFrame01Block1456[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame01Block1456_checked

theorem rawFrame01Block1457_adjacent_checked : adjacentBlockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) (familyProgram 1) rawFrame01Block1457=true := by decide +kernel
theorem rawFrame01Block1457_checked : blockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) rawFrame01Block1457=true := adjacent_block_sound 1 (by decide) rawFrame01Block1457 rawFrame01Block1457_adjacent_checked
theorem rawFrame01Block1457_size_checked : (rawFrame01Block1457.size==256)=true := by decide +kernel
theorem rawFrame01Block1457_boundary_checked : decide (rawFrame01Block1456[rawFrame01Block1456.size-1]!.singletonWord < rawFrame01Block1457[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame01Block1457_checked

theorem rawFrame01Block1458_adjacent_checked : adjacentBlockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) (familyProgram 1) rawFrame01Block1458=true := by decide +kernel
theorem rawFrame01Block1458_checked : blockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) rawFrame01Block1458=true := adjacent_block_sound 1 (by decide) rawFrame01Block1458 rawFrame01Block1458_adjacent_checked
theorem rawFrame01Block1458_size_checked : (rawFrame01Block1458.size==256)=true := by decide +kernel
theorem rawFrame01Block1458_boundary_checked : decide (rawFrame01Block1457[rawFrame01Block1457.size-1]!.singletonWord < rawFrame01Block1458[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame01Block1458_checked

theorem rawFrame01Block1459_adjacent_checked : adjacentBlockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) (familyProgram 1) rawFrame01Block1459=true := by decide +kernel
theorem rawFrame01Block1459_checked : blockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) rawFrame01Block1459=true := adjacent_block_sound 1 (by decide) rawFrame01Block1459 rawFrame01Block1459_adjacent_checked
theorem rawFrame01Block1459_size_checked : (rawFrame01Block1459.size==256)=true := by decide +kernel
theorem rawFrame01Block1459_boundary_checked : decide (rawFrame01Block1458[rawFrame01Block1458.size-1]!.singletonWord < rawFrame01Block1459[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame01Block1459_checked

theorem rawFrame01Block1460_adjacent_checked : adjacentBlockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) (familyProgram 1) rawFrame01Block1460=true := by decide +kernel
theorem rawFrame01Block1460_checked : blockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) rawFrame01Block1460=true := adjacent_block_sound 1 (by decide) rawFrame01Block1460 rawFrame01Block1460_adjacent_checked
theorem rawFrame01Block1460_size_checked : (rawFrame01Block1460.size==256)=true := by decide +kernel
theorem rawFrame01Block1460_boundary_checked : decide (rawFrame01Block1459[rawFrame01Block1459.size-1]!.singletonWord < rawFrame01Block1460[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame01Block1460_checked

theorem rawFrame01Block1461_adjacent_checked : adjacentBlockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) (familyProgram 1) rawFrame01Block1461=true := by decide +kernel
theorem rawFrame01Block1461_checked : blockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) rawFrame01Block1461=true := adjacent_block_sound 1 (by decide) rawFrame01Block1461 rawFrame01Block1461_adjacent_checked
theorem rawFrame01Block1461_size_checked : (rawFrame01Block1461.size==256)=true := by decide +kernel
theorem rawFrame01Block1461_boundary_checked : decide (rawFrame01Block1460[rawFrame01Block1460.size-1]!.singletonWord < rawFrame01Block1461[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame01Block1461_checked

theorem rawFrame01Block1462_adjacent_checked : adjacentBlockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) (familyProgram 1) rawFrame01Block1462=true := by decide +kernel
theorem rawFrame01Block1462_checked : blockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) rawFrame01Block1462=true := adjacent_block_sound 1 (by decide) rawFrame01Block1462 rawFrame01Block1462_adjacent_checked
theorem rawFrame01Block1462_size_checked : (rawFrame01Block1462.size==256)=true := by decide +kernel
theorem rawFrame01Block1462_boundary_checked : decide (rawFrame01Block1461[rawFrame01Block1461.size-1]!.singletonWord < rawFrame01Block1462[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame01Block1462_checked

theorem rawFrame01Block1463_adjacent_checked : adjacentBlockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) (familyProgram 1) rawFrame01Block1463=true := by decide +kernel
theorem rawFrame01Block1463_checked : blockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) rawFrame01Block1463=true := adjacent_block_sound 1 (by decide) rawFrame01Block1463 rawFrame01Block1463_adjacent_checked
theorem rawFrame01Block1463_size_checked : (rawFrame01Block1463.size==256)=true := by decide +kernel
theorem rawFrame01Block1463_boundary_checked : decide (rawFrame01Block1462[rawFrame01Block1462.size-1]!.singletonWord < rawFrame01Block1463[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame01Block1463_checked

theorem rawFrame01Block1464_adjacent_checked : adjacentBlockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) (familyProgram 1) rawFrame01Block1464=true := by decide +kernel
theorem rawFrame01Block1464_checked : blockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) rawFrame01Block1464=true := adjacent_block_sound 1 (by decide) rawFrame01Block1464 rawFrame01Block1464_adjacent_checked
theorem rawFrame01Block1464_size_checked : (rawFrame01Block1464.size==256)=true := by decide +kernel
theorem rawFrame01Block1464_boundary_checked : decide (rawFrame01Block1463[rawFrame01Block1463.size-1]!.singletonWord < rawFrame01Block1464[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame01Block1464_checked

theorem rawFrame01Block1465_adjacent_checked : adjacentBlockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) (familyProgram 1) rawFrame01Block1465=true := by decide +kernel
theorem rawFrame01Block1465_checked : blockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) rawFrame01Block1465=true := adjacent_block_sound 1 (by decide) rawFrame01Block1465 rawFrame01Block1465_adjacent_checked
theorem rawFrame01Block1465_size_checked : (rawFrame01Block1465.size==256)=true := by decide +kernel
theorem rawFrame01Block1465_boundary_checked : decide (rawFrame01Block1464[rawFrame01Block1464.size-1]!.singletonWord < rawFrame01Block1465[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame01Block1465_checked

theorem rawFrame01Block1466_adjacent_checked : adjacentBlockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) (familyProgram 1) rawFrame01Block1466=true := by decide +kernel
theorem rawFrame01Block1466_checked : blockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) rawFrame01Block1466=true := adjacent_block_sound 1 (by decide) rawFrame01Block1466 rawFrame01Block1466_adjacent_checked
theorem rawFrame01Block1466_size_checked : (rawFrame01Block1466.size==256)=true := by decide +kernel
theorem rawFrame01Block1466_boundary_checked : decide (rawFrame01Block1465[rawFrame01Block1465.size-1]!.singletonWord < rawFrame01Block1466[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame01Block1466_checked

theorem rawFrame01Block1467_adjacent_checked : adjacentBlockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) (familyProgram 1) rawFrame01Block1467=true := by decide +kernel
theorem rawFrame01Block1467_checked : blockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) rawFrame01Block1467=true := adjacent_block_sound 1 (by decide) rawFrame01Block1467 rawFrame01Block1467_adjacent_checked
theorem rawFrame01Block1467_size_checked : (rawFrame01Block1467.size==256)=true := by decide +kernel
theorem rawFrame01Block1467_boundary_checked : decide (rawFrame01Block1466[rawFrame01Block1466.size-1]!.singletonWord < rawFrame01Block1467[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame01Block1467_checked

theorem rawFrame01Block1468_adjacent_checked : adjacentBlockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) (familyProgram 1) rawFrame01Block1468=true := by decide +kernel
theorem rawFrame01Block1468_checked : blockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) rawFrame01Block1468=true := adjacent_block_sound 1 (by decide) rawFrame01Block1468 rawFrame01Block1468_adjacent_checked
theorem rawFrame01Block1468_size_checked : (rawFrame01Block1468.size==256)=true := by decide +kernel
theorem rawFrame01Block1468_boundary_checked : decide (rawFrame01Block1467[rawFrame01Block1467.size-1]!.singletonWord < rawFrame01Block1468[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame01Block1468_checked

theorem rawFrame01Block1469_adjacent_checked : adjacentBlockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) (familyProgram 1) rawFrame01Block1469=true := by decide +kernel
theorem rawFrame01Block1469_checked : blockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) rawFrame01Block1469=true := adjacent_block_sound 1 (by decide) rawFrame01Block1469 rawFrame01Block1469_adjacent_checked
theorem rawFrame01Block1469_size_checked : (rawFrame01Block1469.size==256)=true := by decide +kernel
theorem rawFrame01Block1469_boundary_checked : decide (rawFrame01Block1468[rawFrame01Block1468.size-1]!.singletonWord < rawFrame01Block1469[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame01Block1469_checked

theorem rawFrame01Block1470_adjacent_checked : adjacentBlockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) (familyProgram 1) rawFrame01Block1470=true := by decide +kernel
theorem rawFrame01Block1470_checked : blockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) rawFrame01Block1470=true := adjacent_block_sound 1 (by decide) rawFrame01Block1470 rawFrame01Block1470_adjacent_checked
theorem rawFrame01Block1470_size_checked : (rawFrame01Block1470.size==256)=true := by decide +kernel
theorem rawFrame01Block1470_boundary_checked : decide (rawFrame01Block1469[rawFrame01Block1469.size-1]!.singletonWord < rawFrame01Block1470[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame01Block1470_checked

theorem rawFrame01Block1471_adjacent_checked : adjacentBlockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) (familyProgram 1) rawFrame01Block1471=true := by decide +kernel
theorem rawFrame01Block1471_checked : blockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) rawFrame01Block1471=true := adjacent_block_sound 1 (by decide) rawFrame01Block1471 rawFrame01Block1471_adjacent_checked
theorem rawFrame01Block1471_size_checked : (rawFrame01Block1471.size==256)=true := by decide +kernel
theorem rawFrame01Block1471_boundary_checked : decide (rawFrame01Block1470[rawFrame01Block1470.size-1]!.singletonWord < rawFrame01Block1471[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame01Block1471_checked

end TanukiP62.RawSyndromeCover.CertificateData
