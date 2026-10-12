import P_6_2.output_graph_raw_syndrome_cover_verification.Frame00Part118
import P_6_2.output_graph_raw_syndrome_cover_verification.Frames
import P_6_2.output_graph_raw_syndrome_cover_verification.NormalizedTargets
import P_6_2.output_graph_raw_syndrome_cover_verification.Checks
import P_6_2.output_graph_raw_syndrome_cover_verification.AdjacentListEvaluation
import P_6_2.output_graph_raw_syndrome_cover_verification.Frame00Part117
namespace TanukiP62.RawSyndromeCover.CertificateData
open CoordinateSwapEvaluation
set_option maxHeartbeats 0
set_option maxRecDepth 100000

theorem rawFrame00Block3776_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block3776=true := by decide +kernel
theorem rawFrame00Block3776_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block3776=true := adjacent_block_sound 0 (by decide) rawFrame00Block3776 rawFrame00Block3776_adjacent_checked
theorem rawFrame00Block3776_size_checked : (rawFrame00Block3776.size==256)=true := by decide +kernel
theorem rawFrame00Block3776_boundary_checked : decide (rawFrame00Block3775[rawFrame00Block3775.size-1]!.singletonWord < rawFrame00Block3776[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block3776_checked

theorem rawFrame00Block3777_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block3777=true := by decide +kernel
theorem rawFrame00Block3777_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block3777=true := adjacent_block_sound 0 (by decide) rawFrame00Block3777 rawFrame00Block3777_adjacent_checked
theorem rawFrame00Block3777_size_checked : (rawFrame00Block3777.size==256)=true := by decide +kernel
theorem rawFrame00Block3777_boundary_checked : decide (rawFrame00Block3776[rawFrame00Block3776.size-1]!.singletonWord < rawFrame00Block3777[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block3777_checked

theorem rawFrame00Block3778_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block3778=true := by decide +kernel
theorem rawFrame00Block3778_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block3778=true := adjacent_block_sound 0 (by decide) rawFrame00Block3778 rawFrame00Block3778_adjacent_checked
theorem rawFrame00Block3778_size_checked : (rawFrame00Block3778.size==256)=true := by decide +kernel
theorem rawFrame00Block3778_boundary_checked : decide (rawFrame00Block3777[rawFrame00Block3777.size-1]!.singletonWord < rawFrame00Block3778[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block3778_checked

theorem rawFrame00Block3779_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block3779=true := by decide +kernel
theorem rawFrame00Block3779_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block3779=true := adjacent_block_sound 0 (by decide) rawFrame00Block3779 rawFrame00Block3779_adjacent_checked
theorem rawFrame00Block3779_size_checked : (rawFrame00Block3779.size==256)=true := by decide +kernel
theorem rawFrame00Block3779_boundary_checked : decide (rawFrame00Block3778[rawFrame00Block3778.size-1]!.singletonWord < rawFrame00Block3779[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block3779_checked

theorem rawFrame00Block3780_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block3780=true := by decide +kernel
theorem rawFrame00Block3780_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block3780=true := adjacent_block_sound 0 (by decide) rawFrame00Block3780 rawFrame00Block3780_adjacent_checked
theorem rawFrame00Block3780_size_checked : (rawFrame00Block3780.size==256)=true := by decide +kernel
theorem rawFrame00Block3780_boundary_checked : decide (rawFrame00Block3779[rawFrame00Block3779.size-1]!.singletonWord < rawFrame00Block3780[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block3780_checked

theorem rawFrame00Block3781_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block3781=true := by decide +kernel
theorem rawFrame00Block3781_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block3781=true := adjacent_block_sound 0 (by decide) rawFrame00Block3781 rawFrame00Block3781_adjacent_checked
theorem rawFrame00Block3781_size_checked : (rawFrame00Block3781.size==256)=true := by decide +kernel
theorem rawFrame00Block3781_boundary_checked : decide (rawFrame00Block3780[rawFrame00Block3780.size-1]!.singletonWord < rawFrame00Block3781[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block3781_checked

theorem rawFrame00Block3782_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block3782=true := by decide +kernel
theorem rawFrame00Block3782_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block3782=true := adjacent_block_sound 0 (by decide) rawFrame00Block3782 rawFrame00Block3782_adjacent_checked
theorem rawFrame00Block3782_size_checked : (rawFrame00Block3782.size==256)=true := by decide +kernel
theorem rawFrame00Block3782_boundary_checked : decide (rawFrame00Block3781[rawFrame00Block3781.size-1]!.singletonWord < rawFrame00Block3782[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block3782_checked

theorem rawFrame00Block3783_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block3783=true := by decide +kernel
theorem rawFrame00Block3783_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block3783=true := adjacent_block_sound 0 (by decide) rawFrame00Block3783 rawFrame00Block3783_adjacent_checked
theorem rawFrame00Block3783_size_checked : (rawFrame00Block3783.size==256)=true := by decide +kernel
theorem rawFrame00Block3783_boundary_checked : decide (rawFrame00Block3782[rawFrame00Block3782.size-1]!.singletonWord < rawFrame00Block3783[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block3783_checked

theorem rawFrame00Block3784_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block3784=true := by decide +kernel
theorem rawFrame00Block3784_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block3784=true := adjacent_block_sound 0 (by decide) rawFrame00Block3784 rawFrame00Block3784_adjacent_checked
theorem rawFrame00Block3784_size_checked : (rawFrame00Block3784.size==256)=true := by decide +kernel
theorem rawFrame00Block3784_boundary_checked : decide (rawFrame00Block3783[rawFrame00Block3783.size-1]!.singletonWord < rawFrame00Block3784[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block3784_checked

theorem rawFrame00Block3785_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block3785=true := by decide +kernel
theorem rawFrame00Block3785_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block3785=true := adjacent_block_sound 0 (by decide) rawFrame00Block3785 rawFrame00Block3785_adjacent_checked
theorem rawFrame00Block3785_size_checked : (rawFrame00Block3785.size==256)=true := by decide +kernel
theorem rawFrame00Block3785_boundary_checked : decide (rawFrame00Block3784[rawFrame00Block3784.size-1]!.singletonWord < rawFrame00Block3785[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block3785_checked

theorem rawFrame00Block3786_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block3786=true := by decide +kernel
theorem rawFrame00Block3786_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block3786=true := adjacent_block_sound 0 (by decide) rawFrame00Block3786 rawFrame00Block3786_adjacent_checked
theorem rawFrame00Block3786_size_checked : (rawFrame00Block3786.size==256)=true := by decide +kernel
theorem rawFrame00Block3786_boundary_checked : decide (rawFrame00Block3785[rawFrame00Block3785.size-1]!.singletonWord < rawFrame00Block3786[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block3786_checked

theorem rawFrame00Block3787_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block3787=true := by decide +kernel
theorem rawFrame00Block3787_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block3787=true := adjacent_block_sound 0 (by decide) rawFrame00Block3787 rawFrame00Block3787_adjacent_checked
theorem rawFrame00Block3787_size_checked : (rawFrame00Block3787.size==256)=true := by decide +kernel
theorem rawFrame00Block3787_boundary_checked : decide (rawFrame00Block3786[rawFrame00Block3786.size-1]!.singletonWord < rawFrame00Block3787[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block3787_checked

theorem rawFrame00Block3788_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block3788=true := by decide +kernel
theorem rawFrame00Block3788_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block3788=true := adjacent_block_sound 0 (by decide) rawFrame00Block3788 rawFrame00Block3788_adjacent_checked
theorem rawFrame00Block3788_size_checked : (rawFrame00Block3788.size==256)=true := by decide +kernel
theorem rawFrame00Block3788_boundary_checked : decide (rawFrame00Block3787[rawFrame00Block3787.size-1]!.singletonWord < rawFrame00Block3788[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block3788_checked

theorem rawFrame00Block3789_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block3789=true := by decide +kernel
theorem rawFrame00Block3789_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block3789=true := adjacent_block_sound 0 (by decide) rawFrame00Block3789 rawFrame00Block3789_adjacent_checked
theorem rawFrame00Block3789_size_checked : (rawFrame00Block3789.size==256)=true := by decide +kernel
theorem rawFrame00Block3789_boundary_checked : decide (rawFrame00Block3788[rawFrame00Block3788.size-1]!.singletonWord < rawFrame00Block3789[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block3789_checked

theorem rawFrame00Block3790_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block3790=true := by decide +kernel
theorem rawFrame00Block3790_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block3790=true := adjacent_block_sound 0 (by decide) rawFrame00Block3790 rawFrame00Block3790_adjacent_checked
theorem rawFrame00Block3790_size_checked : (rawFrame00Block3790.size==256)=true := by decide +kernel
theorem rawFrame00Block3790_boundary_checked : decide (rawFrame00Block3789[rawFrame00Block3789.size-1]!.singletonWord < rawFrame00Block3790[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block3790_checked

theorem rawFrame00Block3791_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block3791=true := by decide +kernel
theorem rawFrame00Block3791_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block3791=true := adjacent_block_sound 0 (by decide) rawFrame00Block3791 rawFrame00Block3791_adjacent_checked
theorem rawFrame00Block3791_size_checked : (rawFrame00Block3791.size==256)=true := by decide +kernel
theorem rawFrame00Block3791_boundary_checked : decide (rawFrame00Block3790[rawFrame00Block3790.size-1]!.singletonWord < rawFrame00Block3791[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block3791_checked

theorem rawFrame00Block3792_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block3792=true := by decide +kernel
theorem rawFrame00Block3792_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block3792=true := adjacent_block_sound 0 (by decide) rawFrame00Block3792 rawFrame00Block3792_adjacent_checked
theorem rawFrame00Block3792_size_checked : (rawFrame00Block3792.size==256)=true := by decide +kernel
theorem rawFrame00Block3792_boundary_checked : decide (rawFrame00Block3791[rawFrame00Block3791.size-1]!.singletonWord < rawFrame00Block3792[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block3792_checked

theorem rawFrame00Block3793_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block3793=true := by decide +kernel
theorem rawFrame00Block3793_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block3793=true := adjacent_block_sound 0 (by decide) rawFrame00Block3793 rawFrame00Block3793_adjacent_checked
theorem rawFrame00Block3793_size_checked : (rawFrame00Block3793.size==256)=true := by decide +kernel
theorem rawFrame00Block3793_boundary_checked : decide (rawFrame00Block3792[rawFrame00Block3792.size-1]!.singletonWord < rawFrame00Block3793[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block3793_checked

theorem rawFrame00Block3794_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block3794=true := by decide +kernel
theorem rawFrame00Block3794_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block3794=true := adjacent_block_sound 0 (by decide) rawFrame00Block3794 rawFrame00Block3794_adjacent_checked
theorem rawFrame00Block3794_size_checked : (rawFrame00Block3794.size==256)=true := by decide +kernel
theorem rawFrame00Block3794_boundary_checked : decide (rawFrame00Block3793[rawFrame00Block3793.size-1]!.singletonWord < rawFrame00Block3794[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block3794_checked

theorem rawFrame00Block3795_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block3795=true := by decide +kernel
theorem rawFrame00Block3795_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block3795=true := adjacent_block_sound 0 (by decide) rawFrame00Block3795 rawFrame00Block3795_adjacent_checked
theorem rawFrame00Block3795_size_checked : (rawFrame00Block3795.size==256)=true := by decide +kernel
theorem rawFrame00Block3795_boundary_checked : decide (rawFrame00Block3794[rawFrame00Block3794.size-1]!.singletonWord < rawFrame00Block3795[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block3795_checked

theorem rawFrame00Block3796_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block3796=true := by decide +kernel
theorem rawFrame00Block3796_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block3796=true := adjacent_block_sound 0 (by decide) rawFrame00Block3796 rawFrame00Block3796_adjacent_checked
theorem rawFrame00Block3796_size_checked : (rawFrame00Block3796.size==256)=true := by decide +kernel
theorem rawFrame00Block3796_boundary_checked : decide (rawFrame00Block3795[rawFrame00Block3795.size-1]!.singletonWord < rawFrame00Block3796[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block3796_checked

theorem rawFrame00Block3797_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block3797=true := by decide +kernel
theorem rawFrame00Block3797_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block3797=true := adjacent_block_sound 0 (by decide) rawFrame00Block3797 rawFrame00Block3797_adjacent_checked
theorem rawFrame00Block3797_size_checked : (rawFrame00Block3797.size==256)=true := by decide +kernel
theorem rawFrame00Block3797_boundary_checked : decide (rawFrame00Block3796[rawFrame00Block3796.size-1]!.singletonWord < rawFrame00Block3797[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block3797_checked

theorem rawFrame00Block3798_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block3798=true := by decide +kernel
theorem rawFrame00Block3798_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block3798=true := adjacent_block_sound 0 (by decide) rawFrame00Block3798 rawFrame00Block3798_adjacent_checked
theorem rawFrame00Block3798_size_checked : (rawFrame00Block3798.size==256)=true := by decide +kernel
theorem rawFrame00Block3798_boundary_checked : decide (rawFrame00Block3797[rawFrame00Block3797.size-1]!.singletonWord < rawFrame00Block3798[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block3798_checked

theorem rawFrame00Block3799_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block3799=true := by decide +kernel
theorem rawFrame00Block3799_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block3799=true := adjacent_block_sound 0 (by decide) rawFrame00Block3799 rawFrame00Block3799_adjacent_checked
theorem rawFrame00Block3799_size_checked : (rawFrame00Block3799.size==256)=true := by decide +kernel
theorem rawFrame00Block3799_boundary_checked : decide (rawFrame00Block3798[rawFrame00Block3798.size-1]!.singletonWord < rawFrame00Block3799[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block3799_checked

theorem rawFrame00Block3800_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block3800=true := by decide +kernel
theorem rawFrame00Block3800_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block3800=true := adjacent_block_sound 0 (by decide) rawFrame00Block3800 rawFrame00Block3800_adjacent_checked
theorem rawFrame00Block3800_size_checked : (rawFrame00Block3800.size==256)=true := by decide +kernel
theorem rawFrame00Block3800_boundary_checked : decide (rawFrame00Block3799[rawFrame00Block3799.size-1]!.singletonWord < rawFrame00Block3800[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block3800_checked

theorem rawFrame00Block3801_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block3801=true := by decide +kernel
theorem rawFrame00Block3801_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block3801=true := adjacent_block_sound 0 (by decide) rawFrame00Block3801 rawFrame00Block3801_adjacent_checked
theorem rawFrame00Block3801_size_checked : (rawFrame00Block3801.size==256)=true := by decide +kernel
theorem rawFrame00Block3801_boundary_checked : decide (rawFrame00Block3800[rawFrame00Block3800.size-1]!.singletonWord < rawFrame00Block3801[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block3801_checked

theorem rawFrame00Block3802_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block3802=true := by decide +kernel
theorem rawFrame00Block3802_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block3802=true := adjacent_block_sound 0 (by decide) rawFrame00Block3802 rawFrame00Block3802_adjacent_checked
theorem rawFrame00Block3802_size_checked : (rawFrame00Block3802.size==256)=true := by decide +kernel
theorem rawFrame00Block3802_boundary_checked : decide (rawFrame00Block3801[rawFrame00Block3801.size-1]!.singletonWord < rawFrame00Block3802[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block3802_checked

theorem rawFrame00Block3803_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block3803=true := by decide +kernel
theorem rawFrame00Block3803_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block3803=true := adjacent_block_sound 0 (by decide) rawFrame00Block3803 rawFrame00Block3803_adjacent_checked
theorem rawFrame00Block3803_size_checked : (rawFrame00Block3803.size==256)=true := by decide +kernel
theorem rawFrame00Block3803_boundary_checked : decide (rawFrame00Block3802[rawFrame00Block3802.size-1]!.singletonWord < rawFrame00Block3803[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block3803_checked

theorem rawFrame00Block3804_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block3804=true := by decide +kernel
theorem rawFrame00Block3804_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block3804=true := adjacent_block_sound 0 (by decide) rawFrame00Block3804 rawFrame00Block3804_adjacent_checked
theorem rawFrame00Block3804_size_checked : (rawFrame00Block3804.size==256)=true := by decide +kernel
theorem rawFrame00Block3804_boundary_checked : decide (rawFrame00Block3803[rawFrame00Block3803.size-1]!.singletonWord < rawFrame00Block3804[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block3804_checked

theorem rawFrame00Block3805_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block3805=true := by decide +kernel
theorem rawFrame00Block3805_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block3805=true := adjacent_block_sound 0 (by decide) rawFrame00Block3805 rawFrame00Block3805_adjacent_checked
theorem rawFrame00Block3805_size_checked : (rawFrame00Block3805.size==256)=true := by decide +kernel
theorem rawFrame00Block3805_boundary_checked : decide (rawFrame00Block3804[rawFrame00Block3804.size-1]!.singletonWord < rawFrame00Block3805[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block3805_checked

theorem rawFrame00Block3806_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block3806=true := by decide +kernel
theorem rawFrame00Block3806_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block3806=true := adjacent_block_sound 0 (by decide) rawFrame00Block3806 rawFrame00Block3806_adjacent_checked
theorem rawFrame00Block3806_size_checked : (rawFrame00Block3806.size==256)=true := by decide +kernel
theorem rawFrame00Block3806_boundary_checked : decide (rawFrame00Block3805[rawFrame00Block3805.size-1]!.singletonWord < rawFrame00Block3806[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block3806_checked

theorem rawFrame00Block3807_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block3807=true := by decide +kernel
theorem rawFrame00Block3807_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block3807=true := adjacent_block_sound 0 (by decide) rawFrame00Block3807 rawFrame00Block3807_adjacent_checked
theorem rawFrame00Block3807_size_checked : (rawFrame00Block3807.size==256)=true := by decide +kernel
theorem rawFrame00Block3807_boundary_checked : decide (rawFrame00Block3806[rawFrame00Block3806.size-1]!.singletonWord < rawFrame00Block3807[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block3807_checked

end TanukiP62.RawSyndromeCover.CertificateData
