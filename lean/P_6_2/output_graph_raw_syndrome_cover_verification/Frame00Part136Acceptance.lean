import P_6_2.output_graph_raw_syndrome_cover_verification.Frame00Part136
import P_6_2.output_graph_raw_syndrome_cover_verification.Frames
import P_6_2.output_graph_raw_syndrome_cover_verification.NormalizedTargets
import P_6_2.output_graph_raw_syndrome_cover_verification.Checks
import P_6_2.output_graph_raw_syndrome_cover_verification.AdjacentListEvaluation
import P_6_2.output_graph_raw_syndrome_cover_verification.Frame00Part135
namespace TanukiP62.RawSyndromeCover.CertificateData
open CoordinateSwapEvaluation
set_option maxHeartbeats 0
set_option maxRecDepth 100000

theorem rawFrame00Block4352_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block4352=true := by decide +kernel
theorem rawFrame00Block4352_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block4352=true := adjacent_block_sound 0 (by decide) rawFrame00Block4352 rawFrame00Block4352_adjacent_checked
theorem rawFrame00Block4352_size_checked : (rawFrame00Block4352.size==256)=true := by decide +kernel
theorem rawFrame00Block4352_boundary_checked : decide (rawFrame00Block4351[rawFrame00Block4351.size-1]!.singletonWord < rawFrame00Block4352[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block4352_checked

theorem rawFrame00Block4353_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block4353=true := by decide +kernel
theorem rawFrame00Block4353_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block4353=true := adjacent_block_sound 0 (by decide) rawFrame00Block4353 rawFrame00Block4353_adjacent_checked
theorem rawFrame00Block4353_size_checked : (rawFrame00Block4353.size==256)=true := by decide +kernel
theorem rawFrame00Block4353_boundary_checked : decide (rawFrame00Block4352[rawFrame00Block4352.size-1]!.singletonWord < rawFrame00Block4353[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block4353_checked

theorem rawFrame00Block4354_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block4354=true := by decide +kernel
theorem rawFrame00Block4354_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block4354=true := adjacent_block_sound 0 (by decide) rawFrame00Block4354 rawFrame00Block4354_adjacent_checked
theorem rawFrame00Block4354_size_checked : (rawFrame00Block4354.size==256)=true := by decide +kernel
theorem rawFrame00Block4354_boundary_checked : decide (rawFrame00Block4353[rawFrame00Block4353.size-1]!.singletonWord < rawFrame00Block4354[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block4354_checked

theorem rawFrame00Block4355_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block4355=true := by decide +kernel
theorem rawFrame00Block4355_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block4355=true := adjacent_block_sound 0 (by decide) rawFrame00Block4355 rawFrame00Block4355_adjacent_checked
theorem rawFrame00Block4355_size_checked : (rawFrame00Block4355.size==256)=true := by decide +kernel
theorem rawFrame00Block4355_boundary_checked : decide (rawFrame00Block4354[rawFrame00Block4354.size-1]!.singletonWord < rawFrame00Block4355[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block4355_checked

theorem rawFrame00Block4356_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block4356=true := by decide +kernel
theorem rawFrame00Block4356_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block4356=true := adjacent_block_sound 0 (by decide) rawFrame00Block4356 rawFrame00Block4356_adjacent_checked
theorem rawFrame00Block4356_size_checked : (rawFrame00Block4356.size==256)=true := by decide +kernel
theorem rawFrame00Block4356_boundary_checked : decide (rawFrame00Block4355[rawFrame00Block4355.size-1]!.singletonWord < rawFrame00Block4356[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block4356_checked

theorem rawFrame00Block4357_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block4357=true := by decide +kernel
theorem rawFrame00Block4357_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block4357=true := adjacent_block_sound 0 (by decide) rawFrame00Block4357 rawFrame00Block4357_adjacent_checked
theorem rawFrame00Block4357_size_checked : (rawFrame00Block4357.size==256)=true := by decide +kernel
theorem rawFrame00Block4357_boundary_checked : decide (rawFrame00Block4356[rawFrame00Block4356.size-1]!.singletonWord < rawFrame00Block4357[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block4357_checked

theorem rawFrame00Block4358_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block4358=true := by decide +kernel
theorem rawFrame00Block4358_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block4358=true := adjacent_block_sound 0 (by decide) rawFrame00Block4358 rawFrame00Block4358_adjacent_checked
theorem rawFrame00Block4358_size_checked : (rawFrame00Block4358.size==256)=true := by decide +kernel
theorem rawFrame00Block4358_boundary_checked : decide (rawFrame00Block4357[rawFrame00Block4357.size-1]!.singletonWord < rawFrame00Block4358[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block4358_checked

theorem rawFrame00Block4359_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block4359=true := by decide +kernel
theorem rawFrame00Block4359_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block4359=true := adjacent_block_sound 0 (by decide) rawFrame00Block4359 rawFrame00Block4359_adjacent_checked
theorem rawFrame00Block4359_size_checked : (rawFrame00Block4359.size==256)=true := by decide +kernel
theorem rawFrame00Block4359_boundary_checked : decide (rawFrame00Block4358[rawFrame00Block4358.size-1]!.singletonWord < rawFrame00Block4359[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block4359_checked

theorem rawFrame00Block4360_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block4360=true := by decide +kernel
theorem rawFrame00Block4360_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block4360=true := adjacent_block_sound 0 (by decide) rawFrame00Block4360 rawFrame00Block4360_adjacent_checked
theorem rawFrame00Block4360_size_checked : (rawFrame00Block4360.size==256)=true := by decide +kernel
theorem rawFrame00Block4360_boundary_checked : decide (rawFrame00Block4359[rawFrame00Block4359.size-1]!.singletonWord < rawFrame00Block4360[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block4360_checked

theorem rawFrame00Block4361_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block4361=true := by decide +kernel
theorem rawFrame00Block4361_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block4361=true := adjacent_block_sound 0 (by decide) rawFrame00Block4361 rawFrame00Block4361_adjacent_checked
theorem rawFrame00Block4361_size_checked : (rawFrame00Block4361.size==256)=true := by decide +kernel
theorem rawFrame00Block4361_boundary_checked : decide (rawFrame00Block4360[rawFrame00Block4360.size-1]!.singletonWord < rawFrame00Block4361[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block4361_checked

theorem rawFrame00Block4362_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block4362=true := by decide +kernel
theorem rawFrame00Block4362_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block4362=true := adjacent_block_sound 0 (by decide) rawFrame00Block4362 rawFrame00Block4362_adjacent_checked
theorem rawFrame00Block4362_size_checked : (rawFrame00Block4362.size==256)=true := by decide +kernel
theorem rawFrame00Block4362_boundary_checked : decide (rawFrame00Block4361[rawFrame00Block4361.size-1]!.singletonWord < rawFrame00Block4362[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block4362_checked

theorem rawFrame00Block4363_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block4363=true := by decide +kernel
theorem rawFrame00Block4363_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block4363=true := adjacent_block_sound 0 (by decide) rawFrame00Block4363 rawFrame00Block4363_adjacent_checked
theorem rawFrame00Block4363_size_checked : (rawFrame00Block4363.size==256)=true := by decide +kernel
theorem rawFrame00Block4363_boundary_checked : decide (rawFrame00Block4362[rawFrame00Block4362.size-1]!.singletonWord < rawFrame00Block4363[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block4363_checked

theorem rawFrame00Block4364_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block4364=true := by decide +kernel
theorem rawFrame00Block4364_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block4364=true := adjacent_block_sound 0 (by decide) rawFrame00Block4364 rawFrame00Block4364_adjacent_checked
theorem rawFrame00Block4364_size_checked : (rawFrame00Block4364.size==256)=true := by decide +kernel
theorem rawFrame00Block4364_boundary_checked : decide (rawFrame00Block4363[rawFrame00Block4363.size-1]!.singletonWord < rawFrame00Block4364[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block4364_checked

theorem rawFrame00Block4365_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block4365=true := by decide +kernel
theorem rawFrame00Block4365_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block4365=true := adjacent_block_sound 0 (by decide) rawFrame00Block4365 rawFrame00Block4365_adjacent_checked
theorem rawFrame00Block4365_size_checked : (rawFrame00Block4365.size==256)=true := by decide +kernel
theorem rawFrame00Block4365_boundary_checked : decide (rawFrame00Block4364[rawFrame00Block4364.size-1]!.singletonWord < rawFrame00Block4365[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block4365_checked

theorem rawFrame00Block4366_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block4366=true := by decide +kernel
theorem rawFrame00Block4366_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block4366=true := adjacent_block_sound 0 (by decide) rawFrame00Block4366 rawFrame00Block4366_adjacent_checked
theorem rawFrame00Block4366_size_checked : (rawFrame00Block4366.size==256)=true := by decide +kernel
theorem rawFrame00Block4366_boundary_checked : decide (rawFrame00Block4365[rawFrame00Block4365.size-1]!.singletonWord < rawFrame00Block4366[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block4366_checked

theorem rawFrame00Block4367_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block4367=true := by decide +kernel
theorem rawFrame00Block4367_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block4367=true := adjacent_block_sound 0 (by decide) rawFrame00Block4367 rawFrame00Block4367_adjacent_checked
theorem rawFrame00Block4367_size_checked : (rawFrame00Block4367.size==256)=true := by decide +kernel
theorem rawFrame00Block4367_boundary_checked : decide (rawFrame00Block4366[rawFrame00Block4366.size-1]!.singletonWord < rawFrame00Block4367[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block4367_checked

theorem rawFrame00Block4368_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block4368=true := by decide +kernel
theorem rawFrame00Block4368_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block4368=true := adjacent_block_sound 0 (by decide) rawFrame00Block4368 rawFrame00Block4368_adjacent_checked
theorem rawFrame00Block4368_size_checked : (rawFrame00Block4368.size==256)=true := by decide +kernel
theorem rawFrame00Block4368_boundary_checked : decide (rawFrame00Block4367[rawFrame00Block4367.size-1]!.singletonWord < rawFrame00Block4368[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block4368_checked

theorem rawFrame00Block4369_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block4369=true := by decide +kernel
theorem rawFrame00Block4369_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block4369=true := adjacent_block_sound 0 (by decide) rawFrame00Block4369 rawFrame00Block4369_adjacent_checked
theorem rawFrame00Block4369_size_checked : (rawFrame00Block4369.size==256)=true := by decide +kernel
theorem rawFrame00Block4369_boundary_checked : decide (rawFrame00Block4368[rawFrame00Block4368.size-1]!.singletonWord < rawFrame00Block4369[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block4369_checked

theorem rawFrame00Block4370_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block4370=true := by decide +kernel
theorem rawFrame00Block4370_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block4370=true := adjacent_block_sound 0 (by decide) rawFrame00Block4370 rawFrame00Block4370_adjacent_checked
theorem rawFrame00Block4370_size_checked : (rawFrame00Block4370.size==256)=true := by decide +kernel
theorem rawFrame00Block4370_boundary_checked : decide (rawFrame00Block4369[rawFrame00Block4369.size-1]!.singletonWord < rawFrame00Block4370[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block4370_checked

theorem rawFrame00Block4371_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block4371=true := by decide +kernel
theorem rawFrame00Block4371_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block4371=true := adjacent_block_sound 0 (by decide) rawFrame00Block4371 rawFrame00Block4371_adjacent_checked
theorem rawFrame00Block4371_size_checked : (rawFrame00Block4371.size==256)=true := by decide +kernel
theorem rawFrame00Block4371_boundary_checked : decide (rawFrame00Block4370[rawFrame00Block4370.size-1]!.singletonWord < rawFrame00Block4371[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block4371_checked

theorem rawFrame00Block4372_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block4372=true := by decide +kernel
theorem rawFrame00Block4372_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block4372=true := adjacent_block_sound 0 (by decide) rawFrame00Block4372 rawFrame00Block4372_adjacent_checked
theorem rawFrame00Block4372_size_checked : (rawFrame00Block4372.size==256)=true := by decide +kernel
theorem rawFrame00Block4372_boundary_checked : decide (rawFrame00Block4371[rawFrame00Block4371.size-1]!.singletonWord < rawFrame00Block4372[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block4372_checked

theorem rawFrame00Block4373_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block4373=true := by decide +kernel
theorem rawFrame00Block4373_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block4373=true := adjacent_block_sound 0 (by decide) rawFrame00Block4373 rawFrame00Block4373_adjacent_checked
theorem rawFrame00Block4373_size_checked : (rawFrame00Block4373.size==256)=true := by decide +kernel
theorem rawFrame00Block4373_boundary_checked : decide (rawFrame00Block4372[rawFrame00Block4372.size-1]!.singletonWord < rawFrame00Block4373[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block4373_checked

theorem rawFrame00Block4374_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block4374=true := by decide +kernel
theorem rawFrame00Block4374_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block4374=true := adjacent_block_sound 0 (by decide) rawFrame00Block4374 rawFrame00Block4374_adjacent_checked
theorem rawFrame00Block4374_size_checked : (rawFrame00Block4374.size==256)=true := by decide +kernel
theorem rawFrame00Block4374_boundary_checked : decide (rawFrame00Block4373[rawFrame00Block4373.size-1]!.singletonWord < rawFrame00Block4374[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block4374_checked

theorem rawFrame00Block4375_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block4375=true := by decide +kernel
theorem rawFrame00Block4375_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block4375=true := adjacent_block_sound 0 (by decide) rawFrame00Block4375 rawFrame00Block4375_adjacent_checked
theorem rawFrame00Block4375_size_checked : (rawFrame00Block4375.size==256)=true := by decide +kernel
theorem rawFrame00Block4375_boundary_checked : decide (rawFrame00Block4374[rawFrame00Block4374.size-1]!.singletonWord < rawFrame00Block4375[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block4375_checked

theorem rawFrame00Block4376_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block4376=true := by decide +kernel
theorem rawFrame00Block4376_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block4376=true := adjacent_block_sound 0 (by decide) rawFrame00Block4376 rawFrame00Block4376_adjacent_checked
theorem rawFrame00Block4376_size_checked : (rawFrame00Block4376.size==256)=true := by decide +kernel
theorem rawFrame00Block4376_boundary_checked : decide (rawFrame00Block4375[rawFrame00Block4375.size-1]!.singletonWord < rawFrame00Block4376[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block4376_checked

theorem rawFrame00Block4377_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block4377=true := by decide +kernel
theorem rawFrame00Block4377_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block4377=true := adjacent_block_sound 0 (by decide) rawFrame00Block4377 rawFrame00Block4377_adjacent_checked
theorem rawFrame00Block4377_size_checked : (rawFrame00Block4377.size==256)=true := by decide +kernel
theorem rawFrame00Block4377_boundary_checked : decide (rawFrame00Block4376[rawFrame00Block4376.size-1]!.singletonWord < rawFrame00Block4377[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block4377_checked

theorem rawFrame00Block4378_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block4378=true := by decide +kernel
theorem rawFrame00Block4378_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block4378=true := adjacent_block_sound 0 (by decide) rawFrame00Block4378 rawFrame00Block4378_adjacent_checked
theorem rawFrame00Block4378_size_checked : (rawFrame00Block4378.size==256)=true := by decide +kernel
theorem rawFrame00Block4378_boundary_checked : decide (rawFrame00Block4377[rawFrame00Block4377.size-1]!.singletonWord < rawFrame00Block4378[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block4378_checked

theorem rawFrame00Block4379_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block4379=true := by decide +kernel
theorem rawFrame00Block4379_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block4379=true := adjacent_block_sound 0 (by decide) rawFrame00Block4379 rawFrame00Block4379_adjacent_checked
theorem rawFrame00Block4379_size_checked : (rawFrame00Block4379.size==256)=true := by decide +kernel
theorem rawFrame00Block4379_boundary_checked : decide (rawFrame00Block4378[rawFrame00Block4378.size-1]!.singletonWord < rawFrame00Block4379[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block4379_checked

theorem rawFrame00Block4380_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block4380=true := by decide +kernel
theorem rawFrame00Block4380_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block4380=true := adjacent_block_sound 0 (by decide) rawFrame00Block4380 rawFrame00Block4380_adjacent_checked
theorem rawFrame00Block4380_size_checked : (rawFrame00Block4380.size==256)=true := by decide +kernel
theorem rawFrame00Block4380_boundary_checked : decide (rawFrame00Block4379[rawFrame00Block4379.size-1]!.singletonWord < rawFrame00Block4380[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block4380_checked

theorem rawFrame00Block4381_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block4381=true := by decide +kernel
theorem rawFrame00Block4381_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block4381=true := adjacent_block_sound 0 (by decide) rawFrame00Block4381 rawFrame00Block4381_adjacent_checked
theorem rawFrame00Block4381_size_checked : (rawFrame00Block4381.size==256)=true := by decide +kernel
theorem rawFrame00Block4381_boundary_checked : decide (rawFrame00Block4380[rawFrame00Block4380.size-1]!.singletonWord < rawFrame00Block4381[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block4381_checked

theorem rawFrame00Block4382_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block4382=true := by decide +kernel
theorem rawFrame00Block4382_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block4382=true := adjacent_block_sound 0 (by decide) rawFrame00Block4382 rawFrame00Block4382_adjacent_checked
theorem rawFrame00Block4382_size_checked : (rawFrame00Block4382.size==256)=true := by decide +kernel
theorem rawFrame00Block4382_boundary_checked : decide (rawFrame00Block4381[rawFrame00Block4381.size-1]!.singletonWord < rawFrame00Block4382[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block4382_checked

theorem rawFrame00Block4383_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block4383=true := by decide +kernel
theorem rawFrame00Block4383_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block4383=true := adjacent_block_sound 0 (by decide) rawFrame00Block4383 rawFrame00Block4383_adjacent_checked
theorem rawFrame00Block4383_size_checked : (rawFrame00Block4383.size==256)=true := by decide +kernel
theorem rawFrame00Block4383_boundary_checked : decide (rawFrame00Block4382[rawFrame00Block4382.size-1]!.singletonWord < rawFrame00Block4383[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block4383_checked

end TanukiP62.RawSyndromeCover.CertificateData
