import P_6_2.output_graph_raw_syndrome_cover_verification.Frame01Part047
import P_6_2.output_graph_raw_syndrome_cover_verification.Frames
import P_6_2.output_graph_raw_syndrome_cover_verification.NormalizedTargets
import P_6_2.output_graph_raw_syndrome_cover_verification.Checks
import P_6_2.output_graph_raw_syndrome_cover_verification.AdjacentListEvaluation
import P_6_2.output_graph_raw_syndrome_cover_verification.Frame01Part046
namespace TanukiP62.RawSyndromeCover.CertificateData
open CoordinateSwapEvaluation
set_option maxHeartbeats 0
set_option maxRecDepth 100000

theorem rawFrame01Block1504_adjacent_checked : adjacentBlockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) (familyProgram 1) rawFrame01Block1504=true := by decide +kernel
theorem rawFrame01Block1504_checked : blockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) rawFrame01Block1504=true := adjacent_block_sound 1 (by decide) rawFrame01Block1504 rawFrame01Block1504_adjacent_checked
theorem rawFrame01Block1504_size_checked : (rawFrame01Block1504.size==256)=true := by decide +kernel
theorem rawFrame01Block1504_boundary_checked : decide (rawFrame01Block1503[rawFrame01Block1503.size-1]!.singletonWord < rawFrame01Block1504[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame01Block1504_checked

theorem rawFrame01Block1505_adjacent_checked : adjacentBlockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) (familyProgram 1) rawFrame01Block1505=true := by decide +kernel
theorem rawFrame01Block1505_checked : blockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) rawFrame01Block1505=true := adjacent_block_sound 1 (by decide) rawFrame01Block1505 rawFrame01Block1505_adjacent_checked
theorem rawFrame01Block1505_size_checked : (rawFrame01Block1505.size==256)=true := by decide +kernel
theorem rawFrame01Block1505_boundary_checked : decide (rawFrame01Block1504[rawFrame01Block1504.size-1]!.singletonWord < rawFrame01Block1505[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame01Block1505_checked

theorem rawFrame01Block1506_adjacent_checked : adjacentBlockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) (familyProgram 1) rawFrame01Block1506=true := by decide +kernel
theorem rawFrame01Block1506_checked : blockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) rawFrame01Block1506=true := adjacent_block_sound 1 (by decide) rawFrame01Block1506 rawFrame01Block1506_adjacent_checked
theorem rawFrame01Block1506_size_checked : (rawFrame01Block1506.size==256)=true := by decide +kernel
theorem rawFrame01Block1506_boundary_checked : decide (rawFrame01Block1505[rawFrame01Block1505.size-1]!.singletonWord < rawFrame01Block1506[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame01Block1506_checked

theorem rawFrame01Block1507_adjacent_checked : adjacentBlockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) (familyProgram 1) rawFrame01Block1507=true := by decide +kernel
theorem rawFrame01Block1507_checked : blockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) rawFrame01Block1507=true := adjacent_block_sound 1 (by decide) rawFrame01Block1507 rawFrame01Block1507_adjacent_checked
theorem rawFrame01Block1507_size_checked : (rawFrame01Block1507.size==256)=true := by decide +kernel
theorem rawFrame01Block1507_boundary_checked : decide (rawFrame01Block1506[rawFrame01Block1506.size-1]!.singletonWord < rawFrame01Block1507[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame01Block1507_checked

theorem rawFrame01Block1508_adjacent_checked : adjacentBlockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) (familyProgram 1) rawFrame01Block1508=true := by decide +kernel
theorem rawFrame01Block1508_checked : blockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) rawFrame01Block1508=true := adjacent_block_sound 1 (by decide) rawFrame01Block1508 rawFrame01Block1508_adjacent_checked
theorem rawFrame01Block1508_size_checked : (rawFrame01Block1508.size==256)=true := by decide +kernel
theorem rawFrame01Block1508_boundary_checked : decide (rawFrame01Block1507[rawFrame01Block1507.size-1]!.singletonWord < rawFrame01Block1508[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame01Block1508_checked

theorem rawFrame01Block1509_adjacent_checked : adjacentBlockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) (familyProgram 1) rawFrame01Block1509=true := by decide +kernel
theorem rawFrame01Block1509_checked : blockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) rawFrame01Block1509=true := adjacent_block_sound 1 (by decide) rawFrame01Block1509 rawFrame01Block1509_adjacent_checked
theorem rawFrame01Block1509_size_checked : (rawFrame01Block1509.size==256)=true := by decide +kernel
theorem rawFrame01Block1509_boundary_checked : decide (rawFrame01Block1508[rawFrame01Block1508.size-1]!.singletonWord < rawFrame01Block1509[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame01Block1509_checked

theorem rawFrame01Block1510_adjacent_checked : adjacentBlockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) (familyProgram 1) rawFrame01Block1510=true := by decide +kernel
theorem rawFrame01Block1510_checked : blockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) rawFrame01Block1510=true := adjacent_block_sound 1 (by decide) rawFrame01Block1510 rawFrame01Block1510_adjacent_checked
theorem rawFrame01Block1510_size_checked : (rawFrame01Block1510.size==256)=true := by decide +kernel
theorem rawFrame01Block1510_boundary_checked : decide (rawFrame01Block1509[rawFrame01Block1509.size-1]!.singletonWord < rawFrame01Block1510[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame01Block1510_checked

theorem rawFrame01Block1511_adjacent_checked : adjacentBlockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) (familyProgram 1) rawFrame01Block1511=true := by decide +kernel
theorem rawFrame01Block1511_checked : blockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) rawFrame01Block1511=true := adjacent_block_sound 1 (by decide) rawFrame01Block1511 rawFrame01Block1511_adjacent_checked
theorem rawFrame01Block1511_size_checked : (rawFrame01Block1511.size==256)=true := by decide +kernel
theorem rawFrame01Block1511_boundary_checked : decide (rawFrame01Block1510[rawFrame01Block1510.size-1]!.singletonWord < rawFrame01Block1511[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame01Block1511_checked

theorem rawFrame01Block1512_adjacent_checked : adjacentBlockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) (familyProgram 1) rawFrame01Block1512=true := by decide +kernel
theorem rawFrame01Block1512_checked : blockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) rawFrame01Block1512=true := adjacent_block_sound 1 (by decide) rawFrame01Block1512 rawFrame01Block1512_adjacent_checked
theorem rawFrame01Block1512_size_checked : (rawFrame01Block1512.size==256)=true := by decide +kernel
theorem rawFrame01Block1512_boundary_checked : decide (rawFrame01Block1511[rawFrame01Block1511.size-1]!.singletonWord < rawFrame01Block1512[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame01Block1512_checked

theorem rawFrame01Block1513_adjacent_checked : adjacentBlockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) (familyProgram 1) rawFrame01Block1513=true := by decide +kernel
theorem rawFrame01Block1513_checked : blockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) rawFrame01Block1513=true := adjacent_block_sound 1 (by decide) rawFrame01Block1513 rawFrame01Block1513_adjacent_checked
theorem rawFrame01Block1513_size_checked : (rawFrame01Block1513.size==256)=true := by decide +kernel
theorem rawFrame01Block1513_boundary_checked : decide (rawFrame01Block1512[rawFrame01Block1512.size-1]!.singletonWord < rawFrame01Block1513[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame01Block1513_checked

theorem rawFrame01Block1514_adjacent_checked : adjacentBlockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) (familyProgram 1) rawFrame01Block1514=true := by decide +kernel
theorem rawFrame01Block1514_checked : blockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) rawFrame01Block1514=true := adjacent_block_sound 1 (by decide) rawFrame01Block1514 rawFrame01Block1514_adjacent_checked
theorem rawFrame01Block1514_size_checked : (rawFrame01Block1514.size==256)=true := by decide +kernel
theorem rawFrame01Block1514_boundary_checked : decide (rawFrame01Block1513[rawFrame01Block1513.size-1]!.singletonWord < rawFrame01Block1514[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame01Block1514_checked

theorem rawFrame01Block1515_adjacent_checked : adjacentBlockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) (familyProgram 1) rawFrame01Block1515=true := by decide +kernel
theorem rawFrame01Block1515_checked : blockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) rawFrame01Block1515=true := adjacent_block_sound 1 (by decide) rawFrame01Block1515 rawFrame01Block1515_adjacent_checked
theorem rawFrame01Block1515_size_checked : (rawFrame01Block1515.size==256)=true := by decide +kernel
theorem rawFrame01Block1515_boundary_checked : decide (rawFrame01Block1514[rawFrame01Block1514.size-1]!.singletonWord < rawFrame01Block1515[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame01Block1515_checked

theorem rawFrame01Block1516_adjacent_checked : adjacentBlockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) (familyProgram 1) rawFrame01Block1516=true := by decide +kernel
theorem rawFrame01Block1516_checked : blockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) rawFrame01Block1516=true := adjacent_block_sound 1 (by decide) rawFrame01Block1516 rawFrame01Block1516_adjacent_checked
theorem rawFrame01Block1516_size_checked : (rawFrame01Block1516.size==256)=true := by decide +kernel
theorem rawFrame01Block1516_boundary_checked : decide (rawFrame01Block1515[rawFrame01Block1515.size-1]!.singletonWord < rawFrame01Block1516[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame01Block1516_checked

theorem rawFrame01Block1517_adjacent_checked : adjacentBlockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) (familyProgram 1) rawFrame01Block1517=true := by decide +kernel
theorem rawFrame01Block1517_checked : blockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) rawFrame01Block1517=true := adjacent_block_sound 1 (by decide) rawFrame01Block1517 rawFrame01Block1517_adjacent_checked
theorem rawFrame01Block1517_size_checked : (rawFrame01Block1517.size==256)=true := by decide +kernel
theorem rawFrame01Block1517_boundary_checked : decide (rawFrame01Block1516[rawFrame01Block1516.size-1]!.singletonWord < rawFrame01Block1517[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame01Block1517_checked

theorem rawFrame01Block1518_adjacent_checked : adjacentBlockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) (familyProgram 1) rawFrame01Block1518=true := by decide +kernel
theorem rawFrame01Block1518_checked : blockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) rawFrame01Block1518=true := adjacent_block_sound 1 (by decide) rawFrame01Block1518 rawFrame01Block1518_adjacent_checked
theorem rawFrame01Block1518_size_checked : (rawFrame01Block1518.size==256)=true := by decide +kernel
theorem rawFrame01Block1518_boundary_checked : decide (rawFrame01Block1517[rawFrame01Block1517.size-1]!.singletonWord < rawFrame01Block1518[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame01Block1518_checked

theorem rawFrame01Block1519_adjacent_checked : adjacentBlockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) (familyProgram 1) rawFrame01Block1519=true := by decide +kernel
theorem rawFrame01Block1519_checked : blockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) rawFrame01Block1519=true := adjacent_block_sound 1 (by decide) rawFrame01Block1519 rawFrame01Block1519_adjacent_checked
theorem rawFrame01Block1519_size_checked : (rawFrame01Block1519.size==256)=true := by decide +kernel
theorem rawFrame01Block1519_boundary_checked : decide (rawFrame01Block1518[rawFrame01Block1518.size-1]!.singletonWord < rawFrame01Block1519[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame01Block1519_checked

theorem rawFrame01Block1520_adjacent_checked : adjacentBlockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) (familyProgram 1) rawFrame01Block1520=true := by decide +kernel
theorem rawFrame01Block1520_checked : blockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) rawFrame01Block1520=true := adjacent_block_sound 1 (by decide) rawFrame01Block1520 rawFrame01Block1520_adjacent_checked
theorem rawFrame01Block1520_size_checked : (rawFrame01Block1520.size==256)=true := by decide +kernel
theorem rawFrame01Block1520_boundary_checked : decide (rawFrame01Block1519[rawFrame01Block1519.size-1]!.singletonWord < rawFrame01Block1520[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame01Block1520_checked

theorem rawFrame01Block1521_adjacent_checked : adjacentBlockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) (familyProgram 1) rawFrame01Block1521=true := by decide +kernel
theorem rawFrame01Block1521_checked : blockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) rawFrame01Block1521=true := adjacent_block_sound 1 (by decide) rawFrame01Block1521 rawFrame01Block1521_adjacent_checked
theorem rawFrame01Block1521_size_checked : (rawFrame01Block1521.size==256)=true := by decide +kernel
theorem rawFrame01Block1521_boundary_checked : decide (rawFrame01Block1520[rawFrame01Block1520.size-1]!.singletonWord < rawFrame01Block1521[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame01Block1521_checked

theorem rawFrame01Block1522_adjacent_checked : adjacentBlockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) (familyProgram 1) rawFrame01Block1522=true := by decide +kernel
theorem rawFrame01Block1522_checked : blockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) rawFrame01Block1522=true := adjacent_block_sound 1 (by decide) rawFrame01Block1522 rawFrame01Block1522_adjacent_checked
theorem rawFrame01Block1522_size_checked : (rawFrame01Block1522.size==256)=true := by decide +kernel
theorem rawFrame01Block1522_boundary_checked : decide (rawFrame01Block1521[rawFrame01Block1521.size-1]!.singletonWord < rawFrame01Block1522[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame01Block1522_checked

theorem rawFrame01Block1523_adjacent_checked : adjacentBlockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) (familyProgram 1) rawFrame01Block1523=true := by decide +kernel
theorem rawFrame01Block1523_checked : blockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) rawFrame01Block1523=true := adjacent_block_sound 1 (by decide) rawFrame01Block1523 rawFrame01Block1523_adjacent_checked
theorem rawFrame01Block1523_size_checked : (rawFrame01Block1523.size==256)=true := by decide +kernel
theorem rawFrame01Block1523_boundary_checked : decide (rawFrame01Block1522[rawFrame01Block1522.size-1]!.singletonWord < rawFrame01Block1523[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame01Block1523_checked

theorem rawFrame01Block1524_adjacent_checked : adjacentBlockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) (familyProgram 1) rawFrame01Block1524=true := by decide +kernel
theorem rawFrame01Block1524_checked : blockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) rawFrame01Block1524=true := adjacent_block_sound 1 (by decide) rawFrame01Block1524 rawFrame01Block1524_adjacent_checked
theorem rawFrame01Block1524_size_checked : (rawFrame01Block1524.size==256)=true := by decide +kernel
theorem rawFrame01Block1524_boundary_checked : decide (rawFrame01Block1523[rawFrame01Block1523.size-1]!.singletonWord < rawFrame01Block1524[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame01Block1524_checked

theorem rawFrame01Block1525_adjacent_checked : adjacentBlockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) (familyProgram 1) rawFrame01Block1525=true := by decide +kernel
theorem rawFrame01Block1525_checked : blockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) rawFrame01Block1525=true := adjacent_block_sound 1 (by decide) rawFrame01Block1525 rawFrame01Block1525_adjacent_checked
theorem rawFrame01Block1525_size_checked : (rawFrame01Block1525.size==256)=true := by decide +kernel
theorem rawFrame01Block1525_boundary_checked : decide (rawFrame01Block1524[rawFrame01Block1524.size-1]!.singletonWord < rawFrame01Block1525[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame01Block1525_checked

theorem rawFrame01Block1526_adjacent_checked : adjacentBlockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) (familyProgram 1) rawFrame01Block1526=true := by decide +kernel
theorem rawFrame01Block1526_checked : blockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) rawFrame01Block1526=true := adjacent_block_sound 1 (by decide) rawFrame01Block1526 rawFrame01Block1526_adjacent_checked
theorem rawFrame01Block1526_size_checked : (rawFrame01Block1526.size==256)=true := by decide +kernel
theorem rawFrame01Block1526_boundary_checked : decide (rawFrame01Block1525[rawFrame01Block1525.size-1]!.singletonWord < rawFrame01Block1526[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame01Block1526_checked

theorem rawFrame01Block1527_adjacent_checked : adjacentBlockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) (familyProgram 1) rawFrame01Block1527=true := by decide +kernel
theorem rawFrame01Block1527_checked : blockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) rawFrame01Block1527=true := adjacent_block_sound 1 (by decide) rawFrame01Block1527 rawFrame01Block1527_adjacent_checked
theorem rawFrame01Block1527_size_checked : (rawFrame01Block1527.size==256)=true := by decide +kernel
theorem rawFrame01Block1527_boundary_checked : decide (rawFrame01Block1526[rawFrame01Block1526.size-1]!.singletonWord < rawFrame01Block1527[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame01Block1527_checked

theorem rawFrame01Block1528_adjacent_checked : adjacentBlockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) (familyProgram 1) rawFrame01Block1528=true := by decide +kernel
theorem rawFrame01Block1528_checked : blockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) rawFrame01Block1528=true := adjacent_block_sound 1 (by decide) rawFrame01Block1528 rawFrame01Block1528_adjacent_checked
theorem rawFrame01Block1528_size_checked : (rawFrame01Block1528.size==256)=true := by decide +kernel
theorem rawFrame01Block1528_boundary_checked : decide (rawFrame01Block1527[rawFrame01Block1527.size-1]!.singletonWord < rawFrame01Block1528[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame01Block1528_checked

theorem rawFrame01Block1529_adjacent_checked : adjacentBlockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) (familyProgram 1) rawFrame01Block1529=true := by decide +kernel
theorem rawFrame01Block1529_checked : blockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) rawFrame01Block1529=true := adjacent_block_sound 1 (by decide) rawFrame01Block1529 rawFrame01Block1529_adjacent_checked
theorem rawFrame01Block1529_size_checked : (rawFrame01Block1529.size==256)=true := by decide +kernel
theorem rawFrame01Block1529_boundary_checked : decide (rawFrame01Block1528[rawFrame01Block1528.size-1]!.singletonWord < rawFrame01Block1529[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame01Block1529_checked

theorem rawFrame01Block1530_adjacent_checked : adjacentBlockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) (familyProgram 1) rawFrame01Block1530=true := by decide +kernel
theorem rawFrame01Block1530_checked : blockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) rawFrame01Block1530=true := adjacent_block_sound 1 (by decide) rawFrame01Block1530 rawFrame01Block1530_adjacent_checked
theorem rawFrame01Block1530_size_checked : (rawFrame01Block1530.size==256)=true := by decide +kernel
theorem rawFrame01Block1530_boundary_checked : decide (rawFrame01Block1529[rawFrame01Block1529.size-1]!.singletonWord < rawFrame01Block1530[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame01Block1530_checked

theorem rawFrame01Block1531_adjacent_checked : adjacentBlockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) (familyProgram 1) rawFrame01Block1531=true := by decide +kernel
theorem rawFrame01Block1531_checked : blockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) rawFrame01Block1531=true := adjacent_block_sound 1 (by decide) rawFrame01Block1531 rawFrame01Block1531_adjacent_checked
theorem rawFrame01Block1531_size_checked : (rawFrame01Block1531.size==256)=true := by decide +kernel
theorem rawFrame01Block1531_boundary_checked : decide (rawFrame01Block1530[rawFrame01Block1530.size-1]!.singletonWord < rawFrame01Block1531[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame01Block1531_checked

theorem rawFrame01Block1532_adjacent_checked : adjacentBlockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) (familyProgram 1) rawFrame01Block1532=true := by decide +kernel
theorem rawFrame01Block1532_checked : blockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) rawFrame01Block1532=true := adjacent_block_sound 1 (by decide) rawFrame01Block1532 rawFrame01Block1532_adjacent_checked
theorem rawFrame01Block1532_size_checked : (rawFrame01Block1532.size==256)=true := by decide +kernel
theorem rawFrame01Block1532_boundary_checked : decide (rawFrame01Block1531[rawFrame01Block1531.size-1]!.singletonWord < rawFrame01Block1532[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame01Block1532_checked

theorem rawFrame01Block1533_adjacent_checked : adjacentBlockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) (familyProgram 1) rawFrame01Block1533=true := by decide +kernel
theorem rawFrame01Block1533_checked : blockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) rawFrame01Block1533=true := adjacent_block_sound 1 (by decide) rawFrame01Block1533 rawFrame01Block1533_adjacent_checked
theorem rawFrame01Block1533_size_checked : (rawFrame01Block1533.size==256)=true := by decide +kernel
theorem rawFrame01Block1533_boundary_checked : decide (rawFrame01Block1532[rawFrame01Block1532.size-1]!.singletonWord < rawFrame01Block1533[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame01Block1533_checked

theorem rawFrame01Block1534_adjacent_checked : adjacentBlockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) (familyProgram 1) rawFrame01Block1534=true := by decide +kernel
theorem rawFrame01Block1534_checked : blockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) rawFrame01Block1534=true := adjacent_block_sound 1 (by decide) rawFrame01Block1534 rawFrame01Block1534_adjacent_checked
theorem rawFrame01Block1534_size_checked : (rawFrame01Block1534.size==256)=true := by decide +kernel
theorem rawFrame01Block1534_boundary_checked : decide (rawFrame01Block1533[rawFrame01Block1533.size-1]!.singletonWord < rawFrame01Block1534[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame01Block1534_checked

theorem rawFrame01Block1535_adjacent_checked : adjacentBlockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) (familyProgram 1) rawFrame01Block1535=true := by decide +kernel
theorem rawFrame01Block1535_checked : blockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) rawFrame01Block1535=true := adjacent_block_sound 1 (by decide) rawFrame01Block1535 rawFrame01Block1535_adjacent_checked
theorem rawFrame01Block1535_size_checked : (rawFrame01Block1535.size==256)=true := by decide +kernel
theorem rawFrame01Block1535_boundary_checked : decide (rawFrame01Block1534[rawFrame01Block1534.size-1]!.singletonWord < rawFrame01Block1535[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame01Block1535_checked

end TanukiP62.RawSyndromeCover.CertificateData
