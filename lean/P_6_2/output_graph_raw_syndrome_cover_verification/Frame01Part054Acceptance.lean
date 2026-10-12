import P_6_2.output_graph_raw_syndrome_cover_verification.Frame01Part054
import P_6_2.output_graph_raw_syndrome_cover_verification.Frames
import P_6_2.output_graph_raw_syndrome_cover_verification.NormalizedTargets
import P_6_2.output_graph_raw_syndrome_cover_verification.Checks
import P_6_2.output_graph_raw_syndrome_cover_verification.AdjacentListEvaluation
import P_6_2.output_graph_raw_syndrome_cover_verification.Frame01Part053
namespace TanukiP62.RawSyndromeCover.CertificateData
open CoordinateSwapEvaluation
set_option maxHeartbeats 0
set_option maxRecDepth 100000

theorem rawFrame01Block1728_adjacent_checked : adjacentBlockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) (familyProgram 1) rawFrame01Block1728=true := by decide +kernel
theorem rawFrame01Block1728_checked : blockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) rawFrame01Block1728=true := adjacent_block_sound 1 (by decide) rawFrame01Block1728 rawFrame01Block1728_adjacent_checked
theorem rawFrame01Block1728_size_checked : (rawFrame01Block1728.size==256)=true := by decide +kernel
theorem rawFrame01Block1728_boundary_checked : decide (rawFrame01Block1727[rawFrame01Block1727.size-1]!.singletonWord < rawFrame01Block1728[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame01Block1728_checked

theorem rawFrame01Block1729_adjacent_checked : adjacentBlockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) (familyProgram 1) rawFrame01Block1729=true := by decide +kernel
theorem rawFrame01Block1729_checked : blockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) rawFrame01Block1729=true := adjacent_block_sound 1 (by decide) rawFrame01Block1729 rawFrame01Block1729_adjacent_checked
theorem rawFrame01Block1729_size_checked : (rawFrame01Block1729.size==256)=true := by decide +kernel
theorem rawFrame01Block1729_boundary_checked : decide (rawFrame01Block1728[rawFrame01Block1728.size-1]!.singletonWord < rawFrame01Block1729[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame01Block1729_checked

theorem rawFrame01Block1730_adjacent_checked : adjacentBlockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) (familyProgram 1) rawFrame01Block1730=true := by decide +kernel
theorem rawFrame01Block1730_checked : blockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) rawFrame01Block1730=true := adjacent_block_sound 1 (by decide) rawFrame01Block1730 rawFrame01Block1730_adjacent_checked
theorem rawFrame01Block1730_size_checked : (rawFrame01Block1730.size==256)=true := by decide +kernel
theorem rawFrame01Block1730_boundary_checked : decide (rawFrame01Block1729[rawFrame01Block1729.size-1]!.singletonWord < rawFrame01Block1730[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame01Block1730_checked

theorem rawFrame01Block1731_adjacent_checked : adjacentBlockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) (familyProgram 1) rawFrame01Block1731=true := by decide +kernel
theorem rawFrame01Block1731_checked : blockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) rawFrame01Block1731=true := adjacent_block_sound 1 (by decide) rawFrame01Block1731 rawFrame01Block1731_adjacent_checked
theorem rawFrame01Block1731_size_checked : (rawFrame01Block1731.size==256)=true := by decide +kernel
theorem rawFrame01Block1731_boundary_checked : decide (rawFrame01Block1730[rawFrame01Block1730.size-1]!.singletonWord < rawFrame01Block1731[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame01Block1731_checked

theorem rawFrame01Block1732_adjacent_checked : adjacentBlockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) (familyProgram 1) rawFrame01Block1732=true := by decide +kernel
theorem rawFrame01Block1732_checked : blockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) rawFrame01Block1732=true := adjacent_block_sound 1 (by decide) rawFrame01Block1732 rawFrame01Block1732_adjacent_checked
theorem rawFrame01Block1732_size_checked : (rawFrame01Block1732.size==256)=true := by decide +kernel
theorem rawFrame01Block1732_boundary_checked : decide (rawFrame01Block1731[rawFrame01Block1731.size-1]!.singletonWord < rawFrame01Block1732[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame01Block1732_checked

theorem rawFrame01Block1733_adjacent_checked : adjacentBlockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) (familyProgram 1) rawFrame01Block1733=true := by decide +kernel
theorem rawFrame01Block1733_checked : blockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) rawFrame01Block1733=true := adjacent_block_sound 1 (by decide) rawFrame01Block1733 rawFrame01Block1733_adjacent_checked
theorem rawFrame01Block1733_size_checked : (rawFrame01Block1733.size==256)=true := by decide +kernel
theorem rawFrame01Block1733_boundary_checked : decide (rawFrame01Block1732[rawFrame01Block1732.size-1]!.singletonWord < rawFrame01Block1733[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame01Block1733_checked

theorem rawFrame01Block1734_adjacent_checked : adjacentBlockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) (familyProgram 1) rawFrame01Block1734=true := by decide +kernel
theorem rawFrame01Block1734_checked : blockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) rawFrame01Block1734=true := adjacent_block_sound 1 (by decide) rawFrame01Block1734 rawFrame01Block1734_adjacent_checked
theorem rawFrame01Block1734_size_checked : (rawFrame01Block1734.size==256)=true := by decide +kernel
theorem rawFrame01Block1734_boundary_checked : decide (rawFrame01Block1733[rawFrame01Block1733.size-1]!.singletonWord < rawFrame01Block1734[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame01Block1734_checked

theorem rawFrame01Block1735_adjacent_checked : adjacentBlockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) (familyProgram 1) rawFrame01Block1735=true := by decide +kernel
theorem rawFrame01Block1735_checked : blockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) rawFrame01Block1735=true := adjacent_block_sound 1 (by decide) rawFrame01Block1735 rawFrame01Block1735_adjacent_checked
theorem rawFrame01Block1735_size_checked : (rawFrame01Block1735.size==256)=true := by decide +kernel
theorem rawFrame01Block1735_boundary_checked : decide (rawFrame01Block1734[rawFrame01Block1734.size-1]!.singletonWord < rawFrame01Block1735[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame01Block1735_checked

theorem rawFrame01Block1736_adjacent_checked : adjacentBlockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) (familyProgram 1) rawFrame01Block1736=true := by decide +kernel
theorem rawFrame01Block1736_checked : blockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) rawFrame01Block1736=true := adjacent_block_sound 1 (by decide) rawFrame01Block1736 rawFrame01Block1736_adjacent_checked
theorem rawFrame01Block1736_size_checked : (rawFrame01Block1736.size==256)=true := by decide +kernel
theorem rawFrame01Block1736_boundary_checked : decide (rawFrame01Block1735[rawFrame01Block1735.size-1]!.singletonWord < rawFrame01Block1736[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame01Block1736_checked

theorem rawFrame01Block1737_adjacent_checked : adjacentBlockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) (familyProgram 1) rawFrame01Block1737=true := by decide +kernel
theorem rawFrame01Block1737_checked : blockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) rawFrame01Block1737=true := adjacent_block_sound 1 (by decide) rawFrame01Block1737 rawFrame01Block1737_adjacent_checked
theorem rawFrame01Block1737_size_checked : (rawFrame01Block1737.size==256)=true := by decide +kernel
theorem rawFrame01Block1737_boundary_checked : decide (rawFrame01Block1736[rawFrame01Block1736.size-1]!.singletonWord < rawFrame01Block1737[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame01Block1737_checked

theorem rawFrame01Block1738_adjacent_checked : adjacentBlockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) (familyProgram 1) rawFrame01Block1738=true := by decide +kernel
theorem rawFrame01Block1738_checked : blockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) rawFrame01Block1738=true := adjacent_block_sound 1 (by decide) rawFrame01Block1738 rawFrame01Block1738_adjacent_checked
theorem rawFrame01Block1738_size_checked : (rawFrame01Block1738.size==256)=true := by decide +kernel
theorem rawFrame01Block1738_boundary_checked : decide (rawFrame01Block1737[rawFrame01Block1737.size-1]!.singletonWord < rawFrame01Block1738[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame01Block1738_checked

theorem rawFrame01Block1739_adjacent_checked : adjacentBlockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) (familyProgram 1) rawFrame01Block1739=true := by decide +kernel
theorem rawFrame01Block1739_checked : blockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) rawFrame01Block1739=true := adjacent_block_sound 1 (by decide) rawFrame01Block1739 rawFrame01Block1739_adjacent_checked
theorem rawFrame01Block1739_size_checked : (rawFrame01Block1739.size==256)=true := by decide +kernel
theorem rawFrame01Block1739_boundary_checked : decide (rawFrame01Block1738[rawFrame01Block1738.size-1]!.singletonWord < rawFrame01Block1739[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame01Block1739_checked

theorem rawFrame01Block1740_adjacent_checked : adjacentBlockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) (familyProgram 1) rawFrame01Block1740=true := by decide +kernel
theorem rawFrame01Block1740_checked : blockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) rawFrame01Block1740=true := adjacent_block_sound 1 (by decide) rawFrame01Block1740 rawFrame01Block1740_adjacent_checked
theorem rawFrame01Block1740_size_checked : (rawFrame01Block1740.size==256)=true := by decide +kernel
theorem rawFrame01Block1740_boundary_checked : decide (rawFrame01Block1739[rawFrame01Block1739.size-1]!.singletonWord < rawFrame01Block1740[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame01Block1740_checked

theorem rawFrame01Block1741_adjacent_checked : adjacentBlockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) (familyProgram 1) rawFrame01Block1741=true := by decide +kernel
theorem rawFrame01Block1741_checked : blockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) rawFrame01Block1741=true := adjacent_block_sound 1 (by decide) rawFrame01Block1741 rawFrame01Block1741_adjacent_checked
theorem rawFrame01Block1741_size_checked : (rawFrame01Block1741.size==256)=true := by decide +kernel
theorem rawFrame01Block1741_boundary_checked : decide (rawFrame01Block1740[rawFrame01Block1740.size-1]!.singletonWord < rawFrame01Block1741[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame01Block1741_checked

theorem rawFrame01Block1742_adjacent_checked : adjacentBlockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) (familyProgram 1) rawFrame01Block1742=true := by decide +kernel
theorem rawFrame01Block1742_checked : blockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) rawFrame01Block1742=true := adjacent_block_sound 1 (by decide) rawFrame01Block1742 rawFrame01Block1742_adjacent_checked
theorem rawFrame01Block1742_size_checked : (rawFrame01Block1742.size==256)=true := by decide +kernel
theorem rawFrame01Block1742_boundary_checked : decide (rawFrame01Block1741[rawFrame01Block1741.size-1]!.singletonWord < rawFrame01Block1742[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame01Block1742_checked

theorem rawFrame01Block1743_adjacent_checked : adjacentBlockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) (familyProgram 1) rawFrame01Block1743=true := by decide +kernel
theorem rawFrame01Block1743_checked : blockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) rawFrame01Block1743=true := adjacent_block_sound 1 (by decide) rawFrame01Block1743 rawFrame01Block1743_adjacent_checked
theorem rawFrame01Block1743_size_checked : (rawFrame01Block1743.size==256)=true := by decide +kernel
theorem rawFrame01Block1743_boundary_checked : decide (rawFrame01Block1742[rawFrame01Block1742.size-1]!.singletonWord < rawFrame01Block1743[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame01Block1743_checked

theorem rawFrame01Block1744_adjacent_checked : adjacentBlockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) (familyProgram 1) rawFrame01Block1744=true := by decide +kernel
theorem rawFrame01Block1744_checked : blockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) rawFrame01Block1744=true := adjacent_block_sound 1 (by decide) rawFrame01Block1744 rawFrame01Block1744_adjacent_checked
theorem rawFrame01Block1744_size_checked : (rawFrame01Block1744.size==256)=true := by decide +kernel
theorem rawFrame01Block1744_boundary_checked : decide (rawFrame01Block1743[rawFrame01Block1743.size-1]!.singletonWord < rawFrame01Block1744[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame01Block1744_checked

theorem rawFrame01Block1745_adjacent_checked : adjacentBlockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) (familyProgram 1) rawFrame01Block1745=true := by decide +kernel
theorem rawFrame01Block1745_checked : blockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) rawFrame01Block1745=true := adjacent_block_sound 1 (by decide) rawFrame01Block1745 rawFrame01Block1745_adjacent_checked
theorem rawFrame01Block1745_size_checked : (rawFrame01Block1745.size==256)=true := by decide +kernel
theorem rawFrame01Block1745_boundary_checked : decide (rawFrame01Block1744[rawFrame01Block1744.size-1]!.singletonWord < rawFrame01Block1745[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame01Block1745_checked

theorem rawFrame01Block1746_adjacent_checked : adjacentBlockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) (familyProgram 1) rawFrame01Block1746=true := by decide +kernel
theorem rawFrame01Block1746_checked : blockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) rawFrame01Block1746=true := adjacent_block_sound 1 (by decide) rawFrame01Block1746 rawFrame01Block1746_adjacent_checked
theorem rawFrame01Block1746_size_checked : (rawFrame01Block1746.size==256)=true := by decide +kernel
theorem rawFrame01Block1746_boundary_checked : decide (rawFrame01Block1745[rawFrame01Block1745.size-1]!.singletonWord < rawFrame01Block1746[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame01Block1746_checked

theorem rawFrame01Block1747_adjacent_checked : adjacentBlockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) (familyProgram 1) rawFrame01Block1747=true := by decide +kernel
theorem rawFrame01Block1747_checked : blockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) rawFrame01Block1747=true := adjacent_block_sound 1 (by decide) rawFrame01Block1747 rawFrame01Block1747_adjacent_checked
theorem rawFrame01Block1747_size_checked : (rawFrame01Block1747.size==256)=true := by decide +kernel
theorem rawFrame01Block1747_boundary_checked : decide (rawFrame01Block1746[rawFrame01Block1746.size-1]!.singletonWord < rawFrame01Block1747[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame01Block1747_checked

theorem rawFrame01Block1748_adjacent_checked : adjacentBlockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) (familyProgram 1) rawFrame01Block1748=true := by decide +kernel
theorem rawFrame01Block1748_checked : blockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) rawFrame01Block1748=true := adjacent_block_sound 1 (by decide) rawFrame01Block1748 rawFrame01Block1748_adjacent_checked
theorem rawFrame01Block1748_size_checked : (rawFrame01Block1748.size==256)=true := by decide +kernel
theorem rawFrame01Block1748_boundary_checked : decide (rawFrame01Block1747[rawFrame01Block1747.size-1]!.singletonWord < rawFrame01Block1748[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame01Block1748_checked

theorem rawFrame01Block1749_adjacent_checked : adjacentBlockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) (familyProgram 1) rawFrame01Block1749=true := by decide +kernel
theorem rawFrame01Block1749_checked : blockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) rawFrame01Block1749=true := adjacent_block_sound 1 (by decide) rawFrame01Block1749 rawFrame01Block1749_adjacent_checked
theorem rawFrame01Block1749_size_checked : (rawFrame01Block1749.size==256)=true := by decide +kernel
theorem rawFrame01Block1749_boundary_checked : decide (rawFrame01Block1748[rawFrame01Block1748.size-1]!.singletonWord < rawFrame01Block1749[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame01Block1749_checked

theorem rawFrame01Block1750_adjacent_checked : adjacentBlockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) (familyProgram 1) rawFrame01Block1750=true := by decide +kernel
theorem rawFrame01Block1750_checked : blockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) rawFrame01Block1750=true := adjacent_block_sound 1 (by decide) rawFrame01Block1750 rawFrame01Block1750_adjacent_checked
theorem rawFrame01Block1750_size_checked : (rawFrame01Block1750.size==256)=true := by decide +kernel
theorem rawFrame01Block1750_boundary_checked : decide (rawFrame01Block1749[rawFrame01Block1749.size-1]!.singletonWord < rawFrame01Block1750[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame01Block1750_checked

theorem rawFrame01Block1751_adjacent_checked : adjacentBlockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) (familyProgram 1) rawFrame01Block1751=true := by decide +kernel
theorem rawFrame01Block1751_checked : blockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) rawFrame01Block1751=true := adjacent_block_sound 1 (by decide) rawFrame01Block1751 rawFrame01Block1751_adjacent_checked
theorem rawFrame01Block1751_size_checked : (rawFrame01Block1751.size==256)=true := by decide +kernel
theorem rawFrame01Block1751_boundary_checked : decide (rawFrame01Block1750[rawFrame01Block1750.size-1]!.singletonWord < rawFrame01Block1751[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame01Block1751_checked

theorem rawFrame01Block1752_adjacent_checked : adjacentBlockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) (familyProgram 1) rawFrame01Block1752=true := by decide +kernel
theorem rawFrame01Block1752_checked : blockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) rawFrame01Block1752=true := adjacent_block_sound 1 (by decide) rawFrame01Block1752 rawFrame01Block1752_adjacent_checked
theorem rawFrame01Block1752_size_checked : (rawFrame01Block1752.size==256)=true := by decide +kernel
theorem rawFrame01Block1752_boundary_checked : decide (rawFrame01Block1751[rawFrame01Block1751.size-1]!.singletonWord < rawFrame01Block1752[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame01Block1752_checked

theorem rawFrame01Block1753_adjacent_checked : adjacentBlockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) (familyProgram 1) rawFrame01Block1753=true := by decide +kernel
theorem rawFrame01Block1753_checked : blockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) rawFrame01Block1753=true := adjacent_block_sound 1 (by decide) rawFrame01Block1753 rawFrame01Block1753_adjacent_checked
theorem rawFrame01Block1753_size_checked : (rawFrame01Block1753.size==256)=true := by decide +kernel
theorem rawFrame01Block1753_boundary_checked : decide (rawFrame01Block1752[rawFrame01Block1752.size-1]!.singletonWord < rawFrame01Block1753[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame01Block1753_checked

theorem rawFrame01Block1754_adjacent_checked : adjacentBlockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) (familyProgram 1) rawFrame01Block1754=true := by decide +kernel
theorem rawFrame01Block1754_checked : blockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) rawFrame01Block1754=true := adjacent_block_sound 1 (by decide) rawFrame01Block1754 rawFrame01Block1754_adjacent_checked
theorem rawFrame01Block1754_size_checked : (rawFrame01Block1754.size==256)=true := by decide +kernel
theorem rawFrame01Block1754_boundary_checked : decide (rawFrame01Block1753[rawFrame01Block1753.size-1]!.singletonWord < rawFrame01Block1754[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame01Block1754_checked

theorem rawFrame01Block1755_adjacent_checked : adjacentBlockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) (familyProgram 1) rawFrame01Block1755=true := by decide +kernel
theorem rawFrame01Block1755_checked : blockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) rawFrame01Block1755=true := adjacent_block_sound 1 (by decide) rawFrame01Block1755 rawFrame01Block1755_adjacent_checked
theorem rawFrame01Block1755_size_checked : (rawFrame01Block1755.size==256)=true := by decide +kernel
theorem rawFrame01Block1755_boundary_checked : decide (rawFrame01Block1754[rawFrame01Block1754.size-1]!.singletonWord < rawFrame01Block1755[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame01Block1755_checked

theorem rawFrame01Block1756_adjacent_checked : adjacentBlockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) (familyProgram 1) rawFrame01Block1756=true := by decide +kernel
theorem rawFrame01Block1756_checked : blockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) rawFrame01Block1756=true := adjacent_block_sound 1 (by decide) rawFrame01Block1756 rawFrame01Block1756_adjacent_checked
theorem rawFrame01Block1756_size_checked : (rawFrame01Block1756.size==256)=true := by decide +kernel
theorem rawFrame01Block1756_boundary_checked : decide (rawFrame01Block1755[rawFrame01Block1755.size-1]!.singletonWord < rawFrame01Block1756[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame01Block1756_checked

theorem rawFrame01Block1757_adjacent_checked : adjacentBlockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) (familyProgram 1) rawFrame01Block1757=true := by decide +kernel
theorem rawFrame01Block1757_checked : blockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) rawFrame01Block1757=true := adjacent_block_sound 1 (by decide) rawFrame01Block1757 rawFrame01Block1757_adjacent_checked
theorem rawFrame01Block1757_size_checked : (rawFrame01Block1757.size==256)=true := by decide +kernel
theorem rawFrame01Block1757_boundary_checked : decide (rawFrame01Block1756[rawFrame01Block1756.size-1]!.singletonWord < rawFrame01Block1757[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame01Block1757_checked

theorem rawFrame01Block1758_adjacent_checked : adjacentBlockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) (familyProgram 1) rawFrame01Block1758=true := by decide +kernel
theorem rawFrame01Block1758_checked : blockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) rawFrame01Block1758=true := adjacent_block_sound 1 (by decide) rawFrame01Block1758 rawFrame01Block1758_adjacent_checked
theorem rawFrame01Block1758_size_checked : (rawFrame01Block1758.size==256)=true := by decide +kernel
theorem rawFrame01Block1758_boundary_checked : decide (rawFrame01Block1757[rawFrame01Block1757.size-1]!.singletonWord < rawFrame01Block1758[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame01Block1758_checked

theorem rawFrame01Block1759_adjacent_checked : adjacentBlockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) (familyProgram 1) rawFrame01Block1759=true := by decide +kernel
theorem rawFrame01Block1759_checked : blockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) rawFrame01Block1759=true := adjacent_block_sound 1 (by decide) rawFrame01Block1759 rawFrame01Block1759_adjacent_checked
theorem rawFrame01Block1759_size_checked : (rawFrame01Block1759.size==256)=true := by decide +kernel
theorem rawFrame01Block1759_boundary_checked : decide (rawFrame01Block1758[rawFrame01Block1758.size-1]!.singletonWord < rawFrame01Block1759[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame01Block1759_checked

end TanukiP62.RawSyndromeCover.CertificateData
