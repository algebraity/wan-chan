import P_6_2.output_graph_raw_syndrome_cover_verification.Frame01Part063
import P_6_2.output_graph_raw_syndrome_cover_verification.Frames
import P_6_2.output_graph_raw_syndrome_cover_verification.NormalizedTargets
import P_6_2.output_graph_raw_syndrome_cover_verification.Checks
import P_6_2.output_graph_raw_syndrome_cover_verification.AdjacentListEvaluation
import P_6_2.output_graph_raw_syndrome_cover_verification.Frame01Part062
namespace TanukiP62.RawSyndromeCover.CertificateData
open CoordinateSwapEvaluation
set_option maxHeartbeats 0
set_option maxRecDepth 100000

theorem rawFrame01Block2016_adjacent_checked : adjacentBlockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) (familyProgram 1) rawFrame01Block2016=true := by decide +kernel
theorem rawFrame01Block2016_checked : blockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) rawFrame01Block2016=true := adjacent_block_sound 1 (by decide) rawFrame01Block2016 rawFrame01Block2016_adjacent_checked
theorem rawFrame01Block2016_size_checked : (rawFrame01Block2016.size==256)=true := by decide +kernel
theorem rawFrame01Block2016_boundary_checked : decide (rawFrame01Block2015[rawFrame01Block2015.size-1]!.singletonWord < rawFrame01Block2016[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame01Block2016_checked

theorem rawFrame01Block2017_adjacent_checked : adjacentBlockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) (familyProgram 1) rawFrame01Block2017=true := by decide +kernel
theorem rawFrame01Block2017_checked : blockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) rawFrame01Block2017=true := adjacent_block_sound 1 (by decide) rawFrame01Block2017 rawFrame01Block2017_adjacent_checked
theorem rawFrame01Block2017_size_checked : (rawFrame01Block2017.size==256)=true := by decide +kernel
theorem rawFrame01Block2017_boundary_checked : decide (rawFrame01Block2016[rawFrame01Block2016.size-1]!.singletonWord < rawFrame01Block2017[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame01Block2017_checked

theorem rawFrame01Block2018_adjacent_checked : adjacentBlockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) (familyProgram 1) rawFrame01Block2018=true := by decide +kernel
theorem rawFrame01Block2018_checked : blockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) rawFrame01Block2018=true := adjacent_block_sound 1 (by decide) rawFrame01Block2018 rawFrame01Block2018_adjacent_checked
theorem rawFrame01Block2018_size_checked : (rawFrame01Block2018.size==256)=true := by decide +kernel
theorem rawFrame01Block2018_boundary_checked : decide (rawFrame01Block2017[rawFrame01Block2017.size-1]!.singletonWord < rawFrame01Block2018[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame01Block2018_checked

theorem rawFrame01Block2019_adjacent_checked : adjacentBlockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) (familyProgram 1) rawFrame01Block2019=true := by decide +kernel
theorem rawFrame01Block2019_checked : blockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) rawFrame01Block2019=true := adjacent_block_sound 1 (by decide) rawFrame01Block2019 rawFrame01Block2019_adjacent_checked
theorem rawFrame01Block2019_size_checked : (rawFrame01Block2019.size==256)=true := by decide +kernel
theorem rawFrame01Block2019_boundary_checked : decide (rawFrame01Block2018[rawFrame01Block2018.size-1]!.singletonWord < rawFrame01Block2019[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame01Block2019_checked

theorem rawFrame01Block2020_adjacent_checked : adjacentBlockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) (familyProgram 1) rawFrame01Block2020=true := by decide +kernel
theorem rawFrame01Block2020_checked : blockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) rawFrame01Block2020=true := adjacent_block_sound 1 (by decide) rawFrame01Block2020 rawFrame01Block2020_adjacent_checked
theorem rawFrame01Block2020_size_checked : (rawFrame01Block2020.size==256)=true := by decide +kernel
theorem rawFrame01Block2020_boundary_checked : decide (rawFrame01Block2019[rawFrame01Block2019.size-1]!.singletonWord < rawFrame01Block2020[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame01Block2020_checked

theorem rawFrame01Block2021_adjacent_checked : adjacentBlockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) (familyProgram 1) rawFrame01Block2021=true := by decide +kernel
theorem rawFrame01Block2021_checked : blockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) rawFrame01Block2021=true := adjacent_block_sound 1 (by decide) rawFrame01Block2021 rawFrame01Block2021_adjacent_checked
theorem rawFrame01Block2021_size_checked : (rawFrame01Block2021.size==256)=true := by decide +kernel
theorem rawFrame01Block2021_boundary_checked : decide (rawFrame01Block2020[rawFrame01Block2020.size-1]!.singletonWord < rawFrame01Block2021[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame01Block2021_checked

theorem rawFrame01Block2022_adjacent_checked : adjacentBlockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) (familyProgram 1) rawFrame01Block2022=true := by decide +kernel
theorem rawFrame01Block2022_checked : blockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) rawFrame01Block2022=true := adjacent_block_sound 1 (by decide) rawFrame01Block2022 rawFrame01Block2022_adjacent_checked
theorem rawFrame01Block2022_size_checked : (rawFrame01Block2022.size==256)=true := by decide +kernel
theorem rawFrame01Block2022_boundary_checked : decide (rawFrame01Block2021[rawFrame01Block2021.size-1]!.singletonWord < rawFrame01Block2022[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame01Block2022_checked

theorem rawFrame01Block2023_adjacent_checked : adjacentBlockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) (familyProgram 1) rawFrame01Block2023=true := by decide +kernel
theorem rawFrame01Block2023_checked : blockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) rawFrame01Block2023=true := adjacent_block_sound 1 (by decide) rawFrame01Block2023 rawFrame01Block2023_adjacent_checked
theorem rawFrame01Block2023_size_checked : (rawFrame01Block2023.size==256)=true := by decide +kernel
theorem rawFrame01Block2023_boundary_checked : decide (rawFrame01Block2022[rawFrame01Block2022.size-1]!.singletonWord < rawFrame01Block2023[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame01Block2023_checked

theorem rawFrame01Block2024_adjacent_checked : adjacentBlockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) (familyProgram 1) rawFrame01Block2024=true := by decide +kernel
theorem rawFrame01Block2024_checked : blockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) rawFrame01Block2024=true := adjacent_block_sound 1 (by decide) rawFrame01Block2024 rawFrame01Block2024_adjacent_checked
theorem rawFrame01Block2024_size_checked : (rawFrame01Block2024.size==256)=true := by decide +kernel
theorem rawFrame01Block2024_boundary_checked : decide (rawFrame01Block2023[rawFrame01Block2023.size-1]!.singletonWord < rawFrame01Block2024[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame01Block2024_checked

theorem rawFrame01Block2025_adjacent_checked : adjacentBlockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) (familyProgram 1) rawFrame01Block2025=true := by decide +kernel
theorem rawFrame01Block2025_checked : blockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) rawFrame01Block2025=true := adjacent_block_sound 1 (by decide) rawFrame01Block2025 rawFrame01Block2025_adjacent_checked
theorem rawFrame01Block2025_size_checked : (rawFrame01Block2025.size==256)=true := by decide +kernel
theorem rawFrame01Block2025_boundary_checked : decide (rawFrame01Block2024[rawFrame01Block2024.size-1]!.singletonWord < rawFrame01Block2025[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame01Block2025_checked

theorem rawFrame01Block2026_adjacent_checked : adjacentBlockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) (familyProgram 1) rawFrame01Block2026=true := by decide +kernel
theorem rawFrame01Block2026_checked : blockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) rawFrame01Block2026=true := adjacent_block_sound 1 (by decide) rawFrame01Block2026 rawFrame01Block2026_adjacent_checked
theorem rawFrame01Block2026_size_checked : (rawFrame01Block2026.size==256)=true := by decide +kernel
theorem rawFrame01Block2026_boundary_checked : decide (rawFrame01Block2025[rawFrame01Block2025.size-1]!.singletonWord < rawFrame01Block2026[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame01Block2026_checked

theorem rawFrame01Block2027_adjacent_checked : adjacentBlockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) (familyProgram 1) rawFrame01Block2027=true := by decide +kernel
theorem rawFrame01Block2027_checked : blockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) rawFrame01Block2027=true := adjacent_block_sound 1 (by decide) rawFrame01Block2027 rawFrame01Block2027_adjacent_checked
theorem rawFrame01Block2027_size_checked : (rawFrame01Block2027.size==256)=true := by decide +kernel
theorem rawFrame01Block2027_boundary_checked : decide (rawFrame01Block2026[rawFrame01Block2026.size-1]!.singletonWord < rawFrame01Block2027[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame01Block2027_checked

theorem rawFrame01Block2028_adjacent_checked : adjacentBlockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) (familyProgram 1) rawFrame01Block2028=true := by decide +kernel
theorem rawFrame01Block2028_checked : blockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) rawFrame01Block2028=true := adjacent_block_sound 1 (by decide) rawFrame01Block2028 rawFrame01Block2028_adjacent_checked
theorem rawFrame01Block2028_size_checked : (rawFrame01Block2028.size==256)=true := by decide +kernel
theorem rawFrame01Block2028_boundary_checked : decide (rawFrame01Block2027[rawFrame01Block2027.size-1]!.singletonWord < rawFrame01Block2028[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame01Block2028_checked

theorem rawFrame01Block2029_adjacent_checked : adjacentBlockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) (familyProgram 1) rawFrame01Block2029=true := by decide +kernel
theorem rawFrame01Block2029_checked : blockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) rawFrame01Block2029=true := adjacent_block_sound 1 (by decide) rawFrame01Block2029 rawFrame01Block2029_adjacent_checked
theorem rawFrame01Block2029_size_checked : (rawFrame01Block2029.size==256)=true := by decide +kernel
theorem rawFrame01Block2029_boundary_checked : decide (rawFrame01Block2028[rawFrame01Block2028.size-1]!.singletonWord < rawFrame01Block2029[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame01Block2029_checked

theorem rawFrame01Block2030_adjacent_checked : adjacentBlockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) (familyProgram 1) rawFrame01Block2030=true := by decide +kernel
theorem rawFrame01Block2030_checked : blockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) rawFrame01Block2030=true := adjacent_block_sound 1 (by decide) rawFrame01Block2030 rawFrame01Block2030_adjacent_checked
theorem rawFrame01Block2030_size_checked : (rawFrame01Block2030.size==256)=true := by decide +kernel
theorem rawFrame01Block2030_boundary_checked : decide (rawFrame01Block2029[rawFrame01Block2029.size-1]!.singletonWord < rawFrame01Block2030[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame01Block2030_checked

theorem rawFrame01Block2031_adjacent_checked : adjacentBlockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) (familyProgram 1) rawFrame01Block2031=true := by decide +kernel
theorem rawFrame01Block2031_checked : blockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) rawFrame01Block2031=true := adjacent_block_sound 1 (by decide) rawFrame01Block2031 rawFrame01Block2031_adjacent_checked
theorem rawFrame01Block2031_size_checked : (rawFrame01Block2031.size==256)=true := by decide +kernel
theorem rawFrame01Block2031_boundary_checked : decide (rawFrame01Block2030[rawFrame01Block2030.size-1]!.singletonWord < rawFrame01Block2031[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame01Block2031_checked

theorem rawFrame01Block2032_adjacent_checked : adjacentBlockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) (familyProgram 1) rawFrame01Block2032=true := by decide +kernel
theorem rawFrame01Block2032_checked : blockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) rawFrame01Block2032=true := adjacent_block_sound 1 (by decide) rawFrame01Block2032 rawFrame01Block2032_adjacent_checked
theorem rawFrame01Block2032_size_checked : (rawFrame01Block2032.size==256)=true := by decide +kernel
theorem rawFrame01Block2032_boundary_checked : decide (rawFrame01Block2031[rawFrame01Block2031.size-1]!.singletonWord < rawFrame01Block2032[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame01Block2032_checked

theorem rawFrame01Block2033_adjacent_checked : adjacentBlockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) (familyProgram 1) rawFrame01Block2033=true := by decide +kernel
theorem rawFrame01Block2033_checked : blockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) rawFrame01Block2033=true := adjacent_block_sound 1 (by decide) rawFrame01Block2033 rawFrame01Block2033_adjacent_checked
theorem rawFrame01Block2033_size_checked : (rawFrame01Block2033.size==256)=true := by decide +kernel
theorem rawFrame01Block2033_boundary_checked : decide (rawFrame01Block2032[rawFrame01Block2032.size-1]!.singletonWord < rawFrame01Block2033[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame01Block2033_checked

theorem rawFrame01Block2034_adjacent_checked : adjacentBlockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) (familyProgram 1) rawFrame01Block2034=true := by decide +kernel
theorem rawFrame01Block2034_checked : blockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) rawFrame01Block2034=true := adjacent_block_sound 1 (by decide) rawFrame01Block2034 rawFrame01Block2034_adjacent_checked
theorem rawFrame01Block2034_size_checked : (rawFrame01Block2034.size==256)=true := by decide +kernel
theorem rawFrame01Block2034_boundary_checked : decide (rawFrame01Block2033[rawFrame01Block2033.size-1]!.singletonWord < rawFrame01Block2034[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame01Block2034_checked

theorem rawFrame01Block2035_adjacent_checked : adjacentBlockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) (familyProgram 1) rawFrame01Block2035=true := by decide +kernel
theorem rawFrame01Block2035_checked : blockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) rawFrame01Block2035=true := adjacent_block_sound 1 (by decide) rawFrame01Block2035 rawFrame01Block2035_adjacent_checked
theorem rawFrame01Block2035_size_checked : (rawFrame01Block2035.size==256)=true := by decide +kernel
theorem rawFrame01Block2035_boundary_checked : decide (rawFrame01Block2034[rawFrame01Block2034.size-1]!.singletonWord < rawFrame01Block2035[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame01Block2035_checked

theorem rawFrame01Block2036_adjacent_checked : adjacentBlockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) (familyProgram 1) rawFrame01Block2036=true := by decide +kernel
theorem rawFrame01Block2036_checked : blockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) rawFrame01Block2036=true := adjacent_block_sound 1 (by decide) rawFrame01Block2036 rawFrame01Block2036_adjacent_checked
theorem rawFrame01Block2036_size_checked : (rawFrame01Block2036.size==256)=true := by decide +kernel
theorem rawFrame01Block2036_boundary_checked : decide (rawFrame01Block2035[rawFrame01Block2035.size-1]!.singletonWord < rawFrame01Block2036[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame01Block2036_checked

theorem rawFrame01Block2037_adjacent_checked : adjacentBlockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) (familyProgram 1) rawFrame01Block2037=true := by decide +kernel
theorem rawFrame01Block2037_checked : blockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) rawFrame01Block2037=true := adjacent_block_sound 1 (by decide) rawFrame01Block2037 rawFrame01Block2037_adjacent_checked
theorem rawFrame01Block2037_size_checked : (rawFrame01Block2037.size==256)=true := by decide +kernel
theorem rawFrame01Block2037_boundary_checked : decide (rawFrame01Block2036[rawFrame01Block2036.size-1]!.singletonWord < rawFrame01Block2037[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame01Block2037_checked

theorem rawFrame01Block2038_adjacent_checked : adjacentBlockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) (familyProgram 1) rawFrame01Block2038=true := by decide +kernel
theorem rawFrame01Block2038_checked : blockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) rawFrame01Block2038=true := adjacent_block_sound 1 (by decide) rawFrame01Block2038 rawFrame01Block2038_adjacent_checked
theorem rawFrame01Block2038_size_checked : (rawFrame01Block2038.size==256)=true := by decide +kernel
theorem rawFrame01Block2038_boundary_checked : decide (rawFrame01Block2037[rawFrame01Block2037.size-1]!.singletonWord < rawFrame01Block2038[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame01Block2038_checked

theorem rawFrame01Block2039_adjacent_checked : adjacentBlockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) (familyProgram 1) rawFrame01Block2039=true := by decide +kernel
theorem rawFrame01Block2039_checked : blockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) rawFrame01Block2039=true := adjacent_block_sound 1 (by decide) rawFrame01Block2039 rawFrame01Block2039_adjacent_checked
theorem rawFrame01Block2039_size_checked : (rawFrame01Block2039.size==256)=true := by decide +kernel
theorem rawFrame01Block2039_boundary_checked : decide (rawFrame01Block2038[rawFrame01Block2038.size-1]!.singletonWord < rawFrame01Block2039[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame01Block2039_checked

theorem rawFrame01Block2040_adjacent_checked : adjacentBlockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) (familyProgram 1) rawFrame01Block2040=true := by decide +kernel
theorem rawFrame01Block2040_checked : blockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) rawFrame01Block2040=true := adjacent_block_sound 1 (by decide) rawFrame01Block2040 rawFrame01Block2040_adjacent_checked
theorem rawFrame01Block2040_size_checked : (rawFrame01Block2040.size==256)=true := by decide +kernel
theorem rawFrame01Block2040_boundary_checked : decide (rawFrame01Block2039[rawFrame01Block2039.size-1]!.singletonWord < rawFrame01Block2040[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame01Block2040_checked

theorem rawFrame01Block2041_adjacent_checked : adjacentBlockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) (familyProgram 1) rawFrame01Block2041=true := by decide +kernel
theorem rawFrame01Block2041_checked : blockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) rawFrame01Block2041=true := adjacent_block_sound 1 (by decide) rawFrame01Block2041 rawFrame01Block2041_adjacent_checked
theorem rawFrame01Block2041_size_checked : (rawFrame01Block2041.size==256)=true := by decide +kernel
theorem rawFrame01Block2041_boundary_checked : decide (rawFrame01Block2040[rawFrame01Block2040.size-1]!.singletonWord < rawFrame01Block2041[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame01Block2041_checked

theorem rawFrame01Block2042_adjacent_checked : adjacentBlockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) (familyProgram 1) rawFrame01Block2042=true := by decide +kernel
theorem rawFrame01Block2042_checked : blockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) rawFrame01Block2042=true := adjacent_block_sound 1 (by decide) rawFrame01Block2042 rawFrame01Block2042_adjacent_checked
theorem rawFrame01Block2042_size_checked : (rawFrame01Block2042.size==256)=true := by decide +kernel
theorem rawFrame01Block2042_boundary_checked : decide (rawFrame01Block2041[rawFrame01Block2041.size-1]!.singletonWord < rawFrame01Block2042[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame01Block2042_checked

theorem rawFrame01Block2043_adjacent_checked : adjacentBlockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) (familyProgram 1) rawFrame01Block2043=true := by decide +kernel
theorem rawFrame01Block2043_checked : blockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) rawFrame01Block2043=true := adjacent_block_sound 1 (by decide) rawFrame01Block2043 rawFrame01Block2043_adjacent_checked
theorem rawFrame01Block2043_size_checked : (rawFrame01Block2043.size==256)=true := by decide +kernel
theorem rawFrame01Block2043_boundary_checked : decide (rawFrame01Block2042[rawFrame01Block2042.size-1]!.singletonWord < rawFrame01Block2043[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame01Block2043_checked

theorem rawFrame01Block2044_adjacent_checked : adjacentBlockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) (familyProgram 1) rawFrame01Block2044=true := by decide +kernel
theorem rawFrame01Block2044_checked : blockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) rawFrame01Block2044=true := adjacent_block_sound 1 (by decide) rawFrame01Block2044 rawFrame01Block2044_adjacent_checked
theorem rawFrame01Block2044_size_checked : (rawFrame01Block2044.size==256)=true := by decide +kernel
theorem rawFrame01Block2044_boundary_checked : decide (rawFrame01Block2043[rawFrame01Block2043.size-1]!.singletonWord < rawFrame01Block2044[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame01Block2044_checked

theorem rawFrame01Block2045_adjacent_checked : adjacentBlockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) (familyProgram 1) rawFrame01Block2045=true := by decide +kernel
theorem rawFrame01Block2045_checked : blockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) rawFrame01Block2045=true := adjacent_block_sound 1 (by decide) rawFrame01Block2045 rawFrame01Block2045_adjacent_checked
theorem rawFrame01Block2045_size_checked : (rawFrame01Block2045.size==256)=true := by decide +kernel
theorem rawFrame01Block2045_boundary_checked : decide (rawFrame01Block2044[rawFrame01Block2044.size-1]!.singletonWord < rawFrame01Block2045[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame01Block2045_checked

theorem rawFrame01Block2046_adjacent_checked : adjacentBlockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) (familyProgram 1) rawFrame01Block2046=true := by decide +kernel
theorem rawFrame01Block2046_checked : blockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) rawFrame01Block2046=true := adjacent_block_sound 1 (by decide) rawFrame01Block2046 rawFrame01Block2046_adjacent_checked
theorem rawFrame01Block2046_size_checked : (rawFrame01Block2046.size==256)=true := by decide +kernel
theorem rawFrame01Block2046_boundary_checked : decide (rawFrame01Block2045[rawFrame01Block2045.size-1]!.singletonWord < rawFrame01Block2046[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame01Block2046_checked

theorem rawFrame01Block2047_adjacent_checked : adjacentBlockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) (familyProgram 1) rawFrame01Block2047=true := by decide +kernel
theorem rawFrame01Block2047_checked : blockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) rawFrame01Block2047=true := adjacent_block_sound 1 (by decide) rawFrame01Block2047 rawFrame01Block2047_adjacent_checked
theorem rawFrame01Block2047_size_checked : (rawFrame01Block2047.size==256)=true := by decide +kernel
theorem rawFrame01Block2047_boundary_checked : decide (rawFrame01Block2046[rawFrame01Block2046.size-1]!.singletonWord < rawFrame01Block2047[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame01Block2047_checked

end TanukiP62.RawSyndromeCover.CertificateData
