import P_6_2.output_graph_raw_syndrome_cover_verification.Frame00Part142
import P_6_2.output_graph_raw_syndrome_cover_verification.Frames
import P_6_2.output_graph_raw_syndrome_cover_verification.NormalizedTargets
import P_6_2.output_graph_raw_syndrome_cover_verification.Checks
import P_6_2.output_graph_raw_syndrome_cover_verification.AdjacentListEvaluation
import P_6_2.output_graph_raw_syndrome_cover_verification.Frame00Part141
namespace TanukiP62.RawSyndromeCover.CertificateData
open CoordinateSwapEvaluation
set_option maxHeartbeats 0
set_option maxRecDepth 100000

theorem rawFrame00Block4544_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block4544=true := by decide +kernel
theorem rawFrame00Block4544_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block4544=true := adjacent_block_sound 0 (by decide) rawFrame00Block4544 rawFrame00Block4544_adjacent_checked
theorem rawFrame00Block4544_size_checked : (rawFrame00Block4544.size==256)=true := by decide +kernel
theorem rawFrame00Block4544_boundary_checked : decide (rawFrame00Block4543[rawFrame00Block4543.size-1]!.singletonWord < rawFrame00Block4544[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block4544_checked

theorem rawFrame00Block4545_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block4545=true := by decide +kernel
theorem rawFrame00Block4545_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block4545=true := adjacent_block_sound 0 (by decide) rawFrame00Block4545 rawFrame00Block4545_adjacent_checked
theorem rawFrame00Block4545_size_checked : (rawFrame00Block4545.size==256)=true := by decide +kernel
theorem rawFrame00Block4545_boundary_checked : decide (rawFrame00Block4544[rawFrame00Block4544.size-1]!.singletonWord < rawFrame00Block4545[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block4545_checked

theorem rawFrame00Block4546_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block4546=true := by decide +kernel
theorem rawFrame00Block4546_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block4546=true := adjacent_block_sound 0 (by decide) rawFrame00Block4546 rawFrame00Block4546_adjacent_checked
theorem rawFrame00Block4546_size_checked : (rawFrame00Block4546.size==256)=true := by decide +kernel
theorem rawFrame00Block4546_boundary_checked : decide (rawFrame00Block4545[rawFrame00Block4545.size-1]!.singletonWord < rawFrame00Block4546[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block4546_checked

theorem rawFrame00Block4547_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block4547=true := by decide +kernel
theorem rawFrame00Block4547_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block4547=true := adjacent_block_sound 0 (by decide) rawFrame00Block4547 rawFrame00Block4547_adjacent_checked
theorem rawFrame00Block4547_size_checked : (rawFrame00Block4547.size==256)=true := by decide +kernel
theorem rawFrame00Block4547_boundary_checked : decide (rawFrame00Block4546[rawFrame00Block4546.size-1]!.singletonWord < rawFrame00Block4547[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block4547_checked

theorem rawFrame00Block4548_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block4548=true := by decide +kernel
theorem rawFrame00Block4548_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block4548=true := adjacent_block_sound 0 (by decide) rawFrame00Block4548 rawFrame00Block4548_adjacent_checked
theorem rawFrame00Block4548_size_checked : (rawFrame00Block4548.size==256)=true := by decide +kernel
theorem rawFrame00Block4548_boundary_checked : decide (rawFrame00Block4547[rawFrame00Block4547.size-1]!.singletonWord < rawFrame00Block4548[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block4548_checked

theorem rawFrame00Block4549_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block4549=true := by decide +kernel
theorem rawFrame00Block4549_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block4549=true := adjacent_block_sound 0 (by decide) rawFrame00Block4549 rawFrame00Block4549_adjacent_checked
theorem rawFrame00Block4549_size_checked : (rawFrame00Block4549.size==256)=true := by decide +kernel
theorem rawFrame00Block4549_boundary_checked : decide (rawFrame00Block4548[rawFrame00Block4548.size-1]!.singletonWord < rawFrame00Block4549[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block4549_checked

theorem rawFrame00Block4550_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block4550=true := by decide +kernel
theorem rawFrame00Block4550_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block4550=true := adjacent_block_sound 0 (by decide) rawFrame00Block4550 rawFrame00Block4550_adjacent_checked
theorem rawFrame00Block4550_size_checked : (rawFrame00Block4550.size==256)=true := by decide +kernel
theorem rawFrame00Block4550_boundary_checked : decide (rawFrame00Block4549[rawFrame00Block4549.size-1]!.singletonWord < rawFrame00Block4550[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block4550_checked

theorem rawFrame00Block4551_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block4551=true := by decide +kernel
theorem rawFrame00Block4551_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block4551=true := adjacent_block_sound 0 (by decide) rawFrame00Block4551 rawFrame00Block4551_adjacent_checked
theorem rawFrame00Block4551_size_checked : (rawFrame00Block4551.size==256)=true := by decide +kernel
theorem rawFrame00Block4551_boundary_checked : decide (rawFrame00Block4550[rawFrame00Block4550.size-1]!.singletonWord < rawFrame00Block4551[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block4551_checked

theorem rawFrame00Block4552_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block4552=true := by decide +kernel
theorem rawFrame00Block4552_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block4552=true := adjacent_block_sound 0 (by decide) rawFrame00Block4552 rawFrame00Block4552_adjacent_checked
theorem rawFrame00Block4552_size_checked : (rawFrame00Block4552.size==256)=true := by decide +kernel
theorem rawFrame00Block4552_boundary_checked : decide (rawFrame00Block4551[rawFrame00Block4551.size-1]!.singletonWord < rawFrame00Block4552[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block4552_checked

theorem rawFrame00Block4553_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block4553=true := by decide +kernel
theorem rawFrame00Block4553_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block4553=true := adjacent_block_sound 0 (by decide) rawFrame00Block4553 rawFrame00Block4553_adjacent_checked
theorem rawFrame00Block4553_size_checked : (rawFrame00Block4553.size==256)=true := by decide +kernel
theorem rawFrame00Block4553_boundary_checked : decide (rawFrame00Block4552[rawFrame00Block4552.size-1]!.singletonWord < rawFrame00Block4553[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block4553_checked

theorem rawFrame00Block4554_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block4554=true := by decide +kernel
theorem rawFrame00Block4554_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block4554=true := adjacent_block_sound 0 (by decide) rawFrame00Block4554 rawFrame00Block4554_adjacent_checked
theorem rawFrame00Block4554_size_checked : (rawFrame00Block4554.size==256)=true := by decide +kernel
theorem rawFrame00Block4554_boundary_checked : decide (rawFrame00Block4553[rawFrame00Block4553.size-1]!.singletonWord < rawFrame00Block4554[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block4554_checked

theorem rawFrame00Block4555_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block4555=true := by decide +kernel
theorem rawFrame00Block4555_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block4555=true := adjacent_block_sound 0 (by decide) rawFrame00Block4555 rawFrame00Block4555_adjacent_checked
theorem rawFrame00Block4555_size_checked : (rawFrame00Block4555.size==256)=true := by decide +kernel
theorem rawFrame00Block4555_boundary_checked : decide (rawFrame00Block4554[rawFrame00Block4554.size-1]!.singletonWord < rawFrame00Block4555[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block4555_checked

theorem rawFrame00Block4556_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block4556=true := by decide +kernel
theorem rawFrame00Block4556_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block4556=true := adjacent_block_sound 0 (by decide) rawFrame00Block4556 rawFrame00Block4556_adjacent_checked
theorem rawFrame00Block4556_size_checked : (rawFrame00Block4556.size==256)=true := by decide +kernel
theorem rawFrame00Block4556_boundary_checked : decide (rawFrame00Block4555[rawFrame00Block4555.size-1]!.singletonWord < rawFrame00Block4556[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block4556_checked

theorem rawFrame00Block4557_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block4557=true := by decide +kernel
theorem rawFrame00Block4557_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block4557=true := adjacent_block_sound 0 (by decide) rawFrame00Block4557 rawFrame00Block4557_adjacent_checked
theorem rawFrame00Block4557_size_checked : (rawFrame00Block4557.size==256)=true := by decide +kernel
theorem rawFrame00Block4557_boundary_checked : decide (rawFrame00Block4556[rawFrame00Block4556.size-1]!.singletonWord < rawFrame00Block4557[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block4557_checked

theorem rawFrame00Block4558_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block4558=true := by decide +kernel
theorem rawFrame00Block4558_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block4558=true := adjacent_block_sound 0 (by decide) rawFrame00Block4558 rawFrame00Block4558_adjacent_checked
theorem rawFrame00Block4558_size_checked : (rawFrame00Block4558.size==256)=true := by decide +kernel
theorem rawFrame00Block4558_boundary_checked : decide (rawFrame00Block4557[rawFrame00Block4557.size-1]!.singletonWord < rawFrame00Block4558[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block4558_checked

theorem rawFrame00Block4559_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block4559=true := by decide +kernel
theorem rawFrame00Block4559_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block4559=true := adjacent_block_sound 0 (by decide) rawFrame00Block4559 rawFrame00Block4559_adjacent_checked
theorem rawFrame00Block4559_size_checked : (rawFrame00Block4559.size==256)=true := by decide +kernel
theorem rawFrame00Block4559_boundary_checked : decide (rawFrame00Block4558[rawFrame00Block4558.size-1]!.singletonWord < rawFrame00Block4559[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block4559_checked

theorem rawFrame00Block4560_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block4560=true := by decide +kernel
theorem rawFrame00Block4560_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block4560=true := adjacent_block_sound 0 (by decide) rawFrame00Block4560 rawFrame00Block4560_adjacent_checked
theorem rawFrame00Block4560_size_checked : (rawFrame00Block4560.size==256)=true := by decide +kernel
theorem rawFrame00Block4560_boundary_checked : decide (rawFrame00Block4559[rawFrame00Block4559.size-1]!.singletonWord < rawFrame00Block4560[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block4560_checked

theorem rawFrame00Block4561_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block4561=true := by decide +kernel
theorem rawFrame00Block4561_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block4561=true := adjacent_block_sound 0 (by decide) rawFrame00Block4561 rawFrame00Block4561_adjacent_checked
theorem rawFrame00Block4561_size_checked : (rawFrame00Block4561.size==256)=true := by decide +kernel
theorem rawFrame00Block4561_boundary_checked : decide (rawFrame00Block4560[rawFrame00Block4560.size-1]!.singletonWord < rawFrame00Block4561[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block4561_checked

theorem rawFrame00Block4562_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block4562=true := by decide +kernel
theorem rawFrame00Block4562_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block4562=true := adjacent_block_sound 0 (by decide) rawFrame00Block4562 rawFrame00Block4562_adjacent_checked
theorem rawFrame00Block4562_size_checked : (rawFrame00Block4562.size==256)=true := by decide +kernel
theorem rawFrame00Block4562_boundary_checked : decide (rawFrame00Block4561[rawFrame00Block4561.size-1]!.singletonWord < rawFrame00Block4562[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block4562_checked

theorem rawFrame00Block4563_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block4563=true := by decide +kernel
theorem rawFrame00Block4563_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block4563=true := adjacent_block_sound 0 (by decide) rawFrame00Block4563 rawFrame00Block4563_adjacent_checked
theorem rawFrame00Block4563_size_checked : (rawFrame00Block4563.size==256)=true := by decide +kernel
theorem rawFrame00Block4563_boundary_checked : decide (rawFrame00Block4562[rawFrame00Block4562.size-1]!.singletonWord < rawFrame00Block4563[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block4563_checked

theorem rawFrame00Block4564_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block4564=true := by decide +kernel
theorem rawFrame00Block4564_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block4564=true := adjacent_block_sound 0 (by decide) rawFrame00Block4564 rawFrame00Block4564_adjacent_checked
theorem rawFrame00Block4564_size_checked : (rawFrame00Block4564.size==256)=true := by decide +kernel
theorem rawFrame00Block4564_boundary_checked : decide (rawFrame00Block4563[rawFrame00Block4563.size-1]!.singletonWord < rawFrame00Block4564[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block4564_checked

theorem rawFrame00Block4565_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block4565=true := by decide +kernel
theorem rawFrame00Block4565_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block4565=true := adjacent_block_sound 0 (by decide) rawFrame00Block4565 rawFrame00Block4565_adjacent_checked
theorem rawFrame00Block4565_size_checked : (rawFrame00Block4565.size==256)=true := by decide +kernel
theorem rawFrame00Block4565_boundary_checked : decide (rawFrame00Block4564[rawFrame00Block4564.size-1]!.singletonWord < rawFrame00Block4565[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block4565_checked

theorem rawFrame00Block4566_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block4566=true := by decide +kernel
theorem rawFrame00Block4566_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block4566=true := adjacent_block_sound 0 (by decide) rawFrame00Block4566 rawFrame00Block4566_adjacent_checked
theorem rawFrame00Block4566_size_checked : (rawFrame00Block4566.size==256)=true := by decide +kernel
theorem rawFrame00Block4566_boundary_checked : decide (rawFrame00Block4565[rawFrame00Block4565.size-1]!.singletonWord < rawFrame00Block4566[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block4566_checked

theorem rawFrame00Block4567_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block4567=true := by decide +kernel
theorem rawFrame00Block4567_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block4567=true := adjacent_block_sound 0 (by decide) rawFrame00Block4567 rawFrame00Block4567_adjacent_checked
theorem rawFrame00Block4567_size_checked : (rawFrame00Block4567.size==256)=true := by decide +kernel
theorem rawFrame00Block4567_boundary_checked : decide (rawFrame00Block4566[rawFrame00Block4566.size-1]!.singletonWord < rawFrame00Block4567[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block4567_checked

theorem rawFrame00Block4568_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block4568=true := by decide +kernel
theorem rawFrame00Block4568_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block4568=true := adjacent_block_sound 0 (by decide) rawFrame00Block4568 rawFrame00Block4568_adjacent_checked
theorem rawFrame00Block4568_size_checked : (rawFrame00Block4568.size==256)=true := by decide +kernel
theorem rawFrame00Block4568_boundary_checked : decide (rawFrame00Block4567[rawFrame00Block4567.size-1]!.singletonWord < rawFrame00Block4568[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block4568_checked

theorem rawFrame00Block4569_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block4569=true := by decide +kernel
theorem rawFrame00Block4569_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block4569=true := adjacent_block_sound 0 (by decide) rawFrame00Block4569 rawFrame00Block4569_adjacent_checked
theorem rawFrame00Block4569_size_checked : (rawFrame00Block4569.size==256)=true := by decide +kernel
theorem rawFrame00Block4569_boundary_checked : decide (rawFrame00Block4568[rawFrame00Block4568.size-1]!.singletonWord < rawFrame00Block4569[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block4569_checked

theorem rawFrame00Block4570_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block4570=true := by decide +kernel
theorem rawFrame00Block4570_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block4570=true := adjacent_block_sound 0 (by decide) rawFrame00Block4570 rawFrame00Block4570_adjacent_checked
theorem rawFrame00Block4570_size_checked : (rawFrame00Block4570.size==256)=true := by decide +kernel
theorem rawFrame00Block4570_boundary_checked : decide (rawFrame00Block4569[rawFrame00Block4569.size-1]!.singletonWord < rawFrame00Block4570[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block4570_checked

theorem rawFrame00Block4571_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block4571=true := by decide +kernel
theorem rawFrame00Block4571_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block4571=true := adjacent_block_sound 0 (by decide) rawFrame00Block4571 rawFrame00Block4571_adjacent_checked
theorem rawFrame00Block4571_size_checked : (rawFrame00Block4571.size==256)=true := by decide +kernel
theorem rawFrame00Block4571_boundary_checked : decide (rawFrame00Block4570[rawFrame00Block4570.size-1]!.singletonWord < rawFrame00Block4571[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block4571_checked

theorem rawFrame00Block4572_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block4572=true := by decide +kernel
theorem rawFrame00Block4572_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block4572=true := adjacent_block_sound 0 (by decide) rawFrame00Block4572 rawFrame00Block4572_adjacent_checked
theorem rawFrame00Block4572_size_checked : (rawFrame00Block4572.size==256)=true := by decide +kernel
theorem rawFrame00Block4572_boundary_checked : decide (rawFrame00Block4571[rawFrame00Block4571.size-1]!.singletonWord < rawFrame00Block4572[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block4572_checked

theorem rawFrame00Block4573_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block4573=true := by decide +kernel
theorem rawFrame00Block4573_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block4573=true := adjacent_block_sound 0 (by decide) rawFrame00Block4573 rawFrame00Block4573_adjacent_checked
theorem rawFrame00Block4573_size_checked : (rawFrame00Block4573.size==256)=true := by decide +kernel
theorem rawFrame00Block4573_boundary_checked : decide (rawFrame00Block4572[rawFrame00Block4572.size-1]!.singletonWord < rawFrame00Block4573[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block4573_checked

theorem rawFrame00Block4574_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block4574=true := by decide +kernel
theorem rawFrame00Block4574_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block4574=true := adjacent_block_sound 0 (by decide) rawFrame00Block4574 rawFrame00Block4574_adjacent_checked
theorem rawFrame00Block4574_size_checked : (rawFrame00Block4574.size==256)=true := by decide +kernel
theorem rawFrame00Block4574_boundary_checked : decide (rawFrame00Block4573[rawFrame00Block4573.size-1]!.singletonWord < rawFrame00Block4574[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block4574_checked

theorem rawFrame00Block4575_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block4575=true := by decide +kernel
theorem rawFrame00Block4575_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block4575=true := adjacent_block_sound 0 (by decide) rawFrame00Block4575 rawFrame00Block4575_adjacent_checked
theorem rawFrame00Block4575_size_checked : (rawFrame00Block4575.size==256)=true := by decide +kernel
theorem rawFrame00Block4575_boundary_checked : decide (rawFrame00Block4574[rawFrame00Block4574.size-1]!.singletonWord < rawFrame00Block4575[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block4575_checked

end TanukiP62.RawSyndromeCover.CertificateData
