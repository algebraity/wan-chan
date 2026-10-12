import P_6_2.output_graph_raw_syndrome_cover_verification.Frame00Part144
import P_6_2.output_graph_raw_syndrome_cover_verification.Frames
import P_6_2.output_graph_raw_syndrome_cover_verification.NormalizedTargets
import P_6_2.output_graph_raw_syndrome_cover_verification.Checks
import P_6_2.output_graph_raw_syndrome_cover_verification.AdjacentListEvaluation
import P_6_2.output_graph_raw_syndrome_cover_verification.Frame00Part143
namespace TanukiP62.RawSyndromeCover.CertificateData
open CoordinateSwapEvaluation
set_option maxHeartbeats 0
set_option maxRecDepth 100000

theorem rawFrame00Block4608_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block4608=true := by decide +kernel
theorem rawFrame00Block4608_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block4608=true := adjacent_block_sound 0 (by decide) rawFrame00Block4608 rawFrame00Block4608_adjacent_checked
theorem rawFrame00Block4608_size_checked : (rawFrame00Block4608.size==256)=true := by decide +kernel
theorem rawFrame00Block4608_boundary_checked : decide (rawFrame00Block4607[rawFrame00Block4607.size-1]!.singletonWord < rawFrame00Block4608[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block4608_checked

theorem rawFrame00Block4609_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block4609=true := by decide +kernel
theorem rawFrame00Block4609_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block4609=true := adjacent_block_sound 0 (by decide) rawFrame00Block4609 rawFrame00Block4609_adjacent_checked
theorem rawFrame00Block4609_size_checked : (rawFrame00Block4609.size==256)=true := by decide +kernel
theorem rawFrame00Block4609_boundary_checked : decide (rawFrame00Block4608[rawFrame00Block4608.size-1]!.singletonWord < rawFrame00Block4609[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block4609_checked

theorem rawFrame00Block4610_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block4610=true := by decide +kernel
theorem rawFrame00Block4610_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block4610=true := adjacent_block_sound 0 (by decide) rawFrame00Block4610 rawFrame00Block4610_adjacent_checked
theorem rawFrame00Block4610_size_checked : (rawFrame00Block4610.size==256)=true := by decide +kernel
theorem rawFrame00Block4610_boundary_checked : decide (rawFrame00Block4609[rawFrame00Block4609.size-1]!.singletonWord < rawFrame00Block4610[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block4610_checked

theorem rawFrame00Block4611_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block4611=true := by decide +kernel
theorem rawFrame00Block4611_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block4611=true := adjacent_block_sound 0 (by decide) rawFrame00Block4611 rawFrame00Block4611_adjacent_checked
theorem rawFrame00Block4611_size_checked : (rawFrame00Block4611.size==256)=true := by decide +kernel
theorem rawFrame00Block4611_boundary_checked : decide (rawFrame00Block4610[rawFrame00Block4610.size-1]!.singletonWord < rawFrame00Block4611[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block4611_checked

theorem rawFrame00Block4612_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block4612=true := by decide +kernel
theorem rawFrame00Block4612_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block4612=true := adjacent_block_sound 0 (by decide) rawFrame00Block4612 rawFrame00Block4612_adjacent_checked
theorem rawFrame00Block4612_size_checked : (rawFrame00Block4612.size==256)=true := by decide +kernel
theorem rawFrame00Block4612_boundary_checked : decide (rawFrame00Block4611[rawFrame00Block4611.size-1]!.singletonWord < rawFrame00Block4612[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block4612_checked

theorem rawFrame00Block4613_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block4613=true := by decide +kernel
theorem rawFrame00Block4613_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block4613=true := adjacent_block_sound 0 (by decide) rawFrame00Block4613 rawFrame00Block4613_adjacent_checked
theorem rawFrame00Block4613_size_checked : (rawFrame00Block4613.size==256)=true := by decide +kernel
theorem rawFrame00Block4613_boundary_checked : decide (rawFrame00Block4612[rawFrame00Block4612.size-1]!.singletonWord < rawFrame00Block4613[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block4613_checked

theorem rawFrame00Block4614_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block4614=true := by decide +kernel
theorem rawFrame00Block4614_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block4614=true := adjacent_block_sound 0 (by decide) rawFrame00Block4614 rawFrame00Block4614_adjacent_checked
theorem rawFrame00Block4614_size_checked : (rawFrame00Block4614.size==256)=true := by decide +kernel
theorem rawFrame00Block4614_boundary_checked : decide (rawFrame00Block4613[rawFrame00Block4613.size-1]!.singletonWord < rawFrame00Block4614[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block4614_checked

theorem rawFrame00Block4615_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block4615=true := by decide +kernel
theorem rawFrame00Block4615_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block4615=true := adjacent_block_sound 0 (by decide) rawFrame00Block4615 rawFrame00Block4615_adjacent_checked
theorem rawFrame00Block4615_size_checked : (rawFrame00Block4615.size==256)=true := by decide +kernel
theorem rawFrame00Block4615_boundary_checked : decide (rawFrame00Block4614[rawFrame00Block4614.size-1]!.singletonWord < rawFrame00Block4615[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block4615_checked

theorem rawFrame00Block4616_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block4616=true := by decide +kernel
theorem rawFrame00Block4616_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block4616=true := adjacent_block_sound 0 (by decide) rawFrame00Block4616 rawFrame00Block4616_adjacent_checked
theorem rawFrame00Block4616_size_checked : (rawFrame00Block4616.size==256)=true := by decide +kernel
theorem rawFrame00Block4616_boundary_checked : decide (rawFrame00Block4615[rawFrame00Block4615.size-1]!.singletonWord < rawFrame00Block4616[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block4616_checked

theorem rawFrame00Block4617_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block4617=true := by decide +kernel
theorem rawFrame00Block4617_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block4617=true := adjacent_block_sound 0 (by decide) rawFrame00Block4617 rawFrame00Block4617_adjacent_checked
theorem rawFrame00Block4617_size_checked : (rawFrame00Block4617.size==256)=true := by decide +kernel
theorem rawFrame00Block4617_boundary_checked : decide (rawFrame00Block4616[rawFrame00Block4616.size-1]!.singletonWord < rawFrame00Block4617[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block4617_checked

theorem rawFrame00Block4618_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block4618=true := by decide +kernel
theorem rawFrame00Block4618_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block4618=true := adjacent_block_sound 0 (by decide) rawFrame00Block4618 rawFrame00Block4618_adjacent_checked
theorem rawFrame00Block4618_size_checked : (rawFrame00Block4618.size==256)=true := by decide +kernel
theorem rawFrame00Block4618_boundary_checked : decide (rawFrame00Block4617[rawFrame00Block4617.size-1]!.singletonWord < rawFrame00Block4618[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block4618_checked

theorem rawFrame00Block4619_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block4619=true := by decide +kernel
theorem rawFrame00Block4619_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block4619=true := adjacent_block_sound 0 (by decide) rawFrame00Block4619 rawFrame00Block4619_adjacent_checked
theorem rawFrame00Block4619_size_checked : (rawFrame00Block4619.size==256)=true := by decide +kernel
theorem rawFrame00Block4619_boundary_checked : decide (rawFrame00Block4618[rawFrame00Block4618.size-1]!.singletonWord < rawFrame00Block4619[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block4619_checked

theorem rawFrame00Block4620_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block4620=true := by decide +kernel
theorem rawFrame00Block4620_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block4620=true := adjacent_block_sound 0 (by decide) rawFrame00Block4620 rawFrame00Block4620_adjacent_checked
theorem rawFrame00Block4620_size_checked : (rawFrame00Block4620.size==256)=true := by decide +kernel
theorem rawFrame00Block4620_boundary_checked : decide (rawFrame00Block4619[rawFrame00Block4619.size-1]!.singletonWord < rawFrame00Block4620[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block4620_checked

theorem rawFrame00Block4621_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block4621=true := by decide +kernel
theorem rawFrame00Block4621_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block4621=true := adjacent_block_sound 0 (by decide) rawFrame00Block4621 rawFrame00Block4621_adjacent_checked
theorem rawFrame00Block4621_size_checked : (rawFrame00Block4621.size==256)=true := by decide +kernel
theorem rawFrame00Block4621_boundary_checked : decide (rawFrame00Block4620[rawFrame00Block4620.size-1]!.singletonWord < rawFrame00Block4621[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block4621_checked

theorem rawFrame00Block4622_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block4622=true := by decide +kernel
theorem rawFrame00Block4622_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block4622=true := adjacent_block_sound 0 (by decide) rawFrame00Block4622 rawFrame00Block4622_adjacent_checked
theorem rawFrame00Block4622_size_checked : (rawFrame00Block4622.size==256)=true := by decide +kernel
theorem rawFrame00Block4622_boundary_checked : decide (rawFrame00Block4621[rawFrame00Block4621.size-1]!.singletonWord < rawFrame00Block4622[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block4622_checked

theorem rawFrame00Block4623_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block4623=true := by decide +kernel
theorem rawFrame00Block4623_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block4623=true := adjacent_block_sound 0 (by decide) rawFrame00Block4623 rawFrame00Block4623_adjacent_checked
theorem rawFrame00Block4623_size_checked : (rawFrame00Block4623.size==256)=true := by decide +kernel
theorem rawFrame00Block4623_boundary_checked : decide (rawFrame00Block4622[rawFrame00Block4622.size-1]!.singletonWord < rawFrame00Block4623[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block4623_checked

theorem rawFrame00Block4624_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block4624=true := by decide +kernel
theorem rawFrame00Block4624_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block4624=true := adjacent_block_sound 0 (by decide) rawFrame00Block4624 rawFrame00Block4624_adjacent_checked
theorem rawFrame00Block4624_size_checked : (rawFrame00Block4624.size==256)=true := by decide +kernel
theorem rawFrame00Block4624_boundary_checked : decide (rawFrame00Block4623[rawFrame00Block4623.size-1]!.singletonWord < rawFrame00Block4624[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block4624_checked

theorem rawFrame00Block4625_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block4625=true := by decide +kernel
theorem rawFrame00Block4625_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block4625=true := adjacent_block_sound 0 (by decide) rawFrame00Block4625 rawFrame00Block4625_adjacent_checked
theorem rawFrame00Block4625_size_checked : (rawFrame00Block4625.size==256)=true := by decide +kernel
theorem rawFrame00Block4625_boundary_checked : decide (rawFrame00Block4624[rawFrame00Block4624.size-1]!.singletonWord < rawFrame00Block4625[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block4625_checked

theorem rawFrame00Block4626_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block4626=true := by decide +kernel
theorem rawFrame00Block4626_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block4626=true := adjacent_block_sound 0 (by decide) rawFrame00Block4626 rawFrame00Block4626_adjacent_checked
theorem rawFrame00Block4626_size_checked : (rawFrame00Block4626.size==256)=true := by decide +kernel
theorem rawFrame00Block4626_boundary_checked : decide (rawFrame00Block4625[rawFrame00Block4625.size-1]!.singletonWord < rawFrame00Block4626[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block4626_checked

theorem rawFrame00Block4627_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block4627=true := by decide +kernel
theorem rawFrame00Block4627_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block4627=true := adjacent_block_sound 0 (by decide) rawFrame00Block4627 rawFrame00Block4627_adjacent_checked
theorem rawFrame00Block4627_size_checked : (rawFrame00Block4627.size==256)=true := by decide +kernel
theorem rawFrame00Block4627_boundary_checked : decide (rawFrame00Block4626[rawFrame00Block4626.size-1]!.singletonWord < rawFrame00Block4627[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block4627_checked

theorem rawFrame00Block4628_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block4628=true := by decide +kernel
theorem rawFrame00Block4628_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block4628=true := adjacent_block_sound 0 (by decide) rawFrame00Block4628 rawFrame00Block4628_adjacent_checked
theorem rawFrame00Block4628_size_checked : (rawFrame00Block4628.size==256)=true := by decide +kernel
theorem rawFrame00Block4628_boundary_checked : decide (rawFrame00Block4627[rawFrame00Block4627.size-1]!.singletonWord < rawFrame00Block4628[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block4628_checked

theorem rawFrame00Block4629_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block4629=true := by decide +kernel
theorem rawFrame00Block4629_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block4629=true := adjacent_block_sound 0 (by decide) rawFrame00Block4629 rawFrame00Block4629_adjacent_checked
theorem rawFrame00Block4629_size_checked : (rawFrame00Block4629.size==256)=true := by decide +kernel
theorem rawFrame00Block4629_boundary_checked : decide (rawFrame00Block4628[rawFrame00Block4628.size-1]!.singletonWord < rawFrame00Block4629[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block4629_checked

theorem rawFrame00Block4630_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block4630=true := by decide +kernel
theorem rawFrame00Block4630_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block4630=true := adjacent_block_sound 0 (by decide) rawFrame00Block4630 rawFrame00Block4630_adjacent_checked
theorem rawFrame00Block4630_size_checked : (rawFrame00Block4630.size==256)=true := by decide +kernel
theorem rawFrame00Block4630_boundary_checked : decide (rawFrame00Block4629[rawFrame00Block4629.size-1]!.singletonWord < rawFrame00Block4630[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block4630_checked

theorem rawFrame00Block4631_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block4631=true := by decide +kernel
theorem rawFrame00Block4631_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block4631=true := adjacent_block_sound 0 (by decide) rawFrame00Block4631 rawFrame00Block4631_adjacent_checked
theorem rawFrame00Block4631_size_checked : (rawFrame00Block4631.size==256)=true := by decide +kernel
theorem rawFrame00Block4631_boundary_checked : decide (rawFrame00Block4630[rawFrame00Block4630.size-1]!.singletonWord < rawFrame00Block4631[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block4631_checked

theorem rawFrame00Block4632_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block4632=true := by decide +kernel
theorem rawFrame00Block4632_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block4632=true := adjacent_block_sound 0 (by decide) rawFrame00Block4632 rawFrame00Block4632_adjacent_checked
theorem rawFrame00Block4632_size_checked : (rawFrame00Block4632.size==256)=true := by decide +kernel
theorem rawFrame00Block4632_boundary_checked : decide (rawFrame00Block4631[rawFrame00Block4631.size-1]!.singletonWord < rawFrame00Block4632[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block4632_checked

theorem rawFrame00Block4633_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block4633=true := by decide +kernel
theorem rawFrame00Block4633_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block4633=true := adjacent_block_sound 0 (by decide) rawFrame00Block4633 rawFrame00Block4633_adjacent_checked
theorem rawFrame00Block4633_size_checked : (rawFrame00Block4633.size==256)=true := by decide +kernel
theorem rawFrame00Block4633_boundary_checked : decide (rawFrame00Block4632[rawFrame00Block4632.size-1]!.singletonWord < rawFrame00Block4633[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block4633_checked

theorem rawFrame00Block4634_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block4634=true := by decide +kernel
theorem rawFrame00Block4634_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block4634=true := adjacent_block_sound 0 (by decide) rawFrame00Block4634 rawFrame00Block4634_adjacent_checked
theorem rawFrame00Block4634_size_checked : (rawFrame00Block4634.size==256)=true := by decide +kernel
theorem rawFrame00Block4634_boundary_checked : decide (rawFrame00Block4633[rawFrame00Block4633.size-1]!.singletonWord < rawFrame00Block4634[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block4634_checked

theorem rawFrame00Block4635_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block4635=true := by decide +kernel
theorem rawFrame00Block4635_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block4635=true := adjacent_block_sound 0 (by decide) rawFrame00Block4635 rawFrame00Block4635_adjacent_checked
theorem rawFrame00Block4635_size_checked : (rawFrame00Block4635.size==256)=true := by decide +kernel
theorem rawFrame00Block4635_boundary_checked : decide (rawFrame00Block4634[rawFrame00Block4634.size-1]!.singletonWord < rawFrame00Block4635[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block4635_checked

theorem rawFrame00Block4636_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block4636=true := by decide +kernel
theorem rawFrame00Block4636_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block4636=true := adjacent_block_sound 0 (by decide) rawFrame00Block4636 rawFrame00Block4636_adjacent_checked
theorem rawFrame00Block4636_size_checked : (rawFrame00Block4636.size==256)=true := by decide +kernel
theorem rawFrame00Block4636_boundary_checked : decide (rawFrame00Block4635[rawFrame00Block4635.size-1]!.singletonWord < rawFrame00Block4636[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block4636_checked

theorem rawFrame00Block4637_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block4637=true := by decide +kernel
theorem rawFrame00Block4637_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block4637=true := adjacent_block_sound 0 (by decide) rawFrame00Block4637 rawFrame00Block4637_adjacent_checked
theorem rawFrame00Block4637_size_checked : (rawFrame00Block4637.size==256)=true := by decide +kernel
theorem rawFrame00Block4637_boundary_checked : decide (rawFrame00Block4636[rawFrame00Block4636.size-1]!.singletonWord < rawFrame00Block4637[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block4637_checked

theorem rawFrame00Block4638_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block4638=true := by decide +kernel
theorem rawFrame00Block4638_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block4638=true := adjacent_block_sound 0 (by decide) rawFrame00Block4638 rawFrame00Block4638_adjacent_checked
theorem rawFrame00Block4638_size_checked : (rawFrame00Block4638.size==256)=true := by decide +kernel
theorem rawFrame00Block4638_boundary_checked : decide (rawFrame00Block4637[rawFrame00Block4637.size-1]!.singletonWord < rawFrame00Block4638[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block4638_checked

theorem rawFrame00Block4639_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block4639=true := by decide +kernel
theorem rawFrame00Block4639_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block4639=true := adjacent_block_sound 0 (by decide) rawFrame00Block4639 rawFrame00Block4639_adjacent_checked
theorem rawFrame00Block4639_size_checked : (rawFrame00Block4639.size==256)=true := by decide +kernel
theorem rawFrame00Block4639_boundary_checked : decide (rawFrame00Block4638[rawFrame00Block4638.size-1]!.singletonWord < rawFrame00Block4639[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block4639_checked

end TanukiP62.RawSyndromeCover.CertificateData
