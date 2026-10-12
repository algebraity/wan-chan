import P_6_2.output_graph_raw_syndrome_cover_verification.Frame01Part051
import P_6_2.output_graph_raw_syndrome_cover_verification.Frames
import P_6_2.output_graph_raw_syndrome_cover_verification.NormalizedTargets
import P_6_2.output_graph_raw_syndrome_cover_verification.Checks
import P_6_2.output_graph_raw_syndrome_cover_verification.AdjacentListEvaluation
import P_6_2.output_graph_raw_syndrome_cover_verification.Frame01Part050
namespace TanukiP62.RawSyndromeCover.CertificateData
open CoordinateSwapEvaluation
set_option maxHeartbeats 0
set_option maxRecDepth 100000

theorem rawFrame01Block1632_adjacent_checked : adjacentBlockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) (familyProgram 1) rawFrame01Block1632=true := by decide +kernel
theorem rawFrame01Block1632_checked : blockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) rawFrame01Block1632=true := adjacent_block_sound 1 (by decide) rawFrame01Block1632 rawFrame01Block1632_adjacent_checked
theorem rawFrame01Block1632_size_checked : (rawFrame01Block1632.size==256)=true := by decide +kernel
theorem rawFrame01Block1632_boundary_checked : decide (rawFrame01Block1631[rawFrame01Block1631.size-1]!.singletonWord < rawFrame01Block1632[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame01Block1632_checked

theorem rawFrame01Block1633_adjacent_checked : adjacentBlockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) (familyProgram 1) rawFrame01Block1633=true := by decide +kernel
theorem rawFrame01Block1633_checked : blockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) rawFrame01Block1633=true := adjacent_block_sound 1 (by decide) rawFrame01Block1633 rawFrame01Block1633_adjacent_checked
theorem rawFrame01Block1633_size_checked : (rawFrame01Block1633.size==256)=true := by decide +kernel
theorem rawFrame01Block1633_boundary_checked : decide (rawFrame01Block1632[rawFrame01Block1632.size-1]!.singletonWord < rawFrame01Block1633[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame01Block1633_checked

theorem rawFrame01Block1634_adjacent_checked : adjacentBlockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) (familyProgram 1) rawFrame01Block1634=true := by decide +kernel
theorem rawFrame01Block1634_checked : blockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) rawFrame01Block1634=true := adjacent_block_sound 1 (by decide) rawFrame01Block1634 rawFrame01Block1634_adjacent_checked
theorem rawFrame01Block1634_size_checked : (rawFrame01Block1634.size==256)=true := by decide +kernel
theorem rawFrame01Block1634_boundary_checked : decide (rawFrame01Block1633[rawFrame01Block1633.size-1]!.singletonWord < rawFrame01Block1634[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame01Block1634_checked

theorem rawFrame01Block1635_adjacent_checked : adjacentBlockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) (familyProgram 1) rawFrame01Block1635=true := by decide +kernel
theorem rawFrame01Block1635_checked : blockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) rawFrame01Block1635=true := adjacent_block_sound 1 (by decide) rawFrame01Block1635 rawFrame01Block1635_adjacent_checked
theorem rawFrame01Block1635_size_checked : (rawFrame01Block1635.size==256)=true := by decide +kernel
theorem rawFrame01Block1635_boundary_checked : decide (rawFrame01Block1634[rawFrame01Block1634.size-1]!.singletonWord < rawFrame01Block1635[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame01Block1635_checked

theorem rawFrame01Block1636_adjacent_checked : adjacentBlockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) (familyProgram 1) rawFrame01Block1636=true := by decide +kernel
theorem rawFrame01Block1636_checked : blockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) rawFrame01Block1636=true := adjacent_block_sound 1 (by decide) rawFrame01Block1636 rawFrame01Block1636_adjacent_checked
theorem rawFrame01Block1636_size_checked : (rawFrame01Block1636.size==256)=true := by decide +kernel
theorem rawFrame01Block1636_boundary_checked : decide (rawFrame01Block1635[rawFrame01Block1635.size-1]!.singletonWord < rawFrame01Block1636[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame01Block1636_checked

theorem rawFrame01Block1637_adjacent_checked : adjacentBlockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) (familyProgram 1) rawFrame01Block1637=true := by decide +kernel
theorem rawFrame01Block1637_checked : blockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) rawFrame01Block1637=true := adjacent_block_sound 1 (by decide) rawFrame01Block1637 rawFrame01Block1637_adjacent_checked
theorem rawFrame01Block1637_size_checked : (rawFrame01Block1637.size==256)=true := by decide +kernel
theorem rawFrame01Block1637_boundary_checked : decide (rawFrame01Block1636[rawFrame01Block1636.size-1]!.singletonWord < rawFrame01Block1637[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame01Block1637_checked

theorem rawFrame01Block1638_adjacent_checked : adjacentBlockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) (familyProgram 1) rawFrame01Block1638=true := by decide +kernel
theorem rawFrame01Block1638_checked : blockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) rawFrame01Block1638=true := adjacent_block_sound 1 (by decide) rawFrame01Block1638 rawFrame01Block1638_adjacent_checked
theorem rawFrame01Block1638_size_checked : (rawFrame01Block1638.size==256)=true := by decide +kernel
theorem rawFrame01Block1638_boundary_checked : decide (rawFrame01Block1637[rawFrame01Block1637.size-1]!.singletonWord < rawFrame01Block1638[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame01Block1638_checked

theorem rawFrame01Block1639_adjacent_checked : adjacentBlockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) (familyProgram 1) rawFrame01Block1639=true := by decide +kernel
theorem rawFrame01Block1639_checked : blockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) rawFrame01Block1639=true := adjacent_block_sound 1 (by decide) rawFrame01Block1639 rawFrame01Block1639_adjacent_checked
theorem rawFrame01Block1639_size_checked : (rawFrame01Block1639.size==256)=true := by decide +kernel
theorem rawFrame01Block1639_boundary_checked : decide (rawFrame01Block1638[rawFrame01Block1638.size-1]!.singletonWord < rawFrame01Block1639[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame01Block1639_checked

theorem rawFrame01Block1640_adjacent_checked : adjacentBlockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) (familyProgram 1) rawFrame01Block1640=true := by decide +kernel
theorem rawFrame01Block1640_checked : blockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) rawFrame01Block1640=true := adjacent_block_sound 1 (by decide) rawFrame01Block1640 rawFrame01Block1640_adjacent_checked
theorem rawFrame01Block1640_size_checked : (rawFrame01Block1640.size==256)=true := by decide +kernel
theorem rawFrame01Block1640_boundary_checked : decide (rawFrame01Block1639[rawFrame01Block1639.size-1]!.singletonWord < rawFrame01Block1640[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame01Block1640_checked

theorem rawFrame01Block1641_adjacent_checked : adjacentBlockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) (familyProgram 1) rawFrame01Block1641=true := by decide +kernel
theorem rawFrame01Block1641_checked : blockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) rawFrame01Block1641=true := adjacent_block_sound 1 (by decide) rawFrame01Block1641 rawFrame01Block1641_adjacent_checked
theorem rawFrame01Block1641_size_checked : (rawFrame01Block1641.size==256)=true := by decide +kernel
theorem rawFrame01Block1641_boundary_checked : decide (rawFrame01Block1640[rawFrame01Block1640.size-1]!.singletonWord < rawFrame01Block1641[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame01Block1641_checked

theorem rawFrame01Block1642_adjacent_checked : adjacentBlockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) (familyProgram 1) rawFrame01Block1642=true := by decide +kernel
theorem rawFrame01Block1642_checked : blockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) rawFrame01Block1642=true := adjacent_block_sound 1 (by decide) rawFrame01Block1642 rawFrame01Block1642_adjacent_checked
theorem rawFrame01Block1642_size_checked : (rawFrame01Block1642.size==256)=true := by decide +kernel
theorem rawFrame01Block1642_boundary_checked : decide (rawFrame01Block1641[rawFrame01Block1641.size-1]!.singletonWord < rawFrame01Block1642[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame01Block1642_checked

theorem rawFrame01Block1643_adjacent_checked : adjacentBlockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) (familyProgram 1) rawFrame01Block1643=true := by decide +kernel
theorem rawFrame01Block1643_checked : blockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) rawFrame01Block1643=true := adjacent_block_sound 1 (by decide) rawFrame01Block1643 rawFrame01Block1643_adjacent_checked
theorem rawFrame01Block1643_size_checked : (rawFrame01Block1643.size==256)=true := by decide +kernel
theorem rawFrame01Block1643_boundary_checked : decide (rawFrame01Block1642[rawFrame01Block1642.size-1]!.singletonWord < rawFrame01Block1643[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame01Block1643_checked

theorem rawFrame01Block1644_adjacent_checked : adjacentBlockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) (familyProgram 1) rawFrame01Block1644=true := by decide +kernel
theorem rawFrame01Block1644_checked : blockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) rawFrame01Block1644=true := adjacent_block_sound 1 (by decide) rawFrame01Block1644 rawFrame01Block1644_adjacent_checked
theorem rawFrame01Block1644_size_checked : (rawFrame01Block1644.size==256)=true := by decide +kernel
theorem rawFrame01Block1644_boundary_checked : decide (rawFrame01Block1643[rawFrame01Block1643.size-1]!.singletonWord < rawFrame01Block1644[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame01Block1644_checked

theorem rawFrame01Block1645_adjacent_checked : adjacentBlockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) (familyProgram 1) rawFrame01Block1645=true := by decide +kernel
theorem rawFrame01Block1645_checked : blockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) rawFrame01Block1645=true := adjacent_block_sound 1 (by decide) rawFrame01Block1645 rawFrame01Block1645_adjacent_checked
theorem rawFrame01Block1645_size_checked : (rawFrame01Block1645.size==256)=true := by decide +kernel
theorem rawFrame01Block1645_boundary_checked : decide (rawFrame01Block1644[rawFrame01Block1644.size-1]!.singletonWord < rawFrame01Block1645[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame01Block1645_checked

theorem rawFrame01Block1646_adjacent_checked : adjacentBlockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) (familyProgram 1) rawFrame01Block1646=true := by decide +kernel
theorem rawFrame01Block1646_checked : blockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) rawFrame01Block1646=true := adjacent_block_sound 1 (by decide) rawFrame01Block1646 rawFrame01Block1646_adjacent_checked
theorem rawFrame01Block1646_size_checked : (rawFrame01Block1646.size==256)=true := by decide +kernel
theorem rawFrame01Block1646_boundary_checked : decide (rawFrame01Block1645[rawFrame01Block1645.size-1]!.singletonWord < rawFrame01Block1646[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame01Block1646_checked

theorem rawFrame01Block1647_adjacent_checked : adjacentBlockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) (familyProgram 1) rawFrame01Block1647=true := by decide +kernel
theorem rawFrame01Block1647_checked : blockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) rawFrame01Block1647=true := adjacent_block_sound 1 (by decide) rawFrame01Block1647 rawFrame01Block1647_adjacent_checked
theorem rawFrame01Block1647_size_checked : (rawFrame01Block1647.size==256)=true := by decide +kernel
theorem rawFrame01Block1647_boundary_checked : decide (rawFrame01Block1646[rawFrame01Block1646.size-1]!.singletonWord < rawFrame01Block1647[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame01Block1647_checked

theorem rawFrame01Block1648_adjacent_checked : adjacentBlockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) (familyProgram 1) rawFrame01Block1648=true := by decide +kernel
theorem rawFrame01Block1648_checked : blockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) rawFrame01Block1648=true := adjacent_block_sound 1 (by decide) rawFrame01Block1648 rawFrame01Block1648_adjacent_checked
theorem rawFrame01Block1648_size_checked : (rawFrame01Block1648.size==256)=true := by decide +kernel
theorem rawFrame01Block1648_boundary_checked : decide (rawFrame01Block1647[rawFrame01Block1647.size-1]!.singletonWord < rawFrame01Block1648[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame01Block1648_checked

theorem rawFrame01Block1649_adjacent_checked : adjacentBlockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) (familyProgram 1) rawFrame01Block1649=true := by decide +kernel
theorem rawFrame01Block1649_checked : blockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) rawFrame01Block1649=true := adjacent_block_sound 1 (by decide) rawFrame01Block1649 rawFrame01Block1649_adjacent_checked
theorem rawFrame01Block1649_size_checked : (rawFrame01Block1649.size==256)=true := by decide +kernel
theorem rawFrame01Block1649_boundary_checked : decide (rawFrame01Block1648[rawFrame01Block1648.size-1]!.singletonWord < rawFrame01Block1649[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame01Block1649_checked

theorem rawFrame01Block1650_adjacent_checked : adjacentBlockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) (familyProgram 1) rawFrame01Block1650=true := by decide +kernel
theorem rawFrame01Block1650_checked : blockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) rawFrame01Block1650=true := adjacent_block_sound 1 (by decide) rawFrame01Block1650 rawFrame01Block1650_adjacent_checked
theorem rawFrame01Block1650_size_checked : (rawFrame01Block1650.size==256)=true := by decide +kernel
theorem rawFrame01Block1650_boundary_checked : decide (rawFrame01Block1649[rawFrame01Block1649.size-1]!.singletonWord < rawFrame01Block1650[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame01Block1650_checked

theorem rawFrame01Block1651_adjacent_checked : adjacentBlockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) (familyProgram 1) rawFrame01Block1651=true := by decide +kernel
theorem rawFrame01Block1651_checked : blockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) rawFrame01Block1651=true := adjacent_block_sound 1 (by decide) rawFrame01Block1651 rawFrame01Block1651_adjacent_checked
theorem rawFrame01Block1651_size_checked : (rawFrame01Block1651.size==256)=true := by decide +kernel
theorem rawFrame01Block1651_boundary_checked : decide (rawFrame01Block1650[rawFrame01Block1650.size-1]!.singletonWord < rawFrame01Block1651[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame01Block1651_checked

theorem rawFrame01Block1652_adjacent_checked : adjacentBlockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) (familyProgram 1) rawFrame01Block1652=true := by decide +kernel
theorem rawFrame01Block1652_checked : blockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) rawFrame01Block1652=true := adjacent_block_sound 1 (by decide) rawFrame01Block1652 rawFrame01Block1652_adjacent_checked
theorem rawFrame01Block1652_size_checked : (rawFrame01Block1652.size==256)=true := by decide +kernel
theorem rawFrame01Block1652_boundary_checked : decide (rawFrame01Block1651[rawFrame01Block1651.size-1]!.singletonWord < rawFrame01Block1652[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame01Block1652_checked

theorem rawFrame01Block1653_adjacent_checked : adjacentBlockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) (familyProgram 1) rawFrame01Block1653=true := by decide +kernel
theorem rawFrame01Block1653_checked : blockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) rawFrame01Block1653=true := adjacent_block_sound 1 (by decide) rawFrame01Block1653 rawFrame01Block1653_adjacent_checked
theorem rawFrame01Block1653_size_checked : (rawFrame01Block1653.size==256)=true := by decide +kernel
theorem rawFrame01Block1653_boundary_checked : decide (rawFrame01Block1652[rawFrame01Block1652.size-1]!.singletonWord < rawFrame01Block1653[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame01Block1653_checked

theorem rawFrame01Block1654_adjacent_checked : adjacentBlockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) (familyProgram 1) rawFrame01Block1654=true := by decide +kernel
theorem rawFrame01Block1654_checked : blockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) rawFrame01Block1654=true := adjacent_block_sound 1 (by decide) rawFrame01Block1654 rawFrame01Block1654_adjacent_checked
theorem rawFrame01Block1654_size_checked : (rawFrame01Block1654.size==256)=true := by decide +kernel
theorem rawFrame01Block1654_boundary_checked : decide (rawFrame01Block1653[rawFrame01Block1653.size-1]!.singletonWord < rawFrame01Block1654[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame01Block1654_checked

theorem rawFrame01Block1655_adjacent_checked : adjacentBlockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) (familyProgram 1) rawFrame01Block1655=true := by decide +kernel
theorem rawFrame01Block1655_checked : blockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) rawFrame01Block1655=true := adjacent_block_sound 1 (by decide) rawFrame01Block1655 rawFrame01Block1655_adjacent_checked
theorem rawFrame01Block1655_size_checked : (rawFrame01Block1655.size==256)=true := by decide +kernel
theorem rawFrame01Block1655_boundary_checked : decide (rawFrame01Block1654[rawFrame01Block1654.size-1]!.singletonWord < rawFrame01Block1655[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame01Block1655_checked

theorem rawFrame01Block1656_adjacent_checked : adjacentBlockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) (familyProgram 1) rawFrame01Block1656=true := by decide +kernel
theorem rawFrame01Block1656_checked : blockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) rawFrame01Block1656=true := adjacent_block_sound 1 (by decide) rawFrame01Block1656 rawFrame01Block1656_adjacent_checked
theorem rawFrame01Block1656_size_checked : (rawFrame01Block1656.size==256)=true := by decide +kernel
theorem rawFrame01Block1656_boundary_checked : decide (rawFrame01Block1655[rawFrame01Block1655.size-1]!.singletonWord < rawFrame01Block1656[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame01Block1656_checked

theorem rawFrame01Block1657_adjacent_checked : adjacentBlockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) (familyProgram 1) rawFrame01Block1657=true := by decide +kernel
theorem rawFrame01Block1657_checked : blockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) rawFrame01Block1657=true := adjacent_block_sound 1 (by decide) rawFrame01Block1657 rawFrame01Block1657_adjacent_checked
theorem rawFrame01Block1657_size_checked : (rawFrame01Block1657.size==256)=true := by decide +kernel
theorem rawFrame01Block1657_boundary_checked : decide (rawFrame01Block1656[rawFrame01Block1656.size-1]!.singletonWord < rawFrame01Block1657[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame01Block1657_checked

theorem rawFrame01Block1658_adjacent_checked : adjacentBlockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) (familyProgram 1) rawFrame01Block1658=true := by decide +kernel
theorem rawFrame01Block1658_checked : blockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) rawFrame01Block1658=true := adjacent_block_sound 1 (by decide) rawFrame01Block1658 rawFrame01Block1658_adjacent_checked
theorem rawFrame01Block1658_size_checked : (rawFrame01Block1658.size==256)=true := by decide +kernel
theorem rawFrame01Block1658_boundary_checked : decide (rawFrame01Block1657[rawFrame01Block1657.size-1]!.singletonWord < rawFrame01Block1658[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame01Block1658_checked

theorem rawFrame01Block1659_adjacent_checked : adjacentBlockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) (familyProgram 1) rawFrame01Block1659=true := by decide +kernel
theorem rawFrame01Block1659_checked : blockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) rawFrame01Block1659=true := adjacent_block_sound 1 (by decide) rawFrame01Block1659 rawFrame01Block1659_adjacent_checked
theorem rawFrame01Block1659_size_checked : (rawFrame01Block1659.size==256)=true := by decide +kernel
theorem rawFrame01Block1659_boundary_checked : decide (rawFrame01Block1658[rawFrame01Block1658.size-1]!.singletonWord < rawFrame01Block1659[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame01Block1659_checked

theorem rawFrame01Block1660_adjacent_checked : adjacentBlockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) (familyProgram 1) rawFrame01Block1660=true := by decide +kernel
theorem rawFrame01Block1660_checked : blockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) rawFrame01Block1660=true := adjacent_block_sound 1 (by decide) rawFrame01Block1660 rawFrame01Block1660_adjacent_checked
theorem rawFrame01Block1660_size_checked : (rawFrame01Block1660.size==256)=true := by decide +kernel
theorem rawFrame01Block1660_boundary_checked : decide (rawFrame01Block1659[rawFrame01Block1659.size-1]!.singletonWord < rawFrame01Block1660[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame01Block1660_checked

theorem rawFrame01Block1661_adjacent_checked : adjacentBlockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) (familyProgram 1) rawFrame01Block1661=true := by decide +kernel
theorem rawFrame01Block1661_checked : blockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) rawFrame01Block1661=true := adjacent_block_sound 1 (by decide) rawFrame01Block1661 rawFrame01Block1661_adjacent_checked
theorem rawFrame01Block1661_size_checked : (rawFrame01Block1661.size==256)=true := by decide +kernel
theorem rawFrame01Block1661_boundary_checked : decide (rawFrame01Block1660[rawFrame01Block1660.size-1]!.singletonWord < rawFrame01Block1661[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame01Block1661_checked

theorem rawFrame01Block1662_adjacent_checked : adjacentBlockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) (familyProgram 1) rawFrame01Block1662=true := by decide +kernel
theorem rawFrame01Block1662_checked : blockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) rawFrame01Block1662=true := adjacent_block_sound 1 (by decide) rawFrame01Block1662 rawFrame01Block1662_adjacent_checked
theorem rawFrame01Block1662_size_checked : (rawFrame01Block1662.size==256)=true := by decide +kernel
theorem rawFrame01Block1662_boundary_checked : decide (rawFrame01Block1661[rawFrame01Block1661.size-1]!.singletonWord < rawFrame01Block1662[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame01Block1662_checked

theorem rawFrame01Block1663_adjacent_checked : adjacentBlockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) (familyProgram 1) rawFrame01Block1663=true := by decide +kernel
theorem rawFrame01Block1663_checked : blockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) rawFrame01Block1663=true := adjacent_block_sound 1 (by decide) rawFrame01Block1663 rawFrame01Block1663_adjacent_checked
theorem rawFrame01Block1663_size_checked : (rawFrame01Block1663.size==256)=true := by decide +kernel
theorem rawFrame01Block1663_boundary_checked : decide (rawFrame01Block1662[rawFrame01Block1662.size-1]!.singletonWord < rawFrame01Block1663[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame01Block1663_checked

end TanukiP62.RawSyndromeCover.CertificateData
