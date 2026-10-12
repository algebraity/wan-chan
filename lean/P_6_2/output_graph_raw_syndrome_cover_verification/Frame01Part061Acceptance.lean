import P_6_2.output_graph_raw_syndrome_cover_verification.Frame01Part061
import P_6_2.output_graph_raw_syndrome_cover_verification.Frames
import P_6_2.output_graph_raw_syndrome_cover_verification.NormalizedTargets
import P_6_2.output_graph_raw_syndrome_cover_verification.Checks
import P_6_2.output_graph_raw_syndrome_cover_verification.AdjacentListEvaluation
import P_6_2.output_graph_raw_syndrome_cover_verification.Frame01Part060
namespace TanukiP62.RawSyndromeCover.CertificateData
open CoordinateSwapEvaluation
set_option maxHeartbeats 0
set_option maxRecDepth 100000

theorem rawFrame01Block1952_adjacent_checked : adjacentBlockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) (familyProgram 1) rawFrame01Block1952=true := by decide +kernel
theorem rawFrame01Block1952_checked : blockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) rawFrame01Block1952=true := adjacent_block_sound 1 (by decide) rawFrame01Block1952 rawFrame01Block1952_adjacent_checked
theorem rawFrame01Block1952_size_checked : (rawFrame01Block1952.size==256)=true := by decide +kernel
theorem rawFrame01Block1952_boundary_checked : decide (rawFrame01Block1951[rawFrame01Block1951.size-1]!.singletonWord < rawFrame01Block1952[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame01Block1952_checked

theorem rawFrame01Block1953_adjacent_checked : adjacentBlockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) (familyProgram 1) rawFrame01Block1953=true := by decide +kernel
theorem rawFrame01Block1953_checked : blockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) rawFrame01Block1953=true := adjacent_block_sound 1 (by decide) rawFrame01Block1953 rawFrame01Block1953_adjacent_checked
theorem rawFrame01Block1953_size_checked : (rawFrame01Block1953.size==256)=true := by decide +kernel
theorem rawFrame01Block1953_boundary_checked : decide (rawFrame01Block1952[rawFrame01Block1952.size-1]!.singletonWord < rawFrame01Block1953[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame01Block1953_checked

theorem rawFrame01Block1954_adjacent_checked : adjacentBlockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) (familyProgram 1) rawFrame01Block1954=true := by decide +kernel
theorem rawFrame01Block1954_checked : blockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) rawFrame01Block1954=true := adjacent_block_sound 1 (by decide) rawFrame01Block1954 rawFrame01Block1954_adjacent_checked
theorem rawFrame01Block1954_size_checked : (rawFrame01Block1954.size==256)=true := by decide +kernel
theorem rawFrame01Block1954_boundary_checked : decide (rawFrame01Block1953[rawFrame01Block1953.size-1]!.singletonWord < rawFrame01Block1954[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame01Block1954_checked

theorem rawFrame01Block1955_adjacent_checked : adjacentBlockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) (familyProgram 1) rawFrame01Block1955=true := by decide +kernel
theorem rawFrame01Block1955_checked : blockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) rawFrame01Block1955=true := adjacent_block_sound 1 (by decide) rawFrame01Block1955 rawFrame01Block1955_adjacent_checked
theorem rawFrame01Block1955_size_checked : (rawFrame01Block1955.size==256)=true := by decide +kernel
theorem rawFrame01Block1955_boundary_checked : decide (rawFrame01Block1954[rawFrame01Block1954.size-1]!.singletonWord < rawFrame01Block1955[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame01Block1955_checked

theorem rawFrame01Block1956_adjacent_checked : adjacentBlockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) (familyProgram 1) rawFrame01Block1956=true := by decide +kernel
theorem rawFrame01Block1956_checked : blockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) rawFrame01Block1956=true := adjacent_block_sound 1 (by decide) rawFrame01Block1956 rawFrame01Block1956_adjacent_checked
theorem rawFrame01Block1956_size_checked : (rawFrame01Block1956.size==256)=true := by decide +kernel
theorem rawFrame01Block1956_boundary_checked : decide (rawFrame01Block1955[rawFrame01Block1955.size-1]!.singletonWord < rawFrame01Block1956[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame01Block1956_checked

theorem rawFrame01Block1957_adjacent_checked : adjacentBlockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) (familyProgram 1) rawFrame01Block1957=true := by decide +kernel
theorem rawFrame01Block1957_checked : blockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) rawFrame01Block1957=true := adjacent_block_sound 1 (by decide) rawFrame01Block1957 rawFrame01Block1957_adjacent_checked
theorem rawFrame01Block1957_size_checked : (rawFrame01Block1957.size==256)=true := by decide +kernel
theorem rawFrame01Block1957_boundary_checked : decide (rawFrame01Block1956[rawFrame01Block1956.size-1]!.singletonWord < rawFrame01Block1957[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame01Block1957_checked

theorem rawFrame01Block1958_adjacent_checked : adjacentBlockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) (familyProgram 1) rawFrame01Block1958=true := by decide +kernel
theorem rawFrame01Block1958_checked : blockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) rawFrame01Block1958=true := adjacent_block_sound 1 (by decide) rawFrame01Block1958 rawFrame01Block1958_adjacent_checked
theorem rawFrame01Block1958_size_checked : (rawFrame01Block1958.size==256)=true := by decide +kernel
theorem rawFrame01Block1958_boundary_checked : decide (rawFrame01Block1957[rawFrame01Block1957.size-1]!.singletonWord < rawFrame01Block1958[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame01Block1958_checked

theorem rawFrame01Block1959_adjacent_checked : adjacentBlockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) (familyProgram 1) rawFrame01Block1959=true := by decide +kernel
theorem rawFrame01Block1959_checked : blockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) rawFrame01Block1959=true := adjacent_block_sound 1 (by decide) rawFrame01Block1959 rawFrame01Block1959_adjacent_checked
theorem rawFrame01Block1959_size_checked : (rawFrame01Block1959.size==256)=true := by decide +kernel
theorem rawFrame01Block1959_boundary_checked : decide (rawFrame01Block1958[rawFrame01Block1958.size-1]!.singletonWord < rawFrame01Block1959[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame01Block1959_checked

theorem rawFrame01Block1960_adjacent_checked : adjacentBlockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) (familyProgram 1) rawFrame01Block1960=true := by decide +kernel
theorem rawFrame01Block1960_checked : blockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) rawFrame01Block1960=true := adjacent_block_sound 1 (by decide) rawFrame01Block1960 rawFrame01Block1960_adjacent_checked
theorem rawFrame01Block1960_size_checked : (rawFrame01Block1960.size==256)=true := by decide +kernel
theorem rawFrame01Block1960_boundary_checked : decide (rawFrame01Block1959[rawFrame01Block1959.size-1]!.singletonWord < rawFrame01Block1960[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame01Block1960_checked

theorem rawFrame01Block1961_adjacent_checked : adjacentBlockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) (familyProgram 1) rawFrame01Block1961=true := by decide +kernel
theorem rawFrame01Block1961_checked : blockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) rawFrame01Block1961=true := adjacent_block_sound 1 (by decide) rawFrame01Block1961 rawFrame01Block1961_adjacent_checked
theorem rawFrame01Block1961_size_checked : (rawFrame01Block1961.size==256)=true := by decide +kernel
theorem rawFrame01Block1961_boundary_checked : decide (rawFrame01Block1960[rawFrame01Block1960.size-1]!.singletonWord < rawFrame01Block1961[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame01Block1961_checked

theorem rawFrame01Block1962_adjacent_checked : adjacentBlockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) (familyProgram 1) rawFrame01Block1962=true := by decide +kernel
theorem rawFrame01Block1962_checked : blockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) rawFrame01Block1962=true := adjacent_block_sound 1 (by decide) rawFrame01Block1962 rawFrame01Block1962_adjacent_checked
theorem rawFrame01Block1962_size_checked : (rawFrame01Block1962.size==256)=true := by decide +kernel
theorem rawFrame01Block1962_boundary_checked : decide (rawFrame01Block1961[rawFrame01Block1961.size-1]!.singletonWord < rawFrame01Block1962[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame01Block1962_checked

theorem rawFrame01Block1963_adjacent_checked : adjacentBlockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) (familyProgram 1) rawFrame01Block1963=true := by decide +kernel
theorem rawFrame01Block1963_checked : blockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) rawFrame01Block1963=true := adjacent_block_sound 1 (by decide) rawFrame01Block1963 rawFrame01Block1963_adjacent_checked
theorem rawFrame01Block1963_size_checked : (rawFrame01Block1963.size==256)=true := by decide +kernel
theorem rawFrame01Block1963_boundary_checked : decide (rawFrame01Block1962[rawFrame01Block1962.size-1]!.singletonWord < rawFrame01Block1963[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame01Block1963_checked

theorem rawFrame01Block1964_adjacent_checked : adjacentBlockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) (familyProgram 1) rawFrame01Block1964=true := by decide +kernel
theorem rawFrame01Block1964_checked : blockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) rawFrame01Block1964=true := adjacent_block_sound 1 (by decide) rawFrame01Block1964 rawFrame01Block1964_adjacent_checked
theorem rawFrame01Block1964_size_checked : (rawFrame01Block1964.size==256)=true := by decide +kernel
theorem rawFrame01Block1964_boundary_checked : decide (rawFrame01Block1963[rawFrame01Block1963.size-1]!.singletonWord < rawFrame01Block1964[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame01Block1964_checked

theorem rawFrame01Block1965_adjacent_checked : adjacentBlockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) (familyProgram 1) rawFrame01Block1965=true := by decide +kernel
theorem rawFrame01Block1965_checked : blockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) rawFrame01Block1965=true := adjacent_block_sound 1 (by decide) rawFrame01Block1965 rawFrame01Block1965_adjacent_checked
theorem rawFrame01Block1965_size_checked : (rawFrame01Block1965.size==256)=true := by decide +kernel
theorem rawFrame01Block1965_boundary_checked : decide (rawFrame01Block1964[rawFrame01Block1964.size-1]!.singletonWord < rawFrame01Block1965[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame01Block1965_checked

theorem rawFrame01Block1966_adjacent_checked : adjacentBlockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) (familyProgram 1) rawFrame01Block1966=true := by decide +kernel
theorem rawFrame01Block1966_checked : blockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) rawFrame01Block1966=true := adjacent_block_sound 1 (by decide) rawFrame01Block1966 rawFrame01Block1966_adjacent_checked
theorem rawFrame01Block1966_size_checked : (rawFrame01Block1966.size==256)=true := by decide +kernel
theorem rawFrame01Block1966_boundary_checked : decide (rawFrame01Block1965[rawFrame01Block1965.size-1]!.singletonWord < rawFrame01Block1966[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame01Block1966_checked

theorem rawFrame01Block1967_adjacent_checked : adjacentBlockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) (familyProgram 1) rawFrame01Block1967=true := by decide +kernel
theorem rawFrame01Block1967_checked : blockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) rawFrame01Block1967=true := adjacent_block_sound 1 (by decide) rawFrame01Block1967 rawFrame01Block1967_adjacent_checked
theorem rawFrame01Block1967_size_checked : (rawFrame01Block1967.size==256)=true := by decide +kernel
theorem rawFrame01Block1967_boundary_checked : decide (rawFrame01Block1966[rawFrame01Block1966.size-1]!.singletonWord < rawFrame01Block1967[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame01Block1967_checked

theorem rawFrame01Block1968_adjacent_checked : adjacentBlockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) (familyProgram 1) rawFrame01Block1968=true := by decide +kernel
theorem rawFrame01Block1968_checked : blockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) rawFrame01Block1968=true := adjacent_block_sound 1 (by decide) rawFrame01Block1968 rawFrame01Block1968_adjacent_checked
theorem rawFrame01Block1968_size_checked : (rawFrame01Block1968.size==256)=true := by decide +kernel
theorem rawFrame01Block1968_boundary_checked : decide (rawFrame01Block1967[rawFrame01Block1967.size-1]!.singletonWord < rawFrame01Block1968[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame01Block1968_checked

theorem rawFrame01Block1969_adjacent_checked : adjacentBlockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) (familyProgram 1) rawFrame01Block1969=true := by decide +kernel
theorem rawFrame01Block1969_checked : blockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) rawFrame01Block1969=true := adjacent_block_sound 1 (by decide) rawFrame01Block1969 rawFrame01Block1969_adjacent_checked
theorem rawFrame01Block1969_size_checked : (rawFrame01Block1969.size==256)=true := by decide +kernel
theorem rawFrame01Block1969_boundary_checked : decide (rawFrame01Block1968[rawFrame01Block1968.size-1]!.singletonWord < rawFrame01Block1969[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame01Block1969_checked

theorem rawFrame01Block1970_adjacent_checked : adjacentBlockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) (familyProgram 1) rawFrame01Block1970=true := by decide +kernel
theorem rawFrame01Block1970_checked : blockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) rawFrame01Block1970=true := adjacent_block_sound 1 (by decide) rawFrame01Block1970 rawFrame01Block1970_adjacent_checked
theorem rawFrame01Block1970_size_checked : (rawFrame01Block1970.size==256)=true := by decide +kernel
theorem rawFrame01Block1970_boundary_checked : decide (rawFrame01Block1969[rawFrame01Block1969.size-1]!.singletonWord < rawFrame01Block1970[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame01Block1970_checked

theorem rawFrame01Block1971_adjacent_checked : adjacentBlockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) (familyProgram 1) rawFrame01Block1971=true := by decide +kernel
theorem rawFrame01Block1971_checked : blockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) rawFrame01Block1971=true := adjacent_block_sound 1 (by decide) rawFrame01Block1971 rawFrame01Block1971_adjacent_checked
theorem rawFrame01Block1971_size_checked : (rawFrame01Block1971.size==256)=true := by decide +kernel
theorem rawFrame01Block1971_boundary_checked : decide (rawFrame01Block1970[rawFrame01Block1970.size-1]!.singletonWord < rawFrame01Block1971[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame01Block1971_checked

theorem rawFrame01Block1972_adjacent_checked : adjacentBlockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) (familyProgram 1) rawFrame01Block1972=true := by decide +kernel
theorem rawFrame01Block1972_checked : blockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) rawFrame01Block1972=true := adjacent_block_sound 1 (by decide) rawFrame01Block1972 rawFrame01Block1972_adjacent_checked
theorem rawFrame01Block1972_size_checked : (rawFrame01Block1972.size==256)=true := by decide +kernel
theorem rawFrame01Block1972_boundary_checked : decide (rawFrame01Block1971[rawFrame01Block1971.size-1]!.singletonWord < rawFrame01Block1972[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame01Block1972_checked

theorem rawFrame01Block1973_adjacent_checked : adjacentBlockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) (familyProgram 1) rawFrame01Block1973=true := by decide +kernel
theorem rawFrame01Block1973_checked : blockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) rawFrame01Block1973=true := adjacent_block_sound 1 (by decide) rawFrame01Block1973 rawFrame01Block1973_adjacent_checked
theorem rawFrame01Block1973_size_checked : (rawFrame01Block1973.size==256)=true := by decide +kernel
theorem rawFrame01Block1973_boundary_checked : decide (rawFrame01Block1972[rawFrame01Block1972.size-1]!.singletonWord < rawFrame01Block1973[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame01Block1973_checked

theorem rawFrame01Block1974_adjacent_checked : adjacentBlockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) (familyProgram 1) rawFrame01Block1974=true := by decide +kernel
theorem rawFrame01Block1974_checked : blockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) rawFrame01Block1974=true := adjacent_block_sound 1 (by decide) rawFrame01Block1974 rawFrame01Block1974_adjacent_checked
theorem rawFrame01Block1974_size_checked : (rawFrame01Block1974.size==256)=true := by decide +kernel
theorem rawFrame01Block1974_boundary_checked : decide (rawFrame01Block1973[rawFrame01Block1973.size-1]!.singletonWord < rawFrame01Block1974[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame01Block1974_checked

theorem rawFrame01Block1975_adjacent_checked : adjacentBlockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) (familyProgram 1) rawFrame01Block1975=true := by decide +kernel
theorem rawFrame01Block1975_checked : blockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) rawFrame01Block1975=true := adjacent_block_sound 1 (by decide) rawFrame01Block1975 rawFrame01Block1975_adjacent_checked
theorem rawFrame01Block1975_size_checked : (rawFrame01Block1975.size==256)=true := by decide +kernel
theorem rawFrame01Block1975_boundary_checked : decide (rawFrame01Block1974[rawFrame01Block1974.size-1]!.singletonWord < rawFrame01Block1975[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame01Block1975_checked

theorem rawFrame01Block1976_adjacent_checked : adjacentBlockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) (familyProgram 1) rawFrame01Block1976=true := by decide +kernel
theorem rawFrame01Block1976_checked : blockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) rawFrame01Block1976=true := adjacent_block_sound 1 (by decide) rawFrame01Block1976 rawFrame01Block1976_adjacent_checked
theorem rawFrame01Block1976_size_checked : (rawFrame01Block1976.size==256)=true := by decide +kernel
theorem rawFrame01Block1976_boundary_checked : decide (rawFrame01Block1975[rawFrame01Block1975.size-1]!.singletonWord < rawFrame01Block1976[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame01Block1976_checked

theorem rawFrame01Block1977_adjacent_checked : adjacentBlockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) (familyProgram 1) rawFrame01Block1977=true := by decide +kernel
theorem rawFrame01Block1977_checked : blockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) rawFrame01Block1977=true := adjacent_block_sound 1 (by decide) rawFrame01Block1977 rawFrame01Block1977_adjacent_checked
theorem rawFrame01Block1977_size_checked : (rawFrame01Block1977.size==256)=true := by decide +kernel
theorem rawFrame01Block1977_boundary_checked : decide (rawFrame01Block1976[rawFrame01Block1976.size-1]!.singletonWord < rawFrame01Block1977[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame01Block1977_checked

theorem rawFrame01Block1978_adjacent_checked : adjacentBlockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) (familyProgram 1) rawFrame01Block1978=true := by decide +kernel
theorem rawFrame01Block1978_checked : blockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) rawFrame01Block1978=true := adjacent_block_sound 1 (by decide) rawFrame01Block1978 rawFrame01Block1978_adjacent_checked
theorem rawFrame01Block1978_size_checked : (rawFrame01Block1978.size==256)=true := by decide +kernel
theorem rawFrame01Block1978_boundary_checked : decide (rawFrame01Block1977[rawFrame01Block1977.size-1]!.singletonWord < rawFrame01Block1978[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame01Block1978_checked

theorem rawFrame01Block1979_adjacent_checked : adjacentBlockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) (familyProgram 1) rawFrame01Block1979=true := by decide +kernel
theorem rawFrame01Block1979_checked : blockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) rawFrame01Block1979=true := adjacent_block_sound 1 (by decide) rawFrame01Block1979 rawFrame01Block1979_adjacent_checked
theorem rawFrame01Block1979_size_checked : (rawFrame01Block1979.size==256)=true := by decide +kernel
theorem rawFrame01Block1979_boundary_checked : decide (rawFrame01Block1978[rawFrame01Block1978.size-1]!.singletonWord < rawFrame01Block1979[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame01Block1979_checked

theorem rawFrame01Block1980_adjacent_checked : adjacentBlockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) (familyProgram 1) rawFrame01Block1980=true := by decide +kernel
theorem rawFrame01Block1980_checked : blockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) rawFrame01Block1980=true := adjacent_block_sound 1 (by decide) rawFrame01Block1980 rawFrame01Block1980_adjacent_checked
theorem rawFrame01Block1980_size_checked : (rawFrame01Block1980.size==256)=true := by decide +kernel
theorem rawFrame01Block1980_boundary_checked : decide (rawFrame01Block1979[rawFrame01Block1979.size-1]!.singletonWord < rawFrame01Block1980[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame01Block1980_checked

theorem rawFrame01Block1981_adjacent_checked : adjacentBlockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) (familyProgram 1) rawFrame01Block1981=true := by decide +kernel
theorem rawFrame01Block1981_checked : blockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) rawFrame01Block1981=true := adjacent_block_sound 1 (by decide) rawFrame01Block1981 rawFrame01Block1981_adjacent_checked
theorem rawFrame01Block1981_size_checked : (rawFrame01Block1981.size==256)=true := by decide +kernel
theorem rawFrame01Block1981_boundary_checked : decide (rawFrame01Block1980[rawFrame01Block1980.size-1]!.singletonWord < rawFrame01Block1981[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame01Block1981_checked

theorem rawFrame01Block1982_adjacent_checked : adjacentBlockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) (familyProgram 1) rawFrame01Block1982=true := by decide +kernel
theorem rawFrame01Block1982_checked : blockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) rawFrame01Block1982=true := adjacent_block_sound 1 (by decide) rawFrame01Block1982 rawFrame01Block1982_adjacent_checked
theorem rawFrame01Block1982_size_checked : (rawFrame01Block1982.size==256)=true := by decide +kernel
theorem rawFrame01Block1982_boundary_checked : decide (rawFrame01Block1981[rawFrame01Block1981.size-1]!.singletonWord < rawFrame01Block1982[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame01Block1982_checked

theorem rawFrame01Block1983_adjacent_checked : adjacentBlockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) (familyProgram 1) rawFrame01Block1983=true := by decide +kernel
theorem rawFrame01Block1983_checked : blockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) rawFrame01Block1983=true := adjacent_block_sound 1 (by decide) rawFrame01Block1983 rawFrame01Block1983_adjacent_checked
theorem rawFrame01Block1983_size_checked : (rawFrame01Block1983.size==256)=true := by decide +kernel
theorem rawFrame01Block1983_boundary_checked : decide (rawFrame01Block1982[rawFrame01Block1982.size-1]!.singletonWord < rawFrame01Block1983[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame01Block1983_checked

end TanukiP62.RawSyndromeCover.CertificateData
