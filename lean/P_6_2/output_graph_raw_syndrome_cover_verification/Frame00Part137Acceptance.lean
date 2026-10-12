import P_6_2.output_graph_raw_syndrome_cover_verification.Frame00Part137
import P_6_2.output_graph_raw_syndrome_cover_verification.Frames
import P_6_2.output_graph_raw_syndrome_cover_verification.NormalizedTargets
import P_6_2.output_graph_raw_syndrome_cover_verification.Checks
import P_6_2.output_graph_raw_syndrome_cover_verification.AdjacentListEvaluation
import P_6_2.output_graph_raw_syndrome_cover_verification.Frame00Part136
namespace TanukiP62.RawSyndromeCover.CertificateData
open CoordinateSwapEvaluation
set_option maxHeartbeats 0
set_option maxRecDepth 100000

theorem rawFrame00Block4384_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block4384=true := by decide +kernel
theorem rawFrame00Block4384_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block4384=true := adjacent_block_sound 0 (by decide) rawFrame00Block4384 rawFrame00Block4384_adjacent_checked
theorem rawFrame00Block4384_size_checked : (rawFrame00Block4384.size==256)=true := by decide +kernel
theorem rawFrame00Block4384_boundary_checked : decide (rawFrame00Block4383[rawFrame00Block4383.size-1]!.singletonWord < rawFrame00Block4384[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block4384_checked

theorem rawFrame00Block4385_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block4385=true := by decide +kernel
theorem rawFrame00Block4385_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block4385=true := adjacent_block_sound 0 (by decide) rawFrame00Block4385 rawFrame00Block4385_adjacent_checked
theorem rawFrame00Block4385_size_checked : (rawFrame00Block4385.size==256)=true := by decide +kernel
theorem rawFrame00Block4385_boundary_checked : decide (rawFrame00Block4384[rawFrame00Block4384.size-1]!.singletonWord < rawFrame00Block4385[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block4385_checked

theorem rawFrame00Block4386_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block4386=true := by decide +kernel
theorem rawFrame00Block4386_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block4386=true := adjacent_block_sound 0 (by decide) rawFrame00Block4386 rawFrame00Block4386_adjacent_checked
theorem rawFrame00Block4386_size_checked : (rawFrame00Block4386.size==256)=true := by decide +kernel
theorem rawFrame00Block4386_boundary_checked : decide (rawFrame00Block4385[rawFrame00Block4385.size-1]!.singletonWord < rawFrame00Block4386[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block4386_checked

theorem rawFrame00Block4387_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block4387=true := by decide +kernel
theorem rawFrame00Block4387_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block4387=true := adjacent_block_sound 0 (by decide) rawFrame00Block4387 rawFrame00Block4387_adjacent_checked
theorem rawFrame00Block4387_size_checked : (rawFrame00Block4387.size==256)=true := by decide +kernel
theorem rawFrame00Block4387_boundary_checked : decide (rawFrame00Block4386[rawFrame00Block4386.size-1]!.singletonWord < rawFrame00Block4387[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block4387_checked

theorem rawFrame00Block4388_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block4388=true := by decide +kernel
theorem rawFrame00Block4388_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block4388=true := adjacent_block_sound 0 (by decide) rawFrame00Block4388 rawFrame00Block4388_adjacent_checked
theorem rawFrame00Block4388_size_checked : (rawFrame00Block4388.size==256)=true := by decide +kernel
theorem rawFrame00Block4388_boundary_checked : decide (rawFrame00Block4387[rawFrame00Block4387.size-1]!.singletonWord < rawFrame00Block4388[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block4388_checked

theorem rawFrame00Block4389_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block4389=true := by decide +kernel
theorem rawFrame00Block4389_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block4389=true := adjacent_block_sound 0 (by decide) rawFrame00Block4389 rawFrame00Block4389_adjacent_checked
theorem rawFrame00Block4389_size_checked : (rawFrame00Block4389.size==256)=true := by decide +kernel
theorem rawFrame00Block4389_boundary_checked : decide (rawFrame00Block4388[rawFrame00Block4388.size-1]!.singletonWord < rawFrame00Block4389[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block4389_checked

theorem rawFrame00Block4390_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block4390=true := by decide +kernel
theorem rawFrame00Block4390_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block4390=true := adjacent_block_sound 0 (by decide) rawFrame00Block4390 rawFrame00Block4390_adjacent_checked
theorem rawFrame00Block4390_size_checked : (rawFrame00Block4390.size==256)=true := by decide +kernel
theorem rawFrame00Block4390_boundary_checked : decide (rawFrame00Block4389[rawFrame00Block4389.size-1]!.singletonWord < rawFrame00Block4390[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block4390_checked

theorem rawFrame00Block4391_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block4391=true := by decide +kernel
theorem rawFrame00Block4391_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block4391=true := adjacent_block_sound 0 (by decide) rawFrame00Block4391 rawFrame00Block4391_adjacent_checked
theorem rawFrame00Block4391_size_checked : (rawFrame00Block4391.size==256)=true := by decide +kernel
theorem rawFrame00Block4391_boundary_checked : decide (rawFrame00Block4390[rawFrame00Block4390.size-1]!.singletonWord < rawFrame00Block4391[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block4391_checked

theorem rawFrame00Block4392_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block4392=true := by decide +kernel
theorem rawFrame00Block4392_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block4392=true := adjacent_block_sound 0 (by decide) rawFrame00Block4392 rawFrame00Block4392_adjacent_checked
theorem rawFrame00Block4392_size_checked : (rawFrame00Block4392.size==256)=true := by decide +kernel
theorem rawFrame00Block4392_boundary_checked : decide (rawFrame00Block4391[rawFrame00Block4391.size-1]!.singletonWord < rawFrame00Block4392[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block4392_checked

theorem rawFrame00Block4393_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block4393=true := by decide +kernel
theorem rawFrame00Block4393_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block4393=true := adjacent_block_sound 0 (by decide) rawFrame00Block4393 rawFrame00Block4393_adjacent_checked
theorem rawFrame00Block4393_size_checked : (rawFrame00Block4393.size==256)=true := by decide +kernel
theorem rawFrame00Block4393_boundary_checked : decide (rawFrame00Block4392[rawFrame00Block4392.size-1]!.singletonWord < rawFrame00Block4393[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block4393_checked

theorem rawFrame00Block4394_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block4394=true := by decide +kernel
theorem rawFrame00Block4394_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block4394=true := adjacent_block_sound 0 (by decide) rawFrame00Block4394 rawFrame00Block4394_adjacent_checked
theorem rawFrame00Block4394_size_checked : (rawFrame00Block4394.size==256)=true := by decide +kernel
theorem rawFrame00Block4394_boundary_checked : decide (rawFrame00Block4393[rawFrame00Block4393.size-1]!.singletonWord < rawFrame00Block4394[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block4394_checked

theorem rawFrame00Block4395_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block4395=true := by decide +kernel
theorem rawFrame00Block4395_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block4395=true := adjacent_block_sound 0 (by decide) rawFrame00Block4395 rawFrame00Block4395_adjacent_checked
theorem rawFrame00Block4395_size_checked : (rawFrame00Block4395.size==256)=true := by decide +kernel
theorem rawFrame00Block4395_boundary_checked : decide (rawFrame00Block4394[rawFrame00Block4394.size-1]!.singletonWord < rawFrame00Block4395[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block4395_checked

theorem rawFrame00Block4396_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block4396=true := by decide +kernel
theorem rawFrame00Block4396_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block4396=true := adjacent_block_sound 0 (by decide) rawFrame00Block4396 rawFrame00Block4396_adjacent_checked
theorem rawFrame00Block4396_size_checked : (rawFrame00Block4396.size==256)=true := by decide +kernel
theorem rawFrame00Block4396_boundary_checked : decide (rawFrame00Block4395[rawFrame00Block4395.size-1]!.singletonWord < rawFrame00Block4396[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block4396_checked

theorem rawFrame00Block4397_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block4397=true := by decide +kernel
theorem rawFrame00Block4397_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block4397=true := adjacent_block_sound 0 (by decide) rawFrame00Block4397 rawFrame00Block4397_adjacent_checked
theorem rawFrame00Block4397_size_checked : (rawFrame00Block4397.size==256)=true := by decide +kernel
theorem rawFrame00Block4397_boundary_checked : decide (rawFrame00Block4396[rawFrame00Block4396.size-1]!.singletonWord < rawFrame00Block4397[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block4397_checked

theorem rawFrame00Block4398_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block4398=true := by decide +kernel
theorem rawFrame00Block4398_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block4398=true := adjacent_block_sound 0 (by decide) rawFrame00Block4398 rawFrame00Block4398_adjacent_checked
theorem rawFrame00Block4398_size_checked : (rawFrame00Block4398.size==256)=true := by decide +kernel
theorem rawFrame00Block4398_boundary_checked : decide (rawFrame00Block4397[rawFrame00Block4397.size-1]!.singletonWord < rawFrame00Block4398[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block4398_checked

theorem rawFrame00Block4399_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block4399=true := by decide +kernel
theorem rawFrame00Block4399_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block4399=true := adjacent_block_sound 0 (by decide) rawFrame00Block4399 rawFrame00Block4399_adjacent_checked
theorem rawFrame00Block4399_size_checked : (rawFrame00Block4399.size==256)=true := by decide +kernel
theorem rawFrame00Block4399_boundary_checked : decide (rawFrame00Block4398[rawFrame00Block4398.size-1]!.singletonWord < rawFrame00Block4399[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block4399_checked

theorem rawFrame00Block4400_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block4400=true := by decide +kernel
theorem rawFrame00Block4400_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block4400=true := adjacent_block_sound 0 (by decide) rawFrame00Block4400 rawFrame00Block4400_adjacent_checked
theorem rawFrame00Block4400_size_checked : (rawFrame00Block4400.size==256)=true := by decide +kernel
theorem rawFrame00Block4400_boundary_checked : decide (rawFrame00Block4399[rawFrame00Block4399.size-1]!.singletonWord < rawFrame00Block4400[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block4400_checked

theorem rawFrame00Block4401_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block4401=true := by decide +kernel
theorem rawFrame00Block4401_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block4401=true := adjacent_block_sound 0 (by decide) rawFrame00Block4401 rawFrame00Block4401_adjacent_checked
theorem rawFrame00Block4401_size_checked : (rawFrame00Block4401.size==256)=true := by decide +kernel
theorem rawFrame00Block4401_boundary_checked : decide (rawFrame00Block4400[rawFrame00Block4400.size-1]!.singletonWord < rawFrame00Block4401[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block4401_checked

theorem rawFrame00Block4402_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block4402=true := by decide +kernel
theorem rawFrame00Block4402_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block4402=true := adjacent_block_sound 0 (by decide) rawFrame00Block4402 rawFrame00Block4402_adjacent_checked
theorem rawFrame00Block4402_size_checked : (rawFrame00Block4402.size==256)=true := by decide +kernel
theorem rawFrame00Block4402_boundary_checked : decide (rawFrame00Block4401[rawFrame00Block4401.size-1]!.singletonWord < rawFrame00Block4402[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block4402_checked

theorem rawFrame00Block4403_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block4403=true := by decide +kernel
theorem rawFrame00Block4403_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block4403=true := adjacent_block_sound 0 (by decide) rawFrame00Block4403 rawFrame00Block4403_adjacent_checked
theorem rawFrame00Block4403_size_checked : (rawFrame00Block4403.size==256)=true := by decide +kernel
theorem rawFrame00Block4403_boundary_checked : decide (rawFrame00Block4402[rawFrame00Block4402.size-1]!.singletonWord < rawFrame00Block4403[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block4403_checked

theorem rawFrame00Block4404_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block4404=true := by decide +kernel
theorem rawFrame00Block4404_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block4404=true := adjacent_block_sound 0 (by decide) rawFrame00Block4404 rawFrame00Block4404_adjacent_checked
theorem rawFrame00Block4404_size_checked : (rawFrame00Block4404.size==256)=true := by decide +kernel
theorem rawFrame00Block4404_boundary_checked : decide (rawFrame00Block4403[rawFrame00Block4403.size-1]!.singletonWord < rawFrame00Block4404[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block4404_checked

theorem rawFrame00Block4405_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block4405=true := by decide +kernel
theorem rawFrame00Block4405_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block4405=true := adjacent_block_sound 0 (by decide) rawFrame00Block4405 rawFrame00Block4405_adjacent_checked
theorem rawFrame00Block4405_size_checked : (rawFrame00Block4405.size==256)=true := by decide +kernel
theorem rawFrame00Block4405_boundary_checked : decide (rawFrame00Block4404[rawFrame00Block4404.size-1]!.singletonWord < rawFrame00Block4405[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block4405_checked

theorem rawFrame00Block4406_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block4406=true := by decide +kernel
theorem rawFrame00Block4406_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block4406=true := adjacent_block_sound 0 (by decide) rawFrame00Block4406 rawFrame00Block4406_adjacent_checked
theorem rawFrame00Block4406_size_checked : (rawFrame00Block4406.size==256)=true := by decide +kernel
theorem rawFrame00Block4406_boundary_checked : decide (rawFrame00Block4405[rawFrame00Block4405.size-1]!.singletonWord < rawFrame00Block4406[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block4406_checked

theorem rawFrame00Block4407_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block4407=true := by decide +kernel
theorem rawFrame00Block4407_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block4407=true := adjacent_block_sound 0 (by decide) rawFrame00Block4407 rawFrame00Block4407_adjacent_checked
theorem rawFrame00Block4407_size_checked : (rawFrame00Block4407.size==256)=true := by decide +kernel
theorem rawFrame00Block4407_boundary_checked : decide (rawFrame00Block4406[rawFrame00Block4406.size-1]!.singletonWord < rawFrame00Block4407[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block4407_checked

theorem rawFrame00Block4408_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block4408=true := by decide +kernel
theorem rawFrame00Block4408_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block4408=true := adjacent_block_sound 0 (by decide) rawFrame00Block4408 rawFrame00Block4408_adjacent_checked
theorem rawFrame00Block4408_size_checked : (rawFrame00Block4408.size==256)=true := by decide +kernel
theorem rawFrame00Block4408_boundary_checked : decide (rawFrame00Block4407[rawFrame00Block4407.size-1]!.singletonWord < rawFrame00Block4408[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block4408_checked

theorem rawFrame00Block4409_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block4409=true := by decide +kernel
theorem rawFrame00Block4409_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block4409=true := adjacent_block_sound 0 (by decide) rawFrame00Block4409 rawFrame00Block4409_adjacent_checked
theorem rawFrame00Block4409_size_checked : (rawFrame00Block4409.size==256)=true := by decide +kernel
theorem rawFrame00Block4409_boundary_checked : decide (rawFrame00Block4408[rawFrame00Block4408.size-1]!.singletonWord < rawFrame00Block4409[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block4409_checked

theorem rawFrame00Block4410_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block4410=true := by decide +kernel
theorem rawFrame00Block4410_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block4410=true := adjacent_block_sound 0 (by decide) rawFrame00Block4410 rawFrame00Block4410_adjacent_checked
theorem rawFrame00Block4410_size_checked : (rawFrame00Block4410.size==256)=true := by decide +kernel
theorem rawFrame00Block4410_boundary_checked : decide (rawFrame00Block4409[rawFrame00Block4409.size-1]!.singletonWord < rawFrame00Block4410[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block4410_checked

theorem rawFrame00Block4411_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block4411=true := by decide +kernel
theorem rawFrame00Block4411_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block4411=true := adjacent_block_sound 0 (by decide) rawFrame00Block4411 rawFrame00Block4411_adjacent_checked
theorem rawFrame00Block4411_size_checked : (rawFrame00Block4411.size==256)=true := by decide +kernel
theorem rawFrame00Block4411_boundary_checked : decide (rawFrame00Block4410[rawFrame00Block4410.size-1]!.singletonWord < rawFrame00Block4411[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block4411_checked

theorem rawFrame00Block4412_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block4412=true := by decide +kernel
theorem rawFrame00Block4412_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block4412=true := adjacent_block_sound 0 (by decide) rawFrame00Block4412 rawFrame00Block4412_adjacent_checked
theorem rawFrame00Block4412_size_checked : (rawFrame00Block4412.size==256)=true := by decide +kernel
theorem rawFrame00Block4412_boundary_checked : decide (rawFrame00Block4411[rawFrame00Block4411.size-1]!.singletonWord < rawFrame00Block4412[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block4412_checked

theorem rawFrame00Block4413_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block4413=true := by decide +kernel
theorem rawFrame00Block4413_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block4413=true := adjacent_block_sound 0 (by decide) rawFrame00Block4413 rawFrame00Block4413_adjacent_checked
theorem rawFrame00Block4413_size_checked : (rawFrame00Block4413.size==256)=true := by decide +kernel
theorem rawFrame00Block4413_boundary_checked : decide (rawFrame00Block4412[rawFrame00Block4412.size-1]!.singletonWord < rawFrame00Block4413[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block4413_checked

theorem rawFrame00Block4414_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block4414=true := by decide +kernel
theorem rawFrame00Block4414_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block4414=true := adjacent_block_sound 0 (by decide) rawFrame00Block4414 rawFrame00Block4414_adjacent_checked
theorem rawFrame00Block4414_size_checked : (rawFrame00Block4414.size==256)=true := by decide +kernel
theorem rawFrame00Block4414_boundary_checked : decide (rawFrame00Block4413[rawFrame00Block4413.size-1]!.singletonWord < rawFrame00Block4414[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block4414_checked

theorem rawFrame00Block4415_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block4415=true := by decide +kernel
theorem rawFrame00Block4415_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block4415=true := adjacent_block_sound 0 (by decide) rawFrame00Block4415 rawFrame00Block4415_adjacent_checked
theorem rawFrame00Block4415_size_checked : (rawFrame00Block4415.size==256)=true := by decide +kernel
theorem rawFrame00Block4415_boundary_checked : decide (rawFrame00Block4414[rawFrame00Block4414.size-1]!.singletonWord < rawFrame00Block4415[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block4415_checked

end TanukiP62.RawSyndromeCover.CertificateData
