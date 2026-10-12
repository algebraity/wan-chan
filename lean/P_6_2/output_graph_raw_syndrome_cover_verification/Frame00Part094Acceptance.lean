import P_6_2.output_graph_raw_syndrome_cover_verification.Frame00Part094
import P_6_2.output_graph_raw_syndrome_cover_verification.Frames
import P_6_2.output_graph_raw_syndrome_cover_verification.NormalizedTargets
import P_6_2.output_graph_raw_syndrome_cover_verification.Checks
import P_6_2.output_graph_raw_syndrome_cover_verification.AdjacentListEvaluation
import P_6_2.output_graph_raw_syndrome_cover_verification.Frame00Part093
namespace TanukiP62.RawSyndromeCover.CertificateData
open CoordinateSwapEvaluation
set_option maxHeartbeats 0
set_option maxRecDepth 100000

theorem rawFrame00Block3008_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block3008=true := by decide +kernel
theorem rawFrame00Block3008_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block3008=true := adjacent_block_sound 0 (by decide) rawFrame00Block3008 rawFrame00Block3008_adjacent_checked
theorem rawFrame00Block3008_size_checked : (rawFrame00Block3008.size==256)=true := by decide +kernel
theorem rawFrame00Block3008_boundary_checked : decide (rawFrame00Block3007[rawFrame00Block3007.size-1]!.singletonWord < rawFrame00Block3008[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block3008_checked

theorem rawFrame00Block3009_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block3009=true := by decide +kernel
theorem rawFrame00Block3009_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block3009=true := adjacent_block_sound 0 (by decide) rawFrame00Block3009 rawFrame00Block3009_adjacent_checked
theorem rawFrame00Block3009_size_checked : (rawFrame00Block3009.size==256)=true := by decide +kernel
theorem rawFrame00Block3009_boundary_checked : decide (rawFrame00Block3008[rawFrame00Block3008.size-1]!.singletonWord < rawFrame00Block3009[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block3009_checked

theorem rawFrame00Block3010_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block3010=true := by decide +kernel
theorem rawFrame00Block3010_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block3010=true := adjacent_block_sound 0 (by decide) rawFrame00Block3010 rawFrame00Block3010_adjacent_checked
theorem rawFrame00Block3010_size_checked : (rawFrame00Block3010.size==256)=true := by decide +kernel
theorem rawFrame00Block3010_boundary_checked : decide (rawFrame00Block3009[rawFrame00Block3009.size-1]!.singletonWord < rawFrame00Block3010[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block3010_checked

theorem rawFrame00Block3011_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block3011=true := by decide +kernel
theorem rawFrame00Block3011_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block3011=true := adjacent_block_sound 0 (by decide) rawFrame00Block3011 rawFrame00Block3011_adjacent_checked
theorem rawFrame00Block3011_size_checked : (rawFrame00Block3011.size==256)=true := by decide +kernel
theorem rawFrame00Block3011_boundary_checked : decide (rawFrame00Block3010[rawFrame00Block3010.size-1]!.singletonWord < rawFrame00Block3011[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block3011_checked

theorem rawFrame00Block3012_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block3012=true := by decide +kernel
theorem rawFrame00Block3012_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block3012=true := adjacent_block_sound 0 (by decide) rawFrame00Block3012 rawFrame00Block3012_adjacent_checked
theorem rawFrame00Block3012_size_checked : (rawFrame00Block3012.size==256)=true := by decide +kernel
theorem rawFrame00Block3012_boundary_checked : decide (rawFrame00Block3011[rawFrame00Block3011.size-1]!.singletonWord < rawFrame00Block3012[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block3012_checked

theorem rawFrame00Block3013_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block3013=true := by decide +kernel
theorem rawFrame00Block3013_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block3013=true := adjacent_block_sound 0 (by decide) rawFrame00Block3013 rawFrame00Block3013_adjacent_checked
theorem rawFrame00Block3013_size_checked : (rawFrame00Block3013.size==256)=true := by decide +kernel
theorem rawFrame00Block3013_boundary_checked : decide (rawFrame00Block3012[rawFrame00Block3012.size-1]!.singletonWord < rawFrame00Block3013[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block3013_checked

theorem rawFrame00Block3014_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block3014=true := by decide +kernel
theorem rawFrame00Block3014_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block3014=true := adjacent_block_sound 0 (by decide) rawFrame00Block3014 rawFrame00Block3014_adjacent_checked
theorem rawFrame00Block3014_size_checked : (rawFrame00Block3014.size==256)=true := by decide +kernel
theorem rawFrame00Block3014_boundary_checked : decide (rawFrame00Block3013[rawFrame00Block3013.size-1]!.singletonWord < rawFrame00Block3014[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block3014_checked

theorem rawFrame00Block3015_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block3015=true := by decide +kernel
theorem rawFrame00Block3015_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block3015=true := adjacent_block_sound 0 (by decide) rawFrame00Block3015 rawFrame00Block3015_adjacent_checked
theorem rawFrame00Block3015_size_checked : (rawFrame00Block3015.size==256)=true := by decide +kernel
theorem rawFrame00Block3015_boundary_checked : decide (rawFrame00Block3014[rawFrame00Block3014.size-1]!.singletonWord < rawFrame00Block3015[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block3015_checked

theorem rawFrame00Block3016_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block3016=true := by decide +kernel
theorem rawFrame00Block3016_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block3016=true := adjacent_block_sound 0 (by decide) rawFrame00Block3016 rawFrame00Block3016_adjacent_checked
theorem rawFrame00Block3016_size_checked : (rawFrame00Block3016.size==256)=true := by decide +kernel
theorem rawFrame00Block3016_boundary_checked : decide (rawFrame00Block3015[rawFrame00Block3015.size-1]!.singletonWord < rawFrame00Block3016[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block3016_checked

theorem rawFrame00Block3017_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block3017=true := by decide +kernel
theorem rawFrame00Block3017_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block3017=true := adjacent_block_sound 0 (by decide) rawFrame00Block3017 rawFrame00Block3017_adjacent_checked
theorem rawFrame00Block3017_size_checked : (rawFrame00Block3017.size==256)=true := by decide +kernel
theorem rawFrame00Block3017_boundary_checked : decide (rawFrame00Block3016[rawFrame00Block3016.size-1]!.singletonWord < rawFrame00Block3017[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block3017_checked

theorem rawFrame00Block3018_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block3018=true := by decide +kernel
theorem rawFrame00Block3018_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block3018=true := adjacent_block_sound 0 (by decide) rawFrame00Block3018 rawFrame00Block3018_adjacent_checked
theorem rawFrame00Block3018_size_checked : (rawFrame00Block3018.size==256)=true := by decide +kernel
theorem rawFrame00Block3018_boundary_checked : decide (rawFrame00Block3017[rawFrame00Block3017.size-1]!.singletonWord < rawFrame00Block3018[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block3018_checked

theorem rawFrame00Block3019_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block3019=true := by decide +kernel
theorem rawFrame00Block3019_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block3019=true := adjacent_block_sound 0 (by decide) rawFrame00Block3019 rawFrame00Block3019_adjacent_checked
theorem rawFrame00Block3019_size_checked : (rawFrame00Block3019.size==256)=true := by decide +kernel
theorem rawFrame00Block3019_boundary_checked : decide (rawFrame00Block3018[rawFrame00Block3018.size-1]!.singletonWord < rawFrame00Block3019[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block3019_checked

theorem rawFrame00Block3020_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block3020=true := by decide +kernel
theorem rawFrame00Block3020_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block3020=true := adjacent_block_sound 0 (by decide) rawFrame00Block3020 rawFrame00Block3020_adjacent_checked
theorem rawFrame00Block3020_size_checked : (rawFrame00Block3020.size==256)=true := by decide +kernel
theorem rawFrame00Block3020_boundary_checked : decide (rawFrame00Block3019[rawFrame00Block3019.size-1]!.singletonWord < rawFrame00Block3020[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block3020_checked

theorem rawFrame00Block3021_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block3021=true := by decide +kernel
theorem rawFrame00Block3021_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block3021=true := adjacent_block_sound 0 (by decide) rawFrame00Block3021 rawFrame00Block3021_adjacent_checked
theorem rawFrame00Block3021_size_checked : (rawFrame00Block3021.size==256)=true := by decide +kernel
theorem rawFrame00Block3021_boundary_checked : decide (rawFrame00Block3020[rawFrame00Block3020.size-1]!.singletonWord < rawFrame00Block3021[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block3021_checked

theorem rawFrame00Block3022_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block3022=true := by decide +kernel
theorem rawFrame00Block3022_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block3022=true := adjacent_block_sound 0 (by decide) rawFrame00Block3022 rawFrame00Block3022_adjacent_checked
theorem rawFrame00Block3022_size_checked : (rawFrame00Block3022.size==256)=true := by decide +kernel
theorem rawFrame00Block3022_boundary_checked : decide (rawFrame00Block3021[rawFrame00Block3021.size-1]!.singletonWord < rawFrame00Block3022[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block3022_checked

theorem rawFrame00Block3023_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block3023=true := by decide +kernel
theorem rawFrame00Block3023_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block3023=true := adjacent_block_sound 0 (by decide) rawFrame00Block3023 rawFrame00Block3023_adjacent_checked
theorem rawFrame00Block3023_size_checked : (rawFrame00Block3023.size==256)=true := by decide +kernel
theorem rawFrame00Block3023_boundary_checked : decide (rawFrame00Block3022[rawFrame00Block3022.size-1]!.singletonWord < rawFrame00Block3023[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block3023_checked

theorem rawFrame00Block3024_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block3024=true := by decide +kernel
theorem rawFrame00Block3024_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block3024=true := adjacent_block_sound 0 (by decide) rawFrame00Block3024 rawFrame00Block3024_adjacent_checked
theorem rawFrame00Block3024_size_checked : (rawFrame00Block3024.size==256)=true := by decide +kernel
theorem rawFrame00Block3024_boundary_checked : decide (rawFrame00Block3023[rawFrame00Block3023.size-1]!.singletonWord < rawFrame00Block3024[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block3024_checked

theorem rawFrame00Block3025_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block3025=true := by decide +kernel
theorem rawFrame00Block3025_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block3025=true := adjacent_block_sound 0 (by decide) rawFrame00Block3025 rawFrame00Block3025_adjacent_checked
theorem rawFrame00Block3025_size_checked : (rawFrame00Block3025.size==256)=true := by decide +kernel
theorem rawFrame00Block3025_boundary_checked : decide (rawFrame00Block3024[rawFrame00Block3024.size-1]!.singletonWord < rawFrame00Block3025[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block3025_checked

theorem rawFrame00Block3026_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block3026=true := by decide +kernel
theorem rawFrame00Block3026_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block3026=true := adjacent_block_sound 0 (by decide) rawFrame00Block3026 rawFrame00Block3026_adjacent_checked
theorem rawFrame00Block3026_size_checked : (rawFrame00Block3026.size==256)=true := by decide +kernel
theorem rawFrame00Block3026_boundary_checked : decide (rawFrame00Block3025[rawFrame00Block3025.size-1]!.singletonWord < rawFrame00Block3026[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block3026_checked

theorem rawFrame00Block3027_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block3027=true := by decide +kernel
theorem rawFrame00Block3027_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block3027=true := adjacent_block_sound 0 (by decide) rawFrame00Block3027 rawFrame00Block3027_adjacent_checked
theorem rawFrame00Block3027_size_checked : (rawFrame00Block3027.size==256)=true := by decide +kernel
theorem rawFrame00Block3027_boundary_checked : decide (rawFrame00Block3026[rawFrame00Block3026.size-1]!.singletonWord < rawFrame00Block3027[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block3027_checked

theorem rawFrame00Block3028_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block3028=true := by decide +kernel
theorem rawFrame00Block3028_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block3028=true := adjacent_block_sound 0 (by decide) rawFrame00Block3028 rawFrame00Block3028_adjacent_checked
theorem rawFrame00Block3028_size_checked : (rawFrame00Block3028.size==256)=true := by decide +kernel
theorem rawFrame00Block3028_boundary_checked : decide (rawFrame00Block3027[rawFrame00Block3027.size-1]!.singletonWord < rawFrame00Block3028[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block3028_checked

theorem rawFrame00Block3029_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block3029=true := by decide +kernel
theorem rawFrame00Block3029_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block3029=true := adjacent_block_sound 0 (by decide) rawFrame00Block3029 rawFrame00Block3029_adjacent_checked
theorem rawFrame00Block3029_size_checked : (rawFrame00Block3029.size==256)=true := by decide +kernel
theorem rawFrame00Block3029_boundary_checked : decide (rawFrame00Block3028[rawFrame00Block3028.size-1]!.singletonWord < rawFrame00Block3029[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block3029_checked

theorem rawFrame00Block3030_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block3030=true := by decide +kernel
theorem rawFrame00Block3030_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block3030=true := adjacent_block_sound 0 (by decide) rawFrame00Block3030 rawFrame00Block3030_adjacent_checked
theorem rawFrame00Block3030_size_checked : (rawFrame00Block3030.size==256)=true := by decide +kernel
theorem rawFrame00Block3030_boundary_checked : decide (rawFrame00Block3029[rawFrame00Block3029.size-1]!.singletonWord < rawFrame00Block3030[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block3030_checked

theorem rawFrame00Block3031_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block3031=true := by decide +kernel
theorem rawFrame00Block3031_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block3031=true := adjacent_block_sound 0 (by decide) rawFrame00Block3031 rawFrame00Block3031_adjacent_checked
theorem rawFrame00Block3031_size_checked : (rawFrame00Block3031.size==256)=true := by decide +kernel
theorem rawFrame00Block3031_boundary_checked : decide (rawFrame00Block3030[rawFrame00Block3030.size-1]!.singletonWord < rawFrame00Block3031[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block3031_checked

theorem rawFrame00Block3032_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block3032=true := by decide +kernel
theorem rawFrame00Block3032_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block3032=true := adjacent_block_sound 0 (by decide) rawFrame00Block3032 rawFrame00Block3032_adjacent_checked
theorem rawFrame00Block3032_size_checked : (rawFrame00Block3032.size==256)=true := by decide +kernel
theorem rawFrame00Block3032_boundary_checked : decide (rawFrame00Block3031[rawFrame00Block3031.size-1]!.singletonWord < rawFrame00Block3032[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block3032_checked

theorem rawFrame00Block3033_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block3033=true := by decide +kernel
theorem rawFrame00Block3033_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block3033=true := adjacent_block_sound 0 (by decide) rawFrame00Block3033 rawFrame00Block3033_adjacent_checked
theorem rawFrame00Block3033_size_checked : (rawFrame00Block3033.size==256)=true := by decide +kernel
theorem rawFrame00Block3033_boundary_checked : decide (rawFrame00Block3032[rawFrame00Block3032.size-1]!.singletonWord < rawFrame00Block3033[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block3033_checked

theorem rawFrame00Block3034_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block3034=true := by decide +kernel
theorem rawFrame00Block3034_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block3034=true := adjacent_block_sound 0 (by decide) rawFrame00Block3034 rawFrame00Block3034_adjacent_checked
theorem rawFrame00Block3034_size_checked : (rawFrame00Block3034.size==256)=true := by decide +kernel
theorem rawFrame00Block3034_boundary_checked : decide (rawFrame00Block3033[rawFrame00Block3033.size-1]!.singletonWord < rawFrame00Block3034[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block3034_checked

theorem rawFrame00Block3035_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block3035=true := by decide +kernel
theorem rawFrame00Block3035_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block3035=true := adjacent_block_sound 0 (by decide) rawFrame00Block3035 rawFrame00Block3035_adjacent_checked
theorem rawFrame00Block3035_size_checked : (rawFrame00Block3035.size==256)=true := by decide +kernel
theorem rawFrame00Block3035_boundary_checked : decide (rawFrame00Block3034[rawFrame00Block3034.size-1]!.singletonWord < rawFrame00Block3035[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block3035_checked

theorem rawFrame00Block3036_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block3036=true := by decide +kernel
theorem rawFrame00Block3036_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block3036=true := adjacent_block_sound 0 (by decide) rawFrame00Block3036 rawFrame00Block3036_adjacent_checked
theorem rawFrame00Block3036_size_checked : (rawFrame00Block3036.size==256)=true := by decide +kernel
theorem rawFrame00Block3036_boundary_checked : decide (rawFrame00Block3035[rawFrame00Block3035.size-1]!.singletonWord < rawFrame00Block3036[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block3036_checked

theorem rawFrame00Block3037_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block3037=true := by decide +kernel
theorem rawFrame00Block3037_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block3037=true := adjacent_block_sound 0 (by decide) rawFrame00Block3037 rawFrame00Block3037_adjacent_checked
theorem rawFrame00Block3037_size_checked : (rawFrame00Block3037.size==256)=true := by decide +kernel
theorem rawFrame00Block3037_boundary_checked : decide (rawFrame00Block3036[rawFrame00Block3036.size-1]!.singletonWord < rawFrame00Block3037[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block3037_checked

theorem rawFrame00Block3038_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block3038=true := by decide +kernel
theorem rawFrame00Block3038_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block3038=true := adjacent_block_sound 0 (by decide) rawFrame00Block3038 rawFrame00Block3038_adjacent_checked
theorem rawFrame00Block3038_size_checked : (rawFrame00Block3038.size==256)=true := by decide +kernel
theorem rawFrame00Block3038_boundary_checked : decide (rawFrame00Block3037[rawFrame00Block3037.size-1]!.singletonWord < rawFrame00Block3038[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block3038_checked

theorem rawFrame00Block3039_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block3039=true := by decide +kernel
theorem rawFrame00Block3039_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block3039=true := adjacent_block_sound 0 (by decide) rawFrame00Block3039 rawFrame00Block3039_adjacent_checked
theorem rawFrame00Block3039_size_checked : (rawFrame00Block3039.size==256)=true := by decide +kernel
theorem rawFrame00Block3039_boundary_checked : decide (rawFrame00Block3038[rawFrame00Block3038.size-1]!.singletonWord < rawFrame00Block3039[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block3039_checked

end TanukiP62.RawSyndromeCover.CertificateData
