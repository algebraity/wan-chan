import P_6_2.output_graph_raw_syndrome_cover_verification.Frame00Part109
import P_6_2.output_graph_raw_syndrome_cover_verification.Frames
import P_6_2.output_graph_raw_syndrome_cover_verification.NormalizedTargets
import P_6_2.output_graph_raw_syndrome_cover_verification.Checks
import P_6_2.output_graph_raw_syndrome_cover_verification.AdjacentListEvaluation
import P_6_2.output_graph_raw_syndrome_cover_verification.Frame00Part108
namespace TanukiP62.RawSyndromeCover.CertificateData
open CoordinateSwapEvaluation
set_option maxHeartbeats 0
set_option maxRecDepth 100000

theorem rawFrame00Block3488_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block3488=true := by decide +kernel
theorem rawFrame00Block3488_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block3488=true := adjacent_block_sound 0 (by decide) rawFrame00Block3488 rawFrame00Block3488_adjacent_checked
theorem rawFrame00Block3488_size_checked : (rawFrame00Block3488.size==256)=true := by decide +kernel
theorem rawFrame00Block3488_boundary_checked : decide (rawFrame00Block3487[rawFrame00Block3487.size-1]!.singletonWord < rawFrame00Block3488[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block3488_checked

theorem rawFrame00Block3489_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block3489=true := by decide +kernel
theorem rawFrame00Block3489_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block3489=true := adjacent_block_sound 0 (by decide) rawFrame00Block3489 rawFrame00Block3489_adjacent_checked
theorem rawFrame00Block3489_size_checked : (rawFrame00Block3489.size==256)=true := by decide +kernel
theorem rawFrame00Block3489_boundary_checked : decide (rawFrame00Block3488[rawFrame00Block3488.size-1]!.singletonWord < rawFrame00Block3489[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block3489_checked

theorem rawFrame00Block3490_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block3490=true := by decide +kernel
theorem rawFrame00Block3490_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block3490=true := adjacent_block_sound 0 (by decide) rawFrame00Block3490 rawFrame00Block3490_adjacent_checked
theorem rawFrame00Block3490_size_checked : (rawFrame00Block3490.size==256)=true := by decide +kernel
theorem rawFrame00Block3490_boundary_checked : decide (rawFrame00Block3489[rawFrame00Block3489.size-1]!.singletonWord < rawFrame00Block3490[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block3490_checked

theorem rawFrame00Block3491_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block3491=true := by decide +kernel
theorem rawFrame00Block3491_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block3491=true := adjacent_block_sound 0 (by decide) rawFrame00Block3491 rawFrame00Block3491_adjacent_checked
theorem rawFrame00Block3491_size_checked : (rawFrame00Block3491.size==256)=true := by decide +kernel
theorem rawFrame00Block3491_boundary_checked : decide (rawFrame00Block3490[rawFrame00Block3490.size-1]!.singletonWord < rawFrame00Block3491[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block3491_checked

theorem rawFrame00Block3492_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block3492=true := by decide +kernel
theorem rawFrame00Block3492_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block3492=true := adjacent_block_sound 0 (by decide) rawFrame00Block3492 rawFrame00Block3492_adjacent_checked
theorem rawFrame00Block3492_size_checked : (rawFrame00Block3492.size==256)=true := by decide +kernel
theorem rawFrame00Block3492_boundary_checked : decide (rawFrame00Block3491[rawFrame00Block3491.size-1]!.singletonWord < rawFrame00Block3492[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block3492_checked

theorem rawFrame00Block3493_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block3493=true := by decide +kernel
theorem rawFrame00Block3493_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block3493=true := adjacent_block_sound 0 (by decide) rawFrame00Block3493 rawFrame00Block3493_adjacent_checked
theorem rawFrame00Block3493_size_checked : (rawFrame00Block3493.size==256)=true := by decide +kernel
theorem rawFrame00Block3493_boundary_checked : decide (rawFrame00Block3492[rawFrame00Block3492.size-1]!.singletonWord < rawFrame00Block3493[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block3493_checked

theorem rawFrame00Block3494_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block3494=true := by decide +kernel
theorem rawFrame00Block3494_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block3494=true := adjacent_block_sound 0 (by decide) rawFrame00Block3494 rawFrame00Block3494_adjacent_checked
theorem rawFrame00Block3494_size_checked : (rawFrame00Block3494.size==256)=true := by decide +kernel
theorem rawFrame00Block3494_boundary_checked : decide (rawFrame00Block3493[rawFrame00Block3493.size-1]!.singletonWord < rawFrame00Block3494[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block3494_checked

theorem rawFrame00Block3495_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block3495=true := by decide +kernel
theorem rawFrame00Block3495_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block3495=true := adjacent_block_sound 0 (by decide) rawFrame00Block3495 rawFrame00Block3495_adjacent_checked
theorem rawFrame00Block3495_size_checked : (rawFrame00Block3495.size==256)=true := by decide +kernel
theorem rawFrame00Block3495_boundary_checked : decide (rawFrame00Block3494[rawFrame00Block3494.size-1]!.singletonWord < rawFrame00Block3495[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block3495_checked

theorem rawFrame00Block3496_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block3496=true := by decide +kernel
theorem rawFrame00Block3496_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block3496=true := adjacent_block_sound 0 (by decide) rawFrame00Block3496 rawFrame00Block3496_adjacent_checked
theorem rawFrame00Block3496_size_checked : (rawFrame00Block3496.size==256)=true := by decide +kernel
theorem rawFrame00Block3496_boundary_checked : decide (rawFrame00Block3495[rawFrame00Block3495.size-1]!.singletonWord < rawFrame00Block3496[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block3496_checked

theorem rawFrame00Block3497_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block3497=true := by decide +kernel
theorem rawFrame00Block3497_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block3497=true := adjacent_block_sound 0 (by decide) rawFrame00Block3497 rawFrame00Block3497_adjacent_checked
theorem rawFrame00Block3497_size_checked : (rawFrame00Block3497.size==256)=true := by decide +kernel
theorem rawFrame00Block3497_boundary_checked : decide (rawFrame00Block3496[rawFrame00Block3496.size-1]!.singletonWord < rawFrame00Block3497[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block3497_checked

theorem rawFrame00Block3498_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block3498=true := by decide +kernel
theorem rawFrame00Block3498_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block3498=true := adjacent_block_sound 0 (by decide) rawFrame00Block3498 rawFrame00Block3498_adjacent_checked
theorem rawFrame00Block3498_size_checked : (rawFrame00Block3498.size==256)=true := by decide +kernel
theorem rawFrame00Block3498_boundary_checked : decide (rawFrame00Block3497[rawFrame00Block3497.size-1]!.singletonWord < rawFrame00Block3498[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block3498_checked

theorem rawFrame00Block3499_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block3499=true := by decide +kernel
theorem rawFrame00Block3499_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block3499=true := adjacent_block_sound 0 (by decide) rawFrame00Block3499 rawFrame00Block3499_adjacent_checked
theorem rawFrame00Block3499_size_checked : (rawFrame00Block3499.size==256)=true := by decide +kernel
theorem rawFrame00Block3499_boundary_checked : decide (rawFrame00Block3498[rawFrame00Block3498.size-1]!.singletonWord < rawFrame00Block3499[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block3499_checked

theorem rawFrame00Block3500_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block3500=true := by decide +kernel
theorem rawFrame00Block3500_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block3500=true := adjacent_block_sound 0 (by decide) rawFrame00Block3500 rawFrame00Block3500_adjacent_checked
theorem rawFrame00Block3500_size_checked : (rawFrame00Block3500.size==256)=true := by decide +kernel
theorem rawFrame00Block3500_boundary_checked : decide (rawFrame00Block3499[rawFrame00Block3499.size-1]!.singletonWord < rawFrame00Block3500[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block3500_checked

theorem rawFrame00Block3501_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block3501=true := by decide +kernel
theorem rawFrame00Block3501_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block3501=true := adjacent_block_sound 0 (by decide) rawFrame00Block3501 rawFrame00Block3501_adjacent_checked
theorem rawFrame00Block3501_size_checked : (rawFrame00Block3501.size==256)=true := by decide +kernel
theorem rawFrame00Block3501_boundary_checked : decide (rawFrame00Block3500[rawFrame00Block3500.size-1]!.singletonWord < rawFrame00Block3501[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block3501_checked

theorem rawFrame00Block3502_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block3502=true := by decide +kernel
theorem rawFrame00Block3502_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block3502=true := adjacent_block_sound 0 (by decide) rawFrame00Block3502 rawFrame00Block3502_adjacent_checked
theorem rawFrame00Block3502_size_checked : (rawFrame00Block3502.size==256)=true := by decide +kernel
theorem rawFrame00Block3502_boundary_checked : decide (rawFrame00Block3501[rawFrame00Block3501.size-1]!.singletonWord < rawFrame00Block3502[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block3502_checked

theorem rawFrame00Block3503_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block3503=true := by decide +kernel
theorem rawFrame00Block3503_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block3503=true := adjacent_block_sound 0 (by decide) rawFrame00Block3503 rawFrame00Block3503_adjacent_checked
theorem rawFrame00Block3503_size_checked : (rawFrame00Block3503.size==256)=true := by decide +kernel
theorem rawFrame00Block3503_boundary_checked : decide (rawFrame00Block3502[rawFrame00Block3502.size-1]!.singletonWord < rawFrame00Block3503[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block3503_checked

theorem rawFrame00Block3504_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block3504=true := by decide +kernel
theorem rawFrame00Block3504_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block3504=true := adjacent_block_sound 0 (by decide) rawFrame00Block3504 rawFrame00Block3504_adjacent_checked
theorem rawFrame00Block3504_size_checked : (rawFrame00Block3504.size==256)=true := by decide +kernel
theorem rawFrame00Block3504_boundary_checked : decide (rawFrame00Block3503[rawFrame00Block3503.size-1]!.singletonWord < rawFrame00Block3504[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block3504_checked

theorem rawFrame00Block3505_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block3505=true := by decide +kernel
theorem rawFrame00Block3505_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block3505=true := adjacent_block_sound 0 (by decide) rawFrame00Block3505 rawFrame00Block3505_adjacent_checked
theorem rawFrame00Block3505_size_checked : (rawFrame00Block3505.size==256)=true := by decide +kernel
theorem rawFrame00Block3505_boundary_checked : decide (rawFrame00Block3504[rawFrame00Block3504.size-1]!.singletonWord < rawFrame00Block3505[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block3505_checked

theorem rawFrame00Block3506_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block3506=true := by decide +kernel
theorem rawFrame00Block3506_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block3506=true := adjacent_block_sound 0 (by decide) rawFrame00Block3506 rawFrame00Block3506_adjacent_checked
theorem rawFrame00Block3506_size_checked : (rawFrame00Block3506.size==256)=true := by decide +kernel
theorem rawFrame00Block3506_boundary_checked : decide (rawFrame00Block3505[rawFrame00Block3505.size-1]!.singletonWord < rawFrame00Block3506[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block3506_checked

theorem rawFrame00Block3507_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block3507=true := by decide +kernel
theorem rawFrame00Block3507_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block3507=true := adjacent_block_sound 0 (by decide) rawFrame00Block3507 rawFrame00Block3507_adjacent_checked
theorem rawFrame00Block3507_size_checked : (rawFrame00Block3507.size==256)=true := by decide +kernel
theorem rawFrame00Block3507_boundary_checked : decide (rawFrame00Block3506[rawFrame00Block3506.size-1]!.singletonWord < rawFrame00Block3507[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block3507_checked

theorem rawFrame00Block3508_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block3508=true := by decide +kernel
theorem rawFrame00Block3508_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block3508=true := adjacent_block_sound 0 (by decide) rawFrame00Block3508 rawFrame00Block3508_adjacent_checked
theorem rawFrame00Block3508_size_checked : (rawFrame00Block3508.size==256)=true := by decide +kernel
theorem rawFrame00Block3508_boundary_checked : decide (rawFrame00Block3507[rawFrame00Block3507.size-1]!.singletonWord < rawFrame00Block3508[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block3508_checked

theorem rawFrame00Block3509_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block3509=true := by decide +kernel
theorem rawFrame00Block3509_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block3509=true := adjacent_block_sound 0 (by decide) rawFrame00Block3509 rawFrame00Block3509_adjacent_checked
theorem rawFrame00Block3509_size_checked : (rawFrame00Block3509.size==256)=true := by decide +kernel
theorem rawFrame00Block3509_boundary_checked : decide (rawFrame00Block3508[rawFrame00Block3508.size-1]!.singletonWord < rawFrame00Block3509[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block3509_checked

theorem rawFrame00Block3510_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block3510=true := by decide +kernel
theorem rawFrame00Block3510_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block3510=true := adjacent_block_sound 0 (by decide) rawFrame00Block3510 rawFrame00Block3510_adjacent_checked
theorem rawFrame00Block3510_size_checked : (rawFrame00Block3510.size==256)=true := by decide +kernel
theorem rawFrame00Block3510_boundary_checked : decide (rawFrame00Block3509[rawFrame00Block3509.size-1]!.singletonWord < rawFrame00Block3510[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block3510_checked

theorem rawFrame00Block3511_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block3511=true := by decide +kernel
theorem rawFrame00Block3511_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block3511=true := adjacent_block_sound 0 (by decide) rawFrame00Block3511 rawFrame00Block3511_adjacent_checked
theorem rawFrame00Block3511_size_checked : (rawFrame00Block3511.size==256)=true := by decide +kernel
theorem rawFrame00Block3511_boundary_checked : decide (rawFrame00Block3510[rawFrame00Block3510.size-1]!.singletonWord < rawFrame00Block3511[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block3511_checked

theorem rawFrame00Block3512_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block3512=true := by decide +kernel
theorem rawFrame00Block3512_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block3512=true := adjacent_block_sound 0 (by decide) rawFrame00Block3512 rawFrame00Block3512_adjacent_checked
theorem rawFrame00Block3512_size_checked : (rawFrame00Block3512.size==256)=true := by decide +kernel
theorem rawFrame00Block3512_boundary_checked : decide (rawFrame00Block3511[rawFrame00Block3511.size-1]!.singletonWord < rawFrame00Block3512[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block3512_checked

theorem rawFrame00Block3513_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block3513=true := by decide +kernel
theorem rawFrame00Block3513_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block3513=true := adjacent_block_sound 0 (by decide) rawFrame00Block3513 rawFrame00Block3513_adjacent_checked
theorem rawFrame00Block3513_size_checked : (rawFrame00Block3513.size==256)=true := by decide +kernel
theorem rawFrame00Block3513_boundary_checked : decide (rawFrame00Block3512[rawFrame00Block3512.size-1]!.singletonWord < rawFrame00Block3513[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block3513_checked

theorem rawFrame00Block3514_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block3514=true := by decide +kernel
theorem rawFrame00Block3514_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block3514=true := adjacent_block_sound 0 (by decide) rawFrame00Block3514 rawFrame00Block3514_adjacent_checked
theorem rawFrame00Block3514_size_checked : (rawFrame00Block3514.size==256)=true := by decide +kernel
theorem rawFrame00Block3514_boundary_checked : decide (rawFrame00Block3513[rawFrame00Block3513.size-1]!.singletonWord < rawFrame00Block3514[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block3514_checked

theorem rawFrame00Block3515_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block3515=true := by decide +kernel
theorem rawFrame00Block3515_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block3515=true := adjacent_block_sound 0 (by decide) rawFrame00Block3515 rawFrame00Block3515_adjacent_checked
theorem rawFrame00Block3515_size_checked : (rawFrame00Block3515.size==256)=true := by decide +kernel
theorem rawFrame00Block3515_boundary_checked : decide (rawFrame00Block3514[rawFrame00Block3514.size-1]!.singletonWord < rawFrame00Block3515[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block3515_checked

theorem rawFrame00Block3516_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block3516=true := by decide +kernel
theorem rawFrame00Block3516_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block3516=true := adjacent_block_sound 0 (by decide) rawFrame00Block3516 rawFrame00Block3516_adjacent_checked
theorem rawFrame00Block3516_size_checked : (rawFrame00Block3516.size==256)=true := by decide +kernel
theorem rawFrame00Block3516_boundary_checked : decide (rawFrame00Block3515[rawFrame00Block3515.size-1]!.singletonWord < rawFrame00Block3516[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block3516_checked

theorem rawFrame00Block3517_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block3517=true := by decide +kernel
theorem rawFrame00Block3517_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block3517=true := adjacent_block_sound 0 (by decide) rawFrame00Block3517 rawFrame00Block3517_adjacent_checked
theorem rawFrame00Block3517_size_checked : (rawFrame00Block3517.size==256)=true := by decide +kernel
theorem rawFrame00Block3517_boundary_checked : decide (rawFrame00Block3516[rawFrame00Block3516.size-1]!.singletonWord < rawFrame00Block3517[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block3517_checked

theorem rawFrame00Block3518_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block3518=true := by decide +kernel
theorem rawFrame00Block3518_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block3518=true := adjacent_block_sound 0 (by decide) rawFrame00Block3518 rawFrame00Block3518_adjacent_checked
theorem rawFrame00Block3518_size_checked : (rawFrame00Block3518.size==256)=true := by decide +kernel
theorem rawFrame00Block3518_boundary_checked : decide (rawFrame00Block3517[rawFrame00Block3517.size-1]!.singletonWord < rawFrame00Block3518[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block3518_checked

theorem rawFrame00Block3519_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block3519=true := by decide +kernel
theorem rawFrame00Block3519_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block3519=true := adjacent_block_sound 0 (by decide) rawFrame00Block3519 rawFrame00Block3519_adjacent_checked
theorem rawFrame00Block3519_size_checked : (rawFrame00Block3519.size==256)=true := by decide +kernel
theorem rawFrame00Block3519_boundary_checked : decide (rawFrame00Block3518[rawFrame00Block3518.size-1]!.singletonWord < rawFrame00Block3519[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block3519_checked

end TanukiP62.RawSyndromeCover.CertificateData
