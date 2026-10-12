import P_6_2.output_graph_raw_syndrome_cover_verification.Frame00Part167
import P_6_2.output_graph_raw_syndrome_cover_verification.Frames
import P_6_2.output_graph_raw_syndrome_cover_verification.NormalizedTargets
import P_6_2.output_graph_raw_syndrome_cover_verification.Checks
import P_6_2.output_graph_raw_syndrome_cover_verification.AdjacentListEvaluation
import P_6_2.output_graph_raw_syndrome_cover_verification.Frame00Part166
namespace TanukiP62.RawSyndromeCover.CertificateData
open CoordinateSwapEvaluation
set_option maxHeartbeats 0
set_option maxRecDepth 100000

theorem rawFrame00Block5344_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block5344=true := by decide +kernel
theorem rawFrame00Block5344_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block5344=true := adjacent_block_sound 0 (by decide) rawFrame00Block5344 rawFrame00Block5344_adjacent_checked
theorem rawFrame00Block5344_size_checked : (rawFrame00Block5344.size==256)=true := by decide +kernel
theorem rawFrame00Block5344_boundary_checked : decide (rawFrame00Block5343[rawFrame00Block5343.size-1]!.singletonWord < rawFrame00Block5344[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block5344_checked

theorem rawFrame00Block5345_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block5345=true := by decide +kernel
theorem rawFrame00Block5345_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block5345=true := adjacent_block_sound 0 (by decide) rawFrame00Block5345 rawFrame00Block5345_adjacent_checked
theorem rawFrame00Block5345_size_checked : (rawFrame00Block5345.size==256)=true := by decide +kernel
theorem rawFrame00Block5345_boundary_checked : decide (rawFrame00Block5344[rawFrame00Block5344.size-1]!.singletonWord < rawFrame00Block5345[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block5345_checked

theorem rawFrame00Block5346_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block5346=true := by decide +kernel
theorem rawFrame00Block5346_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block5346=true := adjacent_block_sound 0 (by decide) rawFrame00Block5346 rawFrame00Block5346_adjacent_checked
theorem rawFrame00Block5346_size_checked : (rawFrame00Block5346.size==256)=true := by decide +kernel
theorem rawFrame00Block5346_boundary_checked : decide (rawFrame00Block5345[rawFrame00Block5345.size-1]!.singletonWord < rawFrame00Block5346[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block5346_checked

theorem rawFrame00Block5347_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block5347=true := by decide +kernel
theorem rawFrame00Block5347_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block5347=true := adjacent_block_sound 0 (by decide) rawFrame00Block5347 rawFrame00Block5347_adjacent_checked
theorem rawFrame00Block5347_size_checked : (rawFrame00Block5347.size==256)=true := by decide +kernel
theorem rawFrame00Block5347_boundary_checked : decide (rawFrame00Block5346[rawFrame00Block5346.size-1]!.singletonWord < rawFrame00Block5347[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block5347_checked

theorem rawFrame00Block5348_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block5348=true := by decide +kernel
theorem rawFrame00Block5348_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block5348=true := adjacent_block_sound 0 (by decide) rawFrame00Block5348 rawFrame00Block5348_adjacent_checked
theorem rawFrame00Block5348_size_checked : (rawFrame00Block5348.size==256)=true := by decide +kernel
theorem rawFrame00Block5348_boundary_checked : decide (rawFrame00Block5347[rawFrame00Block5347.size-1]!.singletonWord < rawFrame00Block5348[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block5348_checked

theorem rawFrame00Block5349_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block5349=true := by decide +kernel
theorem rawFrame00Block5349_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block5349=true := adjacent_block_sound 0 (by decide) rawFrame00Block5349 rawFrame00Block5349_adjacent_checked
theorem rawFrame00Block5349_size_checked : (rawFrame00Block5349.size==256)=true := by decide +kernel
theorem rawFrame00Block5349_boundary_checked : decide (rawFrame00Block5348[rawFrame00Block5348.size-1]!.singletonWord < rawFrame00Block5349[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block5349_checked

theorem rawFrame00Block5350_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block5350=true := by decide +kernel
theorem rawFrame00Block5350_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block5350=true := adjacent_block_sound 0 (by decide) rawFrame00Block5350 rawFrame00Block5350_adjacent_checked
theorem rawFrame00Block5350_size_checked : (rawFrame00Block5350.size==256)=true := by decide +kernel
theorem rawFrame00Block5350_boundary_checked : decide (rawFrame00Block5349[rawFrame00Block5349.size-1]!.singletonWord < rawFrame00Block5350[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block5350_checked

theorem rawFrame00Block5351_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block5351=true := by decide +kernel
theorem rawFrame00Block5351_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block5351=true := adjacent_block_sound 0 (by decide) rawFrame00Block5351 rawFrame00Block5351_adjacent_checked
theorem rawFrame00Block5351_size_checked : (rawFrame00Block5351.size==256)=true := by decide +kernel
theorem rawFrame00Block5351_boundary_checked : decide (rawFrame00Block5350[rawFrame00Block5350.size-1]!.singletonWord < rawFrame00Block5351[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block5351_checked

theorem rawFrame00Block5352_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block5352=true := by decide +kernel
theorem rawFrame00Block5352_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block5352=true := adjacent_block_sound 0 (by decide) rawFrame00Block5352 rawFrame00Block5352_adjacent_checked
theorem rawFrame00Block5352_size_checked : (rawFrame00Block5352.size==256)=true := by decide +kernel
theorem rawFrame00Block5352_boundary_checked : decide (rawFrame00Block5351[rawFrame00Block5351.size-1]!.singletonWord < rawFrame00Block5352[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block5352_checked

theorem rawFrame00Block5353_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block5353=true := by decide +kernel
theorem rawFrame00Block5353_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block5353=true := adjacent_block_sound 0 (by decide) rawFrame00Block5353 rawFrame00Block5353_adjacent_checked
theorem rawFrame00Block5353_size_checked : (rawFrame00Block5353.size==256)=true := by decide +kernel
theorem rawFrame00Block5353_boundary_checked : decide (rawFrame00Block5352[rawFrame00Block5352.size-1]!.singletonWord < rawFrame00Block5353[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block5353_checked

theorem rawFrame00Block5354_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block5354=true := by decide +kernel
theorem rawFrame00Block5354_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block5354=true := adjacent_block_sound 0 (by decide) rawFrame00Block5354 rawFrame00Block5354_adjacent_checked
theorem rawFrame00Block5354_size_checked : (rawFrame00Block5354.size==256)=true := by decide +kernel
theorem rawFrame00Block5354_boundary_checked : decide (rawFrame00Block5353[rawFrame00Block5353.size-1]!.singletonWord < rawFrame00Block5354[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block5354_checked

theorem rawFrame00Block5355_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block5355=true := by decide +kernel
theorem rawFrame00Block5355_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block5355=true := adjacent_block_sound 0 (by decide) rawFrame00Block5355 rawFrame00Block5355_adjacent_checked
theorem rawFrame00Block5355_size_checked : (rawFrame00Block5355.size==256)=true := by decide +kernel
theorem rawFrame00Block5355_boundary_checked : decide (rawFrame00Block5354[rawFrame00Block5354.size-1]!.singletonWord < rawFrame00Block5355[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block5355_checked

theorem rawFrame00Block5356_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block5356=true := by decide +kernel
theorem rawFrame00Block5356_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block5356=true := adjacent_block_sound 0 (by decide) rawFrame00Block5356 rawFrame00Block5356_adjacent_checked
theorem rawFrame00Block5356_size_checked : (rawFrame00Block5356.size==256)=true := by decide +kernel
theorem rawFrame00Block5356_boundary_checked : decide (rawFrame00Block5355[rawFrame00Block5355.size-1]!.singletonWord < rawFrame00Block5356[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block5356_checked

theorem rawFrame00Block5357_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block5357=true := by decide +kernel
theorem rawFrame00Block5357_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block5357=true := adjacent_block_sound 0 (by decide) rawFrame00Block5357 rawFrame00Block5357_adjacent_checked
theorem rawFrame00Block5357_size_checked : (rawFrame00Block5357.size==256)=true := by decide +kernel
theorem rawFrame00Block5357_boundary_checked : decide (rawFrame00Block5356[rawFrame00Block5356.size-1]!.singletonWord < rawFrame00Block5357[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block5357_checked

theorem rawFrame00Block5358_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block5358=true := by decide +kernel
theorem rawFrame00Block5358_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block5358=true := adjacent_block_sound 0 (by decide) rawFrame00Block5358 rawFrame00Block5358_adjacent_checked
theorem rawFrame00Block5358_size_checked : (rawFrame00Block5358.size==256)=true := by decide +kernel
theorem rawFrame00Block5358_boundary_checked : decide (rawFrame00Block5357[rawFrame00Block5357.size-1]!.singletonWord < rawFrame00Block5358[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block5358_checked

theorem rawFrame00Block5359_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block5359=true := by decide +kernel
theorem rawFrame00Block5359_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block5359=true := adjacent_block_sound 0 (by decide) rawFrame00Block5359 rawFrame00Block5359_adjacent_checked
theorem rawFrame00Block5359_size_checked : (rawFrame00Block5359.size==256)=true := by decide +kernel
theorem rawFrame00Block5359_boundary_checked : decide (rawFrame00Block5358[rawFrame00Block5358.size-1]!.singletonWord < rawFrame00Block5359[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block5359_checked

theorem rawFrame00Block5360_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block5360=true := by decide +kernel
theorem rawFrame00Block5360_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block5360=true := adjacent_block_sound 0 (by decide) rawFrame00Block5360 rawFrame00Block5360_adjacent_checked
theorem rawFrame00Block5360_size_checked : (rawFrame00Block5360.size==256)=true := by decide +kernel
theorem rawFrame00Block5360_boundary_checked : decide (rawFrame00Block5359[rawFrame00Block5359.size-1]!.singletonWord < rawFrame00Block5360[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block5360_checked

theorem rawFrame00Block5361_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block5361=true := by decide +kernel
theorem rawFrame00Block5361_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block5361=true := adjacent_block_sound 0 (by decide) rawFrame00Block5361 rawFrame00Block5361_adjacent_checked
theorem rawFrame00Block5361_size_checked : (rawFrame00Block5361.size==256)=true := by decide +kernel
theorem rawFrame00Block5361_boundary_checked : decide (rawFrame00Block5360[rawFrame00Block5360.size-1]!.singletonWord < rawFrame00Block5361[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block5361_checked

theorem rawFrame00Block5362_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block5362=true := by decide +kernel
theorem rawFrame00Block5362_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block5362=true := adjacent_block_sound 0 (by decide) rawFrame00Block5362 rawFrame00Block5362_adjacent_checked
theorem rawFrame00Block5362_size_checked : (rawFrame00Block5362.size==256)=true := by decide +kernel
theorem rawFrame00Block5362_boundary_checked : decide (rawFrame00Block5361[rawFrame00Block5361.size-1]!.singletonWord < rawFrame00Block5362[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block5362_checked

theorem rawFrame00Block5363_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block5363=true := by decide +kernel
theorem rawFrame00Block5363_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block5363=true := adjacent_block_sound 0 (by decide) rawFrame00Block5363 rawFrame00Block5363_adjacent_checked
theorem rawFrame00Block5363_size_checked : (rawFrame00Block5363.size==256)=true := by decide +kernel
theorem rawFrame00Block5363_boundary_checked : decide (rawFrame00Block5362[rawFrame00Block5362.size-1]!.singletonWord < rawFrame00Block5363[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block5363_checked

theorem rawFrame00Block5364_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block5364=true := by decide +kernel
theorem rawFrame00Block5364_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block5364=true := adjacent_block_sound 0 (by decide) rawFrame00Block5364 rawFrame00Block5364_adjacent_checked
theorem rawFrame00Block5364_size_checked : (rawFrame00Block5364.size==256)=true := by decide +kernel
theorem rawFrame00Block5364_boundary_checked : decide (rawFrame00Block5363[rawFrame00Block5363.size-1]!.singletonWord < rawFrame00Block5364[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block5364_checked

theorem rawFrame00Block5365_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block5365=true := by decide +kernel
theorem rawFrame00Block5365_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block5365=true := adjacent_block_sound 0 (by decide) rawFrame00Block5365 rawFrame00Block5365_adjacent_checked
theorem rawFrame00Block5365_size_checked : (rawFrame00Block5365.size==256)=true := by decide +kernel
theorem rawFrame00Block5365_boundary_checked : decide (rawFrame00Block5364[rawFrame00Block5364.size-1]!.singletonWord < rawFrame00Block5365[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block5365_checked

theorem rawFrame00Block5366_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block5366=true := by decide +kernel
theorem rawFrame00Block5366_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block5366=true := adjacent_block_sound 0 (by decide) rawFrame00Block5366 rawFrame00Block5366_adjacent_checked
theorem rawFrame00Block5366_size_checked : (rawFrame00Block5366.size==256)=true := by decide +kernel
theorem rawFrame00Block5366_boundary_checked : decide (rawFrame00Block5365[rawFrame00Block5365.size-1]!.singletonWord < rawFrame00Block5366[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block5366_checked

theorem rawFrame00Block5367_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block5367=true := by decide +kernel
theorem rawFrame00Block5367_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block5367=true := adjacent_block_sound 0 (by decide) rawFrame00Block5367 rawFrame00Block5367_adjacent_checked
theorem rawFrame00Block5367_size_checked : (rawFrame00Block5367.size==256)=true := by decide +kernel
theorem rawFrame00Block5367_boundary_checked : decide (rawFrame00Block5366[rawFrame00Block5366.size-1]!.singletonWord < rawFrame00Block5367[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block5367_checked

theorem rawFrame00Block5368_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block5368=true := by decide +kernel
theorem rawFrame00Block5368_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block5368=true := adjacent_block_sound 0 (by decide) rawFrame00Block5368 rawFrame00Block5368_adjacent_checked
theorem rawFrame00Block5368_size_checked : (rawFrame00Block5368.size==256)=true := by decide +kernel
theorem rawFrame00Block5368_boundary_checked : decide (rawFrame00Block5367[rawFrame00Block5367.size-1]!.singletonWord < rawFrame00Block5368[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block5368_checked

theorem rawFrame00Block5369_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block5369=true := by decide +kernel
theorem rawFrame00Block5369_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block5369=true := adjacent_block_sound 0 (by decide) rawFrame00Block5369 rawFrame00Block5369_adjacent_checked
theorem rawFrame00Block5369_size_checked : (rawFrame00Block5369.size==256)=true := by decide +kernel
theorem rawFrame00Block5369_boundary_checked : decide (rawFrame00Block5368[rawFrame00Block5368.size-1]!.singletonWord < rawFrame00Block5369[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block5369_checked

theorem rawFrame00Block5370_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block5370=true := by decide +kernel
theorem rawFrame00Block5370_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block5370=true := adjacent_block_sound 0 (by decide) rawFrame00Block5370 rawFrame00Block5370_adjacent_checked
theorem rawFrame00Block5370_size_checked : (rawFrame00Block5370.size==256)=true := by decide +kernel
theorem rawFrame00Block5370_boundary_checked : decide (rawFrame00Block5369[rawFrame00Block5369.size-1]!.singletonWord < rawFrame00Block5370[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block5370_checked

theorem rawFrame00Block5371_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block5371=true := by decide +kernel
theorem rawFrame00Block5371_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block5371=true := adjacent_block_sound 0 (by decide) rawFrame00Block5371 rawFrame00Block5371_adjacent_checked
theorem rawFrame00Block5371_size_checked : (rawFrame00Block5371.size==256)=true := by decide +kernel
theorem rawFrame00Block5371_boundary_checked : decide (rawFrame00Block5370[rawFrame00Block5370.size-1]!.singletonWord < rawFrame00Block5371[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block5371_checked

theorem rawFrame00Block5372_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block5372=true := by decide +kernel
theorem rawFrame00Block5372_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block5372=true := adjacent_block_sound 0 (by decide) rawFrame00Block5372 rawFrame00Block5372_adjacent_checked
theorem rawFrame00Block5372_size_checked : (rawFrame00Block5372.size==256)=true := by decide +kernel
theorem rawFrame00Block5372_boundary_checked : decide (rawFrame00Block5371[rawFrame00Block5371.size-1]!.singletonWord < rawFrame00Block5372[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block5372_checked

theorem rawFrame00Block5373_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block5373=true := by decide +kernel
theorem rawFrame00Block5373_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block5373=true := adjacent_block_sound 0 (by decide) rawFrame00Block5373 rawFrame00Block5373_adjacent_checked
theorem rawFrame00Block5373_size_checked : (rawFrame00Block5373.size==256)=true := by decide +kernel
theorem rawFrame00Block5373_boundary_checked : decide (rawFrame00Block5372[rawFrame00Block5372.size-1]!.singletonWord < rawFrame00Block5373[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block5373_checked

theorem rawFrame00Block5374_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block5374=true := by decide +kernel
theorem rawFrame00Block5374_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block5374=true := adjacent_block_sound 0 (by decide) rawFrame00Block5374 rawFrame00Block5374_adjacent_checked
theorem rawFrame00Block5374_size_checked : (rawFrame00Block5374.size==256)=true := by decide +kernel
theorem rawFrame00Block5374_boundary_checked : decide (rawFrame00Block5373[rawFrame00Block5373.size-1]!.singletonWord < rawFrame00Block5374[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block5374_checked

theorem rawFrame00Block5375_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block5375=true := by decide +kernel
theorem rawFrame00Block5375_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block5375=true := adjacent_block_sound 0 (by decide) rawFrame00Block5375 rawFrame00Block5375_adjacent_checked
theorem rawFrame00Block5375_size_checked : (rawFrame00Block5375.size==256)=true := by decide +kernel
theorem rawFrame00Block5375_boundary_checked : decide (rawFrame00Block5374[rawFrame00Block5374.size-1]!.singletonWord < rawFrame00Block5375[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block5375_checked

end TanukiP62.RawSyndromeCover.CertificateData
