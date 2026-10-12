import P_6_2.output_graph_raw_syndrome_cover_verification.Frame01Part050
import P_6_2.output_graph_raw_syndrome_cover_verification.Frames
import P_6_2.output_graph_raw_syndrome_cover_verification.NormalizedTargets
import P_6_2.output_graph_raw_syndrome_cover_verification.Checks
import P_6_2.output_graph_raw_syndrome_cover_verification.AdjacentListEvaluation
import P_6_2.output_graph_raw_syndrome_cover_verification.Frame01Part049
namespace TanukiP62.RawSyndromeCover.CertificateData
open CoordinateSwapEvaluation
set_option maxHeartbeats 0
set_option maxRecDepth 100000

theorem rawFrame01Block1600_adjacent_checked : adjacentBlockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) (familyProgram 1) rawFrame01Block1600=true := by decide +kernel
theorem rawFrame01Block1600_checked : blockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) rawFrame01Block1600=true := adjacent_block_sound 1 (by decide) rawFrame01Block1600 rawFrame01Block1600_adjacent_checked
theorem rawFrame01Block1600_size_checked : (rawFrame01Block1600.size==256)=true := by decide +kernel
theorem rawFrame01Block1600_boundary_checked : decide (rawFrame01Block1599[rawFrame01Block1599.size-1]!.singletonWord < rawFrame01Block1600[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame01Block1600_checked

theorem rawFrame01Block1601_adjacent_checked : adjacentBlockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) (familyProgram 1) rawFrame01Block1601=true := by decide +kernel
theorem rawFrame01Block1601_checked : blockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) rawFrame01Block1601=true := adjacent_block_sound 1 (by decide) rawFrame01Block1601 rawFrame01Block1601_adjacent_checked
theorem rawFrame01Block1601_size_checked : (rawFrame01Block1601.size==256)=true := by decide +kernel
theorem rawFrame01Block1601_boundary_checked : decide (rawFrame01Block1600[rawFrame01Block1600.size-1]!.singletonWord < rawFrame01Block1601[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame01Block1601_checked

theorem rawFrame01Block1602_adjacent_checked : adjacentBlockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) (familyProgram 1) rawFrame01Block1602=true := by decide +kernel
theorem rawFrame01Block1602_checked : blockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) rawFrame01Block1602=true := adjacent_block_sound 1 (by decide) rawFrame01Block1602 rawFrame01Block1602_adjacent_checked
theorem rawFrame01Block1602_size_checked : (rawFrame01Block1602.size==256)=true := by decide +kernel
theorem rawFrame01Block1602_boundary_checked : decide (rawFrame01Block1601[rawFrame01Block1601.size-1]!.singletonWord < rawFrame01Block1602[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame01Block1602_checked

theorem rawFrame01Block1603_adjacent_checked : adjacentBlockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) (familyProgram 1) rawFrame01Block1603=true := by decide +kernel
theorem rawFrame01Block1603_checked : blockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) rawFrame01Block1603=true := adjacent_block_sound 1 (by decide) rawFrame01Block1603 rawFrame01Block1603_adjacent_checked
theorem rawFrame01Block1603_size_checked : (rawFrame01Block1603.size==256)=true := by decide +kernel
theorem rawFrame01Block1603_boundary_checked : decide (rawFrame01Block1602[rawFrame01Block1602.size-1]!.singletonWord < rawFrame01Block1603[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame01Block1603_checked

theorem rawFrame01Block1604_adjacent_checked : adjacentBlockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) (familyProgram 1) rawFrame01Block1604=true := by decide +kernel
theorem rawFrame01Block1604_checked : blockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) rawFrame01Block1604=true := adjacent_block_sound 1 (by decide) rawFrame01Block1604 rawFrame01Block1604_adjacent_checked
theorem rawFrame01Block1604_size_checked : (rawFrame01Block1604.size==256)=true := by decide +kernel
theorem rawFrame01Block1604_boundary_checked : decide (rawFrame01Block1603[rawFrame01Block1603.size-1]!.singletonWord < rawFrame01Block1604[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame01Block1604_checked

theorem rawFrame01Block1605_adjacent_checked : adjacentBlockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) (familyProgram 1) rawFrame01Block1605=true := by decide +kernel
theorem rawFrame01Block1605_checked : blockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) rawFrame01Block1605=true := adjacent_block_sound 1 (by decide) rawFrame01Block1605 rawFrame01Block1605_adjacent_checked
theorem rawFrame01Block1605_size_checked : (rawFrame01Block1605.size==256)=true := by decide +kernel
theorem rawFrame01Block1605_boundary_checked : decide (rawFrame01Block1604[rawFrame01Block1604.size-1]!.singletonWord < rawFrame01Block1605[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame01Block1605_checked

theorem rawFrame01Block1606_adjacent_checked : adjacentBlockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) (familyProgram 1) rawFrame01Block1606=true := by decide +kernel
theorem rawFrame01Block1606_checked : blockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) rawFrame01Block1606=true := adjacent_block_sound 1 (by decide) rawFrame01Block1606 rawFrame01Block1606_adjacent_checked
theorem rawFrame01Block1606_size_checked : (rawFrame01Block1606.size==256)=true := by decide +kernel
theorem rawFrame01Block1606_boundary_checked : decide (rawFrame01Block1605[rawFrame01Block1605.size-1]!.singletonWord < rawFrame01Block1606[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame01Block1606_checked

theorem rawFrame01Block1607_adjacent_checked : adjacentBlockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) (familyProgram 1) rawFrame01Block1607=true := by decide +kernel
theorem rawFrame01Block1607_checked : blockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) rawFrame01Block1607=true := adjacent_block_sound 1 (by decide) rawFrame01Block1607 rawFrame01Block1607_adjacent_checked
theorem rawFrame01Block1607_size_checked : (rawFrame01Block1607.size==256)=true := by decide +kernel
theorem rawFrame01Block1607_boundary_checked : decide (rawFrame01Block1606[rawFrame01Block1606.size-1]!.singletonWord < rawFrame01Block1607[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame01Block1607_checked

theorem rawFrame01Block1608_adjacent_checked : adjacentBlockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) (familyProgram 1) rawFrame01Block1608=true := by decide +kernel
theorem rawFrame01Block1608_checked : blockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) rawFrame01Block1608=true := adjacent_block_sound 1 (by decide) rawFrame01Block1608 rawFrame01Block1608_adjacent_checked
theorem rawFrame01Block1608_size_checked : (rawFrame01Block1608.size==256)=true := by decide +kernel
theorem rawFrame01Block1608_boundary_checked : decide (rawFrame01Block1607[rawFrame01Block1607.size-1]!.singletonWord < rawFrame01Block1608[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame01Block1608_checked

theorem rawFrame01Block1609_adjacent_checked : adjacentBlockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) (familyProgram 1) rawFrame01Block1609=true := by decide +kernel
theorem rawFrame01Block1609_checked : blockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) rawFrame01Block1609=true := adjacent_block_sound 1 (by decide) rawFrame01Block1609 rawFrame01Block1609_adjacent_checked
theorem rawFrame01Block1609_size_checked : (rawFrame01Block1609.size==256)=true := by decide +kernel
theorem rawFrame01Block1609_boundary_checked : decide (rawFrame01Block1608[rawFrame01Block1608.size-1]!.singletonWord < rawFrame01Block1609[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame01Block1609_checked

theorem rawFrame01Block1610_adjacent_checked : adjacentBlockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) (familyProgram 1) rawFrame01Block1610=true := by decide +kernel
theorem rawFrame01Block1610_checked : blockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) rawFrame01Block1610=true := adjacent_block_sound 1 (by decide) rawFrame01Block1610 rawFrame01Block1610_adjacent_checked
theorem rawFrame01Block1610_size_checked : (rawFrame01Block1610.size==256)=true := by decide +kernel
theorem rawFrame01Block1610_boundary_checked : decide (rawFrame01Block1609[rawFrame01Block1609.size-1]!.singletonWord < rawFrame01Block1610[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame01Block1610_checked

theorem rawFrame01Block1611_adjacent_checked : adjacentBlockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) (familyProgram 1) rawFrame01Block1611=true := by decide +kernel
theorem rawFrame01Block1611_checked : blockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) rawFrame01Block1611=true := adjacent_block_sound 1 (by decide) rawFrame01Block1611 rawFrame01Block1611_adjacent_checked
theorem rawFrame01Block1611_size_checked : (rawFrame01Block1611.size==256)=true := by decide +kernel
theorem rawFrame01Block1611_boundary_checked : decide (rawFrame01Block1610[rawFrame01Block1610.size-1]!.singletonWord < rawFrame01Block1611[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame01Block1611_checked

theorem rawFrame01Block1612_adjacent_checked : adjacentBlockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) (familyProgram 1) rawFrame01Block1612=true := by decide +kernel
theorem rawFrame01Block1612_checked : blockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) rawFrame01Block1612=true := adjacent_block_sound 1 (by decide) rawFrame01Block1612 rawFrame01Block1612_adjacent_checked
theorem rawFrame01Block1612_size_checked : (rawFrame01Block1612.size==256)=true := by decide +kernel
theorem rawFrame01Block1612_boundary_checked : decide (rawFrame01Block1611[rawFrame01Block1611.size-1]!.singletonWord < rawFrame01Block1612[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame01Block1612_checked

theorem rawFrame01Block1613_adjacent_checked : adjacentBlockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) (familyProgram 1) rawFrame01Block1613=true := by decide +kernel
theorem rawFrame01Block1613_checked : blockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) rawFrame01Block1613=true := adjacent_block_sound 1 (by decide) rawFrame01Block1613 rawFrame01Block1613_adjacent_checked
theorem rawFrame01Block1613_size_checked : (rawFrame01Block1613.size==256)=true := by decide +kernel
theorem rawFrame01Block1613_boundary_checked : decide (rawFrame01Block1612[rawFrame01Block1612.size-1]!.singletonWord < rawFrame01Block1613[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame01Block1613_checked

theorem rawFrame01Block1614_adjacent_checked : adjacentBlockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) (familyProgram 1) rawFrame01Block1614=true := by decide +kernel
theorem rawFrame01Block1614_checked : blockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) rawFrame01Block1614=true := adjacent_block_sound 1 (by decide) rawFrame01Block1614 rawFrame01Block1614_adjacent_checked
theorem rawFrame01Block1614_size_checked : (rawFrame01Block1614.size==256)=true := by decide +kernel
theorem rawFrame01Block1614_boundary_checked : decide (rawFrame01Block1613[rawFrame01Block1613.size-1]!.singletonWord < rawFrame01Block1614[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame01Block1614_checked

theorem rawFrame01Block1615_adjacent_checked : adjacentBlockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) (familyProgram 1) rawFrame01Block1615=true := by decide +kernel
theorem rawFrame01Block1615_checked : blockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) rawFrame01Block1615=true := adjacent_block_sound 1 (by decide) rawFrame01Block1615 rawFrame01Block1615_adjacent_checked
theorem rawFrame01Block1615_size_checked : (rawFrame01Block1615.size==256)=true := by decide +kernel
theorem rawFrame01Block1615_boundary_checked : decide (rawFrame01Block1614[rawFrame01Block1614.size-1]!.singletonWord < rawFrame01Block1615[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame01Block1615_checked

theorem rawFrame01Block1616_adjacent_checked : adjacentBlockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) (familyProgram 1) rawFrame01Block1616=true := by decide +kernel
theorem rawFrame01Block1616_checked : blockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) rawFrame01Block1616=true := adjacent_block_sound 1 (by decide) rawFrame01Block1616 rawFrame01Block1616_adjacent_checked
theorem rawFrame01Block1616_size_checked : (rawFrame01Block1616.size==256)=true := by decide +kernel
theorem rawFrame01Block1616_boundary_checked : decide (rawFrame01Block1615[rawFrame01Block1615.size-1]!.singletonWord < rawFrame01Block1616[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame01Block1616_checked

theorem rawFrame01Block1617_adjacent_checked : adjacentBlockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) (familyProgram 1) rawFrame01Block1617=true := by decide +kernel
theorem rawFrame01Block1617_checked : blockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) rawFrame01Block1617=true := adjacent_block_sound 1 (by decide) rawFrame01Block1617 rawFrame01Block1617_adjacent_checked
theorem rawFrame01Block1617_size_checked : (rawFrame01Block1617.size==256)=true := by decide +kernel
theorem rawFrame01Block1617_boundary_checked : decide (rawFrame01Block1616[rawFrame01Block1616.size-1]!.singletonWord < rawFrame01Block1617[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame01Block1617_checked

theorem rawFrame01Block1618_adjacent_checked : adjacentBlockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) (familyProgram 1) rawFrame01Block1618=true := by decide +kernel
theorem rawFrame01Block1618_checked : blockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) rawFrame01Block1618=true := adjacent_block_sound 1 (by decide) rawFrame01Block1618 rawFrame01Block1618_adjacent_checked
theorem rawFrame01Block1618_size_checked : (rawFrame01Block1618.size==256)=true := by decide +kernel
theorem rawFrame01Block1618_boundary_checked : decide (rawFrame01Block1617[rawFrame01Block1617.size-1]!.singletonWord < rawFrame01Block1618[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame01Block1618_checked

theorem rawFrame01Block1619_adjacent_checked : adjacentBlockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) (familyProgram 1) rawFrame01Block1619=true := by decide +kernel
theorem rawFrame01Block1619_checked : blockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) rawFrame01Block1619=true := adjacent_block_sound 1 (by decide) rawFrame01Block1619 rawFrame01Block1619_adjacent_checked
theorem rawFrame01Block1619_size_checked : (rawFrame01Block1619.size==256)=true := by decide +kernel
theorem rawFrame01Block1619_boundary_checked : decide (rawFrame01Block1618[rawFrame01Block1618.size-1]!.singletonWord < rawFrame01Block1619[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame01Block1619_checked

theorem rawFrame01Block1620_adjacent_checked : adjacentBlockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) (familyProgram 1) rawFrame01Block1620=true := by decide +kernel
theorem rawFrame01Block1620_checked : blockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) rawFrame01Block1620=true := adjacent_block_sound 1 (by decide) rawFrame01Block1620 rawFrame01Block1620_adjacent_checked
theorem rawFrame01Block1620_size_checked : (rawFrame01Block1620.size==256)=true := by decide +kernel
theorem rawFrame01Block1620_boundary_checked : decide (rawFrame01Block1619[rawFrame01Block1619.size-1]!.singletonWord < rawFrame01Block1620[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame01Block1620_checked

theorem rawFrame01Block1621_adjacent_checked : adjacentBlockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) (familyProgram 1) rawFrame01Block1621=true := by decide +kernel
theorem rawFrame01Block1621_checked : blockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) rawFrame01Block1621=true := adjacent_block_sound 1 (by decide) rawFrame01Block1621 rawFrame01Block1621_adjacent_checked
theorem rawFrame01Block1621_size_checked : (rawFrame01Block1621.size==256)=true := by decide +kernel
theorem rawFrame01Block1621_boundary_checked : decide (rawFrame01Block1620[rawFrame01Block1620.size-1]!.singletonWord < rawFrame01Block1621[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame01Block1621_checked

theorem rawFrame01Block1622_adjacent_checked : adjacentBlockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) (familyProgram 1) rawFrame01Block1622=true := by decide +kernel
theorem rawFrame01Block1622_checked : blockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) rawFrame01Block1622=true := adjacent_block_sound 1 (by decide) rawFrame01Block1622 rawFrame01Block1622_adjacent_checked
theorem rawFrame01Block1622_size_checked : (rawFrame01Block1622.size==256)=true := by decide +kernel
theorem rawFrame01Block1622_boundary_checked : decide (rawFrame01Block1621[rawFrame01Block1621.size-1]!.singletonWord < rawFrame01Block1622[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame01Block1622_checked

theorem rawFrame01Block1623_adjacent_checked : adjacentBlockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) (familyProgram 1) rawFrame01Block1623=true := by decide +kernel
theorem rawFrame01Block1623_checked : blockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) rawFrame01Block1623=true := adjacent_block_sound 1 (by decide) rawFrame01Block1623 rawFrame01Block1623_adjacent_checked
theorem rawFrame01Block1623_size_checked : (rawFrame01Block1623.size==256)=true := by decide +kernel
theorem rawFrame01Block1623_boundary_checked : decide (rawFrame01Block1622[rawFrame01Block1622.size-1]!.singletonWord < rawFrame01Block1623[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame01Block1623_checked

theorem rawFrame01Block1624_adjacent_checked : adjacentBlockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) (familyProgram 1) rawFrame01Block1624=true := by decide +kernel
theorem rawFrame01Block1624_checked : blockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) rawFrame01Block1624=true := adjacent_block_sound 1 (by decide) rawFrame01Block1624 rawFrame01Block1624_adjacent_checked
theorem rawFrame01Block1624_size_checked : (rawFrame01Block1624.size==256)=true := by decide +kernel
theorem rawFrame01Block1624_boundary_checked : decide (rawFrame01Block1623[rawFrame01Block1623.size-1]!.singletonWord < rawFrame01Block1624[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame01Block1624_checked

theorem rawFrame01Block1625_adjacent_checked : adjacentBlockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) (familyProgram 1) rawFrame01Block1625=true := by decide +kernel
theorem rawFrame01Block1625_checked : blockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) rawFrame01Block1625=true := adjacent_block_sound 1 (by decide) rawFrame01Block1625 rawFrame01Block1625_adjacent_checked
theorem rawFrame01Block1625_size_checked : (rawFrame01Block1625.size==256)=true := by decide +kernel
theorem rawFrame01Block1625_boundary_checked : decide (rawFrame01Block1624[rawFrame01Block1624.size-1]!.singletonWord < rawFrame01Block1625[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame01Block1625_checked

theorem rawFrame01Block1626_adjacent_checked : adjacentBlockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) (familyProgram 1) rawFrame01Block1626=true := by decide +kernel
theorem rawFrame01Block1626_checked : blockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) rawFrame01Block1626=true := adjacent_block_sound 1 (by decide) rawFrame01Block1626 rawFrame01Block1626_adjacent_checked
theorem rawFrame01Block1626_size_checked : (rawFrame01Block1626.size==256)=true := by decide +kernel
theorem rawFrame01Block1626_boundary_checked : decide (rawFrame01Block1625[rawFrame01Block1625.size-1]!.singletonWord < rawFrame01Block1626[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame01Block1626_checked

theorem rawFrame01Block1627_adjacent_checked : adjacentBlockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) (familyProgram 1) rawFrame01Block1627=true := by decide +kernel
theorem rawFrame01Block1627_checked : blockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) rawFrame01Block1627=true := adjacent_block_sound 1 (by decide) rawFrame01Block1627 rawFrame01Block1627_adjacent_checked
theorem rawFrame01Block1627_size_checked : (rawFrame01Block1627.size==256)=true := by decide +kernel
theorem rawFrame01Block1627_boundary_checked : decide (rawFrame01Block1626[rawFrame01Block1626.size-1]!.singletonWord < rawFrame01Block1627[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame01Block1627_checked

theorem rawFrame01Block1628_adjacent_checked : adjacentBlockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) (familyProgram 1) rawFrame01Block1628=true := by decide +kernel
theorem rawFrame01Block1628_checked : blockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) rawFrame01Block1628=true := adjacent_block_sound 1 (by decide) rawFrame01Block1628 rawFrame01Block1628_adjacent_checked
theorem rawFrame01Block1628_size_checked : (rawFrame01Block1628.size==256)=true := by decide +kernel
theorem rawFrame01Block1628_boundary_checked : decide (rawFrame01Block1627[rawFrame01Block1627.size-1]!.singletonWord < rawFrame01Block1628[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame01Block1628_checked

theorem rawFrame01Block1629_adjacent_checked : adjacentBlockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) (familyProgram 1) rawFrame01Block1629=true := by decide +kernel
theorem rawFrame01Block1629_checked : blockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) rawFrame01Block1629=true := adjacent_block_sound 1 (by decide) rawFrame01Block1629 rawFrame01Block1629_adjacent_checked
theorem rawFrame01Block1629_size_checked : (rawFrame01Block1629.size==256)=true := by decide +kernel
theorem rawFrame01Block1629_boundary_checked : decide (rawFrame01Block1628[rawFrame01Block1628.size-1]!.singletonWord < rawFrame01Block1629[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame01Block1629_checked

theorem rawFrame01Block1630_adjacent_checked : adjacentBlockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) (familyProgram 1) rawFrame01Block1630=true := by decide +kernel
theorem rawFrame01Block1630_checked : blockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) rawFrame01Block1630=true := adjacent_block_sound 1 (by decide) rawFrame01Block1630 rawFrame01Block1630_adjacent_checked
theorem rawFrame01Block1630_size_checked : (rawFrame01Block1630.size==256)=true := by decide +kernel
theorem rawFrame01Block1630_boundary_checked : decide (rawFrame01Block1629[rawFrame01Block1629.size-1]!.singletonWord < rawFrame01Block1630[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame01Block1630_checked

theorem rawFrame01Block1631_adjacent_checked : adjacentBlockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) (familyProgram 1) rawFrame01Block1631=true := by decide +kernel
theorem rawFrame01Block1631_checked : blockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) rawFrame01Block1631=true := adjacent_block_sound 1 (by decide) rawFrame01Block1631 rawFrame01Block1631_adjacent_checked
theorem rawFrame01Block1631_size_checked : (rawFrame01Block1631.size==256)=true := by decide +kernel
theorem rawFrame01Block1631_boundary_checked : decide (rawFrame01Block1630[rawFrame01Block1630.size-1]!.singletonWord < rawFrame01Block1631[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame01Block1631_checked

end TanukiP62.RawSyndromeCover.CertificateData
