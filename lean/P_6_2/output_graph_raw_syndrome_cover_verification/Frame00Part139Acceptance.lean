import P_6_2.output_graph_raw_syndrome_cover_verification.Frame00Part139
import P_6_2.output_graph_raw_syndrome_cover_verification.Frames
import P_6_2.output_graph_raw_syndrome_cover_verification.NormalizedTargets
import P_6_2.output_graph_raw_syndrome_cover_verification.Checks
import P_6_2.output_graph_raw_syndrome_cover_verification.AdjacentListEvaluation
import P_6_2.output_graph_raw_syndrome_cover_verification.Frame00Part138
namespace TanukiP62.RawSyndromeCover.CertificateData
open CoordinateSwapEvaluation
set_option maxHeartbeats 0
set_option maxRecDepth 100000

theorem rawFrame00Block4448_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block4448=true := by decide +kernel
theorem rawFrame00Block4448_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block4448=true := adjacent_block_sound 0 (by decide) rawFrame00Block4448 rawFrame00Block4448_adjacent_checked
theorem rawFrame00Block4448_size_checked : (rawFrame00Block4448.size==256)=true := by decide +kernel
theorem rawFrame00Block4448_boundary_checked : decide (rawFrame00Block4447[rawFrame00Block4447.size-1]!.singletonWord < rawFrame00Block4448[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block4448_checked

theorem rawFrame00Block4449_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block4449=true := by decide +kernel
theorem rawFrame00Block4449_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block4449=true := adjacent_block_sound 0 (by decide) rawFrame00Block4449 rawFrame00Block4449_adjacent_checked
theorem rawFrame00Block4449_size_checked : (rawFrame00Block4449.size==256)=true := by decide +kernel
theorem rawFrame00Block4449_boundary_checked : decide (rawFrame00Block4448[rawFrame00Block4448.size-1]!.singletonWord < rawFrame00Block4449[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block4449_checked

theorem rawFrame00Block4450_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block4450=true := by decide +kernel
theorem rawFrame00Block4450_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block4450=true := adjacent_block_sound 0 (by decide) rawFrame00Block4450 rawFrame00Block4450_adjacent_checked
theorem rawFrame00Block4450_size_checked : (rawFrame00Block4450.size==256)=true := by decide +kernel
theorem rawFrame00Block4450_boundary_checked : decide (rawFrame00Block4449[rawFrame00Block4449.size-1]!.singletonWord < rawFrame00Block4450[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block4450_checked

theorem rawFrame00Block4451_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block4451=true := by decide +kernel
theorem rawFrame00Block4451_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block4451=true := adjacent_block_sound 0 (by decide) rawFrame00Block4451 rawFrame00Block4451_adjacent_checked
theorem rawFrame00Block4451_size_checked : (rawFrame00Block4451.size==256)=true := by decide +kernel
theorem rawFrame00Block4451_boundary_checked : decide (rawFrame00Block4450[rawFrame00Block4450.size-1]!.singletonWord < rawFrame00Block4451[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block4451_checked

theorem rawFrame00Block4452_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block4452=true := by decide +kernel
theorem rawFrame00Block4452_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block4452=true := adjacent_block_sound 0 (by decide) rawFrame00Block4452 rawFrame00Block4452_adjacent_checked
theorem rawFrame00Block4452_size_checked : (rawFrame00Block4452.size==256)=true := by decide +kernel
theorem rawFrame00Block4452_boundary_checked : decide (rawFrame00Block4451[rawFrame00Block4451.size-1]!.singletonWord < rawFrame00Block4452[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block4452_checked

theorem rawFrame00Block4453_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block4453=true := by decide +kernel
theorem rawFrame00Block4453_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block4453=true := adjacent_block_sound 0 (by decide) rawFrame00Block4453 rawFrame00Block4453_adjacent_checked
theorem rawFrame00Block4453_size_checked : (rawFrame00Block4453.size==256)=true := by decide +kernel
theorem rawFrame00Block4453_boundary_checked : decide (rawFrame00Block4452[rawFrame00Block4452.size-1]!.singletonWord < rawFrame00Block4453[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block4453_checked

theorem rawFrame00Block4454_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block4454=true := by decide +kernel
theorem rawFrame00Block4454_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block4454=true := adjacent_block_sound 0 (by decide) rawFrame00Block4454 rawFrame00Block4454_adjacent_checked
theorem rawFrame00Block4454_size_checked : (rawFrame00Block4454.size==256)=true := by decide +kernel
theorem rawFrame00Block4454_boundary_checked : decide (rawFrame00Block4453[rawFrame00Block4453.size-1]!.singletonWord < rawFrame00Block4454[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block4454_checked

theorem rawFrame00Block4455_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block4455=true := by decide +kernel
theorem rawFrame00Block4455_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block4455=true := adjacent_block_sound 0 (by decide) rawFrame00Block4455 rawFrame00Block4455_adjacent_checked
theorem rawFrame00Block4455_size_checked : (rawFrame00Block4455.size==256)=true := by decide +kernel
theorem rawFrame00Block4455_boundary_checked : decide (rawFrame00Block4454[rawFrame00Block4454.size-1]!.singletonWord < rawFrame00Block4455[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block4455_checked

theorem rawFrame00Block4456_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block4456=true := by decide +kernel
theorem rawFrame00Block4456_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block4456=true := adjacent_block_sound 0 (by decide) rawFrame00Block4456 rawFrame00Block4456_adjacent_checked
theorem rawFrame00Block4456_size_checked : (rawFrame00Block4456.size==256)=true := by decide +kernel
theorem rawFrame00Block4456_boundary_checked : decide (rawFrame00Block4455[rawFrame00Block4455.size-1]!.singletonWord < rawFrame00Block4456[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block4456_checked

theorem rawFrame00Block4457_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block4457=true := by decide +kernel
theorem rawFrame00Block4457_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block4457=true := adjacent_block_sound 0 (by decide) rawFrame00Block4457 rawFrame00Block4457_adjacent_checked
theorem rawFrame00Block4457_size_checked : (rawFrame00Block4457.size==256)=true := by decide +kernel
theorem rawFrame00Block4457_boundary_checked : decide (rawFrame00Block4456[rawFrame00Block4456.size-1]!.singletonWord < rawFrame00Block4457[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block4457_checked

theorem rawFrame00Block4458_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block4458=true := by decide +kernel
theorem rawFrame00Block4458_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block4458=true := adjacent_block_sound 0 (by decide) rawFrame00Block4458 rawFrame00Block4458_adjacent_checked
theorem rawFrame00Block4458_size_checked : (rawFrame00Block4458.size==256)=true := by decide +kernel
theorem rawFrame00Block4458_boundary_checked : decide (rawFrame00Block4457[rawFrame00Block4457.size-1]!.singletonWord < rawFrame00Block4458[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block4458_checked

theorem rawFrame00Block4459_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block4459=true := by decide +kernel
theorem rawFrame00Block4459_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block4459=true := adjacent_block_sound 0 (by decide) rawFrame00Block4459 rawFrame00Block4459_adjacent_checked
theorem rawFrame00Block4459_size_checked : (rawFrame00Block4459.size==256)=true := by decide +kernel
theorem rawFrame00Block4459_boundary_checked : decide (rawFrame00Block4458[rawFrame00Block4458.size-1]!.singletonWord < rawFrame00Block4459[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block4459_checked

theorem rawFrame00Block4460_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block4460=true := by decide +kernel
theorem rawFrame00Block4460_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block4460=true := adjacent_block_sound 0 (by decide) rawFrame00Block4460 rawFrame00Block4460_adjacent_checked
theorem rawFrame00Block4460_size_checked : (rawFrame00Block4460.size==256)=true := by decide +kernel
theorem rawFrame00Block4460_boundary_checked : decide (rawFrame00Block4459[rawFrame00Block4459.size-1]!.singletonWord < rawFrame00Block4460[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block4460_checked

theorem rawFrame00Block4461_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block4461=true := by decide +kernel
theorem rawFrame00Block4461_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block4461=true := adjacent_block_sound 0 (by decide) rawFrame00Block4461 rawFrame00Block4461_adjacent_checked
theorem rawFrame00Block4461_size_checked : (rawFrame00Block4461.size==256)=true := by decide +kernel
theorem rawFrame00Block4461_boundary_checked : decide (rawFrame00Block4460[rawFrame00Block4460.size-1]!.singletonWord < rawFrame00Block4461[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block4461_checked

theorem rawFrame00Block4462_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block4462=true := by decide +kernel
theorem rawFrame00Block4462_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block4462=true := adjacent_block_sound 0 (by decide) rawFrame00Block4462 rawFrame00Block4462_adjacent_checked
theorem rawFrame00Block4462_size_checked : (rawFrame00Block4462.size==256)=true := by decide +kernel
theorem rawFrame00Block4462_boundary_checked : decide (rawFrame00Block4461[rawFrame00Block4461.size-1]!.singletonWord < rawFrame00Block4462[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block4462_checked

theorem rawFrame00Block4463_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block4463=true := by decide +kernel
theorem rawFrame00Block4463_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block4463=true := adjacent_block_sound 0 (by decide) rawFrame00Block4463 rawFrame00Block4463_adjacent_checked
theorem rawFrame00Block4463_size_checked : (rawFrame00Block4463.size==256)=true := by decide +kernel
theorem rawFrame00Block4463_boundary_checked : decide (rawFrame00Block4462[rawFrame00Block4462.size-1]!.singletonWord < rawFrame00Block4463[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block4463_checked

theorem rawFrame00Block4464_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block4464=true := by decide +kernel
theorem rawFrame00Block4464_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block4464=true := adjacent_block_sound 0 (by decide) rawFrame00Block4464 rawFrame00Block4464_adjacent_checked
theorem rawFrame00Block4464_size_checked : (rawFrame00Block4464.size==256)=true := by decide +kernel
theorem rawFrame00Block4464_boundary_checked : decide (rawFrame00Block4463[rawFrame00Block4463.size-1]!.singletonWord < rawFrame00Block4464[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block4464_checked

theorem rawFrame00Block4465_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block4465=true := by decide +kernel
theorem rawFrame00Block4465_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block4465=true := adjacent_block_sound 0 (by decide) rawFrame00Block4465 rawFrame00Block4465_adjacent_checked
theorem rawFrame00Block4465_size_checked : (rawFrame00Block4465.size==256)=true := by decide +kernel
theorem rawFrame00Block4465_boundary_checked : decide (rawFrame00Block4464[rawFrame00Block4464.size-1]!.singletonWord < rawFrame00Block4465[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block4465_checked

theorem rawFrame00Block4466_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block4466=true := by decide +kernel
theorem rawFrame00Block4466_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block4466=true := adjacent_block_sound 0 (by decide) rawFrame00Block4466 rawFrame00Block4466_adjacent_checked
theorem rawFrame00Block4466_size_checked : (rawFrame00Block4466.size==256)=true := by decide +kernel
theorem rawFrame00Block4466_boundary_checked : decide (rawFrame00Block4465[rawFrame00Block4465.size-1]!.singletonWord < rawFrame00Block4466[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block4466_checked

theorem rawFrame00Block4467_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block4467=true := by decide +kernel
theorem rawFrame00Block4467_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block4467=true := adjacent_block_sound 0 (by decide) rawFrame00Block4467 rawFrame00Block4467_adjacent_checked
theorem rawFrame00Block4467_size_checked : (rawFrame00Block4467.size==256)=true := by decide +kernel
theorem rawFrame00Block4467_boundary_checked : decide (rawFrame00Block4466[rawFrame00Block4466.size-1]!.singletonWord < rawFrame00Block4467[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block4467_checked

theorem rawFrame00Block4468_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block4468=true := by decide +kernel
theorem rawFrame00Block4468_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block4468=true := adjacent_block_sound 0 (by decide) rawFrame00Block4468 rawFrame00Block4468_adjacent_checked
theorem rawFrame00Block4468_size_checked : (rawFrame00Block4468.size==256)=true := by decide +kernel
theorem rawFrame00Block4468_boundary_checked : decide (rawFrame00Block4467[rawFrame00Block4467.size-1]!.singletonWord < rawFrame00Block4468[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block4468_checked

theorem rawFrame00Block4469_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block4469=true := by decide +kernel
theorem rawFrame00Block4469_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block4469=true := adjacent_block_sound 0 (by decide) rawFrame00Block4469 rawFrame00Block4469_adjacent_checked
theorem rawFrame00Block4469_size_checked : (rawFrame00Block4469.size==256)=true := by decide +kernel
theorem rawFrame00Block4469_boundary_checked : decide (rawFrame00Block4468[rawFrame00Block4468.size-1]!.singletonWord < rawFrame00Block4469[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block4469_checked

theorem rawFrame00Block4470_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block4470=true := by decide +kernel
theorem rawFrame00Block4470_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block4470=true := adjacent_block_sound 0 (by decide) rawFrame00Block4470 rawFrame00Block4470_adjacent_checked
theorem rawFrame00Block4470_size_checked : (rawFrame00Block4470.size==256)=true := by decide +kernel
theorem rawFrame00Block4470_boundary_checked : decide (rawFrame00Block4469[rawFrame00Block4469.size-1]!.singletonWord < rawFrame00Block4470[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block4470_checked

theorem rawFrame00Block4471_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block4471=true := by decide +kernel
theorem rawFrame00Block4471_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block4471=true := adjacent_block_sound 0 (by decide) rawFrame00Block4471 rawFrame00Block4471_adjacent_checked
theorem rawFrame00Block4471_size_checked : (rawFrame00Block4471.size==256)=true := by decide +kernel
theorem rawFrame00Block4471_boundary_checked : decide (rawFrame00Block4470[rawFrame00Block4470.size-1]!.singletonWord < rawFrame00Block4471[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block4471_checked

theorem rawFrame00Block4472_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block4472=true := by decide +kernel
theorem rawFrame00Block4472_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block4472=true := adjacent_block_sound 0 (by decide) rawFrame00Block4472 rawFrame00Block4472_adjacent_checked
theorem rawFrame00Block4472_size_checked : (rawFrame00Block4472.size==256)=true := by decide +kernel
theorem rawFrame00Block4472_boundary_checked : decide (rawFrame00Block4471[rawFrame00Block4471.size-1]!.singletonWord < rawFrame00Block4472[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block4472_checked

theorem rawFrame00Block4473_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block4473=true := by decide +kernel
theorem rawFrame00Block4473_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block4473=true := adjacent_block_sound 0 (by decide) rawFrame00Block4473 rawFrame00Block4473_adjacent_checked
theorem rawFrame00Block4473_size_checked : (rawFrame00Block4473.size==256)=true := by decide +kernel
theorem rawFrame00Block4473_boundary_checked : decide (rawFrame00Block4472[rawFrame00Block4472.size-1]!.singletonWord < rawFrame00Block4473[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block4473_checked

theorem rawFrame00Block4474_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block4474=true := by decide +kernel
theorem rawFrame00Block4474_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block4474=true := adjacent_block_sound 0 (by decide) rawFrame00Block4474 rawFrame00Block4474_adjacent_checked
theorem rawFrame00Block4474_size_checked : (rawFrame00Block4474.size==256)=true := by decide +kernel
theorem rawFrame00Block4474_boundary_checked : decide (rawFrame00Block4473[rawFrame00Block4473.size-1]!.singletonWord < rawFrame00Block4474[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block4474_checked

theorem rawFrame00Block4475_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block4475=true := by decide +kernel
theorem rawFrame00Block4475_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block4475=true := adjacent_block_sound 0 (by decide) rawFrame00Block4475 rawFrame00Block4475_adjacent_checked
theorem rawFrame00Block4475_size_checked : (rawFrame00Block4475.size==256)=true := by decide +kernel
theorem rawFrame00Block4475_boundary_checked : decide (rawFrame00Block4474[rawFrame00Block4474.size-1]!.singletonWord < rawFrame00Block4475[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block4475_checked

theorem rawFrame00Block4476_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block4476=true := by decide +kernel
theorem rawFrame00Block4476_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block4476=true := adjacent_block_sound 0 (by decide) rawFrame00Block4476 rawFrame00Block4476_adjacent_checked
theorem rawFrame00Block4476_size_checked : (rawFrame00Block4476.size==256)=true := by decide +kernel
theorem rawFrame00Block4476_boundary_checked : decide (rawFrame00Block4475[rawFrame00Block4475.size-1]!.singletonWord < rawFrame00Block4476[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block4476_checked

theorem rawFrame00Block4477_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block4477=true := by decide +kernel
theorem rawFrame00Block4477_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block4477=true := adjacent_block_sound 0 (by decide) rawFrame00Block4477 rawFrame00Block4477_adjacent_checked
theorem rawFrame00Block4477_size_checked : (rawFrame00Block4477.size==256)=true := by decide +kernel
theorem rawFrame00Block4477_boundary_checked : decide (rawFrame00Block4476[rawFrame00Block4476.size-1]!.singletonWord < rawFrame00Block4477[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block4477_checked

theorem rawFrame00Block4478_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block4478=true := by decide +kernel
theorem rawFrame00Block4478_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block4478=true := adjacent_block_sound 0 (by decide) rawFrame00Block4478 rawFrame00Block4478_adjacent_checked
theorem rawFrame00Block4478_size_checked : (rawFrame00Block4478.size==256)=true := by decide +kernel
theorem rawFrame00Block4478_boundary_checked : decide (rawFrame00Block4477[rawFrame00Block4477.size-1]!.singletonWord < rawFrame00Block4478[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block4478_checked

theorem rawFrame00Block4479_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block4479=true := by decide +kernel
theorem rawFrame00Block4479_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block4479=true := adjacent_block_sound 0 (by decide) rawFrame00Block4479 rawFrame00Block4479_adjacent_checked
theorem rawFrame00Block4479_size_checked : (rawFrame00Block4479.size==256)=true := by decide +kernel
theorem rawFrame00Block4479_boundary_checked : decide (rawFrame00Block4478[rawFrame00Block4478.size-1]!.singletonWord < rawFrame00Block4479[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block4479_checked

end TanukiP62.RawSyndromeCover.CertificateData
