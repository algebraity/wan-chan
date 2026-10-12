import P_6_2.output_graph_raw_syndrome_cover_verification.Frame01Part049
import P_6_2.output_graph_raw_syndrome_cover_verification.Frames
import P_6_2.output_graph_raw_syndrome_cover_verification.NormalizedTargets
import P_6_2.output_graph_raw_syndrome_cover_verification.Checks
import P_6_2.output_graph_raw_syndrome_cover_verification.AdjacentListEvaluation
import P_6_2.output_graph_raw_syndrome_cover_verification.Frame01Part048
namespace TanukiP62.RawSyndromeCover.CertificateData
open CoordinateSwapEvaluation
set_option maxHeartbeats 0
set_option maxRecDepth 100000

theorem rawFrame01Block1568_adjacent_checked : adjacentBlockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) (familyProgram 1) rawFrame01Block1568=true := by decide +kernel
theorem rawFrame01Block1568_checked : blockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) rawFrame01Block1568=true := adjacent_block_sound 1 (by decide) rawFrame01Block1568 rawFrame01Block1568_adjacent_checked
theorem rawFrame01Block1568_size_checked : (rawFrame01Block1568.size==256)=true := by decide +kernel
theorem rawFrame01Block1568_boundary_checked : decide (rawFrame01Block1567[rawFrame01Block1567.size-1]!.singletonWord < rawFrame01Block1568[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame01Block1568_checked

theorem rawFrame01Block1569_adjacent_checked : adjacentBlockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) (familyProgram 1) rawFrame01Block1569=true := by decide +kernel
theorem rawFrame01Block1569_checked : blockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) rawFrame01Block1569=true := adjacent_block_sound 1 (by decide) rawFrame01Block1569 rawFrame01Block1569_adjacent_checked
theorem rawFrame01Block1569_size_checked : (rawFrame01Block1569.size==256)=true := by decide +kernel
theorem rawFrame01Block1569_boundary_checked : decide (rawFrame01Block1568[rawFrame01Block1568.size-1]!.singletonWord < rawFrame01Block1569[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame01Block1569_checked

theorem rawFrame01Block1570_adjacent_checked : adjacentBlockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) (familyProgram 1) rawFrame01Block1570=true := by decide +kernel
theorem rawFrame01Block1570_checked : blockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) rawFrame01Block1570=true := adjacent_block_sound 1 (by decide) rawFrame01Block1570 rawFrame01Block1570_adjacent_checked
theorem rawFrame01Block1570_size_checked : (rawFrame01Block1570.size==256)=true := by decide +kernel
theorem rawFrame01Block1570_boundary_checked : decide (rawFrame01Block1569[rawFrame01Block1569.size-1]!.singletonWord < rawFrame01Block1570[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame01Block1570_checked

theorem rawFrame01Block1571_adjacent_checked : adjacentBlockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) (familyProgram 1) rawFrame01Block1571=true := by decide +kernel
theorem rawFrame01Block1571_checked : blockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) rawFrame01Block1571=true := adjacent_block_sound 1 (by decide) rawFrame01Block1571 rawFrame01Block1571_adjacent_checked
theorem rawFrame01Block1571_size_checked : (rawFrame01Block1571.size==256)=true := by decide +kernel
theorem rawFrame01Block1571_boundary_checked : decide (rawFrame01Block1570[rawFrame01Block1570.size-1]!.singletonWord < rawFrame01Block1571[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame01Block1571_checked

theorem rawFrame01Block1572_adjacent_checked : adjacentBlockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) (familyProgram 1) rawFrame01Block1572=true := by decide +kernel
theorem rawFrame01Block1572_checked : blockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) rawFrame01Block1572=true := adjacent_block_sound 1 (by decide) rawFrame01Block1572 rawFrame01Block1572_adjacent_checked
theorem rawFrame01Block1572_size_checked : (rawFrame01Block1572.size==256)=true := by decide +kernel
theorem rawFrame01Block1572_boundary_checked : decide (rawFrame01Block1571[rawFrame01Block1571.size-1]!.singletonWord < rawFrame01Block1572[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame01Block1572_checked

theorem rawFrame01Block1573_adjacent_checked : adjacentBlockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) (familyProgram 1) rawFrame01Block1573=true := by decide +kernel
theorem rawFrame01Block1573_checked : blockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) rawFrame01Block1573=true := adjacent_block_sound 1 (by decide) rawFrame01Block1573 rawFrame01Block1573_adjacent_checked
theorem rawFrame01Block1573_size_checked : (rawFrame01Block1573.size==256)=true := by decide +kernel
theorem rawFrame01Block1573_boundary_checked : decide (rawFrame01Block1572[rawFrame01Block1572.size-1]!.singletonWord < rawFrame01Block1573[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame01Block1573_checked

theorem rawFrame01Block1574_adjacent_checked : adjacentBlockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) (familyProgram 1) rawFrame01Block1574=true := by decide +kernel
theorem rawFrame01Block1574_checked : blockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) rawFrame01Block1574=true := adjacent_block_sound 1 (by decide) rawFrame01Block1574 rawFrame01Block1574_adjacent_checked
theorem rawFrame01Block1574_size_checked : (rawFrame01Block1574.size==256)=true := by decide +kernel
theorem rawFrame01Block1574_boundary_checked : decide (rawFrame01Block1573[rawFrame01Block1573.size-1]!.singletonWord < rawFrame01Block1574[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame01Block1574_checked

theorem rawFrame01Block1575_adjacent_checked : adjacentBlockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) (familyProgram 1) rawFrame01Block1575=true := by decide +kernel
theorem rawFrame01Block1575_checked : blockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) rawFrame01Block1575=true := adjacent_block_sound 1 (by decide) rawFrame01Block1575 rawFrame01Block1575_adjacent_checked
theorem rawFrame01Block1575_size_checked : (rawFrame01Block1575.size==256)=true := by decide +kernel
theorem rawFrame01Block1575_boundary_checked : decide (rawFrame01Block1574[rawFrame01Block1574.size-1]!.singletonWord < rawFrame01Block1575[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame01Block1575_checked

theorem rawFrame01Block1576_adjacent_checked : adjacentBlockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) (familyProgram 1) rawFrame01Block1576=true := by decide +kernel
theorem rawFrame01Block1576_checked : blockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) rawFrame01Block1576=true := adjacent_block_sound 1 (by decide) rawFrame01Block1576 rawFrame01Block1576_adjacent_checked
theorem rawFrame01Block1576_size_checked : (rawFrame01Block1576.size==256)=true := by decide +kernel
theorem rawFrame01Block1576_boundary_checked : decide (rawFrame01Block1575[rawFrame01Block1575.size-1]!.singletonWord < rawFrame01Block1576[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame01Block1576_checked

theorem rawFrame01Block1577_adjacent_checked : adjacentBlockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) (familyProgram 1) rawFrame01Block1577=true := by decide +kernel
theorem rawFrame01Block1577_checked : blockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) rawFrame01Block1577=true := adjacent_block_sound 1 (by decide) rawFrame01Block1577 rawFrame01Block1577_adjacent_checked
theorem rawFrame01Block1577_size_checked : (rawFrame01Block1577.size==256)=true := by decide +kernel
theorem rawFrame01Block1577_boundary_checked : decide (rawFrame01Block1576[rawFrame01Block1576.size-1]!.singletonWord < rawFrame01Block1577[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame01Block1577_checked

theorem rawFrame01Block1578_adjacent_checked : adjacentBlockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) (familyProgram 1) rawFrame01Block1578=true := by decide +kernel
theorem rawFrame01Block1578_checked : blockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) rawFrame01Block1578=true := adjacent_block_sound 1 (by decide) rawFrame01Block1578 rawFrame01Block1578_adjacent_checked
theorem rawFrame01Block1578_size_checked : (rawFrame01Block1578.size==256)=true := by decide +kernel
theorem rawFrame01Block1578_boundary_checked : decide (rawFrame01Block1577[rawFrame01Block1577.size-1]!.singletonWord < rawFrame01Block1578[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame01Block1578_checked

theorem rawFrame01Block1579_adjacent_checked : adjacentBlockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) (familyProgram 1) rawFrame01Block1579=true := by decide +kernel
theorem rawFrame01Block1579_checked : blockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) rawFrame01Block1579=true := adjacent_block_sound 1 (by decide) rawFrame01Block1579 rawFrame01Block1579_adjacent_checked
theorem rawFrame01Block1579_size_checked : (rawFrame01Block1579.size==256)=true := by decide +kernel
theorem rawFrame01Block1579_boundary_checked : decide (rawFrame01Block1578[rawFrame01Block1578.size-1]!.singletonWord < rawFrame01Block1579[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame01Block1579_checked

theorem rawFrame01Block1580_adjacent_checked : adjacentBlockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) (familyProgram 1) rawFrame01Block1580=true := by decide +kernel
theorem rawFrame01Block1580_checked : blockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) rawFrame01Block1580=true := adjacent_block_sound 1 (by decide) rawFrame01Block1580 rawFrame01Block1580_adjacent_checked
theorem rawFrame01Block1580_size_checked : (rawFrame01Block1580.size==256)=true := by decide +kernel
theorem rawFrame01Block1580_boundary_checked : decide (rawFrame01Block1579[rawFrame01Block1579.size-1]!.singletonWord < rawFrame01Block1580[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame01Block1580_checked

theorem rawFrame01Block1581_adjacent_checked : adjacentBlockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) (familyProgram 1) rawFrame01Block1581=true := by decide +kernel
theorem rawFrame01Block1581_checked : blockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) rawFrame01Block1581=true := adjacent_block_sound 1 (by decide) rawFrame01Block1581 rawFrame01Block1581_adjacent_checked
theorem rawFrame01Block1581_size_checked : (rawFrame01Block1581.size==256)=true := by decide +kernel
theorem rawFrame01Block1581_boundary_checked : decide (rawFrame01Block1580[rawFrame01Block1580.size-1]!.singletonWord < rawFrame01Block1581[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame01Block1581_checked

theorem rawFrame01Block1582_adjacent_checked : adjacentBlockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) (familyProgram 1) rawFrame01Block1582=true := by decide +kernel
theorem rawFrame01Block1582_checked : blockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) rawFrame01Block1582=true := adjacent_block_sound 1 (by decide) rawFrame01Block1582 rawFrame01Block1582_adjacent_checked
theorem rawFrame01Block1582_size_checked : (rawFrame01Block1582.size==256)=true := by decide +kernel
theorem rawFrame01Block1582_boundary_checked : decide (rawFrame01Block1581[rawFrame01Block1581.size-1]!.singletonWord < rawFrame01Block1582[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame01Block1582_checked

theorem rawFrame01Block1583_adjacent_checked : adjacentBlockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) (familyProgram 1) rawFrame01Block1583=true := by decide +kernel
theorem rawFrame01Block1583_checked : blockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) rawFrame01Block1583=true := adjacent_block_sound 1 (by decide) rawFrame01Block1583 rawFrame01Block1583_adjacent_checked
theorem rawFrame01Block1583_size_checked : (rawFrame01Block1583.size==256)=true := by decide +kernel
theorem rawFrame01Block1583_boundary_checked : decide (rawFrame01Block1582[rawFrame01Block1582.size-1]!.singletonWord < rawFrame01Block1583[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame01Block1583_checked

theorem rawFrame01Block1584_adjacent_checked : adjacentBlockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) (familyProgram 1) rawFrame01Block1584=true := by decide +kernel
theorem rawFrame01Block1584_checked : blockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) rawFrame01Block1584=true := adjacent_block_sound 1 (by decide) rawFrame01Block1584 rawFrame01Block1584_adjacent_checked
theorem rawFrame01Block1584_size_checked : (rawFrame01Block1584.size==256)=true := by decide +kernel
theorem rawFrame01Block1584_boundary_checked : decide (rawFrame01Block1583[rawFrame01Block1583.size-1]!.singletonWord < rawFrame01Block1584[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame01Block1584_checked

theorem rawFrame01Block1585_adjacent_checked : adjacentBlockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) (familyProgram 1) rawFrame01Block1585=true := by decide +kernel
theorem rawFrame01Block1585_checked : blockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) rawFrame01Block1585=true := adjacent_block_sound 1 (by decide) rawFrame01Block1585 rawFrame01Block1585_adjacent_checked
theorem rawFrame01Block1585_size_checked : (rawFrame01Block1585.size==256)=true := by decide +kernel
theorem rawFrame01Block1585_boundary_checked : decide (rawFrame01Block1584[rawFrame01Block1584.size-1]!.singletonWord < rawFrame01Block1585[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame01Block1585_checked

theorem rawFrame01Block1586_adjacent_checked : adjacentBlockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) (familyProgram 1) rawFrame01Block1586=true := by decide +kernel
theorem rawFrame01Block1586_checked : blockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) rawFrame01Block1586=true := adjacent_block_sound 1 (by decide) rawFrame01Block1586 rawFrame01Block1586_adjacent_checked
theorem rawFrame01Block1586_size_checked : (rawFrame01Block1586.size==256)=true := by decide +kernel
theorem rawFrame01Block1586_boundary_checked : decide (rawFrame01Block1585[rawFrame01Block1585.size-1]!.singletonWord < rawFrame01Block1586[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame01Block1586_checked

theorem rawFrame01Block1587_adjacent_checked : adjacentBlockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) (familyProgram 1) rawFrame01Block1587=true := by decide +kernel
theorem rawFrame01Block1587_checked : blockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) rawFrame01Block1587=true := adjacent_block_sound 1 (by decide) rawFrame01Block1587 rawFrame01Block1587_adjacent_checked
theorem rawFrame01Block1587_size_checked : (rawFrame01Block1587.size==256)=true := by decide +kernel
theorem rawFrame01Block1587_boundary_checked : decide (rawFrame01Block1586[rawFrame01Block1586.size-1]!.singletonWord < rawFrame01Block1587[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame01Block1587_checked

theorem rawFrame01Block1588_adjacent_checked : adjacentBlockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) (familyProgram 1) rawFrame01Block1588=true := by decide +kernel
theorem rawFrame01Block1588_checked : blockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) rawFrame01Block1588=true := adjacent_block_sound 1 (by decide) rawFrame01Block1588 rawFrame01Block1588_adjacent_checked
theorem rawFrame01Block1588_size_checked : (rawFrame01Block1588.size==256)=true := by decide +kernel
theorem rawFrame01Block1588_boundary_checked : decide (rawFrame01Block1587[rawFrame01Block1587.size-1]!.singletonWord < rawFrame01Block1588[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame01Block1588_checked

theorem rawFrame01Block1589_adjacent_checked : adjacentBlockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) (familyProgram 1) rawFrame01Block1589=true := by decide +kernel
theorem rawFrame01Block1589_checked : blockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) rawFrame01Block1589=true := adjacent_block_sound 1 (by decide) rawFrame01Block1589 rawFrame01Block1589_adjacent_checked
theorem rawFrame01Block1589_size_checked : (rawFrame01Block1589.size==256)=true := by decide +kernel
theorem rawFrame01Block1589_boundary_checked : decide (rawFrame01Block1588[rawFrame01Block1588.size-1]!.singletonWord < rawFrame01Block1589[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame01Block1589_checked

theorem rawFrame01Block1590_adjacent_checked : adjacentBlockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) (familyProgram 1) rawFrame01Block1590=true := by decide +kernel
theorem rawFrame01Block1590_checked : blockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) rawFrame01Block1590=true := adjacent_block_sound 1 (by decide) rawFrame01Block1590 rawFrame01Block1590_adjacent_checked
theorem rawFrame01Block1590_size_checked : (rawFrame01Block1590.size==256)=true := by decide +kernel
theorem rawFrame01Block1590_boundary_checked : decide (rawFrame01Block1589[rawFrame01Block1589.size-1]!.singletonWord < rawFrame01Block1590[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame01Block1590_checked

theorem rawFrame01Block1591_adjacent_checked : adjacentBlockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) (familyProgram 1) rawFrame01Block1591=true := by decide +kernel
theorem rawFrame01Block1591_checked : blockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) rawFrame01Block1591=true := adjacent_block_sound 1 (by decide) rawFrame01Block1591 rawFrame01Block1591_adjacent_checked
theorem rawFrame01Block1591_size_checked : (rawFrame01Block1591.size==256)=true := by decide +kernel
theorem rawFrame01Block1591_boundary_checked : decide (rawFrame01Block1590[rawFrame01Block1590.size-1]!.singletonWord < rawFrame01Block1591[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame01Block1591_checked

theorem rawFrame01Block1592_adjacent_checked : adjacentBlockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) (familyProgram 1) rawFrame01Block1592=true := by decide +kernel
theorem rawFrame01Block1592_checked : blockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) rawFrame01Block1592=true := adjacent_block_sound 1 (by decide) rawFrame01Block1592 rawFrame01Block1592_adjacent_checked
theorem rawFrame01Block1592_size_checked : (rawFrame01Block1592.size==256)=true := by decide +kernel
theorem rawFrame01Block1592_boundary_checked : decide (rawFrame01Block1591[rawFrame01Block1591.size-1]!.singletonWord < rawFrame01Block1592[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame01Block1592_checked

theorem rawFrame01Block1593_adjacent_checked : adjacentBlockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) (familyProgram 1) rawFrame01Block1593=true := by decide +kernel
theorem rawFrame01Block1593_checked : blockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) rawFrame01Block1593=true := adjacent_block_sound 1 (by decide) rawFrame01Block1593 rawFrame01Block1593_adjacent_checked
theorem rawFrame01Block1593_size_checked : (rawFrame01Block1593.size==256)=true := by decide +kernel
theorem rawFrame01Block1593_boundary_checked : decide (rawFrame01Block1592[rawFrame01Block1592.size-1]!.singletonWord < rawFrame01Block1593[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame01Block1593_checked

theorem rawFrame01Block1594_adjacent_checked : adjacentBlockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) (familyProgram 1) rawFrame01Block1594=true := by decide +kernel
theorem rawFrame01Block1594_checked : blockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) rawFrame01Block1594=true := adjacent_block_sound 1 (by decide) rawFrame01Block1594 rawFrame01Block1594_adjacent_checked
theorem rawFrame01Block1594_size_checked : (rawFrame01Block1594.size==256)=true := by decide +kernel
theorem rawFrame01Block1594_boundary_checked : decide (rawFrame01Block1593[rawFrame01Block1593.size-1]!.singletonWord < rawFrame01Block1594[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame01Block1594_checked

theorem rawFrame01Block1595_adjacent_checked : adjacentBlockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) (familyProgram 1) rawFrame01Block1595=true := by decide +kernel
theorem rawFrame01Block1595_checked : blockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) rawFrame01Block1595=true := adjacent_block_sound 1 (by decide) rawFrame01Block1595 rawFrame01Block1595_adjacent_checked
theorem rawFrame01Block1595_size_checked : (rawFrame01Block1595.size==256)=true := by decide +kernel
theorem rawFrame01Block1595_boundary_checked : decide (rawFrame01Block1594[rawFrame01Block1594.size-1]!.singletonWord < rawFrame01Block1595[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame01Block1595_checked

theorem rawFrame01Block1596_adjacent_checked : adjacentBlockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) (familyProgram 1) rawFrame01Block1596=true := by decide +kernel
theorem rawFrame01Block1596_checked : blockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) rawFrame01Block1596=true := adjacent_block_sound 1 (by decide) rawFrame01Block1596 rawFrame01Block1596_adjacent_checked
theorem rawFrame01Block1596_size_checked : (rawFrame01Block1596.size==256)=true := by decide +kernel
theorem rawFrame01Block1596_boundary_checked : decide (rawFrame01Block1595[rawFrame01Block1595.size-1]!.singletonWord < rawFrame01Block1596[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame01Block1596_checked

theorem rawFrame01Block1597_adjacent_checked : adjacentBlockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) (familyProgram 1) rawFrame01Block1597=true := by decide +kernel
theorem rawFrame01Block1597_checked : blockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) rawFrame01Block1597=true := adjacent_block_sound 1 (by decide) rawFrame01Block1597 rawFrame01Block1597_adjacent_checked
theorem rawFrame01Block1597_size_checked : (rawFrame01Block1597.size==256)=true := by decide +kernel
theorem rawFrame01Block1597_boundary_checked : decide (rawFrame01Block1596[rawFrame01Block1596.size-1]!.singletonWord < rawFrame01Block1597[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame01Block1597_checked

theorem rawFrame01Block1598_adjacent_checked : adjacentBlockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) (familyProgram 1) rawFrame01Block1598=true := by decide +kernel
theorem rawFrame01Block1598_checked : blockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) rawFrame01Block1598=true := adjacent_block_sound 1 (by decide) rawFrame01Block1598 rawFrame01Block1598_adjacent_checked
theorem rawFrame01Block1598_size_checked : (rawFrame01Block1598.size==256)=true := by decide +kernel
theorem rawFrame01Block1598_boundary_checked : decide (rawFrame01Block1597[rawFrame01Block1597.size-1]!.singletonWord < rawFrame01Block1598[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame01Block1598_checked

theorem rawFrame01Block1599_adjacent_checked : adjacentBlockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) (familyProgram 1) rawFrame01Block1599=true := by decide +kernel
theorem rawFrame01Block1599_checked : blockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) rawFrame01Block1599=true := adjacent_block_sound 1 (by decide) rawFrame01Block1599 rawFrame01Block1599_adjacent_checked
theorem rawFrame01Block1599_size_checked : (rawFrame01Block1599.size==256)=true := by decide +kernel
theorem rawFrame01Block1599_boundary_checked : decide (rawFrame01Block1598[rawFrame01Block1598.size-1]!.singletonWord < rawFrame01Block1599[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame01Block1599_checked

end TanukiP62.RawSyndromeCover.CertificateData
