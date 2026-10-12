import P_6_2.output_graph_raw_syndrome_cover_verification.Frame01Part059
import P_6_2.output_graph_raw_syndrome_cover_verification.Frames
import P_6_2.output_graph_raw_syndrome_cover_verification.NormalizedTargets
import P_6_2.output_graph_raw_syndrome_cover_verification.Checks
import P_6_2.output_graph_raw_syndrome_cover_verification.AdjacentListEvaluation
import P_6_2.output_graph_raw_syndrome_cover_verification.Frame01Part058
namespace TanukiP62.RawSyndromeCover.CertificateData
open CoordinateSwapEvaluation
set_option maxHeartbeats 0
set_option maxRecDepth 100000

theorem rawFrame01Block1888_adjacent_checked : adjacentBlockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) (familyProgram 1) rawFrame01Block1888=true := by decide +kernel
theorem rawFrame01Block1888_checked : blockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) rawFrame01Block1888=true := adjacent_block_sound 1 (by decide) rawFrame01Block1888 rawFrame01Block1888_adjacent_checked
theorem rawFrame01Block1888_size_checked : (rawFrame01Block1888.size==256)=true := by decide +kernel
theorem rawFrame01Block1888_boundary_checked : decide (rawFrame01Block1887[rawFrame01Block1887.size-1]!.singletonWord < rawFrame01Block1888[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame01Block1888_checked

theorem rawFrame01Block1889_adjacent_checked : adjacentBlockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) (familyProgram 1) rawFrame01Block1889=true := by decide +kernel
theorem rawFrame01Block1889_checked : blockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) rawFrame01Block1889=true := adjacent_block_sound 1 (by decide) rawFrame01Block1889 rawFrame01Block1889_adjacent_checked
theorem rawFrame01Block1889_size_checked : (rawFrame01Block1889.size==256)=true := by decide +kernel
theorem rawFrame01Block1889_boundary_checked : decide (rawFrame01Block1888[rawFrame01Block1888.size-1]!.singletonWord < rawFrame01Block1889[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame01Block1889_checked

theorem rawFrame01Block1890_adjacent_checked : adjacentBlockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) (familyProgram 1) rawFrame01Block1890=true := by decide +kernel
theorem rawFrame01Block1890_checked : blockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) rawFrame01Block1890=true := adjacent_block_sound 1 (by decide) rawFrame01Block1890 rawFrame01Block1890_adjacent_checked
theorem rawFrame01Block1890_size_checked : (rawFrame01Block1890.size==256)=true := by decide +kernel
theorem rawFrame01Block1890_boundary_checked : decide (rawFrame01Block1889[rawFrame01Block1889.size-1]!.singletonWord < rawFrame01Block1890[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame01Block1890_checked

theorem rawFrame01Block1891_adjacent_checked : adjacentBlockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) (familyProgram 1) rawFrame01Block1891=true := by decide +kernel
theorem rawFrame01Block1891_checked : blockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) rawFrame01Block1891=true := adjacent_block_sound 1 (by decide) rawFrame01Block1891 rawFrame01Block1891_adjacent_checked
theorem rawFrame01Block1891_size_checked : (rawFrame01Block1891.size==256)=true := by decide +kernel
theorem rawFrame01Block1891_boundary_checked : decide (rawFrame01Block1890[rawFrame01Block1890.size-1]!.singletonWord < rawFrame01Block1891[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame01Block1891_checked

theorem rawFrame01Block1892_adjacent_checked : adjacentBlockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) (familyProgram 1) rawFrame01Block1892=true := by decide +kernel
theorem rawFrame01Block1892_checked : blockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) rawFrame01Block1892=true := adjacent_block_sound 1 (by decide) rawFrame01Block1892 rawFrame01Block1892_adjacent_checked
theorem rawFrame01Block1892_size_checked : (rawFrame01Block1892.size==256)=true := by decide +kernel
theorem rawFrame01Block1892_boundary_checked : decide (rawFrame01Block1891[rawFrame01Block1891.size-1]!.singletonWord < rawFrame01Block1892[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame01Block1892_checked

theorem rawFrame01Block1893_adjacent_checked : adjacentBlockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) (familyProgram 1) rawFrame01Block1893=true := by decide +kernel
theorem rawFrame01Block1893_checked : blockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) rawFrame01Block1893=true := adjacent_block_sound 1 (by decide) rawFrame01Block1893 rawFrame01Block1893_adjacent_checked
theorem rawFrame01Block1893_size_checked : (rawFrame01Block1893.size==256)=true := by decide +kernel
theorem rawFrame01Block1893_boundary_checked : decide (rawFrame01Block1892[rawFrame01Block1892.size-1]!.singletonWord < rawFrame01Block1893[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame01Block1893_checked

theorem rawFrame01Block1894_adjacent_checked : adjacentBlockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) (familyProgram 1) rawFrame01Block1894=true := by decide +kernel
theorem rawFrame01Block1894_checked : blockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) rawFrame01Block1894=true := adjacent_block_sound 1 (by decide) rawFrame01Block1894 rawFrame01Block1894_adjacent_checked
theorem rawFrame01Block1894_size_checked : (rawFrame01Block1894.size==256)=true := by decide +kernel
theorem rawFrame01Block1894_boundary_checked : decide (rawFrame01Block1893[rawFrame01Block1893.size-1]!.singletonWord < rawFrame01Block1894[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame01Block1894_checked

theorem rawFrame01Block1895_adjacent_checked : adjacentBlockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) (familyProgram 1) rawFrame01Block1895=true := by decide +kernel
theorem rawFrame01Block1895_checked : blockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) rawFrame01Block1895=true := adjacent_block_sound 1 (by decide) rawFrame01Block1895 rawFrame01Block1895_adjacent_checked
theorem rawFrame01Block1895_size_checked : (rawFrame01Block1895.size==256)=true := by decide +kernel
theorem rawFrame01Block1895_boundary_checked : decide (rawFrame01Block1894[rawFrame01Block1894.size-1]!.singletonWord < rawFrame01Block1895[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame01Block1895_checked

theorem rawFrame01Block1896_adjacent_checked : adjacentBlockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) (familyProgram 1) rawFrame01Block1896=true := by decide +kernel
theorem rawFrame01Block1896_checked : blockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) rawFrame01Block1896=true := adjacent_block_sound 1 (by decide) rawFrame01Block1896 rawFrame01Block1896_adjacent_checked
theorem rawFrame01Block1896_size_checked : (rawFrame01Block1896.size==256)=true := by decide +kernel
theorem rawFrame01Block1896_boundary_checked : decide (rawFrame01Block1895[rawFrame01Block1895.size-1]!.singletonWord < rawFrame01Block1896[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame01Block1896_checked

theorem rawFrame01Block1897_adjacent_checked : adjacentBlockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) (familyProgram 1) rawFrame01Block1897=true := by decide +kernel
theorem rawFrame01Block1897_checked : blockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) rawFrame01Block1897=true := adjacent_block_sound 1 (by decide) rawFrame01Block1897 rawFrame01Block1897_adjacent_checked
theorem rawFrame01Block1897_size_checked : (rawFrame01Block1897.size==256)=true := by decide +kernel
theorem rawFrame01Block1897_boundary_checked : decide (rawFrame01Block1896[rawFrame01Block1896.size-1]!.singletonWord < rawFrame01Block1897[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame01Block1897_checked

theorem rawFrame01Block1898_adjacent_checked : adjacentBlockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) (familyProgram 1) rawFrame01Block1898=true := by decide +kernel
theorem rawFrame01Block1898_checked : blockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) rawFrame01Block1898=true := adjacent_block_sound 1 (by decide) rawFrame01Block1898 rawFrame01Block1898_adjacent_checked
theorem rawFrame01Block1898_size_checked : (rawFrame01Block1898.size==256)=true := by decide +kernel
theorem rawFrame01Block1898_boundary_checked : decide (rawFrame01Block1897[rawFrame01Block1897.size-1]!.singletonWord < rawFrame01Block1898[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame01Block1898_checked

theorem rawFrame01Block1899_adjacent_checked : adjacentBlockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) (familyProgram 1) rawFrame01Block1899=true := by decide +kernel
theorem rawFrame01Block1899_checked : blockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) rawFrame01Block1899=true := adjacent_block_sound 1 (by decide) rawFrame01Block1899 rawFrame01Block1899_adjacent_checked
theorem rawFrame01Block1899_size_checked : (rawFrame01Block1899.size==256)=true := by decide +kernel
theorem rawFrame01Block1899_boundary_checked : decide (rawFrame01Block1898[rawFrame01Block1898.size-1]!.singletonWord < rawFrame01Block1899[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame01Block1899_checked

theorem rawFrame01Block1900_adjacent_checked : adjacentBlockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) (familyProgram 1) rawFrame01Block1900=true := by decide +kernel
theorem rawFrame01Block1900_checked : blockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) rawFrame01Block1900=true := adjacent_block_sound 1 (by decide) rawFrame01Block1900 rawFrame01Block1900_adjacent_checked
theorem rawFrame01Block1900_size_checked : (rawFrame01Block1900.size==256)=true := by decide +kernel
theorem rawFrame01Block1900_boundary_checked : decide (rawFrame01Block1899[rawFrame01Block1899.size-1]!.singletonWord < rawFrame01Block1900[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame01Block1900_checked

theorem rawFrame01Block1901_adjacent_checked : adjacentBlockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) (familyProgram 1) rawFrame01Block1901=true := by decide +kernel
theorem rawFrame01Block1901_checked : blockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) rawFrame01Block1901=true := adjacent_block_sound 1 (by decide) rawFrame01Block1901 rawFrame01Block1901_adjacent_checked
theorem rawFrame01Block1901_size_checked : (rawFrame01Block1901.size==256)=true := by decide +kernel
theorem rawFrame01Block1901_boundary_checked : decide (rawFrame01Block1900[rawFrame01Block1900.size-1]!.singletonWord < rawFrame01Block1901[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame01Block1901_checked

theorem rawFrame01Block1902_adjacent_checked : adjacentBlockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) (familyProgram 1) rawFrame01Block1902=true := by decide +kernel
theorem rawFrame01Block1902_checked : blockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) rawFrame01Block1902=true := adjacent_block_sound 1 (by decide) rawFrame01Block1902 rawFrame01Block1902_adjacent_checked
theorem rawFrame01Block1902_size_checked : (rawFrame01Block1902.size==256)=true := by decide +kernel
theorem rawFrame01Block1902_boundary_checked : decide (rawFrame01Block1901[rawFrame01Block1901.size-1]!.singletonWord < rawFrame01Block1902[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame01Block1902_checked

theorem rawFrame01Block1903_adjacent_checked : adjacentBlockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) (familyProgram 1) rawFrame01Block1903=true := by decide +kernel
theorem rawFrame01Block1903_checked : blockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) rawFrame01Block1903=true := adjacent_block_sound 1 (by decide) rawFrame01Block1903 rawFrame01Block1903_adjacent_checked
theorem rawFrame01Block1903_size_checked : (rawFrame01Block1903.size==256)=true := by decide +kernel
theorem rawFrame01Block1903_boundary_checked : decide (rawFrame01Block1902[rawFrame01Block1902.size-1]!.singletonWord < rawFrame01Block1903[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame01Block1903_checked

theorem rawFrame01Block1904_adjacent_checked : adjacentBlockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) (familyProgram 1) rawFrame01Block1904=true := by decide +kernel
theorem rawFrame01Block1904_checked : blockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) rawFrame01Block1904=true := adjacent_block_sound 1 (by decide) rawFrame01Block1904 rawFrame01Block1904_adjacent_checked
theorem rawFrame01Block1904_size_checked : (rawFrame01Block1904.size==256)=true := by decide +kernel
theorem rawFrame01Block1904_boundary_checked : decide (rawFrame01Block1903[rawFrame01Block1903.size-1]!.singletonWord < rawFrame01Block1904[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame01Block1904_checked

theorem rawFrame01Block1905_adjacent_checked : adjacentBlockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) (familyProgram 1) rawFrame01Block1905=true := by decide +kernel
theorem rawFrame01Block1905_checked : blockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) rawFrame01Block1905=true := adjacent_block_sound 1 (by decide) rawFrame01Block1905 rawFrame01Block1905_adjacent_checked
theorem rawFrame01Block1905_size_checked : (rawFrame01Block1905.size==256)=true := by decide +kernel
theorem rawFrame01Block1905_boundary_checked : decide (rawFrame01Block1904[rawFrame01Block1904.size-1]!.singletonWord < rawFrame01Block1905[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame01Block1905_checked

theorem rawFrame01Block1906_adjacent_checked : adjacentBlockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) (familyProgram 1) rawFrame01Block1906=true := by decide +kernel
theorem rawFrame01Block1906_checked : blockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) rawFrame01Block1906=true := adjacent_block_sound 1 (by decide) rawFrame01Block1906 rawFrame01Block1906_adjacent_checked
theorem rawFrame01Block1906_size_checked : (rawFrame01Block1906.size==256)=true := by decide +kernel
theorem rawFrame01Block1906_boundary_checked : decide (rawFrame01Block1905[rawFrame01Block1905.size-1]!.singletonWord < rawFrame01Block1906[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame01Block1906_checked

theorem rawFrame01Block1907_adjacent_checked : adjacentBlockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) (familyProgram 1) rawFrame01Block1907=true := by decide +kernel
theorem rawFrame01Block1907_checked : blockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) rawFrame01Block1907=true := adjacent_block_sound 1 (by decide) rawFrame01Block1907 rawFrame01Block1907_adjacent_checked
theorem rawFrame01Block1907_size_checked : (rawFrame01Block1907.size==256)=true := by decide +kernel
theorem rawFrame01Block1907_boundary_checked : decide (rawFrame01Block1906[rawFrame01Block1906.size-1]!.singletonWord < rawFrame01Block1907[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame01Block1907_checked

theorem rawFrame01Block1908_adjacent_checked : adjacentBlockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) (familyProgram 1) rawFrame01Block1908=true := by decide +kernel
theorem rawFrame01Block1908_checked : blockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) rawFrame01Block1908=true := adjacent_block_sound 1 (by decide) rawFrame01Block1908 rawFrame01Block1908_adjacent_checked
theorem rawFrame01Block1908_size_checked : (rawFrame01Block1908.size==256)=true := by decide +kernel
theorem rawFrame01Block1908_boundary_checked : decide (rawFrame01Block1907[rawFrame01Block1907.size-1]!.singletonWord < rawFrame01Block1908[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame01Block1908_checked

theorem rawFrame01Block1909_adjacent_checked : adjacentBlockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) (familyProgram 1) rawFrame01Block1909=true := by decide +kernel
theorem rawFrame01Block1909_checked : blockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) rawFrame01Block1909=true := adjacent_block_sound 1 (by decide) rawFrame01Block1909 rawFrame01Block1909_adjacent_checked
theorem rawFrame01Block1909_size_checked : (rawFrame01Block1909.size==256)=true := by decide +kernel
theorem rawFrame01Block1909_boundary_checked : decide (rawFrame01Block1908[rawFrame01Block1908.size-1]!.singletonWord < rawFrame01Block1909[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame01Block1909_checked

theorem rawFrame01Block1910_adjacent_checked : adjacentBlockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) (familyProgram 1) rawFrame01Block1910=true := by decide +kernel
theorem rawFrame01Block1910_checked : blockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) rawFrame01Block1910=true := adjacent_block_sound 1 (by decide) rawFrame01Block1910 rawFrame01Block1910_adjacent_checked
theorem rawFrame01Block1910_size_checked : (rawFrame01Block1910.size==256)=true := by decide +kernel
theorem rawFrame01Block1910_boundary_checked : decide (rawFrame01Block1909[rawFrame01Block1909.size-1]!.singletonWord < rawFrame01Block1910[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame01Block1910_checked

theorem rawFrame01Block1911_adjacent_checked : adjacentBlockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) (familyProgram 1) rawFrame01Block1911=true := by decide +kernel
theorem rawFrame01Block1911_checked : blockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) rawFrame01Block1911=true := adjacent_block_sound 1 (by decide) rawFrame01Block1911 rawFrame01Block1911_adjacent_checked
theorem rawFrame01Block1911_size_checked : (rawFrame01Block1911.size==256)=true := by decide +kernel
theorem rawFrame01Block1911_boundary_checked : decide (rawFrame01Block1910[rawFrame01Block1910.size-1]!.singletonWord < rawFrame01Block1911[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame01Block1911_checked

theorem rawFrame01Block1912_adjacent_checked : adjacentBlockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) (familyProgram 1) rawFrame01Block1912=true := by decide +kernel
theorem rawFrame01Block1912_checked : blockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) rawFrame01Block1912=true := adjacent_block_sound 1 (by decide) rawFrame01Block1912 rawFrame01Block1912_adjacent_checked
theorem rawFrame01Block1912_size_checked : (rawFrame01Block1912.size==256)=true := by decide +kernel
theorem rawFrame01Block1912_boundary_checked : decide (rawFrame01Block1911[rawFrame01Block1911.size-1]!.singletonWord < rawFrame01Block1912[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame01Block1912_checked

theorem rawFrame01Block1913_adjacent_checked : adjacentBlockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) (familyProgram 1) rawFrame01Block1913=true := by decide +kernel
theorem rawFrame01Block1913_checked : blockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) rawFrame01Block1913=true := adjacent_block_sound 1 (by decide) rawFrame01Block1913 rawFrame01Block1913_adjacent_checked
theorem rawFrame01Block1913_size_checked : (rawFrame01Block1913.size==256)=true := by decide +kernel
theorem rawFrame01Block1913_boundary_checked : decide (rawFrame01Block1912[rawFrame01Block1912.size-1]!.singletonWord < rawFrame01Block1913[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame01Block1913_checked

theorem rawFrame01Block1914_adjacent_checked : adjacentBlockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) (familyProgram 1) rawFrame01Block1914=true := by decide +kernel
theorem rawFrame01Block1914_checked : blockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) rawFrame01Block1914=true := adjacent_block_sound 1 (by decide) rawFrame01Block1914 rawFrame01Block1914_adjacent_checked
theorem rawFrame01Block1914_size_checked : (rawFrame01Block1914.size==256)=true := by decide +kernel
theorem rawFrame01Block1914_boundary_checked : decide (rawFrame01Block1913[rawFrame01Block1913.size-1]!.singletonWord < rawFrame01Block1914[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame01Block1914_checked

theorem rawFrame01Block1915_adjacent_checked : adjacentBlockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) (familyProgram 1) rawFrame01Block1915=true := by decide +kernel
theorem rawFrame01Block1915_checked : blockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) rawFrame01Block1915=true := adjacent_block_sound 1 (by decide) rawFrame01Block1915 rawFrame01Block1915_adjacent_checked
theorem rawFrame01Block1915_size_checked : (rawFrame01Block1915.size==256)=true := by decide +kernel
theorem rawFrame01Block1915_boundary_checked : decide (rawFrame01Block1914[rawFrame01Block1914.size-1]!.singletonWord < rawFrame01Block1915[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame01Block1915_checked

theorem rawFrame01Block1916_adjacent_checked : adjacentBlockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) (familyProgram 1) rawFrame01Block1916=true := by decide +kernel
theorem rawFrame01Block1916_checked : blockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) rawFrame01Block1916=true := adjacent_block_sound 1 (by decide) rawFrame01Block1916 rawFrame01Block1916_adjacent_checked
theorem rawFrame01Block1916_size_checked : (rawFrame01Block1916.size==256)=true := by decide +kernel
theorem rawFrame01Block1916_boundary_checked : decide (rawFrame01Block1915[rawFrame01Block1915.size-1]!.singletonWord < rawFrame01Block1916[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame01Block1916_checked

theorem rawFrame01Block1917_adjacent_checked : adjacentBlockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) (familyProgram 1) rawFrame01Block1917=true := by decide +kernel
theorem rawFrame01Block1917_checked : blockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) rawFrame01Block1917=true := adjacent_block_sound 1 (by decide) rawFrame01Block1917 rawFrame01Block1917_adjacent_checked
theorem rawFrame01Block1917_size_checked : (rawFrame01Block1917.size==256)=true := by decide +kernel
theorem rawFrame01Block1917_boundary_checked : decide (rawFrame01Block1916[rawFrame01Block1916.size-1]!.singletonWord < rawFrame01Block1917[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame01Block1917_checked

theorem rawFrame01Block1918_adjacent_checked : adjacentBlockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) (familyProgram 1) rawFrame01Block1918=true := by decide +kernel
theorem rawFrame01Block1918_checked : blockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) rawFrame01Block1918=true := adjacent_block_sound 1 (by decide) rawFrame01Block1918 rawFrame01Block1918_adjacent_checked
theorem rawFrame01Block1918_size_checked : (rawFrame01Block1918.size==256)=true := by decide +kernel
theorem rawFrame01Block1918_boundary_checked : decide (rawFrame01Block1917[rawFrame01Block1917.size-1]!.singletonWord < rawFrame01Block1918[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame01Block1918_checked

theorem rawFrame01Block1919_adjacent_checked : adjacentBlockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) (familyProgram 1) rawFrame01Block1919=true := by decide +kernel
theorem rawFrame01Block1919_checked : blockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) rawFrame01Block1919=true := adjacent_block_sound 1 (by decide) rawFrame01Block1919 rawFrame01Block1919_adjacent_checked
theorem rawFrame01Block1919_size_checked : (rawFrame01Block1919.size==256)=true := by decide +kernel
theorem rawFrame01Block1919_boundary_checked : decide (rawFrame01Block1918[rawFrame01Block1918.size-1]!.singletonWord < rawFrame01Block1919[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame01Block1919_checked

end TanukiP62.RawSyndromeCover.CertificateData
