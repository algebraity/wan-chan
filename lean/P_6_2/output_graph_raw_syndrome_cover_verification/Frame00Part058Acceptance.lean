import P_6_2.output_graph_raw_syndrome_cover_verification.Frame00Part058
import P_6_2.output_graph_raw_syndrome_cover_verification.Frames
import P_6_2.output_graph_raw_syndrome_cover_verification.NormalizedTargets
import P_6_2.output_graph_raw_syndrome_cover_verification.Checks
import P_6_2.output_graph_raw_syndrome_cover_verification.AdjacentListEvaluation
import P_6_2.output_graph_raw_syndrome_cover_verification.Frame00Part057
namespace TanukiP62.RawSyndromeCover.CertificateData
open CoordinateSwapEvaluation
set_option maxHeartbeats 0
set_option maxRecDepth 100000

theorem rawFrame00Block1856_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block1856=true := by decide +kernel
theorem rawFrame00Block1856_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block1856=true := adjacent_block_sound 0 (by decide) rawFrame00Block1856 rawFrame00Block1856_adjacent_checked
theorem rawFrame00Block1856_size_checked : (rawFrame00Block1856.size==256)=true := by decide +kernel
theorem rawFrame00Block1856_boundary_checked : decide (rawFrame00Block1855[rawFrame00Block1855.size-1]!.singletonWord < rawFrame00Block1856[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block1856_checked

theorem rawFrame00Block1857_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block1857=true := by decide +kernel
theorem rawFrame00Block1857_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block1857=true := adjacent_block_sound 0 (by decide) rawFrame00Block1857 rawFrame00Block1857_adjacent_checked
theorem rawFrame00Block1857_size_checked : (rawFrame00Block1857.size==256)=true := by decide +kernel
theorem rawFrame00Block1857_boundary_checked : decide (rawFrame00Block1856[rawFrame00Block1856.size-1]!.singletonWord < rawFrame00Block1857[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block1857_checked

theorem rawFrame00Block1858_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block1858=true := by decide +kernel
theorem rawFrame00Block1858_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block1858=true := adjacent_block_sound 0 (by decide) rawFrame00Block1858 rawFrame00Block1858_adjacent_checked
theorem rawFrame00Block1858_size_checked : (rawFrame00Block1858.size==256)=true := by decide +kernel
theorem rawFrame00Block1858_boundary_checked : decide (rawFrame00Block1857[rawFrame00Block1857.size-1]!.singletonWord < rawFrame00Block1858[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block1858_checked

theorem rawFrame00Block1859_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block1859=true := by decide +kernel
theorem rawFrame00Block1859_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block1859=true := adjacent_block_sound 0 (by decide) rawFrame00Block1859 rawFrame00Block1859_adjacent_checked
theorem rawFrame00Block1859_size_checked : (rawFrame00Block1859.size==256)=true := by decide +kernel
theorem rawFrame00Block1859_boundary_checked : decide (rawFrame00Block1858[rawFrame00Block1858.size-1]!.singletonWord < rawFrame00Block1859[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block1859_checked

theorem rawFrame00Block1860_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block1860=true := by decide +kernel
theorem rawFrame00Block1860_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block1860=true := adjacent_block_sound 0 (by decide) rawFrame00Block1860 rawFrame00Block1860_adjacent_checked
theorem rawFrame00Block1860_size_checked : (rawFrame00Block1860.size==256)=true := by decide +kernel
theorem rawFrame00Block1860_boundary_checked : decide (rawFrame00Block1859[rawFrame00Block1859.size-1]!.singletonWord < rawFrame00Block1860[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block1860_checked

theorem rawFrame00Block1861_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block1861=true := by decide +kernel
theorem rawFrame00Block1861_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block1861=true := adjacent_block_sound 0 (by decide) rawFrame00Block1861 rawFrame00Block1861_adjacent_checked
theorem rawFrame00Block1861_size_checked : (rawFrame00Block1861.size==256)=true := by decide +kernel
theorem rawFrame00Block1861_boundary_checked : decide (rawFrame00Block1860[rawFrame00Block1860.size-1]!.singletonWord < rawFrame00Block1861[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block1861_checked

theorem rawFrame00Block1862_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block1862=true := by decide +kernel
theorem rawFrame00Block1862_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block1862=true := adjacent_block_sound 0 (by decide) rawFrame00Block1862 rawFrame00Block1862_adjacent_checked
theorem rawFrame00Block1862_size_checked : (rawFrame00Block1862.size==256)=true := by decide +kernel
theorem rawFrame00Block1862_boundary_checked : decide (rawFrame00Block1861[rawFrame00Block1861.size-1]!.singletonWord < rawFrame00Block1862[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block1862_checked

theorem rawFrame00Block1863_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block1863=true := by decide +kernel
theorem rawFrame00Block1863_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block1863=true := adjacent_block_sound 0 (by decide) rawFrame00Block1863 rawFrame00Block1863_adjacent_checked
theorem rawFrame00Block1863_size_checked : (rawFrame00Block1863.size==256)=true := by decide +kernel
theorem rawFrame00Block1863_boundary_checked : decide (rawFrame00Block1862[rawFrame00Block1862.size-1]!.singletonWord < rawFrame00Block1863[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block1863_checked

theorem rawFrame00Block1864_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block1864=true := by decide +kernel
theorem rawFrame00Block1864_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block1864=true := adjacent_block_sound 0 (by decide) rawFrame00Block1864 rawFrame00Block1864_adjacent_checked
theorem rawFrame00Block1864_size_checked : (rawFrame00Block1864.size==256)=true := by decide +kernel
theorem rawFrame00Block1864_boundary_checked : decide (rawFrame00Block1863[rawFrame00Block1863.size-1]!.singletonWord < rawFrame00Block1864[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block1864_checked

theorem rawFrame00Block1865_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block1865=true := by decide +kernel
theorem rawFrame00Block1865_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block1865=true := adjacent_block_sound 0 (by decide) rawFrame00Block1865 rawFrame00Block1865_adjacent_checked
theorem rawFrame00Block1865_size_checked : (rawFrame00Block1865.size==256)=true := by decide +kernel
theorem rawFrame00Block1865_boundary_checked : decide (rawFrame00Block1864[rawFrame00Block1864.size-1]!.singletonWord < rawFrame00Block1865[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block1865_checked

theorem rawFrame00Block1866_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block1866=true := by decide +kernel
theorem rawFrame00Block1866_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block1866=true := adjacent_block_sound 0 (by decide) rawFrame00Block1866 rawFrame00Block1866_adjacent_checked
theorem rawFrame00Block1866_size_checked : (rawFrame00Block1866.size==256)=true := by decide +kernel
theorem rawFrame00Block1866_boundary_checked : decide (rawFrame00Block1865[rawFrame00Block1865.size-1]!.singletonWord < rawFrame00Block1866[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block1866_checked

theorem rawFrame00Block1867_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block1867=true := by decide +kernel
theorem rawFrame00Block1867_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block1867=true := adjacent_block_sound 0 (by decide) rawFrame00Block1867 rawFrame00Block1867_adjacent_checked
theorem rawFrame00Block1867_size_checked : (rawFrame00Block1867.size==256)=true := by decide +kernel
theorem rawFrame00Block1867_boundary_checked : decide (rawFrame00Block1866[rawFrame00Block1866.size-1]!.singletonWord < rawFrame00Block1867[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block1867_checked

theorem rawFrame00Block1868_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block1868=true := by decide +kernel
theorem rawFrame00Block1868_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block1868=true := adjacent_block_sound 0 (by decide) rawFrame00Block1868 rawFrame00Block1868_adjacent_checked
theorem rawFrame00Block1868_size_checked : (rawFrame00Block1868.size==256)=true := by decide +kernel
theorem rawFrame00Block1868_boundary_checked : decide (rawFrame00Block1867[rawFrame00Block1867.size-1]!.singletonWord < rawFrame00Block1868[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block1868_checked

theorem rawFrame00Block1869_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block1869=true := by decide +kernel
theorem rawFrame00Block1869_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block1869=true := adjacent_block_sound 0 (by decide) rawFrame00Block1869 rawFrame00Block1869_adjacent_checked
theorem rawFrame00Block1869_size_checked : (rawFrame00Block1869.size==256)=true := by decide +kernel
theorem rawFrame00Block1869_boundary_checked : decide (rawFrame00Block1868[rawFrame00Block1868.size-1]!.singletonWord < rawFrame00Block1869[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block1869_checked

theorem rawFrame00Block1870_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block1870=true := by decide +kernel
theorem rawFrame00Block1870_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block1870=true := adjacent_block_sound 0 (by decide) rawFrame00Block1870 rawFrame00Block1870_adjacent_checked
theorem rawFrame00Block1870_size_checked : (rawFrame00Block1870.size==256)=true := by decide +kernel
theorem rawFrame00Block1870_boundary_checked : decide (rawFrame00Block1869[rawFrame00Block1869.size-1]!.singletonWord < rawFrame00Block1870[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block1870_checked

theorem rawFrame00Block1871_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block1871=true := by decide +kernel
theorem rawFrame00Block1871_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block1871=true := adjacent_block_sound 0 (by decide) rawFrame00Block1871 rawFrame00Block1871_adjacent_checked
theorem rawFrame00Block1871_size_checked : (rawFrame00Block1871.size==256)=true := by decide +kernel
theorem rawFrame00Block1871_boundary_checked : decide (rawFrame00Block1870[rawFrame00Block1870.size-1]!.singletonWord < rawFrame00Block1871[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block1871_checked

theorem rawFrame00Block1872_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block1872=true := by decide +kernel
theorem rawFrame00Block1872_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block1872=true := adjacent_block_sound 0 (by decide) rawFrame00Block1872 rawFrame00Block1872_adjacent_checked
theorem rawFrame00Block1872_size_checked : (rawFrame00Block1872.size==256)=true := by decide +kernel
theorem rawFrame00Block1872_boundary_checked : decide (rawFrame00Block1871[rawFrame00Block1871.size-1]!.singletonWord < rawFrame00Block1872[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block1872_checked

theorem rawFrame00Block1873_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block1873=true := by decide +kernel
theorem rawFrame00Block1873_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block1873=true := adjacent_block_sound 0 (by decide) rawFrame00Block1873 rawFrame00Block1873_adjacent_checked
theorem rawFrame00Block1873_size_checked : (rawFrame00Block1873.size==256)=true := by decide +kernel
theorem rawFrame00Block1873_boundary_checked : decide (rawFrame00Block1872[rawFrame00Block1872.size-1]!.singletonWord < rawFrame00Block1873[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block1873_checked

theorem rawFrame00Block1874_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block1874=true := by decide +kernel
theorem rawFrame00Block1874_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block1874=true := adjacent_block_sound 0 (by decide) rawFrame00Block1874 rawFrame00Block1874_adjacent_checked
theorem rawFrame00Block1874_size_checked : (rawFrame00Block1874.size==256)=true := by decide +kernel
theorem rawFrame00Block1874_boundary_checked : decide (rawFrame00Block1873[rawFrame00Block1873.size-1]!.singletonWord < rawFrame00Block1874[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block1874_checked

theorem rawFrame00Block1875_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block1875=true := by decide +kernel
theorem rawFrame00Block1875_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block1875=true := adjacent_block_sound 0 (by decide) rawFrame00Block1875 rawFrame00Block1875_adjacent_checked
theorem rawFrame00Block1875_size_checked : (rawFrame00Block1875.size==256)=true := by decide +kernel
theorem rawFrame00Block1875_boundary_checked : decide (rawFrame00Block1874[rawFrame00Block1874.size-1]!.singletonWord < rawFrame00Block1875[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block1875_checked

theorem rawFrame00Block1876_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block1876=true := by decide +kernel
theorem rawFrame00Block1876_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block1876=true := adjacent_block_sound 0 (by decide) rawFrame00Block1876 rawFrame00Block1876_adjacent_checked
theorem rawFrame00Block1876_size_checked : (rawFrame00Block1876.size==256)=true := by decide +kernel
theorem rawFrame00Block1876_boundary_checked : decide (rawFrame00Block1875[rawFrame00Block1875.size-1]!.singletonWord < rawFrame00Block1876[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block1876_checked

theorem rawFrame00Block1877_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block1877=true := by decide +kernel
theorem rawFrame00Block1877_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block1877=true := adjacent_block_sound 0 (by decide) rawFrame00Block1877 rawFrame00Block1877_adjacent_checked
theorem rawFrame00Block1877_size_checked : (rawFrame00Block1877.size==256)=true := by decide +kernel
theorem rawFrame00Block1877_boundary_checked : decide (rawFrame00Block1876[rawFrame00Block1876.size-1]!.singletonWord < rawFrame00Block1877[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block1877_checked

theorem rawFrame00Block1878_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block1878=true := by decide +kernel
theorem rawFrame00Block1878_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block1878=true := adjacent_block_sound 0 (by decide) rawFrame00Block1878 rawFrame00Block1878_adjacent_checked
theorem rawFrame00Block1878_size_checked : (rawFrame00Block1878.size==256)=true := by decide +kernel
theorem rawFrame00Block1878_boundary_checked : decide (rawFrame00Block1877[rawFrame00Block1877.size-1]!.singletonWord < rawFrame00Block1878[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block1878_checked

theorem rawFrame00Block1879_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block1879=true := by decide +kernel
theorem rawFrame00Block1879_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block1879=true := adjacent_block_sound 0 (by decide) rawFrame00Block1879 rawFrame00Block1879_adjacent_checked
theorem rawFrame00Block1879_size_checked : (rawFrame00Block1879.size==256)=true := by decide +kernel
theorem rawFrame00Block1879_boundary_checked : decide (rawFrame00Block1878[rawFrame00Block1878.size-1]!.singletonWord < rawFrame00Block1879[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block1879_checked

theorem rawFrame00Block1880_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block1880=true := by decide +kernel
theorem rawFrame00Block1880_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block1880=true := adjacent_block_sound 0 (by decide) rawFrame00Block1880 rawFrame00Block1880_adjacent_checked
theorem rawFrame00Block1880_size_checked : (rawFrame00Block1880.size==256)=true := by decide +kernel
theorem rawFrame00Block1880_boundary_checked : decide (rawFrame00Block1879[rawFrame00Block1879.size-1]!.singletonWord < rawFrame00Block1880[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block1880_checked

theorem rawFrame00Block1881_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block1881=true := by decide +kernel
theorem rawFrame00Block1881_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block1881=true := adjacent_block_sound 0 (by decide) rawFrame00Block1881 rawFrame00Block1881_adjacent_checked
theorem rawFrame00Block1881_size_checked : (rawFrame00Block1881.size==256)=true := by decide +kernel
theorem rawFrame00Block1881_boundary_checked : decide (rawFrame00Block1880[rawFrame00Block1880.size-1]!.singletonWord < rawFrame00Block1881[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block1881_checked

theorem rawFrame00Block1882_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block1882=true := by decide +kernel
theorem rawFrame00Block1882_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block1882=true := adjacent_block_sound 0 (by decide) rawFrame00Block1882 rawFrame00Block1882_adjacent_checked
theorem rawFrame00Block1882_size_checked : (rawFrame00Block1882.size==256)=true := by decide +kernel
theorem rawFrame00Block1882_boundary_checked : decide (rawFrame00Block1881[rawFrame00Block1881.size-1]!.singletonWord < rawFrame00Block1882[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block1882_checked

theorem rawFrame00Block1883_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block1883=true := by decide +kernel
theorem rawFrame00Block1883_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block1883=true := adjacent_block_sound 0 (by decide) rawFrame00Block1883 rawFrame00Block1883_adjacent_checked
theorem rawFrame00Block1883_size_checked : (rawFrame00Block1883.size==256)=true := by decide +kernel
theorem rawFrame00Block1883_boundary_checked : decide (rawFrame00Block1882[rawFrame00Block1882.size-1]!.singletonWord < rawFrame00Block1883[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block1883_checked

theorem rawFrame00Block1884_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block1884=true := by decide +kernel
theorem rawFrame00Block1884_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block1884=true := adjacent_block_sound 0 (by decide) rawFrame00Block1884 rawFrame00Block1884_adjacent_checked
theorem rawFrame00Block1884_size_checked : (rawFrame00Block1884.size==256)=true := by decide +kernel
theorem rawFrame00Block1884_boundary_checked : decide (rawFrame00Block1883[rawFrame00Block1883.size-1]!.singletonWord < rawFrame00Block1884[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block1884_checked

theorem rawFrame00Block1885_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block1885=true := by decide +kernel
theorem rawFrame00Block1885_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block1885=true := adjacent_block_sound 0 (by decide) rawFrame00Block1885 rawFrame00Block1885_adjacent_checked
theorem rawFrame00Block1885_size_checked : (rawFrame00Block1885.size==256)=true := by decide +kernel
theorem rawFrame00Block1885_boundary_checked : decide (rawFrame00Block1884[rawFrame00Block1884.size-1]!.singletonWord < rawFrame00Block1885[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block1885_checked

theorem rawFrame00Block1886_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block1886=true := by decide +kernel
theorem rawFrame00Block1886_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block1886=true := adjacent_block_sound 0 (by decide) rawFrame00Block1886 rawFrame00Block1886_adjacent_checked
theorem rawFrame00Block1886_size_checked : (rawFrame00Block1886.size==256)=true := by decide +kernel
theorem rawFrame00Block1886_boundary_checked : decide (rawFrame00Block1885[rawFrame00Block1885.size-1]!.singletonWord < rawFrame00Block1886[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block1886_checked

theorem rawFrame00Block1887_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block1887=true := by decide +kernel
theorem rawFrame00Block1887_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block1887=true := adjacent_block_sound 0 (by decide) rawFrame00Block1887 rawFrame00Block1887_adjacent_checked
theorem rawFrame00Block1887_size_checked : (rawFrame00Block1887.size==256)=true := by decide +kernel
theorem rawFrame00Block1887_boundary_checked : decide (rawFrame00Block1886[rawFrame00Block1886.size-1]!.singletonWord < rawFrame00Block1887[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block1887_checked

end TanukiP62.RawSyndromeCover.CertificateData
