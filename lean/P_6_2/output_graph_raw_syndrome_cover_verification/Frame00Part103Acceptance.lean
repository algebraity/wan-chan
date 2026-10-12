import P_6_2.output_graph_raw_syndrome_cover_verification.Frame00Part103
import P_6_2.output_graph_raw_syndrome_cover_verification.Frames
import P_6_2.output_graph_raw_syndrome_cover_verification.NormalizedTargets
import P_6_2.output_graph_raw_syndrome_cover_verification.Checks
import P_6_2.output_graph_raw_syndrome_cover_verification.AdjacentListEvaluation
import P_6_2.output_graph_raw_syndrome_cover_verification.Frame00Part102
namespace TanukiP62.RawSyndromeCover.CertificateData
open CoordinateSwapEvaluation
set_option maxHeartbeats 0
set_option maxRecDepth 100000

theorem rawFrame00Block3296_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block3296=true := by decide +kernel
theorem rawFrame00Block3296_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block3296=true := adjacent_block_sound 0 (by decide) rawFrame00Block3296 rawFrame00Block3296_adjacent_checked
theorem rawFrame00Block3296_size_checked : (rawFrame00Block3296.size==256)=true := by decide +kernel
theorem rawFrame00Block3296_boundary_checked : decide (rawFrame00Block3295[rawFrame00Block3295.size-1]!.singletonWord < rawFrame00Block3296[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block3296_checked

theorem rawFrame00Block3297_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block3297=true := by decide +kernel
theorem rawFrame00Block3297_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block3297=true := adjacent_block_sound 0 (by decide) rawFrame00Block3297 rawFrame00Block3297_adjacent_checked
theorem rawFrame00Block3297_size_checked : (rawFrame00Block3297.size==256)=true := by decide +kernel
theorem rawFrame00Block3297_boundary_checked : decide (rawFrame00Block3296[rawFrame00Block3296.size-1]!.singletonWord < rawFrame00Block3297[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block3297_checked

theorem rawFrame00Block3298_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block3298=true := by decide +kernel
theorem rawFrame00Block3298_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block3298=true := adjacent_block_sound 0 (by decide) rawFrame00Block3298 rawFrame00Block3298_adjacent_checked
theorem rawFrame00Block3298_size_checked : (rawFrame00Block3298.size==256)=true := by decide +kernel
theorem rawFrame00Block3298_boundary_checked : decide (rawFrame00Block3297[rawFrame00Block3297.size-1]!.singletonWord < rawFrame00Block3298[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block3298_checked

theorem rawFrame00Block3299_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block3299=true := by decide +kernel
theorem rawFrame00Block3299_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block3299=true := adjacent_block_sound 0 (by decide) rawFrame00Block3299 rawFrame00Block3299_adjacent_checked
theorem rawFrame00Block3299_size_checked : (rawFrame00Block3299.size==256)=true := by decide +kernel
theorem rawFrame00Block3299_boundary_checked : decide (rawFrame00Block3298[rawFrame00Block3298.size-1]!.singletonWord < rawFrame00Block3299[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block3299_checked

theorem rawFrame00Block3300_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block3300=true := by decide +kernel
theorem rawFrame00Block3300_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block3300=true := adjacent_block_sound 0 (by decide) rawFrame00Block3300 rawFrame00Block3300_adjacent_checked
theorem rawFrame00Block3300_size_checked : (rawFrame00Block3300.size==256)=true := by decide +kernel
theorem rawFrame00Block3300_boundary_checked : decide (rawFrame00Block3299[rawFrame00Block3299.size-1]!.singletonWord < rawFrame00Block3300[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block3300_checked

theorem rawFrame00Block3301_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block3301=true := by decide +kernel
theorem rawFrame00Block3301_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block3301=true := adjacent_block_sound 0 (by decide) rawFrame00Block3301 rawFrame00Block3301_adjacent_checked
theorem rawFrame00Block3301_size_checked : (rawFrame00Block3301.size==256)=true := by decide +kernel
theorem rawFrame00Block3301_boundary_checked : decide (rawFrame00Block3300[rawFrame00Block3300.size-1]!.singletonWord < rawFrame00Block3301[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block3301_checked

theorem rawFrame00Block3302_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block3302=true := by decide +kernel
theorem rawFrame00Block3302_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block3302=true := adjacent_block_sound 0 (by decide) rawFrame00Block3302 rawFrame00Block3302_adjacent_checked
theorem rawFrame00Block3302_size_checked : (rawFrame00Block3302.size==256)=true := by decide +kernel
theorem rawFrame00Block3302_boundary_checked : decide (rawFrame00Block3301[rawFrame00Block3301.size-1]!.singletonWord < rawFrame00Block3302[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block3302_checked

theorem rawFrame00Block3303_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block3303=true := by decide +kernel
theorem rawFrame00Block3303_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block3303=true := adjacent_block_sound 0 (by decide) rawFrame00Block3303 rawFrame00Block3303_adjacent_checked
theorem rawFrame00Block3303_size_checked : (rawFrame00Block3303.size==256)=true := by decide +kernel
theorem rawFrame00Block3303_boundary_checked : decide (rawFrame00Block3302[rawFrame00Block3302.size-1]!.singletonWord < rawFrame00Block3303[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block3303_checked

theorem rawFrame00Block3304_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block3304=true := by decide +kernel
theorem rawFrame00Block3304_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block3304=true := adjacent_block_sound 0 (by decide) rawFrame00Block3304 rawFrame00Block3304_adjacent_checked
theorem rawFrame00Block3304_size_checked : (rawFrame00Block3304.size==256)=true := by decide +kernel
theorem rawFrame00Block3304_boundary_checked : decide (rawFrame00Block3303[rawFrame00Block3303.size-1]!.singletonWord < rawFrame00Block3304[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block3304_checked

theorem rawFrame00Block3305_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block3305=true := by decide +kernel
theorem rawFrame00Block3305_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block3305=true := adjacent_block_sound 0 (by decide) rawFrame00Block3305 rawFrame00Block3305_adjacent_checked
theorem rawFrame00Block3305_size_checked : (rawFrame00Block3305.size==256)=true := by decide +kernel
theorem rawFrame00Block3305_boundary_checked : decide (rawFrame00Block3304[rawFrame00Block3304.size-1]!.singletonWord < rawFrame00Block3305[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block3305_checked

theorem rawFrame00Block3306_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block3306=true := by decide +kernel
theorem rawFrame00Block3306_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block3306=true := adjacent_block_sound 0 (by decide) rawFrame00Block3306 rawFrame00Block3306_adjacent_checked
theorem rawFrame00Block3306_size_checked : (rawFrame00Block3306.size==256)=true := by decide +kernel
theorem rawFrame00Block3306_boundary_checked : decide (rawFrame00Block3305[rawFrame00Block3305.size-1]!.singletonWord < rawFrame00Block3306[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block3306_checked

theorem rawFrame00Block3307_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block3307=true := by decide +kernel
theorem rawFrame00Block3307_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block3307=true := adjacent_block_sound 0 (by decide) rawFrame00Block3307 rawFrame00Block3307_adjacent_checked
theorem rawFrame00Block3307_size_checked : (rawFrame00Block3307.size==256)=true := by decide +kernel
theorem rawFrame00Block3307_boundary_checked : decide (rawFrame00Block3306[rawFrame00Block3306.size-1]!.singletonWord < rawFrame00Block3307[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block3307_checked

theorem rawFrame00Block3308_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block3308=true := by decide +kernel
theorem rawFrame00Block3308_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block3308=true := adjacent_block_sound 0 (by decide) rawFrame00Block3308 rawFrame00Block3308_adjacent_checked
theorem rawFrame00Block3308_size_checked : (rawFrame00Block3308.size==256)=true := by decide +kernel
theorem rawFrame00Block3308_boundary_checked : decide (rawFrame00Block3307[rawFrame00Block3307.size-1]!.singletonWord < rawFrame00Block3308[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block3308_checked

theorem rawFrame00Block3309_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block3309=true := by decide +kernel
theorem rawFrame00Block3309_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block3309=true := adjacent_block_sound 0 (by decide) rawFrame00Block3309 rawFrame00Block3309_adjacent_checked
theorem rawFrame00Block3309_size_checked : (rawFrame00Block3309.size==256)=true := by decide +kernel
theorem rawFrame00Block3309_boundary_checked : decide (rawFrame00Block3308[rawFrame00Block3308.size-1]!.singletonWord < rawFrame00Block3309[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block3309_checked

theorem rawFrame00Block3310_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block3310=true := by decide +kernel
theorem rawFrame00Block3310_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block3310=true := adjacent_block_sound 0 (by decide) rawFrame00Block3310 rawFrame00Block3310_adjacent_checked
theorem rawFrame00Block3310_size_checked : (rawFrame00Block3310.size==256)=true := by decide +kernel
theorem rawFrame00Block3310_boundary_checked : decide (rawFrame00Block3309[rawFrame00Block3309.size-1]!.singletonWord < rawFrame00Block3310[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block3310_checked

theorem rawFrame00Block3311_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block3311=true := by decide +kernel
theorem rawFrame00Block3311_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block3311=true := adjacent_block_sound 0 (by decide) rawFrame00Block3311 rawFrame00Block3311_adjacent_checked
theorem rawFrame00Block3311_size_checked : (rawFrame00Block3311.size==256)=true := by decide +kernel
theorem rawFrame00Block3311_boundary_checked : decide (rawFrame00Block3310[rawFrame00Block3310.size-1]!.singletonWord < rawFrame00Block3311[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block3311_checked

theorem rawFrame00Block3312_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block3312=true := by decide +kernel
theorem rawFrame00Block3312_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block3312=true := adjacent_block_sound 0 (by decide) rawFrame00Block3312 rawFrame00Block3312_adjacent_checked
theorem rawFrame00Block3312_size_checked : (rawFrame00Block3312.size==256)=true := by decide +kernel
theorem rawFrame00Block3312_boundary_checked : decide (rawFrame00Block3311[rawFrame00Block3311.size-1]!.singletonWord < rawFrame00Block3312[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block3312_checked

theorem rawFrame00Block3313_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block3313=true := by decide +kernel
theorem rawFrame00Block3313_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block3313=true := adjacent_block_sound 0 (by decide) rawFrame00Block3313 rawFrame00Block3313_adjacent_checked
theorem rawFrame00Block3313_size_checked : (rawFrame00Block3313.size==256)=true := by decide +kernel
theorem rawFrame00Block3313_boundary_checked : decide (rawFrame00Block3312[rawFrame00Block3312.size-1]!.singletonWord < rawFrame00Block3313[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block3313_checked

theorem rawFrame00Block3314_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block3314=true := by decide +kernel
theorem rawFrame00Block3314_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block3314=true := adjacent_block_sound 0 (by decide) rawFrame00Block3314 rawFrame00Block3314_adjacent_checked
theorem rawFrame00Block3314_size_checked : (rawFrame00Block3314.size==256)=true := by decide +kernel
theorem rawFrame00Block3314_boundary_checked : decide (rawFrame00Block3313[rawFrame00Block3313.size-1]!.singletonWord < rawFrame00Block3314[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block3314_checked

theorem rawFrame00Block3315_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block3315=true := by decide +kernel
theorem rawFrame00Block3315_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block3315=true := adjacent_block_sound 0 (by decide) rawFrame00Block3315 rawFrame00Block3315_adjacent_checked
theorem rawFrame00Block3315_size_checked : (rawFrame00Block3315.size==256)=true := by decide +kernel
theorem rawFrame00Block3315_boundary_checked : decide (rawFrame00Block3314[rawFrame00Block3314.size-1]!.singletonWord < rawFrame00Block3315[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block3315_checked

theorem rawFrame00Block3316_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block3316=true := by decide +kernel
theorem rawFrame00Block3316_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block3316=true := adjacent_block_sound 0 (by decide) rawFrame00Block3316 rawFrame00Block3316_adjacent_checked
theorem rawFrame00Block3316_size_checked : (rawFrame00Block3316.size==256)=true := by decide +kernel
theorem rawFrame00Block3316_boundary_checked : decide (rawFrame00Block3315[rawFrame00Block3315.size-1]!.singletonWord < rawFrame00Block3316[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block3316_checked

theorem rawFrame00Block3317_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block3317=true := by decide +kernel
theorem rawFrame00Block3317_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block3317=true := adjacent_block_sound 0 (by decide) rawFrame00Block3317 rawFrame00Block3317_adjacent_checked
theorem rawFrame00Block3317_size_checked : (rawFrame00Block3317.size==256)=true := by decide +kernel
theorem rawFrame00Block3317_boundary_checked : decide (rawFrame00Block3316[rawFrame00Block3316.size-1]!.singletonWord < rawFrame00Block3317[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block3317_checked

theorem rawFrame00Block3318_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block3318=true := by decide +kernel
theorem rawFrame00Block3318_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block3318=true := adjacent_block_sound 0 (by decide) rawFrame00Block3318 rawFrame00Block3318_adjacent_checked
theorem rawFrame00Block3318_size_checked : (rawFrame00Block3318.size==256)=true := by decide +kernel
theorem rawFrame00Block3318_boundary_checked : decide (rawFrame00Block3317[rawFrame00Block3317.size-1]!.singletonWord < rawFrame00Block3318[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block3318_checked

theorem rawFrame00Block3319_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block3319=true := by decide +kernel
theorem rawFrame00Block3319_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block3319=true := adjacent_block_sound 0 (by decide) rawFrame00Block3319 rawFrame00Block3319_adjacent_checked
theorem rawFrame00Block3319_size_checked : (rawFrame00Block3319.size==256)=true := by decide +kernel
theorem rawFrame00Block3319_boundary_checked : decide (rawFrame00Block3318[rawFrame00Block3318.size-1]!.singletonWord < rawFrame00Block3319[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block3319_checked

theorem rawFrame00Block3320_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block3320=true := by decide +kernel
theorem rawFrame00Block3320_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block3320=true := adjacent_block_sound 0 (by decide) rawFrame00Block3320 rawFrame00Block3320_adjacent_checked
theorem rawFrame00Block3320_size_checked : (rawFrame00Block3320.size==256)=true := by decide +kernel
theorem rawFrame00Block3320_boundary_checked : decide (rawFrame00Block3319[rawFrame00Block3319.size-1]!.singletonWord < rawFrame00Block3320[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block3320_checked

theorem rawFrame00Block3321_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block3321=true := by decide +kernel
theorem rawFrame00Block3321_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block3321=true := adjacent_block_sound 0 (by decide) rawFrame00Block3321 rawFrame00Block3321_adjacent_checked
theorem rawFrame00Block3321_size_checked : (rawFrame00Block3321.size==256)=true := by decide +kernel
theorem rawFrame00Block3321_boundary_checked : decide (rawFrame00Block3320[rawFrame00Block3320.size-1]!.singletonWord < rawFrame00Block3321[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block3321_checked

theorem rawFrame00Block3322_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block3322=true := by decide +kernel
theorem rawFrame00Block3322_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block3322=true := adjacent_block_sound 0 (by decide) rawFrame00Block3322 rawFrame00Block3322_adjacent_checked
theorem rawFrame00Block3322_size_checked : (rawFrame00Block3322.size==256)=true := by decide +kernel
theorem rawFrame00Block3322_boundary_checked : decide (rawFrame00Block3321[rawFrame00Block3321.size-1]!.singletonWord < rawFrame00Block3322[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block3322_checked

theorem rawFrame00Block3323_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block3323=true := by decide +kernel
theorem rawFrame00Block3323_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block3323=true := adjacent_block_sound 0 (by decide) rawFrame00Block3323 rawFrame00Block3323_adjacent_checked
theorem rawFrame00Block3323_size_checked : (rawFrame00Block3323.size==256)=true := by decide +kernel
theorem rawFrame00Block3323_boundary_checked : decide (rawFrame00Block3322[rawFrame00Block3322.size-1]!.singletonWord < rawFrame00Block3323[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block3323_checked

theorem rawFrame00Block3324_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block3324=true := by decide +kernel
theorem rawFrame00Block3324_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block3324=true := adjacent_block_sound 0 (by decide) rawFrame00Block3324 rawFrame00Block3324_adjacent_checked
theorem rawFrame00Block3324_size_checked : (rawFrame00Block3324.size==256)=true := by decide +kernel
theorem rawFrame00Block3324_boundary_checked : decide (rawFrame00Block3323[rawFrame00Block3323.size-1]!.singletonWord < rawFrame00Block3324[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block3324_checked

theorem rawFrame00Block3325_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block3325=true := by decide +kernel
theorem rawFrame00Block3325_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block3325=true := adjacent_block_sound 0 (by decide) rawFrame00Block3325 rawFrame00Block3325_adjacent_checked
theorem rawFrame00Block3325_size_checked : (rawFrame00Block3325.size==256)=true := by decide +kernel
theorem rawFrame00Block3325_boundary_checked : decide (rawFrame00Block3324[rawFrame00Block3324.size-1]!.singletonWord < rawFrame00Block3325[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block3325_checked

theorem rawFrame00Block3326_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block3326=true := by decide +kernel
theorem rawFrame00Block3326_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block3326=true := adjacent_block_sound 0 (by decide) rawFrame00Block3326 rawFrame00Block3326_adjacent_checked
theorem rawFrame00Block3326_size_checked : (rawFrame00Block3326.size==256)=true := by decide +kernel
theorem rawFrame00Block3326_boundary_checked : decide (rawFrame00Block3325[rawFrame00Block3325.size-1]!.singletonWord < rawFrame00Block3326[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block3326_checked

theorem rawFrame00Block3327_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block3327=true := by decide +kernel
theorem rawFrame00Block3327_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block3327=true := adjacent_block_sound 0 (by decide) rawFrame00Block3327 rawFrame00Block3327_adjacent_checked
theorem rawFrame00Block3327_size_checked : (rawFrame00Block3327.size==256)=true := by decide +kernel
theorem rawFrame00Block3327_boundary_checked : decide (rawFrame00Block3326[rawFrame00Block3326.size-1]!.singletonWord < rawFrame00Block3327[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block3327_checked

end TanukiP62.RawSyndromeCover.CertificateData
