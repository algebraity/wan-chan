import P_6_2.output_graph_raw_syndrome_cover_verification.Frame00Part140
import P_6_2.output_graph_raw_syndrome_cover_verification.Frames
import P_6_2.output_graph_raw_syndrome_cover_verification.NormalizedTargets
import P_6_2.output_graph_raw_syndrome_cover_verification.Checks
import P_6_2.output_graph_raw_syndrome_cover_verification.AdjacentListEvaluation
import P_6_2.output_graph_raw_syndrome_cover_verification.Frame00Part139
namespace TanukiP62.RawSyndromeCover.CertificateData
open CoordinateSwapEvaluation
set_option maxHeartbeats 0
set_option maxRecDepth 100000

theorem rawFrame00Block4480_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block4480=true := by decide +kernel
theorem rawFrame00Block4480_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block4480=true := adjacent_block_sound 0 (by decide) rawFrame00Block4480 rawFrame00Block4480_adjacent_checked
theorem rawFrame00Block4480_size_checked : (rawFrame00Block4480.size==256)=true := by decide +kernel
theorem rawFrame00Block4480_boundary_checked : decide (rawFrame00Block4479[rawFrame00Block4479.size-1]!.singletonWord < rawFrame00Block4480[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block4480_checked

theorem rawFrame00Block4481_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block4481=true := by decide +kernel
theorem rawFrame00Block4481_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block4481=true := adjacent_block_sound 0 (by decide) rawFrame00Block4481 rawFrame00Block4481_adjacent_checked
theorem rawFrame00Block4481_size_checked : (rawFrame00Block4481.size==256)=true := by decide +kernel
theorem rawFrame00Block4481_boundary_checked : decide (rawFrame00Block4480[rawFrame00Block4480.size-1]!.singletonWord < rawFrame00Block4481[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block4481_checked

theorem rawFrame00Block4482_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block4482=true := by decide +kernel
theorem rawFrame00Block4482_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block4482=true := adjacent_block_sound 0 (by decide) rawFrame00Block4482 rawFrame00Block4482_adjacent_checked
theorem rawFrame00Block4482_size_checked : (rawFrame00Block4482.size==256)=true := by decide +kernel
theorem rawFrame00Block4482_boundary_checked : decide (rawFrame00Block4481[rawFrame00Block4481.size-1]!.singletonWord < rawFrame00Block4482[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block4482_checked

theorem rawFrame00Block4483_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block4483=true := by decide +kernel
theorem rawFrame00Block4483_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block4483=true := adjacent_block_sound 0 (by decide) rawFrame00Block4483 rawFrame00Block4483_adjacent_checked
theorem rawFrame00Block4483_size_checked : (rawFrame00Block4483.size==256)=true := by decide +kernel
theorem rawFrame00Block4483_boundary_checked : decide (rawFrame00Block4482[rawFrame00Block4482.size-1]!.singletonWord < rawFrame00Block4483[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block4483_checked

theorem rawFrame00Block4484_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block4484=true := by decide +kernel
theorem rawFrame00Block4484_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block4484=true := adjacent_block_sound 0 (by decide) rawFrame00Block4484 rawFrame00Block4484_adjacent_checked
theorem rawFrame00Block4484_size_checked : (rawFrame00Block4484.size==256)=true := by decide +kernel
theorem rawFrame00Block4484_boundary_checked : decide (rawFrame00Block4483[rawFrame00Block4483.size-1]!.singletonWord < rawFrame00Block4484[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block4484_checked

theorem rawFrame00Block4485_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block4485=true := by decide +kernel
theorem rawFrame00Block4485_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block4485=true := adjacent_block_sound 0 (by decide) rawFrame00Block4485 rawFrame00Block4485_adjacent_checked
theorem rawFrame00Block4485_size_checked : (rawFrame00Block4485.size==256)=true := by decide +kernel
theorem rawFrame00Block4485_boundary_checked : decide (rawFrame00Block4484[rawFrame00Block4484.size-1]!.singletonWord < rawFrame00Block4485[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block4485_checked

theorem rawFrame00Block4486_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block4486=true := by decide +kernel
theorem rawFrame00Block4486_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block4486=true := adjacent_block_sound 0 (by decide) rawFrame00Block4486 rawFrame00Block4486_adjacent_checked
theorem rawFrame00Block4486_size_checked : (rawFrame00Block4486.size==256)=true := by decide +kernel
theorem rawFrame00Block4486_boundary_checked : decide (rawFrame00Block4485[rawFrame00Block4485.size-1]!.singletonWord < rawFrame00Block4486[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block4486_checked

theorem rawFrame00Block4487_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block4487=true := by decide +kernel
theorem rawFrame00Block4487_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block4487=true := adjacent_block_sound 0 (by decide) rawFrame00Block4487 rawFrame00Block4487_adjacent_checked
theorem rawFrame00Block4487_size_checked : (rawFrame00Block4487.size==256)=true := by decide +kernel
theorem rawFrame00Block4487_boundary_checked : decide (rawFrame00Block4486[rawFrame00Block4486.size-1]!.singletonWord < rawFrame00Block4487[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block4487_checked

theorem rawFrame00Block4488_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block4488=true := by decide +kernel
theorem rawFrame00Block4488_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block4488=true := adjacent_block_sound 0 (by decide) rawFrame00Block4488 rawFrame00Block4488_adjacent_checked
theorem rawFrame00Block4488_size_checked : (rawFrame00Block4488.size==256)=true := by decide +kernel
theorem rawFrame00Block4488_boundary_checked : decide (rawFrame00Block4487[rawFrame00Block4487.size-1]!.singletonWord < rawFrame00Block4488[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block4488_checked

theorem rawFrame00Block4489_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block4489=true := by decide +kernel
theorem rawFrame00Block4489_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block4489=true := adjacent_block_sound 0 (by decide) rawFrame00Block4489 rawFrame00Block4489_adjacent_checked
theorem rawFrame00Block4489_size_checked : (rawFrame00Block4489.size==256)=true := by decide +kernel
theorem rawFrame00Block4489_boundary_checked : decide (rawFrame00Block4488[rawFrame00Block4488.size-1]!.singletonWord < rawFrame00Block4489[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block4489_checked

theorem rawFrame00Block4490_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block4490=true := by decide +kernel
theorem rawFrame00Block4490_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block4490=true := adjacent_block_sound 0 (by decide) rawFrame00Block4490 rawFrame00Block4490_adjacent_checked
theorem rawFrame00Block4490_size_checked : (rawFrame00Block4490.size==256)=true := by decide +kernel
theorem rawFrame00Block4490_boundary_checked : decide (rawFrame00Block4489[rawFrame00Block4489.size-1]!.singletonWord < rawFrame00Block4490[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block4490_checked

theorem rawFrame00Block4491_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block4491=true := by decide +kernel
theorem rawFrame00Block4491_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block4491=true := adjacent_block_sound 0 (by decide) rawFrame00Block4491 rawFrame00Block4491_adjacent_checked
theorem rawFrame00Block4491_size_checked : (rawFrame00Block4491.size==256)=true := by decide +kernel
theorem rawFrame00Block4491_boundary_checked : decide (rawFrame00Block4490[rawFrame00Block4490.size-1]!.singletonWord < rawFrame00Block4491[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block4491_checked

theorem rawFrame00Block4492_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block4492=true := by decide +kernel
theorem rawFrame00Block4492_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block4492=true := adjacent_block_sound 0 (by decide) rawFrame00Block4492 rawFrame00Block4492_adjacent_checked
theorem rawFrame00Block4492_size_checked : (rawFrame00Block4492.size==256)=true := by decide +kernel
theorem rawFrame00Block4492_boundary_checked : decide (rawFrame00Block4491[rawFrame00Block4491.size-1]!.singletonWord < rawFrame00Block4492[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block4492_checked

theorem rawFrame00Block4493_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block4493=true := by decide +kernel
theorem rawFrame00Block4493_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block4493=true := adjacent_block_sound 0 (by decide) rawFrame00Block4493 rawFrame00Block4493_adjacent_checked
theorem rawFrame00Block4493_size_checked : (rawFrame00Block4493.size==256)=true := by decide +kernel
theorem rawFrame00Block4493_boundary_checked : decide (rawFrame00Block4492[rawFrame00Block4492.size-1]!.singletonWord < rawFrame00Block4493[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block4493_checked

theorem rawFrame00Block4494_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block4494=true := by decide +kernel
theorem rawFrame00Block4494_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block4494=true := adjacent_block_sound 0 (by decide) rawFrame00Block4494 rawFrame00Block4494_adjacent_checked
theorem rawFrame00Block4494_size_checked : (rawFrame00Block4494.size==256)=true := by decide +kernel
theorem rawFrame00Block4494_boundary_checked : decide (rawFrame00Block4493[rawFrame00Block4493.size-1]!.singletonWord < rawFrame00Block4494[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block4494_checked

theorem rawFrame00Block4495_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block4495=true := by decide +kernel
theorem rawFrame00Block4495_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block4495=true := adjacent_block_sound 0 (by decide) rawFrame00Block4495 rawFrame00Block4495_adjacent_checked
theorem rawFrame00Block4495_size_checked : (rawFrame00Block4495.size==256)=true := by decide +kernel
theorem rawFrame00Block4495_boundary_checked : decide (rawFrame00Block4494[rawFrame00Block4494.size-1]!.singletonWord < rawFrame00Block4495[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block4495_checked

theorem rawFrame00Block4496_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block4496=true := by decide +kernel
theorem rawFrame00Block4496_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block4496=true := adjacent_block_sound 0 (by decide) rawFrame00Block4496 rawFrame00Block4496_adjacent_checked
theorem rawFrame00Block4496_size_checked : (rawFrame00Block4496.size==256)=true := by decide +kernel
theorem rawFrame00Block4496_boundary_checked : decide (rawFrame00Block4495[rawFrame00Block4495.size-1]!.singletonWord < rawFrame00Block4496[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block4496_checked

theorem rawFrame00Block4497_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block4497=true := by decide +kernel
theorem rawFrame00Block4497_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block4497=true := adjacent_block_sound 0 (by decide) rawFrame00Block4497 rawFrame00Block4497_adjacent_checked
theorem rawFrame00Block4497_size_checked : (rawFrame00Block4497.size==256)=true := by decide +kernel
theorem rawFrame00Block4497_boundary_checked : decide (rawFrame00Block4496[rawFrame00Block4496.size-1]!.singletonWord < rawFrame00Block4497[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block4497_checked

theorem rawFrame00Block4498_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block4498=true := by decide +kernel
theorem rawFrame00Block4498_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block4498=true := adjacent_block_sound 0 (by decide) rawFrame00Block4498 rawFrame00Block4498_adjacent_checked
theorem rawFrame00Block4498_size_checked : (rawFrame00Block4498.size==256)=true := by decide +kernel
theorem rawFrame00Block4498_boundary_checked : decide (rawFrame00Block4497[rawFrame00Block4497.size-1]!.singletonWord < rawFrame00Block4498[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block4498_checked

theorem rawFrame00Block4499_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block4499=true := by decide +kernel
theorem rawFrame00Block4499_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block4499=true := adjacent_block_sound 0 (by decide) rawFrame00Block4499 rawFrame00Block4499_adjacent_checked
theorem rawFrame00Block4499_size_checked : (rawFrame00Block4499.size==256)=true := by decide +kernel
theorem rawFrame00Block4499_boundary_checked : decide (rawFrame00Block4498[rawFrame00Block4498.size-1]!.singletonWord < rawFrame00Block4499[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block4499_checked

theorem rawFrame00Block4500_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block4500=true := by decide +kernel
theorem rawFrame00Block4500_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block4500=true := adjacent_block_sound 0 (by decide) rawFrame00Block4500 rawFrame00Block4500_adjacent_checked
theorem rawFrame00Block4500_size_checked : (rawFrame00Block4500.size==256)=true := by decide +kernel
theorem rawFrame00Block4500_boundary_checked : decide (rawFrame00Block4499[rawFrame00Block4499.size-1]!.singletonWord < rawFrame00Block4500[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block4500_checked

theorem rawFrame00Block4501_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block4501=true := by decide +kernel
theorem rawFrame00Block4501_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block4501=true := adjacent_block_sound 0 (by decide) rawFrame00Block4501 rawFrame00Block4501_adjacent_checked
theorem rawFrame00Block4501_size_checked : (rawFrame00Block4501.size==256)=true := by decide +kernel
theorem rawFrame00Block4501_boundary_checked : decide (rawFrame00Block4500[rawFrame00Block4500.size-1]!.singletonWord < rawFrame00Block4501[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block4501_checked

theorem rawFrame00Block4502_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block4502=true := by decide +kernel
theorem rawFrame00Block4502_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block4502=true := adjacent_block_sound 0 (by decide) rawFrame00Block4502 rawFrame00Block4502_adjacent_checked
theorem rawFrame00Block4502_size_checked : (rawFrame00Block4502.size==256)=true := by decide +kernel
theorem rawFrame00Block4502_boundary_checked : decide (rawFrame00Block4501[rawFrame00Block4501.size-1]!.singletonWord < rawFrame00Block4502[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block4502_checked

theorem rawFrame00Block4503_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block4503=true := by decide +kernel
theorem rawFrame00Block4503_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block4503=true := adjacent_block_sound 0 (by decide) rawFrame00Block4503 rawFrame00Block4503_adjacent_checked
theorem rawFrame00Block4503_size_checked : (rawFrame00Block4503.size==256)=true := by decide +kernel
theorem rawFrame00Block4503_boundary_checked : decide (rawFrame00Block4502[rawFrame00Block4502.size-1]!.singletonWord < rawFrame00Block4503[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block4503_checked

theorem rawFrame00Block4504_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block4504=true := by decide +kernel
theorem rawFrame00Block4504_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block4504=true := adjacent_block_sound 0 (by decide) rawFrame00Block4504 rawFrame00Block4504_adjacent_checked
theorem rawFrame00Block4504_size_checked : (rawFrame00Block4504.size==256)=true := by decide +kernel
theorem rawFrame00Block4504_boundary_checked : decide (rawFrame00Block4503[rawFrame00Block4503.size-1]!.singletonWord < rawFrame00Block4504[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block4504_checked

theorem rawFrame00Block4505_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block4505=true := by decide +kernel
theorem rawFrame00Block4505_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block4505=true := adjacent_block_sound 0 (by decide) rawFrame00Block4505 rawFrame00Block4505_adjacent_checked
theorem rawFrame00Block4505_size_checked : (rawFrame00Block4505.size==256)=true := by decide +kernel
theorem rawFrame00Block4505_boundary_checked : decide (rawFrame00Block4504[rawFrame00Block4504.size-1]!.singletonWord < rawFrame00Block4505[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block4505_checked

theorem rawFrame00Block4506_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block4506=true := by decide +kernel
theorem rawFrame00Block4506_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block4506=true := adjacent_block_sound 0 (by decide) rawFrame00Block4506 rawFrame00Block4506_adjacent_checked
theorem rawFrame00Block4506_size_checked : (rawFrame00Block4506.size==256)=true := by decide +kernel
theorem rawFrame00Block4506_boundary_checked : decide (rawFrame00Block4505[rawFrame00Block4505.size-1]!.singletonWord < rawFrame00Block4506[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block4506_checked

theorem rawFrame00Block4507_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block4507=true := by decide +kernel
theorem rawFrame00Block4507_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block4507=true := adjacent_block_sound 0 (by decide) rawFrame00Block4507 rawFrame00Block4507_adjacent_checked
theorem rawFrame00Block4507_size_checked : (rawFrame00Block4507.size==256)=true := by decide +kernel
theorem rawFrame00Block4507_boundary_checked : decide (rawFrame00Block4506[rawFrame00Block4506.size-1]!.singletonWord < rawFrame00Block4507[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block4507_checked

theorem rawFrame00Block4508_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block4508=true := by decide +kernel
theorem rawFrame00Block4508_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block4508=true := adjacent_block_sound 0 (by decide) rawFrame00Block4508 rawFrame00Block4508_adjacent_checked
theorem rawFrame00Block4508_size_checked : (rawFrame00Block4508.size==256)=true := by decide +kernel
theorem rawFrame00Block4508_boundary_checked : decide (rawFrame00Block4507[rawFrame00Block4507.size-1]!.singletonWord < rawFrame00Block4508[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block4508_checked

theorem rawFrame00Block4509_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block4509=true := by decide +kernel
theorem rawFrame00Block4509_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block4509=true := adjacent_block_sound 0 (by decide) rawFrame00Block4509 rawFrame00Block4509_adjacent_checked
theorem rawFrame00Block4509_size_checked : (rawFrame00Block4509.size==256)=true := by decide +kernel
theorem rawFrame00Block4509_boundary_checked : decide (rawFrame00Block4508[rawFrame00Block4508.size-1]!.singletonWord < rawFrame00Block4509[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block4509_checked

theorem rawFrame00Block4510_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block4510=true := by decide +kernel
theorem rawFrame00Block4510_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block4510=true := adjacent_block_sound 0 (by decide) rawFrame00Block4510 rawFrame00Block4510_adjacent_checked
theorem rawFrame00Block4510_size_checked : (rawFrame00Block4510.size==256)=true := by decide +kernel
theorem rawFrame00Block4510_boundary_checked : decide (rawFrame00Block4509[rawFrame00Block4509.size-1]!.singletonWord < rawFrame00Block4510[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block4510_checked

theorem rawFrame00Block4511_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block4511=true := by decide +kernel
theorem rawFrame00Block4511_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block4511=true := adjacent_block_sound 0 (by decide) rawFrame00Block4511 rawFrame00Block4511_adjacent_checked
theorem rawFrame00Block4511_size_checked : (rawFrame00Block4511.size==256)=true := by decide +kernel
theorem rawFrame00Block4511_boundary_checked : decide (rawFrame00Block4510[rawFrame00Block4510.size-1]!.singletonWord < rawFrame00Block4511[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block4511_checked

end TanukiP62.RawSyndromeCover.CertificateData
