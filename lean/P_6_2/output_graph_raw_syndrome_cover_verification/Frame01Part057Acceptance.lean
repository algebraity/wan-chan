import P_6_2.output_graph_raw_syndrome_cover_verification.Frame01Part057
import P_6_2.output_graph_raw_syndrome_cover_verification.Frames
import P_6_2.output_graph_raw_syndrome_cover_verification.NormalizedTargets
import P_6_2.output_graph_raw_syndrome_cover_verification.Checks
import P_6_2.output_graph_raw_syndrome_cover_verification.AdjacentListEvaluation
import P_6_2.output_graph_raw_syndrome_cover_verification.Frame01Part056
namespace TanukiP62.RawSyndromeCover.CertificateData
open CoordinateSwapEvaluation
set_option maxHeartbeats 0
set_option maxRecDepth 100000

theorem rawFrame01Block1824_adjacent_checked : adjacentBlockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) (familyProgram 1) rawFrame01Block1824=true := by decide +kernel
theorem rawFrame01Block1824_checked : blockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) rawFrame01Block1824=true := adjacent_block_sound 1 (by decide) rawFrame01Block1824 rawFrame01Block1824_adjacent_checked
theorem rawFrame01Block1824_size_checked : (rawFrame01Block1824.size==256)=true := by decide +kernel
theorem rawFrame01Block1824_boundary_checked : decide (rawFrame01Block1823[rawFrame01Block1823.size-1]!.singletonWord < rawFrame01Block1824[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame01Block1824_checked

theorem rawFrame01Block1825_adjacent_checked : adjacentBlockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) (familyProgram 1) rawFrame01Block1825=true := by decide +kernel
theorem rawFrame01Block1825_checked : blockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) rawFrame01Block1825=true := adjacent_block_sound 1 (by decide) rawFrame01Block1825 rawFrame01Block1825_adjacent_checked
theorem rawFrame01Block1825_size_checked : (rawFrame01Block1825.size==256)=true := by decide +kernel
theorem rawFrame01Block1825_boundary_checked : decide (rawFrame01Block1824[rawFrame01Block1824.size-1]!.singletonWord < rawFrame01Block1825[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame01Block1825_checked

theorem rawFrame01Block1826_adjacent_checked : adjacentBlockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) (familyProgram 1) rawFrame01Block1826=true := by decide +kernel
theorem rawFrame01Block1826_checked : blockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) rawFrame01Block1826=true := adjacent_block_sound 1 (by decide) rawFrame01Block1826 rawFrame01Block1826_adjacent_checked
theorem rawFrame01Block1826_size_checked : (rawFrame01Block1826.size==256)=true := by decide +kernel
theorem rawFrame01Block1826_boundary_checked : decide (rawFrame01Block1825[rawFrame01Block1825.size-1]!.singletonWord < rawFrame01Block1826[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame01Block1826_checked

theorem rawFrame01Block1827_adjacent_checked : adjacentBlockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) (familyProgram 1) rawFrame01Block1827=true := by decide +kernel
theorem rawFrame01Block1827_checked : blockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) rawFrame01Block1827=true := adjacent_block_sound 1 (by decide) rawFrame01Block1827 rawFrame01Block1827_adjacent_checked
theorem rawFrame01Block1827_size_checked : (rawFrame01Block1827.size==256)=true := by decide +kernel
theorem rawFrame01Block1827_boundary_checked : decide (rawFrame01Block1826[rawFrame01Block1826.size-1]!.singletonWord < rawFrame01Block1827[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame01Block1827_checked

theorem rawFrame01Block1828_adjacent_checked : adjacentBlockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) (familyProgram 1) rawFrame01Block1828=true := by decide +kernel
theorem rawFrame01Block1828_checked : blockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) rawFrame01Block1828=true := adjacent_block_sound 1 (by decide) rawFrame01Block1828 rawFrame01Block1828_adjacent_checked
theorem rawFrame01Block1828_size_checked : (rawFrame01Block1828.size==256)=true := by decide +kernel
theorem rawFrame01Block1828_boundary_checked : decide (rawFrame01Block1827[rawFrame01Block1827.size-1]!.singletonWord < rawFrame01Block1828[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame01Block1828_checked

theorem rawFrame01Block1829_adjacent_checked : adjacentBlockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) (familyProgram 1) rawFrame01Block1829=true := by decide +kernel
theorem rawFrame01Block1829_checked : blockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) rawFrame01Block1829=true := adjacent_block_sound 1 (by decide) rawFrame01Block1829 rawFrame01Block1829_adjacent_checked
theorem rawFrame01Block1829_size_checked : (rawFrame01Block1829.size==256)=true := by decide +kernel
theorem rawFrame01Block1829_boundary_checked : decide (rawFrame01Block1828[rawFrame01Block1828.size-1]!.singletonWord < rawFrame01Block1829[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame01Block1829_checked

theorem rawFrame01Block1830_adjacent_checked : adjacentBlockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) (familyProgram 1) rawFrame01Block1830=true := by decide +kernel
theorem rawFrame01Block1830_checked : blockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) rawFrame01Block1830=true := adjacent_block_sound 1 (by decide) rawFrame01Block1830 rawFrame01Block1830_adjacent_checked
theorem rawFrame01Block1830_size_checked : (rawFrame01Block1830.size==256)=true := by decide +kernel
theorem rawFrame01Block1830_boundary_checked : decide (rawFrame01Block1829[rawFrame01Block1829.size-1]!.singletonWord < rawFrame01Block1830[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame01Block1830_checked

theorem rawFrame01Block1831_adjacent_checked : adjacentBlockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) (familyProgram 1) rawFrame01Block1831=true := by decide +kernel
theorem rawFrame01Block1831_checked : blockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) rawFrame01Block1831=true := adjacent_block_sound 1 (by decide) rawFrame01Block1831 rawFrame01Block1831_adjacent_checked
theorem rawFrame01Block1831_size_checked : (rawFrame01Block1831.size==256)=true := by decide +kernel
theorem rawFrame01Block1831_boundary_checked : decide (rawFrame01Block1830[rawFrame01Block1830.size-1]!.singletonWord < rawFrame01Block1831[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame01Block1831_checked

theorem rawFrame01Block1832_adjacent_checked : adjacentBlockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) (familyProgram 1) rawFrame01Block1832=true := by decide +kernel
theorem rawFrame01Block1832_checked : blockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) rawFrame01Block1832=true := adjacent_block_sound 1 (by decide) rawFrame01Block1832 rawFrame01Block1832_adjacent_checked
theorem rawFrame01Block1832_size_checked : (rawFrame01Block1832.size==256)=true := by decide +kernel
theorem rawFrame01Block1832_boundary_checked : decide (rawFrame01Block1831[rawFrame01Block1831.size-1]!.singletonWord < rawFrame01Block1832[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame01Block1832_checked

theorem rawFrame01Block1833_adjacent_checked : adjacentBlockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) (familyProgram 1) rawFrame01Block1833=true := by decide +kernel
theorem rawFrame01Block1833_checked : blockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) rawFrame01Block1833=true := adjacent_block_sound 1 (by decide) rawFrame01Block1833 rawFrame01Block1833_adjacent_checked
theorem rawFrame01Block1833_size_checked : (rawFrame01Block1833.size==256)=true := by decide +kernel
theorem rawFrame01Block1833_boundary_checked : decide (rawFrame01Block1832[rawFrame01Block1832.size-1]!.singletonWord < rawFrame01Block1833[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame01Block1833_checked

theorem rawFrame01Block1834_adjacent_checked : adjacentBlockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) (familyProgram 1) rawFrame01Block1834=true := by decide +kernel
theorem rawFrame01Block1834_checked : blockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) rawFrame01Block1834=true := adjacent_block_sound 1 (by decide) rawFrame01Block1834 rawFrame01Block1834_adjacent_checked
theorem rawFrame01Block1834_size_checked : (rawFrame01Block1834.size==256)=true := by decide +kernel
theorem rawFrame01Block1834_boundary_checked : decide (rawFrame01Block1833[rawFrame01Block1833.size-1]!.singletonWord < rawFrame01Block1834[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame01Block1834_checked

theorem rawFrame01Block1835_adjacent_checked : adjacentBlockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) (familyProgram 1) rawFrame01Block1835=true := by decide +kernel
theorem rawFrame01Block1835_checked : blockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) rawFrame01Block1835=true := adjacent_block_sound 1 (by decide) rawFrame01Block1835 rawFrame01Block1835_adjacent_checked
theorem rawFrame01Block1835_size_checked : (rawFrame01Block1835.size==256)=true := by decide +kernel
theorem rawFrame01Block1835_boundary_checked : decide (rawFrame01Block1834[rawFrame01Block1834.size-1]!.singletonWord < rawFrame01Block1835[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame01Block1835_checked

theorem rawFrame01Block1836_adjacent_checked : adjacentBlockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) (familyProgram 1) rawFrame01Block1836=true := by decide +kernel
theorem rawFrame01Block1836_checked : blockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) rawFrame01Block1836=true := adjacent_block_sound 1 (by decide) rawFrame01Block1836 rawFrame01Block1836_adjacent_checked
theorem rawFrame01Block1836_size_checked : (rawFrame01Block1836.size==256)=true := by decide +kernel
theorem rawFrame01Block1836_boundary_checked : decide (rawFrame01Block1835[rawFrame01Block1835.size-1]!.singletonWord < rawFrame01Block1836[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame01Block1836_checked

theorem rawFrame01Block1837_adjacent_checked : adjacentBlockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) (familyProgram 1) rawFrame01Block1837=true := by decide +kernel
theorem rawFrame01Block1837_checked : blockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) rawFrame01Block1837=true := adjacent_block_sound 1 (by decide) rawFrame01Block1837 rawFrame01Block1837_adjacent_checked
theorem rawFrame01Block1837_size_checked : (rawFrame01Block1837.size==256)=true := by decide +kernel
theorem rawFrame01Block1837_boundary_checked : decide (rawFrame01Block1836[rawFrame01Block1836.size-1]!.singletonWord < rawFrame01Block1837[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame01Block1837_checked

theorem rawFrame01Block1838_adjacent_checked : adjacentBlockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) (familyProgram 1) rawFrame01Block1838=true := by decide +kernel
theorem rawFrame01Block1838_checked : blockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) rawFrame01Block1838=true := adjacent_block_sound 1 (by decide) rawFrame01Block1838 rawFrame01Block1838_adjacent_checked
theorem rawFrame01Block1838_size_checked : (rawFrame01Block1838.size==256)=true := by decide +kernel
theorem rawFrame01Block1838_boundary_checked : decide (rawFrame01Block1837[rawFrame01Block1837.size-1]!.singletonWord < rawFrame01Block1838[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame01Block1838_checked

theorem rawFrame01Block1839_adjacent_checked : adjacentBlockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) (familyProgram 1) rawFrame01Block1839=true := by decide +kernel
theorem rawFrame01Block1839_checked : blockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) rawFrame01Block1839=true := adjacent_block_sound 1 (by decide) rawFrame01Block1839 rawFrame01Block1839_adjacent_checked
theorem rawFrame01Block1839_size_checked : (rawFrame01Block1839.size==256)=true := by decide +kernel
theorem rawFrame01Block1839_boundary_checked : decide (rawFrame01Block1838[rawFrame01Block1838.size-1]!.singletonWord < rawFrame01Block1839[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame01Block1839_checked

theorem rawFrame01Block1840_adjacent_checked : adjacentBlockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) (familyProgram 1) rawFrame01Block1840=true := by decide +kernel
theorem rawFrame01Block1840_checked : blockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) rawFrame01Block1840=true := adjacent_block_sound 1 (by decide) rawFrame01Block1840 rawFrame01Block1840_adjacent_checked
theorem rawFrame01Block1840_size_checked : (rawFrame01Block1840.size==256)=true := by decide +kernel
theorem rawFrame01Block1840_boundary_checked : decide (rawFrame01Block1839[rawFrame01Block1839.size-1]!.singletonWord < rawFrame01Block1840[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame01Block1840_checked

theorem rawFrame01Block1841_adjacent_checked : adjacentBlockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) (familyProgram 1) rawFrame01Block1841=true := by decide +kernel
theorem rawFrame01Block1841_checked : blockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) rawFrame01Block1841=true := adjacent_block_sound 1 (by decide) rawFrame01Block1841 rawFrame01Block1841_adjacent_checked
theorem rawFrame01Block1841_size_checked : (rawFrame01Block1841.size==256)=true := by decide +kernel
theorem rawFrame01Block1841_boundary_checked : decide (rawFrame01Block1840[rawFrame01Block1840.size-1]!.singletonWord < rawFrame01Block1841[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame01Block1841_checked

theorem rawFrame01Block1842_adjacent_checked : adjacentBlockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) (familyProgram 1) rawFrame01Block1842=true := by decide +kernel
theorem rawFrame01Block1842_checked : blockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) rawFrame01Block1842=true := adjacent_block_sound 1 (by decide) rawFrame01Block1842 rawFrame01Block1842_adjacent_checked
theorem rawFrame01Block1842_size_checked : (rawFrame01Block1842.size==256)=true := by decide +kernel
theorem rawFrame01Block1842_boundary_checked : decide (rawFrame01Block1841[rawFrame01Block1841.size-1]!.singletonWord < rawFrame01Block1842[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame01Block1842_checked

theorem rawFrame01Block1843_adjacent_checked : adjacentBlockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) (familyProgram 1) rawFrame01Block1843=true := by decide +kernel
theorem rawFrame01Block1843_checked : blockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) rawFrame01Block1843=true := adjacent_block_sound 1 (by decide) rawFrame01Block1843 rawFrame01Block1843_adjacent_checked
theorem rawFrame01Block1843_size_checked : (rawFrame01Block1843.size==256)=true := by decide +kernel
theorem rawFrame01Block1843_boundary_checked : decide (rawFrame01Block1842[rawFrame01Block1842.size-1]!.singletonWord < rawFrame01Block1843[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame01Block1843_checked

theorem rawFrame01Block1844_adjacent_checked : adjacentBlockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) (familyProgram 1) rawFrame01Block1844=true := by decide +kernel
theorem rawFrame01Block1844_checked : blockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) rawFrame01Block1844=true := adjacent_block_sound 1 (by decide) rawFrame01Block1844 rawFrame01Block1844_adjacent_checked
theorem rawFrame01Block1844_size_checked : (rawFrame01Block1844.size==256)=true := by decide +kernel
theorem rawFrame01Block1844_boundary_checked : decide (rawFrame01Block1843[rawFrame01Block1843.size-1]!.singletonWord < rawFrame01Block1844[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame01Block1844_checked

theorem rawFrame01Block1845_adjacent_checked : adjacentBlockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) (familyProgram 1) rawFrame01Block1845=true := by decide +kernel
theorem rawFrame01Block1845_checked : blockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) rawFrame01Block1845=true := adjacent_block_sound 1 (by decide) rawFrame01Block1845 rawFrame01Block1845_adjacent_checked
theorem rawFrame01Block1845_size_checked : (rawFrame01Block1845.size==256)=true := by decide +kernel
theorem rawFrame01Block1845_boundary_checked : decide (rawFrame01Block1844[rawFrame01Block1844.size-1]!.singletonWord < rawFrame01Block1845[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame01Block1845_checked

theorem rawFrame01Block1846_adjacent_checked : adjacentBlockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) (familyProgram 1) rawFrame01Block1846=true := by decide +kernel
theorem rawFrame01Block1846_checked : blockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) rawFrame01Block1846=true := adjacent_block_sound 1 (by decide) rawFrame01Block1846 rawFrame01Block1846_adjacent_checked
theorem rawFrame01Block1846_size_checked : (rawFrame01Block1846.size==256)=true := by decide +kernel
theorem rawFrame01Block1846_boundary_checked : decide (rawFrame01Block1845[rawFrame01Block1845.size-1]!.singletonWord < rawFrame01Block1846[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame01Block1846_checked

theorem rawFrame01Block1847_adjacent_checked : adjacentBlockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) (familyProgram 1) rawFrame01Block1847=true := by decide +kernel
theorem rawFrame01Block1847_checked : blockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) rawFrame01Block1847=true := adjacent_block_sound 1 (by decide) rawFrame01Block1847 rawFrame01Block1847_adjacent_checked
theorem rawFrame01Block1847_size_checked : (rawFrame01Block1847.size==256)=true := by decide +kernel
theorem rawFrame01Block1847_boundary_checked : decide (rawFrame01Block1846[rawFrame01Block1846.size-1]!.singletonWord < rawFrame01Block1847[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame01Block1847_checked

theorem rawFrame01Block1848_adjacent_checked : adjacentBlockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) (familyProgram 1) rawFrame01Block1848=true := by decide +kernel
theorem rawFrame01Block1848_checked : blockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) rawFrame01Block1848=true := adjacent_block_sound 1 (by decide) rawFrame01Block1848 rawFrame01Block1848_adjacent_checked
theorem rawFrame01Block1848_size_checked : (rawFrame01Block1848.size==256)=true := by decide +kernel
theorem rawFrame01Block1848_boundary_checked : decide (rawFrame01Block1847[rawFrame01Block1847.size-1]!.singletonWord < rawFrame01Block1848[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame01Block1848_checked

theorem rawFrame01Block1849_adjacent_checked : adjacentBlockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) (familyProgram 1) rawFrame01Block1849=true := by decide +kernel
theorem rawFrame01Block1849_checked : blockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) rawFrame01Block1849=true := adjacent_block_sound 1 (by decide) rawFrame01Block1849 rawFrame01Block1849_adjacent_checked
theorem rawFrame01Block1849_size_checked : (rawFrame01Block1849.size==256)=true := by decide +kernel
theorem rawFrame01Block1849_boundary_checked : decide (rawFrame01Block1848[rawFrame01Block1848.size-1]!.singletonWord < rawFrame01Block1849[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame01Block1849_checked

theorem rawFrame01Block1850_adjacent_checked : adjacentBlockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) (familyProgram 1) rawFrame01Block1850=true := by decide +kernel
theorem rawFrame01Block1850_checked : blockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) rawFrame01Block1850=true := adjacent_block_sound 1 (by decide) rawFrame01Block1850 rawFrame01Block1850_adjacent_checked
theorem rawFrame01Block1850_size_checked : (rawFrame01Block1850.size==256)=true := by decide +kernel
theorem rawFrame01Block1850_boundary_checked : decide (rawFrame01Block1849[rawFrame01Block1849.size-1]!.singletonWord < rawFrame01Block1850[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame01Block1850_checked

theorem rawFrame01Block1851_adjacent_checked : adjacentBlockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) (familyProgram 1) rawFrame01Block1851=true := by decide +kernel
theorem rawFrame01Block1851_checked : blockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) rawFrame01Block1851=true := adjacent_block_sound 1 (by decide) rawFrame01Block1851 rawFrame01Block1851_adjacent_checked
theorem rawFrame01Block1851_size_checked : (rawFrame01Block1851.size==256)=true := by decide +kernel
theorem rawFrame01Block1851_boundary_checked : decide (rawFrame01Block1850[rawFrame01Block1850.size-1]!.singletonWord < rawFrame01Block1851[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame01Block1851_checked

theorem rawFrame01Block1852_adjacent_checked : adjacentBlockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) (familyProgram 1) rawFrame01Block1852=true := by decide +kernel
theorem rawFrame01Block1852_checked : blockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) rawFrame01Block1852=true := adjacent_block_sound 1 (by decide) rawFrame01Block1852 rawFrame01Block1852_adjacent_checked
theorem rawFrame01Block1852_size_checked : (rawFrame01Block1852.size==256)=true := by decide +kernel
theorem rawFrame01Block1852_boundary_checked : decide (rawFrame01Block1851[rawFrame01Block1851.size-1]!.singletonWord < rawFrame01Block1852[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame01Block1852_checked

theorem rawFrame01Block1853_adjacent_checked : adjacentBlockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) (familyProgram 1) rawFrame01Block1853=true := by decide +kernel
theorem rawFrame01Block1853_checked : blockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) rawFrame01Block1853=true := adjacent_block_sound 1 (by decide) rawFrame01Block1853 rawFrame01Block1853_adjacent_checked
theorem rawFrame01Block1853_size_checked : (rawFrame01Block1853.size==256)=true := by decide +kernel
theorem rawFrame01Block1853_boundary_checked : decide (rawFrame01Block1852[rawFrame01Block1852.size-1]!.singletonWord < rawFrame01Block1853[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame01Block1853_checked

theorem rawFrame01Block1854_adjacent_checked : adjacentBlockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) (familyProgram 1) rawFrame01Block1854=true := by decide +kernel
theorem rawFrame01Block1854_checked : blockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) rawFrame01Block1854=true := adjacent_block_sound 1 (by decide) rawFrame01Block1854 rawFrame01Block1854_adjacent_checked
theorem rawFrame01Block1854_size_checked : (rawFrame01Block1854.size==256)=true := by decide +kernel
theorem rawFrame01Block1854_boundary_checked : decide (rawFrame01Block1853[rawFrame01Block1853.size-1]!.singletonWord < rawFrame01Block1854[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame01Block1854_checked

theorem rawFrame01Block1855_adjacent_checked : adjacentBlockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) (familyProgram 1) rawFrame01Block1855=true := by decide +kernel
theorem rawFrame01Block1855_checked : blockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) rawFrame01Block1855=true := adjacent_block_sound 1 (by decide) rawFrame01Block1855 rawFrame01Block1855_adjacent_checked
theorem rawFrame01Block1855_size_checked : (rawFrame01Block1855.size==256)=true := by decide +kernel
theorem rawFrame01Block1855_boundary_checked : decide (rawFrame01Block1854[rawFrame01Block1854.size-1]!.singletonWord < rawFrame01Block1855[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame01Block1855_checked

end TanukiP62.RawSyndromeCover.CertificateData
