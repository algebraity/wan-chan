import P_6_2.output_graph_raw_syndrome_cover_verification.Frame01Part056
import P_6_2.output_graph_raw_syndrome_cover_verification.Frames
import P_6_2.output_graph_raw_syndrome_cover_verification.NormalizedTargets
import P_6_2.output_graph_raw_syndrome_cover_verification.Checks
import P_6_2.output_graph_raw_syndrome_cover_verification.AdjacentListEvaluation
import P_6_2.output_graph_raw_syndrome_cover_verification.Frame01Part055
namespace TanukiP62.RawSyndromeCover.CertificateData
open CoordinateSwapEvaluation
set_option maxHeartbeats 0
set_option maxRecDepth 100000

theorem rawFrame01Block1792_adjacent_checked : adjacentBlockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) (familyProgram 1) rawFrame01Block1792=true := by decide +kernel
theorem rawFrame01Block1792_checked : blockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) rawFrame01Block1792=true := adjacent_block_sound 1 (by decide) rawFrame01Block1792 rawFrame01Block1792_adjacent_checked
theorem rawFrame01Block1792_size_checked : (rawFrame01Block1792.size==256)=true := by decide +kernel
theorem rawFrame01Block1792_boundary_checked : decide (rawFrame01Block1791[rawFrame01Block1791.size-1]!.singletonWord < rawFrame01Block1792[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame01Block1792_checked

theorem rawFrame01Block1793_adjacent_checked : adjacentBlockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) (familyProgram 1) rawFrame01Block1793=true := by decide +kernel
theorem rawFrame01Block1793_checked : blockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) rawFrame01Block1793=true := adjacent_block_sound 1 (by decide) rawFrame01Block1793 rawFrame01Block1793_adjacent_checked
theorem rawFrame01Block1793_size_checked : (rawFrame01Block1793.size==256)=true := by decide +kernel
theorem rawFrame01Block1793_boundary_checked : decide (rawFrame01Block1792[rawFrame01Block1792.size-1]!.singletonWord < rawFrame01Block1793[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame01Block1793_checked

theorem rawFrame01Block1794_adjacent_checked : adjacentBlockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) (familyProgram 1) rawFrame01Block1794=true := by decide +kernel
theorem rawFrame01Block1794_checked : blockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) rawFrame01Block1794=true := adjacent_block_sound 1 (by decide) rawFrame01Block1794 rawFrame01Block1794_adjacent_checked
theorem rawFrame01Block1794_size_checked : (rawFrame01Block1794.size==256)=true := by decide +kernel
theorem rawFrame01Block1794_boundary_checked : decide (rawFrame01Block1793[rawFrame01Block1793.size-1]!.singletonWord < rawFrame01Block1794[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame01Block1794_checked

theorem rawFrame01Block1795_adjacent_checked : adjacentBlockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) (familyProgram 1) rawFrame01Block1795=true := by decide +kernel
theorem rawFrame01Block1795_checked : blockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) rawFrame01Block1795=true := adjacent_block_sound 1 (by decide) rawFrame01Block1795 rawFrame01Block1795_adjacent_checked
theorem rawFrame01Block1795_size_checked : (rawFrame01Block1795.size==256)=true := by decide +kernel
theorem rawFrame01Block1795_boundary_checked : decide (rawFrame01Block1794[rawFrame01Block1794.size-1]!.singletonWord < rawFrame01Block1795[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame01Block1795_checked

theorem rawFrame01Block1796_adjacent_checked : adjacentBlockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) (familyProgram 1) rawFrame01Block1796=true := by decide +kernel
theorem rawFrame01Block1796_checked : blockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) rawFrame01Block1796=true := adjacent_block_sound 1 (by decide) rawFrame01Block1796 rawFrame01Block1796_adjacent_checked
theorem rawFrame01Block1796_size_checked : (rawFrame01Block1796.size==256)=true := by decide +kernel
theorem rawFrame01Block1796_boundary_checked : decide (rawFrame01Block1795[rawFrame01Block1795.size-1]!.singletonWord < rawFrame01Block1796[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame01Block1796_checked

theorem rawFrame01Block1797_adjacent_checked : adjacentBlockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) (familyProgram 1) rawFrame01Block1797=true := by decide +kernel
theorem rawFrame01Block1797_checked : blockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) rawFrame01Block1797=true := adjacent_block_sound 1 (by decide) rawFrame01Block1797 rawFrame01Block1797_adjacent_checked
theorem rawFrame01Block1797_size_checked : (rawFrame01Block1797.size==256)=true := by decide +kernel
theorem rawFrame01Block1797_boundary_checked : decide (rawFrame01Block1796[rawFrame01Block1796.size-1]!.singletonWord < rawFrame01Block1797[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame01Block1797_checked

theorem rawFrame01Block1798_adjacent_checked : adjacentBlockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) (familyProgram 1) rawFrame01Block1798=true := by decide +kernel
theorem rawFrame01Block1798_checked : blockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) rawFrame01Block1798=true := adjacent_block_sound 1 (by decide) rawFrame01Block1798 rawFrame01Block1798_adjacent_checked
theorem rawFrame01Block1798_size_checked : (rawFrame01Block1798.size==256)=true := by decide +kernel
theorem rawFrame01Block1798_boundary_checked : decide (rawFrame01Block1797[rawFrame01Block1797.size-1]!.singletonWord < rawFrame01Block1798[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame01Block1798_checked

theorem rawFrame01Block1799_adjacent_checked : adjacentBlockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) (familyProgram 1) rawFrame01Block1799=true := by decide +kernel
theorem rawFrame01Block1799_checked : blockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) rawFrame01Block1799=true := adjacent_block_sound 1 (by decide) rawFrame01Block1799 rawFrame01Block1799_adjacent_checked
theorem rawFrame01Block1799_size_checked : (rawFrame01Block1799.size==256)=true := by decide +kernel
theorem rawFrame01Block1799_boundary_checked : decide (rawFrame01Block1798[rawFrame01Block1798.size-1]!.singletonWord < rawFrame01Block1799[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame01Block1799_checked

theorem rawFrame01Block1800_adjacent_checked : adjacentBlockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) (familyProgram 1) rawFrame01Block1800=true := by decide +kernel
theorem rawFrame01Block1800_checked : blockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) rawFrame01Block1800=true := adjacent_block_sound 1 (by decide) rawFrame01Block1800 rawFrame01Block1800_adjacent_checked
theorem rawFrame01Block1800_size_checked : (rawFrame01Block1800.size==256)=true := by decide +kernel
theorem rawFrame01Block1800_boundary_checked : decide (rawFrame01Block1799[rawFrame01Block1799.size-1]!.singletonWord < rawFrame01Block1800[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame01Block1800_checked

theorem rawFrame01Block1801_adjacent_checked : adjacentBlockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) (familyProgram 1) rawFrame01Block1801=true := by decide +kernel
theorem rawFrame01Block1801_checked : blockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) rawFrame01Block1801=true := adjacent_block_sound 1 (by decide) rawFrame01Block1801 rawFrame01Block1801_adjacent_checked
theorem rawFrame01Block1801_size_checked : (rawFrame01Block1801.size==256)=true := by decide +kernel
theorem rawFrame01Block1801_boundary_checked : decide (rawFrame01Block1800[rawFrame01Block1800.size-1]!.singletonWord < rawFrame01Block1801[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame01Block1801_checked

theorem rawFrame01Block1802_adjacent_checked : adjacentBlockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) (familyProgram 1) rawFrame01Block1802=true := by decide +kernel
theorem rawFrame01Block1802_checked : blockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) rawFrame01Block1802=true := adjacent_block_sound 1 (by decide) rawFrame01Block1802 rawFrame01Block1802_adjacent_checked
theorem rawFrame01Block1802_size_checked : (rawFrame01Block1802.size==256)=true := by decide +kernel
theorem rawFrame01Block1802_boundary_checked : decide (rawFrame01Block1801[rawFrame01Block1801.size-1]!.singletonWord < rawFrame01Block1802[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame01Block1802_checked

theorem rawFrame01Block1803_adjacent_checked : adjacentBlockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) (familyProgram 1) rawFrame01Block1803=true := by decide +kernel
theorem rawFrame01Block1803_checked : blockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) rawFrame01Block1803=true := adjacent_block_sound 1 (by decide) rawFrame01Block1803 rawFrame01Block1803_adjacent_checked
theorem rawFrame01Block1803_size_checked : (rawFrame01Block1803.size==256)=true := by decide +kernel
theorem rawFrame01Block1803_boundary_checked : decide (rawFrame01Block1802[rawFrame01Block1802.size-1]!.singletonWord < rawFrame01Block1803[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame01Block1803_checked

theorem rawFrame01Block1804_adjacent_checked : adjacentBlockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) (familyProgram 1) rawFrame01Block1804=true := by decide +kernel
theorem rawFrame01Block1804_checked : blockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) rawFrame01Block1804=true := adjacent_block_sound 1 (by decide) rawFrame01Block1804 rawFrame01Block1804_adjacent_checked
theorem rawFrame01Block1804_size_checked : (rawFrame01Block1804.size==256)=true := by decide +kernel
theorem rawFrame01Block1804_boundary_checked : decide (rawFrame01Block1803[rawFrame01Block1803.size-1]!.singletonWord < rawFrame01Block1804[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame01Block1804_checked

theorem rawFrame01Block1805_adjacent_checked : adjacentBlockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) (familyProgram 1) rawFrame01Block1805=true := by decide +kernel
theorem rawFrame01Block1805_checked : blockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) rawFrame01Block1805=true := adjacent_block_sound 1 (by decide) rawFrame01Block1805 rawFrame01Block1805_adjacent_checked
theorem rawFrame01Block1805_size_checked : (rawFrame01Block1805.size==256)=true := by decide +kernel
theorem rawFrame01Block1805_boundary_checked : decide (rawFrame01Block1804[rawFrame01Block1804.size-1]!.singletonWord < rawFrame01Block1805[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame01Block1805_checked

theorem rawFrame01Block1806_adjacent_checked : adjacentBlockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) (familyProgram 1) rawFrame01Block1806=true := by decide +kernel
theorem rawFrame01Block1806_checked : blockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) rawFrame01Block1806=true := adjacent_block_sound 1 (by decide) rawFrame01Block1806 rawFrame01Block1806_adjacent_checked
theorem rawFrame01Block1806_size_checked : (rawFrame01Block1806.size==256)=true := by decide +kernel
theorem rawFrame01Block1806_boundary_checked : decide (rawFrame01Block1805[rawFrame01Block1805.size-1]!.singletonWord < rawFrame01Block1806[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame01Block1806_checked

theorem rawFrame01Block1807_adjacent_checked : adjacentBlockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) (familyProgram 1) rawFrame01Block1807=true := by decide +kernel
theorem rawFrame01Block1807_checked : blockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) rawFrame01Block1807=true := adjacent_block_sound 1 (by decide) rawFrame01Block1807 rawFrame01Block1807_adjacent_checked
theorem rawFrame01Block1807_size_checked : (rawFrame01Block1807.size==256)=true := by decide +kernel
theorem rawFrame01Block1807_boundary_checked : decide (rawFrame01Block1806[rawFrame01Block1806.size-1]!.singletonWord < rawFrame01Block1807[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame01Block1807_checked

theorem rawFrame01Block1808_adjacent_checked : adjacentBlockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) (familyProgram 1) rawFrame01Block1808=true := by decide +kernel
theorem rawFrame01Block1808_checked : blockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) rawFrame01Block1808=true := adjacent_block_sound 1 (by decide) rawFrame01Block1808 rawFrame01Block1808_adjacent_checked
theorem rawFrame01Block1808_size_checked : (rawFrame01Block1808.size==256)=true := by decide +kernel
theorem rawFrame01Block1808_boundary_checked : decide (rawFrame01Block1807[rawFrame01Block1807.size-1]!.singletonWord < rawFrame01Block1808[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame01Block1808_checked

theorem rawFrame01Block1809_adjacent_checked : adjacentBlockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) (familyProgram 1) rawFrame01Block1809=true := by decide +kernel
theorem rawFrame01Block1809_checked : blockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) rawFrame01Block1809=true := adjacent_block_sound 1 (by decide) rawFrame01Block1809 rawFrame01Block1809_adjacent_checked
theorem rawFrame01Block1809_size_checked : (rawFrame01Block1809.size==256)=true := by decide +kernel
theorem rawFrame01Block1809_boundary_checked : decide (rawFrame01Block1808[rawFrame01Block1808.size-1]!.singletonWord < rawFrame01Block1809[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame01Block1809_checked

theorem rawFrame01Block1810_adjacent_checked : adjacentBlockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) (familyProgram 1) rawFrame01Block1810=true := by decide +kernel
theorem rawFrame01Block1810_checked : blockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) rawFrame01Block1810=true := adjacent_block_sound 1 (by decide) rawFrame01Block1810 rawFrame01Block1810_adjacent_checked
theorem rawFrame01Block1810_size_checked : (rawFrame01Block1810.size==256)=true := by decide +kernel
theorem rawFrame01Block1810_boundary_checked : decide (rawFrame01Block1809[rawFrame01Block1809.size-1]!.singletonWord < rawFrame01Block1810[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame01Block1810_checked

theorem rawFrame01Block1811_adjacent_checked : adjacentBlockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) (familyProgram 1) rawFrame01Block1811=true := by decide +kernel
theorem rawFrame01Block1811_checked : blockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) rawFrame01Block1811=true := adjacent_block_sound 1 (by decide) rawFrame01Block1811 rawFrame01Block1811_adjacent_checked
theorem rawFrame01Block1811_size_checked : (rawFrame01Block1811.size==256)=true := by decide +kernel
theorem rawFrame01Block1811_boundary_checked : decide (rawFrame01Block1810[rawFrame01Block1810.size-1]!.singletonWord < rawFrame01Block1811[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame01Block1811_checked

theorem rawFrame01Block1812_adjacent_checked : adjacentBlockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) (familyProgram 1) rawFrame01Block1812=true := by decide +kernel
theorem rawFrame01Block1812_checked : blockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) rawFrame01Block1812=true := adjacent_block_sound 1 (by decide) rawFrame01Block1812 rawFrame01Block1812_adjacent_checked
theorem rawFrame01Block1812_size_checked : (rawFrame01Block1812.size==256)=true := by decide +kernel
theorem rawFrame01Block1812_boundary_checked : decide (rawFrame01Block1811[rawFrame01Block1811.size-1]!.singletonWord < rawFrame01Block1812[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame01Block1812_checked

theorem rawFrame01Block1813_adjacent_checked : adjacentBlockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) (familyProgram 1) rawFrame01Block1813=true := by decide +kernel
theorem rawFrame01Block1813_checked : blockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) rawFrame01Block1813=true := adjacent_block_sound 1 (by decide) rawFrame01Block1813 rawFrame01Block1813_adjacent_checked
theorem rawFrame01Block1813_size_checked : (rawFrame01Block1813.size==256)=true := by decide +kernel
theorem rawFrame01Block1813_boundary_checked : decide (rawFrame01Block1812[rawFrame01Block1812.size-1]!.singletonWord < rawFrame01Block1813[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame01Block1813_checked

theorem rawFrame01Block1814_adjacent_checked : adjacentBlockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) (familyProgram 1) rawFrame01Block1814=true := by decide +kernel
theorem rawFrame01Block1814_checked : blockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) rawFrame01Block1814=true := adjacent_block_sound 1 (by decide) rawFrame01Block1814 rawFrame01Block1814_adjacent_checked
theorem rawFrame01Block1814_size_checked : (rawFrame01Block1814.size==256)=true := by decide +kernel
theorem rawFrame01Block1814_boundary_checked : decide (rawFrame01Block1813[rawFrame01Block1813.size-1]!.singletonWord < rawFrame01Block1814[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame01Block1814_checked

theorem rawFrame01Block1815_adjacent_checked : adjacentBlockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) (familyProgram 1) rawFrame01Block1815=true := by decide +kernel
theorem rawFrame01Block1815_checked : blockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) rawFrame01Block1815=true := adjacent_block_sound 1 (by decide) rawFrame01Block1815 rawFrame01Block1815_adjacent_checked
theorem rawFrame01Block1815_size_checked : (rawFrame01Block1815.size==256)=true := by decide +kernel
theorem rawFrame01Block1815_boundary_checked : decide (rawFrame01Block1814[rawFrame01Block1814.size-1]!.singletonWord < rawFrame01Block1815[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame01Block1815_checked

theorem rawFrame01Block1816_adjacent_checked : adjacentBlockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) (familyProgram 1) rawFrame01Block1816=true := by decide +kernel
theorem rawFrame01Block1816_checked : blockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) rawFrame01Block1816=true := adjacent_block_sound 1 (by decide) rawFrame01Block1816 rawFrame01Block1816_adjacent_checked
theorem rawFrame01Block1816_size_checked : (rawFrame01Block1816.size==256)=true := by decide +kernel
theorem rawFrame01Block1816_boundary_checked : decide (rawFrame01Block1815[rawFrame01Block1815.size-1]!.singletonWord < rawFrame01Block1816[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame01Block1816_checked

theorem rawFrame01Block1817_adjacent_checked : adjacentBlockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) (familyProgram 1) rawFrame01Block1817=true := by decide +kernel
theorem rawFrame01Block1817_checked : blockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) rawFrame01Block1817=true := adjacent_block_sound 1 (by decide) rawFrame01Block1817 rawFrame01Block1817_adjacent_checked
theorem rawFrame01Block1817_size_checked : (rawFrame01Block1817.size==256)=true := by decide +kernel
theorem rawFrame01Block1817_boundary_checked : decide (rawFrame01Block1816[rawFrame01Block1816.size-1]!.singletonWord < rawFrame01Block1817[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame01Block1817_checked

theorem rawFrame01Block1818_adjacent_checked : adjacentBlockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) (familyProgram 1) rawFrame01Block1818=true := by decide +kernel
theorem rawFrame01Block1818_checked : blockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) rawFrame01Block1818=true := adjacent_block_sound 1 (by decide) rawFrame01Block1818 rawFrame01Block1818_adjacent_checked
theorem rawFrame01Block1818_size_checked : (rawFrame01Block1818.size==256)=true := by decide +kernel
theorem rawFrame01Block1818_boundary_checked : decide (rawFrame01Block1817[rawFrame01Block1817.size-1]!.singletonWord < rawFrame01Block1818[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame01Block1818_checked

theorem rawFrame01Block1819_adjacent_checked : adjacentBlockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) (familyProgram 1) rawFrame01Block1819=true := by decide +kernel
theorem rawFrame01Block1819_checked : blockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) rawFrame01Block1819=true := adjacent_block_sound 1 (by decide) rawFrame01Block1819 rawFrame01Block1819_adjacent_checked
theorem rawFrame01Block1819_size_checked : (rawFrame01Block1819.size==256)=true := by decide +kernel
theorem rawFrame01Block1819_boundary_checked : decide (rawFrame01Block1818[rawFrame01Block1818.size-1]!.singletonWord < rawFrame01Block1819[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame01Block1819_checked

theorem rawFrame01Block1820_adjacent_checked : adjacentBlockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) (familyProgram 1) rawFrame01Block1820=true := by decide +kernel
theorem rawFrame01Block1820_checked : blockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) rawFrame01Block1820=true := adjacent_block_sound 1 (by decide) rawFrame01Block1820 rawFrame01Block1820_adjacent_checked
theorem rawFrame01Block1820_size_checked : (rawFrame01Block1820.size==256)=true := by decide +kernel
theorem rawFrame01Block1820_boundary_checked : decide (rawFrame01Block1819[rawFrame01Block1819.size-1]!.singletonWord < rawFrame01Block1820[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame01Block1820_checked

theorem rawFrame01Block1821_adjacent_checked : adjacentBlockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) (familyProgram 1) rawFrame01Block1821=true := by decide +kernel
theorem rawFrame01Block1821_checked : blockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) rawFrame01Block1821=true := adjacent_block_sound 1 (by decide) rawFrame01Block1821 rawFrame01Block1821_adjacent_checked
theorem rawFrame01Block1821_size_checked : (rawFrame01Block1821.size==256)=true := by decide +kernel
theorem rawFrame01Block1821_boundary_checked : decide (rawFrame01Block1820[rawFrame01Block1820.size-1]!.singletonWord < rawFrame01Block1821[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame01Block1821_checked

theorem rawFrame01Block1822_adjacent_checked : adjacentBlockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) (familyProgram 1) rawFrame01Block1822=true := by decide +kernel
theorem rawFrame01Block1822_checked : blockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) rawFrame01Block1822=true := adjacent_block_sound 1 (by decide) rawFrame01Block1822 rawFrame01Block1822_adjacent_checked
theorem rawFrame01Block1822_size_checked : (rawFrame01Block1822.size==256)=true := by decide +kernel
theorem rawFrame01Block1822_boundary_checked : decide (rawFrame01Block1821[rawFrame01Block1821.size-1]!.singletonWord < rawFrame01Block1822[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame01Block1822_checked

theorem rawFrame01Block1823_adjacent_checked : adjacentBlockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) (familyProgram 1) rawFrame01Block1823=true := by decide +kernel
theorem rawFrame01Block1823_checked : blockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) rawFrame01Block1823=true := adjacent_block_sound 1 (by decide) rawFrame01Block1823 rawFrame01Block1823_adjacent_checked
theorem rawFrame01Block1823_size_checked : (rawFrame01Block1823.size==256)=true := by decide +kernel
theorem rawFrame01Block1823_boundary_checked : decide (rawFrame01Block1822[rawFrame01Block1822.size-1]!.singletonWord < rawFrame01Block1823[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame01Block1823_checked

end TanukiP62.RawSyndromeCover.CertificateData
