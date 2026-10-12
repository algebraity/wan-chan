import P_6_2.output_graph_raw_syndrome_cover_verification.Frame00Part174
import P_6_2.output_graph_raw_syndrome_cover_verification.Frames
import P_6_2.output_graph_raw_syndrome_cover_verification.NormalizedTargets
import P_6_2.output_graph_raw_syndrome_cover_verification.Checks
import P_6_2.output_graph_raw_syndrome_cover_verification.AdjacentListEvaluation
import P_6_2.output_graph_raw_syndrome_cover_verification.Frame00Part173
namespace TanukiP62.RawSyndromeCover.CertificateData
open CoordinateSwapEvaluation
set_option maxHeartbeats 0
set_option maxRecDepth 100000

theorem rawFrame00Block5568_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block5568=true := by decide +kernel
theorem rawFrame00Block5568_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block5568=true := adjacent_block_sound 0 (by decide) rawFrame00Block5568 rawFrame00Block5568_adjacent_checked
theorem rawFrame00Block5568_size_checked : (rawFrame00Block5568.size==256)=true := by decide +kernel
theorem rawFrame00Block5568_boundary_checked : decide (rawFrame00Block5567[rawFrame00Block5567.size-1]!.singletonWord < rawFrame00Block5568[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block5568_checked

theorem rawFrame00Block5569_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block5569=true := by decide +kernel
theorem rawFrame00Block5569_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block5569=true := adjacent_block_sound 0 (by decide) rawFrame00Block5569 rawFrame00Block5569_adjacent_checked
theorem rawFrame00Block5569_size_checked : (rawFrame00Block5569.size==256)=true := by decide +kernel
theorem rawFrame00Block5569_boundary_checked : decide (rawFrame00Block5568[rawFrame00Block5568.size-1]!.singletonWord < rawFrame00Block5569[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block5569_checked

theorem rawFrame00Block5570_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block5570=true := by decide +kernel
theorem rawFrame00Block5570_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block5570=true := adjacent_block_sound 0 (by decide) rawFrame00Block5570 rawFrame00Block5570_adjacent_checked
theorem rawFrame00Block5570_size_checked : (rawFrame00Block5570.size==256)=true := by decide +kernel
theorem rawFrame00Block5570_boundary_checked : decide (rawFrame00Block5569[rawFrame00Block5569.size-1]!.singletonWord < rawFrame00Block5570[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block5570_checked

theorem rawFrame00Block5571_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block5571=true := by decide +kernel
theorem rawFrame00Block5571_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block5571=true := adjacent_block_sound 0 (by decide) rawFrame00Block5571 rawFrame00Block5571_adjacent_checked
theorem rawFrame00Block5571_size_checked : (rawFrame00Block5571.size==256)=true := by decide +kernel
theorem rawFrame00Block5571_boundary_checked : decide (rawFrame00Block5570[rawFrame00Block5570.size-1]!.singletonWord < rawFrame00Block5571[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block5571_checked

theorem rawFrame00Block5572_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block5572=true := by decide +kernel
theorem rawFrame00Block5572_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block5572=true := adjacent_block_sound 0 (by decide) rawFrame00Block5572 rawFrame00Block5572_adjacent_checked
theorem rawFrame00Block5572_size_checked : (rawFrame00Block5572.size==256)=true := by decide +kernel
theorem rawFrame00Block5572_boundary_checked : decide (rawFrame00Block5571[rawFrame00Block5571.size-1]!.singletonWord < rawFrame00Block5572[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block5572_checked

theorem rawFrame00Block5573_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block5573=true := by decide +kernel
theorem rawFrame00Block5573_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block5573=true := adjacent_block_sound 0 (by decide) rawFrame00Block5573 rawFrame00Block5573_adjacent_checked
theorem rawFrame00Block5573_size_checked : (rawFrame00Block5573.size==256)=true := by decide +kernel
theorem rawFrame00Block5573_boundary_checked : decide (rawFrame00Block5572[rawFrame00Block5572.size-1]!.singletonWord < rawFrame00Block5573[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block5573_checked

theorem rawFrame00Block5574_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block5574=true := by decide +kernel
theorem rawFrame00Block5574_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block5574=true := adjacent_block_sound 0 (by decide) rawFrame00Block5574 rawFrame00Block5574_adjacent_checked
theorem rawFrame00Block5574_size_checked : (rawFrame00Block5574.size==256)=true := by decide +kernel
theorem rawFrame00Block5574_boundary_checked : decide (rawFrame00Block5573[rawFrame00Block5573.size-1]!.singletonWord < rawFrame00Block5574[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block5574_checked

theorem rawFrame00Block5575_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block5575=true := by decide +kernel
theorem rawFrame00Block5575_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block5575=true := adjacent_block_sound 0 (by decide) rawFrame00Block5575 rawFrame00Block5575_adjacent_checked
theorem rawFrame00Block5575_size_checked : (rawFrame00Block5575.size==256)=true := by decide +kernel
theorem rawFrame00Block5575_boundary_checked : decide (rawFrame00Block5574[rawFrame00Block5574.size-1]!.singletonWord < rawFrame00Block5575[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block5575_checked

theorem rawFrame00Block5576_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block5576=true := by decide +kernel
theorem rawFrame00Block5576_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block5576=true := adjacent_block_sound 0 (by decide) rawFrame00Block5576 rawFrame00Block5576_adjacent_checked
theorem rawFrame00Block5576_size_checked : (rawFrame00Block5576.size==256)=true := by decide +kernel
theorem rawFrame00Block5576_boundary_checked : decide (rawFrame00Block5575[rawFrame00Block5575.size-1]!.singletonWord < rawFrame00Block5576[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block5576_checked

theorem rawFrame00Block5577_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block5577=true := by decide +kernel
theorem rawFrame00Block5577_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block5577=true := adjacent_block_sound 0 (by decide) rawFrame00Block5577 rawFrame00Block5577_adjacent_checked
theorem rawFrame00Block5577_size_checked : (rawFrame00Block5577.size==256)=true := by decide +kernel
theorem rawFrame00Block5577_boundary_checked : decide (rawFrame00Block5576[rawFrame00Block5576.size-1]!.singletonWord < rawFrame00Block5577[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block5577_checked

theorem rawFrame00Block5578_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block5578=true := by decide +kernel
theorem rawFrame00Block5578_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block5578=true := adjacent_block_sound 0 (by decide) rawFrame00Block5578 rawFrame00Block5578_adjacent_checked
theorem rawFrame00Block5578_size_checked : (rawFrame00Block5578.size==256)=true := by decide +kernel
theorem rawFrame00Block5578_boundary_checked : decide (rawFrame00Block5577[rawFrame00Block5577.size-1]!.singletonWord < rawFrame00Block5578[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block5578_checked

theorem rawFrame00Block5579_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block5579=true := by decide +kernel
theorem rawFrame00Block5579_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block5579=true := adjacent_block_sound 0 (by decide) rawFrame00Block5579 rawFrame00Block5579_adjacent_checked
theorem rawFrame00Block5579_size_checked : (rawFrame00Block5579.size==256)=true := by decide +kernel
theorem rawFrame00Block5579_boundary_checked : decide (rawFrame00Block5578[rawFrame00Block5578.size-1]!.singletonWord < rawFrame00Block5579[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block5579_checked

theorem rawFrame00Block5580_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block5580=true := by decide +kernel
theorem rawFrame00Block5580_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block5580=true := adjacent_block_sound 0 (by decide) rawFrame00Block5580 rawFrame00Block5580_adjacent_checked
theorem rawFrame00Block5580_size_checked : (rawFrame00Block5580.size==256)=true := by decide +kernel
theorem rawFrame00Block5580_boundary_checked : decide (rawFrame00Block5579[rawFrame00Block5579.size-1]!.singletonWord < rawFrame00Block5580[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block5580_checked

theorem rawFrame00Block5581_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block5581=true := by decide +kernel
theorem rawFrame00Block5581_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block5581=true := adjacent_block_sound 0 (by decide) rawFrame00Block5581 rawFrame00Block5581_adjacent_checked
theorem rawFrame00Block5581_size_checked : (rawFrame00Block5581.size==256)=true := by decide +kernel
theorem rawFrame00Block5581_boundary_checked : decide (rawFrame00Block5580[rawFrame00Block5580.size-1]!.singletonWord < rawFrame00Block5581[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block5581_checked

theorem rawFrame00Block5582_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block5582=true := by decide +kernel
theorem rawFrame00Block5582_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block5582=true := adjacent_block_sound 0 (by decide) rawFrame00Block5582 rawFrame00Block5582_adjacent_checked
theorem rawFrame00Block5582_size_checked : (rawFrame00Block5582.size==256)=true := by decide +kernel
theorem rawFrame00Block5582_boundary_checked : decide (rawFrame00Block5581[rawFrame00Block5581.size-1]!.singletonWord < rawFrame00Block5582[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block5582_checked

theorem rawFrame00Block5583_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block5583=true := by decide +kernel
theorem rawFrame00Block5583_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block5583=true := adjacent_block_sound 0 (by decide) rawFrame00Block5583 rawFrame00Block5583_adjacent_checked
theorem rawFrame00Block5583_size_checked : (rawFrame00Block5583.size==256)=true := by decide +kernel
theorem rawFrame00Block5583_boundary_checked : decide (rawFrame00Block5582[rawFrame00Block5582.size-1]!.singletonWord < rawFrame00Block5583[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block5583_checked

theorem rawFrame00Block5584_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block5584=true := by decide +kernel
theorem rawFrame00Block5584_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block5584=true := adjacent_block_sound 0 (by decide) rawFrame00Block5584 rawFrame00Block5584_adjacent_checked
theorem rawFrame00Block5584_size_checked : (rawFrame00Block5584.size==256)=true := by decide +kernel
theorem rawFrame00Block5584_boundary_checked : decide (rawFrame00Block5583[rawFrame00Block5583.size-1]!.singletonWord < rawFrame00Block5584[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block5584_checked

theorem rawFrame00Block5585_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block5585=true := by decide +kernel
theorem rawFrame00Block5585_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block5585=true := adjacent_block_sound 0 (by decide) rawFrame00Block5585 rawFrame00Block5585_adjacent_checked
theorem rawFrame00Block5585_size_checked : (rawFrame00Block5585.size==256)=true := by decide +kernel
theorem rawFrame00Block5585_boundary_checked : decide (rawFrame00Block5584[rawFrame00Block5584.size-1]!.singletonWord < rawFrame00Block5585[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block5585_checked

theorem rawFrame00Block5586_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block5586=true := by decide +kernel
theorem rawFrame00Block5586_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block5586=true := adjacent_block_sound 0 (by decide) rawFrame00Block5586 rawFrame00Block5586_adjacent_checked
theorem rawFrame00Block5586_size_checked : (rawFrame00Block5586.size==256)=true := by decide +kernel
theorem rawFrame00Block5586_boundary_checked : decide (rawFrame00Block5585[rawFrame00Block5585.size-1]!.singletonWord < rawFrame00Block5586[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block5586_checked

theorem rawFrame00Block5587_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block5587=true := by decide +kernel
theorem rawFrame00Block5587_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block5587=true := adjacent_block_sound 0 (by decide) rawFrame00Block5587 rawFrame00Block5587_adjacent_checked
theorem rawFrame00Block5587_size_checked : (rawFrame00Block5587.size==256)=true := by decide +kernel
theorem rawFrame00Block5587_boundary_checked : decide (rawFrame00Block5586[rawFrame00Block5586.size-1]!.singletonWord < rawFrame00Block5587[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block5587_checked

theorem rawFrame00Block5588_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block5588=true := by decide +kernel
theorem rawFrame00Block5588_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block5588=true := adjacent_block_sound 0 (by decide) rawFrame00Block5588 rawFrame00Block5588_adjacent_checked
theorem rawFrame00Block5588_size_checked : (rawFrame00Block5588.size==256)=true := by decide +kernel
theorem rawFrame00Block5588_boundary_checked : decide (rawFrame00Block5587[rawFrame00Block5587.size-1]!.singletonWord < rawFrame00Block5588[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block5588_checked

theorem rawFrame00Block5589_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block5589=true := by decide +kernel
theorem rawFrame00Block5589_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block5589=true := adjacent_block_sound 0 (by decide) rawFrame00Block5589 rawFrame00Block5589_adjacent_checked
theorem rawFrame00Block5589_size_checked : (rawFrame00Block5589.size==256)=true := by decide +kernel
theorem rawFrame00Block5589_boundary_checked : decide (rawFrame00Block5588[rawFrame00Block5588.size-1]!.singletonWord < rawFrame00Block5589[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block5589_checked

theorem rawFrame00Block5590_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block5590=true := by decide +kernel
theorem rawFrame00Block5590_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block5590=true := adjacent_block_sound 0 (by decide) rawFrame00Block5590 rawFrame00Block5590_adjacent_checked
theorem rawFrame00Block5590_size_checked : (rawFrame00Block5590.size==256)=true := by decide +kernel
theorem rawFrame00Block5590_boundary_checked : decide (rawFrame00Block5589[rawFrame00Block5589.size-1]!.singletonWord < rawFrame00Block5590[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block5590_checked

theorem rawFrame00Block5591_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block5591=true := by decide +kernel
theorem rawFrame00Block5591_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block5591=true := adjacent_block_sound 0 (by decide) rawFrame00Block5591 rawFrame00Block5591_adjacent_checked
theorem rawFrame00Block5591_size_checked : (rawFrame00Block5591.size==256)=true := by decide +kernel
theorem rawFrame00Block5591_boundary_checked : decide (rawFrame00Block5590[rawFrame00Block5590.size-1]!.singletonWord < rawFrame00Block5591[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block5591_checked

theorem rawFrame00Block5592_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block5592=true := by decide +kernel
theorem rawFrame00Block5592_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block5592=true := adjacent_block_sound 0 (by decide) rawFrame00Block5592 rawFrame00Block5592_adjacent_checked
theorem rawFrame00Block5592_size_checked : (rawFrame00Block5592.size==256)=true := by decide +kernel
theorem rawFrame00Block5592_boundary_checked : decide (rawFrame00Block5591[rawFrame00Block5591.size-1]!.singletonWord < rawFrame00Block5592[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block5592_checked

theorem rawFrame00Block5593_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block5593=true := by decide +kernel
theorem rawFrame00Block5593_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block5593=true := adjacent_block_sound 0 (by decide) rawFrame00Block5593 rawFrame00Block5593_adjacent_checked
theorem rawFrame00Block5593_size_checked : (rawFrame00Block5593.size==256)=true := by decide +kernel
theorem rawFrame00Block5593_boundary_checked : decide (rawFrame00Block5592[rawFrame00Block5592.size-1]!.singletonWord < rawFrame00Block5593[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block5593_checked

theorem rawFrame00Block5594_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block5594=true := by decide +kernel
theorem rawFrame00Block5594_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block5594=true := adjacent_block_sound 0 (by decide) rawFrame00Block5594 rawFrame00Block5594_adjacent_checked
theorem rawFrame00Block5594_size_checked : (rawFrame00Block5594.size==256)=true := by decide +kernel
theorem rawFrame00Block5594_boundary_checked : decide (rawFrame00Block5593[rawFrame00Block5593.size-1]!.singletonWord < rawFrame00Block5594[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block5594_checked

theorem rawFrame00Block5595_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block5595=true := by decide +kernel
theorem rawFrame00Block5595_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block5595=true := adjacent_block_sound 0 (by decide) rawFrame00Block5595 rawFrame00Block5595_adjacent_checked
theorem rawFrame00Block5595_size_checked : (rawFrame00Block5595.size==256)=true := by decide +kernel
theorem rawFrame00Block5595_boundary_checked : decide (rawFrame00Block5594[rawFrame00Block5594.size-1]!.singletonWord < rawFrame00Block5595[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block5595_checked

theorem rawFrame00Block5596_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block5596=true := by decide +kernel
theorem rawFrame00Block5596_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block5596=true := adjacent_block_sound 0 (by decide) rawFrame00Block5596 rawFrame00Block5596_adjacent_checked
theorem rawFrame00Block5596_size_checked : (rawFrame00Block5596.size==256)=true := by decide +kernel
theorem rawFrame00Block5596_boundary_checked : decide (rawFrame00Block5595[rawFrame00Block5595.size-1]!.singletonWord < rawFrame00Block5596[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block5596_checked

theorem rawFrame00Block5597_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block5597=true := by decide +kernel
theorem rawFrame00Block5597_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block5597=true := adjacent_block_sound 0 (by decide) rawFrame00Block5597 rawFrame00Block5597_adjacent_checked
theorem rawFrame00Block5597_size_checked : (rawFrame00Block5597.size==256)=true := by decide +kernel
theorem rawFrame00Block5597_boundary_checked : decide (rawFrame00Block5596[rawFrame00Block5596.size-1]!.singletonWord < rawFrame00Block5597[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block5597_checked

theorem rawFrame00Block5598_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block5598=true := by decide +kernel
theorem rawFrame00Block5598_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block5598=true := adjacent_block_sound 0 (by decide) rawFrame00Block5598 rawFrame00Block5598_adjacent_checked
theorem rawFrame00Block5598_size_checked : (rawFrame00Block5598.size==256)=true := by decide +kernel
theorem rawFrame00Block5598_boundary_checked : decide (rawFrame00Block5597[rawFrame00Block5597.size-1]!.singletonWord < rawFrame00Block5598[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block5598_checked

theorem rawFrame00Block5599_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block5599=true := by decide +kernel
theorem rawFrame00Block5599_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block5599=true := adjacent_block_sound 0 (by decide) rawFrame00Block5599 rawFrame00Block5599_adjacent_checked
theorem rawFrame00Block5599_size_checked : (rawFrame00Block5599.size==256)=true := by decide +kernel
theorem rawFrame00Block5599_boundary_checked : decide (rawFrame00Block5598[rawFrame00Block5598.size-1]!.singletonWord < rawFrame00Block5599[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block5599_checked

end TanukiP62.RawSyndromeCover.CertificateData
