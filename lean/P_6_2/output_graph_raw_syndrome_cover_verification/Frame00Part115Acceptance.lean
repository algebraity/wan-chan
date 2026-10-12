import P_6_2.output_graph_raw_syndrome_cover_verification.Frame00Part115
import P_6_2.output_graph_raw_syndrome_cover_verification.Frames
import P_6_2.output_graph_raw_syndrome_cover_verification.NormalizedTargets
import P_6_2.output_graph_raw_syndrome_cover_verification.Checks
import P_6_2.output_graph_raw_syndrome_cover_verification.AdjacentListEvaluation
import P_6_2.output_graph_raw_syndrome_cover_verification.Frame00Part114
namespace TanukiP62.RawSyndromeCover.CertificateData
open CoordinateSwapEvaluation
set_option maxHeartbeats 0
set_option maxRecDepth 100000

theorem rawFrame00Block3680_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block3680=true := by decide +kernel
theorem rawFrame00Block3680_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block3680=true := adjacent_block_sound 0 (by decide) rawFrame00Block3680 rawFrame00Block3680_adjacent_checked
theorem rawFrame00Block3680_size_checked : (rawFrame00Block3680.size==256)=true := by decide +kernel
theorem rawFrame00Block3680_boundary_checked : decide (rawFrame00Block3679[rawFrame00Block3679.size-1]!.singletonWord < rawFrame00Block3680[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block3680_checked

theorem rawFrame00Block3681_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block3681=true := by decide +kernel
theorem rawFrame00Block3681_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block3681=true := adjacent_block_sound 0 (by decide) rawFrame00Block3681 rawFrame00Block3681_adjacent_checked
theorem rawFrame00Block3681_size_checked : (rawFrame00Block3681.size==256)=true := by decide +kernel
theorem rawFrame00Block3681_boundary_checked : decide (rawFrame00Block3680[rawFrame00Block3680.size-1]!.singletonWord < rawFrame00Block3681[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block3681_checked

theorem rawFrame00Block3682_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block3682=true := by decide +kernel
theorem rawFrame00Block3682_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block3682=true := adjacent_block_sound 0 (by decide) rawFrame00Block3682 rawFrame00Block3682_adjacent_checked
theorem rawFrame00Block3682_size_checked : (rawFrame00Block3682.size==256)=true := by decide +kernel
theorem rawFrame00Block3682_boundary_checked : decide (rawFrame00Block3681[rawFrame00Block3681.size-1]!.singletonWord < rawFrame00Block3682[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block3682_checked

theorem rawFrame00Block3683_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block3683=true := by decide +kernel
theorem rawFrame00Block3683_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block3683=true := adjacent_block_sound 0 (by decide) rawFrame00Block3683 rawFrame00Block3683_adjacent_checked
theorem rawFrame00Block3683_size_checked : (rawFrame00Block3683.size==256)=true := by decide +kernel
theorem rawFrame00Block3683_boundary_checked : decide (rawFrame00Block3682[rawFrame00Block3682.size-1]!.singletonWord < rawFrame00Block3683[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block3683_checked

theorem rawFrame00Block3684_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block3684=true := by decide +kernel
theorem rawFrame00Block3684_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block3684=true := adjacent_block_sound 0 (by decide) rawFrame00Block3684 rawFrame00Block3684_adjacent_checked
theorem rawFrame00Block3684_size_checked : (rawFrame00Block3684.size==256)=true := by decide +kernel
theorem rawFrame00Block3684_boundary_checked : decide (rawFrame00Block3683[rawFrame00Block3683.size-1]!.singletonWord < rawFrame00Block3684[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block3684_checked

theorem rawFrame00Block3685_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block3685=true := by decide +kernel
theorem rawFrame00Block3685_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block3685=true := adjacent_block_sound 0 (by decide) rawFrame00Block3685 rawFrame00Block3685_adjacent_checked
theorem rawFrame00Block3685_size_checked : (rawFrame00Block3685.size==256)=true := by decide +kernel
theorem rawFrame00Block3685_boundary_checked : decide (rawFrame00Block3684[rawFrame00Block3684.size-1]!.singletonWord < rawFrame00Block3685[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block3685_checked

theorem rawFrame00Block3686_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block3686=true := by decide +kernel
theorem rawFrame00Block3686_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block3686=true := adjacent_block_sound 0 (by decide) rawFrame00Block3686 rawFrame00Block3686_adjacent_checked
theorem rawFrame00Block3686_size_checked : (rawFrame00Block3686.size==256)=true := by decide +kernel
theorem rawFrame00Block3686_boundary_checked : decide (rawFrame00Block3685[rawFrame00Block3685.size-1]!.singletonWord < rawFrame00Block3686[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block3686_checked

theorem rawFrame00Block3687_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block3687=true := by decide +kernel
theorem rawFrame00Block3687_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block3687=true := adjacent_block_sound 0 (by decide) rawFrame00Block3687 rawFrame00Block3687_adjacent_checked
theorem rawFrame00Block3687_size_checked : (rawFrame00Block3687.size==256)=true := by decide +kernel
theorem rawFrame00Block3687_boundary_checked : decide (rawFrame00Block3686[rawFrame00Block3686.size-1]!.singletonWord < rawFrame00Block3687[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block3687_checked

theorem rawFrame00Block3688_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block3688=true := by decide +kernel
theorem rawFrame00Block3688_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block3688=true := adjacent_block_sound 0 (by decide) rawFrame00Block3688 rawFrame00Block3688_adjacent_checked
theorem rawFrame00Block3688_size_checked : (rawFrame00Block3688.size==256)=true := by decide +kernel
theorem rawFrame00Block3688_boundary_checked : decide (rawFrame00Block3687[rawFrame00Block3687.size-1]!.singletonWord < rawFrame00Block3688[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block3688_checked

theorem rawFrame00Block3689_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block3689=true := by decide +kernel
theorem rawFrame00Block3689_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block3689=true := adjacent_block_sound 0 (by decide) rawFrame00Block3689 rawFrame00Block3689_adjacent_checked
theorem rawFrame00Block3689_size_checked : (rawFrame00Block3689.size==256)=true := by decide +kernel
theorem rawFrame00Block3689_boundary_checked : decide (rawFrame00Block3688[rawFrame00Block3688.size-1]!.singletonWord < rawFrame00Block3689[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block3689_checked

theorem rawFrame00Block3690_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block3690=true := by decide +kernel
theorem rawFrame00Block3690_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block3690=true := adjacent_block_sound 0 (by decide) rawFrame00Block3690 rawFrame00Block3690_adjacent_checked
theorem rawFrame00Block3690_size_checked : (rawFrame00Block3690.size==256)=true := by decide +kernel
theorem rawFrame00Block3690_boundary_checked : decide (rawFrame00Block3689[rawFrame00Block3689.size-1]!.singletonWord < rawFrame00Block3690[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block3690_checked

theorem rawFrame00Block3691_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block3691=true := by decide +kernel
theorem rawFrame00Block3691_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block3691=true := adjacent_block_sound 0 (by decide) rawFrame00Block3691 rawFrame00Block3691_adjacent_checked
theorem rawFrame00Block3691_size_checked : (rawFrame00Block3691.size==256)=true := by decide +kernel
theorem rawFrame00Block3691_boundary_checked : decide (rawFrame00Block3690[rawFrame00Block3690.size-1]!.singletonWord < rawFrame00Block3691[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block3691_checked

theorem rawFrame00Block3692_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block3692=true := by decide +kernel
theorem rawFrame00Block3692_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block3692=true := adjacent_block_sound 0 (by decide) rawFrame00Block3692 rawFrame00Block3692_adjacent_checked
theorem rawFrame00Block3692_size_checked : (rawFrame00Block3692.size==256)=true := by decide +kernel
theorem rawFrame00Block3692_boundary_checked : decide (rawFrame00Block3691[rawFrame00Block3691.size-1]!.singletonWord < rawFrame00Block3692[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block3692_checked

theorem rawFrame00Block3693_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block3693=true := by decide +kernel
theorem rawFrame00Block3693_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block3693=true := adjacent_block_sound 0 (by decide) rawFrame00Block3693 rawFrame00Block3693_adjacent_checked
theorem rawFrame00Block3693_size_checked : (rawFrame00Block3693.size==256)=true := by decide +kernel
theorem rawFrame00Block3693_boundary_checked : decide (rawFrame00Block3692[rawFrame00Block3692.size-1]!.singletonWord < rawFrame00Block3693[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block3693_checked

theorem rawFrame00Block3694_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block3694=true := by decide +kernel
theorem rawFrame00Block3694_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block3694=true := adjacent_block_sound 0 (by decide) rawFrame00Block3694 rawFrame00Block3694_adjacent_checked
theorem rawFrame00Block3694_size_checked : (rawFrame00Block3694.size==256)=true := by decide +kernel
theorem rawFrame00Block3694_boundary_checked : decide (rawFrame00Block3693[rawFrame00Block3693.size-1]!.singletonWord < rawFrame00Block3694[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block3694_checked

theorem rawFrame00Block3695_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block3695=true := by decide +kernel
theorem rawFrame00Block3695_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block3695=true := adjacent_block_sound 0 (by decide) rawFrame00Block3695 rawFrame00Block3695_adjacent_checked
theorem rawFrame00Block3695_size_checked : (rawFrame00Block3695.size==256)=true := by decide +kernel
theorem rawFrame00Block3695_boundary_checked : decide (rawFrame00Block3694[rawFrame00Block3694.size-1]!.singletonWord < rawFrame00Block3695[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block3695_checked

theorem rawFrame00Block3696_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block3696=true := by decide +kernel
theorem rawFrame00Block3696_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block3696=true := adjacent_block_sound 0 (by decide) rawFrame00Block3696 rawFrame00Block3696_adjacent_checked
theorem rawFrame00Block3696_size_checked : (rawFrame00Block3696.size==256)=true := by decide +kernel
theorem rawFrame00Block3696_boundary_checked : decide (rawFrame00Block3695[rawFrame00Block3695.size-1]!.singletonWord < rawFrame00Block3696[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block3696_checked

theorem rawFrame00Block3697_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block3697=true := by decide +kernel
theorem rawFrame00Block3697_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block3697=true := adjacent_block_sound 0 (by decide) rawFrame00Block3697 rawFrame00Block3697_adjacent_checked
theorem rawFrame00Block3697_size_checked : (rawFrame00Block3697.size==256)=true := by decide +kernel
theorem rawFrame00Block3697_boundary_checked : decide (rawFrame00Block3696[rawFrame00Block3696.size-1]!.singletonWord < rawFrame00Block3697[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block3697_checked

theorem rawFrame00Block3698_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block3698=true := by decide +kernel
theorem rawFrame00Block3698_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block3698=true := adjacent_block_sound 0 (by decide) rawFrame00Block3698 rawFrame00Block3698_adjacent_checked
theorem rawFrame00Block3698_size_checked : (rawFrame00Block3698.size==256)=true := by decide +kernel
theorem rawFrame00Block3698_boundary_checked : decide (rawFrame00Block3697[rawFrame00Block3697.size-1]!.singletonWord < rawFrame00Block3698[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block3698_checked

theorem rawFrame00Block3699_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block3699=true := by decide +kernel
theorem rawFrame00Block3699_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block3699=true := adjacent_block_sound 0 (by decide) rawFrame00Block3699 rawFrame00Block3699_adjacent_checked
theorem rawFrame00Block3699_size_checked : (rawFrame00Block3699.size==256)=true := by decide +kernel
theorem rawFrame00Block3699_boundary_checked : decide (rawFrame00Block3698[rawFrame00Block3698.size-1]!.singletonWord < rawFrame00Block3699[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block3699_checked

theorem rawFrame00Block3700_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block3700=true := by decide +kernel
theorem rawFrame00Block3700_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block3700=true := adjacent_block_sound 0 (by decide) rawFrame00Block3700 rawFrame00Block3700_adjacent_checked
theorem rawFrame00Block3700_size_checked : (rawFrame00Block3700.size==256)=true := by decide +kernel
theorem rawFrame00Block3700_boundary_checked : decide (rawFrame00Block3699[rawFrame00Block3699.size-1]!.singletonWord < rawFrame00Block3700[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block3700_checked

theorem rawFrame00Block3701_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block3701=true := by decide +kernel
theorem rawFrame00Block3701_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block3701=true := adjacent_block_sound 0 (by decide) rawFrame00Block3701 rawFrame00Block3701_adjacent_checked
theorem rawFrame00Block3701_size_checked : (rawFrame00Block3701.size==256)=true := by decide +kernel
theorem rawFrame00Block3701_boundary_checked : decide (rawFrame00Block3700[rawFrame00Block3700.size-1]!.singletonWord < rawFrame00Block3701[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block3701_checked

theorem rawFrame00Block3702_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block3702=true := by decide +kernel
theorem rawFrame00Block3702_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block3702=true := adjacent_block_sound 0 (by decide) rawFrame00Block3702 rawFrame00Block3702_adjacent_checked
theorem rawFrame00Block3702_size_checked : (rawFrame00Block3702.size==256)=true := by decide +kernel
theorem rawFrame00Block3702_boundary_checked : decide (rawFrame00Block3701[rawFrame00Block3701.size-1]!.singletonWord < rawFrame00Block3702[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block3702_checked

theorem rawFrame00Block3703_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block3703=true := by decide +kernel
theorem rawFrame00Block3703_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block3703=true := adjacent_block_sound 0 (by decide) rawFrame00Block3703 rawFrame00Block3703_adjacent_checked
theorem rawFrame00Block3703_size_checked : (rawFrame00Block3703.size==256)=true := by decide +kernel
theorem rawFrame00Block3703_boundary_checked : decide (rawFrame00Block3702[rawFrame00Block3702.size-1]!.singletonWord < rawFrame00Block3703[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block3703_checked

theorem rawFrame00Block3704_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block3704=true := by decide +kernel
theorem rawFrame00Block3704_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block3704=true := adjacent_block_sound 0 (by decide) rawFrame00Block3704 rawFrame00Block3704_adjacent_checked
theorem rawFrame00Block3704_size_checked : (rawFrame00Block3704.size==256)=true := by decide +kernel
theorem rawFrame00Block3704_boundary_checked : decide (rawFrame00Block3703[rawFrame00Block3703.size-1]!.singletonWord < rawFrame00Block3704[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block3704_checked

theorem rawFrame00Block3705_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block3705=true := by decide +kernel
theorem rawFrame00Block3705_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block3705=true := adjacent_block_sound 0 (by decide) rawFrame00Block3705 rawFrame00Block3705_adjacent_checked
theorem rawFrame00Block3705_size_checked : (rawFrame00Block3705.size==256)=true := by decide +kernel
theorem rawFrame00Block3705_boundary_checked : decide (rawFrame00Block3704[rawFrame00Block3704.size-1]!.singletonWord < rawFrame00Block3705[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block3705_checked

theorem rawFrame00Block3706_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block3706=true := by decide +kernel
theorem rawFrame00Block3706_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block3706=true := adjacent_block_sound 0 (by decide) rawFrame00Block3706 rawFrame00Block3706_adjacent_checked
theorem rawFrame00Block3706_size_checked : (rawFrame00Block3706.size==256)=true := by decide +kernel
theorem rawFrame00Block3706_boundary_checked : decide (rawFrame00Block3705[rawFrame00Block3705.size-1]!.singletonWord < rawFrame00Block3706[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block3706_checked

theorem rawFrame00Block3707_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block3707=true := by decide +kernel
theorem rawFrame00Block3707_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block3707=true := adjacent_block_sound 0 (by decide) rawFrame00Block3707 rawFrame00Block3707_adjacent_checked
theorem rawFrame00Block3707_size_checked : (rawFrame00Block3707.size==256)=true := by decide +kernel
theorem rawFrame00Block3707_boundary_checked : decide (rawFrame00Block3706[rawFrame00Block3706.size-1]!.singletonWord < rawFrame00Block3707[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block3707_checked

theorem rawFrame00Block3708_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block3708=true := by decide +kernel
theorem rawFrame00Block3708_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block3708=true := adjacent_block_sound 0 (by decide) rawFrame00Block3708 rawFrame00Block3708_adjacent_checked
theorem rawFrame00Block3708_size_checked : (rawFrame00Block3708.size==256)=true := by decide +kernel
theorem rawFrame00Block3708_boundary_checked : decide (rawFrame00Block3707[rawFrame00Block3707.size-1]!.singletonWord < rawFrame00Block3708[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block3708_checked

theorem rawFrame00Block3709_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block3709=true := by decide +kernel
theorem rawFrame00Block3709_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block3709=true := adjacent_block_sound 0 (by decide) rawFrame00Block3709 rawFrame00Block3709_adjacent_checked
theorem rawFrame00Block3709_size_checked : (rawFrame00Block3709.size==256)=true := by decide +kernel
theorem rawFrame00Block3709_boundary_checked : decide (rawFrame00Block3708[rawFrame00Block3708.size-1]!.singletonWord < rawFrame00Block3709[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block3709_checked

theorem rawFrame00Block3710_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block3710=true := by decide +kernel
theorem rawFrame00Block3710_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block3710=true := adjacent_block_sound 0 (by decide) rawFrame00Block3710 rawFrame00Block3710_adjacent_checked
theorem rawFrame00Block3710_size_checked : (rawFrame00Block3710.size==256)=true := by decide +kernel
theorem rawFrame00Block3710_boundary_checked : decide (rawFrame00Block3709[rawFrame00Block3709.size-1]!.singletonWord < rawFrame00Block3710[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block3710_checked

theorem rawFrame00Block3711_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block3711=true := by decide +kernel
theorem rawFrame00Block3711_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block3711=true := adjacent_block_sound 0 (by decide) rawFrame00Block3711 rawFrame00Block3711_adjacent_checked
theorem rawFrame00Block3711_size_checked : (rawFrame00Block3711.size==256)=true := by decide +kernel
theorem rawFrame00Block3711_boundary_checked : decide (rawFrame00Block3710[rawFrame00Block3710.size-1]!.singletonWord < rawFrame00Block3711[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block3711_checked

end TanukiP62.RawSyndromeCover.CertificateData
