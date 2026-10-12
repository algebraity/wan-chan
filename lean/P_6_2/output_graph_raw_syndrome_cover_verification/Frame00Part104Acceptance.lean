import P_6_2.output_graph_raw_syndrome_cover_verification.Frame00Part104
import P_6_2.output_graph_raw_syndrome_cover_verification.Frames
import P_6_2.output_graph_raw_syndrome_cover_verification.NormalizedTargets
import P_6_2.output_graph_raw_syndrome_cover_verification.Checks
import P_6_2.output_graph_raw_syndrome_cover_verification.AdjacentListEvaluation
import P_6_2.output_graph_raw_syndrome_cover_verification.Frame00Part103
namespace TanukiP62.RawSyndromeCover.CertificateData
open CoordinateSwapEvaluation
set_option maxHeartbeats 0
set_option maxRecDepth 100000

theorem rawFrame00Block3328_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block3328=true := by decide +kernel
theorem rawFrame00Block3328_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block3328=true := adjacent_block_sound 0 (by decide) rawFrame00Block3328 rawFrame00Block3328_adjacent_checked
theorem rawFrame00Block3328_size_checked : (rawFrame00Block3328.size==256)=true := by decide +kernel
theorem rawFrame00Block3328_boundary_checked : decide (rawFrame00Block3327[rawFrame00Block3327.size-1]!.singletonWord < rawFrame00Block3328[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block3328_checked

theorem rawFrame00Block3329_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block3329=true := by decide +kernel
theorem rawFrame00Block3329_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block3329=true := adjacent_block_sound 0 (by decide) rawFrame00Block3329 rawFrame00Block3329_adjacent_checked
theorem rawFrame00Block3329_size_checked : (rawFrame00Block3329.size==256)=true := by decide +kernel
theorem rawFrame00Block3329_boundary_checked : decide (rawFrame00Block3328[rawFrame00Block3328.size-1]!.singletonWord < rawFrame00Block3329[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block3329_checked

theorem rawFrame00Block3330_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block3330=true := by decide +kernel
theorem rawFrame00Block3330_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block3330=true := adjacent_block_sound 0 (by decide) rawFrame00Block3330 rawFrame00Block3330_adjacent_checked
theorem rawFrame00Block3330_size_checked : (rawFrame00Block3330.size==256)=true := by decide +kernel
theorem rawFrame00Block3330_boundary_checked : decide (rawFrame00Block3329[rawFrame00Block3329.size-1]!.singletonWord < rawFrame00Block3330[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block3330_checked

theorem rawFrame00Block3331_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block3331=true := by decide +kernel
theorem rawFrame00Block3331_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block3331=true := adjacent_block_sound 0 (by decide) rawFrame00Block3331 rawFrame00Block3331_adjacent_checked
theorem rawFrame00Block3331_size_checked : (rawFrame00Block3331.size==256)=true := by decide +kernel
theorem rawFrame00Block3331_boundary_checked : decide (rawFrame00Block3330[rawFrame00Block3330.size-1]!.singletonWord < rawFrame00Block3331[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block3331_checked

theorem rawFrame00Block3332_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block3332=true := by decide +kernel
theorem rawFrame00Block3332_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block3332=true := adjacent_block_sound 0 (by decide) rawFrame00Block3332 rawFrame00Block3332_adjacent_checked
theorem rawFrame00Block3332_size_checked : (rawFrame00Block3332.size==256)=true := by decide +kernel
theorem rawFrame00Block3332_boundary_checked : decide (rawFrame00Block3331[rawFrame00Block3331.size-1]!.singletonWord < rawFrame00Block3332[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block3332_checked

theorem rawFrame00Block3333_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block3333=true := by decide +kernel
theorem rawFrame00Block3333_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block3333=true := adjacent_block_sound 0 (by decide) rawFrame00Block3333 rawFrame00Block3333_adjacent_checked
theorem rawFrame00Block3333_size_checked : (rawFrame00Block3333.size==256)=true := by decide +kernel
theorem rawFrame00Block3333_boundary_checked : decide (rawFrame00Block3332[rawFrame00Block3332.size-1]!.singletonWord < rawFrame00Block3333[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block3333_checked

theorem rawFrame00Block3334_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block3334=true := by decide +kernel
theorem rawFrame00Block3334_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block3334=true := adjacent_block_sound 0 (by decide) rawFrame00Block3334 rawFrame00Block3334_adjacent_checked
theorem rawFrame00Block3334_size_checked : (rawFrame00Block3334.size==256)=true := by decide +kernel
theorem rawFrame00Block3334_boundary_checked : decide (rawFrame00Block3333[rawFrame00Block3333.size-1]!.singletonWord < rawFrame00Block3334[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block3334_checked

theorem rawFrame00Block3335_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block3335=true := by decide +kernel
theorem rawFrame00Block3335_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block3335=true := adjacent_block_sound 0 (by decide) rawFrame00Block3335 rawFrame00Block3335_adjacent_checked
theorem rawFrame00Block3335_size_checked : (rawFrame00Block3335.size==256)=true := by decide +kernel
theorem rawFrame00Block3335_boundary_checked : decide (rawFrame00Block3334[rawFrame00Block3334.size-1]!.singletonWord < rawFrame00Block3335[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block3335_checked

theorem rawFrame00Block3336_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block3336=true := by decide +kernel
theorem rawFrame00Block3336_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block3336=true := adjacent_block_sound 0 (by decide) rawFrame00Block3336 rawFrame00Block3336_adjacent_checked
theorem rawFrame00Block3336_size_checked : (rawFrame00Block3336.size==256)=true := by decide +kernel
theorem rawFrame00Block3336_boundary_checked : decide (rawFrame00Block3335[rawFrame00Block3335.size-1]!.singletonWord < rawFrame00Block3336[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block3336_checked

theorem rawFrame00Block3337_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block3337=true := by decide +kernel
theorem rawFrame00Block3337_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block3337=true := adjacent_block_sound 0 (by decide) rawFrame00Block3337 rawFrame00Block3337_adjacent_checked
theorem rawFrame00Block3337_size_checked : (rawFrame00Block3337.size==256)=true := by decide +kernel
theorem rawFrame00Block3337_boundary_checked : decide (rawFrame00Block3336[rawFrame00Block3336.size-1]!.singletonWord < rawFrame00Block3337[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block3337_checked

theorem rawFrame00Block3338_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block3338=true := by decide +kernel
theorem rawFrame00Block3338_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block3338=true := adjacent_block_sound 0 (by decide) rawFrame00Block3338 rawFrame00Block3338_adjacent_checked
theorem rawFrame00Block3338_size_checked : (rawFrame00Block3338.size==256)=true := by decide +kernel
theorem rawFrame00Block3338_boundary_checked : decide (rawFrame00Block3337[rawFrame00Block3337.size-1]!.singletonWord < rawFrame00Block3338[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block3338_checked

theorem rawFrame00Block3339_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block3339=true := by decide +kernel
theorem rawFrame00Block3339_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block3339=true := adjacent_block_sound 0 (by decide) rawFrame00Block3339 rawFrame00Block3339_adjacent_checked
theorem rawFrame00Block3339_size_checked : (rawFrame00Block3339.size==256)=true := by decide +kernel
theorem rawFrame00Block3339_boundary_checked : decide (rawFrame00Block3338[rawFrame00Block3338.size-1]!.singletonWord < rawFrame00Block3339[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block3339_checked

theorem rawFrame00Block3340_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block3340=true := by decide +kernel
theorem rawFrame00Block3340_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block3340=true := adjacent_block_sound 0 (by decide) rawFrame00Block3340 rawFrame00Block3340_adjacent_checked
theorem rawFrame00Block3340_size_checked : (rawFrame00Block3340.size==256)=true := by decide +kernel
theorem rawFrame00Block3340_boundary_checked : decide (rawFrame00Block3339[rawFrame00Block3339.size-1]!.singletonWord < rawFrame00Block3340[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block3340_checked

theorem rawFrame00Block3341_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block3341=true := by decide +kernel
theorem rawFrame00Block3341_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block3341=true := adjacent_block_sound 0 (by decide) rawFrame00Block3341 rawFrame00Block3341_adjacent_checked
theorem rawFrame00Block3341_size_checked : (rawFrame00Block3341.size==256)=true := by decide +kernel
theorem rawFrame00Block3341_boundary_checked : decide (rawFrame00Block3340[rawFrame00Block3340.size-1]!.singletonWord < rawFrame00Block3341[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block3341_checked

theorem rawFrame00Block3342_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block3342=true := by decide +kernel
theorem rawFrame00Block3342_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block3342=true := adjacent_block_sound 0 (by decide) rawFrame00Block3342 rawFrame00Block3342_adjacent_checked
theorem rawFrame00Block3342_size_checked : (rawFrame00Block3342.size==256)=true := by decide +kernel
theorem rawFrame00Block3342_boundary_checked : decide (rawFrame00Block3341[rawFrame00Block3341.size-1]!.singletonWord < rawFrame00Block3342[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block3342_checked

theorem rawFrame00Block3343_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block3343=true := by decide +kernel
theorem rawFrame00Block3343_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block3343=true := adjacent_block_sound 0 (by decide) rawFrame00Block3343 rawFrame00Block3343_adjacent_checked
theorem rawFrame00Block3343_size_checked : (rawFrame00Block3343.size==256)=true := by decide +kernel
theorem rawFrame00Block3343_boundary_checked : decide (rawFrame00Block3342[rawFrame00Block3342.size-1]!.singletonWord < rawFrame00Block3343[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block3343_checked

theorem rawFrame00Block3344_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block3344=true := by decide +kernel
theorem rawFrame00Block3344_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block3344=true := adjacent_block_sound 0 (by decide) rawFrame00Block3344 rawFrame00Block3344_adjacent_checked
theorem rawFrame00Block3344_size_checked : (rawFrame00Block3344.size==256)=true := by decide +kernel
theorem rawFrame00Block3344_boundary_checked : decide (rawFrame00Block3343[rawFrame00Block3343.size-1]!.singletonWord < rawFrame00Block3344[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block3344_checked

theorem rawFrame00Block3345_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block3345=true := by decide +kernel
theorem rawFrame00Block3345_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block3345=true := adjacent_block_sound 0 (by decide) rawFrame00Block3345 rawFrame00Block3345_adjacent_checked
theorem rawFrame00Block3345_size_checked : (rawFrame00Block3345.size==256)=true := by decide +kernel
theorem rawFrame00Block3345_boundary_checked : decide (rawFrame00Block3344[rawFrame00Block3344.size-1]!.singletonWord < rawFrame00Block3345[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block3345_checked

theorem rawFrame00Block3346_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block3346=true := by decide +kernel
theorem rawFrame00Block3346_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block3346=true := adjacent_block_sound 0 (by decide) rawFrame00Block3346 rawFrame00Block3346_adjacent_checked
theorem rawFrame00Block3346_size_checked : (rawFrame00Block3346.size==256)=true := by decide +kernel
theorem rawFrame00Block3346_boundary_checked : decide (rawFrame00Block3345[rawFrame00Block3345.size-1]!.singletonWord < rawFrame00Block3346[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block3346_checked

theorem rawFrame00Block3347_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block3347=true := by decide +kernel
theorem rawFrame00Block3347_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block3347=true := adjacent_block_sound 0 (by decide) rawFrame00Block3347 rawFrame00Block3347_adjacent_checked
theorem rawFrame00Block3347_size_checked : (rawFrame00Block3347.size==256)=true := by decide +kernel
theorem rawFrame00Block3347_boundary_checked : decide (rawFrame00Block3346[rawFrame00Block3346.size-1]!.singletonWord < rawFrame00Block3347[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block3347_checked

theorem rawFrame00Block3348_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block3348=true := by decide +kernel
theorem rawFrame00Block3348_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block3348=true := adjacent_block_sound 0 (by decide) rawFrame00Block3348 rawFrame00Block3348_adjacent_checked
theorem rawFrame00Block3348_size_checked : (rawFrame00Block3348.size==256)=true := by decide +kernel
theorem rawFrame00Block3348_boundary_checked : decide (rawFrame00Block3347[rawFrame00Block3347.size-1]!.singletonWord < rawFrame00Block3348[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block3348_checked

theorem rawFrame00Block3349_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block3349=true := by decide +kernel
theorem rawFrame00Block3349_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block3349=true := adjacent_block_sound 0 (by decide) rawFrame00Block3349 rawFrame00Block3349_adjacent_checked
theorem rawFrame00Block3349_size_checked : (rawFrame00Block3349.size==256)=true := by decide +kernel
theorem rawFrame00Block3349_boundary_checked : decide (rawFrame00Block3348[rawFrame00Block3348.size-1]!.singletonWord < rawFrame00Block3349[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block3349_checked

theorem rawFrame00Block3350_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block3350=true := by decide +kernel
theorem rawFrame00Block3350_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block3350=true := adjacent_block_sound 0 (by decide) rawFrame00Block3350 rawFrame00Block3350_adjacent_checked
theorem rawFrame00Block3350_size_checked : (rawFrame00Block3350.size==256)=true := by decide +kernel
theorem rawFrame00Block3350_boundary_checked : decide (rawFrame00Block3349[rawFrame00Block3349.size-1]!.singletonWord < rawFrame00Block3350[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block3350_checked

theorem rawFrame00Block3351_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block3351=true := by decide +kernel
theorem rawFrame00Block3351_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block3351=true := adjacent_block_sound 0 (by decide) rawFrame00Block3351 rawFrame00Block3351_adjacent_checked
theorem rawFrame00Block3351_size_checked : (rawFrame00Block3351.size==256)=true := by decide +kernel
theorem rawFrame00Block3351_boundary_checked : decide (rawFrame00Block3350[rawFrame00Block3350.size-1]!.singletonWord < rawFrame00Block3351[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block3351_checked

theorem rawFrame00Block3352_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block3352=true := by decide +kernel
theorem rawFrame00Block3352_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block3352=true := adjacent_block_sound 0 (by decide) rawFrame00Block3352 rawFrame00Block3352_adjacent_checked
theorem rawFrame00Block3352_size_checked : (rawFrame00Block3352.size==256)=true := by decide +kernel
theorem rawFrame00Block3352_boundary_checked : decide (rawFrame00Block3351[rawFrame00Block3351.size-1]!.singletonWord < rawFrame00Block3352[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block3352_checked

theorem rawFrame00Block3353_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block3353=true := by decide +kernel
theorem rawFrame00Block3353_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block3353=true := adjacent_block_sound 0 (by decide) rawFrame00Block3353 rawFrame00Block3353_adjacent_checked
theorem rawFrame00Block3353_size_checked : (rawFrame00Block3353.size==256)=true := by decide +kernel
theorem rawFrame00Block3353_boundary_checked : decide (rawFrame00Block3352[rawFrame00Block3352.size-1]!.singletonWord < rawFrame00Block3353[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block3353_checked

theorem rawFrame00Block3354_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block3354=true := by decide +kernel
theorem rawFrame00Block3354_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block3354=true := adjacent_block_sound 0 (by decide) rawFrame00Block3354 rawFrame00Block3354_adjacent_checked
theorem rawFrame00Block3354_size_checked : (rawFrame00Block3354.size==256)=true := by decide +kernel
theorem rawFrame00Block3354_boundary_checked : decide (rawFrame00Block3353[rawFrame00Block3353.size-1]!.singletonWord < rawFrame00Block3354[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block3354_checked

theorem rawFrame00Block3355_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block3355=true := by decide +kernel
theorem rawFrame00Block3355_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block3355=true := adjacent_block_sound 0 (by decide) rawFrame00Block3355 rawFrame00Block3355_adjacent_checked
theorem rawFrame00Block3355_size_checked : (rawFrame00Block3355.size==256)=true := by decide +kernel
theorem rawFrame00Block3355_boundary_checked : decide (rawFrame00Block3354[rawFrame00Block3354.size-1]!.singletonWord < rawFrame00Block3355[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block3355_checked

theorem rawFrame00Block3356_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block3356=true := by decide +kernel
theorem rawFrame00Block3356_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block3356=true := adjacent_block_sound 0 (by decide) rawFrame00Block3356 rawFrame00Block3356_adjacent_checked
theorem rawFrame00Block3356_size_checked : (rawFrame00Block3356.size==256)=true := by decide +kernel
theorem rawFrame00Block3356_boundary_checked : decide (rawFrame00Block3355[rawFrame00Block3355.size-1]!.singletonWord < rawFrame00Block3356[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block3356_checked

theorem rawFrame00Block3357_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block3357=true := by decide +kernel
theorem rawFrame00Block3357_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block3357=true := adjacent_block_sound 0 (by decide) rawFrame00Block3357 rawFrame00Block3357_adjacent_checked
theorem rawFrame00Block3357_size_checked : (rawFrame00Block3357.size==256)=true := by decide +kernel
theorem rawFrame00Block3357_boundary_checked : decide (rawFrame00Block3356[rawFrame00Block3356.size-1]!.singletonWord < rawFrame00Block3357[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block3357_checked

theorem rawFrame00Block3358_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block3358=true := by decide +kernel
theorem rawFrame00Block3358_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block3358=true := adjacent_block_sound 0 (by decide) rawFrame00Block3358 rawFrame00Block3358_adjacent_checked
theorem rawFrame00Block3358_size_checked : (rawFrame00Block3358.size==256)=true := by decide +kernel
theorem rawFrame00Block3358_boundary_checked : decide (rawFrame00Block3357[rawFrame00Block3357.size-1]!.singletonWord < rawFrame00Block3358[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block3358_checked

theorem rawFrame00Block3359_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block3359=true := by decide +kernel
theorem rawFrame00Block3359_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block3359=true := adjacent_block_sound 0 (by decide) rawFrame00Block3359 rawFrame00Block3359_adjacent_checked
theorem rawFrame00Block3359_size_checked : (rawFrame00Block3359.size==256)=true := by decide +kernel
theorem rawFrame00Block3359_boundary_checked : decide (rawFrame00Block3358[rawFrame00Block3358.size-1]!.singletonWord < rawFrame00Block3359[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block3359_checked

end TanukiP62.RawSyndromeCover.CertificateData
