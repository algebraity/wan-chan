import P_6_2.output_graph_raw_syndrome_cover_verification.Frame00Part112
import P_6_2.output_graph_raw_syndrome_cover_verification.Frames
import P_6_2.output_graph_raw_syndrome_cover_verification.NormalizedTargets
import P_6_2.output_graph_raw_syndrome_cover_verification.Checks
import P_6_2.output_graph_raw_syndrome_cover_verification.AdjacentListEvaluation
import P_6_2.output_graph_raw_syndrome_cover_verification.Frame00Part111
namespace TanukiP62.RawSyndromeCover.CertificateData
open CoordinateSwapEvaluation
set_option maxHeartbeats 0
set_option maxRecDepth 100000

theorem rawFrame00Block3584_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block3584=true := by decide +kernel
theorem rawFrame00Block3584_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block3584=true := adjacent_block_sound 0 (by decide) rawFrame00Block3584 rawFrame00Block3584_adjacent_checked
theorem rawFrame00Block3584_size_checked : (rawFrame00Block3584.size==256)=true := by decide +kernel
theorem rawFrame00Block3584_boundary_checked : decide (rawFrame00Block3583[rawFrame00Block3583.size-1]!.singletonWord < rawFrame00Block3584[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block3584_checked

theorem rawFrame00Block3585_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block3585=true := by decide +kernel
theorem rawFrame00Block3585_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block3585=true := adjacent_block_sound 0 (by decide) rawFrame00Block3585 rawFrame00Block3585_adjacent_checked
theorem rawFrame00Block3585_size_checked : (rawFrame00Block3585.size==256)=true := by decide +kernel
theorem rawFrame00Block3585_boundary_checked : decide (rawFrame00Block3584[rawFrame00Block3584.size-1]!.singletonWord < rawFrame00Block3585[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block3585_checked

theorem rawFrame00Block3586_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block3586=true := by decide +kernel
theorem rawFrame00Block3586_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block3586=true := adjacent_block_sound 0 (by decide) rawFrame00Block3586 rawFrame00Block3586_adjacent_checked
theorem rawFrame00Block3586_size_checked : (rawFrame00Block3586.size==256)=true := by decide +kernel
theorem rawFrame00Block3586_boundary_checked : decide (rawFrame00Block3585[rawFrame00Block3585.size-1]!.singletonWord < rawFrame00Block3586[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block3586_checked

theorem rawFrame00Block3587_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block3587=true := by decide +kernel
theorem rawFrame00Block3587_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block3587=true := adjacent_block_sound 0 (by decide) rawFrame00Block3587 rawFrame00Block3587_adjacent_checked
theorem rawFrame00Block3587_size_checked : (rawFrame00Block3587.size==256)=true := by decide +kernel
theorem rawFrame00Block3587_boundary_checked : decide (rawFrame00Block3586[rawFrame00Block3586.size-1]!.singletonWord < rawFrame00Block3587[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block3587_checked

theorem rawFrame00Block3588_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block3588=true := by decide +kernel
theorem rawFrame00Block3588_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block3588=true := adjacent_block_sound 0 (by decide) rawFrame00Block3588 rawFrame00Block3588_adjacent_checked
theorem rawFrame00Block3588_size_checked : (rawFrame00Block3588.size==256)=true := by decide +kernel
theorem rawFrame00Block3588_boundary_checked : decide (rawFrame00Block3587[rawFrame00Block3587.size-1]!.singletonWord < rawFrame00Block3588[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block3588_checked

theorem rawFrame00Block3589_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block3589=true := by decide +kernel
theorem rawFrame00Block3589_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block3589=true := adjacent_block_sound 0 (by decide) rawFrame00Block3589 rawFrame00Block3589_adjacent_checked
theorem rawFrame00Block3589_size_checked : (rawFrame00Block3589.size==256)=true := by decide +kernel
theorem rawFrame00Block3589_boundary_checked : decide (rawFrame00Block3588[rawFrame00Block3588.size-1]!.singletonWord < rawFrame00Block3589[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block3589_checked

theorem rawFrame00Block3590_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block3590=true := by decide +kernel
theorem rawFrame00Block3590_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block3590=true := adjacent_block_sound 0 (by decide) rawFrame00Block3590 rawFrame00Block3590_adjacent_checked
theorem rawFrame00Block3590_size_checked : (rawFrame00Block3590.size==256)=true := by decide +kernel
theorem rawFrame00Block3590_boundary_checked : decide (rawFrame00Block3589[rawFrame00Block3589.size-1]!.singletonWord < rawFrame00Block3590[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block3590_checked

theorem rawFrame00Block3591_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block3591=true := by decide +kernel
theorem rawFrame00Block3591_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block3591=true := adjacent_block_sound 0 (by decide) rawFrame00Block3591 rawFrame00Block3591_adjacent_checked
theorem rawFrame00Block3591_size_checked : (rawFrame00Block3591.size==256)=true := by decide +kernel
theorem rawFrame00Block3591_boundary_checked : decide (rawFrame00Block3590[rawFrame00Block3590.size-1]!.singletonWord < rawFrame00Block3591[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block3591_checked

theorem rawFrame00Block3592_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block3592=true := by decide +kernel
theorem rawFrame00Block3592_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block3592=true := adjacent_block_sound 0 (by decide) rawFrame00Block3592 rawFrame00Block3592_adjacent_checked
theorem rawFrame00Block3592_size_checked : (rawFrame00Block3592.size==256)=true := by decide +kernel
theorem rawFrame00Block3592_boundary_checked : decide (rawFrame00Block3591[rawFrame00Block3591.size-1]!.singletonWord < rawFrame00Block3592[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block3592_checked

theorem rawFrame00Block3593_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block3593=true := by decide +kernel
theorem rawFrame00Block3593_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block3593=true := adjacent_block_sound 0 (by decide) rawFrame00Block3593 rawFrame00Block3593_adjacent_checked
theorem rawFrame00Block3593_size_checked : (rawFrame00Block3593.size==256)=true := by decide +kernel
theorem rawFrame00Block3593_boundary_checked : decide (rawFrame00Block3592[rawFrame00Block3592.size-1]!.singletonWord < rawFrame00Block3593[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block3593_checked

theorem rawFrame00Block3594_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block3594=true := by decide +kernel
theorem rawFrame00Block3594_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block3594=true := adjacent_block_sound 0 (by decide) rawFrame00Block3594 rawFrame00Block3594_adjacent_checked
theorem rawFrame00Block3594_size_checked : (rawFrame00Block3594.size==256)=true := by decide +kernel
theorem rawFrame00Block3594_boundary_checked : decide (rawFrame00Block3593[rawFrame00Block3593.size-1]!.singletonWord < rawFrame00Block3594[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block3594_checked

theorem rawFrame00Block3595_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block3595=true := by decide +kernel
theorem rawFrame00Block3595_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block3595=true := adjacent_block_sound 0 (by decide) rawFrame00Block3595 rawFrame00Block3595_adjacent_checked
theorem rawFrame00Block3595_size_checked : (rawFrame00Block3595.size==256)=true := by decide +kernel
theorem rawFrame00Block3595_boundary_checked : decide (rawFrame00Block3594[rawFrame00Block3594.size-1]!.singletonWord < rawFrame00Block3595[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block3595_checked

theorem rawFrame00Block3596_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block3596=true := by decide +kernel
theorem rawFrame00Block3596_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block3596=true := adjacent_block_sound 0 (by decide) rawFrame00Block3596 rawFrame00Block3596_adjacent_checked
theorem rawFrame00Block3596_size_checked : (rawFrame00Block3596.size==256)=true := by decide +kernel
theorem rawFrame00Block3596_boundary_checked : decide (rawFrame00Block3595[rawFrame00Block3595.size-1]!.singletonWord < rawFrame00Block3596[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block3596_checked

theorem rawFrame00Block3597_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block3597=true := by decide +kernel
theorem rawFrame00Block3597_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block3597=true := adjacent_block_sound 0 (by decide) rawFrame00Block3597 rawFrame00Block3597_adjacent_checked
theorem rawFrame00Block3597_size_checked : (rawFrame00Block3597.size==256)=true := by decide +kernel
theorem rawFrame00Block3597_boundary_checked : decide (rawFrame00Block3596[rawFrame00Block3596.size-1]!.singletonWord < rawFrame00Block3597[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block3597_checked

theorem rawFrame00Block3598_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block3598=true := by decide +kernel
theorem rawFrame00Block3598_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block3598=true := adjacent_block_sound 0 (by decide) rawFrame00Block3598 rawFrame00Block3598_adjacent_checked
theorem rawFrame00Block3598_size_checked : (rawFrame00Block3598.size==256)=true := by decide +kernel
theorem rawFrame00Block3598_boundary_checked : decide (rawFrame00Block3597[rawFrame00Block3597.size-1]!.singletonWord < rawFrame00Block3598[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block3598_checked

theorem rawFrame00Block3599_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block3599=true := by decide +kernel
theorem rawFrame00Block3599_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block3599=true := adjacent_block_sound 0 (by decide) rawFrame00Block3599 rawFrame00Block3599_adjacent_checked
theorem rawFrame00Block3599_size_checked : (rawFrame00Block3599.size==256)=true := by decide +kernel
theorem rawFrame00Block3599_boundary_checked : decide (rawFrame00Block3598[rawFrame00Block3598.size-1]!.singletonWord < rawFrame00Block3599[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block3599_checked

theorem rawFrame00Block3600_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block3600=true := by decide +kernel
theorem rawFrame00Block3600_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block3600=true := adjacent_block_sound 0 (by decide) rawFrame00Block3600 rawFrame00Block3600_adjacent_checked
theorem rawFrame00Block3600_size_checked : (rawFrame00Block3600.size==256)=true := by decide +kernel
theorem rawFrame00Block3600_boundary_checked : decide (rawFrame00Block3599[rawFrame00Block3599.size-1]!.singletonWord < rawFrame00Block3600[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block3600_checked

theorem rawFrame00Block3601_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block3601=true := by decide +kernel
theorem rawFrame00Block3601_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block3601=true := adjacent_block_sound 0 (by decide) rawFrame00Block3601 rawFrame00Block3601_adjacent_checked
theorem rawFrame00Block3601_size_checked : (rawFrame00Block3601.size==256)=true := by decide +kernel
theorem rawFrame00Block3601_boundary_checked : decide (rawFrame00Block3600[rawFrame00Block3600.size-1]!.singletonWord < rawFrame00Block3601[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block3601_checked

theorem rawFrame00Block3602_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block3602=true := by decide +kernel
theorem rawFrame00Block3602_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block3602=true := adjacent_block_sound 0 (by decide) rawFrame00Block3602 rawFrame00Block3602_adjacent_checked
theorem rawFrame00Block3602_size_checked : (rawFrame00Block3602.size==256)=true := by decide +kernel
theorem rawFrame00Block3602_boundary_checked : decide (rawFrame00Block3601[rawFrame00Block3601.size-1]!.singletonWord < rawFrame00Block3602[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block3602_checked

theorem rawFrame00Block3603_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block3603=true := by decide +kernel
theorem rawFrame00Block3603_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block3603=true := adjacent_block_sound 0 (by decide) rawFrame00Block3603 rawFrame00Block3603_adjacent_checked
theorem rawFrame00Block3603_size_checked : (rawFrame00Block3603.size==256)=true := by decide +kernel
theorem rawFrame00Block3603_boundary_checked : decide (rawFrame00Block3602[rawFrame00Block3602.size-1]!.singletonWord < rawFrame00Block3603[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block3603_checked

theorem rawFrame00Block3604_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block3604=true := by decide +kernel
theorem rawFrame00Block3604_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block3604=true := adjacent_block_sound 0 (by decide) rawFrame00Block3604 rawFrame00Block3604_adjacent_checked
theorem rawFrame00Block3604_size_checked : (rawFrame00Block3604.size==256)=true := by decide +kernel
theorem rawFrame00Block3604_boundary_checked : decide (rawFrame00Block3603[rawFrame00Block3603.size-1]!.singletonWord < rawFrame00Block3604[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block3604_checked

theorem rawFrame00Block3605_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block3605=true := by decide +kernel
theorem rawFrame00Block3605_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block3605=true := adjacent_block_sound 0 (by decide) rawFrame00Block3605 rawFrame00Block3605_adjacent_checked
theorem rawFrame00Block3605_size_checked : (rawFrame00Block3605.size==256)=true := by decide +kernel
theorem rawFrame00Block3605_boundary_checked : decide (rawFrame00Block3604[rawFrame00Block3604.size-1]!.singletonWord < rawFrame00Block3605[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block3605_checked

theorem rawFrame00Block3606_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block3606=true := by decide +kernel
theorem rawFrame00Block3606_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block3606=true := adjacent_block_sound 0 (by decide) rawFrame00Block3606 rawFrame00Block3606_adjacent_checked
theorem rawFrame00Block3606_size_checked : (rawFrame00Block3606.size==256)=true := by decide +kernel
theorem rawFrame00Block3606_boundary_checked : decide (rawFrame00Block3605[rawFrame00Block3605.size-1]!.singletonWord < rawFrame00Block3606[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block3606_checked

theorem rawFrame00Block3607_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block3607=true := by decide +kernel
theorem rawFrame00Block3607_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block3607=true := adjacent_block_sound 0 (by decide) rawFrame00Block3607 rawFrame00Block3607_adjacent_checked
theorem rawFrame00Block3607_size_checked : (rawFrame00Block3607.size==256)=true := by decide +kernel
theorem rawFrame00Block3607_boundary_checked : decide (rawFrame00Block3606[rawFrame00Block3606.size-1]!.singletonWord < rawFrame00Block3607[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block3607_checked

theorem rawFrame00Block3608_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block3608=true := by decide +kernel
theorem rawFrame00Block3608_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block3608=true := adjacent_block_sound 0 (by decide) rawFrame00Block3608 rawFrame00Block3608_adjacent_checked
theorem rawFrame00Block3608_size_checked : (rawFrame00Block3608.size==256)=true := by decide +kernel
theorem rawFrame00Block3608_boundary_checked : decide (rawFrame00Block3607[rawFrame00Block3607.size-1]!.singletonWord < rawFrame00Block3608[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block3608_checked

theorem rawFrame00Block3609_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block3609=true := by decide +kernel
theorem rawFrame00Block3609_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block3609=true := adjacent_block_sound 0 (by decide) rawFrame00Block3609 rawFrame00Block3609_adjacent_checked
theorem rawFrame00Block3609_size_checked : (rawFrame00Block3609.size==256)=true := by decide +kernel
theorem rawFrame00Block3609_boundary_checked : decide (rawFrame00Block3608[rawFrame00Block3608.size-1]!.singletonWord < rawFrame00Block3609[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block3609_checked

theorem rawFrame00Block3610_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block3610=true := by decide +kernel
theorem rawFrame00Block3610_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block3610=true := adjacent_block_sound 0 (by decide) rawFrame00Block3610 rawFrame00Block3610_adjacent_checked
theorem rawFrame00Block3610_size_checked : (rawFrame00Block3610.size==256)=true := by decide +kernel
theorem rawFrame00Block3610_boundary_checked : decide (rawFrame00Block3609[rawFrame00Block3609.size-1]!.singletonWord < rawFrame00Block3610[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block3610_checked

theorem rawFrame00Block3611_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block3611=true := by decide +kernel
theorem rawFrame00Block3611_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block3611=true := adjacent_block_sound 0 (by decide) rawFrame00Block3611 rawFrame00Block3611_adjacent_checked
theorem rawFrame00Block3611_size_checked : (rawFrame00Block3611.size==256)=true := by decide +kernel
theorem rawFrame00Block3611_boundary_checked : decide (rawFrame00Block3610[rawFrame00Block3610.size-1]!.singletonWord < rawFrame00Block3611[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block3611_checked

theorem rawFrame00Block3612_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block3612=true := by decide +kernel
theorem rawFrame00Block3612_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block3612=true := adjacent_block_sound 0 (by decide) rawFrame00Block3612 rawFrame00Block3612_adjacent_checked
theorem rawFrame00Block3612_size_checked : (rawFrame00Block3612.size==256)=true := by decide +kernel
theorem rawFrame00Block3612_boundary_checked : decide (rawFrame00Block3611[rawFrame00Block3611.size-1]!.singletonWord < rawFrame00Block3612[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block3612_checked

theorem rawFrame00Block3613_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block3613=true := by decide +kernel
theorem rawFrame00Block3613_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block3613=true := adjacent_block_sound 0 (by decide) rawFrame00Block3613 rawFrame00Block3613_adjacent_checked
theorem rawFrame00Block3613_size_checked : (rawFrame00Block3613.size==256)=true := by decide +kernel
theorem rawFrame00Block3613_boundary_checked : decide (rawFrame00Block3612[rawFrame00Block3612.size-1]!.singletonWord < rawFrame00Block3613[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block3613_checked

theorem rawFrame00Block3614_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block3614=true := by decide +kernel
theorem rawFrame00Block3614_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block3614=true := adjacent_block_sound 0 (by decide) rawFrame00Block3614 rawFrame00Block3614_adjacent_checked
theorem rawFrame00Block3614_size_checked : (rawFrame00Block3614.size==256)=true := by decide +kernel
theorem rawFrame00Block3614_boundary_checked : decide (rawFrame00Block3613[rawFrame00Block3613.size-1]!.singletonWord < rawFrame00Block3614[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block3614_checked

theorem rawFrame00Block3615_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block3615=true := by decide +kernel
theorem rawFrame00Block3615_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block3615=true := adjacent_block_sound 0 (by decide) rawFrame00Block3615 rawFrame00Block3615_adjacent_checked
theorem rawFrame00Block3615_size_checked : (rawFrame00Block3615.size==256)=true := by decide +kernel
theorem rawFrame00Block3615_boundary_checked : decide (rawFrame00Block3614[rawFrame00Block3614.size-1]!.singletonWord < rawFrame00Block3615[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block3615_checked

end TanukiP62.RawSyndromeCover.CertificateData
