import P_6_2.output_graph_raw_syndrome_cover_verification.Frame00Part108
import P_6_2.output_graph_raw_syndrome_cover_verification.Frames
import P_6_2.output_graph_raw_syndrome_cover_verification.NormalizedTargets
import P_6_2.output_graph_raw_syndrome_cover_verification.Checks
import P_6_2.output_graph_raw_syndrome_cover_verification.AdjacentListEvaluation
import P_6_2.output_graph_raw_syndrome_cover_verification.Frame00Part107
namespace TanukiP62.RawSyndromeCover.CertificateData
open CoordinateSwapEvaluation
set_option maxHeartbeats 0
set_option maxRecDepth 100000

theorem rawFrame00Block3456_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block3456=true := by decide +kernel
theorem rawFrame00Block3456_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block3456=true := adjacent_block_sound 0 (by decide) rawFrame00Block3456 rawFrame00Block3456_adjacent_checked
theorem rawFrame00Block3456_size_checked : (rawFrame00Block3456.size==256)=true := by decide +kernel
theorem rawFrame00Block3456_boundary_checked : decide (rawFrame00Block3455[rawFrame00Block3455.size-1]!.singletonWord < rawFrame00Block3456[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block3456_checked

theorem rawFrame00Block3457_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block3457=true := by decide +kernel
theorem rawFrame00Block3457_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block3457=true := adjacent_block_sound 0 (by decide) rawFrame00Block3457 rawFrame00Block3457_adjacent_checked
theorem rawFrame00Block3457_size_checked : (rawFrame00Block3457.size==256)=true := by decide +kernel
theorem rawFrame00Block3457_boundary_checked : decide (rawFrame00Block3456[rawFrame00Block3456.size-1]!.singletonWord < rawFrame00Block3457[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block3457_checked

theorem rawFrame00Block3458_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block3458=true := by decide +kernel
theorem rawFrame00Block3458_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block3458=true := adjacent_block_sound 0 (by decide) rawFrame00Block3458 rawFrame00Block3458_adjacent_checked
theorem rawFrame00Block3458_size_checked : (rawFrame00Block3458.size==256)=true := by decide +kernel
theorem rawFrame00Block3458_boundary_checked : decide (rawFrame00Block3457[rawFrame00Block3457.size-1]!.singletonWord < rawFrame00Block3458[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block3458_checked

theorem rawFrame00Block3459_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block3459=true := by decide +kernel
theorem rawFrame00Block3459_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block3459=true := adjacent_block_sound 0 (by decide) rawFrame00Block3459 rawFrame00Block3459_adjacent_checked
theorem rawFrame00Block3459_size_checked : (rawFrame00Block3459.size==256)=true := by decide +kernel
theorem rawFrame00Block3459_boundary_checked : decide (rawFrame00Block3458[rawFrame00Block3458.size-1]!.singletonWord < rawFrame00Block3459[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block3459_checked

theorem rawFrame00Block3460_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block3460=true := by decide +kernel
theorem rawFrame00Block3460_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block3460=true := adjacent_block_sound 0 (by decide) rawFrame00Block3460 rawFrame00Block3460_adjacent_checked
theorem rawFrame00Block3460_size_checked : (rawFrame00Block3460.size==256)=true := by decide +kernel
theorem rawFrame00Block3460_boundary_checked : decide (rawFrame00Block3459[rawFrame00Block3459.size-1]!.singletonWord < rawFrame00Block3460[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block3460_checked

theorem rawFrame00Block3461_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block3461=true := by decide +kernel
theorem rawFrame00Block3461_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block3461=true := adjacent_block_sound 0 (by decide) rawFrame00Block3461 rawFrame00Block3461_adjacent_checked
theorem rawFrame00Block3461_size_checked : (rawFrame00Block3461.size==256)=true := by decide +kernel
theorem rawFrame00Block3461_boundary_checked : decide (rawFrame00Block3460[rawFrame00Block3460.size-1]!.singletonWord < rawFrame00Block3461[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block3461_checked

theorem rawFrame00Block3462_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block3462=true := by decide +kernel
theorem rawFrame00Block3462_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block3462=true := adjacent_block_sound 0 (by decide) rawFrame00Block3462 rawFrame00Block3462_adjacent_checked
theorem rawFrame00Block3462_size_checked : (rawFrame00Block3462.size==256)=true := by decide +kernel
theorem rawFrame00Block3462_boundary_checked : decide (rawFrame00Block3461[rawFrame00Block3461.size-1]!.singletonWord < rawFrame00Block3462[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block3462_checked

theorem rawFrame00Block3463_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block3463=true := by decide +kernel
theorem rawFrame00Block3463_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block3463=true := adjacent_block_sound 0 (by decide) rawFrame00Block3463 rawFrame00Block3463_adjacent_checked
theorem rawFrame00Block3463_size_checked : (rawFrame00Block3463.size==256)=true := by decide +kernel
theorem rawFrame00Block3463_boundary_checked : decide (rawFrame00Block3462[rawFrame00Block3462.size-1]!.singletonWord < rawFrame00Block3463[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block3463_checked

theorem rawFrame00Block3464_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block3464=true := by decide +kernel
theorem rawFrame00Block3464_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block3464=true := adjacent_block_sound 0 (by decide) rawFrame00Block3464 rawFrame00Block3464_adjacent_checked
theorem rawFrame00Block3464_size_checked : (rawFrame00Block3464.size==256)=true := by decide +kernel
theorem rawFrame00Block3464_boundary_checked : decide (rawFrame00Block3463[rawFrame00Block3463.size-1]!.singletonWord < rawFrame00Block3464[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block3464_checked

theorem rawFrame00Block3465_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block3465=true := by decide +kernel
theorem rawFrame00Block3465_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block3465=true := adjacent_block_sound 0 (by decide) rawFrame00Block3465 rawFrame00Block3465_adjacent_checked
theorem rawFrame00Block3465_size_checked : (rawFrame00Block3465.size==256)=true := by decide +kernel
theorem rawFrame00Block3465_boundary_checked : decide (rawFrame00Block3464[rawFrame00Block3464.size-1]!.singletonWord < rawFrame00Block3465[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block3465_checked

theorem rawFrame00Block3466_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block3466=true := by decide +kernel
theorem rawFrame00Block3466_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block3466=true := adjacent_block_sound 0 (by decide) rawFrame00Block3466 rawFrame00Block3466_adjacent_checked
theorem rawFrame00Block3466_size_checked : (rawFrame00Block3466.size==256)=true := by decide +kernel
theorem rawFrame00Block3466_boundary_checked : decide (rawFrame00Block3465[rawFrame00Block3465.size-1]!.singletonWord < rawFrame00Block3466[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block3466_checked

theorem rawFrame00Block3467_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block3467=true := by decide +kernel
theorem rawFrame00Block3467_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block3467=true := adjacent_block_sound 0 (by decide) rawFrame00Block3467 rawFrame00Block3467_adjacent_checked
theorem rawFrame00Block3467_size_checked : (rawFrame00Block3467.size==256)=true := by decide +kernel
theorem rawFrame00Block3467_boundary_checked : decide (rawFrame00Block3466[rawFrame00Block3466.size-1]!.singletonWord < rawFrame00Block3467[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block3467_checked

theorem rawFrame00Block3468_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block3468=true := by decide +kernel
theorem rawFrame00Block3468_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block3468=true := adjacent_block_sound 0 (by decide) rawFrame00Block3468 rawFrame00Block3468_adjacent_checked
theorem rawFrame00Block3468_size_checked : (rawFrame00Block3468.size==256)=true := by decide +kernel
theorem rawFrame00Block3468_boundary_checked : decide (rawFrame00Block3467[rawFrame00Block3467.size-1]!.singletonWord < rawFrame00Block3468[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block3468_checked

theorem rawFrame00Block3469_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block3469=true := by decide +kernel
theorem rawFrame00Block3469_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block3469=true := adjacent_block_sound 0 (by decide) rawFrame00Block3469 rawFrame00Block3469_adjacent_checked
theorem rawFrame00Block3469_size_checked : (rawFrame00Block3469.size==256)=true := by decide +kernel
theorem rawFrame00Block3469_boundary_checked : decide (rawFrame00Block3468[rawFrame00Block3468.size-1]!.singletonWord < rawFrame00Block3469[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block3469_checked

theorem rawFrame00Block3470_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block3470=true := by decide +kernel
theorem rawFrame00Block3470_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block3470=true := adjacent_block_sound 0 (by decide) rawFrame00Block3470 rawFrame00Block3470_adjacent_checked
theorem rawFrame00Block3470_size_checked : (rawFrame00Block3470.size==256)=true := by decide +kernel
theorem rawFrame00Block3470_boundary_checked : decide (rawFrame00Block3469[rawFrame00Block3469.size-1]!.singletonWord < rawFrame00Block3470[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block3470_checked

theorem rawFrame00Block3471_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block3471=true := by decide +kernel
theorem rawFrame00Block3471_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block3471=true := adjacent_block_sound 0 (by decide) rawFrame00Block3471 rawFrame00Block3471_adjacent_checked
theorem rawFrame00Block3471_size_checked : (rawFrame00Block3471.size==256)=true := by decide +kernel
theorem rawFrame00Block3471_boundary_checked : decide (rawFrame00Block3470[rawFrame00Block3470.size-1]!.singletonWord < rawFrame00Block3471[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block3471_checked

theorem rawFrame00Block3472_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block3472=true := by decide +kernel
theorem rawFrame00Block3472_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block3472=true := adjacent_block_sound 0 (by decide) rawFrame00Block3472 rawFrame00Block3472_adjacent_checked
theorem rawFrame00Block3472_size_checked : (rawFrame00Block3472.size==256)=true := by decide +kernel
theorem rawFrame00Block3472_boundary_checked : decide (rawFrame00Block3471[rawFrame00Block3471.size-1]!.singletonWord < rawFrame00Block3472[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block3472_checked

theorem rawFrame00Block3473_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block3473=true := by decide +kernel
theorem rawFrame00Block3473_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block3473=true := adjacent_block_sound 0 (by decide) rawFrame00Block3473 rawFrame00Block3473_adjacent_checked
theorem rawFrame00Block3473_size_checked : (rawFrame00Block3473.size==256)=true := by decide +kernel
theorem rawFrame00Block3473_boundary_checked : decide (rawFrame00Block3472[rawFrame00Block3472.size-1]!.singletonWord < rawFrame00Block3473[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block3473_checked

theorem rawFrame00Block3474_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block3474=true := by decide +kernel
theorem rawFrame00Block3474_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block3474=true := adjacent_block_sound 0 (by decide) rawFrame00Block3474 rawFrame00Block3474_adjacent_checked
theorem rawFrame00Block3474_size_checked : (rawFrame00Block3474.size==256)=true := by decide +kernel
theorem rawFrame00Block3474_boundary_checked : decide (rawFrame00Block3473[rawFrame00Block3473.size-1]!.singletonWord < rawFrame00Block3474[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block3474_checked

theorem rawFrame00Block3475_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block3475=true := by decide +kernel
theorem rawFrame00Block3475_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block3475=true := adjacent_block_sound 0 (by decide) rawFrame00Block3475 rawFrame00Block3475_adjacent_checked
theorem rawFrame00Block3475_size_checked : (rawFrame00Block3475.size==256)=true := by decide +kernel
theorem rawFrame00Block3475_boundary_checked : decide (rawFrame00Block3474[rawFrame00Block3474.size-1]!.singletonWord < rawFrame00Block3475[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block3475_checked

theorem rawFrame00Block3476_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block3476=true := by decide +kernel
theorem rawFrame00Block3476_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block3476=true := adjacent_block_sound 0 (by decide) rawFrame00Block3476 rawFrame00Block3476_adjacent_checked
theorem rawFrame00Block3476_size_checked : (rawFrame00Block3476.size==256)=true := by decide +kernel
theorem rawFrame00Block3476_boundary_checked : decide (rawFrame00Block3475[rawFrame00Block3475.size-1]!.singletonWord < rawFrame00Block3476[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block3476_checked

theorem rawFrame00Block3477_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block3477=true := by decide +kernel
theorem rawFrame00Block3477_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block3477=true := adjacent_block_sound 0 (by decide) rawFrame00Block3477 rawFrame00Block3477_adjacent_checked
theorem rawFrame00Block3477_size_checked : (rawFrame00Block3477.size==256)=true := by decide +kernel
theorem rawFrame00Block3477_boundary_checked : decide (rawFrame00Block3476[rawFrame00Block3476.size-1]!.singletonWord < rawFrame00Block3477[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block3477_checked

theorem rawFrame00Block3478_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block3478=true := by decide +kernel
theorem rawFrame00Block3478_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block3478=true := adjacent_block_sound 0 (by decide) rawFrame00Block3478 rawFrame00Block3478_adjacent_checked
theorem rawFrame00Block3478_size_checked : (rawFrame00Block3478.size==256)=true := by decide +kernel
theorem rawFrame00Block3478_boundary_checked : decide (rawFrame00Block3477[rawFrame00Block3477.size-1]!.singletonWord < rawFrame00Block3478[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block3478_checked

theorem rawFrame00Block3479_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block3479=true := by decide +kernel
theorem rawFrame00Block3479_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block3479=true := adjacent_block_sound 0 (by decide) rawFrame00Block3479 rawFrame00Block3479_adjacent_checked
theorem rawFrame00Block3479_size_checked : (rawFrame00Block3479.size==256)=true := by decide +kernel
theorem rawFrame00Block3479_boundary_checked : decide (rawFrame00Block3478[rawFrame00Block3478.size-1]!.singletonWord < rawFrame00Block3479[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block3479_checked

theorem rawFrame00Block3480_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block3480=true := by decide +kernel
theorem rawFrame00Block3480_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block3480=true := adjacent_block_sound 0 (by decide) rawFrame00Block3480 rawFrame00Block3480_adjacent_checked
theorem rawFrame00Block3480_size_checked : (rawFrame00Block3480.size==256)=true := by decide +kernel
theorem rawFrame00Block3480_boundary_checked : decide (rawFrame00Block3479[rawFrame00Block3479.size-1]!.singletonWord < rawFrame00Block3480[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block3480_checked

theorem rawFrame00Block3481_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block3481=true := by decide +kernel
theorem rawFrame00Block3481_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block3481=true := adjacent_block_sound 0 (by decide) rawFrame00Block3481 rawFrame00Block3481_adjacent_checked
theorem rawFrame00Block3481_size_checked : (rawFrame00Block3481.size==256)=true := by decide +kernel
theorem rawFrame00Block3481_boundary_checked : decide (rawFrame00Block3480[rawFrame00Block3480.size-1]!.singletonWord < rawFrame00Block3481[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block3481_checked

theorem rawFrame00Block3482_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block3482=true := by decide +kernel
theorem rawFrame00Block3482_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block3482=true := adjacent_block_sound 0 (by decide) rawFrame00Block3482 rawFrame00Block3482_adjacent_checked
theorem rawFrame00Block3482_size_checked : (rawFrame00Block3482.size==256)=true := by decide +kernel
theorem rawFrame00Block3482_boundary_checked : decide (rawFrame00Block3481[rawFrame00Block3481.size-1]!.singletonWord < rawFrame00Block3482[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block3482_checked

theorem rawFrame00Block3483_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block3483=true := by decide +kernel
theorem rawFrame00Block3483_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block3483=true := adjacent_block_sound 0 (by decide) rawFrame00Block3483 rawFrame00Block3483_adjacent_checked
theorem rawFrame00Block3483_size_checked : (rawFrame00Block3483.size==256)=true := by decide +kernel
theorem rawFrame00Block3483_boundary_checked : decide (rawFrame00Block3482[rawFrame00Block3482.size-1]!.singletonWord < rawFrame00Block3483[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block3483_checked

theorem rawFrame00Block3484_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block3484=true := by decide +kernel
theorem rawFrame00Block3484_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block3484=true := adjacent_block_sound 0 (by decide) rawFrame00Block3484 rawFrame00Block3484_adjacent_checked
theorem rawFrame00Block3484_size_checked : (rawFrame00Block3484.size==256)=true := by decide +kernel
theorem rawFrame00Block3484_boundary_checked : decide (rawFrame00Block3483[rawFrame00Block3483.size-1]!.singletonWord < rawFrame00Block3484[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block3484_checked

theorem rawFrame00Block3485_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block3485=true := by decide +kernel
theorem rawFrame00Block3485_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block3485=true := adjacent_block_sound 0 (by decide) rawFrame00Block3485 rawFrame00Block3485_adjacent_checked
theorem rawFrame00Block3485_size_checked : (rawFrame00Block3485.size==256)=true := by decide +kernel
theorem rawFrame00Block3485_boundary_checked : decide (rawFrame00Block3484[rawFrame00Block3484.size-1]!.singletonWord < rawFrame00Block3485[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block3485_checked

theorem rawFrame00Block3486_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block3486=true := by decide +kernel
theorem rawFrame00Block3486_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block3486=true := adjacent_block_sound 0 (by decide) rawFrame00Block3486 rawFrame00Block3486_adjacent_checked
theorem rawFrame00Block3486_size_checked : (rawFrame00Block3486.size==256)=true := by decide +kernel
theorem rawFrame00Block3486_boundary_checked : decide (rawFrame00Block3485[rawFrame00Block3485.size-1]!.singletonWord < rawFrame00Block3486[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block3486_checked

theorem rawFrame00Block3487_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block3487=true := by decide +kernel
theorem rawFrame00Block3487_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block3487=true := adjacent_block_sound 0 (by decide) rawFrame00Block3487 rawFrame00Block3487_adjacent_checked
theorem rawFrame00Block3487_size_checked : (rawFrame00Block3487.size==256)=true := by decide +kernel
theorem rawFrame00Block3487_boundary_checked : decide (rawFrame00Block3486[rawFrame00Block3486.size-1]!.singletonWord < rawFrame00Block3487[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block3487_checked

end TanukiP62.RawSyndromeCover.CertificateData
