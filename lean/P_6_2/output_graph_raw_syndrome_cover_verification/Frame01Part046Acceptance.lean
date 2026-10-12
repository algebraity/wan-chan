import P_6_2.output_graph_raw_syndrome_cover_verification.Frame01Part046
import P_6_2.output_graph_raw_syndrome_cover_verification.Frames
import P_6_2.output_graph_raw_syndrome_cover_verification.NormalizedTargets
import P_6_2.output_graph_raw_syndrome_cover_verification.Checks
import P_6_2.output_graph_raw_syndrome_cover_verification.AdjacentListEvaluation
import P_6_2.output_graph_raw_syndrome_cover_verification.Frame01Part045
namespace TanukiP62.RawSyndromeCover.CertificateData
open CoordinateSwapEvaluation
set_option maxHeartbeats 0
set_option maxRecDepth 100000

theorem rawFrame01Block1472_adjacent_checked : adjacentBlockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) (familyProgram 1) rawFrame01Block1472=true := by decide +kernel
theorem rawFrame01Block1472_checked : blockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) rawFrame01Block1472=true := adjacent_block_sound 1 (by decide) rawFrame01Block1472 rawFrame01Block1472_adjacent_checked
theorem rawFrame01Block1472_size_checked : (rawFrame01Block1472.size==256)=true := by decide +kernel
theorem rawFrame01Block1472_boundary_checked : decide (rawFrame01Block1471[rawFrame01Block1471.size-1]!.singletonWord < rawFrame01Block1472[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame01Block1472_checked

theorem rawFrame01Block1473_adjacent_checked : adjacentBlockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) (familyProgram 1) rawFrame01Block1473=true := by decide +kernel
theorem rawFrame01Block1473_checked : blockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) rawFrame01Block1473=true := adjacent_block_sound 1 (by decide) rawFrame01Block1473 rawFrame01Block1473_adjacent_checked
theorem rawFrame01Block1473_size_checked : (rawFrame01Block1473.size==256)=true := by decide +kernel
theorem rawFrame01Block1473_boundary_checked : decide (rawFrame01Block1472[rawFrame01Block1472.size-1]!.singletonWord < rawFrame01Block1473[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame01Block1473_checked

theorem rawFrame01Block1474_adjacent_checked : adjacentBlockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) (familyProgram 1) rawFrame01Block1474=true := by decide +kernel
theorem rawFrame01Block1474_checked : blockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) rawFrame01Block1474=true := adjacent_block_sound 1 (by decide) rawFrame01Block1474 rawFrame01Block1474_adjacent_checked
theorem rawFrame01Block1474_size_checked : (rawFrame01Block1474.size==256)=true := by decide +kernel
theorem rawFrame01Block1474_boundary_checked : decide (rawFrame01Block1473[rawFrame01Block1473.size-1]!.singletonWord < rawFrame01Block1474[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame01Block1474_checked

theorem rawFrame01Block1475_adjacent_checked : adjacentBlockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) (familyProgram 1) rawFrame01Block1475=true := by decide +kernel
theorem rawFrame01Block1475_checked : blockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) rawFrame01Block1475=true := adjacent_block_sound 1 (by decide) rawFrame01Block1475 rawFrame01Block1475_adjacent_checked
theorem rawFrame01Block1475_size_checked : (rawFrame01Block1475.size==256)=true := by decide +kernel
theorem rawFrame01Block1475_boundary_checked : decide (rawFrame01Block1474[rawFrame01Block1474.size-1]!.singletonWord < rawFrame01Block1475[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame01Block1475_checked

theorem rawFrame01Block1476_adjacent_checked : adjacentBlockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) (familyProgram 1) rawFrame01Block1476=true := by decide +kernel
theorem rawFrame01Block1476_checked : blockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) rawFrame01Block1476=true := adjacent_block_sound 1 (by decide) rawFrame01Block1476 rawFrame01Block1476_adjacent_checked
theorem rawFrame01Block1476_size_checked : (rawFrame01Block1476.size==256)=true := by decide +kernel
theorem rawFrame01Block1476_boundary_checked : decide (rawFrame01Block1475[rawFrame01Block1475.size-1]!.singletonWord < rawFrame01Block1476[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame01Block1476_checked

theorem rawFrame01Block1477_adjacent_checked : adjacentBlockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) (familyProgram 1) rawFrame01Block1477=true := by decide +kernel
theorem rawFrame01Block1477_checked : blockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) rawFrame01Block1477=true := adjacent_block_sound 1 (by decide) rawFrame01Block1477 rawFrame01Block1477_adjacent_checked
theorem rawFrame01Block1477_size_checked : (rawFrame01Block1477.size==256)=true := by decide +kernel
theorem rawFrame01Block1477_boundary_checked : decide (rawFrame01Block1476[rawFrame01Block1476.size-1]!.singletonWord < rawFrame01Block1477[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame01Block1477_checked

theorem rawFrame01Block1478_adjacent_checked : adjacentBlockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) (familyProgram 1) rawFrame01Block1478=true := by decide +kernel
theorem rawFrame01Block1478_checked : blockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) rawFrame01Block1478=true := adjacent_block_sound 1 (by decide) rawFrame01Block1478 rawFrame01Block1478_adjacent_checked
theorem rawFrame01Block1478_size_checked : (rawFrame01Block1478.size==256)=true := by decide +kernel
theorem rawFrame01Block1478_boundary_checked : decide (rawFrame01Block1477[rawFrame01Block1477.size-1]!.singletonWord < rawFrame01Block1478[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame01Block1478_checked

theorem rawFrame01Block1479_adjacent_checked : adjacentBlockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) (familyProgram 1) rawFrame01Block1479=true := by decide +kernel
theorem rawFrame01Block1479_checked : blockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) rawFrame01Block1479=true := adjacent_block_sound 1 (by decide) rawFrame01Block1479 rawFrame01Block1479_adjacent_checked
theorem rawFrame01Block1479_size_checked : (rawFrame01Block1479.size==256)=true := by decide +kernel
theorem rawFrame01Block1479_boundary_checked : decide (rawFrame01Block1478[rawFrame01Block1478.size-1]!.singletonWord < rawFrame01Block1479[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame01Block1479_checked

theorem rawFrame01Block1480_adjacent_checked : adjacentBlockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) (familyProgram 1) rawFrame01Block1480=true := by decide +kernel
theorem rawFrame01Block1480_checked : blockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) rawFrame01Block1480=true := adjacent_block_sound 1 (by decide) rawFrame01Block1480 rawFrame01Block1480_adjacent_checked
theorem rawFrame01Block1480_size_checked : (rawFrame01Block1480.size==256)=true := by decide +kernel
theorem rawFrame01Block1480_boundary_checked : decide (rawFrame01Block1479[rawFrame01Block1479.size-1]!.singletonWord < rawFrame01Block1480[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame01Block1480_checked

theorem rawFrame01Block1481_adjacent_checked : adjacentBlockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) (familyProgram 1) rawFrame01Block1481=true := by decide +kernel
theorem rawFrame01Block1481_checked : blockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) rawFrame01Block1481=true := adjacent_block_sound 1 (by decide) rawFrame01Block1481 rawFrame01Block1481_adjacent_checked
theorem rawFrame01Block1481_size_checked : (rawFrame01Block1481.size==256)=true := by decide +kernel
theorem rawFrame01Block1481_boundary_checked : decide (rawFrame01Block1480[rawFrame01Block1480.size-1]!.singletonWord < rawFrame01Block1481[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame01Block1481_checked

theorem rawFrame01Block1482_adjacent_checked : adjacentBlockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) (familyProgram 1) rawFrame01Block1482=true := by decide +kernel
theorem rawFrame01Block1482_checked : blockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) rawFrame01Block1482=true := adjacent_block_sound 1 (by decide) rawFrame01Block1482 rawFrame01Block1482_adjacent_checked
theorem rawFrame01Block1482_size_checked : (rawFrame01Block1482.size==256)=true := by decide +kernel
theorem rawFrame01Block1482_boundary_checked : decide (rawFrame01Block1481[rawFrame01Block1481.size-1]!.singletonWord < rawFrame01Block1482[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame01Block1482_checked

theorem rawFrame01Block1483_adjacent_checked : adjacentBlockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) (familyProgram 1) rawFrame01Block1483=true := by decide +kernel
theorem rawFrame01Block1483_checked : blockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) rawFrame01Block1483=true := adjacent_block_sound 1 (by decide) rawFrame01Block1483 rawFrame01Block1483_adjacent_checked
theorem rawFrame01Block1483_size_checked : (rawFrame01Block1483.size==256)=true := by decide +kernel
theorem rawFrame01Block1483_boundary_checked : decide (rawFrame01Block1482[rawFrame01Block1482.size-1]!.singletonWord < rawFrame01Block1483[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame01Block1483_checked

theorem rawFrame01Block1484_adjacent_checked : adjacentBlockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) (familyProgram 1) rawFrame01Block1484=true := by decide +kernel
theorem rawFrame01Block1484_checked : blockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) rawFrame01Block1484=true := adjacent_block_sound 1 (by decide) rawFrame01Block1484 rawFrame01Block1484_adjacent_checked
theorem rawFrame01Block1484_size_checked : (rawFrame01Block1484.size==256)=true := by decide +kernel
theorem rawFrame01Block1484_boundary_checked : decide (rawFrame01Block1483[rawFrame01Block1483.size-1]!.singletonWord < rawFrame01Block1484[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame01Block1484_checked

theorem rawFrame01Block1485_adjacent_checked : adjacentBlockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) (familyProgram 1) rawFrame01Block1485=true := by decide +kernel
theorem rawFrame01Block1485_checked : blockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) rawFrame01Block1485=true := adjacent_block_sound 1 (by decide) rawFrame01Block1485 rawFrame01Block1485_adjacent_checked
theorem rawFrame01Block1485_size_checked : (rawFrame01Block1485.size==256)=true := by decide +kernel
theorem rawFrame01Block1485_boundary_checked : decide (rawFrame01Block1484[rawFrame01Block1484.size-1]!.singletonWord < rawFrame01Block1485[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame01Block1485_checked

theorem rawFrame01Block1486_adjacent_checked : adjacentBlockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) (familyProgram 1) rawFrame01Block1486=true := by decide +kernel
theorem rawFrame01Block1486_checked : blockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) rawFrame01Block1486=true := adjacent_block_sound 1 (by decide) rawFrame01Block1486 rawFrame01Block1486_adjacent_checked
theorem rawFrame01Block1486_size_checked : (rawFrame01Block1486.size==256)=true := by decide +kernel
theorem rawFrame01Block1486_boundary_checked : decide (rawFrame01Block1485[rawFrame01Block1485.size-1]!.singletonWord < rawFrame01Block1486[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame01Block1486_checked

theorem rawFrame01Block1487_adjacent_checked : adjacentBlockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) (familyProgram 1) rawFrame01Block1487=true := by decide +kernel
theorem rawFrame01Block1487_checked : blockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) rawFrame01Block1487=true := adjacent_block_sound 1 (by decide) rawFrame01Block1487 rawFrame01Block1487_adjacent_checked
theorem rawFrame01Block1487_size_checked : (rawFrame01Block1487.size==256)=true := by decide +kernel
theorem rawFrame01Block1487_boundary_checked : decide (rawFrame01Block1486[rawFrame01Block1486.size-1]!.singletonWord < rawFrame01Block1487[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame01Block1487_checked

theorem rawFrame01Block1488_adjacent_checked : adjacentBlockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) (familyProgram 1) rawFrame01Block1488=true := by decide +kernel
theorem rawFrame01Block1488_checked : blockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) rawFrame01Block1488=true := adjacent_block_sound 1 (by decide) rawFrame01Block1488 rawFrame01Block1488_adjacent_checked
theorem rawFrame01Block1488_size_checked : (rawFrame01Block1488.size==256)=true := by decide +kernel
theorem rawFrame01Block1488_boundary_checked : decide (rawFrame01Block1487[rawFrame01Block1487.size-1]!.singletonWord < rawFrame01Block1488[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame01Block1488_checked

theorem rawFrame01Block1489_adjacent_checked : adjacentBlockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) (familyProgram 1) rawFrame01Block1489=true := by decide +kernel
theorem rawFrame01Block1489_checked : blockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) rawFrame01Block1489=true := adjacent_block_sound 1 (by decide) rawFrame01Block1489 rawFrame01Block1489_adjacent_checked
theorem rawFrame01Block1489_size_checked : (rawFrame01Block1489.size==256)=true := by decide +kernel
theorem rawFrame01Block1489_boundary_checked : decide (rawFrame01Block1488[rawFrame01Block1488.size-1]!.singletonWord < rawFrame01Block1489[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame01Block1489_checked

theorem rawFrame01Block1490_adjacent_checked : adjacentBlockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) (familyProgram 1) rawFrame01Block1490=true := by decide +kernel
theorem rawFrame01Block1490_checked : blockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) rawFrame01Block1490=true := adjacent_block_sound 1 (by decide) rawFrame01Block1490 rawFrame01Block1490_adjacent_checked
theorem rawFrame01Block1490_size_checked : (rawFrame01Block1490.size==256)=true := by decide +kernel
theorem rawFrame01Block1490_boundary_checked : decide (rawFrame01Block1489[rawFrame01Block1489.size-1]!.singletonWord < rawFrame01Block1490[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame01Block1490_checked

theorem rawFrame01Block1491_adjacent_checked : adjacentBlockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) (familyProgram 1) rawFrame01Block1491=true := by decide +kernel
theorem rawFrame01Block1491_checked : blockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) rawFrame01Block1491=true := adjacent_block_sound 1 (by decide) rawFrame01Block1491 rawFrame01Block1491_adjacent_checked
theorem rawFrame01Block1491_size_checked : (rawFrame01Block1491.size==256)=true := by decide +kernel
theorem rawFrame01Block1491_boundary_checked : decide (rawFrame01Block1490[rawFrame01Block1490.size-1]!.singletonWord < rawFrame01Block1491[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame01Block1491_checked

theorem rawFrame01Block1492_adjacent_checked : adjacentBlockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) (familyProgram 1) rawFrame01Block1492=true := by decide +kernel
theorem rawFrame01Block1492_checked : blockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) rawFrame01Block1492=true := adjacent_block_sound 1 (by decide) rawFrame01Block1492 rawFrame01Block1492_adjacent_checked
theorem rawFrame01Block1492_size_checked : (rawFrame01Block1492.size==256)=true := by decide +kernel
theorem rawFrame01Block1492_boundary_checked : decide (rawFrame01Block1491[rawFrame01Block1491.size-1]!.singletonWord < rawFrame01Block1492[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame01Block1492_checked

theorem rawFrame01Block1493_adjacent_checked : adjacentBlockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) (familyProgram 1) rawFrame01Block1493=true := by decide +kernel
theorem rawFrame01Block1493_checked : blockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) rawFrame01Block1493=true := adjacent_block_sound 1 (by decide) rawFrame01Block1493 rawFrame01Block1493_adjacent_checked
theorem rawFrame01Block1493_size_checked : (rawFrame01Block1493.size==256)=true := by decide +kernel
theorem rawFrame01Block1493_boundary_checked : decide (rawFrame01Block1492[rawFrame01Block1492.size-1]!.singletonWord < rawFrame01Block1493[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame01Block1493_checked

theorem rawFrame01Block1494_adjacent_checked : adjacentBlockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) (familyProgram 1) rawFrame01Block1494=true := by decide +kernel
theorem rawFrame01Block1494_checked : blockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) rawFrame01Block1494=true := adjacent_block_sound 1 (by decide) rawFrame01Block1494 rawFrame01Block1494_adjacent_checked
theorem rawFrame01Block1494_size_checked : (rawFrame01Block1494.size==256)=true := by decide +kernel
theorem rawFrame01Block1494_boundary_checked : decide (rawFrame01Block1493[rawFrame01Block1493.size-1]!.singletonWord < rawFrame01Block1494[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame01Block1494_checked

theorem rawFrame01Block1495_adjacent_checked : adjacentBlockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) (familyProgram 1) rawFrame01Block1495=true := by decide +kernel
theorem rawFrame01Block1495_checked : blockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) rawFrame01Block1495=true := adjacent_block_sound 1 (by decide) rawFrame01Block1495 rawFrame01Block1495_adjacent_checked
theorem rawFrame01Block1495_size_checked : (rawFrame01Block1495.size==256)=true := by decide +kernel
theorem rawFrame01Block1495_boundary_checked : decide (rawFrame01Block1494[rawFrame01Block1494.size-1]!.singletonWord < rawFrame01Block1495[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame01Block1495_checked

theorem rawFrame01Block1496_adjacent_checked : adjacentBlockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) (familyProgram 1) rawFrame01Block1496=true := by decide +kernel
theorem rawFrame01Block1496_checked : blockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) rawFrame01Block1496=true := adjacent_block_sound 1 (by decide) rawFrame01Block1496 rawFrame01Block1496_adjacent_checked
theorem rawFrame01Block1496_size_checked : (rawFrame01Block1496.size==256)=true := by decide +kernel
theorem rawFrame01Block1496_boundary_checked : decide (rawFrame01Block1495[rawFrame01Block1495.size-1]!.singletonWord < rawFrame01Block1496[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame01Block1496_checked

theorem rawFrame01Block1497_adjacent_checked : adjacentBlockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) (familyProgram 1) rawFrame01Block1497=true := by decide +kernel
theorem rawFrame01Block1497_checked : blockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) rawFrame01Block1497=true := adjacent_block_sound 1 (by decide) rawFrame01Block1497 rawFrame01Block1497_adjacent_checked
theorem rawFrame01Block1497_size_checked : (rawFrame01Block1497.size==256)=true := by decide +kernel
theorem rawFrame01Block1497_boundary_checked : decide (rawFrame01Block1496[rawFrame01Block1496.size-1]!.singletonWord < rawFrame01Block1497[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame01Block1497_checked

theorem rawFrame01Block1498_adjacent_checked : adjacentBlockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) (familyProgram 1) rawFrame01Block1498=true := by decide +kernel
theorem rawFrame01Block1498_checked : blockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) rawFrame01Block1498=true := adjacent_block_sound 1 (by decide) rawFrame01Block1498 rawFrame01Block1498_adjacent_checked
theorem rawFrame01Block1498_size_checked : (rawFrame01Block1498.size==256)=true := by decide +kernel
theorem rawFrame01Block1498_boundary_checked : decide (rawFrame01Block1497[rawFrame01Block1497.size-1]!.singletonWord < rawFrame01Block1498[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame01Block1498_checked

theorem rawFrame01Block1499_adjacent_checked : adjacentBlockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) (familyProgram 1) rawFrame01Block1499=true := by decide +kernel
theorem rawFrame01Block1499_checked : blockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) rawFrame01Block1499=true := adjacent_block_sound 1 (by decide) rawFrame01Block1499 rawFrame01Block1499_adjacent_checked
theorem rawFrame01Block1499_size_checked : (rawFrame01Block1499.size==256)=true := by decide +kernel
theorem rawFrame01Block1499_boundary_checked : decide (rawFrame01Block1498[rawFrame01Block1498.size-1]!.singletonWord < rawFrame01Block1499[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame01Block1499_checked

theorem rawFrame01Block1500_adjacent_checked : adjacentBlockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) (familyProgram 1) rawFrame01Block1500=true := by decide +kernel
theorem rawFrame01Block1500_checked : blockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) rawFrame01Block1500=true := adjacent_block_sound 1 (by decide) rawFrame01Block1500 rawFrame01Block1500_adjacent_checked
theorem rawFrame01Block1500_size_checked : (rawFrame01Block1500.size==256)=true := by decide +kernel
theorem rawFrame01Block1500_boundary_checked : decide (rawFrame01Block1499[rawFrame01Block1499.size-1]!.singletonWord < rawFrame01Block1500[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame01Block1500_checked

theorem rawFrame01Block1501_adjacent_checked : adjacentBlockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) (familyProgram 1) rawFrame01Block1501=true := by decide +kernel
theorem rawFrame01Block1501_checked : blockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) rawFrame01Block1501=true := adjacent_block_sound 1 (by decide) rawFrame01Block1501 rawFrame01Block1501_adjacent_checked
theorem rawFrame01Block1501_size_checked : (rawFrame01Block1501.size==256)=true := by decide +kernel
theorem rawFrame01Block1501_boundary_checked : decide (rawFrame01Block1500[rawFrame01Block1500.size-1]!.singletonWord < rawFrame01Block1501[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame01Block1501_checked

theorem rawFrame01Block1502_adjacent_checked : adjacentBlockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) (familyProgram 1) rawFrame01Block1502=true := by decide +kernel
theorem rawFrame01Block1502_checked : blockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) rawFrame01Block1502=true := adjacent_block_sound 1 (by decide) rawFrame01Block1502 rawFrame01Block1502_adjacent_checked
theorem rawFrame01Block1502_size_checked : (rawFrame01Block1502.size==256)=true := by decide +kernel
theorem rawFrame01Block1502_boundary_checked : decide (rawFrame01Block1501[rawFrame01Block1501.size-1]!.singletonWord < rawFrame01Block1502[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame01Block1502_checked

theorem rawFrame01Block1503_adjacent_checked : adjacentBlockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) (familyProgram 1) rawFrame01Block1503=true := by decide +kernel
theorem rawFrame01Block1503_checked : blockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) rawFrame01Block1503=true := adjacent_block_sound 1 (by decide) rawFrame01Block1503 rawFrame01Block1503_adjacent_checked
theorem rawFrame01Block1503_size_checked : (rawFrame01Block1503.size==256)=true := by decide +kernel
theorem rawFrame01Block1503_boundary_checked : decide (rawFrame01Block1502[rawFrame01Block1502.size-1]!.singletonWord < rawFrame01Block1503[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame01Block1503_checked

end TanukiP62.RawSyndromeCover.CertificateData
