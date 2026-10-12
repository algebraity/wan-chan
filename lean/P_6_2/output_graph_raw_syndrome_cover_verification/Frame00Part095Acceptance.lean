import P_6_2.output_graph_raw_syndrome_cover_verification.Frame00Part095
import P_6_2.output_graph_raw_syndrome_cover_verification.Frames
import P_6_2.output_graph_raw_syndrome_cover_verification.NormalizedTargets
import P_6_2.output_graph_raw_syndrome_cover_verification.Checks
import P_6_2.output_graph_raw_syndrome_cover_verification.AdjacentListEvaluation
import P_6_2.output_graph_raw_syndrome_cover_verification.Frame00Part094
namespace TanukiP62.RawSyndromeCover.CertificateData
open CoordinateSwapEvaluation
set_option maxHeartbeats 0
set_option maxRecDepth 100000

theorem rawFrame00Block3040_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block3040=true := by decide +kernel
theorem rawFrame00Block3040_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block3040=true := adjacent_block_sound 0 (by decide) rawFrame00Block3040 rawFrame00Block3040_adjacent_checked
theorem rawFrame00Block3040_size_checked : (rawFrame00Block3040.size==256)=true := by decide +kernel
theorem rawFrame00Block3040_boundary_checked : decide (rawFrame00Block3039[rawFrame00Block3039.size-1]!.singletonWord < rawFrame00Block3040[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block3040_checked

theorem rawFrame00Block3041_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block3041=true := by decide +kernel
theorem rawFrame00Block3041_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block3041=true := adjacent_block_sound 0 (by decide) rawFrame00Block3041 rawFrame00Block3041_adjacent_checked
theorem rawFrame00Block3041_size_checked : (rawFrame00Block3041.size==256)=true := by decide +kernel
theorem rawFrame00Block3041_boundary_checked : decide (rawFrame00Block3040[rawFrame00Block3040.size-1]!.singletonWord < rawFrame00Block3041[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block3041_checked

theorem rawFrame00Block3042_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block3042=true := by decide +kernel
theorem rawFrame00Block3042_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block3042=true := adjacent_block_sound 0 (by decide) rawFrame00Block3042 rawFrame00Block3042_adjacent_checked
theorem rawFrame00Block3042_size_checked : (rawFrame00Block3042.size==256)=true := by decide +kernel
theorem rawFrame00Block3042_boundary_checked : decide (rawFrame00Block3041[rawFrame00Block3041.size-1]!.singletonWord < rawFrame00Block3042[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block3042_checked

theorem rawFrame00Block3043_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block3043=true := by decide +kernel
theorem rawFrame00Block3043_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block3043=true := adjacent_block_sound 0 (by decide) rawFrame00Block3043 rawFrame00Block3043_adjacent_checked
theorem rawFrame00Block3043_size_checked : (rawFrame00Block3043.size==256)=true := by decide +kernel
theorem rawFrame00Block3043_boundary_checked : decide (rawFrame00Block3042[rawFrame00Block3042.size-1]!.singletonWord < rawFrame00Block3043[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block3043_checked

theorem rawFrame00Block3044_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block3044=true := by decide +kernel
theorem rawFrame00Block3044_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block3044=true := adjacent_block_sound 0 (by decide) rawFrame00Block3044 rawFrame00Block3044_adjacent_checked
theorem rawFrame00Block3044_size_checked : (rawFrame00Block3044.size==256)=true := by decide +kernel
theorem rawFrame00Block3044_boundary_checked : decide (rawFrame00Block3043[rawFrame00Block3043.size-1]!.singletonWord < rawFrame00Block3044[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block3044_checked

theorem rawFrame00Block3045_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block3045=true := by decide +kernel
theorem rawFrame00Block3045_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block3045=true := adjacent_block_sound 0 (by decide) rawFrame00Block3045 rawFrame00Block3045_adjacent_checked
theorem rawFrame00Block3045_size_checked : (rawFrame00Block3045.size==256)=true := by decide +kernel
theorem rawFrame00Block3045_boundary_checked : decide (rawFrame00Block3044[rawFrame00Block3044.size-1]!.singletonWord < rawFrame00Block3045[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block3045_checked

theorem rawFrame00Block3046_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block3046=true := by decide +kernel
theorem rawFrame00Block3046_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block3046=true := adjacent_block_sound 0 (by decide) rawFrame00Block3046 rawFrame00Block3046_adjacent_checked
theorem rawFrame00Block3046_size_checked : (rawFrame00Block3046.size==256)=true := by decide +kernel
theorem rawFrame00Block3046_boundary_checked : decide (rawFrame00Block3045[rawFrame00Block3045.size-1]!.singletonWord < rawFrame00Block3046[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block3046_checked

theorem rawFrame00Block3047_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block3047=true := by decide +kernel
theorem rawFrame00Block3047_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block3047=true := adjacent_block_sound 0 (by decide) rawFrame00Block3047 rawFrame00Block3047_adjacent_checked
theorem rawFrame00Block3047_size_checked : (rawFrame00Block3047.size==256)=true := by decide +kernel
theorem rawFrame00Block3047_boundary_checked : decide (rawFrame00Block3046[rawFrame00Block3046.size-1]!.singletonWord < rawFrame00Block3047[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block3047_checked

theorem rawFrame00Block3048_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block3048=true := by decide +kernel
theorem rawFrame00Block3048_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block3048=true := adjacent_block_sound 0 (by decide) rawFrame00Block3048 rawFrame00Block3048_adjacent_checked
theorem rawFrame00Block3048_size_checked : (rawFrame00Block3048.size==256)=true := by decide +kernel
theorem rawFrame00Block3048_boundary_checked : decide (rawFrame00Block3047[rawFrame00Block3047.size-1]!.singletonWord < rawFrame00Block3048[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block3048_checked

theorem rawFrame00Block3049_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block3049=true := by decide +kernel
theorem rawFrame00Block3049_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block3049=true := adjacent_block_sound 0 (by decide) rawFrame00Block3049 rawFrame00Block3049_adjacent_checked
theorem rawFrame00Block3049_size_checked : (rawFrame00Block3049.size==256)=true := by decide +kernel
theorem rawFrame00Block3049_boundary_checked : decide (rawFrame00Block3048[rawFrame00Block3048.size-1]!.singletonWord < rawFrame00Block3049[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block3049_checked

theorem rawFrame00Block3050_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block3050=true := by decide +kernel
theorem rawFrame00Block3050_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block3050=true := adjacent_block_sound 0 (by decide) rawFrame00Block3050 rawFrame00Block3050_adjacent_checked
theorem rawFrame00Block3050_size_checked : (rawFrame00Block3050.size==256)=true := by decide +kernel
theorem rawFrame00Block3050_boundary_checked : decide (rawFrame00Block3049[rawFrame00Block3049.size-1]!.singletonWord < rawFrame00Block3050[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block3050_checked

theorem rawFrame00Block3051_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block3051=true := by decide +kernel
theorem rawFrame00Block3051_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block3051=true := adjacent_block_sound 0 (by decide) rawFrame00Block3051 rawFrame00Block3051_adjacent_checked
theorem rawFrame00Block3051_size_checked : (rawFrame00Block3051.size==256)=true := by decide +kernel
theorem rawFrame00Block3051_boundary_checked : decide (rawFrame00Block3050[rawFrame00Block3050.size-1]!.singletonWord < rawFrame00Block3051[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block3051_checked

theorem rawFrame00Block3052_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block3052=true := by decide +kernel
theorem rawFrame00Block3052_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block3052=true := adjacent_block_sound 0 (by decide) rawFrame00Block3052 rawFrame00Block3052_adjacent_checked
theorem rawFrame00Block3052_size_checked : (rawFrame00Block3052.size==256)=true := by decide +kernel
theorem rawFrame00Block3052_boundary_checked : decide (rawFrame00Block3051[rawFrame00Block3051.size-1]!.singletonWord < rawFrame00Block3052[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block3052_checked

theorem rawFrame00Block3053_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block3053=true := by decide +kernel
theorem rawFrame00Block3053_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block3053=true := adjacent_block_sound 0 (by decide) rawFrame00Block3053 rawFrame00Block3053_adjacent_checked
theorem rawFrame00Block3053_size_checked : (rawFrame00Block3053.size==256)=true := by decide +kernel
theorem rawFrame00Block3053_boundary_checked : decide (rawFrame00Block3052[rawFrame00Block3052.size-1]!.singletonWord < rawFrame00Block3053[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block3053_checked

theorem rawFrame00Block3054_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block3054=true := by decide +kernel
theorem rawFrame00Block3054_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block3054=true := adjacent_block_sound 0 (by decide) rawFrame00Block3054 rawFrame00Block3054_adjacent_checked
theorem rawFrame00Block3054_size_checked : (rawFrame00Block3054.size==256)=true := by decide +kernel
theorem rawFrame00Block3054_boundary_checked : decide (rawFrame00Block3053[rawFrame00Block3053.size-1]!.singletonWord < rawFrame00Block3054[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block3054_checked

theorem rawFrame00Block3055_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block3055=true := by decide +kernel
theorem rawFrame00Block3055_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block3055=true := adjacent_block_sound 0 (by decide) rawFrame00Block3055 rawFrame00Block3055_adjacent_checked
theorem rawFrame00Block3055_size_checked : (rawFrame00Block3055.size==256)=true := by decide +kernel
theorem rawFrame00Block3055_boundary_checked : decide (rawFrame00Block3054[rawFrame00Block3054.size-1]!.singletonWord < rawFrame00Block3055[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block3055_checked

theorem rawFrame00Block3056_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block3056=true := by decide +kernel
theorem rawFrame00Block3056_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block3056=true := adjacent_block_sound 0 (by decide) rawFrame00Block3056 rawFrame00Block3056_adjacent_checked
theorem rawFrame00Block3056_size_checked : (rawFrame00Block3056.size==256)=true := by decide +kernel
theorem rawFrame00Block3056_boundary_checked : decide (rawFrame00Block3055[rawFrame00Block3055.size-1]!.singletonWord < rawFrame00Block3056[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block3056_checked

theorem rawFrame00Block3057_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block3057=true := by decide +kernel
theorem rawFrame00Block3057_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block3057=true := adjacent_block_sound 0 (by decide) rawFrame00Block3057 rawFrame00Block3057_adjacent_checked
theorem rawFrame00Block3057_size_checked : (rawFrame00Block3057.size==256)=true := by decide +kernel
theorem rawFrame00Block3057_boundary_checked : decide (rawFrame00Block3056[rawFrame00Block3056.size-1]!.singletonWord < rawFrame00Block3057[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block3057_checked

theorem rawFrame00Block3058_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block3058=true := by decide +kernel
theorem rawFrame00Block3058_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block3058=true := adjacent_block_sound 0 (by decide) rawFrame00Block3058 rawFrame00Block3058_adjacent_checked
theorem rawFrame00Block3058_size_checked : (rawFrame00Block3058.size==256)=true := by decide +kernel
theorem rawFrame00Block3058_boundary_checked : decide (rawFrame00Block3057[rawFrame00Block3057.size-1]!.singletonWord < rawFrame00Block3058[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block3058_checked

theorem rawFrame00Block3059_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block3059=true := by decide +kernel
theorem rawFrame00Block3059_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block3059=true := adjacent_block_sound 0 (by decide) rawFrame00Block3059 rawFrame00Block3059_adjacent_checked
theorem rawFrame00Block3059_size_checked : (rawFrame00Block3059.size==256)=true := by decide +kernel
theorem rawFrame00Block3059_boundary_checked : decide (rawFrame00Block3058[rawFrame00Block3058.size-1]!.singletonWord < rawFrame00Block3059[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block3059_checked

theorem rawFrame00Block3060_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block3060=true := by decide +kernel
theorem rawFrame00Block3060_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block3060=true := adjacent_block_sound 0 (by decide) rawFrame00Block3060 rawFrame00Block3060_adjacent_checked
theorem rawFrame00Block3060_size_checked : (rawFrame00Block3060.size==256)=true := by decide +kernel
theorem rawFrame00Block3060_boundary_checked : decide (rawFrame00Block3059[rawFrame00Block3059.size-1]!.singletonWord < rawFrame00Block3060[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block3060_checked

theorem rawFrame00Block3061_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block3061=true := by decide +kernel
theorem rawFrame00Block3061_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block3061=true := adjacent_block_sound 0 (by decide) rawFrame00Block3061 rawFrame00Block3061_adjacent_checked
theorem rawFrame00Block3061_size_checked : (rawFrame00Block3061.size==256)=true := by decide +kernel
theorem rawFrame00Block3061_boundary_checked : decide (rawFrame00Block3060[rawFrame00Block3060.size-1]!.singletonWord < rawFrame00Block3061[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block3061_checked

theorem rawFrame00Block3062_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block3062=true := by decide +kernel
theorem rawFrame00Block3062_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block3062=true := adjacent_block_sound 0 (by decide) rawFrame00Block3062 rawFrame00Block3062_adjacent_checked
theorem rawFrame00Block3062_size_checked : (rawFrame00Block3062.size==256)=true := by decide +kernel
theorem rawFrame00Block3062_boundary_checked : decide (rawFrame00Block3061[rawFrame00Block3061.size-1]!.singletonWord < rawFrame00Block3062[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block3062_checked

theorem rawFrame00Block3063_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block3063=true := by decide +kernel
theorem rawFrame00Block3063_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block3063=true := adjacent_block_sound 0 (by decide) rawFrame00Block3063 rawFrame00Block3063_adjacent_checked
theorem rawFrame00Block3063_size_checked : (rawFrame00Block3063.size==256)=true := by decide +kernel
theorem rawFrame00Block3063_boundary_checked : decide (rawFrame00Block3062[rawFrame00Block3062.size-1]!.singletonWord < rawFrame00Block3063[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block3063_checked

theorem rawFrame00Block3064_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block3064=true := by decide +kernel
theorem rawFrame00Block3064_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block3064=true := adjacent_block_sound 0 (by decide) rawFrame00Block3064 rawFrame00Block3064_adjacent_checked
theorem rawFrame00Block3064_size_checked : (rawFrame00Block3064.size==256)=true := by decide +kernel
theorem rawFrame00Block3064_boundary_checked : decide (rawFrame00Block3063[rawFrame00Block3063.size-1]!.singletonWord < rawFrame00Block3064[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block3064_checked

theorem rawFrame00Block3065_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block3065=true := by decide +kernel
theorem rawFrame00Block3065_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block3065=true := adjacent_block_sound 0 (by decide) rawFrame00Block3065 rawFrame00Block3065_adjacent_checked
theorem rawFrame00Block3065_size_checked : (rawFrame00Block3065.size==256)=true := by decide +kernel
theorem rawFrame00Block3065_boundary_checked : decide (rawFrame00Block3064[rawFrame00Block3064.size-1]!.singletonWord < rawFrame00Block3065[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block3065_checked

theorem rawFrame00Block3066_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block3066=true := by decide +kernel
theorem rawFrame00Block3066_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block3066=true := adjacent_block_sound 0 (by decide) rawFrame00Block3066 rawFrame00Block3066_adjacent_checked
theorem rawFrame00Block3066_size_checked : (rawFrame00Block3066.size==256)=true := by decide +kernel
theorem rawFrame00Block3066_boundary_checked : decide (rawFrame00Block3065[rawFrame00Block3065.size-1]!.singletonWord < rawFrame00Block3066[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block3066_checked

theorem rawFrame00Block3067_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block3067=true := by decide +kernel
theorem rawFrame00Block3067_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block3067=true := adjacent_block_sound 0 (by decide) rawFrame00Block3067 rawFrame00Block3067_adjacent_checked
theorem rawFrame00Block3067_size_checked : (rawFrame00Block3067.size==256)=true := by decide +kernel
theorem rawFrame00Block3067_boundary_checked : decide (rawFrame00Block3066[rawFrame00Block3066.size-1]!.singletonWord < rawFrame00Block3067[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block3067_checked

theorem rawFrame00Block3068_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block3068=true := by decide +kernel
theorem rawFrame00Block3068_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block3068=true := adjacent_block_sound 0 (by decide) rawFrame00Block3068 rawFrame00Block3068_adjacent_checked
theorem rawFrame00Block3068_size_checked : (rawFrame00Block3068.size==256)=true := by decide +kernel
theorem rawFrame00Block3068_boundary_checked : decide (rawFrame00Block3067[rawFrame00Block3067.size-1]!.singletonWord < rawFrame00Block3068[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block3068_checked

theorem rawFrame00Block3069_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block3069=true := by decide +kernel
theorem rawFrame00Block3069_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block3069=true := adjacent_block_sound 0 (by decide) rawFrame00Block3069 rawFrame00Block3069_adjacent_checked
theorem rawFrame00Block3069_size_checked : (rawFrame00Block3069.size==256)=true := by decide +kernel
theorem rawFrame00Block3069_boundary_checked : decide (rawFrame00Block3068[rawFrame00Block3068.size-1]!.singletonWord < rawFrame00Block3069[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block3069_checked

theorem rawFrame00Block3070_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block3070=true := by decide +kernel
theorem rawFrame00Block3070_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block3070=true := adjacent_block_sound 0 (by decide) rawFrame00Block3070 rawFrame00Block3070_adjacent_checked
theorem rawFrame00Block3070_size_checked : (rawFrame00Block3070.size==256)=true := by decide +kernel
theorem rawFrame00Block3070_boundary_checked : decide (rawFrame00Block3069[rawFrame00Block3069.size-1]!.singletonWord < rawFrame00Block3070[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block3070_checked

theorem rawFrame00Block3071_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block3071=true := by decide +kernel
theorem rawFrame00Block3071_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block3071=true := adjacent_block_sound 0 (by decide) rawFrame00Block3071 rawFrame00Block3071_adjacent_checked
theorem rawFrame00Block3071_size_checked : (rawFrame00Block3071.size==256)=true := by decide +kernel
theorem rawFrame00Block3071_boundary_checked : decide (rawFrame00Block3070[rawFrame00Block3070.size-1]!.singletonWord < rawFrame00Block3071[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block3071_checked

end TanukiP62.RawSyndromeCover.CertificateData
