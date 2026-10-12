import P_6_2.output_graph_raw_syndrome_cover_verification.Frame01Part052
import P_6_2.output_graph_raw_syndrome_cover_verification.Frames
import P_6_2.output_graph_raw_syndrome_cover_verification.NormalizedTargets
import P_6_2.output_graph_raw_syndrome_cover_verification.Checks
import P_6_2.output_graph_raw_syndrome_cover_verification.AdjacentListEvaluation
import P_6_2.output_graph_raw_syndrome_cover_verification.Frame01Part051
namespace TanukiP62.RawSyndromeCover.CertificateData
open CoordinateSwapEvaluation
set_option maxHeartbeats 0
set_option maxRecDepth 100000

theorem rawFrame01Block1664_adjacent_checked : adjacentBlockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) (familyProgram 1) rawFrame01Block1664=true := by decide +kernel
theorem rawFrame01Block1664_checked : blockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) rawFrame01Block1664=true := adjacent_block_sound 1 (by decide) rawFrame01Block1664 rawFrame01Block1664_adjacent_checked
theorem rawFrame01Block1664_size_checked : (rawFrame01Block1664.size==256)=true := by decide +kernel
theorem rawFrame01Block1664_boundary_checked : decide (rawFrame01Block1663[rawFrame01Block1663.size-1]!.singletonWord < rawFrame01Block1664[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame01Block1664_checked

theorem rawFrame01Block1665_adjacent_checked : adjacentBlockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) (familyProgram 1) rawFrame01Block1665=true := by decide +kernel
theorem rawFrame01Block1665_checked : blockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) rawFrame01Block1665=true := adjacent_block_sound 1 (by decide) rawFrame01Block1665 rawFrame01Block1665_adjacent_checked
theorem rawFrame01Block1665_size_checked : (rawFrame01Block1665.size==256)=true := by decide +kernel
theorem rawFrame01Block1665_boundary_checked : decide (rawFrame01Block1664[rawFrame01Block1664.size-1]!.singletonWord < rawFrame01Block1665[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame01Block1665_checked

theorem rawFrame01Block1666_adjacent_checked : adjacentBlockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) (familyProgram 1) rawFrame01Block1666=true := by decide +kernel
theorem rawFrame01Block1666_checked : blockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) rawFrame01Block1666=true := adjacent_block_sound 1 (by decide) rawFrame01Block1666 rawFrame01Block1666_adjacent_checked
theorem rawFrame01Block1666_size_checked : (rawFrame01Block1666.size==256)=true := by decide +kernel
theorem rawFrame01Block1666_boundary_checked : decide (rawFrame01Block1665[rawFrame01Block1665.size-1]!.singletonWord < rawFrame01Block1666[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame01Block1666_checked

theorem rawFrame01Block1667_adjacent_checked : adjacentBlockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) (familyProgram 1) rawFrame01Block1667=true := by decide +kernel
theorem rawFrame01Block1667_checked : blockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) rawFrame01Block1667=true := adjacent_block_sound 1 (by decide) rawFrame01Block1667 rawFrame01Block1667_adjacent_checked
theorem rawFrame01Block1667_size_checked : (rawFrame01Block1667.size==256)=true := by decide +kernel
theorem rawFrame01Block1667_boundary_checked : decide (rawFrame01Block1666[rawFrame01Block1666.size-1]!.singletonWord < rawFrame01Block1667[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame01Block1667_checked

theorem rawFrame01Block1668_adjacent_checked : adjacentBlockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) (familyProgram 1) rawFrame01Block1668=true := by decide +kernel
theorem rawFrame01Block1668_checked : blockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) rawFrame01Block1668=true := adjacent_block_sound 1 (by decide) rawFrame01Block1668 rawFrame01Block1668_adjacent_checked
theorem rawFrame01Block1668_size_checked : (rawFrame01Block1668.size==256)=true := by decide +kernel
theorem rawFrame01Block1668_boundary_checked : decide (rawFrame01Block1667[rawFrame01Block1667.size-1]!.singletonWord < rawFrame01Block1668[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame01Block1668_checked

theorem rawFrame01Block1669_adjacent_checked : adjacentBlockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) (familyProgram 1) rawFrame01Block1669=true := by decide +kernel
theorem rawFrame01Block1669_checked : blockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) rawFrame01Block1669=true := adjacent_block_sound 1 (by decide) rawFrame01Block1669 rawFrame01Block1669_adjacent_checked
theorem rawFrame01Block1669_size_checked : (rawFrame01Block1669.size==256)=true := by decide +kernel
theorem rawFrame01Block1669_boundary_checked : decide (rawFrame01Block1668[rawFrame01Block1668.size-1]!.singletonWord < rawFrame01Block1669[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame01Block1669_checked

theorem rawFrame01Block1670_adjacent_checked : adjacentBlockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) (familyProgram 1) rawFrame01Block1670=true := by decide +kernel
theorem rawFrame01Block1670_checked : blockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) rawFrame01Block1670=true := adjacent_block_sound 1 (by decide) rawFrame01Block1670 rawFrame01Block1670_adjacent_checked
theorem rawFrame01Block1670_size_checked : (rawFrame01Block1670.size==256)=true := by decide +kernel
theorem rawFrame01Block1670_boundary_checked : decide (rawFrame01Block1669[rawFrame01Block1669.size-1]!.singletonWord < rawFrame01Block1670[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame01Block1670_checked

theorem rawFrame01Block1671_adjacent_checked : adjacentBlockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) (familyProgram 1) rawFrame01Block1671=true := by decide +kernel
theorem rawFrame01Block1671_checked : blockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) rawFrame01Block1671=true := adjacent_block_sound 1 (by decide) rawFrame01Block1671 rawFrame01Block1671_adjacent_checked
theorem rawFrame01Block1671_size_checked : (rawFrame01Block1671.size==256)=true := by decide +kernel
theorem rawFrame01Block1671_boundary_checked : decide (rawFrame01Block1670[rawFrame01Block1670.size-1]!.singletonWord < rawFrame01Block1671[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame01Block1671_checked

theorem rawFrame01Block1672_adjacent_checked : adjacentBlockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) (familyProgram 1) rawFrame01Block1672=true := by decide +kernel
theorem rawFrame01Block1672_checked : blockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) rawFrame01Block1672=true := adjacent_block_sound 1 (by decide) rawFrame01Block1672 rawFrame01Block1672_adjacent_checked
theorem rawFrame01Block1672_size_checked : (rawFrame01Block1672.size==256)=true := by decide +kernel
theorem rawFrame01Block1672_boundary_checked : decide (rawFrame01Block1671[rawFrame01Block1671.size-1]!.singletonWord < rawFrame01Block1672[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame01Block1672_checked

theorem rawFrame01Block1673_adjacent_checked : adjacentBlockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) (familyProgram 1) rawFrame01Block1673=true := by decide +kernel
theorem rawFrame01Block1673_checked : blockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) rawFrame01Block1673=true := adjacent_block_sound 1 (by decide) rawFrame01Block1673 rawFrame01Block1673_adjacent_checked
theorem rawFrame01Block1673_size_checked : (rawFrame01Block1673.size==256)=true := by decide +kernel
theorem rawFrame01Block1673_boundary_checked : decide (rawFrame01Block1672[rawFrame01Block1672.size-1]!.singletonWord < rawFrame01Block1673[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame01Block1673_checked

theorem rawFrame01Block1674_adjacent_checked : adjacentBlockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) (familyProgram 1) rawFrame01Block1674=true := by decide +kernel
theorem rawFrame01Block1674_checked : blockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) rawFrame01Block1674=true := adjacent_block_sound 1 (by decide) rawFrame01Block1674 rawFrame01Block1674_adjacent_checked
theorem rawFrame01Block1674_size_checked : (rawFrame01Block1674.size==256)=true := by decide +kernel
theorem rawFrame01Block1674_boundary_checked : decide (rawFrame01Block1673[rawFrame01Block1673.size-1]!.singletonWord < rawFrame01Block1674[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame01Block1674_checked

theorem rawFrame01Block1675_adjacent_checked : adjacentBlockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) (familyProgram 1) rawFrame01Block1675=true := by decide +kernel
theorem rawFrame01Block1675_checked : blockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) rawFrame01Block1675=true := adjacent_block_sound 1 (by decide) rawFrame01Block1675 rawFrame01Block1675_adjacent_checked
theorem rawFrame01Block1675_size_checked : (rawFrame01Block1675.size==256)=true := by decide +kernel
theorem rawFrame01Block1675_boundary_checked : decide (rawFrame01Block1674[rawFrame01Block1674.size-1]!.singletonWord < rawFrame01Block1675[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame01Block1675_checked

theorem rawFrame01Block1676_adjacent_checked : adjacentBlockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) (familyProgram 1) rawFrame01Block1676=true := by decide +kernel
theorem rawFrame01Block1676_checked : blockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) rawFrame01Block1676=true := adjacent_block_sound 1 (by decide) rawFrame01Block1676 rawFrame01Block1676_adjacent_checked
theorem rawFrame01Block1676_size_checked : (rawFrame01Block1676.size==256)=true := by decide +kernel
theorem rawFrame01Block1676_boundary_checked : decide (rawFrame01Block1675[rawFrame01Block1675.size-1]!.singletonWord < rawFrame01Block1676[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame01Block1676_checked

theorem rawFrame01Block1677_adjacent_checked : adjacentBlockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) (familyProgram 1) rawFrame01Block1677=true := by decide +kernel
theorem rawFrame01Block1677_checked : blockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) rawFrame01Block1677=true := adjacent_block_sound 1 (by decide) rawFrame01Block1677 rawFrame01Block1677_adjacent_checked
theorem rawFrame01Block1677_size_checked : (rawFrame01Block1677.size==256)=true := by decide +kernel
theorem rawFrame01Block1677_boundary_checked : decide (rawFrame01Block1676[rawFrame01Block1676.size-1]!.singletonWord < rawFrame01Block1677[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame01Block1677_checked

theorem rawFrame01Block1678_adjacent_checked : adjacentBlockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) (familyProgram 1) rawFrame01Block1678=true := by decide +kernel
theorem rawFrame01Block1678_checked : blockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) rawFrame01Block1678=true := adjacent_block_sound 1 (by decide) rawFrame01Block1678 rawFrame01Block1678_adjacent_checked
theorem rawFrame01Block1678_size_checked : (rawFrame01Block1678.size==256)=true := by decide +kernel
theorem rawFrame01Block1678_boundary_checked : decide (rawFrame01Block1677[rawFrame01Block1677.size-1]!.singletonWord < rawFrame01Block1678[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame01Block1678_checked

theorem rawFrame01Block1679_adjacent_checked : adjacentBlockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) (familyProgram 1) rawFrame01Block1679=true := by decide +kernel
theorem rawFrame01Block1679_checked : blockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) rawFrame01Block1679=true := adjacent_block_sound 1 (by decide) rawFrame01Block1679 rawFrame01Block1679_adjacent_checked
theorem rawFrame01Block1679_size_checked : (rawFrame01Block1679.size==256)=true := by decide +kernel
theorem rawFrame01Block1679_boundary_checked : decide (rawFrame01Block1678[rawFrame01Block1678.size-1]!.singletonWord < rawFrame01Block1679[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame01Block1679_checked

theorem rawFrame01Block1680_adjacent_checked : adjacentBlockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) (familyProgram 1) rawFrame01Block1680=true := by decide +kernel
theorem rawFrame01Block1680_checked : blockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) rawFrame01Block1680=true := adjacent_block_sound 1 (by decide) rawFrame01Block1680 rawFrame01Block1680_adjacent_checked
theorem rawFrame01Block1680_size_checked : (rawFrame01Block1680.size==256)=true := by decide +kernel
theorem rawFrame01Block1680_boundary_checked : decide (rawFrame01Block1679[rawFrame01Block1679.size-1]!.singletonWord < rawFrame01Block1680[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame01Block1680_checked

theorem rawFrame01Block1681_adjacent_checked : adjacentBlockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) (familyProgram 1) rawFrame01Block1681=true := by decide +kernel
theorem rawFrame01Block1681_checked : blockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) rawFrame01Block1681=true := adjacent_block_sound 1 (by decide) rawFrame01Block1681 rawFrame01Block1681_adjacent_checked
theorem rawFrame01Block1681_size_checked : (rawFrame01Block1681.size==256)=true := by decide +kernel
theorem rawFrame01Block1681_boundary_checked : decide (rawFrame01Block1680[rawFrame01Block1680.size-1]!.singletonWord < rawFrame01Block1681[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame01Block1681_checked

theorem rawFrame01Block1682_adjacent_checked : adjacentBlockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) (familyProgram 1) rawFrame01Block1682=true := by decide +kernel
theorem rawFrame01Block1682_checked : blockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) rawFrame01Block1682=true := adjacent_block_sound 1 (by decide) rawFrame01Block1682 rawFrame01Block1682_adjacent_checked
theorem rawFrame01Block1682_size_checked : (rawFrame01Block1682.size==256)=true := by decide +kernel
theorem rawFrame01Block1682_boundary_checked : decide (rawFrame01Block1681[rawFrame01Block1681.size-1]!.singletonWord < rawFrame01Block1682[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame01Block1682_checked

theorem rawFrame01Block1683_adjacent_checked : adjacentBlockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) (familyProgram 1) rawFrame01Block1683=true := by decide +kernel
theorem rawFrame01Block1683_checked : blockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) rawFrame01Block1683=true := adjacent_block_sound 1 (by decide) rawFrame01Block1683 rawFrame01Block1683_adjacent_checked
theorem rawFrame01Block1683_size_checked : (rawFrame01Block1683.size==256)=true := by decide +kernel
theorem rawFrame01Block1683_boundary_checked : decide (rawFrame01Block1682[rawFrame01Block1682.size-1]!.singletonWord < rawFrame01Block1683[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame01Block1683_checked

theorem rawFrame01Block1684_adjacent_checked : adjacentBlockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) (familyProgram 1) rawFrame01Block1684=true := by decide +kernel
theorem rawFrame01Block1684_checked : blockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) rawFrame01Block1684=true := adjacent_block_sound 1 (by decide) rawFrame01Block1684 rawFrame01Block1684_adjacent_checked
theorem rawFrame01Block1684_size_checked : (rawFrame01Block1684.size==256)=true := by decide +kernel
theorem rawFrame01Block1684_boundary_checked : decide (rawFrame01Block1683[rawFrame01Block1683.size-1]!.singletonWord < rawFrame01Block1684[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame01Block1684_checked

theorem rawFrame01Block1685_adjacent_checked : adjacentBlockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) (familyProgram 1) rawFrame01Block1685=true := by decide +kernel
theorem rawFrame01Block1685_checked : blockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) rawFrame01Block1685=true := adjacent_block_sound 1 (by decide) rawFrame01Block1685 rawFrame01Block1685_adjacent_checked
theorem rawFrame01Block1685_size_checked : (rawFrame01Block1685.size==256)=true := by decide +kernel
theorem rawFrame01Block1685_boundary_checked : decide (rawFrame01Block1684[rawFrame01Block1684.size-1]!.singletonWord < rawFrame01Block1685[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame01Block1685_checked

theorem rawFrame01Block1686_adjacent_checked : adjacentBlockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) (familyProgram 1) rawFrame01Block1686=true := by decide +kernel
theorem rawFrame01Block1686_checked : blockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) rawFrame01Block1686=true := adjacent_block_sound 1 (by decide) rawFrame01Block1686 rawFrame01Block1686_adjacent_checked
theorem rawFrame01Block1686_size_checked : (rawFrame01Block1686.size==256)=true := by decide +kernel
theorem rawFrame01Block1686_boundary_checked : decide (rawFrame01Block1685[rawFrame01Block1685.size-1]!.singletonWord < rawFrame01Block1686[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame01Block1686_checked

theorem rawFrame01Block1687_adjacent_checked : adjacentBlockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) (familyProgram 1) rawFrame01Block1687=true := by decide +kernel
theorem rawFrame01Block1687_checked : blockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) rawFrame01Block1687=true := adjacent_block_sound 1 (by decide) rawFrame01Block1687 rawFrame01Block1687_adjacent_checked
theorem rawFrame01Block1687_size_checked : (rawFrame01Block1687.size==256)=true := by decide +kernel
theorem rawFrame01Block1687_boundary_checked : decide (rawFrame01Block1686[rawFrame01Block1686.size-1]!.singletonWord < rawFrame01Block1687[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame01Block1687_checked

theorem rawFrame01Block1688_adjacent_checked : adjacentBlockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) (familyProgram 1) rawFrame01Block1688=true := by decide +kernel
theorem rawFrame01Block1688_checked : blockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) rawFrame01Block1688=true := adjacent_block_sound 1 (by decide) rawFrame01Block1688 rawFrame01Block1688_adjacent_checked
theorem rawFrame01Block1688_size_checked : (rawFrame01Block1688.size==256)=true := by decide +kernel
theorem rawFrame01Block1688_boundary_checked : decide (rawFrame01Block1687[rawFrame01Block1687.size-1]!.singletonWord < rawFrame01Block1688[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame01Block1688_checked

theorem rawFrame01Block1689_adjacent_checked : adjacentBlockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) (familyProgram 1) rawFrame01Block1689=true := by decide +kernel
theorem rawFrame01Block1689_checked : blockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) rawFrame01Block1689=true := adjacent_block_sound 1 (by decide) rawFrame01Block1689 rawFrame01Block1689_adjacent_checked
theorem rawFrame01Block1689_size_checked : (rawFrame01Block1689.size==256)=true := by decide +kernel
theorem rawFrame01Block1689_boundary_checked : decide (rawFrame01Block1688[rawFrame01Block1688.size-1]!.singletonWord < rawFrame01Block1689[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame01Block1689_checked

theorem rawFrame01Block1690_adjacent_checked : adjacentBlockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) (familyProgram 1) rawFrame01Block1690=true := by decide +kernel
theorem rawFrame01Block1690_checked : blockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) rawFrame01Block1690=true := adjacent_block_sound 1 (by decide) rawFrame01Block1690 rawFrame01Block1690_adjacent_checked
theorem rawFrame01Block1690_size_checked : (rawFrame01Block1690.size==256)=true := by decide +kernel
theorem rawFrame01Block1690_boundary_checked : decide (rawFrame01Block1689[rawFrame01Block1689.size-1]!.singletonWord < rawFrame01Block1690[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame01Block1690_checked

theorem rawFrame01Block1691_adjacent_checked : adjacentBlockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) (familyProgram 1) rawFrame01Block1691=true := by decide +kernel
theorem rawFrame01Block1691_checked : blockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) rawFrame01Block1691=true := adjacent_block_sound 1 (by decide) rawFrame01Block1691 rawFrame01Block1691_adjacent_checked
theorem rawFrame01Block1691_size_checked : (rawFrame01Block1691.size==256)=true := by decide +kernel
theorem rawFrame01Block1691_boundary_checked : decide (rawFrame01Block1690[rawFrame01Block1690.size-1]!.singletonWord < rawFrame01Block1691[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame01Block1691_checked

theorem rawFrame01Block1692_adjacent_checked : adjacentBlockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) (familyProgram 1) rawFrame01Block1692=true := by decide +kernel
theorem rawFrame01Block1692_checked : blockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) rawFrame01Block1692=true := adjacent_block_sound 1 (by decide) rawFrame01Block1692 rawFrame01Block1692_adjacent_checked
theorem rawFrame01Block1692_size_checked : (rawFrame01Block1692.size==256)=true := by decide +kernel
theorem rawFrame01Block1692_boundary_checked : decide (rawFrame01Block1691[rawFrame01Block1691.size-1]!.singletonWord < rawFrame01Block1692[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame01Block1692_checked

theorem rawFrame01Block1693_adjacent_checked : adjacentBlockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) (familyProgram 1) rawFrame01Block1693=true := by decide +kernel
theorem rawFrame01Block1693_checked : blockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) rawFrame01Block1693=true := adjacent_block_sound 1 (by decide) rawFrame01Block1693 rawFrame01Block1693_adjacent_checked
theorem rawFrame01Block1693_size_checked : (rawFrame01Block1693.size==256)=true := by decide +kernel
theorem rawFrame01Block1693_boundary_checked : decide (rawFrame01Block1692[rawFrame01Block1692.size-1]!.singletonWord < rawFrame01Block1693[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame01Block1693_checked

theorem rawFrame01Block1694_adjacent_checked : adjacentBlockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) (familyProgram 1) rawFrame01Block1694=true := by decide +kernel
theorem rawFrame01Block1694_checked : blockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) rawFrame01Block1694=true := adjacent_block_sound 1 (by decide) rawFrame01Block1694 rawFrame01Block1694_adjacent_checked
theorem rawFrame01Block1694_size_checked : (rawFrame01Block1694.size==256)=true := by decide +kernel
theorem rawFrame01Block1694_boundary_checked : decide (rawFrame01Block1693[rawFrame01Block1693.size-1]!.singletonWord < rawFrame01Block1694[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame01Block1694_checked

theorem rawFrame01Block1695_adjacent_checked : adjacentBlockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) (familyProgram 1) rawFrame01Block1695=true := by decide +kernel
theorem rawFrame01Block1695_checked : blockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) rawFrame01Block1695=true := adjacent_block_sound 1 (by decide) rawFrame01Block1695 rawFrame01Block1695_adjacent_checked
theorem rawFrame01Block1695_size_checked : (rawFrame01Block1695.size==256)=true := by decide +kernel
theorem rawFrame01Block1695_boundary_checked : decide (rawFrame01Block1694[rawFrame01Block1694.size-1]!.singletonWord < rawFrame01Block1695[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame01Block1695_checked

end TanukiP62.RawSyndromeCover.CertificateData
