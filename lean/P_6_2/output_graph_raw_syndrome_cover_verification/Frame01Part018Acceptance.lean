import P_6_2.output_graph_raw_syndrome_cover_verification.Frame01Part018
import P_6_2.output_graph_raw_syndrome_cover_verification.Frames
import P_6_2.output_graph_raw_syndrome_cover_verification.NormalizedTargets
import P_6_2.output_graph_raw_syndrome_cover_verification.Checks
import P_6_2.output_graph_raw_syndrome_cover_verification.AdjacentListEvaluation
import P_6_2.output_graph_raw_syndrome_cover_verification.Frame01Part017
namespace TanukiP62.RawSyndromeCover.CertificateData
open CoordinateSwapEvaluation
set_option maxHeartbeats 0
set_option maxRecDepth 100000

theorem rawFrame01Block0576_adjacent_checked : adjacentBlockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) (familyProgram 1) rawFrame01Block0576=true := by decide +kernel
theorem rawFrame01Block0576_checked : blockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) rawFrame01Block0576=true := adjacent_block_sound 1 (by decide) rawFrame01Block0576 rawFrame01Block0576_adjacent_checked
theorem rawFrame01Block0576_size_checked : (rawFrame01Block0576.size==256)=true := by decide +kernel
theorem rawFrame01Block0576_boundary_checked : decide (rawFrame01Block0575[rawFrame01Block0575.size-1]!.singletonWord < rawFrame01Block0576[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame01Block0576_checked

theorem rawFrame01Block0577_adjacent_checked : adjacentBlockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) (familyProgram 1) rawFrame01Block0577=true := by decide +kernel
theorem rawFrame01Block0577_checked : blockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) rawFrame01Block0577=true := adjacent_block_sound 1 (by decide) rawFrame01Block0577 rawFrame01Block0577_adjacent_checked
theorem rawFrame01Block0577_size_checked : (rawFrame01Block0577.size==256)=true := by decide +kernel
theorem rawFrame01Block0577_boundary_checked : decide (rawFrame01Block0576[rawFrame01Block0576.size-1]!.singletonWord < rawFrame01Block0577[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame01Block0577_checked

theorem rawFrame01Block0578_adjacent_checked : adjacentBlockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) (familyProgram 1) rawFrame01Block0578=true := by decide +kernel
theorem rawFrame01Block0578_checked : blockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) rawFrame01Block0578=true := adjacent_block_sound 1 (by decide) rawFrame01Block0578 rawFrame01Block0578_adjacent_checked
theorem rawFrame01Block0578_size_checked : (rawFrame01Block0578.size==256)=true := by decide +kernel
theorem rawFrame01Block0578_boundary_checked : decide (rawFrame01Block0577[rawFrame01Block0577.size-1]!.singletonWord < rawFrame01Block0578[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame01Block0578_checked

theorem rawFrame01Block0579_adjacent_checked : adjacentBlockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) (familyProgram 1) rawFrame01Block0579=true := by decide +kernel
theorem rawFrame01Block0579_checked : blockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) rawFrame01Block0579=true := adjacent_block_sound 1 (by decide) rawFrame01Block0579 rawFrame01Block0579_adjacent_checked
theorem rawFrame01Block0579_size_checked : (rawFrame01Block0579.size==256)=true := by decide +kernel
theorem rawFrame01Block0579_boundary_checked : decide (rawFrame01Block0578[rawFrame01Block0578.size-1]!.singletonWord < rawFrame01Block0579[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame01Block0579_checked

theorem rawFrame01Block0580_adjacent_checked : adjacentBlockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) (familyProgram 1) rawFrame01Block0580=true := by decide +kernel
theorem rawFrame01Block0580_checked : blockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) rawFrame01Block0580=true := adjacent_block_sound 1 (by decide) rawFrame01Block0580 rawFrame01Block0580_adjacent_checked
theorem rawFrame01Block0580_size_checked : (rawFrame01Block0580.size==256)=true := by decide +kernel
theorem rawFrame01Block0580_boundary_checked : decide (rawFrame01Block0579[rawFrame01Block0579.size-1]!.singletonWord < rawFrame01Block0580[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame01Block0580_checked

theorem rawFrame01Block0581_adjacent_checked : adjacentBlockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) (familyProgram 1) rawFrame01Block0581=true := by decide +kernel
theorem rawFrame01Block0581_checked : blockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) rawFrame01Block0581=true := adjacent_block_sound 1 (by decide) rawFrame01Block0581 rawFrame01Block0581_adjacent_checked
theorem rawFrame01Block0581_size_checked : (rawFrame01Block0581.size==256)=true := by decide +kernel
theorem rawFrame01Block0581_boundary_checked : decide (rawFrame01Block0580[rawFrame01Block0580.size-1]!.singletonWord < rawFrame01Block0581[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame01Block0581_checked

theorem rawFrame01Block0582_adjacent_checked : adjacentBlockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) (familyProgram 1) rawFrame01Block0582=true := by decide +kernel
theorem rawFrame01Block0582_checked : blockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) rawFrame01Block0582=true := adjacent_block_sound 1 (by decide) rawFrame01Block0582 rawFrame01Block0582_adjacent_checked
theorem rawFrame01Block0582_size_checked : (rawFrame01Block0582.size==256)=true := by decide +kernel
theorem rawFrame01Block0582_boundary_checked : decide (rawFrame01Block0581[rawFrame01Block0581.size-1]!.singletonWord < rawFrame01Block0582[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame01Block0582_checked

theorem rawFrame01Block0583_adjacent_checked : adjacentBlockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) (familyProgram 1) rawFrame01Block0583=true := by decide +kernel
theorem rawFrame01Block0583_checked : blockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) rawFrame01Block0583=true := adjacent_block_sound 1 (by decide) rawFrame01Block0583 rawFrame01Block0583_adjacent_checked
theorem rawFrame01Block0583_size_checked : (rawFrame01Block0583.size==256)=true := by decide +kernel
theorem rawFrame01Block0583_boundary_checked : decide (rawFrame01Block0582[rawFrame01Block0582.size-1]!.singletonWord < rawFrame01Block0583[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame01Block0583_checked

theorem rawFrame01Block0584_adjacent_checked : adjacentBlockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) (familyProgram 1) rawFrame01Block0584=true := by decide +kernel
theorem rawFrame01Block0584_checked : blockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) rawFrame01Block0584=true := adjacent_block_sound 1 (by decide) rawFrame01Block0584 rawFrame01Block0584_adjacent_checked
theorem rawFrame01Block0584_size_checked : (rawFrame01Block0584.size==256)=true := by decide +kernel
theorem rawFrame01Block0584_boundary_checked : decide (rawFrame01Block0583[rawFrame01Block0583.size-1]!.singletonWord < rawFrame01Block0584[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame01Block0584_checked

theorem rawFrame01Block0585_adjacent_checked : adjacentBlockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) (familyProgram 1) rawFrame01Block0585=true := by decide +kernel
theorem rawFrame01Block0585_checked : blockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) rawFrame01Block0585=true := adjacent_block_sound 1 (by decide) rawFrame01Block0585 rawFrame01Block0585_adjacent_checked
theorem rawFrame01Block0585_size_checked : (rawFrame01Block0585.size==256)=true := by decide +kernel
theorem rawFrame01Block0585_boundary_checked : decide (rawFrame01Block0584[rawFrame01Block0584.size-1]!.singletonWord < rawFrame01Block0585[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame01Block0585_checked

theorem rawFrame01Block0586_adjacent_checked : adjacentBlockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) (familyProgram 1) rawFrame01Block0586=true := by decide +kernel
theorem rawFrame01Block0586_checked : blockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) rawFrame01Block0586=true := adjacent_block_sound 1 (by decide) rawFrame01Block0586 rawFrame01Block0586_adjacent_checked
theorem rawFrame01Block0586_size_checked : (rawFrame01Block0586.size==256)=true := by decide +kernel
theorem rawFrame01Block0586_boundary_checked : decide (rawFrame01Block0585[rawFrame01Block0585.size-1]!.singletonWord < rawFrame01Block0586[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame01Block0586_checked

theorem rawFrame01Block0587_adjacent_checked : adjacentBlockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) (familyProgram 1) rawFrame01Block0587=true := by decide +kernel
theorem rawFrame01Block0587_checked : blockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) rawFrame01Block0587=true := adjacent_block_sound 1 (by decide) rawFrame01Block0587 rawFrame01Block0587_adjacent_checked
theorem rawFrame01Block0587_size_checked : (rawFrame01Block0587.size==256)=true := by decide +kernel
theorem rawFrame01Block0587_boundary_checked : decide (rawFrame01Block0586[rawFrame01Block0586.size-1]!.singletonWord < rawFrame01Block0587[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame01Block0587_checked

theorem rawFrame01Block0588_adjacent_checked : adjacentBlockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) (familyProgram 1) rawFrame01Block0588=true := by decide +kernel
theorem rawFrame01Block0588_checked : blockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) rawFrame01Block0588=true := adjacent_block_sound 1 (by decide) rawFrame01Block0588 rawFrame01Block0588_adjacent_checked
theorem rawFrame01Block0588_size_checked : (rawFrame01Block0588.size==256)=true := by decide +kernel
theorem rawFrame01Block0588_boundary_checked : decide (rawFrame01Block0587[rawFrame01Block0587.size-1]!.singletonWord < rawFrame01Block0588[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame01Block0588_checked

theorem rawFrame01Block0589_adjacent_checked : adjacentBlockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) (familyProgram 1) rawFrame01Block0589=true := by decide +kernel
theorem rawFrame01Block0589_checked : blockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) rawFrame01Block0589=true := adjacent_block_sound 1 (by decide) rawFrame01Block0589 rawFrame01Block0589_adjacent_checked
theorem rawFrame01Block0589_size_checked : (rawFrame01Block0589.size==256)=true := by decide +kernel
theorem rawFrame01Block0589_boundary_checked : decide (rawFrame01Block0588[rawFrame01Block0588.size-1]!.singletonWord < rawFrame01Block0589[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame01Block0589_checked

theorem rawFrame01Block0590_adjacent_checked : adjacentBlockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) (familyProgram 1) rawFrame01Block0590=true := by decide +kernel
theorem rawFrame01Block0590_checked : blockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) rawFrame01Block0590=true := adjacent_block_sound 1 (by decide) rawFrame01Block0590 rawFrame01Block0590_adjacent_checked
theorem rawFrame01Block0590_size_checked : (rawFrame01Block0590.size==256)=true := by decide +kernel
theorem rawFrame01Block0590_boundary_checked : decide (rawFrame01Block0589[rawFrame01Block0589.size-1]!.singletonWord < rawFrame01Block0590[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame01Block0590_checked

theorem rawFrame01Block0591_adjacent_checked : adjacentBlockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) (familyProgram 1) rawFrame01Block0591=true := by decide +kernel
theorem rawFrame01Block0591_checked : blockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) rawFrame01Block0591=true := adjacent_block_sound 1 (by decide) rawFrame01Block0591 rawFrame01Block0591_adjacent_checked
theorem rawFrame01Block0591_size_checked : (rawFrame01Block0591.size==256)=true := by decide +kernel
theorem rawFrame01Block0591_boundary_checked : decide (rawFrame01Block0590[rawFrame01Block0590.size-1]!.singletonWord < rawFrame01Block0591[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame01Block0591_checked

theorem rawFrame01Block0592_adjacent_checked : adjacentBlockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) (familyProgram 1) rawFrame01Block0592=true := by decide +kernel
theorem rawFrame01Block0592_checked : blockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) rawFrame01Block0592=true := adjacent_block_sound 1 (by decide) rawFrame01Block0592 rawFrame01Block0592_adjacent_checked
theorem rawFrame01Block0592_size_checked : (rawFrame01Block0592.size==256)=true := by decide +kernel
theorem rawFrame01Block0592_boundary_checked : decide (rawFrame01Block0591[rawFrame01Block0591.size-1]!.singletonWord < rawFrame01Block0592[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame01Block0592_checked

theorem rawFrame01Block0593_adjacent_checked : adjacentBlockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) (familyProgram 1) rawFrame01Block0593=true := by decide +kernel
theorem rawFrame01Block0593_checked : blockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) rawFrame01Block0593=true := adjacent_block_sound 1 (by decide) rawFrame01Block0593 rawFrame01Block0593_adjacent_checked
theorem rawFrame01Block0593_size_checked : (rawFrame01Block0593.size==256)=true := by decide +kernel
theorem rawFrame01Block0593_boundary_checked : decide (rawFrame01Block0592[rawFrame01Block0592.size-1]!.singletonWord < rawFrame01Block0593[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame01Block0593_checked

theorem rawFrame01Block0594_adjacent_checked : adjacentBlockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) (familyProgram 1) rawFrame01Block0594=true := by decide +kernel
theorem rawFrame01Block0594_checked : blockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) rawFrame01Block0594=true := adjacent_block_sound 1 (by decide) rawFrame01Block0594 rawFrame01Block0594_adjacent_checked
theorem rawFrame01Block0594_size_checked : (rawFrame01Block0594.size==256)=true := by decide +kernel
theorem rawFrame01Block0594_boundary_checked : decide (rawFrame01Block0593[rawFrame01Block0593.size-1]!.singletonWord < rawFrame01Block0594[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame01Block0594_checked

theorem rawFrame01Block0595_adjacent_checked : adjacentBlockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) (familyProgram 1) rawFrame01Block0595=true := by decide +kernel
theorem rawFrame01Block0595_checked : blockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) rawFrame01Block0595=true := adjacent_block_sound 1 (by decide) rawFrame01Block0595 rawFrame01Block0595_adjacent_checked
theorem rawFrame01Block0595_size_checked : (rawFrame01Block0595.size==256)=true := by decide +kernel
theorem rawFrame01Block0595_boundary_checked : decide (rawFrame01Block0594[rawFrame01Block0594.size-1]!.singletonWord < rawFrame01Block0595[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame01Block0595_checked

theorem rawFrame01Block0596_adjacent_checked : adjacentBlockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) (familyProgram 1) rawFrame01Block0596=true := by decide +kernel
theorem rawFrame01Block0596_checked : blockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) rawFrame01Block0596=true := adjacent_block_sound 1 (by decide) rawFrame01Block0596 rawFrame01Block0596_adjacent_checked
theorem rawFrame01Block0596_size_checked : (rawFrame01Block0596.size==256)=true := by decide +kernel
theorem rawFrame01Block0596_boundary_checked : decide (rawFrame01Block0595[rawFrame01Block0595.size-1]!.singletonWord < rawFrame01Block0596[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame01Block0596_checked

theorem rawFrame01Block0597_adjacent_checked : adjacentBlockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) (familyProgram 1) rawFrame01Block0597=true := by decide +kernel
theorem rawFrame01Block0597_checked : blockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) rawFrame01Block0597=true := adjacent_block_sound 1 (by decide) rawFrame01Block0597 rawFrame01Block0597_adjacent_checked
theorem rawFrame01Block0597_size_checked : (rawFrame01Block0597.size==256)=true := by decide +kernel
theorem rawFrame01Block0597_boundary_checked : decide (rawFrame01Block0596[rawFrame01Block0596.size-1]!.singletonWord < rawFrame01Block0597[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame01Block0597_checked

theorem rawFrame01Block0598_adjacent_checked : adjacentBlockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) (familyProgram 1) rawFrame01Block0598=true := by decide +kernel
theorem rawFrame01Block0598_checked : blockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) rawFrame01Block0598=true := adjacent_block_sound 1 (by decide) rawFrame01Block0598 rawFrame01Block0598_adjacent_checked
theorem rawFrame01Block0598_size_checked : (rawFrame01Block0598.size==256)=true := by decide +kernel
theorem rawFrame01Block0598_boundary_checked : decide (rawFrame01Block0597[rawFrame01Block0597.size-1]!.singletonWord < rawFrame01Block0598[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame01Block0598_checked

theorem rawFrame01Block0599_adjacent_checked : adjacentBlockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) (familyProgram 1) rawFrame01Block0599=true := by decide +kernel
theorem rawFrame01Block0599_checked : blockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) rawFrame01Block0599=true := adjacent_block_sound 1 (by decide) rawFrame01Block0599 rawFrame01Block0599_adjacent_checked
theorem rawFrame01Block0599_size_checked : (rawFrame01Block0599.size==256)=true := by decide +kernel
theorem rawFrame01Block0599_boundary_checked : decide (rawFrame01Block0598[rawFrame01Block0598.size-1]!.singletonWord < rawFrame01Block0599[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame01Block0599_checked

theorem rawFrame01Block0600_adjacent_checked : adjacentBlockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) (familyProgram 1) rawFrame01Block0600=true := by decide +kernel
theorem rawFrame01Block0600_checked : blockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) rawFrame01Block0600=true := adjacent_block_sound 1 (by decide) rawFrame01Block0600 rawFrame01Block0600_adjacent_checked
theorem rawFrame01Block0600_size_checked : (rawFrame01Block0600.size==256)=true := by decide +kernel
theorem rawFrame01Block0600_boundary_checked : decide (rawFrame01Block0599[rawFrame01Block0599.size-1]!.singletonWord < rawFrame01Block0600[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame01Block0600_checked

theorem rawFrame01Block0601_adjacent_checked : adjacentBlockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) (familyProgram 1) rawFrame01Block0601=true := by decide +kernel
theorem rawFrame01Block0601_checked : blockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) rawFrame01Block0601=true := adjacent_block_sound 1 (by decide) rawFrame01Block0601 rawFrame01Block0601_adjacent_checked
theorem rawFrame01Block0601_size_checked : (rawFrame01Block0601.size==256)=true := by decide +kernel
theorem rawFrame01Block0601_boundary_checked : decide (rawFrame01Block0600[rawFrame01Block0600.size-1]!.singletonWord < rawFrame01Block0601[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame01Block0601_checked

theorem rawFrame01Block0602_adjacent_checked : adjacentBlockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) (familyProgram 1) rawFrame01Block0602=true := by decide +kernel
theorem rawFrame01Block0602_checked : blockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) rawFrame01Block0602=true := adjacent_block_sound 1 (by decide) rawFrame01Block0602 rawFrame01Block0602_adjacent_checked
theorem rawFrame01Block0602_size_checked : (rawFrame01Block0602.size==256)=true := by decide +kernel
theorem rawFrame01Block0602_boundary_checked : decide (rawFrame01Block0601[rawFrame01Block0601.size-1]!.singletonWord < rawFrame01Block0602[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame01Block0602_checked

theorem rawFrame01Block0603_adjacent_checked : adjacentBlockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) (familyProgram 1) rawFrame01Block0603=true := by decide +kernel
theorem rawFrame01Block0603_checked : blockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) rawFrame01Block0603=true := adjacent_block_sound 1 (by decide) rawFrame01Block0603 rawFrame01Block0603_adjacent_checked
theorem rawFrame01Block0603_size_checked : (rawFrame01Block0603.size==256)=true := by decide +kernel
theorem rawFrame01Block0603_boundary_checked : decide (rawFrame01Block0602[rawFrame01Block0602.size-1]!.singletonWord < rawFrame01Block0603[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame01Block0603_checked

theorem rawFrame01Block0604_adjacent_checked : adjacentBlockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) (familyProgram 1) rawFrame01Block0604=true := by decide +kernel
theorem rawFrame01Block0604_checked : blockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) rawFrame01Block0604=true := adjacent_block_sound 1 (by decide) rawFrame01Block0604 rawFrame01Block0604_adjacent_checked
theorem rawFrame01Block0604_size_checked : (rawFrame01Block0604.size==256)=true := by decide +kernel
theorem rawFrame01Block0604_boundary_checked : decide (rawFrame01Block0603[rawFrame01Block0603.size-1]!.singletonWord < rawFrame01Block0604[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame01Block0604_checked

theorem rawFrame01Block0605_adjacent_checked : adjacentBlockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) (familyProgram 1) rawFrame01Block0605=true := by decide +kernel
theorem rawFrame01Block0605_checked : blockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) rawFrame01Block0605=true := adjacent_block_sound 1 (by decide) rawFrame01Block0605 rawFrame01Block0605_adjacent_checked
theorem rawFrame01Block0605_size_checked : (rawFrame01Block0605.size==256)=true := by decide +kernel
theorem rawFrame01Block0605_boundary_checked : decide (rawFrame01Block0604[rawFrame01Block0604.size-1]!.singletonWord < rawFrame01Block0605[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame01Block0605_checked

theorem rawFrame01Block0606_adjacent_checked : adjacentBlockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) (familyProgram 1) rawFrame01Block0606=true := by decide +kernel
theorem rawFrame01Block0606_checked : blockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) rawFrame01Block0606=true := adjacent_block_sound 1 (by decide) rawFrame01Block0606 rawFrame01Block0606_adjacent_checked
theorem rawFrame01Block0606_size_checked : (rawFrame01Block0606.size==256)=true := by decide +kernel
theorem rawFrame01Block0606_boundary_checked : decide (rawFrame01Block0605[rawFrame01Block0605.size-1]!.singletonWord < rawFrame01Block0606[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame01Block0606_checked

theorem rawFrame01Block0607_adjacent_checked : adjacentBlockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) (familyProgram 1) rawFrame01Block0607=true := by decide +kernel
theorem rawFrame01Block0607_checked : blockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) rawFrame01Block0607=true := adjacent_block_sound 1 (by decide) rawFrame01Block0607 rawFrame01Block0607_adjacent_checked
theorem rawFrame01Block0607_size_checked : (rawFrame01Block0607.size==256)=true := by decide +kernel
theorem rawFrame01Block0607_boundary_checked : decide (rawFrame01Block0606[rawFrame01Block0606.size-1]!.singletonWord < rawFrame01Block0607[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame01Block0607_checked

end TanukiP62.RawSyndromeCover.CertificateData
