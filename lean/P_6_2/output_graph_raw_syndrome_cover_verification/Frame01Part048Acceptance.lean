import P_6_2.output_graph_raw_syndrome_cover_verification.Frame01Part048
import P_6_2.output_graph_raw_syndrome_cover_verification.Frames
import P_6_2.output_graph_raw_syndrome_cover_verification.NormalizedTargets
import P_6_2.output_graph_raw_syndrome_cover_verification.Checks
import P_6_2.output_graph_raw_syndrome_cover_verification.AdjacentListEvaluation
import P_6_2.output_graph_raw_syndrome_cover_verification.Frame01Part047
namespace TanukiP62.RawSyndromeCover.CertificateData
open CoordinateSwapEvaluation
set_option maxHeartbeats 0
set_option maxRecDepth 100000

theorem rawFrame01Block1536_adjacent_checked : adjacentBlockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) (familyProgram 1) rawFrame01Block1536=true := by decide +kernel
theorem rawFrame01Block1536_checked : blockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) rawFrame01Block1536=true := adjacent_block_sound 1 (by decide) rawFrame01Block1536 rawFrame01Block1536_adjacent_checked
theorem rawFrame01Block1536_size_checked : (rawFrame01Block1536.size==256)=true := by decide +kernel
theorem rawFrame01Block1536_boundary_checked : decide (rawFrame01Block1535[rawFrame01Block1535.size-1]!.singletonWord < rawFrame01Block1536[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame01Block1536_checked

theorem rawFrame01Block1537_adjacent_checked : adjacentBlockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) (familyProgram 1) rawFrame01Block1537=true := by decide +kernel
theorem rawFrame01Block1537_checked : blockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) rawFrame01Block1537=true := adjacent_block_sound 1 (by decide) rawFrame01Block1537 rawFrame01Block1537_adjacent_checked
theorem rawFrame01Block1537_size_checked : (rawFrame01Block1537.size==256)=true := by decide +kernel
theorem rawFrame01Block1537_boundary_checked : decide (rawFrame01Block1536[rawFrame01Block1536.size-1]!.singletonWord < rawFrame01Block1537[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame01Block1537_checked

theorem rawFrame01Block1538_adjacent_checked : adjacentBlockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) (familyProgram 1) rawFrame01Block1538=true := by decide +kernel
theorem rawFrame01Block1538_checked : blockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) rawFrame01Block1538=true := adjacent_block_sound 1 (by decide) rawFrame01Block1538 rawFrame01Block1538_adjacent_checked
theorem rawFrame01Block1538_size_checked : (rawFrame01Block1538.size==256)=true := by decide +kernel
theorem rawFrame01Block1538_boundary_checked : decide (rawFrame01Block1537[rawFrame01Block1537.size-1]!.singletonWord < rawFrame01Block1538[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame01Block1538_checked

theorem rawFrame01Block1539_adjacent_checked : adjacentBlockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) (familyProgram 1) rawFrame01Block1539=true := by decide +kernel
theorem rawFrame01Block1539_checked : blockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) rawFrame01Block1539=true := adjacent_block_sound 1 (by decide) rawFrame01Block1539 rawFrame01Block1539_adjacent_checked
theorem rawFrame01Block1539_size_checked : (rawFrame01Block1539.size==256)=true := by decide +kernel
theorem rawFrame01Block1539_boundary_checked : decide (rawFrame01Block1538[rawFrame01Block1538.size-1]!.singletonWord < rawFrame01Block1539[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame01Block1539_checked

theorem rawFrame01Block1540_adjacent_checked : adjacentBlockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) (familyProgram 1) rawFrame01Block1540=true := by decide +kernel
theorem rawFrame01Block1540_checked : blockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) rawFrame01Block1540=true := adjacent_block_sound 1 (by decide) rawFrame01Block1540 rawFrame01Block1540_adjacent_checked
theorem rawFrame01Block1540_size_checked : (rawFrame01Block1540.size==256)=true := by decide +kernel
theorem rawFrame01Block1540_boundary_checked : decide (rawFrame01Block1539[rawFrame01Block1539.size-1]!.singletonWord < rawFrame01Block1540[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame01Block1540_checked

theorem rawFrame01Block1541_adjacent_checked : adjacentBlockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) (familyProgram 1) rawFrame01Block1541=true := by decide +kernel
theorem rawFrame01Block1541_checked : blockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) rawFrame01Block1541=true := adjacent_block_sound 1 (by decide) rawFrame01Block1541 rawFrame01Block1541_adjacent_checked
theorem rawFrame01Block1541_size_checked : (rawFrame01Block1541.size==256)=true := by decide +kernel
theorem rawFrame01Block1541_boundary_checked : decide (rawFrame01Block1540[rawFrame01Block1540.size-1]!.singletonWord < rawFrame01Block1541[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame01Block1541_checked

theorem rawFrame01Block1542_adjacent_checked : adjacentBlockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) (familyProgram 1) rawFrame01Block1542=true := by decide +kernel
theorem rawFrame01Block1542_checked : blockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) rawFrame01Block1542=true := adjacent_block_sound 1 (by decide) rawFrame01Block1542 rawFrame01Block1542_adjacent_checked
theorem rawFrame01Block1542_size_checked : (rawFrame01Block1542.size==256)=true := by decide +kernel
theorem rawFrame01Block1542_boundary_checked : decide (rawFrame01Block1541[rawFrame01Block1541.size-1]!.singletonWord < rawFrame01Block1542[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame01Block1542_checked

theorem rawFrame01Block1543_adjacent_checked : adjacentBlockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) (familyProgram 1) rawFrame01Block1543=true := by decide +kernel
theorem rawFrame01Block1543_checked : blockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) rawFrame01Block1543=true := adjacent_block_sound 1 (by decide) rawFrame01Block1543 rawFrame01Block1543_adjacent_checked
theorem rawFrame01Block1543_size_checked : (rawFrame01Block1543.size==256)=true := by decide +kernel
theorem rawFrame01Block1543_boundary_checked : decide (rawFrame01Block1542[rawFrame01Block1542.size-1]!.singletonWord < rawFrame01Block1543[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame01Block1543_checked

theorem rawFrame01Block1544_adjacent_checked : adjacentBlockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) (familyProgram 1) rawFrame01Block1544=true := by decide +kernel
theorem rawFrame01Block1544_checked : blockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) rawFrame01Block1544=true := adjacent_block_sound 1 (by decide) rawFrame01Block1544 rawFrame01Block1544_adjacent_checked
theorem rawFrame01Block1544_size_checked : (rawFrame01Block1544.size==256)=true := by decide +kernel
theorem rawFrame01Block1544_boundary_checked : decide (rawFrame01Block1543[rawFrame01Block1543.size-1]!.singletonWord < rawFrame01Block1544[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame01Block1544_checked

theorem rawFrame01Block1545_adjacent_checked : adjacentBlockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) (familyProgram 1) rawFrame01Block1545=true := by decide +kernel
theorem rawFrame01Block1545_checked : blockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) rawFrame01Block1545=true := adjacent_block_sound 1 (by decide) rawFrame01Block1545 rawFrame01Block1545_adjacent_checked
theorem rawFrame01Block1545_size_checked : (rawFrame01Block1545.size==256)=true := by decide +kernel
theorem rawFrame01Block1545_boundary_checked : decide (rawFrame01Block1544[rawFrame01Block1544.size-1]!.singletonWord < rawFrame01Block1545[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame01Block1545_checked

theorem rawFrame01Block1546_adjacent_checked : adjacentBlockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) (familyProgram 1) rawFrame01Block1546=true := by decide +kernel
theorem rawFrame01Block1546_checked : blockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) rawFrame01Block1546=true := adjacent_block_sound 1 (by decide) rawFrame01Block1546 rawFrame01Block1546_adjacent_checked
theorem rawFrame01Block1546_size_checked : (rawFrame01Block1546.size==256)=true := by decide +kernel
theorem rawFrame01Block1546_boundary_checked : decide (rawFrame01Block1545[rawFrame01Block1545.size-1]!.singletonWord < rawFrame01Block1546[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame01Block1546_checked

theorem rawFrame01Block1547_adjacent_checked : adjacentBlockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) (familyProgram 1) rawFrame01Block1547=true := by decide +kernel
theorem rawFrame01Block1547_checked : blockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) rawFrame01Block1547=true := adjacent_block_sound 1 (by decide) rawFrame01Block1547 rawFrame01Block1547_adjacent_checked
theorem rawFrame01Block1547_size_checked : (rawFrame01Block1547.size==256)=true := by decide +kernel
theorem rawFrame01Block1547_boundary_checked : decide (rawFrame01Block1546[rawFrame01Block1546.size-1]!.singletonWord < rawFrame01Block1547[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame01Block1547_checked

theorem rawFrame01Block1548_adjacent_checked : adjacentBlockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) (familyProgram 1) rawFrame01Block1548=true := by decide +kernel
theorem rawFrame01Block1548_checked : blockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) rawFrame01Block1548=true := adjacent_block_sound 1 (by decide) rawFrame01Block1548 rawFrame01Block1548_adjacent_checked
theorem rawFrame01Block1548_size_checked : (rawFrame01Block1548.size==256)=true := by decide +kernel
theorem rawFrame01Block1548_boundary_checked : decide (rawFrame01Block1547[rawFrame01Block1547.size-1]!.singletonWord < rawFrame01Block1548[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame01Block1548_checked

theorem rawFrame01Block1549_adjacent_checked : adjacentBlockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) (familyProgram 1) rawFrame01Block1549=true := by decide +kernel
theorem rawFrame01Block1549_checked : blockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) rawFrame01Block1549=true := adjacent_block_sound 1 (by decide) rawFrame01Block1549 rawFrame01Block1549_adjacent_checked
theorem rawFrame01Block1549_size_checked : (rawFrame01Block1549.size==256)=true := by decide +kernel
theorem rawFrame01Block1549_boundary_checked : decide (rawFrame01Block1548[rawFrame01Block1548.size-1]!.singletonWord < rawFrame01Block1549[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame01Block1549_checked

theorem rawFrame01Block1550_adjacent_checked : adjacentBlockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) (familyProgram 1) rawFrame01Block1550=true := by decide +kernel
theorem rawFrame01Block1550_checked : blockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) rawFrame01Block1550=true := adjacent_block_sound 1 (by decide) rawFrame01Block1550 rawFrame01Block1550_adjacent_checked
theorem rawFrame01Block1550_size_checked : (rawFrame01Block1550.size==256)=true := by decide +kernel
theorem rawFrame01Block1550_boundary_checked : decide (rawFrame01Block1549[rawFrame01Block1549.size-1]!.singletonWord < rawFrame01Block1550[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame01Block1550_checked

theorem rawFrame01Block1551_adjacent_checked : adjacentBlockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) (familyProgram 1) rawFrame01Block1551=true := by decide +kernel
theorem rawFrame01Block1551_checked : blockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) rawFrame01Block1551=true := adjacent_block_sound 1 (by decide) rawFrame01Block1551 rawFrame01Block1551_adjacent_checked
theorem rawFrame01Block1551_size_checked : (rawFrame01Block1551.size==256)=true := by decide +kernel
theorem rawFrame01Block1551_boundary_checked : decide (rawFrame01Block1550[rawFrame01Block1550.size-1]!.singletonWord < rawFrame01Block1551[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame01Block1551_checked

theorem rawFrame01Block1552_adjacent_checked : adjacentBlockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) (familyProgram 1) rawFrame01Block1552=true := by decide +kernel
theorem rawFrame01Block1552_checked : blockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) rawFrame01Block1552=true := adjacent_block_sound 1 (by decide) rawFrame01Block1552 rawFrame01Block1552_adjacent_checked
theorem rawFrame01Block1552_size_checked : (rawFrame01Block1552.size==256)=true := by decide +kernel
theorem rawFrame01Block1552_boundary_checked : decide (rawFrame01Block1551[rawFrame01Block1551.size-1]!.singletonWord < rawFrame01Block1552[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame01Block1552_checked

theorem rawFrame01Block1553_adjacent_checked : adjacentBlockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) (familyProgram 1) rawFrame01Block1553=true := by decide +kernel
theorem rawFrame01Block1553_checked : blockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) rawFrame01Block1553=true := adjacent_block_sound 1 (by decide) rawFrame01Block1553 rawFrame01Block1553_adjacent_checked
theorem rawFrame01Block1553_size_checked : (rawFrame01Block1553.size==256)=true := by decide +kernel
theorem rawFrame01Block1553_boundary_checked : decide (rawFrame01Block1552[rawFrame01Block1552.size-1]!.singletonWord < rawFrame01Block1553[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame01Block1553_checked

theorem rawFrame01Block1554_adjacent_checked : adjacentBlockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) (familyProgram 1) rawFrame01Block1554=true := by decide +kernel
theorem rawFrame01Block1554_checked : blockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) rawFrame01Block1554=true := adjacent_block_sound 1 (by decide) rawFrame01Block1554 rawFrame01Block1554_adjacent_checked
theorem rawFrame01Block1554_size_checked : (rawFrame01Block1554.size==256)=true := by decide +kernel
theorem rawFrame01Block1554_boundary_checked : decide (rawFrame01Block1553[rawFrame01Block1553.size-1]!.singletonWord < rawFrame01Block1554[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame01Block1554_checked

theorem rawFrame01Block1555_adjacent_checked : adjacentBlockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) (familyProgram 1) rawFrame01Block1555=true := by decide +kernel
theorem rawFrame01Block1555_checked : blockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) rawFrame01Block1555=true := adjacent_block_sound 1 (by decide) rawFrame01Block1555 rawFrame01Block1555_adjacent_checked
theorem rawFrame01Block1555_size_checked : (rawFrame01Block1555.size==256)=true := by decide +kernel
theorem rawFrame01Block1555_boundary_checked : decide (rawFrame01Block1554[rawFrame01Block1554.size-1]!.singletonWord < rawFrame01Block1555[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame01Block1555_checked

theorem rawFrame01Block1556_adjacent_checked : adjacentBlockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) (familyProgram 1) rawFrame01Block1556=true := by decide +kernel
theorem rawFrame01Block1556_checked : blockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) rawFrame01Block1556=true := adjacent_block_sound 1 (by decide) rawFrame01Block1556 rawFrame01Block1556_adjacent_checked
theorem rawFrame01Block1556_size_checked : (rawFrame01Block1556.size==256)=true := by decide +kernel
theorem rawFrame01Block1556_boundary_checked : decide (rawFrame01Block1555[rawFrame01Block1555.size-1]!.singletonWord < rawFrame01Block1556[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame01Block1556_checked

theorem rawFrame01Block1557_adjacent_checked : adjacentBlockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) (familyProgram 1) rawFrame01Block1557=true := by decide +kernel
theorem rawFrame01Block1557_checked : blockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) rawFrame01Block1557=true := adjacent_block_sound 1 (by decide) rawFrame01Block1557 rawFrame01Block1557_adjacent_checked
theorem rawFrame01Block1557_size_checked : (rawFrame01Block1557.size==256)=true := by decide +kernel
theorem rawFrame01Block1557_boundary_checked : decide (rawFrame01Block1556[rawFrame01Block1556.size-1]!.singletonWord < rawFrame01Block1557[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame01Block1557_checked

theorem rawFrame01Block1558_adjacent_checked : adjacentBlockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) (familyProgram 1) rawFrame01Block1558=true := by decide +kernel
theorem rawFrame01Block1558_checked : blockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) rawFrame01Block1558=true := adjacent_block_sound 1 (by decide) rawFrame01Block1558 rawFrame01Block1558_adjacent_checked
theorem rawFrame01Block1558_size_checked : (rawFrame01Block1558.size==256)=true := by decide +kernel
theorem rawFrame01Block1558_boundary_checked : decide (rawFrame01Block1557[rawFrame01Block1557.size-1]!.singletonWord < rawFrame01Block1558[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame01Block1558_checked

theorem rawFrame01Block1559_adjacent_checked : adjacentBlockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) (familyProgram 1) rawFrame01Block1559=true := by decide +kernel
theorem rawFrame01Block1559_checked : blockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) rawFrame01Block1559=true := adjacent_block_sound 1 (by decide) rawFrame01Block1559 rawFrame01Block1559_adjacent_checked
theorem rawFrame01Block1559_size_checked : (rawFrame01Block1559.size==256)=true := by decide +kernel
theorem rawFrame01Block1559_boundary_checked : decide (rawFrame01Block1558[rawFrame01Block1558.size-1]!.singletonWord < rawFrame01Block1559[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame01Block1559_checked

theorem rawFrame01Block1560_adjacent_checked : adjacentBlockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) (familyProgram 1) rawFrame01Block1560=true := by decide +kernel
theorem rawFrame01Block1560_checked : blockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) rawFrame01Block1560=true := adjacent_block_sound 1 (by decide) rawFrame01Block1560 rawFrame01Block1560_adjacent_checked
theorem rawFrame01Block1560_size_checked : (rawFrame01Block1560.size==256)=true := by decide +kernel
theorem rawFrame01Block1560_boundary_checked : decide (rawFrame01Block1559[rawFrame01Block1559.size-1]!.singletonWord < rawFrame01Block1560[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame01Block1560_checked

theorem rawFrame01Block1561_adjacent_checked : adjacentBlockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) (familyProgram 1) rawFrame01Block1561=true := by decide +kernel
theorem rawFrame01Block1561_checked : blockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) rawFrame01Block1561=true := adjacent_block_sound 1 (by decide) rawFrame01Block1561 rawFrame01Block1561_adjacent_checked
theorem rawFrame01Block1561_size_checked : (rawFrame01Block1561.size==256)=true := by decide +kernel
theorem rawFrame01Block1561_boundary_checked : decide (rawFrame01Block1560[rawFrame01Block1560.size-1]!.singletonWord < rawFrame01Block1561[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame01Block1561_checked

theorem rawFrame01Block1562_adjacent_checked : adjacentBlockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) (familyProgram 1) rawFrame01Block1562=true := by decide +kernel
theorem rawFrame01Block1562_checked : blockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) rawFrame01Block1562=true := adjacent_block_sound 1 (by decide) rawFrame01Block1562 rawFrame01Block1562_adjacent_checked
theorem rawFrame01Block1562_size_checked : (rawFrame01Block1562.size==256)=true := by decide +kernel
theorem rawFrame01Block1562_boundary_checked : decide (rawFrame01Block1561[rawFrame01Block1561.size-1]!.singletonWord < rawFrame01Block1562[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame01Block1562_checked

theorem rawFrame01Block1563_adjacent_checked : adjacentBlockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) (familyProgram 1) rawFrame01Block1563=true := by decide +kernel
theorem rawFrame01Block1563_checked : blockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) rawFrame01Block1563=true := adjacent_block_sound 1 (by decide) rawFrame01Block1563 rawFrame01Block1563_adjacent_checked
theorem rawFrame01Block1563_size_checked : (rawFrame01Block1563.size==256)=true := by decide +kernel
theorem rawFrame01Block1563_boundary_checked : decide (rawFrame01Block1562[rawFrame01Block1562.size-1]!.singletonWord < rawFrame01Block1563[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame01Block1563_checked

theorem rawFrame01Block1564_adjacent_checked : adjacentBlockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) (familyProgram 1) rawFrame01Block1564=true := by decide +kernel
theorem rawFrame01Block1564_checked : blockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) rawFrame01Block1564=true := adjacent_block_sound 1 (by decide) rawFrame01Block1564 rawFrame01Block1564_adjacent_checked
theorem rawFrame01Block1564_size_checked : (rawFrame01Block1564.size==256)=true := by decide +kernel
theorem rawFrame01Block1564_boundary_checked : decide (rawFrame01Block1563[rawFrame01Block1563.size-1]!.singletonWord < rawFrame01Block1564[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame01Block1564_checked

theorem rawFrame01Block1565_adjacent_checked : adjacentBlockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) (familyProgram 1) rawFrame01Block1565=true := by decide +kernel
theorem rawFrame01Block1565_checked : blockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) rawFrame01Block1565=true := adjacent_block_sound 1 (by decide) rawFrame01Block1565 rawFrame01Block1565_adjacent_checked
theorem rawFrame01Block1565_size_checked : (rawFrame01Block1565.size==256)=true := by decide +kernel
theorem rawFrame01Block1565_boundary_checked : decide (rawFrame01Block1564[rawFrame01Block1564.size-1]!.singletonWord < rawFrame01Block1565[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame01Block1565_checked

theorem rawFrame01Block1566_adjacent_checked : adjacentBlockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) (familyProgram 1) rawFrame01Block1566=true := by decide +kernel
theorem rawFrame01Block1566_checked : blockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) rawFrame01Block1566=true := adjacent_block_sound 1 (by decide) rawFrame01Block1566 rawFrame01Block1566_adjacent_checked
theorem rawFrame01Block1566_size_checked : (rawFrame01Block1566.size==256)=true := by decide +kernel
theorem rawFrame01Block1566_boundary_checked : decide (rawFrame01Block1565[rawFrame01Block1565.size-1]!.singletonWord < rawFrame01Block1566[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame01Block1566_checked

theorem rawFrame01Block1567_adjacent_checked : adjacentBlockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) (familyProgram 1) rawFrame01Block1567=true := by decide +kernel
theorem rawFrame01Block1567_checked : blockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) rawFrame01Block1567=true := adjacent_block_sound 1 (by decide) rawFrame01Block1567 rawFrame01Block1567_adjacent_checked
theorem rawFrame01Block1567_size_checked : (rawFrame01Block1567.size==256)=true := by decide +kernel
theorem rawFrame01Block1567_boundary_checked : decide (rawFrame01Block1566[rawFrame01Block1566.size-1]!.singletonWord < rawFrame01Block1567[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame01Block1567_checked

end TanukiP62.RawSyndromeCover.CertificateData
