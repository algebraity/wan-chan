import P_6_2.output_graph_raw_syndrome_cover_verification.Frame00Part116
import P_6_2.output_graph_raw_syndrome_cover_verification.Frames
import P_6_2.output_graph_raw_syndrome_cover_verification.NormalizedTargets
import P_6_2.output_graph_raw_syndrome_cover_verification.Checks
import P_6_2.output_graph_raw_syndrome_cover_verification.AdjacentListEvaluation
import P_6_2.output_graph_raw_syndrome_cover_verification.Frame00Part115
namespace TanukiP62.RawSyndromeCover.CertificateData
open CoordinateSwapEvaluation
set_option maxHeartbeats 0
set_option maxRecDepth 100000

theorem rawFrame00Block3712_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block3712=true := by decide +kernel
theorem rawFrame00Block3712_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block3712=true := adjacent_block_sound 0 (by decide) rawFrame00Block3712 rawFrame00Block3712_adjacent_checked
theorem rawFrame00Block3712_size_checked : (rawFrame00Block3712.size==256)=true := by decide +kernel
theorem rawFrame00Block3712_boundary_checked : decide (rawFrame00Block3711[rawFrame00Block3711.size-1]!.singletonWord < rawFrame00Block3712[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block3712_checked

theorem rawFrame00Block3713_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block3713=true := by decide +kernel
theorem rawFrame00Block3713_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block3713=true := adjacent_block_sound 0 (by decide) rawFrame00Block3713 rawFrame00Block3713_adjacent_checked
theorem rawFrame00Block3713_size_checked : (rawFrame00Block3713.size==256)=true := by decide +kernel
theorem rawFrame00Block3713_boundary_checked : decide (rawFrame00Block3712[rawFrame00Block3712.size-1]!.singletonWord < rawFrame00Block3713[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block3713_checked

theorem rawFrame00Block3714_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block3714=true := by decide +kernel
theorem rawFrame00Block3714_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block3714=true := adjacent_block_sound 0 (by decide) rawFrame00Block3714 rawFrame00Block3714_adjacent_checked
theorem rawFrame00Block3714_size_checked : (rawFrame00Block3714.size==256)=true := by decide +kernel
theorem rawFrame00Block3714_boundary_checked : decide (rawFrame00Block3713[rawFrame00Block3713.size-1]!.singletonWord < rawFrame00Block3714[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block3714_checked

theorem rawFrame00Block3715_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block3715=true := by decide +kernel
theorem rawFrame00Block3715_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block3715=true := adjacent_block_sound 0 (by decide) rawFrame00Block3715 rawFrame00Block3715_adjacent_checked
theorem rawFrame00Block3715_size_checked : (rawFrame00Block3715.size==256)=true := by decide +kernel
theorem rawFrame00Block3715_boundary_checked : decide (rawFrame00Block3714[rawFrame00Block3714.size-1]!.singletonWord < rawFrame00Block3715[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block3715_checked

theorem rawFrame00Block3716_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block3716=true := by decide +kernel
theorem rawFrame00Block3716_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block3716=true := adjacent_block_sound 0 (by decide) rawFrame00Block3716 rawFrame00Block3716_adjacent_checked
theorem rawFrame00Block3716_size_checked : (rawFrame00Block3716.size==256)=true := by decide +kernel
theorem rawFrame00Block3716_boundary_checked : decide (rawFrame00Block3715[rawFrame00Block3715.size-1]!.singletonWord < rawFrame00Block3716[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block3716_checked

theorem rawFrame00Block3717_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block3717=true := by decide +kernel
theorem rawFrame00Block3717_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block3717=true := adjacent_block_sound 0 (by decide) rawFrame00Block3717 rawFrame00Block3717_adjacent_checked
theorem rawFrame00Block3717_size_checked : (rawFrame00Block3717.size==256)=true := by decide +kernel
theorem rawFrame00Block3717_boundary_checked : decide (rawFrame00Block3716[rawFrame00Block3716.size-1]!.singletonWord < rawFrame00Block3717[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block3717_checked

theorem rawFrame00Block3718_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block3718=true := by decide +kernel
theorem rawFrame00Block3718_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block3718=true := adjacent_block_sound 0 (by decide) rawFrame00Block3718 rawFrame00Block3718_adjacent_checked
theorem rawFrame00Block3718_size_checked : (rawFrame00Block3718.size==256)=true := by decide +kernel
theorem rawFrame00Block3718_boundary_checked : decide (rawFrame00Block3717[rawFrame00Block3717.size-1]!.singletonWord < rawFrame00Block3718[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block3718_checked

theorem rawFrame00Block3719_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block3719=true := by decide +kernel
theorem rawFrame00Block3719_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block3719=true := adjacent_block_sound 0 (by decide) rawFrame00Block3719 rawFrame00Block3719_adjacent_checked
theorem rawFrame00Block3719_size_checked : (rawFrame00Block3719.size==256)=true := by decide +kernel
theorem rawFrame00Block3719_boundary_checked : decide (rawFrame00Block3718[rawFrame00Block3718.size-1]!.singletonWord < rawFrame00Block3719[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block3719_checked

theorem rawFrame00Block3720_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block3720=true := by decide +kernel
theorem rawFrame00Block3720_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block3720=true := adjacent_block_sound 0 (by decide) rawFrame00Block3720 rawFrame00Block3720_adjacent_checked
theorem rawFrame00Block3720_size_checked : (rawFrame00Block3720.size==256)=true := by decide +kernel
theorem rawFrame00Block3720_boundary_checked : decide (rawFrame00Block3719[rawFrame00Block3719.size-1]!.singletonWord < rawFrame00Block3720[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block3720_checked

theorem rawFrame00Block3721_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block3721=true := by decide +kernel
theorem rawFrame00Block3721_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block3721=true := adjacent_block_sound 0 (by decide) rawFrame00Block3721 rawFrame00Block3721_adjacent_checked
theorem rawFrame00Block3721_size_checked : (rawFrame00Block3721.size==256)=true := by decide +kernel
theorem rawFrame00Block3721_boundary_checked : decide (rawFrame00Block3720[rawFrame00Block3720.size-1]!.singletonWord < rawFrame00Block3721[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block3721_checked

theorem rawFrame00Block3722_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block3722=true := by decide +kernel
theorem rawFrame00Block3722_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block3722=true := adjacent_block_sound 0 (by decide) rawFrame00Block3722 rawFrame00Block3722_adjacent_checked
theorem rawFrame00Block3722_size_checked : (rawFrame00Block3722.size==256)=true := by decide +kernel
theorem rawFrame00Block3722_boundary_checked : decide (rawFrame00Block3721[rawFrame00Block3721.size-1]!.singletonWord < rawFrame00Block3722[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block3722_checked

theorem rawFrame00Block3723_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block3723=true := by decide +kernel
theorem rawFrame00Block3723_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block3723=true := adjacent_block_sound 0 (by decide) rawFrame00Block3723 rawFrame00Block3723_adjacent_checked
theorem rawFrame00Block3723_size_checked : (rawFrame00Block3723.size==256)=true := by decide +kernel
theorem rawFrame00Block3723_boundary_checked : decide (rawFrame00Block3722[rawFrame00Block3722.size-1]!.singletonWord < rawFrame00Block3723[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block3723_checked

theorem rawFrame00Block3724_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block3724=true := by decide +kernel
theorem rawFrame00Block3724_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block3724=true := adjacent_block_sound 0 (by decide) rawFrame00Block3724 rawFrame00Block3724_adjacent_checked
theorem rawFrame00Block3724_size_checked : (rawFrame00Block3724.size==256)=true := by decide +kernel
theorem rawFrame00Block3724_boundary_checked : decide (rawFrame00Block3723[rawFrame00Block3723.size-1]!.singletonWord < rawFrame00Block3724[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block3724_checked

theorem rawFrame00Block3725_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block3725=true := by decide +kernel
theorem rawFrame00Block3725_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block3725=true := adjacent_block_sound 0 (by decide) rawFrame00Block3725 rawFrame00Block3725_adjacent_checked
theorem rawFrame00Block3725_size_checked : (rawFrame00Block3725.size==256)=true := by decide +kernel
theorem rawFrame00Block3725_boundary_checked : decide (rawFrame00Block3724[rawFrame00Block3724.size-1]!.singletonWord < rawFrame00Block3725[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block3725_checked

theorem rawFrame00Block3726_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block3726=true := by decide +kernel
theorem rawFrame00Block3726_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block3726=true := adjacent_block_sound 0 (by decide) rawFrame00Block3726 rawFrame00Block3726_adjacent_checked
theorem rawFrame00Block3726_size_checked : (rawFrame00Block3726.size==256)=true := by decide +kernel
theorem rawFrame00Block3726_boundary_checked : decide (rawFrame00Block3725[rawFrame00Block3725.size-1]!.singletonWord < rawFrame00Block3726[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block3726_checked

theorem rawFrame00Block3727_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block3727=true := by decide +kernel
theorem rawFrame00Block3727_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block3727=true := adjacent_block_sound 0 (by decide) rawFrame00Block3727 rawFrame00Block3727_adjacent_checked
theorem rawFrame00Block3727_size_checked : (rawFrame00Block3727.size==256)=true := by decide +kernel
theorem rawFrame00Block3727_boundary_checked : decide (rawFrame00Block3726[rawFrame00Block3726.size-1]!.singletonWord < rawFrame00Block3727[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block3727_checked

theorem rawFrame00Block3728_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block3728=true := by decide +kernel
theorem rawFrame00Block3728_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block3728=true := adjacent_block_sound 0 (by decide) rawFrame00Block3728 rawFrame00Block3728_adjacent_checked
theorem rawFrame00Block3728_size_checked : (rawFrame00Block3728.size==256)=true := by decide +kernel
theorem rawFrame00Block3728_boundary_checked : decide (rawFrame00Block3727[rawFrame00Block3727.size-1]!.singletonWord < rawFrame00Block3728[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block3728_checked

theorem rawFrame00Block3729_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block3729=true := by decide +kernel
theorem rawFrame00Block3729_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block3729=true := adjacent_block_sound 0 (by decide) rawFrame00Block3729 rawFrame00Block3729_adjacent_checked
theorem rawFrame00Block3729_size_checked : (rawFrame00Block3729.size==256)=true := by decide +kernel
theorem rawFrame00Block3729_boundary_checked : decide (rawFrame00Block3728[rawFrame00Block3728.size-1]!.singletonWord < rawFrame00Block3729[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block3729_checked

theorem rawFrame00Block3730_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block3730=true := by decide +kernel
theorem rawFrame00Block3730_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block3730=true := adjacent_block_sound 0 (by decide) rawFrame00Block3730 rawFrame00Block3730_adjacent_checked
theorem rawFrame00Block3730_size_checked : (rawFrame00Block3730.size==256)=true := by decide +kernel
theorem rawFrame00Block3730_boundary_checked : decide (rawFrame00Block3729[rawFrame00Block3729.size-1]!.singletonWord < rawFrame00Block3730[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block3730_checked

theorem rawFrame00Block3731_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block3731=true := by decide +kernel
theorem rawFrame00Block3731_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block3731=true := adjacent_block_sound 0 (by decide) rawFrame00Block3731 rawFrame00Block3731_adjacent_checked
theorem rawFrame00Block3731_size_checked : (rawFrame00Block3731.size==256)=true := by decide +kernel
theorem rawFrame00Block3731_boundary_checked : decide (rawFrame00Block3730[rawFrame00Block3730.size-1]!.singletonWord < rawFrame00Block3731[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block3731_checked

theorem rawFrame00Block3732_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block3732=true := by decide +kernel
theorem rawFrame00Block3732_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block3732=true := adjacent_block_sound 0 (by decide) rawFrame00Block3732 rawFrame00Block3732_adjacent_checked
theorem rawFrame00Block3732_size_checked : (rawFrame00Block3732.size==256)=true := by decide +kernel
theorem rawFrame00Block3732_boundary_checked : decide (rawFrame00Block3731[rawFrame00Block3731.size-1]!.singletonWord < rawFrame00Block3732[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block3732_checked

theorem rawFrame00Block3733_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block3733=true := by decide +kernel
theorem rawFrame00Block3733_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block3733=true := adjacent_block_sound 0 (by decide) rawFrame00Block3733 rawFrame00Block3733_adjacent_checked
theorem rawFrame00Block3733_size_checked : (rawFrame00Block3733.size==256)=true := by decide +kernel
theorem rawFrame00Block3733_boundary_checked : decide (rawFrame00Block3732[rawFrame00Block3732.size-1]!.singletonWord < rawFrame00Block3733[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block3733_checked

theorem rawFrame00Block3734_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block3734=true := by decide +kernel
theorem rawFrame00Block3734_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block3734=true := adjacent_block_sound 0 (by decide) rawFrame00Block3734 rawFrame00Block3734_adjacent_checked
theorem rawFrame00Block3734_size_checked : (rawFrame00Block3734.size==256)=true := by decide +kernel
theorem rawFrame00Block3734_boundary_checked : decide (rawFrame00Block3733[rawFrame00Block3733.size-1]!.singletonWord < rawFrame00Block3734[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block3734_checked

theorem rawFrame00Block3735_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block3735=true := by decide +kernel
theorem rawFrame00Block3735_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block3735=true := adjacent_block_sound 0 (by decide) rawFrame00Block3735 rawFrame00Block3735_adjacent_checked
theorem rawFrame00Block3735_size_checked : (rawFrame00Block3735.size==256)=true := by decide +kernel
theorem rawFrame00Block3735_boundary_checked : decide (rawFrame00Block3734[rawFrame00Block3734.size-1]!.singletonWord < rawFrame00Block3735[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block3735_checked

theorem rawFrame00Block3736_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block3736=true := by decide +kernel
theorem rawFrame00Block3736_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block3736=true := adjacent_block_sound 0 (by decide) rawFrame00Block3736 rawFrame00Block3736_adjacent_checked
theorem rawFrame00Block3736_size_checked : (rawFrame00Block3736.size==256)=true := by decide +kernel
theorem rawFrame00Block3736_boundary_checked : decide (rawFrame00Block3735[rawFrame00Block3735.size-1]!.singletonWord < rawFrame00Block3736[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block3736_checked

theorem rawFrame00Block3737_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block3737=true := by decide +kernel
theorem rawFrame00Block3737_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block3737=true := adjacent_block_sound 0 (by decide) rawFrame00Block3737 rawFrame00Block3737_adjacent_checked
theorem rawFrame00Block3737_size_checked : (rawFrame00Block3737.size==256)=true := by decide +kernel
theorem rawFrame00Block3737_boundary_checked : decide (rawFrame00Block3736[rawFrame00Block3736.size-1]!.singletonWord < rawFrame00Block3737[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block3737_checked

theorem rawFrame00Block3738_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block3738=true := by decide +kernel
theorem rawFrame00Block3738_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block3738=true := adjacent_block_sound 0 (by decide) rawFrame00Block3738 rawFrame00Block3738_adjacent_checked
theorem rawFrame00Block3738_size_checked : (rawFrame00Block3738.size==256)=true := by decide +kernel
theorem rawFrame00Block3738_boundary_checked : decide (rawFrame00Block3737[rawFrame00Block3737.size-1]!.singletonWord < rawFrame00Block3738[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block3738_checked

theorem rawFrame00Block3739_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block3739=true := by decide +kernel
theorem rawFrame00Block3739_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block3739=true := adjacent_block_sound 0 (by decide) rawFrame00Block3739 rawFrame00Block3739_adjacent_checked
theorem rawFrame00Block3739_size_checked : (rawFrame00Block3739.size==256)=true := by decide +kernel
theorem rawFrame00Block3739_boundary_checked : decide (rawFrame00Block3738[rawFrame00Block3738.size-1]!.singletonWord < rawFrame00Block3739[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block3739_checked

theorem rawFrame00Block3740_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block3740=true := by decide +kernel
theorem rawFrame00Block3740_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block3740=true := adjacent_block_sound 0 (by decide) rawFrame00Block3740 rawFrame00Block3740_adjacent_checked
theorem rawFrame00Block3740_size_checked : (rawFrame00Block3740.size==256)=true := by decide +kernel
theorem rawFrame00Block3740_boundary_checked : decide (rawFrame00Block3739[rawFrame00Block3739.size-1]!.singletonWord < rawFrame00Block3740[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block3740_checked

theorem rawFrame00Block3741_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block3741=true := by decide +kernel
theorem rawFrame00Block3741_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block3741=true := adjacent_block_sound 0 (by decide) rawFrame00Block3741 rawFrame00Block3741_adjacent_checked
theorem rawFrame00Block3741_size_checked : (rawFrame00Block3741.size==256)=true := by decide +kernel
theorem rawFrame00Block3741_boundary_checked : decide (rawFrame00Block3740[rawFrame00Block3740.size-1]!.singletonWord < rawFrame00Block3741[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block3741_checked

theorem rawFrame00Block3742_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block3742=true := by decide +kernel
theorem rawFrame00Block3742_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block3742=true := adjacent_block_sound 0 (by decide) rawFrame00Block3742 rawFrame00Block3742_adjacent_checked
theorem rawFrame00Block3742_size_checked : (rawFrame00Block3742.size==256)=true := by decide +kernel
theorem rawFrame00Block3742_boundary_checked : decide (rawFrame00Block3741[rawFrame00Block3741.size-1]!.singletonWord < rawFrame00Block3742[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block3742_checked

theorem rawFrame00Block3743_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block3743=true := by decide +kernel
theorem rawFrame00Block3743_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block3743=true := adjacent_block_sound 0 (by decide) rawFrame00Block3743 rawFrame00Block3743_adjacent_checked
theorem rawFrame00Block3743_size_checked : (rawFrame00Block3743.size==256)=true := by decide +kernel
theorem rawFrame00Block3743_boundary_checked : decide (rawFrame00Block3742[rawFrame00Block3742.size-1]!.singletonWord < rawFrame00Block3743[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block3743_checked

end TanukiP62.RawSyndromeCover.CertificateData
