import P_6_2.output_graph_raw_syndrome_cover_verification.Frame00Part114
import P_6_2.output_graph_raw_syndrome_cover_verification.Frames
import P_6_2.output_graph_raw_syndrome_cover_verification.NormalizedTargets
import P_6_2.output_graph_raw_syndrome_cover_verification.Checks
import P_6_2.output_graph_raw_syndrome_cover_verification.AdjacentListEvaluation
import P_6_2.output_graph_raw_syndrome_cover_verification.Frame00Part113
namespace TanukiP62.RawSyndromeCover.CertificateData
open CoordinateSwapEvaluation
set_option maxHeartbeats 0
set_option maxRecDepth 100000

theorem rawFrame00Block3648_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block3648=true := by decide +kernel
theorem rawFrame00Block3648_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block3648=true := adjacent_block_sound 0 (by decide) rawFrame00Block3648 rawFrame00Block3648_adjacent_checked
theorem rawFrame00Block3648_size_checked : (rawFrame00Block3648.size==256)=true := by decide +kernel
theorem rawFrame00Block3648_boundary_checked : decide (rawFrame00Block3647[rawFrame00Block3647.size-1]!.singletonWord < rawFrame00Block3648[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block3648_checked

theorem rawFrame00Block3649_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block3649=true := by decide +kernel
theorem rawFrame00Block3649_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block3649=true := adjacent_block_sound 0 (by decide) rawFrame00Block3649 rawFrame00Block3649_adjacent_checked
theorem rawFrame00Block3649_size_checked : (rawFrame00Block3649.size==256)=true := by decide +kernel
theorem rawFrame00Block3649_boundary_checked : decide (rawFrame00Block3648[rawFrame00Block3648.size-1]!.singletonWord < rawFrame00Block3649[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block3649_checked

theorem rawFrame00Block3650_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block3650=true := by decide +kernel
theorem rawFrame00Block3650_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block3650=true := adjacent_block_sound 0 (by decide) rawFrame00Block3650 rawFrame00Block3650_adjacent_checked
theorem rawFrame00Block3650_size_checked : (rawFrame00Block3650.size==256)=true := by decide +kernel
theorem rawFrame00Block3650_boundary_checked : decide (rawFrame00Block3649[rawFrame00Block3649.size-1]!.singletonWord < rawFrame00Block3650[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block3650_checked

theorem rawFrame00Block3651_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block3651=true := by decide +kernel
theorem rawFrame00Block3651_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block3651=true := adjacent_block_sound 0 (by decide) rawFrame00Block3651 rawFrame00Block3651_adjacent_checked
theorem rawFrame00Block3651_size_checked : (rawFrame00Block3651.size==256)=true := by decide +kernel
theorem rawFrame00Block3651_boundary_checked : decide (rawFrame00Block3650[rawFrame00Block3650.size-1]!.singletonWord < rawFrame00Block3651[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block3651_checked

theorem rawFrame00Block3652_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block3652=true := by decide +kernel
theorem rawFrame00Block3652_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block3652=true := adjacent_block_sound 0 (by decide) rawFrame00Block3652 rawFrame00Block3652_adjacent_checked
theorem rawFrame00Block3652_size_checked : (rawFrame00Block3652.size==256)=true := by decide +kernel
theorem rawFrame00Block3652_boundary_checked : decide (rawFrame00Block3651[rawFrame00Block3651.size-1]!.singletonWord < rawFrame00Block3652[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block3652_checked

theorem rawFrame00Block3653_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block3653=true := by decide +kernel
theorem rawFrame00Block3653_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block3653=true := adjacent_block_sound 0 (by decide) rawFrame00Block3653 rawFrame00Block3653_adjacent_checked
theorem rawFrame00Block3653_size_checked : (rawFrame00Block3653.size==256)=true := by decide +kernel
theorem rawFrame00Block3653_boundary_checked : decide (rawFrame00Block3652[rawFrame00Block3652.size-1]!.singletonWord < rawFrame00Block3653[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block3653_checked

theorem rawFrame00Block3654_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block3654=true := by decide +kernel
theorem rawFrame00Block3654_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block3654=true := adjacent_block_sound 0 (by decide) rawFrame00Block3654 rawFrame00Block3654_adjacent_checked
theorem rawFrame00Block3654_size_checked : (rawFrame00Block3654.size==256)=true := by decide +kernel
theorem rawFrame00Block3654_boundary_checked : decide (rawFrame00Block3653[rawFrame00Block3653.size-1]!.singletonWord < rawFrame00Block3654[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block3654_checked

theorem rawFrame00Block3655_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block3655=true := by decide +kernel
theorem rawFrame00Block3655_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block3655=true := adjacent_block_sound 0 (by decide) rawFrame00Block3655 rawFrame00Block3655_adjacent_checked
theorem rawFrame00Block3655_size_checked : (rawFrame00Block3655.size==256)=true := by decide +kernel
theorem rawFrame00Block3655_boundary_checked : decide (rawFrame00Block3654[rawFrame00Block3654.size-1]!.singletonWord < rawFrame00Block3655[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block3655_checked

theorem rawFrame00Block3656_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block3656=true := by decide +kernel
theorem rawFrame00Block3656_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block3656=true := adjacent_block_sound 0 (by decide) rawFrame00Block3656 rawFrame00Block3656_adjacent_checked
theorem rawFrame00Block3656_size_checked : (rawFrame00Block3656.size==256)=true := by decide +kernel
theorem rawFrame00Block3656_boundary_checked : decide (rawFrame00Block3655[rawFrame00Block3655.size-1]!.singletonWord < rawFrame00Block3656[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block3656_checked

theorem rawFrame00Block3657_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block3657=true := by decide +kernel
theorem rawFrame00Block3657_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block3657=true := adjacent_block_sound 0 (by decide) rawFrame00Block3657 rawFrame00Block3657_adjacent_checked
theorem rawFrame00Block3657_size_checked : (rawFrame00Block3657.size==256)=true := by decide +kernel
theorem rawFrame00Block3657_boundary_checked : decide (rawFrame00Block3656[rawFrame00Block3656.size-1]!.singletonWord < rawFrame00Block3657[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block3657_checked

theorem rawFrame00Block3658_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block3658=true := by decide +kernel
theorem rawFrame00Block3658_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block3658=true := adjacent_block_sound 0 (by decide) rawFrame00Block3658 rawFrame00Block3658_adjacent_checked
theorem rawFrame00Block3658_size_checked : (rawFrame00Block3658.size==256)=true := by decide +kernel
theorem rawFrame00Block3658_boundary_checked : decide (rawFrame00Block3657[rawFrame00Block3657.size-1]!.singletonWord < rawFrame00Block3658[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block3658_checked

theorem rawFrame00Block3659_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block3659=true := by decide +kernel
theorem rawFrame00Block3659_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block3659=true := adjacent_block_sound 0 (by decide) rawFrame00Block3659 rawFrame00Block3659_adjacent_checked
theorem rawFrame00Block3659_size_checked : (rawFrame00Block3659.size==256)=true := by decide +kernel
theorem rawFrame00Block3659_boundary_checked : decide (rawFrame00Block3658[rawFrame00Block3658.size-1]!.singletonWord < rawFrame00Block3659[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block3659_checked

theorem rawFrame00Block3660_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block3660=true := by decide +kernel
theorem rawFrame00Block3660_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block3660=true := adjacent_block_sound 0 (by decide) rawFrame00Block3660 rawFrame00Block3660_adjacent_checked
theorem rawFrame00Block3660_size_checked : (rawFrame00Block3660.size==256)=true := by decide +kernel
theorem rawFrame00Block3660_boundary_checked : decide (rawFrame00Block3659[rawFrame00Block3659.size-1]!.singletonWord < rawFrame00Block3660[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block3660_checked

theorem rawFrame00Block3661_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block3661=true := by decide +kernel
theorem rawFrame00Block3661_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block3661=true := adjacent_block_sound 0 (by decide) rawFrame00Block3661 rawFrame00Block3661_adjacent_checked
theorem rawFrame00Block3661_size_checked : (rawFrame00Block3661.size==256)=true := by decide +kernel
theorem rawFrame00Block3661_boundary_checked : decide (rawFrame00Block3660[rawFrame00Block3660.size-1]!.singletonWord < rawFrame00Block3661[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block3661_checked

theorem rawFrame00Block3662_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block3662=true := by decide +kernel
theorem rawFrame00Block3662_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block3662=true := adjacent_block_sound 0 (by decide) rawFrame00Block3662 rawFrame00Block3662_adjacent_checked
theorem rawFrame00Block3662_size_checked : (rawFrame00Block3662.size==256)=true := by decide +kernel
theorem rawFrame00Block3662_boundary_checked : decide (rawFrame00Block3661[rawFrame00Block3661.size-1]!.singletonWord < rawFrame00Block3662[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block3662_checked

theorem rawFrame00Block3663_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block3663=true := by decide +kernel
theorem rawFrame00Block3663_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block3663=true := adjacent_block_sound 0 (by decide) rawFrame00Block3663 rawFrame00Block3663_adjacent_checked
theorem rawFrame00Block3663_size_checked : (rawFrame00Block3663.size==256)=true := by decide +kernel
theorem rawFrame00Block3663_boundary_checked : decide (rawFrame00Block3662[rawFrame00Block3662.size-1]!.singletonWord < rawFrame00Block3663[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block3663_checked

theorem rawFrame00Block3664_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block3664=true := by decide +kernel
theorem rawFrame00Block3664_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block3664=true := adjacent_block_sound 0 (by decide) rawFrame00Block3664 rawFrame00Block3664_adjacent_checked
theorem rawFrame00Block3664_size_checked : (rawFrame00Block3664.size==256)=true := by decide +kernel
theorem rawFrame00Block3664_boundary_checked : decide (rawFrame00Block3663[rawFrame00Block3663.size-1]!.singletonWord < rawFrame00Block3664[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block3664_checked

theorem rawFrame00Block3665_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block3665=true := by decide +kernel
theorem rawFrame00Block3665_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block3665=true := adjacent_block_sound 0 (by decide) rawFrame00Block3665 rawFrame00Block3665_adjacent_checked
theorem rawFrame00Block3665_size_checked : (rawFrame00Block3665.size==256)=true := by decide +kernel
theorem rawFrame00Block3665_boundary_checked : decide (rawFrame00Block3664[rawFrame00Block3664.size-1]!.singletonWord < rawFrame00Block3665[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block3665_checked

theorem rawFrame00Block3666_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block3666=true := by decide +kernel
theorem rawFrame00Block3666_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block3666=true := adjacent_block_sound 0 (by decide) rawFrame00Block3666 rawFrame00Block3666_adjacent_checked
theorem rawFrame00Block3666_size_checked : (rawFrame00Block3666.size==256)=true := by decide +kernel
theorem rawFrame00Block3666_boundary_checked : decide (rawFrame00Block3665[rawFrame00Block3665.size-1]!.singletonWord < rawFrame00Block3666[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block3666_checked

theorem rawFrame00Block3667_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block3667=true := by decide +kernel
theorem rawFrame00Block3667_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block3667=true := adjacent_block_sound 0 (by decide) rawFrame00Block3667 rawFrame00Block3667_adjacent_checked
theorem rawFrame00Block3667_size_checked : (rawFrame00Block3667.size==256)=true := by decide +kernel
theorem rawFrame00Block3667_boundary_checked : decide (rawFrame00Block3666[rawFrame00Block3666.size-1]!.singletonWord < rawFrame00Block3667[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block3667_checked

theorem rawFrame00Block3668_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block3668=true := by decide +kernel
theorem rawFrame00Block3668_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block3668=true := adjacent_block_sound 0 (by decide) rawFrame00Block3668 rawFrame00Block3668_adjacent_checked
theorem rawFrame00Block3668_size_checked : (rawFrame00Block3668.size==256)=true := by decide +kernel
theorem rawFrame00Block3668_boundary_checked : decide (rawFrame00Block3667[rawFrame00Block3667.size-1]!.singletonWord < rawFrame00Block3668[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block3668_checked

theorem rawFrame00Block3669_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block3669=true := by decide +kernel
theorem rawFrame00Block3669_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block3669=true := adjacent_block_sound 0 (by decide) rawFrame00Block3669 rawFrame00Block3669_adjacent_checked
theorem rawFrame00Block3669_size_checked : (rawFrame00Block3669.size==256)=true := by decide +kernel
theorem rawFrame00Block3669_boundary_checked : decide (rawFrame00Block3668[rawFrame00Block3668.size-1]!.singletonWord < rawFrame00Block3669[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block3669_checked

theorem rawFrame00Block3670_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block3670=true := by decide +kernel
theorem rawFrame00Block3670_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block3670=true := adjacent_block_sound 0 (by decide) rawFrame00Block3670 rawFrame00Block3670_adjacent_checked
theorem rawFrame00Block3670_size_checked : (rawFrame00Block3670.size==256)=true := by decide +kernel
theorem rawFrame00Block3670_boundary_checked : decide (rawFrame00Block3669[rawFrame00Block3669.size-1]!.singletonWord < rawFrame00Block3670[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block3670_checked

theorem rawFrame00Block3671_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block3671=true := by decide +kernel
theorem rawFrame00Block3671_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block3671=true := adjacent_block_sound 0 (by decide) rawFrame00Block3671 rawFrame00Block3671_adjacent_checked
theorem rawFrame00Block3671_size_checked : (rawFrame00Block3671.size==256)=true := by decide +kernel
theorem rawFrame00Block3671_boundary_checked : decide (rawFrame00Block3670[rawFrame00Block3670.size-1]!.singletonWord < rawFrame00Block3671[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block3671_checked

theorem rawFrame00Block3672_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block3672=true := by decide +kernel
theorem rawFrame00Block3672_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block3672=true := adjacent_block_sound 0 (by decide) rawFrame00Block3672 rawFrame00Block3672_adjacent_checked
theorem rawFrame00Block3672_size_checked : (rawFrame00Block3672.size==256)=true := by decide +kernel
theorem rawFrame00Block3672_boundary_checked : decide (rawFrame00Block3671[rawFrame00Block3671.size-1]!.singletonWord < rawFrame00Block3672[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block3672_checked

theorem rawFrame00Block3673_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block3673=true := by decide +kernel
theorem rawFrame00Block3673_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block3673=true := adjacent_block_sound 0 (by decide) rawFrame00Block3673 rawFrame00Block3673_adjacent_checked
theorem rawFrame00Block3673_size_checked : (rawFrame00Block3673.size==256)=true := by decide +kernel
theorem rawFrame00Block3673_boundary_checked : decide (rawFrame00Block3672[rawFrame00Block3672.size-1]!.singletonWord < rawFrame00Block3673[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block3673_checked

theorem rawFrame00Block3674_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block3674=true := by decide +kernel
theorem rawFrame00Block3674_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block3674=true := adjacent_block_sound 0 (by decide) rawFrame00Block3674 rawFrame00Block3674_adjacent_checked
theorem rawFrame00Block3674_size_checked : (rawFrame00Block3674.size==256)=true := by decide +kernel
theorem rawFrame00Block3674_boundary_checked : decide (rawFrame00Block3673[rawFrame00Block3673.size-1]!.singletonWord < rawFrame00Block3674[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block3674_checked

theorem rawFrame00Block3675_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block3675=true := by decide +kernel
theorem rawFrame00Block3675_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block3675=true := adjacent_block_sound 0 (by decide) rawFrame00Block3675 rawFrame00Block3675_adjacent_checked
theorem rawFrame00Block3675_size_checked : (rawFrame00Block3675.size==256)=true := by decide +kernel
theorem rawFrame00Block3675_boundary_checked : decide (rawFrame00Block3674[rawFrame00Block3674.size-1]!.singletonWord < rawFrame00Block3675[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block3675_checked

theorem rawFrame00Block3676_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block3676=true := by decide +kernel
theorem rawFrame00Block3676_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block3676=true := adjacent_block_sound 0 (by decide) rawFrame00Block3676 rawFrame00Block3676_adjacent_checked
theorem rawFrame00Block3676_size_checked : (rawFrame00Block3676.size==256)=true := by decide +kernel
theorem rawFrame00Block3676_boundary_checked : decide (rawFrame00Block3675[rawFrame00Block3675.size-1]!.singletonWord < rawFrame00Block3676[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block3676_checked

theorem rawFrame00Block3677_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block3677=true := by decide +kernel
theorem rawFrame00Block3677_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block3677=true := adjacent_block_sound 0 (by decide) rawFrame00Block3677 rawFrame00Block3677_adjacent_checked
theorem rawFrame00Block3677_size_checked : (rawFrame00Block3677.size==256)=true := by decide +kernel
theorem rawFrame00Block3677_boundary_checked : decide (rawFrame00Block3676[rawFrame00Block3676.size-1]!.singletonWord < rawFrame00Block3677[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block3677_checked

theorem rawFrame00Block3678_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block3678=true := by decide +kernel
theorem rawFrame00Block3678_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block3678=true := adjacent_block_sound 0 (by decide) rawFrame00Block3678 rawFrame00Block3678_adjacent_checked
theorem rawFrame00Block3678_size_checked : (rawFrame00Block3678.size==256)=true := by decide +kernel
theorem rawFrame00Block3678_boundary_checked : decide (rawFrame00Block3677[rawFrame00Block3677.size-1]!.singletonWord < rawFrame00Block3678[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block3678_checked

theorem rawFrame00Block3679_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block3679=true := by decide +kernel
theorem rawFrame00Block3679_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block3679=true := adjacent_block_sound 0 (by decide) rawFrame00Block3679 rawFrame00Block3679_adjacent_checked
theorem rawFrame00Block3679_size_checked : (rawFrame00Block3679.size==256)=true := by decide +kernel
theorem rawFrame00Block3679_boundary_checked : decide (rawFrame00Block3678[rawFrame00Block3678.size-1]!.singletonWord < rawFrame00Block3679[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block3679_checked

end TanukiP62.RawSyndromeCover.CertificateData
