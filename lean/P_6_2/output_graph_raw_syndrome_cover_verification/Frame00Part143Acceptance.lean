import P_6_2.output_graph_raw_syndrome_cover_verification.Frame00Part143
import P_6_2.output_graph_raw_syndrome_cover_verification.Frames
import P_6_2.output_graph_raw_syndrome_cover_verification.NormalizedTargets
import P_6_2.output_graph_raw_syndrome_cover_verification.Checks
import P_6_2.output_graph_raw_syndrome_cover_verification.AdjacentListEvaluation
import P_6_2.output_graph_raw_syndrome_cover_verification.Frame00Part142
namespace TanukiP62.RawSyndromeCover.CertificateData
open CoordinateSwapEvaluation
set_option maxHeartbeats 0
set_option maxRecDepth 100000

theorem rawFrame00Block4576_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block4576=true := by decide +kernel
theorem rawFrame00Block4576_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block4576=true := adjacent_block_sound 0 (by decide) rawFrame00Block4576 rawFrame00Block4576_adjacent_checked
theorem rawFrame00Block4576_size_checked : (rawFrame00Block4576.size==256)=true := by decide +kernel
theorem rawFrame00Block4576_boundary_checked : decide (rawFrame00Block4575[rawFrame00Block4575.size-1]!.singletonWord < rawFrame00Block4576[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block4576_checked

theorem rawFrame00Block4577_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block4577=true := by decide +kernel
theorem rawFrame00Block4577_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block4577=true := adjacent_block_sound 0 (by decide) rawFrame00Block4577 rawFrame00Block4577_adjacent_checked
theorem rawFrame00Block4577_size_checked : (rawFrame00Block4577.size==256)=true := by decide +kernel
theorem rawFrame00Block4577_boundary_checked : decide (rawFrame00Block4576[rawFrame00Block4576.size-1]!.singletonWord < rawFrame00Block4577[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block4577_checked

theorem rawFrame00Block4578_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block4578=true := by decide +kernel
theorem rawFrame00Block4578_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block4578=true := adjacent_block_sound 0 (by decide) rawFrame00Block4578 rawFrame00Block4578_adjacent_checked
theorem rawFrame00Block4578_size_checked : (rawFrame00Block4578.size==256)=true := by decide +kernel
theorem rawFrame00Block4578_boundary_checked : decide (rawFrame00Block4577[rawFrame00Block4577.size-1]!.singletonWord < rawFrame00Block4578[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block4578_checked

theorem rawFrame00Block4579_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block4579=true := by decide +kernel
theorem rawFrame00Block4579_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block4579=true := adjacent_block_sound 0 (by decide) rawFrame00Block4579 rawFrame00Block4579_adjacent_checked
theorem rawFrame00Block4579_size_checked : (rawFrame00Block4579.size==256)=true := by decide +kernel
theorem rawFrame00Block4579_boundary_checked : decide (rawFrame00Block4578[rawFrame00Block4578.size-1]!.singletonWord < rawFrame00Block4579[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block4579_checked

theorem rawFrame00Block4580_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block4580=true := by decide +kernel
theorem rawFrame00Block4580_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block4580=true := adjacent_block_sound 0 (by decide) rawFrame00Block4580 rawFrame00Block4580_adjacent_checked
theorem rawFrame00Block4580_size_checked : (rawFrame00Block4580.size==256)=true := by decide +kernel
theorem rawFrame00Block4580_boundary_checked : decide (rawFrame00Block4579[rawFrame00Block4579.size-1]!.singletonWord < rawFrame00Block4580[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block4580_checked

theorem rawFrame00Block4581_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block4581=true := by decide +kernel
theorem rawFrame00Block4581_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block4581=true := adjacent_block_sound 0 (by decide) rawFrame00Block4581 rawFrame00Block4581_adjacent_checked
theorem rawFrame00Block4581_size_checked : (rawFrame00Block4581.size==256)=true := by decide +kernel
theorem rawFrame00Block4581_boundary_checked : decide (rawFrame00Block4580[rawFrame00Block4580.size-1]!.singletonWord < rawFrame00Block4581[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block4581_checked

theorem rawFrame00Block4582_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block4582=true := by decide +kernel
theorem rawFrame00Block4582_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block4582=true := adjacent_block_sound 0 (by decide) rawFrame00Block4582 rawFrame00Block4582_adjacent_checked
theorem rawFrame00Block4582_size_checked : (rawFrame00Block4582.size==256)=true := by decide +kernel
theorem rawFrame00Block4582_boundary_checked : decide (rawFrame00Block4581[rawFrame00Block4581.size-1]!.singletonWord < rawFrame00Block4582[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block4582_checked

theorem rawFrame00Block4583_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block4583=true := by decide +kernel
theorem rawFrame00Block4583_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block4583=true := adjacent_block_sound 0 (by decide) rawFrame00Block4583 rawFrame00Block4583_adjacent_checked
theorem rawFrame00Block4583_size_checked : (rawFrame00Block4583.size==256)=true := by decide +kernel
theorem rawFrame00Block4583_boundary_checked : decide (rawFrame00Block4582[rawFrame00Block4582.size-1]!.singletonWord < rawFrame00Block4583[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block4583_checked

theorem rawFrame00Block4584_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block4584=true := by decide +kernel
theorem rawFrame00Block4584_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block4584=true := adjacent_block_sound 0 (by decide) rawFrame00Block4584 rawFrame00Block4584_adjacent_checked
theorem rawFrame00Block4584_size_checked : (rawFrame00Block4584.size==256)=true := by decide +kernel
theorem rawFrame00Block4584_boundary_checked : decide (rawFrame00Block4583[rawFrame00Block4583.size-1]!.singletonWord < rawFrame00Block4584[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block4584_checked

theorem rawFrame00Block4585_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block4585=true := by decide +kernel
theorem rawFrame00Block4585_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block4585=true := adjacent_block_sound 0 (by decide) rawFrame00Block4585 rawFrame00Block4585_adjacent_checked
theorem rawFrame00Block4585_size_checked : (rawFrame00Block4585.size==256)=true := by decide +kernel
theorem rawFrame00Block4585_boundary_checked : decide (rawFrame00Block4584[rawFrame00Block4584.size-1]!.singletonWord < rawFrame00Block4585[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block4585_checked

theorem rawFrame00Block4586_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block4586=true := by decide +kernel
theorem rawFrame00Block4586_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block4586=true := adjacent_block_sound 0 (by decide) rawFrame00Block4586 rawFrame00Block4586_adjacent_checked
theorem rawFrame00Block4586_size_checked : (rawFrame00Block4586.size==256)=true := by decide +kernel
theorem rawFrame00Block4586_boundary_checked : decide (rawFrame00Block4585[rawFrame00Block4585.size-1]!.singletonWord < rawFrame00Block4586[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block4586_checked

theorem rawFrame00Block4587_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block4587=true := by decide +kernel
theorem rawFrame00Block4587_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block4587=true := adjacent_block_sound 0 (by decide) rawFrame00Block4587 rawFrame00Block4587_adjacent_checked
theorem rawFrame00Block4587_size_checked : (rawFrame00Block4587.size==256)=true := by decide +kernel
theorem rawFrame00Block4587_boundary_checked : decide (rawFrame00Block4586[rawFrame00Block4586.size-1]!.singletonWord < rawFrame00Block4587[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block4587_checked

theorem rawFrame00Block4588_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block4588=true := by decide +kernel
theorem rawFrame00Block4588_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block4588=true := adjacent_block_sound 0 (by decide) rawFrame00Block4588 rawFrame00Block4588_adjacent_checked
theorem rawFrame00Block4588_size_checked : (rawFrame00Block4588.size==256)=true := by decide +kernel
theorem rawFrame00Block4588_boundary_checked : decide (rawFrame00Block4587[rawFrame00Block4587.size-1]!.singletonWord < rawFrame00Block4588[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block4588_checked

theorem rawFrame00Block4589_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block4589=true := by decide +kernel
theorem rawFrame00Block4589_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block4589=true := adjacent_block_sound 0 (by decide) rawFrame00Block4589 rawFrame00Block4589_adjacent_checked
theorem rawFrame00Block4589_size_checked : (rawFrame00Block4589.size==256)=true := by decide +kernel
theorem rawFrame00Block4589_boundary_checked : decide (rawFrame00Block4588[rawFrame00Block4588.size-1]!.singletonWord < rawFrame00Block4589[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block4589_checked

theorem rawFrame00Block4590_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block4590=true := by decide +kernel
theorem rawFrame00Block4590_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block4590=true := adjacent_block_sound 0 (by decide) rawFrame00Block4590 rawFrame00Block4590_adjacent_checked
theorem rawFrame00Block4590_size_checked : (rawFrame00Block4590.size==256)=true := by decide +kernel
theorem rawFrame00Block4590_boundary_checked : decide (rawFrame00Block4589[rawFrame00Block4589.size-1]!.singletonWord < rawFrame00Block4590[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block4590_checked

theorem rawFrame00Block4591_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block4591=true := by decide +kernel
theorem rawFrame00Block4591_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block4591=true := adjacent_block_sound 0 (by decide) rawFrame00Block4591 rawFrame00Block4591_adjacent_checked
theorem rawFrame00Block4591_size_checked : (rawFrame00Block4591.size==256)=true := by decide +kernel
theorem rawFrame00Block4591_boundary_checked : decide (rawFrame00Block4590[rawFrame00Block4590.size-1]!.singletonWord < rawFrame00Block4591[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block4591_checked

theorem rawFrame00Block4592_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block4592=true := by decide +kernel
theorem rawFrame00Block4592_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block4592=true := adjacent_block_sound 0 (by decide) rawFrame00Block4592 rawFrame00Block4592_adjacent_checked
theorem rawFrame00Block4592_size_checked : (rawFrame00Block4592.size==256)=true := by decide +kernel
theorem rawFrame00Block4592_boundary_checked : decide (rawFrame00Block4591[rawFrame00Block4591.size-1]!.singletonWord < rawFrame00Block4592[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block4592_checked

theorem rawFrame00Block4593_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block4593=true := by decide +kernel
theorem rawFrame00Block4593_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block4593=true := adjacent_block_sound 0 (by decide) rawFrame00Block4593 rawFrame00Block4593_adjacent_checked
theorem rawFrame00Block4593_size_checked : (rawFrame00Block4593.size==256)=true := by decide +kernel
theorem rawFrame00Block4593_boundary_checked : decide (rawFrame00Block4592[rawFrame00Block4592.size-1]!.singletonWord < rawFrame00Block4593[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block4593_checked

theorem rawFrame00Block4594_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block4594=true := by decide +kernel
theorem rawFrame00Block4594_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block4594=true := adjacent_block_sound 0 (by decide) rawFrame00Block4594 rawFrame00Block4594_adjacent_checked
theorem rawFrame00Block4594_size_checked : (rawFrame00Block4594.size==256)=true := by decide +kernel
theorem rawFrame00Block4594_boundary_checked : decide (rawFrame00Block4593[rawFrame00Block4593.size-1]!.singletonWord < rawFrame00Block4594[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block4594_checked

theorem rawFrame00Block4595_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block4595=true := by decide +kernel
theorem rawFrame00Block4595_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block4595=true := adjacent_block_sound 0 (by decide) rawFrame00Block4595 rawFrame00Block4595_adjacent_checked
theorem rawFrame00Block4595_size_checked : (rawFrame00Block4595.size==256)=true := by decide +kernel
theorem rawFrame00Block4595_boundary_checked : decide (rawFrame00Block4594[rawFrame00Block4594.size-1]!.singletonWord < rawFrame00Block4595[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block4595_checked

theorem rawFrame00Block4596_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block4596=true := by decide +kernel
theorem rawFrame00Block4596_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block4596=true := adjacent_block_sound 0 (by decide) rawFrame00Block4596 rawFrame00Block4596_adjacent_checked
theorem rawFrame00Block4596_size_checked : (rawFrame00Block4596.size==256)=true := by decide +kernel
theorem rawFrame00Block4596_boundary_checked : decide (rawFrame00Block4595[rawFrame00Block4595.size-1]!.singletonWord < rawFrame00Block4596[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block4596_checked

theorem rawFrame00Block4597_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block4597=true := by decide +kernel
theorem rawFrame00Block4597_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block4597=true := adjacent_block_sound 0 (by decide) rawFrame00Block4597 rawFrame00Block4597_adjacent_checked
theorem rawFrame00Block4597_size_checked : (rawFrame00Block4597.size==256)=true := by decide +kernel
theorem rawFrame00Block4597_boundary_checked : decide (rawFrame00Block4596[rawFrame00Block4596.size-1]!.singletonWord < rawFrame00Block4597[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block4597_checked

theorem rawFrame00Block4598_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block4598=true := by decide +kernel
theorem rawFrame00Block4598_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block4598=true := adjacent_block_sound 0 (by decide) rawFrame00Block4598 rawFrame00Block4598_adjacent_checked
theorem rawFrame00Block4598_size_checked : (rawFrame00Block4598.size==256)=true := by decide +kernel
theorem rawFrame00Block4598_boundary_checked : decide (rawFrame00Block4597[rawFrame00Block4597.size-1]!.singletonWord < rawFrame00Block4598[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block4598_checked

theorem rawFrame00Block4599_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block4599=true := by decide +kernel
theorem rawFrame00Block4599_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block4599=true := adjacent_block_sound 0 (by decide) rawFrame00Block4599 rawFrame00Block4599_adjacent_checked
theorem rawFrame00Block4599_size_checked : (rawFrame00Block4599.size==256)=true := by decide +kernel
theorem rawFrame00Block4599_boundary_checked : decide (rawFrame00Block4598[rawFrame00Block4598.size-1]!.singletonWord < rawFrame00Block4599[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block4599_checked

theorem rawFrame00Block4600_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block4600=true := by decide +kernel
theorem rawFrame00Block4600_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block4600=true := adjacent_block_sound 0 (by decide) rawFrame00Block4600 rawFrame00Block4600_adjacent_checked
theorem rawFrame00Block4600_size_checked : (rawFrame00Block4600.size==256)=true := by decide +kernel
theorem rawFrame00Block4600_boundary_checked : decide (rawFrame00Block4599[rawFrame00Block4599.size-1]!.singletonWord < rawFrame00Block4600[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block4600_checked

theorem rawFrame00Block4601_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block4601=true := by decide +kernel
theorem rawFrame00Block4601_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block4601=true := adjacent_block_sound 0 (by decide) rawFrame00Block4601 rawFrame00Block4601_adjacent_checked
theorem rawFrame00Block4601_size_checked : (rawFrame00Block4601.size==256)=true := by decide +kernel
theorem rawFrame00Block4601_boundary_checked : decide (rawFrame00Block4600[rawFrame00Block4600.size-1]!.singletonWord < rawFrame00Block4601[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block4601_checked

theorem rawFrame00Block4602_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block4602=true := by decide +kernel
theorem rawFrame00Block4602_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block4602=true := adjacent_block_sound 0 (by decide) rawFrame00Block4602 rawFrame00Block4602_adjacent_checked
theorem rawFrame00Block4602_size_checked : (rawFrame00Block4602.size==256)=true := by decide +kernel
theorem rawFrame00Block4602_boundary_checked : decide (rawFrame00Block4601[rawFrame00Block4601.size-1]!.singletonWord < rawFrame00Block4602[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block4602_checked

theorem rawFrame00Block4603_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block4603=true := by decide +kernel
theorem rawFrame00Block4603_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block4603=true := adjacent_block_sound 0 (by decide) rawFrame00Block4603 rawFrame00Block4603_adjacent_checked
theorem rawFrame00Block4603_size_checked : (rawFrame00Block4603.size==256)=true := by decide +kernel
theorem rawFrame00Block4603_boundary_checked : decide (rawFrame00Block4602[rawFrame00Block4602.size-1]!.singletonWord < rawFrame00Block4603[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block4603_checked

theorem rawFrame00Block4604_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block4604=true := by decide +kernel
theorem rawFrame00Block4604_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block4604=true := adjacent_block_sound 0 (by decide) rawFrame00Block4604 rawFrame00Block4604_adjacent_checked
theorem rawFrame00Block4604_size_checked : (rawFrame00Block4604.size==256)=true := by decide +kernel
theorem rawFrame00Block4604_boundary_checked : decide (rawFrame00Block4603[rawFrame00Block4603.size-1]!.singletonWord < rawFrame00Block4604[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block4604_checked

theorem rawFrame00Block4605_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block4605=true := by decide +kernel
theorem rawFrame00Block4605_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block4605=true := adjacent_block_sound 0 (by decide) rawFrame00Block4605 rawFrame00Block4605_adjacent_checked
theorem rawFrame00Block4605_size_checked : (rawFrame00Block4605.size==256)=true := by decide +kernel
theorem rawFrame00Block4605_boundary_checked : decide (rawFrame00Block4604[rawFrame00Block4604.size-1]!.singletonWord < rawFrame00Block4605[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block4605_checked

theorem rawFrame00Block4606_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block4606=true := by decide +kernel
theorem rawFrame00Block4606_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block4606=true := adjacent_block_sound 0 (by decide) rawFrame00Block4606 rawFrame00Block4606_adjacent_checked
theorem rawFrame00Block4606_size_checked : (rawFrame00Block4606.size==256)=true := by decide +kernel
theorem rawFrame00Block4606_boundary_checked : decide (rawFrame00Block4605[rawFrame00Block4605.size-1]!.singletonWord < rawFrame00Block4606[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block4606_checked

theorem rawFrame00Block4607_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block4607=true := by decide +kernel
theorem rawFrame00Block4607_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block4607=true := adjacent_block_sound 0 (by decide) rawFrame00Block4607 rawFrame00Block4607_adjacent_checked
theorem rawFrame00Block4607_size_checked : (rawFrame00Block4607.size==256)=true := by decide +kernel
theorem rawFrame00Block4607_boundary_checked : decide (rawFrame00Block4606[rawFrame00Block4606.size-1]!.singletonWord < rawFrame00Block4607[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block4607_checked

end TanukiP62.RawSyndromeCover.CertificateData
