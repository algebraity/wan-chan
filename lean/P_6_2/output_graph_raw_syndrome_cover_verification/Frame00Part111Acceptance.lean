import P_6_2.output_graph_raw_syndrome_cover_verification.Frame00Part111
import P_6_2.output_graph_raw_syndrome_cover_verification.Frames
import P_6_2.output_graph_raw_syndrome_cover_verification.NormalizedTargets
import P_6_2.output_graph_raw_syndrome_cover_verification.Checks
import P_6_2.output_graph_raw_syndrome_cover_verification.AdjacentListEvaluation
import P_6_2.output_graph_raw_syndrome_cover_verification.Frame00Part110
namespace TanukiP62.RawSyndromeCover.CertificateData
open CoordinateSwapEvaluation
set_option maxHeartbeats 0
set_option maxRecDepth 100000

theorem rawFrame00Block3552_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block3552=true := by decide +kernel
theorem rawFrame00Block3552_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block3552=true := adjacent_block_sound 0 (by decide) rawFrame00Block3552 rawFrame00Block3552_adjacent_checked
theorem rawFrame00Block3552_size_checked : (rawFrame00Block3552.size==256)=true := by decide +kernel
theorem rawFrame00Block3552_boundary_checked : decide (rawFrame00Block3551[rawFrame00Block3551.size-1]!.singletonWord < rawFrame00Block3552[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block3552_checked

theorem rawFrame00Block3553_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block3553=true := by decide +kernel
theorem rawFrame00Block3553_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block3553=true := adjacent_block_sound 0 (by decide) rawFrame00Block3553 rawFrame00Block3553_adjacent_checked
theorem rawFrame00Block3553_size_checked : (rawFrame00Block3553.size==256)=true := by decide +kernel
theorem rawFrame00Block3553_boundary_checked : decide (rawFrame00Block3552[rawFrame00Block3552.size-1]!.singletonWord < rawFrame00Block3553[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block3553_checked

theorem rawFrame00Block3554_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block3554=true := by decide +kernel
theorem rawFrame00Block3554_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block3554=true := adjacent_block_sound 0 (by decide) rawFrame00Block3554 rawFrame00Block3554_adjacent_checked
theorem rawFrame00Block3554_size_checked : (rawFrame00Block3554.size==256)=true := by decide +kernel
theorem rawFrame00Block3554_boundary_checked : decide (rawFrame00Block3553[rawFrame00Block3553.size-1]!.singletonWord < rawFrame00Block3554[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block3554_checked

theorem rawFrame00Block3555_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block3555=true := by decide +kernel
theorem rawFrame00Block3555_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block3555=true := adjacent_block_sound 0 (by decide) rawFrame00Block3555 rawFrame00Block3555_adjacent_checked
theorem rawFrame00Block3555_size_checked : (rawFrame00Block3555.size==256)=true := by decide +kernel
theorem rawFrame00Block3555_boundary_checked : decide (rawFrame00Block3554[rawFrame00Block3554.size-1]!.singletonWord < rawFrame00Block3555[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block3555_checked

theorem rawFrame00Block3556_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block3556=true := by decide +kernel
theorem rawFrame00Block3556_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block3556=true := adjacent_block_sound 0 (by decide) rawFrame00Block3556 rawFrame00Block3556_adjacent_checked
theorem rawFrame00Block3556_size_checked : (rawFrame00Block3556.size==256)=true := by decide +kernel
theorem rawFrame00Block3556_boundary_checked : decide (rawFrame00Block3555[rawFrame00Block3555.size-1]!.singletonWord < rawFrame00Block3556[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block3556_checked

theorem rawFrame00Block3557_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block3557=true := by decide +kernel
theorem rawFrame00Block3557_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block3557=true := adjacent_block_sound 0 (by decide) rawFrame00Block3557 rawFrame00Block3557_adjacent_checked
theorem rawFrame00Block3557_size_checked : (rawFrame00Block3557.size==256)=true := by decide +kernel
theorem rawFrame00Block3557_boundary_checked : decide (rawFrame00Block3556[rawFrame00Block3556.size-1]!.singletonWord < rawFrame00Block3557[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block3557_checked

theorem rawFrame00Block3558_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block3558=true := by decide +kernel
theorem rawFrame00Block3558_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block3558=true := adjacent_block_sound 0 (by decide) rawFrame00Block3558 rawFrame00Block3558_adjacent_checked
theorem rawFrame00Block3558_size_checked : (rawFrame00Block3558.size==256)=true := by decide +kernel
theorem rawFrame00Block3558_boundary_checked : decide (rawFrame00Block3557[rawFrame00Block3557.size-1]!.singletonWord < rawFrame00Block3558[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block3558_checked

theorem rawFrame00Block3559_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block3559=true := by decide +kernel
theorem rawFrame00Block3559_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block3559=true := adjacent_block_sound 0 (by decide) rawFrame00Block3559 rawFrame00Block3559_adjacent_checked
theorem rawFrame00Block3559_size_checked : (rawFrame00Block3559.size==256)=true := by decide +kernel
theorem rawFrame00Block3559_boundary_checked : decide (rawFrame00Block3558[rawFrame00Block3558.size-1]!.singletonWord < rawFrame00Block3559[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block3559_checked

theorem rawFrame00Block3560_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block3560=true := by decide +kernel
theorem rawFrame00Block3560_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block3560=true := adjacent_block_sound 0 (by decide) rawFrame00Block3560 rawFrame00Block3560_adjacent_checked
theorem rawFrame00Block3560_size_checked : (rawFrame00Block3560.size==256)=true := by decide +kernel
theorem rawFrame00Block3560_boundary_checked : decide (rawFrame00Block3559[rawFrame00Block3559.size-1]!.singletonWord < rawFrame00Block3560[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block3560_checked

theorem rawFrame00Block3561_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block3561=true := by decide +kernel
theorem rawFrame00Block3561_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block3561=true := adjacent_block_sound 0 (by decide) rawFrame00Block3561 rawFrame00Block3561_adjacent_checked
theorem rawFrame00Block3561_size_checked : (rawFrame00Block3561.size==256)=true := by decide +kernel
theorem rawFrame00Block3561_boundary_checked : decide (rawFrame00Block3560[rawFrame00Block3560.size-1]!.singletonWord < rawFrame00Block3561[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block3561_checked

theorem rawFrame00Block3562_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block3562=true := by decide +kernel
theorem rawFrame00Block3562_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block3562=true := adjacent_block_sound 0 (by decide) rawFrame00Block3562 rawFrame00Block3562_adjacent_checked
theorem rawFrame00Block3562_size_checked : (rawFrame00Block3562.size==256)=true := by decide +kernel
theorem rawFrame00Block3562_boundary_checked : decide (rawFrame00Block3561[rawFrame00Block3561.size-1]!.singletonWord < rawFrame00Block3562[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block3562_checked

theorem rawFrame00Block3563_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block3563=true := by decide +kernel
theorem rawFrame00Block3563_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block3563=true := adjacent_block_sound 0 (by decide) rawFrame00Block3563 rawFrame00Block3563_adjacent_checked
theorem rawFrame00Block3563_size_checked : (rawFrame00Block3563.size==256)=true := by decide +kernel
theorem rawFrame00Block3563_boundary_checked : decide (rawFrame00Block3562[rawFrame00Block3562.size-1]!.singletonWord < rawFrame00Block3563[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block3563_checked

theorem rawFrame00Block3564_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block3564=true := by decide +kernel
theorem rawFrame00Block3564_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block3564=true := adjacent_block_sound 0 (by decide) rawFrame00Block3564 rawFrame00Block3564_adjacent_checked
theorem rawFrame00Block3564_size_checked : (rawFrame00Block3564.size==256)=true := by decide +kernel
theorem rawFrame00Block3564_boundary_checked : decide (rawFrame00Block3563[rawFrame00Block3563.size-1]!.singletonWord < rawFrame00Block3564[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block3564_checked

theorem rawFrame00Block3565_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block3565=true := by decide +kernel
theorem rawFrame00Block3565_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block3565=true := adjacent_block_sound 0 (by decide) rawFrame00Block3565 rawFrame00Block3565_adjacent_checked
theorem rawFrame00Block3565_size_checked : (rawFrame00Block3565.size==256)=true := by decide +kernel
theorem rawFrame00Block3565_boundary_checked : decide (rawFrame00Block3564[rawFrame00Block3564.size-1]!.singletonWord < rawFrame00Block3565[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block3565_checked

theorem rawFrame00Block3566_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block3566=true := by decide +kernel
theorem rawFrame00Block3566_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block3566=true := adjacent_block_sound 0 (by decide) rawFrame00Block3566 rawFrame00Block3566_adjacent_checked
theorem rawFrame00Block3566_size_checked : (rawFrame00Block3566.size==256)=true := by decide +kernel
theorem rawFrame00Block3566_boundary_checked : decide (rawFrame00Block3565[rawFrame00Block3565.size-1]!.singletonWord < rawFrame00Block3566[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block3566_checked

theorem rawFrame00Block3567_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block3567=true := by decide +kernel
theorem rawFrame00Block3567_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block3567=true := adjacent_block_sound 0 (by decide) rawFrame00Block3567 rawFrame00Block3567_adjacent_checked
theorem rawFrame00Block3567_size_checked : (rawFrame00Block3567.size==256)=true := by decide +kernel
theorem rawFrame00Block3567_boundary_checked : decide (rawFrame00Block3566[rawFrame00Block3566.size-1]!.singletonWord < rawFrame00Block3567[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block3567_checked

theorem rawFrame00Block3568_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block3568=true := by decide +kernel
theorem rawFrame00Block3568_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block3568=true := adjacent_block_sound 0 (by decide) rawFrame00Block3568 rawFrame00Block3568_adjacent_checked
theorem rawFrame00Block3568_size_checked : (rawFrame00Block3568.size==256)=true := by decide +kernel
theorem rawFrame00Block3568_boundary_checked : decide (rawFrame00Block3567[rawFrame00Block3567.size-1]!.singletonWord < rawFrame00Block3568[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block3568_checked

theorem rawFrame00Block3569_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block3569=true := by decide +kernel
theorem rawFrame00Block3569_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block3569=true := adjacent_block_sound 0 (by decide) rawFrame00Block3569 rawFrame00Block3569_adjacent_checked
theorem rawFrame00Block3569_size_checked : (rawFrame00Block3569.size==256)=true := by decide +kernel
theorem rawFrame00Block3569_boundary_checked : decide (rawFrame00Block3568[rawFrame00Block3568.size-1]!.singletonWord < rawFrame00Block3569[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block3569_checked

theorem rawFrame00Block3570_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block3570=true := by decide +kernel
theorem rawFrame00Block3570_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block3570=true := adjacent_block_sound 0 (by decide) rawFrame00Block3570 rawFrame00Block3570_adjacent_checked
theorem rawFrame00Block3570_size_checked : (rawFrame00Block3570.size==256)=true := by decide +kernel
theorem rawFrame00Block3570_boundary_checked : decide (rawFrame00Block3569[rawFrame00Block3569.size-1]!.singletonWord < rawFrame00Block3570[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block3570_checked

theorem rawFrame00Block3571_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block3571=true := by decide +kernel
theorem rawFrame00Block3571_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block3571=true := adjacent_block_sound 0 (by decide) rawFrame00Block3571 rawFrame00Block3571_adjacent_checked
theorem rawFrame00Block3571_size_checked : (rawFrame00Block3571.size==256)=true := by decide +kernel
theorem rawFrame00Block3571_boundary_checked : decide (rawFrame00Block3570[rawFrame00Block3570.size-1]!.singletonWord < rawFrame00Block3571[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block3571_checked

theorem rawFrame00Block3572_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block3572=true := by decide +kernel
theorem rawFrame00Block3572_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block3572=true := adjacent_block_sound 0 (by decide) rawFrame00Block3572 rawFrame00Block3572_adjacent_checked
theorem rawFrame00Block3572_size_checked : (rawFrame00Block3572.size==256)=true := by decide +kernel
theorem rawFrame00Block3572_boundary_checked : decide (rawFrame00Block3571[rawFrame00Block3571.size-1]!.singletonWord < rawFrame00Block3572[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block3572_checked

theorem rawFrame00Block3573_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block3573=true := by decide +kernel
theorem rawFrame00Block3573_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block3573=true := adjacent_block_sound 0 (by decide) rawFrame00Block3573 rawFrame00Block3573_adjacent_checked
theorem rawFrame00Block3573_size_checked : (rawFrame00Block3573.size==256)=true := by decide +kernel
theorem rawFrame00Block3573_boundary_checked : decide (rawFrame00Block3572[rawFrame00Block3572.size-1]!.singletonWord < rawFrame00Block3573[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block3573_checked

theorem rawFrame00Block3574_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block3574=true := by decide +kernel
theorem rawFrame00Block3574_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block3574=true := adjacent_block_sound 0 (by decide) rawFrame00Block3574 rawFrame00Block3574_adjacent_checked
theorem rawFrame00Block3574_size_checked : (rawFrame00Block3574.size==256)=true := by decide +kernel
theorem rawFrame00Block3574_boundary_checked : decide (rawFrame00Block3573[rawFrame00Block3573.size-1]!.singletonWord < rawFrame00Block3574[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block3574_checked

theorem rawFrame00Block3575_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block3575=true := by decide +kernel
theorem rawFrame00Block3575_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block3575=true := adjacent_block_sound 0 (by decide) rawFrame00Block3575 rawFrame00Block3575_adjacent_checked
theorem rawFrame00Block3575_size_checked : (rawFrame00Block3575.size==256)=true := by decide +kernel
theorem rawFrame00Block3575_boundary_checked : decide (rawFrame00Block3574[rawFrame00Block3574.size-1]!.singletonWord < rawFrame00Block3575[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block3575_checked

theorem rawFrame00Block3576_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block3576=true := by decide +kernel
theorem rawFrame00Block3576_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block3576=true := adjacent_block_sound 0 (by decide) rawFrame00Block3576 rawFrame00Block3576_adjacent_checked
theorem rawFrame00Block3576_size_checked : (rawFrame00Block3576.size==256)=true := by decide +kernel
theorem rawFrame00Block3576_boundary_checked : decide (rawFrame00Block3575[rawFrame00Block3575.size-1]!.singletonWord < rawFrame00Block3576[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block3576_checked

theorem rawFrame00Block3577_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block3577=true := by decide +kernel
theorem rawFrame00Block3577_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block3577=true := adjacent_block_sound 0 (by decide) rawFrame00Block3577 rawFrame00Block3577_adjacent_checked
theorem rawFrame00Block3577_size_checked : (rawFrame00Block3577.size==256)=true := by decide +kernel
theorem rawFrame00Block3577_boundary_checked : decide (rawFrame00Block3576[rawFrame00Block3576.size-1]!.singletonWord < rawFrame00Block3577[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block3577_checked

theorem rawFrame00Block3578_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block3578=true := by decide +kernel
theorem rawFrame00Block3578_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block3578=true := adjacent_block_sound 0 (by decide) rawFrame00Block3578 rawFrame00Block3578_adjacent_checked
theorem rawFrame00Block3578_size_checked : (rawFrame00Block3578.size==256)=true := by decide +kernel
theorem rawFrame00Block3578_boundary_checked : decide (rawFrame00Block3577[rawFrame00Block3577.size-1]!.singletonWord < rawFrame00Block3578[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block3578_checked

theorem rawFrame00Block3579_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block3579=true := by decide +kernel
theorem rawFrame00Block3579_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block3579=true := adjacent_block_sound 0 (by decide) rawFrame00Block3579 rawFrame00Block3579_adjacent_checked
theorem rawFrame00Block3579_size_checked : (rawFrame00Block3579.size==256)=true := by decide +kernel
theorem rawFrame00Block3579_boundary_checked : decide (rawFrame00Block3578[rawFrame00Block3578.size-1]!.singletonWord < rawFrame00Block3579[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block3579_checked

theorem rawFrame00Block3580_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block3580=true := by decide +kernel
theorem rawFrame00Block3580_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block3580=true := adjacent_block_sound 0 (by decide) rawFrame00Block3580 rawFrame00Block3580_adjacent_checked
theorem rawFrame00Block3580_size_checked : (rawFrame00Block3580.size==256)=true := by decide +kernel
theorem rawFrame00Block3580_boundary_checked : decide (rawFrame00Block3579[rawFrame00Block3579.size-1]!.singletonWord < rawFrame00Block3580[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block3580_checked

theorem rawFrame00Block3581_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block3581=true := by decide +kernel
theorem rawFrame00Block3581_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block3581=true := adjacent_block_sound 0 (by decide) rawFrame00Block3581 rawFrame00Block3581_adjacent_checked
theorem rawFrame00Block3581_size_checked : (rawFrame00Block3581.size==256)=true := by decide +kernel
theorem rawFrame00Block3581_boundary_checked : decide (rawFrame00Block3580[rawFrame00Block3580.size-1]!.singletonWord < rawFrame00Block3581[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block3581_checked

theorem rawFrame00Block3582_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block3582=true := by decide +kernel
theorem rawFrame00Block3582_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block3582=true := adjacent_block_sound 0 (by decide) rawFrame00Block3582 rawFrame00Block3582_adjacent_checked
theorem rawFrame00Block3582_size_checked : (rawFrame00Block3582.size==256)=true := by decide +kernel
theorem rawFrame00Block3582_boundary_checked : decide (rawFrame00Block3581[rawFrame00Block3581.size-1]!.singletonWord < rawFrame00Block3582[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block3582_checked

theorem rawFrame00Block3583_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block3583=true := by decide +kernel
theorem rawFrame00Block3583_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block3583=true := adjacent_block_sound 0 (by decide) rawFrame00Block3583 rawFrame00Block3583_adjacent_checked
theorem rawFrame00Block3583_size_checked : (rawFrame00Block3583.size==256)=true := by decide +kernel
theorem rawFrame00Block3583_boundary_checked : decide (rawFrame00Block3582[rawFrame00Block3582.size-1]!.singletonWord < rawFrame00Block3583[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block3583_checked

end TanukiP62.RawSyndromeCover.CertificateData
