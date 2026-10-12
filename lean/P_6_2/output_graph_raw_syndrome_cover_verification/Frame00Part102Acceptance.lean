import P_6_2.output_graph_raw_syndrome_cover_verification.Frame00Part102
import P_6_2.output_graph_raw_syndrome_cover_verification.Frames
import P_6_2.output_graph_raw_syndrome_cover_verification.NormalizedTargets
import P_6_2.output_graph_raw_syndrome_cover_verification.Checks
import P_6_2.output_graph_raw_syndrome_cover_verification.AdjacentListEvaluation
import P_6_2.output_graph_raw_syndrome_cover_verification.Frame00Part101
namespace TanukiP62.RawSyndromeCover.CertificateData
open CoordinateSwapEvaluation
set_option maxHeartbeats 0
set_option maxRecDepth 100000

theorem rawFrame00Block3264_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block3264=true := by decide +kernel
theorem rawFrame00Block3264_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block3264=true := adjacent_block_sound 0 (by decide) rawFrame00Block3264 rawFrame00Block3264_adjacent_checked
theorem rawFrame00Block3264_size_checked : (rawFrame00Block3264.size==256)=true := by decide +kernel
theorem rawFrame00Block3264_boundary_checked : decide (rawFrame00Block3263[rawFrame00Block3263.size-1]!.singletonWord < rawFrame00Block3264[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block3264_checked

theorem rawFrame00Block3265_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block3265=true := by decide +kernel
theorem rawFrame00Block3265_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block3265=true := adjacent_block_sound 0 (by decide) rawFrame00Block3265 rawFrame00Block3265_adjacent_checked
theorem rawFrame00Block3265_size_checked : (rawFrame00Block3265.size==256)=true := by decide +kernel
theorem rawFrame00Block3265_boundary_checked : decide (rawFrame00Block3264[rawFrame00Block3264.size-1]!.singletonWord < rawFrame00Block3265[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block3265_checked

theorem rawFrame00Block3266_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block3266=true := by decide +kernel
theorem rawFrame00Block3266_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block3266=true := adjacent_block_sound 0 (by decide) rawFrame00Block3266 rawFrame00Block3266_adjacent_checked
theorem rawFrame00Block3266_size_checked : (rawFrame00Block3266.size==256)=true := by decide +kernel
theorem rawFrame00Block3266_boundary_checked : decide (rawFrame00Block3265[rawFrame00Block3265.size-1]!.singletonWord < rawFrame00Block3266[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block3266_checked

theorem rawFrame00Block3267_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block3267=true := by decide +kernel
theorem rawFrame00Block3267_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block3267=true := adjacent_block_sound 0 (by decide) rawFrame00Block3267 rawFrame00Block3267_adjacent_checked
theorem rawFrame00Block3267_size_checked : (rawFrame00Block3267.size==256)=true := by decide +kernel
theorem rawFrame00Block3267_boundary_checked : decide (rawFrame00Block3266[rawFrame00Block3266.size-1]!.singletonWord < rawFrame00Block3267[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block3267_checked

theorem rawFrame00Block3268_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block3268=true := by decide +kernel
theorem rawFrame00Block3268_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block3268=true := adjacent_block_sound 0 (by decide) rawFrame00Block3268 rawFrame00Block3268_adjacent_checked
theorem rawFrame00Block3268_size_checked : (rawFrame00Block3268.size==256)=true := by decide +kernel
theorem rawFrame00Block3268_boundary_checked : decide (rawFrame00Block3267[rawFrame00Block3267.size-1]!.singletonWord < rawFrame00Block3268[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block3268_checked

theorem rawFrame00Block3269_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block3269=true := by decide +kernel
theorem rawFrame00Block3269_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block3269=true := adjacent_block_sound 0 (by decide) rawFrame00Block3269 rawFrame00Block3269_adjacent_checked
theorem rawFrame00Block3269_size_checked : (rawFrame00Block3269.size==256)=true := by decide +kernel
theorem rawFrame00Block3269_boundary_checked : decide (rawFrame00Block3268[rawFrame00Block3268.size-1]!.singletonWord < rawFrame00Block3269[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block3269_checked

theorem rawFrame00Block3270_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block3270=true := by decide +kernel
theorem rawFrame00Block3270_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block3270=true := adjacent_block_sound 0 (by decide) rawFrame00Block3270 rawFrame00Block3270_adjacent_checked
theorem rawFrame00Block3270_size_checked : (rawFrame00Block3270.size==256)=true := by decide +kernel
theorem rawFrame00Block3270_boundary_checked : decide (rawFrame00Block3269[rawFrame00Block3269.size-1]!.singletonWord < rawFrame00Block3270[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block3270_checked

theorem rawFrame00Block3271_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block3271=true := by decide +kernel
theorem rawFrame00Block3271_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block3271=true := adjacent_block_sound 0 (by decide) rawFrame00Block3271 rawFrame00Block3271_adjacent_checked
theorem rawFrame00Block3271_size_checked : (rawFrame00Block3271.size==256)=true := by decide +kernel
theorem rawFrame00Block3271_boundary_checked : decide (rawFrame00Block3270[rawFrame00Block3270.size-1]!.singletonWord < rawFrame00Block3271[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block3271_checked

theorem rawFrame00Block3272_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block3272=true := by decide +kernel
theorem rawFrame00Block3272_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block3272=true := adjacent_block_sound 0 (by decide) rawFrame00Block3272 rawFrame00Block3272_adjacent_checked
theorem rawFrame00Block3272_size_checked : (rawFrame00Block3272.size==256)=true := by decide +kernel
theorem rawFrame00Block3272_boundary_checked : decide (rawFrame00Block3271[rawFrame00Block3271.size-1]!.singletonWord < rawFrame00Block3272[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block3272_checked

theorem rawFrame00Block3273_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block3273=true := by decide +kernel
theorem rawFrame00Block3273_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block3273=true := adjacent_block_sound 0 (by decide) rawFrame00Block3273 rawFrame00Block3273_adjacent_checked
theorem rawFrame00Block3273_size_checked : (rawFrame00Block3273.size==256)=true := by decide +kernel
theorem rawFrame00Block3273_boundary_checked : decide (rawFrame00Block3272[rawFrame00Block3272.size-1]!.singletonWord < rawFrame00Block3273[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block3273_checked

theorem rawFrame00Block3274_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block3274=true := by decide +kernel
theorem rawFrame00Block3274_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block3274=true := adjacent_block_sound 0 (by decide) rawFrame00Block3274 rawFrame00Block3274_adjacent_checked
theorem rawFrame00Block3274_size_checked : (rawFrame00Block3274.size==256)=true := by decide +kernel
theorem rawFrame00Block3274_boundary_checked : decide (rawFrame00Block3273[rawFrame00Block3273.size-1]!.singletonWord < rawFrame00Block3274[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block3274_checked

theorem rawFrame00Block3275_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block3275=true := by decide +kernel
theorem rawFrame00Block3275_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block3275=true := adjacent_block_sound 0 (by decide) rawFrame00Block3275 rawFrame00Block3275_adjacent_checked
theorem rawFrame00Block3275_size_checked : (rawFrame00Block3275.size==256)=true := by decide +kernel
theorem rawFrame00Block3275_boundary_checked : decide (rawFrame00Block3274[rawFrame00Block3274.size-1]!.singletonWord < rawFrame00Block3275[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block3275_checked

theorem rawFrame00Block3276_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block3276=true := by decide +kernel
theorem rawFrame00Block3276_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block3276=true := adjacent_block_sound 0 (by decide) rawFrame00Block3276 rawFrame00Block3276_adjacent_checked
theorem rawFrame00Block3276_size_checked : (rawFrame00Block3276.size==256)=true := by decide +kernel
theorem rawFrame00Block3276_boundary_checked : decide (rawFrame00Block3275[rawFrame00Block3275.size-1]!.singletonWord < rawFrame00Block3276[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block3276_checked

theorem rawFrame00Block3277_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block3277=true := by decide +kernel
theorem rawFrame00Block3277_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block3277=true := adjacent_block_sound 0 (by decide) rawFrame00Block3277 rawFrame00Block3277_adjacent_checked
theorem rawFrame00Block3277_size_checked : (rawFrame00Block3277.size==256)=true := by decide +kernel
theorem rawFrame00Block3277_boundary_checked : decide (rawFrame00Block3276[rawFrame00Block3276.size-1]!.singletonWord < rawFrame00Block3277[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block3277_checked

theorem rawFrame00Block3278_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block3278=true := by decide +kernel
theorem rawFrame00Block3278_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block3278=true := adjacent_block_sound 0 (by decide) rawFrame00Block3278 rawFrame00Block3278_adjacent_checked
theorem rawFrame00Block3278_size_checked : (rawFrame00Block3278.size==256)=true := by decide +kernel
theorem rawFrame00Block3278_boundary_checked : decide (rawFrame00Block3277[rawFrame00Block3277.size-1]!.singletonWord < rawFrame00Block3278[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block3278_checked

theorem rawFrame00Block3279_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block3279=true := by decide +kernel
theorem rawFrame00Block3279_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block3279=true := adjacent_block_sound 0 (by decide) rawFrame00Block3279 rawFrame00Block3279_adjacent_checked
theorem rawFrame00Block3279_size_checked : (rawFrame00Block3279.size==256)=true := by decide +kernel
theorem rawFrame00Block3279_boundary_checked : decide (rawFrame00Block3278[rawFrame00Block3278.size-1]!.singletonWord < rawFrame00Block3279[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block3279_checked

theorem rawFrame00Block3280_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block3280=true := by decide +kernel
theorem rawFrame00Block3280_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block3280=true := adjacent_block_sound 0 (by decide) rawFrame00Block3280 rawFrame00Block3280_adjacent_checked
theorem rawFrame00Block3280_size_checked : (rawFrame00Block3280.size==256)=true := by decide +kernel
theorem rawFrame00Block3280_boundary_checked : decide (rawFrame00Block3279[rawFrame00Block3279.size-1]!.singletonWord < rawFrame00Block3280[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block3280_checked

theorem rawFrame00Block3281_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block3281=true := by decide +kernel
theorem rawFrame00Block3281_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block3281=true := adjacent_block_sound 0 (by decide) rawFrame00Block3281 rawFrame00Block3281_adjacent_checked
theorem rawFrame00Block3281_size_checked : (rawFrame00Block3281.size==256)=true := by decide +kernel
theorem rawFrame00Block3281_boundary_checked : decide (rawFrame00Block3280[rawFrame00Block3280.size-1]!.singletonWord < rawFrame00Block3281[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block3281_checked

theorem rawFrame00Block3282_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block3282=true := by decide +kernel
theorem rawFrame00Block3282_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block3282=true := adjacent_block_sound 0 (by decide) rawFrame00Block3282 rawFrame00Block3282_adjacent_checked
theorem rawFrame00Block3282_size_checked : (rawFrame00Block3282.size==256)=true := by decide +kernel
theorem rawFrame00Block3282_boundary_checked : decide (rawFrame00Block3281[rawFrame00Block3281.size-1]!.singletonWord < rawFrame00Block3282[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block3282_checked

theorem rawFrame00Block3283_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block3283=true := by decide +kernel
theorem rawFrame00Block3283_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block3283=true := adjacent_block_sound 0 (by decide) rawFrame00Block3283 rawFrame00Block3283_adjacent_checked
theorem rawFrame00Block3283_size_checked : (rawFrame00Block3283.size==256)=true := by decide +kernel
theorem rawFrame00Block3283_boundary_checked : decide (rawFrame00Block3282[rawFrame00Block3282.size-1]!.singletonWord < rawFrame00Block3283[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block3283_checked

theorem rawFrame00Block3284_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block3284=true := by decide +kernel
theorem rawFrame00Block3284_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block3284=true := adjacent_block_sound 0 (by decide) rawFrame00Block3284 rawFrame00Block3284_adjacent_checked
theorem rawFrame00Block3284_size_checked : (rawFrame00Block3284.size==256)=true := by decide +kernel
theorem rawFrame00Block3284_boundary_checked : decide (rawFrame00Block3283[rawFrame00Block3283.size-1]!.singletonWord < rawFrame00Block3284[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block3284_checked

theorem rawFrame00Block3285_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block3285=true := by decide +kernel
theorem rawFrame00Block3285_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block3285=true := adjacent_block_sound 0 (by decide) rawFrame00Block3285 rawFrame00Block3285_adjacent_checked
theorem rawFrame00Block3285_size_checked : (rawFrame00Block3285.size==256)=true := by decide +kernel
theorem rawFrame00Block3285_boundary_checked : decide (rawFrame00Block3284[rawFrame00Block3284.size-1]!.singletonWord < rawFrame00Block3285[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block3285_checked

theorem rawFrame00Block3286_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block3286=true := by decide +kernel
theorem rawFrame00Block3286_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block3286=true := adjacent_block_sound 0 (by decide) rawFrame00Block3286 rawFrame00Block3286_adjacent_checked
theorem rawFrame00Block3286_size_checked : (rawFrame00Block3286.size==256)=true := by decide +kernel
theorem rawFrame00Block3286_boundary_checked : decide (rawFrame00Block3285[rawFrame00Block3285.size-1]!.singletonWord < rawFrame00Block3286[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block3286_checked

theorem rawFrame00Block3287_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block3287=true := by decide +kernel
theorem rawFrame00Block3287_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block3287=true := adjacent_block_sound 0 (by decide) rawFrame00Block3287 rawFrame00Block3287_adjacent_checked
theorem rawFrame00Block3287_size_checked : (rawFrame00Block3287.size==256)=true := by decide +kernel
theorem rawFrame00Block3287_boundary_checked : decide (rawFrame00Block3286[rawFrame00Block3286.size-1]!.singletonWord < rawFrame00Block3287[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block3287_checked

theorem rawFrame00Block3288_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block3288=true := by decide +kernel
theorem rawFrame00Block3288_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block3288=true := adjacent_block_sound 0 (by decide) rawFrame00Block3288 rawFrame00Block3288_adjacent_checked
theorem rawFrame00Block3288_size_checked : (rawFrame00Block3288.size==256)=true := by decide +kernel
theorem rawFrame00Block3288_boundary_checked : decide (rawFrame00Block3287[rawFrame00Block3287.size-1]!.singletonWord < rawFrame00Block3288[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block3288_checked

theorem rawFrame00Block3289_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block3289=true := by decide +kernel
theorem rawFrame00Block3289_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block3289=true := adjacent_block_sound 0 (by decide) rawFrame00Block3289 rawFrame00Block3289_adjacent_checked
theorem rawFrame00Block3289_size_checked : (rawFrame00Block3289.size==256)=true := by decide +kernel
theorem rawFrame00Block3289_boundary_checked : decide (rawFrame00Block3288[rawFrame00Block3288.size-1]!.singletonWord < rawFrame00Block3289[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block3289_checked

theorem rawFrame00Block3290_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block3290=true := by decide +kernel
theorem rawFrame00Block3290_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block3290=true := adjacent_block_sound 0 (by decide) rawFrame00Block3290 rawFrame00Block3290_adjacent_checked
theorem rawFrame00Block3290_size_checked : (rawFrame00Block3290.size==256)=true := by decide +kernel
theorem rawFrame00Block3290_boundary_checked : decide (rawFrame00Block3289[rawFrame00Block3289.size-1]!.singletonWord < rawFrame00Block3290[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block3290_checked

theorem rawFrame00Block3291_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block3291=true := by decide +kernel
theorem rawFrame00Block3291_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block3291=true := adjacent_block_sound 0 (by decide) rawFrame00Block3291 rawFrame00Block3291_adjacent_checked
theorem rawFrame00Block3291_size_checked : (rawFrame00Block3291.size==256)=true := by decide +kernel
theorem rawFrame00Block3291_boundary_checked : decide (rawFrame00Block3290[rawFrame00Block3290.size-1]!.singletonWord < rawFrame00Block3291[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block3291_checked

theorem rawFrame00Block3292_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block3292=true := by decide +kernel
theorem rawFrame00Block3292_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block3292=true := adjacent_block_sound 0 (by decide) rawFrame00Block3292 rawFrame00Block3292_adjacent_checked
theorem rawFrame00Block3292_size_checked : (rawFrame00Block3292.size==256)=true := by decide +kernel
theorem rawFrame00Block3292_boundary_checked : decide (rawFrame00Block3291[rawFrame00Block3291.size-1]!.singletonWord < rawFrame00Block3292[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block3292_checked

theorem rawFrame00Block3293_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block3293=true := by decide +kernel
theorem rawFrame00Block3293_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block3293=true := adjacent_block_sound 0 (by decide) rawFrame00Block3293 rawFrame00Block3293_adjacent_checked
theorem rawFrame00Block3293_size_checked : (rawFrame00Block3293.size==256)=true := by decide +kernel
theorem rawFrame00Block3293_boundary_checked : decide (rawFrame00Block3292[rawFrame00Block3292.size-1]!.singletonWord < rawFrame00Block3293[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block3293_checked

theorem rawFrame00Block3294_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block3294=true := by decide +kernel
theorem rawFrame00Block3294_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block3294=true := adjacent_block_sound 0 (by decide) rawFrame00Block3294 rawFrame00Block3294_adjacent_checked
theorem rawFrame00Block3294_size_checked : (rawFrame00Block3294.size==256)=true := by decide +kernel
theorem rawFrame00Block3294_boundary_checked : decide (rawFrame00Block3293[rawFrame00Block3293.size-1]!.singletonWord < rawFrame00Block3294[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block3294_checked

theorem rawFrame00Block3295_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block3295=true := by decide +kernel
theorem rawFrame00Block3295_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block3295=true := adjacent_block_sound 0 (by decide) rawFrame00Block3295 rawFrame00Block3295_adjacent_checked
theorem rawFrame00Block3295_size_checked : (rawFrame00Block3295.size==256)=true := by decide +kernel
theorem rawFrame00Block3295_boundary_checked : decide (rawFrame00Block3294[rawFrame00Block3294.size-1]!.singletonWord < rawFrame00Block3295[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block3295_checked

end TanukiP62.RawSyndromeCover.CertificateData
