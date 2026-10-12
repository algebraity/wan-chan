import P_6_2.output_graph_raw_syndrome_cover_verification.Frame00Part060
import P_6_2.output_graph_raw_syndrome_cover_verification.Frames
import P_6_2.output_graph_raw_syndrome_cover_verification.NormalizedTargets
import P_6_2.output_graph_raw_syndrome_cover_verification.Checks
import P_6_2.output_graph_raw_syndrome_cover_verification.AdjacentListEvaluation
import P_6_2.output_graph_raw_syndrome_cover_verification.Frame00Part059
namespace TanukiP62.RawSyndromeCover.CertificateData
open CoordinateSwapEvaluation
set_option maxHeartbeats 0
set_option maxRecDepth 100000

theorem rawFrame00Block1920_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block1920=true := by decide +kernel
theorem rawFrame00Block1920_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block1920=true := adjacent_block_sound 0 (by decide) rawFrame00Block1920 rawFrame00Block1920_adjacent_checked
theorem rawFrame00Block1920_size_checked : (rawFrame00Block1920.size==256)=true := by decide +kernel
theorem rawFrame00Block1920_boundary_checked : decide (rawFrame00Block1919[rawFrame00Block1919.size-1]!.singletonWord < rawFrame00Block1920[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block1920_checked

theorem rawFrame00Block1921_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block1921=true := by decide +kernel
theorem rawFrame00Block1921_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block1921=true := adjacent_block_sound 0 (by decide) rawFrame00Block1921 rawFrame00Block1921_adjacent_checked
theorem rawFrame00Block1921_size_checked : (rawFrame00Block1921.size==256)=true := by decide +kernel
theorem rawFrame00Block1921_boundary_checked : decide (rawFrame00Block1920[rawFrame00Block1920.size-1]!.singletonWord < rawFrame00Block1921[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block1921_checked

theorem rawFrame00Block1922_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block1922=true := by decide +kernel
theorem rawFrame00Block1922_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block1922=true := adjacent_block_sound 0 (by decide) rawFrame00Block1922 rawFrame00Block1922_adjacent_checked
theorem rawFrame00Block1922_size_checked : (rawFrame00Block1922.size==256)=true := by decide +kernel
theorem rawFrame00Block1922_boundary_checked : decide (rawFrame00Block1921[rawFrame00Block1921.size-1]!.singletonWord < rawFrame00Block1922[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block1922_checked

theorem rawFrame00Block1923_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block1923=true := by decide +kernel
theorem rawFrame00Block1923_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block1923=true := adjacent_block_sound 0 (by decide) rawFrame00Block1923 rawFrame00Block1923_adjacent_checked
theorem rawFrame00Block1923_size_checked : (rawFrame00Block1923.size==256)=true := by decide +kernel
theorem rawFrame00Block1923_boundary_checked : decide (rawFrame00Block1922[rawFrame00Block1922.size-1]!.singletonWord < rawFrame00Block1923[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block1923_checked

theorem rawFrame00Block1924_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block1924=true := by decide +kernel
theorem rawFrame00Block1924_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block1924=true := adjacent_block_sound 0 (by decide) rawFrame00Block1924 rawFrame00Block1924_adjacent_checked
theorem rawFrame00Block1924_size_checked : (rawFrame00Block1924.size==256)=true := by decide +kernel
theorem rawFrame00Block1924_boundary_checked : decide (rawFrame00Block1923[rawFrame00Block1923.size-1]!.singletonWord < rawFrame00Block1924[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block1924_checked

theorem rawFrame00Block1925_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block1925=true := by decide +kernel
theorem rawFrame00Block1925_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block1925=true := adjacent_block_sound 0 (by decide) rawFrame00Block1925 rawFrame00Block1925_adjacent_checked
theorem rawFrame00Block1925_size_checked : (rawFrame00Block1925.size==256)=true := by decide +kernel
theorem rawFrame00Block1925_boundary_checked : decide (rawFrame00Block1924[rawFrame00Block1924.size-1]!.singletonWord < rawFrame00Block1925[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block1925_checked

theorem rawFrame00Block1926_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block1926=true := by decide +kernel
theorem rawFrame00Block1926_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block1926=true := adjacent_block_sound 0 (by decide) rawFrame00Block1926 rawFrame00Block1926_adjacent_checked
theorem rawFrame00Block1926_size_checked : (rawFrame00Block1926.size==256)=true := by decide +kernel
theorem rawFrame00Block1926_boundary_checked : decide (rawFrame00Block1925[rawFrame00Block1925.size-1]!.singletonWord < rawFrame00Block1926[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block1926_checked

theorem rawFrame00Block1927_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block1927=true := by decide +kernel
theorem rawFrame00Block1927_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block1927=true := adjacent_block_sound 0 (by decide) rawFrame00Block1927 rawFrame00Block1927_adjacent_checked
theorem rawFrame00Block1927_size_checked : (rawFrame00Block1927.size==256)=true := by decide +kernel
theorem rawFrame00Block1927_boundary_checked : decide (rawFrame00Block1926[rawFrame00Block1926.size-1]!.singletonWord < rawFrame00Block1927[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block1927_checked

theorem rawFrame00Block1928_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block1928=true := by decide +kernel
theorem rawFrame00Block1928_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block1928=true := adjacent_block_sound 0 (by decide) rawFrame00Block1928 rawFrame00Block1928_adjacent_checked
theorem rawFrame00Block1928_size_checked : (rawFrame00Block1928.size==256)=true := by decide +kernel
theorem rawFrame00Block1928_boundary_checked : decide (rawFrame00Block1927[rawFrame00Block1927.size-1]!.singletonWord < rawFrame00Block1928[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block1928_checked

theorem rawFrame00Block1929_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block1929=true := by decide +kernel
theorem rawFrame00Block1929_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block1929=true := adjacent_block_sound 0 (by decide) rawFrame00Block1929 rawFrame00Block1929_adjacent_checked
theorem rawFrame00Block1929_size_checked : (rawFrame00Block1929.size==256)=true := by decide +kernel
theorem rawFrame00Block1929_boundary_checked : decide (rawFrame00Block1928[rawFrame00Block1928.size-1]!.singletonWord < rawFrame00Block1929[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block1929_checked

theorem rawFrame00Block1930_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block1930=true := by decide +kernel
theorem rawFrame00Block1930_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block1930=true := adjacent_block_sound 0 (by decide) rawFrame00Block1930 rawFrame00Block1930_adjacent_checked
theorem rawFrame00Block1930_size_checked : (rawFrame00Block1930.size==256)=true := by decide +kernel
theorem rawFrame00Block1930_boundary_checked : decide (rawFrame00Block1929[rawFrame00Block1929.size-1]!.singletonWord < rawFrame00Block1930[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block1930_checked

theorem rawFrame00Block1931_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block1931=true := by decide +kernel
theorem rawFrame00Block1931_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block1931=true := adjacent_block_sound 0 (by decide) rawFrame00Block1931 rawFrame00Block1931_adjacent_checked
theorem rawFrame00Block1931_size_checked : (rawFrame00Block1931.size==256)=true := by decide +kernel
theorem rawFrame00Block1931_boundary_checked : decide (rawFrame00Block1930[rawFrame00Block1930.size-1]!.singletonWord < rawFrame00Block1931[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block1931_checked

theorem rawFrame00Block1932_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block1932=true := by decide +kernel
theorem rawFrame00Block1932_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block1932=true := adjacent_block_sound 0 (by decide) rawFrame00Block1932 rawFrame00Block1932_adjacent_checked
theorem rawFrame00Block1932_size_checked : (rawFrame00Block1932.size==256)=true := by decide +kernel
theorem rawFrame00Block1932_boundary_checked : decide (rawFrame00Block1931[rawFrame00Block1931.size-1]!.singletonWord < rawFrame00Block1932[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block1932_checked

theorem rawFrame00Block1933_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block1933=true := by decide +kernel
theorem rawFrame00Block1933_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block1933=true := adjacent_block_sound 0 (by decide) rawFrame00Block1933 rawFrame00Block1933_adjacent_checked
theorem rawFrame00Block1933_size_checked : (rawFrame00Block1933.size==256)=true := by decide +kernel
theorem rawFrame00Block1933_boundary_checked : decide (rawFrame00Block1932[rawFrame00Block1932.size-1]!.singletonWord < rawFrame00Block1933[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block1933_checked

theorem rawFrame00Block1934_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block1934=true := by decide +kernel
theorem rawFrame00Block1934_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block1934=true := adjacent_block_sound 0 (by decide) rawFrame00Block1934 rawFrame00Block1934_adjacent_checked
theorem rawFrame00Block1934_size_checked : (rawFrame00Block1934.size==256)=true := by decide +kernel
theorem rawFrame00Block1934_boundary_checked : decide (rawFrame00Block1933[rawFrame00Block1933.size-1]!.singletonWord < rawFrame00Block1934[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block1934_checked

theorem rawFrame00Block1935_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block1935=true := by decide +kernel
theorem rawFrame00Block1935_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block1935=true := adjacent_block_sound 0 (by decide) rawFrame00Block1935 rawFrame00Block1935_adjacent_checked
theorem rawFrame00Block1935_size_checked : (rawFrame00Block1935.size==256)=true := by decide +kernel
theorem rawFrame00Block1935_boundary_checked : decide (rawFrame00Block1934[rawFrame00Block1934.size-1]!.singletonWord < rawFrame00Block1935[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block1935_checked

theorem rawFrame00Block1936_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block1936=true := by decide +kernel
theorem rawFrame00Block1936_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block1936=true := adjacent_block_sound 0 (by decide) rawFrame00Block1936 rawFrame00Block1936_adjacent_checked
theorem rawFrame00Block1936_size_checked : (rawFrame00Block1936.size==256)=true := by decide +kernel
theorem rawFrame00Block1936_boundary_checked : decide (rawFrame00Block1935[rawFrame00Block1935.size-1]!.singletonWord < rawFrame00Block1936[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block1936_checked

theorem rawFrame00Block1937_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block1937=true := by decide +kernel
theorem rawFrame00Block1937_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block1937=true := adjacent_block_sound 0 (by decide) rawFrame00Block1937 rawFrame00Block1937_adjacent_checked
theorem rawFrame00Block1937_size_checked : (rawFrame00Block1937.size==256)=true := by decide +kernel
theorem rawFrame00Block1937_boundary_checked : decide (rawFrame00Block1936[rawFrame00Block1936.size-1]!.singletonWord < rawFrame00Block1937[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block1937_checked

theorem rawFrame00Block1938_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block1938=true := by decide +kernel
theorem rawFrame00Block1938_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block1938=true := adjacent_block_sound 0 (by decide) rawFrame00Block1938 rawFrame00Block1938_adjacent_checked
theorem rawFrame00Block1938_size_checked : (rawFrame00Block1938.size==256)=true := by decide +kernel
theorem rawFrame00Block1938_boundary_checked : decide (rawFrame00Block1937[rawFrame00Block1937.size-1]!.singletonWord < rawFrame00Block1938[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block1938_checked

theorem rawFrame00Block1939_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block1939=true := by decide +kernel
theorem rawFrame00Block1939_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block1939=true := adjacent_block_sound 0 (by decide) rawFrame00Block1939 rawFrame00Block1939_adjacent_checked
theorem rawFrame00Block1939_size_checked : (rawFrame00Block1939.size==256)=true := by decide +kernel
theorem rawFrame00Block1939_boundary_checked : decide (rawFrame00Block1938[rawFrame00Block1938.size-1]!.singletonWord < rawFrame00Block1939[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block1939_checked

theorem rawFrame00Block1940_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block1940=true := by decide +kernel
theorem rawFrame00Block1940_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block1940=true := adjacent_block_sound 0 (by decide) rawFrame00Block1940 rawFrame00Block1940_adjacent_checked
theorem rawFrame00Block1940_size_checked : (rawFrame00Block1940.size==256)=true := by decide +kernel
theorem rawFrame00Block1940_boundary_checked : decide (rawFrame00Block1939[rawFrame00Block1939.size-1]!.singletonWord < rawFrame00Block1940[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block1940_checked

theorem rawFrame00Block1941_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block1941=true := by decide +kernel
theorem rawFrame00Block1941_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block1941=true := adjacent_block_sound 0 (by decide) rawFrame00Block1941 rawFrame00Block1941_adjacent_checked
theorem rawFrame00Block1941_size_checked : (rawFrame00Block1941.size==256)=true := by decide +kernel
theorem rawFrame00Block1941_boundary_checked : decide (rawFrame00Block1940[rawFrame00Block1940.size-1]!.singletonWord < rawFrame00Block1941[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block1941_checked

theorem rawFrame00Block1942_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block1942=true := by decide +kernel
theorem rawFrame00Block1942_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block1942=true := adjacent_block_sound 0 (by decide) rawFrame00Block1942 rawFrame00Block1942_adjacent_checked
theorem rawFrame00Block1942_size_checked : (rawFrame00Block1942.size==256)=true := by decide +kernel
theorem rawFrame00Block1942_boundary_checked : decide (rawFrame00Block1941[rawFrame00Block1941.size-1]!.singletonWord < rawFrame00Block1942[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block1942_checked

theorem rawFrame00Block1943_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block1943=true := by decide +kernel
theorem rawFrame00Block1943_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block1943=true := adjacent_block_sound 0 (by decide) rawFrame00Block1943 rawFrame00Block1943_adjacent_checked
theorem rawFrame00Block1943_size_checked : (rawFrame00Block1943.size==256)=true := by decide +kernel
theorem rawFrame00Block1943_boundary_checked : decide (rawFrame00Block1942[rawFrame00Block1942.size-1]!.singletonWord < rawFrame00Block1943[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block1943_checked

theorem rawFrame00Block1944_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block1944=true := by decide +kernel
theorem rawFrame00Block1944_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block1944=true := adjacent_block_sound 0 (by decide) rawFrame00Block1944 rawFrame00Block1944_adjacent_checked
theorem rawFrame00Block1944_size_checked : (rawFrame00Block1944.size==256)=true := by decide +kernel
theorem rawFrame00Block1944_boundary_checked : decide (rawFrame00Block1943[rawFrame00Block1943.size-1]!.singletonWord < rawFrame00Block1944[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block1944_checked

theorem rawFrame00Block1945_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block1945=true := by decide +kernel
theorem rawFrame00Block1945_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block1945=true := adjacent_block_sound 0 (by decide) rawFrame00Block1945 rawFrame00Block1945_adjacent_checked
theorem rawFrame00Block1945_size_checked : (rawFrame00Block1945.size==256)=true := by decide +kernel
theorem rawFrame00Block1945_boundary_checked : decide (rawFrame00Block1944[rawFrame00Block1944.size-1]!.singletonWord < rawFrame00Block1945[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block1945_checked

theorem rawFrame00Block1946_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block1946=true := by decide +kernel
theorem rawFrame00Block1946_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block1946=true := adjacent_block_sound 0 (by decide) rawFrame00Block1946 rawFrame00Block1946_adjacent_checked
theorem rawFrame00Block1946_size_checked : (rawFrame00Block1946.size==256)=true := by decide +kernel
theorem rawFrame00Block1946_boundary_checked : decide (rawFrame00Block1945[rawFrame00Block1945.size-1]!.singletonWord < rawFrame00Block1946[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block1946_checked

theorem rawFrame00Block1947_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block1947=true := by decide +kernel
theorem rawFrame00Block1947_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block1947=true := adjacent_block_sound 0 (by decide) rawFrame00Block1947 rawFrame00Block1947_adjacent_checked
theorem rawFrame00Block1947_size_checked : (rawFrame00Block1947.size==256)=true := by decide +kernel
theorem rawFrame00Block1947_boundary_checked : decide (rawFrame00Block1946[rawFrame00Block1946.size-1]!.singletonWord < rawFrame00Block1947[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block1947_checked

theorem rawFrame00Block1948_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block1948=true := by decide +kernel
theorem rawFrame00Block1948_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block1948=true := adjacent_block_sound 0 (by decide) rawFrame00Block1948 rawFrame00Block1948_adjacent_checked
theorem rawFrame00Block1948_size_checked : (rawFrame00Block1948.size==256)=true := by decide +kernel
theorem rawFrame00Block1948_boundary_checked : decide (rawFrame00Block1947[rawFrame00Block1947.size-1]!.singletonWord < rawFrame00Block1948[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block1948_checked

theorem rawFrame00Block1949_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block1949=true := by decide +kernel
theorem rawFrame00Block1949_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block1949=true := adjacent_block_sound 0 (by decide) rawFrame00Block1949 rawFrame00Block1949_adjacent_checked
theorem rawFrame00Block1949_size_checked : (rawFrame00Block1949.size==256)=true := by decide +kernel
theorem rawFrame00Block1949_boundary_checked : decide (rawFrame00Block1948[rawFrame00Block1948.size-1]!.singletonWord < rawFrame00Block1949[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block1949_checked

theorem rawFrame00Block1950_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block1950=true := by decide +kernel
theorem rawFrame00Block1950_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block1950=true := adjacent_block_sound 0 (by decide) rawFrame00Block1950 rawFrame00Block1950_adjacent_checked
theorem rawFrame00Block1950_size_checked : (rawFrame00Block1950.size==256)=true := by decide +kernel
theorem rawFrame00Block1950_boundary_checked : decide (rawFrame00Block1949[rawFrame00Block1949.size-1]!.singletonWord < rawFrame00Block1950[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block1950_checked

theorem rawFrame00Block1951_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block1951=true := by decide +kernel
theorem rawFrame00Block1951_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block1951=true := adjacent_block_sound 0 (by decide) rawFrame00Block1951 rawFrame00Block1951_adjacent_checked
theorem rawFrame00Block1951_size_checked : (rawFrame00Block1951.size==256)=true := by decide +kernel
theorem rawFrame00Block1951_boundary_checked : decide (rawFrame00Block1950[rawFrame00Block1950.size-1]!.singletonWord < rawFrame00Block1951[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block1951_checked

end TanukiP62.RawSyndromeCover.CertificateData
