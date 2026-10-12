import P_6_2.output_graph_raw_syndrome_cover_verification.Frame00Part053
import P_6_2.output_graph_raw_syndrome_cover_verification.Frames
import P_6_2.output_graph_raw_syndrome_cover_verification.NormalizedTargets
import P_6_2.output_graph_raw_syndrome_cover_verification.Checks
import P_6_2.output_graph_raw_syndrome_cover_verification.AdjacentListEvaluation
import P_6_2.output_graph_raw_syndrome_cover_verification.Frame00Part052
namespace TanukiP62.RawSyndromeCover.CertificateData
open CoordinateSwapEvaluation
set_option maxHeartbeats 0
set_option maxRecDepth 100000

theorem rawFrame00Block1696_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block1696=true := by decide +kernel
theorem rawFrame00Block1696_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block1696=true := adjacent_block_sound 0 (by decide) rawFrame00Block1696 rawFrame00Block1696_adjacent_checked
theorem rawFrame00Block1696_size_checked : (rawFrame00Block1696.size==256)=true := by decide +kernel
theorem rawFrame00Block1696_boundary_checked : decide (rawFrame00Block1695[rawFrame00Block1695.size-1]!.singletonWord < rawFrame00Block1696[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block1696_checked

theorem rawFrame00Block1697_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block1697=true := by decide +kernel
theorem rawFrame00Block1697_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block1697=true := adjacent_block_sound 0 (by decide) rawFrame00Block1697 rawFrame00Block1697_adjacent_checked
theorem rawFrame00Block1697_size_checked : (rawFrame00Block1697.size==256)=true := by decide +kernel
theorem rawFrame00Block1697_boundary_checked : decide (rawFrame00Block1696[rawFrame00Block1696.size-1]!.singletonWord < rawFrame00Block1697[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block1697_checked

theorem rawFrame00Block1698_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block1698=true := by decide +kernel
theorem rawFrame00Block1698_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block1698=true := adjacent_block_sound 0 (by decide) rawFrame00Block1698 rawFrame00Block1698_adjacent_checked
theorem rawFrame00Block1698_size_checked : (rawFrame00Block1698.size==256)=true := by decide +kernel
theorem rawFrame00Block1698_boundary_checked : decide (rawFrame00Block1697[rawFrame00Block1697.size-1]!.singletonWord < rawFrame00Block1698[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block1698_checked

theorem rawFrame00Block1699_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block1699=true := by decide +kernel
theorem rawFrame00Block1699_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block1699=true := adjacent_block_sound 0 (by decide) rawFrame00Block1699 rawFrame00Block1699_adjacent_checked
theorem rawFrame00Block1699_size_checked : (rawFrame00Block1699.size==256)=true := by decide +kernel
theorem rawFrame00Block1699_boundary_checked : decide (rawFrame00Block1698[rawFrame00Block1698.size-1]!.singletonWord < rawFrame00Block1699[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block1699_checked

theorem rawFrame00Block1700_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block1700=true := by decide +kernel
theorem rawFrame00Block1700_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block1700=true := adjacent_block_sound 0 (by decide) rawFrame00Block1700 rawFrame00Block1700_adjacent_checked
theorem rawFrame00Block1700_size_checked : (rawFrame00Block1700.size==256)=true := by decide +kernel
theorem rawFrame00Block1700_boundary_checked : decide (rawFrame00Block1699[rawFrame00Block1699.size-1]!.singletonWord < rawFrame00Block1700[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block1700_checked

theorem rawFrame00Block1701_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block1701=true := by decide +kernel
theorem rawFrame00Block1701_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block1701=true := adjacent_block_sound 0 (by decide) rawFrame00Block1701 rawFrame00Block1701_adjacent_checked
theorem rawFrame00Block1701_size_checked : (rawFrame00Block1701.size==256)=true := by decide +kernel
theorem rawFrame00Block1701_boundary_checked : decide (rawFrame00Block1700[rawFrame00Block1700.size-1]!.singletonWord < rawFrame00Block1701[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block1701_checked

theorem rawFrame00Block1702_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block1702=true := by decide +kernel
theorem rawFrame00Block1702_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block1702=true := adjacent_block_sound 0 (by decide) rawFrame00Block1702 rawFrame00Block1702_adjacent_checked
theorem rawFrame00Block1702_size_checked : (rawFrame00Block1702.size==256)=true := by decide +kernel
theorem rawFrame00Block1702_boundary_checked : decide (rawFrame00Block1701[rawFrame00Block1701.size-1]!.singletonWord < rawFrame00Block1702[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block1702_checked

theorem rawFrame00Block1703_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block1703=true := by decide +kernel
theorem rawFrame00Block1703_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block1703=true := adjacent_block_sound 0 (by decide) rawFrame00Block1703 rawFrame00Block1703_adjacent_checked
theorem rawFrame00Block1703_size_checked : (rawFrame00Block1703.size==256)=true := by decide +kernel
theorem rawFrame00Block1703_boundary_checked : decide (rawFrame00Block1702[rawFrame00Block1702.size-1]!.singletonWord < rawFrame00Block1703[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block1703_checked

theorem rawFrame00Block1704_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block1704=true := by decide +kernel
theorem rawFrame00Block1704_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block1704=true := adjacent_block_sound 0 (by decide) rawFrame00Block1704 rawFrame00Block1704_adjacent_checked
theorem rawFrame00Block1704_size_checked : (rawFrame00Block1704.size==256)=true := by decide +kernel
theorem rawFrame00Block1704_boundary_checked : decide (rawFrame00Block1703[rawFrame00Block1703.size-1]!.singletonWord < rawFrame00Block1704[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block1704_checked

theorem rawFrame00Block1705_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block1705=true := by decide +kernel
theorem rawFrame00Block1705_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block1705=true := adjacent_block_sound 0 (by decide) rawFrame00Block1705 rawFrame00Block1705_adjacent_checked
theorem rawFrame00Block1705_size_checked : (rawFrame00Block1705.size==256)=true := by decide +kernel
theorem rawFrame00Block1705_boundary_checked : decide (rawFrame00Block1704[rawFrame00Block1704.size-1]!.singletonWord < rawFrame00Block1705[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block1705_checked

theorem rawFrame00Block1706_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block1706=true := by decide +kernel
theorem rawFrame00Block1706_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block1706=true := adjacent_block_sound 0 (by decide) rawFrame00Block1706 rawFrame00Block1706_adjacent_checked
theorem rawFrame00Block1706_size_checked : (rawFrame00Block1706.size==256)=true := by decide +kernel
theorem rawFrame00Block1706_boundary_checked : decide (rawFrame00Block1705[rawFrame00Block1705.size-1]!.singletonWord < rawFrame00Block1706[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block1706_checked

theorem rawFrame00Block1707_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block1707=true := by decide +kernel
theorem rawFrame00Block1707_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block1707=true := adjacent_block_sound 0 (by decide) rawFrame00Block1707 rawFrame00Block1707_adjacent_checked
theorem rawFrame00Block1707_size_checked : (rawFrame00Block1707.size==256)=true := by decide +kernel
theorem rawFrame00Block1707_boundary_checked : decide (rawFrame00Block1706[rawFrame00Block1706.size-1]!.singletonWord < rawFrame00Block1707[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block1707_checked

theorem rawFrame00Block1708_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block1708=true := by decide +kernel
theorem rawFrame00Block1708_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block1708=true := adjacent_block_sound 0 (by decide) rawFrame00Block1708 rawFrame00Block1708_adjacent_checked
theorem rawFrame00Block1708_size_checked : (rawFrame00Block1708.size==256)=true := by decide +kernel
theorem rawFrame00Block1708_boundary_checked : decide (rawFrame00Block1707[rawFrame00Block1707.size-1]!.singletonWord < rawFrame00Block1708[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block1708_checked

theorem rawFrame00Block1709_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block1709=true := by decide +kernel
theorem rawFrame00Block1709_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block1709=true := adjacent_block_sound 0 (by decide) rawFrame00Block1709 rawFrame00Block1709_adjacent_checked
theorem rawFrame00Block1709_size_checked : (rawFrame00Block1709.size==256)=true := by decide +kernel
theorem rawFrame00Block1709_boundary_checked : decide (rawFrame00Block1708[rawFrame00Block1708.size-1]!.singletonWord < rawFrame00Block1709[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block1709_checked

theorem rawFrame00Block1710_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block1710=true := by decide +kernel
theorem rawFrame00Block1710_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block1710=true := adjacent_block_sound 0 (by decide) rawFrame00Block1710 rawFrame00Block1710_adjacent_checked
theorem rawFrame00Block1710_size_checked : (rawFrame00Block1710.size==256)=true := by decide +kernel
theorem rawFrame00Block1710_boundary_checked : decide (rawFrame00Block1709[rawFrame00Block1709.size-1]!.singletonWord < rawFrame00Block1710[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block1710_checked

theorem rawFrame00Block1711_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block1711=true := by decide +kernel
theorem rawFrame00Block1711_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block1711=true := adjacent_block_sound 0 (by decide) rawFrame00Block1711 rawFrame00Block1711_adjacent_checked
theorem rawFrame00Block1711_size_checked : (rawFrame00Block1711.size==256)=true := by decide +kernel
theorem rawFrame00Block1711_boundary_checked : decide (rawFrame00Block1710[rawFrame00Block1710.size-1]!.singletonWord < rawFrame00Block1711[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block1711_checked

theorem rawFrame00Block1712_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block1712=true := by decide +kernel
theorem rawFrame00Block1712_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block1712=true := adjacent_block_sound 0 (by decide) rawFrame00Block1712 rawFrame00Block1712_adjacent_checked
theorem rawFrame00Block1712_size_checked : (rawFrame00Block1712.size==256)=true := by decide +kernel
theorem rawFrame00Block1712_boundary_checked : decide (rawFrame00Block1711[rawFrame00Block1711.size-1]!.singletonWord < rawFrame00Block1712[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block1712_checked

theorem rawFrame00Block1713_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block1713=true := by decide +kernel
theorem rawFrame00Block1713_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block1713=true := adjacent_block_sound 0 (by decide) rawFrame00Block1713 rawFrame00Block1713_adjacent_checked
theorem rawFrame00Block1713_size_checked : (rawFrame00Block1713.size==256)=true := by decide +kernel
theorem rawFrame00Block1713_boundary_checked : decide (rawFrame00Block1712[rawFrame00Block1712.size-1]!.singletonWord < rawFrame00Block1713[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block1713_checked

theorem rawFrame00Block1714_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block1714=true := by decide +kernel
theorem rawFrame00Block1714_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block1714=true := adjacent_block_sound 0 (by decide) rawFrame00Block1714 rawFrame00Block1714_adjacent_checked
theorem rawFrame00Block1714_size_checked : (rawFrame00Block1714.size==256)=true := by decide +kernel
theorem rawFrame00Block1714_boundary_checked : decide (rawFrame00Block1713[rawFrame00Block1713.size-1]!.singletonWord < rawFrame00Block1714[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block1714_checked

theorem rawFrame00Block1715_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block1715=true := by decide +kernel
theorem rawFrame00Block1715_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block1715=true := adjacent_block_sound 0 (by decide) rawFrame00Block1715 rawFrame00Block1715_adjacent_checked
theorem rawFrame00Block1715_size_checked : (rawFrame00Block1715.size==256)=true := by decide +kernel
theorem rawFrame00Block1715_boundary_checked : decide (rawFrame00Block1714[rawFrame00Block1714.size-1]!.singletonWord < rawFrame00Block1715[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block1715_checked

theorem rawFrame00Block1716_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block1716=true := by decide +kernel
theorem rawFrame00Block1716_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block1716=true := adjacent_block_sound 0 (by decide) rawFrame00Block1716 rawFrame00Block1716_adjacent_checked
theorem rawFrame00Block1716_size_checked : (rawFrame00Block1716.size==256)=true := by decide +kernel
theorem rawFrame00Block1716_boundary_checked : decide (rawFrame00Block1715[rawFrame00Block1715.size-1]!.singletonWord < rawFrame00Block1716[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block1716_checked

theorem rawFrame00Block1717_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block1717=true := by decide +kernel
theorem rawFrame00Block1717_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block1717=true := adjacent_block_sound 0 (by decide) rawFrame00Block1717 rawFrame00Block1717_adjacent_checked
theorem rawFrame00Block1717_size_checked : (rawFrame00Block1717.size==256)=true := by decide +kernel
theorem rawFrame00Block1717_boundary_checked : decide (rawFrame00Block1716[rawFrame00Block1716.size-1]!.singletonWord < rawFrame00Block1717[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block1717_checked

theorem rawFrame00Block1718_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block1718=true := by decide +kernel
theorem rawFrame00Block1718_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block1718=true := adjacent_block_sound 0 (by decide) rawFrame00Block1718 rawFrame00Block1718_adjacent_checked
theorem rawFrame00Block1718_size_checked : (rawFrame00Block1718.size==256)=true := by decide +kernel
theorem rawFrame00Block1718_boundary_checked : decide (rawFrame00Block1717[rawFrame00Block1717.size-1]!.singletonWord < rawFrame00Block1718[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block1718_checked

theorem rawFrame00Block1719_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block1719=true := by decide +kernel
theorem rawFrame00Block1719_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block1719=true := adjacent_block_sound 0 (by decide) rawFrame00Block1719 rawFrame00Block1719_adjacent_checked
theorem rawFrame00Block1719_size_checked : (rawFrame00Block1719.size==256)=true := by decide +kernel
theorem rawFrame00Block1719_boundary_checked : decide (rawFrame00Block1718[rawFrame00Block1718.size-1]!.singletonWord < rawFrame00Block1719[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block1719_checked

theorem rawFrame00Block1720_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block1720=true := by decide +kernel
theorem rawFrame00Block1720_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block1720=true := adjacent_block_sound 0 (by decide) rawFrame00Block1720 rawFrame00Block1720_adjacent_checked
theorem rawFrame00Block1720_size_checked : (rawFrame00Block1720.size==256)=true := by decide +kernel
theorem rawFrame00Block1720_boundary_checked : decide (rawFrame00Block1719[rawFrame00Block1719.size-1]!.singletonWord < rawFrame00Block1720[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block1720_checked

theorem rawFrame00Block1721_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block1721=true := by decide +kernel
theorem rawFrame00Block1721_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block1721=true := adjacent_block_sound 0 (by decide) rawFrame00Block1721 rawFrame00Block1721_adjacent_checked
theorem rawFrame00Block1721_size_checked : (rawFrame00Block1721.size==256)=true := by decide +kernel
theorem rawFrame00Block1721_boundary_checked : decide (rawFrame00Block1720[rawFrame00Block1720.size-1]!.singletonWord < rawFrame00Block1721[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block1721_checked

theorem rawFrame00Block1722_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block1722=true := by decide +kernel
theorem rawFrame00Block1722_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block1722=true := adjacent_block_sound 0 (by decide) rawFrame00Block1722 rawFrame00Block1722_adjacent_checked
theorem rawFrame00Block1722_size_checked : (rawFrame00Block1722.size==256)=true := by decide +kernel
theorem rawFrame00Block1722_boundary_checked : decide (rawFrame00Block1721[rawFrame00Block1721.size-1]!.singletonWord < rawFrame00Block1722[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block1722_checked

theorem rawFrame00Block1723_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block1723=true := by decide +kernel
theorem rawFrame00Block1723_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block1723=true := adjacent_block_sound 0 (by decide) rawFrame00Block1723 rawFrame00Block1723_adjacent_checked
theorem rawFrame00Block1723_size_checked : (rawFrame00Block1723.size==256)=true := by decide +kernel
theorem rawFrame00Block1723_boundary_checked : decide (rawFrame00Block1722[rawFrame00Block1722.size-1]!.singletonWord < rawFrame00Block1723[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block1723_checked

theorem rawFrame00Block1724_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block1724=true := by decide +kernel
theorem rawFrame00Block1724_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block1724=true := adjacent_block_sound 0 (by decide) rawFrame00Block1724 rawFrame00Block1724_adjacent_checked
theorem rawFrame00Block1724_size_checked : (rawFrame00Block1724.size==256)=true := by decide +kernel
theorem rawFrame00Block1724_boundary_checked : decide (rawFrame00Block1723[rawFrame00Block1723.size-1]!.singletonWord < rawFrame00Block1724[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block1724_checked

theorem rawFrame00Block1725_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block1725=true := by decide +kernel
theorem rawFrame00Block1725_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block1725=true := adjacent_block_sound 0 (by decide) rawFrame00Block1725 rawFrame00Block1725_adjacent_checked
theorem rawFrame00Block1725_size_checked : (rawFrame00Block1725.size==256)=true := by decide +kernel
theorem rawFrame00Block1725_boundary_checked : decide (rawFrame00Block1724[rawFrame00Block1724.size-1]!.singletonWord < rawFrame00Block1725[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block1725_checked

theorem rawFrame00Block1726_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block1726=true := by decide +kernel
theorem rawFrame00Block1726_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block1726=true := adjacent_block_sound 0 (by decide) rawFrame00Block1726 rawFrame00Block1726_adjacent_checked
theorem rawFrame00Block1726_size_checked : (rawFrame00Block1726.size==256)=true := by decide +kernel
theorem rawFrame00Block1726_boundary_checked : decide (rawFrame00Block1725[rawFrame00Block1725.size-1]!.singletonWord < rawFrame00Block1726[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block1726_checked

theorem rawFrame00Block1727_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block1727=true := by decide +kernel
theorem rawFrame00Block1727_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block1727=true := adjacent_block_sound 0 (by decide) rawFrame00Block1727 rawFrame00Block1727_adjacent_checked
theorem rawFrame00Block1727_size_checked : (rawFrame00Block1727.size==256)=true := by decide +kernel
theorem rawFrame00Block1727_boundary_checked : decide (rawFrame00Block1726[rawFrame00Block1726.size-1]!.singletonWord < rawFrame00Block1727[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block1727_checked

end TanukiP62.RawSyndromeCover.CertificateData
