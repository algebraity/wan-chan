import P_6_2.output_graph_raw_syndrome_cover_verification.Frame00Part117
import P_6_2.output_graph_raw_syndrome_cover_verification.Frames
import P_6_2.output_graph_raw_syndrome_cover_verification.NormalizedTargets
import P_6_2.output_graph_raw_syndrome_cover_verification.Checks
import P_6_2.output_graph_raw_syndrome_cover_verification.AdjacentListEvaluation
import P_6_2.output_graph_raw_syndrome_cover_verification.Frame00Part116
namespace TanukiP62.RawSyndromeCover.CertificateData
open CoordinateSwapEvaluation
set_option maxHeartbeats 0
set_option maxRecDepth 100000

theorem rawFrame00Block3744_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block3744=true := by decide +kernel
theorem rawFrame00Block3744_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block3744=true := adjacent_block_sound 0 (by decide) rawFrame00Block3744 rawFrame00Block3744_adjacent_checked
theorem rawFrame00Block3744_size_checked : (rawFrame00Block3744.size==256)=true := by decide +kernel
theorem rawFrame00Block3744_boundary_checked : decide (rawFrame00Block3743[rawFrame00Block3743.size-1]!.singletonWord < rawFrame00Block3744[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block3744_checked

theorem rawFrame00Block3745_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block3745=true := by decide +kernel
theorem rawFrame00Block3745_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block3745=true := adjacent_block_sound 0 (by decide) rawFrame00Block3745 rawFrame00Block3745_adjacent_checked
theorem rawFrame00Block3745_size_checked : (rawFrame00Block3745.size==256)=true := by decide +kernel
theorem rawFrame00Block3745_boundary_checked : decide (rawFrame00Block3744[rawFrame00Block3744.size-1]!.singletonWord < rawFrame00Block3745[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block3745_checked

theorem rawFrame00Block3746_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block3746=true := by decide +kernel
theorem rawFrame00Block3746_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block3746=true := adjacent_block_sound 0 (by decide) rawFrame00Block3746 rawFrame00Block3746_adjacent_checked
theorem rawFrame00Block3746_size_checked : (rawFrame00Block3746.size==256)=true := by decide +kernel
theorem rawFrame00Block3746_boundary_checked : decide (rawFrame00Block3745[rawFrame00Block3745.size-1]!.singletonWord < rawFrame00Block3746[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block3746_checked

theorem rawFrame00Block3747_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block3747=true := by decide +kernel
theorem rawFrame00Block3747_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block3747=true := adjacent_block_sound 0 (by decide) rawFrame00Block3747 rawFrame00Block3747_adjacent_checked
theorem rawFrame00Block3747_size_checked : (rawFrame00Block3747.size==256)=true := by decide +kernel
theorem rawFrame00Block3747_boundary_checked : decide (rawFrame00Block3746[rawFrame00Block3746.size-1]!.singletonWord < rawFrame00Block3747[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block3747_checked

theorem rawFrame00Block3748_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block3748=true := by decide +kernel
theorem rawFrame00Block3748_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block3748=true := adjacent_block_sound 0 (by decide) rawFrame00Block3748 rawFrame00Block3748_adjacent_checked
theorem rawFrame00Block3748_size_checked : (rawFrame00Block3748.size==256)=true := by decide +kernel
theorem rawFrame00Block3748_boundary_checked : decide (rawFrame00Block3747[rawFrame00Block3747.size-1]!.singletonWord < rawFrame00Block3748[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block3748_checked

theorem rawFrame00Block3749_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block3749=true := by decide +kernel
theorem rawFrame00Block3749_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block3749=true := adjacent_block_sound 0 (by decide) rawFrame00Block3749 rawFrame00Block3749_adjacent_checked
theorem rawFrame00Block3749_size_checked : (rawFrame00Block3749.size==256)=true := by decide +kernel
theorem rawFrame00Block3749_boundary_checked : decide (rawFrame00Block3748[rawFrame00Block3748.size-1]!.singletonWord < rawFrame00Block3749[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block3749_checked

theorem rawFrame00Block3750_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block3750=true := by decide +kernel
theorem rawFrame00Block3750_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block3750=true := adjacent_block_sound 0 (by decide) rawFrame00Block3750 rawFrame00Block3750_adjacent_checked
theorem rawFrame00Block3750_size_checked : (rawFrame00Block3750.size==256)=true := by decide +kernel
theorem rawFrame00Block3750_boundary_checked : decide (rawFrame00Block3749[rawFrame00Block3749.size-1]!.singletonWord < rawFrame00Block3750[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block3750_checked

theorem rawFrame00Block3751_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block3751=true := by decide +kernel
theorem rawFrame00Block3751_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block3751=true := adjacent_block_sound 0 (by decide) rawFrame00Block3751 rawFrame00Block3751_adjacent_checked
theorem rawFrame00Block3751_size_checked : (rawFrame00Block3751.size==256)=true := by decide +kernel
theorem rawFrame00Block3751_boundary_checked : decide (rawFrame00Block3750[rawFrame00Block3750.size-1]!.singletonWord < rawFrame00Block3751[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block3751_checked

theorem rawFrame00Block3752_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block3752=true := by decide +kernel
theorem rawFrame00Block3752_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block3752=true := adjacent_block_sound 0 (by decide) rawFrame00Block3752 rawFrame00Block3752_adjacent_checked
theorem rawFrame00Block3752_size_checked : (rawFrame00Block3752.size==256)=true := by decide +kernel
theorem rawFrame00Block3752_boundary_checked : decide (rawFrame00Block3751[rawFrame00Block3751.size-1]!.singletonWord < rawFrame00Block3752[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block3752_checked

theorem rawFrame00Block3753_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block3753=true := by decide +kernel
theorem rawFrame00Block3753_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block3753=true := adjacent_block_sound 0 (by decide) rawFrame00Block3753 rawFrame00Block3753_adjacent_checked
theorem rawFrame00Block3753_size_checked : (rawFrame00Block3753.size==256)=true := by decide +kernel
theorem rawFrame00Block3753_boundary_checked : decide (rawFrame00Block3752[rawFrame00Block3752.size-1]!.singletonWord < rawFrame00Block3753[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block3753_checked

theorem rawFrame00Block3754_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block3754=true := by decide +kernel
theorem rawFrame00Block3754_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block3754=true := adjacent_block_sound 0 (by decide) rawFrame00Block3754 rawFrame00Block3754_adjacent_checked
theorem rawFrame00Block3754_size_checked : (rawFrame00Block3754.size==256)=true := by decide +kernel
theorem rawFrame00Block3754_boundary_checked : decide (rawFrame00Block3753[rawFrame00Block3753.size-1]!.singletonWord < rawFrame00Block3754[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block3754_checked

theorem rawFrame00Block3755_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block3755=true := by decide +kernel
theorem rawFrame00Block3755_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block3755=true := adjacent_block_sound 0 (by decide) rawFrame00Block3755 rawFrame00Block3755_adjacent_checked
theorem rawFrame00Block3755_size_checked : (rawFrame00Block3755.size==256)=true := by decide +kernel
theorem rawFrame00Block3755_boundary_checked : decide (rawFrame00Block3754[rawFrame00Block3754.size-1]!.singletonWord < rawFrame00Block3755[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block3755_checked

theorem rawFrame00Block3756_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block3756=true := by decide +kernel
theorem rawFrame00Block3756_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block3756=true := adjacent_block_sound 0 (by decide) rawFrame00Block3756 rawFrame00Block3756_adjacent_checked
theorem rawFrame00Block3756_size_checked : (rawFrame00Block3756.size==256)=true := by decide +kernel
theorem rawFrame00Block3756_boundary_checked : decide (rawFrame00Block3755[rawFrame00Block3755.size-1]!.singletonWord < rawFrame00Block3756[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block3756_checked

theorem rawFrame00Block3757_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block3757=true := by decide +kernel
theorem rawFrame00Block3757_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block3757=true := adjacent_block_sound 0 (by decide) rawFrame00Block3757 rawFrame00Block3757_adjacent_checked
theorem rawFrame00Block3757_size_checked : (rawFrame00Block3757.size==256)=true := by decide +kernel
theorem rawFrame00Block3757_boundary_checked : decide (rawFrame00Block3756[rawFrame00Block3756.size-1]!.singletonWord < rawFrame00Block3757[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block3757_checked

theorem rawFrame00Block3758_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block3758=true := by decide +kernel
theorem rawFrame00Block3758_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block3758=true := adjacent_block_sound 0 (by decide) rawFrame00Block3758 rawFrame00Block3758_adjacent_checked
theorem rawFrame00Block3758_size_checked : (rawFrame00Block3758.size==256)=true := by decide +kernel
theorem rawFrame00Block3758_boundary_checked : decide (rawFrame00Block3757[rawFrame00Block3757.size-1]!.singletonWord < rawFrame00Block3758[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block3758_checked

theorem rawFrame00Block3759_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block3759=true := by decide +kernel
theorem rawFrame00Block3759_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block3759=true := adjacent_block_sound 0 (by decide) rawFrame00Block3759 rawFrame00Block3759_adjacent_checked
theorem rawFrame00Block3759_size_checked : (rawFrame00Block3759.size==256)=true := by decide +kernel
theorem rawFrame00Block3759_boundary_checked : decide (rawFrame00Block3758[rawFrame00Block3758.size-1]!.singletonWord < rawFrame00Block3759[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block3759_checked

theorem rawFrame00Block3760_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block3760=true := by decide +kernel
theorem rawFrame00Block3760_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block3760=true := adjacent_block_sound 0 (by decide) rawFrame00Block3760 rawFrame00Block3760_adjacent_checked
theorem rawFrame00Block3760_size_checked : (rawFrame00Block3760.size==256)=true := by decide +kernel
theorem rawFrame00Block3760_boundary_checked : decide (rawFrame00Block3759[rawFrame00Block3759.size-1]!.singletonWord < rawFrame00Block3760[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block3760_checked

theorem rawFrame00Block3761_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block3761=true := by decide +kernel
theorem rawFrame00Block3761_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block3761=true := adjacent_block_sound 0 (by decide) rawFrame00Block3761 rawFrame00Block3761_adjacent_checked
theorem rawFrame00Block3761_size_checked : (rawFrame00Block3761.size==256)=true := by decide +kernel
theorem rawFrame00Block3761_boundary_checked : decide (rawFrame00Block3760[rawFrame00Block3760.size-1]!.singletonWord < rawFrame00Block3761[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block3761_checked

theorem rawFrame00Block3762_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block3762=true := by decide +kernel
theorem rawFrame00Block3762_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block3762=true := adjacent_block_sound 0 (by decide) rawFrame00Block3762 rawFrame00Block3762_adjacent_checked
theorem rawFrame00Block3762_size_checked : (rawFrame00Block3762.size==256)=true := by decide +kernel
theorem rawFrame00Block3762_boundary_checked : decide (rawFrame00Block3761[rawFrame00Block3761.size-1]!.singletonWord < rawFrame00Block3762[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block3762_checked

theorem rawFrame00Block3763_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block3763=true := by decide +kernel
theorem rawFrame00Block3763_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block3763=true := adjacent_block_sound 0 (by decide) rawFrame00Block3763 rawFrame00Block3763_adjacent_checked
theorem rawFrame00Block3763_size_checked : (rawFrame00Block3763.size==256)=true := by decide +kernel
theorem rawFrame00Block3763_boundary_checked : decide (rawFrame00Block3762[rawFrame00Block3762.size-1]!.singletonWord < rawFrame00Block3763[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block3763_checked

theorem rawFrame00Block3764_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block3764=true := by decide +kernel
theorem rawFrame00Block3764_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block3764=true := adjacent_block_sound 0 (by decide) rawFrame00Block3764 rawFrame00Block3764_adjacent_checked
theorem rawFrame00Block3764_size_checked : (rawFrame00Block3764.size==256)=true := by decide +kernel
theorem rawFrame00Block3764_boundary_checked : decide (rawFrame00Block3763[rawFrame00Block3763.size-1]!.singletonWord < rawFrame00Block3764[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block3764_checked

theorem rawFrame00Block3765_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block3765=true := by decide +kernel
theorem rawFrame00Block3765_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block3765=true := adjacent_block_sound 0 (by decide) rawFrame00Block3765 rawFrame00Block3765_adjacent_checked
theorem rawFrame00Block3765_size_checked : (rawFrame00Block3765.size==256)=true := by decide +kernel
theorem rawFrame00Block3765_boundary_checked : decide (rawFrame00Block3764[rawFrame00Block3764.size-1]!.singletonWord < rawFrame00Block3765[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block3765_checked

theorem rawFrame00Block3766_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block3766=true := by decide +kernel
theorem rawFrame00Block3766_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block3766=true := adjacent_block_sound 0 (by decide) rawFrame00Block3766 rawFrame00Block3766_adjacent_checked
theorem rawFrame00Block3766_size_checked : (rawFrame00Block3766.size==256)=true := by decide +kernel
theorem rawFrame00Block3766_boundary_checked : decide (rawFrame00Block3765[rawFrame00Block3765.size-1]!.singletonWord < rawFrame00Block3766[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block3766_checked

theorem rawFrame00Block3767_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block3767=true := by decide +kernel
theorem rawFrame00Block3767_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block3767=true := adjacent_block_sound 0 (by decide) rawFrame00Block3767 rawFrame00Block3767_adjacent_checked
theorem rawFrame00Block3767_size_checked : (rawFrame00Block3767.size==256)=true := by decide +kernel
theorem rawFrame00Block3767_boundary_checked : decide (rawFrame00Block3766[rawFrame00Block3766.size-1]!.singletonWord < rawFrame00Block3767[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block3767_checked

theorem rawFrame00Block3768_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block3768=true := by decide +kernel
theorem rawFrame00Block3768_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block3768=true := adjacent_block_sound 0 (by decide) rawFrame00Block3768 rawFrame00Block3768_adjacent_checked
theorem rawFrame00Block3768_size_checked : (rawFrame00Block3768.size==256)=true := by decide +kernel
theorem rawFrame00Block3768_boundary_checked : decide (rawFrame00Block3767[rawFrame00Block3767.size-1]!.singletonWord < rawFrame00Block3768[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block3768_checked

theorem rawFrame00Block3769_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block3769=true := by decide +kernel
theorem rawFrame00Block3769_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block3769=true := adjacent_block_sound 0 (by decide) rawFrame00Block3769 rawFrame00Block3769_adjacent_checked
theorem rawFrame00Block3769_size_checked : (rawFrame00Block3769.size==256)=true := by decide +kernel
theorem rawFrame00Block3769_boundary_checked : decide (rawFrame00Block3768[rawFrame00Block3768.size-1]!.singletonWord < rawFrame00Block3769[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block3769_checked

theorem rawFrame00Block3770_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block3770=true := by decide +kernel
theorem rawFrame00Block3770_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block3770=true := adjacent_block_sound 0 (by decide) rawFrame00Block3770 rawFrame00Block3770_adjacent_checked
theorem rawFrame00Block3770_size_checked : (rawFrame00Block3770.size==256)=true := by decide +kernel
theorem rawFrame00Block3770_boundary_checked : decide (rawFrame00Block3769[rawFrame00Block3769.size-1]!.singletonWord < rawFrame00Block3770[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block3770_checked

theorem rawFrame00Block3771_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block3771=true := by decide +kernel
theorem rawFrame00Block3771_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block3771=true := adjacent_block_sound 0 (by decide) rawFrame00Block3771 rawFrame00Block3771_adjacent_checked
theorem rawFrame00Block3771_size_checked : (rawFrame00Block3771.size==256)=true := by decide +kernel
theorem rawFrame00Block3771_boundary_checked : decide (rawFrame00Block3770[rawFrame00Block3770.size-1]!.singletonWord < rawFrame00Block3771[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block3771_checked

theorem rawFrame00Block3772_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block3772=true := by decide +kernel
theorem rawFrame00Block3772_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block3772=true := adjacent_block_sound 0 (by decide) rawFrame00Block3772 rawFrame00Block3772_adjacent_checked
theorem rawFrame00Block3772_size_checked : (rawFrame00Block3772.size==256)=true := by decide +kernel
theorem rawFrame00Block3772_boundary_checked : decide (rawFrame00Block3771[rawFrame00Block3771.size-1]!.singletonWord < rawFrame00Block3772[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block3772_checked

theorem rawFrame00Block3773_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block3773=true := by decide +kernel
theorem rawFrame00Block3773_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block3773=true := adjacent_block_sound 0 (by decide) rawFrame00Block3773 rawFrame00Block3773_adjacent_checked
theorem rawFrame00Block3773_size_checked : (rawFrame00Block3773.size==256)=true := by decide +kernel
theorem rawFrame00Block3773_boundary_checked : decide (rawFrame00Block3772[rawFrame00Block3772.size-1]!.singletonWord < rawFrame00Block3773[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block3773_checked

theorem rawFrame00Block3774_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block3774=true := by decide +kernel
theorem rawFrame00Block3774_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block3774=true := adjacent_block_sound 0 (by decide) rawFrame00Block3774 rawFrame00Block3774_adjacent_checked
theorem rawFrame00Block3774_size_checked : (rawFrame00Block3774.size==256)=true := by decide +kernel
theorem rawFrame00Block3774_boundary_checked : decide (rawFrame00Block3773[rawFrame00Block3773.size-1]!.singletonWord < rawFrame00Block3774[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block3774_checked

theorem rawFrame00Block3775_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block3775=true := by decide +kernel
theorem rawFrame00Block3775_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block3775=true := adjacent_block_sound 0 (by decide) rawFrame00Block3775 rawFrame00Block3775_adjacent_checked
theorem rawFrame00Block3775_size_checked : (rawFrame00Block3775.size==256)=true := by decide +kernel
theorem rawFrame00Block3775_boundary_checked : decide (rawFrame00Block3774[rawFrame00Block3774.size-1]!.singletonWord < rawFrame00Block3775[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block3775_checked

end TanukiP62.RawSyndromeCover.CertificateData
