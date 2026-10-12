import P_6_2.output_graph_raw_syndrome_cover_verification.Frame01Part011
import P_6_2.output_graph_raw_syndrome_cover_verification.Frames
import P_6_2.output_graph_raw_syndrome_cover_verification.NormalizedTargets
import P_6_2.output_graph_raw_syndrome_cover_verification.Checks
import P_6_2.output_graph_raw_syndrome_cover_verification.AdjacentListEvaluation
import P_6_2.output_graph_raw_syndrome_cover_verification.Frame01Part010
namespace TanukiP62.RawSyndromeCover.CertificateData
open CoordinateSwapEvaluation
set_option maxHeartbeats 0
set_option maxRecDepth 100000

theorem rawFrame01Block0352_adjacent_checked : adjacentBlockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) (familyProgram 1) rawFrame01Block0352=true := by decide +kernel
theorem rawFrame01Block0352_checked : blockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) rawFrame01Block0352=true := adjacent_block_sound 1 (by decide) rawFrame01Block0352 rawFrame01Block0352_adjacent_checked
theorem rawFrame01Block0352_size_checked : (rawFrame01Block0352.size==256)=true := by decide +kernel
theorem rawFrame01Block0352_boundary_checked : decide (rawFrame01Block0351[rawFrame01Block0351.size-1]!.singletonWord < rawFrame01Block0352[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame01Block0352_checked

theorem rawFrame01Block0353_adjacent_checked : adjacentBlockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) (familyProgram 1) rawFrame01Block0353=true := by decide +kernel
theorem rawFrame01Block0353_checked : blockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) rawFrame01Block0353=true := adjacent_block_sound 1 (by decide) rawFrame01Block0353 rawFrame01Block0353_adjacent_checked
theorem rawFrame01Block0353_size_checked : (rawFrame01Block0353.size==256)=true := by decide +kernel
theorem rawFrame01Block0353_boundary_checked : decide (rawFrame01Block0352[rawFrame01Block0352.size-1]!.singletonWord < rawFrame01Block0353[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame01Block0353_checked

theorem rawFrame01Block0354_adjacent_checked : adjacentBlockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) (familyProgram 1) rawFrame01Block0354=true := by decide +kernel
theorem rawFrame01Block0354_checked : blockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) rawFrame01Block0354=true := adjacent_block_sound 1 (by decide) rawFrame01Block0354 rawFrame01Block0354_adjacent_checked
theorem rawFrame01Block0354_size_checked : (rawFrame01Block0354.size==256)=true := by decide +kernel
theorem rawFrame01Block0354_boundary_checked : decide (rawFrame01Block0353[rawFrame01Block0353.size-1]!.singletonWord < rawFrame01Block0354[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame01Block0354_checked

theorem rawFrame01Block0355_adjacent_checked : adjacentBlockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) (familyProgram 1) rawFrame01Block0355=true := by decide +kernel
theorem rawFrame01Block0355_checked : blockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) rawFrame01Block0355=true := adjacent_block_sound 1 (by decide) rawFrame01Block0355 rawFrame01Block0355_adjacent_checked
theorem rawFrame01Block0355_size_checked : (rawFrame01Block0355.size==256)=true := by decide +kernel
theorem rawFrame01Block0355_boundary_checked : decide (rawFrame01Block0354[rawFrame01Block0354.size-1]!.singletonWord < rawFrame01Block0355[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame01Block0355_checked

theorem rawFrame01Block0356_adjacent_checked : adjacentBlockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) (familyProgram 1) rawFrame01Block0356=true := by decide +kernel
theorem rawFrame01Block0356_checked : blockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) rawFrame01Block0356=true := adjacent_block_sound 1 (by decide) rawFrame01Block0356 rawFrame01Block0356_adjacent_checked
theorem rawFrame01Block0356_size_checked : (rawFrame01Block0356.size==256)=true := by decide +kernel
theorem rawFrame01Block0356_boundary_checked : decide (rawFrame01Block0355[rawFrame01Block0355.size-1]!.singletonWord < rawFrame01Block0356[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame01Block0356_checked

theorem rawFrame01Block0357_adjacent_checked : adjacentBlockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) (familyProgram 1) rawFrame01Block0357=true := by decide +kernel
theorem rawFrame01Block0357_checked : blockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) rawFrame01Block0357=true := adjacent_block_sound 1 (by decide) rawFrame01Block0357 rawFrame01Block0357_adjacent_checked
theorem rawFrame01Block0357_size_checked : (rawFrame01Block0357.size==256)=true := by decide +kernel
theorem rawFrame01Block0357_boundary_checked : decide (rawFrame01Block0356[rawFrame01Block0356.size-1]!.singletonWord < rawFrame01Block0357[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame01Block0357_checked

theorem rawFrame01Block0358_adjacent_checked : adjacentBlockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) (familyProgram 1) rawFrame01Block0358=true := by decide +kernel
theorem rawFrame01Block0358_checked : blockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) rawFrame01Block0358=true := adjacent_block_sound 1 (by decide) rawFrame01Block0358 rawFrame01Block0358_adjacent_checked
theorem rawFrame01Block0358_size_checked : (rawFrame01Block0358.size==256)=true := by decide +kernel
theorem rawFrame01Block0358_boundary_checked : decide (rawFrame01Block0357[rawFrame01Block0357.size-1]!.singletonWord < rawFrame01Block0358[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame01Block0358_checked

theorem rawFrame01Block0359_adjacent_checked : adjacentBlockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) (familyProgram 1) rawFrame01Block0359=true := by decide +kernel
theorem rawFrame01Block0359_checked : blockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) rawFrame01Block0359=true := adjacent_block_sound 1 (by decide) rawFrame01Block0359 rawFrame01Block0359_adjacent_checked
theorem rawFrame01Block0359_size_checked : (rawFrame01Block0359.size==256)=true := by decide +kernel
theorem rawFrame01Block0359_boundary_checked : decide (rawFrame01Block0358[rawFrame01Block0358.size-1]!.singletonWord < rawFrame01Block0359[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame01Block0359_checked

theorem rawFrame01Block0360_adjacent_checked : adjacentBlockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) (familyProgram 1) rawFrame01Block0360=true := by decide +kernel
theorem rawFrame01Block0360_checked : blockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) rawFrame01Block0360=true := adjacent_block_sound 1 (by decide) rawFrame01Block0360 rawFrame01Block0360_adjacent_checked
theorem rawFrame01Block0360_size_checked : (rawFrame01Block0360.size==256)=true := by decide +kernel
theorem rawFrame01Block0360_boundary_checked : decide (rawFrame01Block0359[rawFrame01Block0359.size-1]!.singletonWord < rawFrame01Block0360[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame01Block0360_checked

theorem rawFrame01Block0361_adjacent_checked : adjacentBlockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) (familyProgram 1) rawFrame01Block0361=true := by decide +kernel
theorem rawFrame01Block0361_checked : blockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) rawFrame01Block0361=true := adjacent_block_sound 1 (by decide) rawFrame01Block0361 rawFrame01Block0361_adjacent_checked
theorem rawFrame01Block0361_size_checked : (rawFrame01Block0361.size==256)=true := by decide +kernel
theorem rawFrame01Block0361_boundary_checked : decide (rawFrame01Block0360[rawFrame01Block0360.size-1]!.singletonWord < rawFrame01Block0361[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame01Block0361_checked

theorem rawFrame01Block0362_adjacent_checked : adjacentBlockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) (familyProgram 1) rawFrame01Block0362=true := by decide +kernel
theorem rawFrame01Block0362_checked : blockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) rawFrame01Block0362=true := adjacent_block_sound 1 (by decide) rawFrame01Block0362 rawFrame01Block0362_adjacent_checked
theorem rawFrame01Block0362_size_checked : (rawFrame01Block0362.size==256)=true := by decide +kernel
theorem rawFrame01Block0362_boundary_checked : decide (rawFrame01Block0361[rawFrame01Block0361.size-1]!.singletonWord < rawFrame01Block0362[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame01Block0362_checked

theorem rawFrame01Block0363_adjacent_checked : adjacentBlockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) (familyProgram 1) rawFrame01Block0363=true := by decide +kernel
theorem rawFrame01Block0363_checked : blockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) rawFrame01Block0363=true := adjacent_block_sound 1 (by decide) rawFrame01Block0363 rawFrame01Block0363_adjacent_checked
theorem rawFrame01Block0363_size_checked : (rawFrame01Block0363.size==256)=true := by decide +kernel
theorem rawFrame01Block0363_boundary_checked : decide (rawFrame01Block0362[rawFrame01Block0362.size-1]!.singletonWord < rawFrame01Block0363[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame01Block0363_checked

theorem rawFrame01Block0364_adjacent_checked : adjacentBlockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) (familyProgram 1) rawFrame01Block0364=true := by decide +kernel
theorem rawFrame01Block0364_checked : blockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) rawFrame01Block0364=true := adjacent_block_sound 1 (by decide) rawFrame01Block0364 rawFrame01Block0364_adjacent_checked
theorem rawFrame01Block0364_size_checked : (rawFrame01Block0364.size==256)=true := by decide +kernel
theorem rawFrame01Block0364_boundary_checked : decide (rawFrame01Block0363[rawFrame01Block0363.size-1]!.singletonWord < rawFrame01Block0364[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame01Block0364_checked

theorem rawFrame01Block0365_adjacent_checked : adjacentBlockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) (familyProgram 1) rawFrame01Block0365=true := by decide +kernel
theorem rawFrame01Block0365_checked : blockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) rawFrame01Block0365=true := adjacent_block_sound 1 (by decide) rawFrame01Block0365 rawFrame01Block0365_adjacent_checked
theorem rawFrame01Block0365_size_checked : (rawFrame01Block0365.size==256)=true := by decide +kernel
theorem rawFrame01Block0365_boundary_checked : decide (rawFrame01Block0364[rawFrame01Block0364.size-1]!.singletonWord < rawFrame01Block0365[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame01Block0365_checked

theorem rawFrame01Block0366_adjacent_checked : adjacentBlockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) (familyProgram 1) rawFrame01Block0366=true := by decide +kernel
theorem rawFrame01Block0366_checked : blockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) rawFrame01Block0366=true := adjacent_block_sound 1 (by decide) rawFrame01Block0366 rawFrame01Block0366_adjacent_checked
theorem rawFrame01Block0366_size_checked : (rawFrame01Block0366.size==256)=true := by decide +kernel
theorem rawFrame01Block0366_boundary_checked : decide (rawFrame01Block0365[rawFrame01Block0365.size-1]!.singletonWord < rawFrame01Block0366[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame01Block0366_checked

theorem rawFrame01Block0367_adjacent_checked : adjacentBlockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) (familyProgram 1) rawFrame01Block0367=true := by decide +kernel
theorem rawFrame01Block0367_checked : blockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) rawFrame01Block0367=true := adjacent_block_sound 1 (by decide) rawFrame01Block0367 rawFrame01Block0367_adjacent_checked
theorem rawFrame01Block0367_size_checked : (rawFrame01Block0367.size==256)=true := by decide +kernel
theorem rawFrame01Block0367_boundary_checked : decide (rawFrame01Block0366[rawFrame01Block0366.size-1]!.singletonWord < rawFrame01Block0367[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame01Block0367_checked

theorem rawFrame01Block0368_adjacent_checked : adjacentBlockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) (familyProgram 1) rawFrame01Block0368=true := by decide +kernel
theorem rawFrame01Block0368_checked : blockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) rawFrame01Block0368=true := adjacent_block_sound 1 (by decide) rawFrame01Block0368 rawFrame01Block0368_adjacent_checked
theorem rawFrame01Block0368_size_checked : (rawFrame01Block0368.size==256)=true := by decide +kernel
theorem rawFrame01Block0368_boundary_checked : decide (rawFrame01Block0367[rawFrame01Block0367.size-1]!.singletonWord < rawFrame01Block0368[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame01Block0368_checked

theorem rawFrame01Block0369_adjacent_checked : adjacentBlockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) (familyProgram 1) rawFrame01Block0369=true := by decide +kernel
theorem rawFrame01Block0369_checked : blockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) rawFrame01Block0369=true := adjacent_block_sound 1 (by decide) rawFrame01Block0369 rawFrame01Block0369_adjacent_checked
theorem rawFrame01Block0369_size_checked : (rawFrame01Block0369.size==256)=true := by decide +kernel
theorem rawFrame01Block0369_boundary_checked : decide (rawFrame01Block0368[rawFrame01Block0368.size-1]!.singletonWord < rawFrame01Block0369[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame01Block0369_checked

theorem rawFrame01Block0370_adjacent_checked : adjacentBlockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) (familyProgram 1) rawFrame01Block0370=true := by decide +kernel
theorem rawFrame01Block0370_checked : blockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) rawFrame01Block0370=true := adjacent_block_sound 1 (by decide) rawFrame01Block0370 rawFrame01Block0370_adjacent_checked
theorem rawFrame01Block0370_size_checked : (rawFrame01Block0370.size==256)=true := by decide +kernel
theorem rawFrame01Block0370_boundary_checked : decide (rawFrame01Block0369[rawFrame01Block0369.size-1]!.singletonWord < rawFrame01Block0370[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame01Block0370_checked

theorem rawFrame01Block0371_adjacent_checked : adjacentBlockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) (familyProgram 1) rawFrame01Block0371=true := by decide +kernel
theorem rawFrame01Block0371_checked : blockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) rawFrame01Block0371=true := adjacent_block_sound 1 (by decide) rawFrame01Block0371 rawFrame01Block0371_adjacent_checked
theorem rawFrame01Block0371_size_checked : (rawFrame01Block0371.size==256)=true := by decide +kernel
theorem rawFrame01Block0371_boundary_checked : decide (rawFrame01Block0370[rawFrame01Block0370.size-1]!.singletonWord < rawFrame01Block0371[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame01Block0371_checked

theorem rawFrame01Block0372_adjacent_checked : adjacentBlockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) (familyProgram 1) rawFrame01Block0372=true := by decide +kernel
theorem rawFrame01Block0372_checked : blockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) rawFrame01Block0372=true := adjacent_block_sound 1 (by decide) rawFrame01Block0372 rawFrame01Block0372_adjacent_checked
theorem rawFrame01Block0372_size_checked : (rawFrame01Block0372.size==256)=true := by decide +kernel
theorem rawFrame01Block0372_boundary_checked : decide (rawFrame01Block0371[rawFrame01Block0371.size-1]!.singletonWord < rawFrame01Block0372[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame01Block0372_checked

theorem rawFrame01Block0373_adjacent_checked : adjacentBlockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) (familyProgram 1) rawFrame01Block0373=true := by decide +kernel
theorem rawFrame01Block0373_checked : blockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) rawFrame01Block0373=true := adjacent_block_sound 1 (by decide) rawFrame01Block0373 rawFrame01Block0373_adjacent_checked
theorem rawFrame01Block0373_size_checked : (rawFrame01Block0373.size==256)=true := by decide +kernel
theorem rawFrame01Block0373_boundary_checked : decide (rawFrame01Block0372[rawFrame01Block0372.size-1]!.singletonWord < rawFrame01Block0373[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame01Block0373_checked

theorem rawFrame01Block0374_adjacent_checked : adjacentBlockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) (familyProgram 1) rawFrame01Block0374=true := by decide +kernel
theorem rawFrame01Block0374_checked : blockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) rawFrame01Block0374=true := adjacent_block_sound 1 (by decide) rawFrame01Block0374 rawFrame01Block0374_adjacent_checked
theorem rawFrame01Block0374_size_checked : (rawFrame01Block0374.size==256)=true := by decide +kernel
theorem rawFrame01Block0374_boundary_checked : decide (rawFrame01Block0373[rawFrame01Block0373.size-1]!.singletonWord < rawFrame01Block0374[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame01Block0374_checked

theorem rawFrame01Block0375_adjacent_checked : adjacentBlockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) (familyProgram 1) rawFrame01Block0375=true := by decide +kernel
theorem rawFrame01Block0375_checked : blockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) rawFrame01Block0375=true := adjacent_block_sound 1 (by decide) rawFrame01Block0375 rawFrame01Block0375_adjacent_checked
theorem rawFrame01Block0375_size_checked : (rawFrame01Block0375.size==256)=true := by decide +kernel
theorem rawFrame01Block0375_boundary_checked : decide (rawFrame01Block0374[rawFrame01Block0374.size-1]!.singletonWord < rawFrame01Block0375[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame01Block0375_checked

theorem rawFrame01Block0376_adjacent_checked : adjacentBlockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) (familyProgram 1) rawFrame01Block0376=true := by decide +kernel
theorem rawFrame01Block0376_checked : blockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) rawFrame01Block0376=true := adjacent_block_sound 1 (by decide) rawFrame01Block0376 rawFrame01Block0376_adjacent_checked
theorem rawFrame01Block0376_size_checked : (rawFrame01Block0376.size==256)=true := by decide +kernel
theorem rawFrame01Block0376_boundary_checked : decide (rawFrame01Block0375[rawFrame01Block0375.size-1]!.singletonWord < rawFrame01Block0376[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame01Block0376_checked

theorem rawFrame01Block0377_adjacent_checked : adjacentBlockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) (familyProgram 1) rawFrame01Block0377=true := by decide +kernel
theorem rawFrame01Block0377_checked : blockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) rawFrame01Block0377=true := adjacent_block_sound 1 (by decide) rawFrame01Block0377 rawFrame01Block0377_adjacent_checked
theorem rawFrame01Block0377_size_checked : (rawFrame01Block0377.size==256)=true := by decide +kernel
theorem rawFrame01Block0377_boundary_checked : decide (rawFrame01Block0376[rawFrame01Block0376.size-1]!.singletonWord < rawFrame01Block0377[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame01Block0377_checked

theorem rawFrame01Block0378_adjacent_checked : adjacentBlockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) (familyProgram 1) rawFrame01Block0378=true := by decide +kernel
theorem rawFrame01Block0378_checked : blockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) rawFrame01Block0378=true := adjacent_block_sound 1 (by decide) rawFrame01Block0378 rawFrame01Block0378_adjacent_checked
theorem rawFrame01Block0378_size_checked : (rawFrame01Block0378.size==256)=true := by decide +kernel
theorem rawFrame01Block0378_boundary_checked : decide (rawFrame01Block0377[rawFrame01Block0377.size-1]!.singletonWord < rawFrame01Block0378[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame01Block0378_checked

theorem rawFrame01Block0379_adjacent_checked : adjacentBlockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) (familyProgram 1) rawFrame01Block0379=true := by decide +kernel
theorem rawFrame01Block0379_checked : blockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) rawFrame01Block0379=true := adjacent_block_sound 1 (by decide) rawFrame01Block0379 rawFrame01Block0379_adjacent_checked
theorem rawFrame01Block0379_size_checked : (rawFrame01Block0379.size==256)=true := by decide +kernel
theorem rawFrame01Block0379_boundary_checked : decide (rawFrame01Block0378[rawFrame01Block0378.size-1]!.singletonWord < rawFrame01Block0379[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame01Block0379_checked

theorem rawFrame01Block0380_adjacent_checked : adjacentBlockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) (familyProgram 1) rawFrame01Block0380=true := by decide +kernel
theorem rawFrame01Block0380_checked : blockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) rawFrame01Block0380=true := adjacent_block_sound 1 (by decide) rawFrame01Block0380 rawFrame01Block0380_adjacent_checked
theorem rawFrame01Block0380_size_checked : (rawFrame01Block0380.size==256)=true := by decide +kernel
theorem rawFrame01Block0380_boundary_checked : decide (rawFrame01Block0379[rawFrame01Block0379.size-1]!.singletonWord < rawFrame01Block0380[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame01Block0380_checked

theorem rawFrame01Block0381_adjacent_checked : adjacentBlockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) (familyProgram 1) rawFrame01Block0381=true := by decide +kernel
theorem rawFrame01Block0381_checked : blockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) rawFrame01Block0381=true := adjacent_block_sound 1 (by decide) rawFrame01Block0381 rawFrame01Block0381_adjacent_checked
theorem rawFrame01Block0381_size_checked : (rawFrame01Block0381.size==256)=true := by decide +kernel
theorem rawFrame01Block0381_boundary_checked : decide (rawFrame01Block0380[rawFrame01Block0380.size-1]!.singletonWord < rawFrame01Block0381[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame01Block0381_checked

theorem rawFrame01Block0382_adjacent_checked : adjacentBlockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) (familyProgram 1) rawFrame01Block0382=true := by decide +kernel
theorem rawFrame01Block0382_checked : blockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) rawFrame01Block0382=true := adjacent_block_sound 1 (by decide) rawFrame01Block0382 rawFrame01Block0382_adjacent_checked
theorem rawFrame01Block0382_size_checked : (rawFrame01Block0382.size==256)=true := by decide +kernel
theorem rawFrame01Block0382_boundary_checked : decide (rawFrame01Block0381[rawFrame01Block0381.size-1]!.singletonWord < rawFrame01Block0382[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame01Block0382_checked

theorem rawFrame01Block0383_adjacent_checked : adjacentBlockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) (familyProgram 1) rawFrame01Block0383=true := by decide +kernel
theorem rawFrame01Block0383_checked : blockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) rawFrame01Block0383=true := adjacent_block_sound 1 (by decide) rawFrame01Block0383 rawFrame01Block0383_adjacent_checked
theorem rawFrame01Block0383_size_checked : (rawFrame01Block0383.size==256)=true := by decide +kernel
theorem rawFrame01Block0383_boundary_checked : decide (rawFrame01Block0382[rawFrame01Block0382.size-1]!.singletonWord < rawFrame01Block0383[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame01Block0383_checked

end TanukiP62.RawSyndromeCover.CertificateData
