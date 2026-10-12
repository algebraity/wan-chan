import P_6_2.output_graph_raw_syndrome_cover_verification.Frame00Part168
import P_6_2.output_graph_raw_syndrome_cover_verification.Frames
import P_6_2.output_graph_raw_syndrome_cover_verification.NormalizedTargets
import P_6_2.output_graph_raw_syndrome_cover_verification.Checks
import P_6_2.output_graph_raw_syndrome_cover_verification.AdjacentListEvaluation
import P_6_2.output_graph_raw_syndrome_cover_verification.Frame00Part167
namespace TanukiP62.RawSyndromeCover.CertificateData
open CoordinateSwapEvaluation
set_option maxHeartbeats 0
set_option maxRecDepth 100000

theorem rawFrame00Block5376_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block5376=true := by decide +kernel
theorem rawFrame00Block5376_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block5376=true := adjacent_block_sound 0 (by decide) rawFrame00Block5376 rawFrame00Block5376_adjacent_checked
theorem rawFrame00Block5376_size_checked : (rawFrame00Block5376.size==256)=true := by decide +kernel
theorem rawFrame00Block5376_boundary_checked : decide (rawFrame00Block5375[rawFrame00Block5375.size-1]!.singletonWord < rawFrame00Block5376[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block5376_checked

theorem rawFrame00Block5377_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block5377=true := by decide +kernel
theorem rawFrame00Block5377_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block5377=true := adjacent_block_sound 0 (by decide) rawFrame00Block5377 rawFrame00Block5377_adjacent_checked
theorem rawFrame00Block5377_size_checked : (rawFrame00Block5377.size==256)=true := by decide +kernel
theorem rawFrame00Block5377_boundary_checked : decide (rawFrame00Block5376[rawFrame00Block5376.size-1]!.singletonWord < rawFrame00Block5377[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block5377_checked

theorem rawFrame00Block5378_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block5378=true := by decide +kernel
theorem rawFrame00Block5378_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block5378=true := adjacent_block_sound 0 (by decide) rawFrame00Block5378 rawFrame00Block5378_adjacent_checked
theorem rawFrame00Block5378_size_checked : (rawFrame00Block5378.size==256)=true := by decide +kernel
theorem rawFrame00Block5378_boundary_checked : decide (rawFrame00Block5377[rawFrame00Block5377.size-1]!.singletonWord < rawFrame00Block5378[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block5378_checked

theorem rawFrame00Block5379_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block5379=true := by decide +kernel
theorem rawFrame00Block5379_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block5379=true := adjacent_block_sound 0 (by decide) rawFrame00Block5379 rawFrame00Block5379_adjacent_checked
theorem rawFrame00Block5379_size_checked : (rawFrame00Block5379.size==256)=true := by decide +kernel
theorem rawFrame00Block5379_boundary_checked : decide (rawFrame00Block5378[rawFrame00Block5378.size-1]!.singletonWord < rawFrame00Block5379[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block5379_checked

theorem rawFrame00Block5380_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block5380=true := by decide +kernel
theorem rawFrame00Block5380_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block5380=true := adjacent_block_sound 0 (by decide) rawFrame00Block5380 rawFrame00Block5380_adjacent_checked
theorem rawFrame00Block5380_size_checked : (rawFrame00Block5380.size==256)=true := by decide +kernel
theorem rawFrame00Block5380_boundary_checked : decide (rawFrame00Block5379[rawFrame00Block5379.size-1]!.singletonWord < rawFrame00Block5380[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block5380_checked

theorem rawFrame00Block5381_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block5381=true := by decide +kernel
theorem rawFrame00Block5381_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block5381=true := adjacent_block_sound 0 (by decide) rawFrame00Block5381 rawFrame00Block5381_adjacent_checked
theorem rawFrame00Block5381_size_checked : (rawFrame00Block5381.size==256)=true := by decide +kernel
theorem rawFrame00Block5381_boundary_checked : decide (rawFrame00Block5380[rawFrame00Block5380.size-1]!.singletonWord < rawFrame00Block5381[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block5381_checked

theorem rawFrame00Block5382_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block5382=true := by decide +kernel
theorem rawFrame00Block5382_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block5382=true := adjacent_block_sound 0 (by decide) rawFrame00Block5382 rawFrame00Block5382_adjacent_checked
theorem rawFrame00Block5382_size_checked : (rawFrame00Block5382.size==256)=true := by decide +kernel
theorem rawFrame00Block5382_boundary_checked : decide (rawFrame00Block5381[rawFrame00Block5381.size-1]!.singletonWord < rawFrame00Block5382[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block5382_checked

theorem rawFrame00Block5383_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block5383=true := by decide +kernel
theorem rawFrame00Block5383_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block5383=true := adjacent_block_sound 0 (by decide) rawFrame00Block5383 rawFrame00Block5383_adjacent_checked
theorem rawFrame00Block5383_size_checked : (rawFrame00Block5383.size==256)=true := by decide +kernel
theorem rawFrame00Block5383_boundary_checked : decide (rawFrame00Block5382[rawFrame00Block5382.size-1]!.singletonWord < rawFrame00Block5383[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block5383_checked

theorem rawFrame00Block5384_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block5384=true := by decide +kernel
theorem rawFrame00Block5384_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block5384=true := adjacent_block_sound 0 (by decide) rawFrame00Block5384 rawFrame00Block5384_adjacent_checked
theorem rawFrame00Block5384_size_checked : (rawFrame00Block5384.size==256)=true := by decide +kernel
theorem rawFrame00Block5384_boundary_checked : decide (rawFrame00Block5383[rawFrame00Block5383.size-1]!.singletonWord < rawFrame00Block5384[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block5384_checked

theorem rawFrame00Block5385_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block5385=true := by decide +kernel
theorem rawFrame00Block5385_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block5385=true := adjacent_block_sound 0 (by decide) rawFrame00Block5385 rawFrame00Block5385_adjacent_checked
theorem rawFrame00Block5385_size_checked : (rawFrame00Block5385.size==256)=true := by decide +kernel
theorem rawFrame00Block5385_boundary_checked : decide (rawFrame00Block5384[rawFrame00Block5384.size-1]!.singletonWord < rawFrame00Block5385[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block5385_checked

theorem rawFrame00Block5386_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block5386=true := by decide +kernel
theorem rawFrame00Block5386_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block5386=true := adjacent_block_sound 0 (by decide) rawFrame00Block5386 rawFrame00Block5386_adjacent_checked
theorem rawFrame00Block5386_size_checked : (rawFrame00Block5386.size==256)=true := by decide +kernel
theorem rawFrame00Block5386_boundary_checked : decide (rawFrame00Block5385[rawFrame00Block5385.size-1]!.singletonWord < rawFrame00Block5386[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block5386_checked

theorem rawFrame00Block5387_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block5387=true := by decide +kernel
theorem rawFrame00Block5387_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block5387=true := adjacent_block_sound 0 (by decide) rawFrame00Block5387 rawFrame00Block5387_adjacent_checked
theorem rawFrame00Block5387_size_checked : (rawFrame00Block5387.size==256)=true := by decide +kernel
theorem rawFrame00Block5387_boundary_checked : decide (rawFrame00Block5386[rawFrame00Block5386.size-1]!.singletonWord < rawFrame00Block5387[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block5387_checked

theorem rawFrame00Block5388_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block5388=true := by decide +kernel
theorem rawFrame00Block5388_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block5388=true := adjacent_block_sound 0 (by decide) rawFrame00Block5388 rawFrame00Block5388_adjacent_checked
theorem rawFrame00Block5388_size_checked : (rawFrame00Block5388.size==256)=true := by decide +kernel
theorem rawFrame00Block5388_boundary_checked : decide (rawFrame00Block5387[rawFrame00Block5387.size-1]!.singletonWord < rawFrame00Block5388[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block5388_checked

theorem rawFrame00Block5389_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block5389=true := by decide +kernel
theorem rawFrame00Block5389_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block5389=true := adjacent_block_sound 0 (by decide) rawFrame00Block5389 rawFrame00Block5389_adjacent_checked
theorem rawFrame00Block5389_size_checked : (rawFrame00Block5389.size==256)=true := by decide +kernel
theorem rawFrame00Block5389_boundary_checked : decide (rawFrame00Block5388[rawFrame00Block5388.size-1]!.singletonWord < rawFrame00Block5389[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block5389_checked

theorem rawFrame00Block5390_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block5390=true := by decide +kernel
theorem rawFrame00Block5390_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block5390=true := adjacent_block_sound 0 (by decide) rawFrame00Block5390 rawFrame00Block5390_adjacent_checked
theorem rawFrame00Block5390_size_checked : (rawFrame00Block5390.size==256)=true := by decide +kernel
theorem rawFrame00Block5390_boundary_checked : decide (rawFrame00Block5389[rawFrame00Block5389.size-1]!.singletonWord < rawFrame00Block5390[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block5390_checked

theorem rawFrame00Block5391_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block5391=true := by decide +kernel
theorem rawFrame00Block5391_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block5391=true := adjacent_block_sound 0 (by decide) rawFrame00Block5391 rawFrame00Block5391_adjacent_checked
theorem rawFrame00Block5391_size_checked : (rawFrame00Block5391.size==256)=true := by decide +kernel
theorem rawFrame00Block5391_boundary_checked : decide (rawFrame00Block5390[rawFrame00Block5390.size-1]!.singletonWord < rawFrame00Block5391[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block5391_checked

theorem rawFrame00Block5392_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block5392=true := by decide +kernel
theorem rawFrame00Block5392_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block5392=true := adjacent_block_sound 0 (by decide) rawFrame00Block5392 rawFrame00Block5392_adjacent_checked
theorem rawFrame00Block5392_size_checked : (rawFrame00Block5392.size==256)=true := by decide +kernel
theorem rawFrame00Block5392_boundary_checked : decide (rawFrame00Block5391[rawFrame00Block5391.size-1]!.singletonWord < rawFrame00Block5392[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block5392_checked

theorem rawFrame00Block5393_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block5393=true := by decide +kernel
theorem rawFrame00Block5393_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block5393=true := adjacent_block_sound 0 (by decide) rawFrame00Block5393 rawFrame00Block5393_adjacent_checked
theorem rawFrame00Block5393_size_checked : (rawFrame00Block5393.size==256)=true := by decide +kernel
theorem rawFrame00Block5393_boundary_checked : decide (rawFrame00Block5392[rawFrame00Block5392.size-1]!.singletonWord < rawFrame00Block5393[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block5393_checked

theorem rawFrame00Block5394_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block5394=true := by decide +kernel
theorem rawFrame00Block5394_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block5394=true := adjacent_block_sound 0 (by decide) rawFrame00Block5394 rawFrame00Block5394_adjacent_checked
theorem rawFrame00Block5394_size_checked : (rawFrame00Block5394.size==256)=true := by decide +kernel
theorem rawFrame00Block5394_boundary_checked : decide (rawFrame00Block5393[rawFrame00Block5393.size-1]!.singletonWord < rawFrame00Block5394[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block5394_checked

theorem rawFrame00Block5395_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block5395=true := by decide +kernel
theorem rawFrame00Block5395_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block5395=true := adjacent_block_sound 0 (by decide) rawFrame00Block5395 rawFrame00Block5395_adjacent_checked
theorem rawFrame00Block5395_size_checked : (rawFrame00Block5395.size==256)=true := by decide +kernel
theorem rawFrame00Block5395_boundary_checked : decide (rawFrame00Block5394[rawFrame00Block5394.size-1]!.singletonWord < rawFrame00Block5395[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block5395_checked

theorem rawFrame00Block5396_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block5396=true := by decide +kernel
theorem rawFrame00Block5396_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block5396=true := adjacent_block_sound 0 (by decide) rawFrame00Block5396 rawFrame00Block5396_adjacent_checked
theorem rawFrame00Block5396_size_checked : (rawFrame00Block5396.size==256)=true := by decide +kernel
theorem rawFrame00Block5396_boundary_checked : decide (rawFrame00Block5395[rawFrame00Block5395.size-1]!.singletonWord < rawFrame00Block5396[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block5396_checked

theorem rawFrame00Block5397_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block5397=true := by decide +kernel
theorem rawFrame00Block5397_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block5397=true := adjacent_block_sound 0 (by decide) rawFrame00Block5397 rawFrame00Block5397_adjacent_checked
theorem rawFrame00Block5397_size_checked : (rawFrame00Block5397.size==256)=true := by decide +kernel
theorem rawFrame00Block5397_boundary_checked : decide (rawFrame00Block5396[rawFrame00Block5396.size-1]!.singletonWord < rawFrame00Block5397[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block5397_checked

theorem rawFrame00Block5398_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block5398=true := by decide +kernel
theorem rawFrame00Block5398_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block5398=true := adjacent_block_sound 0 (by decide) rawFrame00Block5398 rawFrame00Block5398_adjacent_checked
theorem rawFrame00Block5398_size_checked : (rawFrame00Block5398.size==256)=true := by decide +kernel
theorem rawFrame00Block5398_boundary_checked : decide (rawFrame00Block5397[rawFrame00Block5397.size-1]!.singletonWord < rawFrame00Block5398[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block5398_checked

theorem rawFrame00Block5399_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block5399=true := by decide +kernel
theorem rawFrame00Block5399_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block5399=true := adjacent_block_sound 0 (by decide) rawFrame00Block5399 rawFrame00Block5399_adjacent_checked
theorem rawFrame00Block5399_size_checked : (rawFrame00Block5399.size==256)=true := by decide +kernel
theorem rawFrame00Block5399_boundary_checked : decide (rawFrame00Block5398[rawFrame00Block5398.size-1]!.singletonWord < rawFrame00Block5399[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block5399_checked

theorem rawFrame00Block5400_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block5400=true := by decide +kernel
theorem rawFrame00Block5400_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block5400=true := adjacent_block_sound 0 (by decide) rawFrame00Block5400 rawFrame00Block5400_adjacent_checked
theorem rawFrame00Block5400_size_checked : (rawFrame00Block5400.size==256)=true := by decide +kernel
theorem rawFrame00Block5400_boundary_checked : decide (rawFrame00Block5399[rawFrame00Block5399.size-1]!.singletonWord < rawFrame00Block5400[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block5400_checked

theorem rawFrame00Block5401_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block5401=true := by decide +kernel
theorem rawFrame00Block5401_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block5401=true := adjacent_block_sound 0 (by decide) rawFrame00Block5401 rawFrame00Block5401_adjacent_checked
theorem rawFrame00Block5401_size_checked : (rawFrame00Block5401.size==256)=true := by decide +kernel
theorem rawFrame00Block5401_boundary_checked : decide (rawFrame00Block5400[rawFrame00Block5400.size-1]!.singletonWord < rawFrame00Block5401[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block5401_checked

theorem rawFrame00Block5402_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block5402=true := by decide +kernel
theorem rawFrame00Block5402_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block5402=true := adjacent_block_sound 0 (by decide) rawFrame00Block5402 rawFrame00Block5402_adjacent_checked
theorem rawFrame00Block5402_size_checked : (rawFrame00Block5402.size==256)=true := by decide +kernel
theorem rawFrame00Block5402_boundary_checked : decide (rawFrame00Block5401[rawFrame00Block5401.size-1]!.singletonWord < rawFrame00Block5402[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block5402_checked

theorem rawFrame00Block5403_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block5403=true := by decide +kernel
theorem rawFrame00Block5403_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block5403=true := adjacent_block_sound 0 (by decide) rawFrame00Block5403 rawFrame00Block5403_adjacent_checked
theorem rawFrame00Block5403_size_checked : (rawFrame00Block5403.size==256)=true := by decide +kernel
theorem rawFrame00Block5403_boundary_checked : decide (rawFrame00Block5402[rawFrame00Block5402.size-1]!.singletonWord < rawFrame00Block5403[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block5403_checked

theorem rawFrame00Block5404_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block5404=true := by decide +kernel
theorem rawFrame00Block5404_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block5404=true := adjacent_block_sound 0 (by decide) rawFrame00Block5404 rawFrame00Block5404_adjacent_checked
theorem rawFrame00Block5404_size_checked : (rawFrame00Block5404.size==256)=true := by decide +kernel
theorem rawFrame00Block5404_boundary_checked : decide (rawFrame00Block5403[rawFrame00Block5403.size-1]!.singletonWord < rawFrame00Block5404[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block5404_checked

theorem rawFrame00Block5405_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block5405=true := by decide +kernel
theorem rawFrame00Block5405_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block5405=true := adjacent_block_sound 0 (by decide) rawFrame00Block5405 rawFrame00Block5405_adjacent_checked
theorem rawFrame00Block5405_size_checked : (rawFrame00Block5405.size==256)=true := by decide +kernel
theorem rawFrame00Block5405_boundary_checked : decide (rawFrame00Block5404[rawFrame00Block5404.size-1]!.singletonWord < rawFrame00Block5405[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block5405_checked

theorem rawFrame00Block5406_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block5406=true := by decide +kernel
theorem rawFrame00Block5406_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block5406=true := adjacent_block_sound 0 (by decide) rawFrame00Block5406 rawFrame00Block5406_adjacent_checked
theorem rawFrame00Block5406_size_checked : (rawFrame00Block5406.size==256)=true := by decide +kernel
theorem rawFrame00Block5406_boundary_checked : decide (rawFrame00Block5405[rawFrame00Block5405.size-1]!.singletonWord < rawFrame00Block5406[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block5406_checked

theorem rawFrame00Block5407_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block5407=true := by decide +kernel
theorem rawFrame00Block5407_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block5407=true := adjacent_block_sound 0 (by decide) rawFrame00Block5407 rawFrame00Block5407_adjacent_checked
theorem rawFrame00Block5407_size_checked : (rawFrame00Block5407.size==256)=true := by decide +kernel
theorem rawFrame00Block5407_boundary_checked : decide (rawFrame00Block5406[rawFrame00Block5406.size-1]!.singletonWord < rawFrame00Block5407[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block5407_checked

end TanukiP62.RawSyndromeCover.CertificateData
