import P_6_2.output_graph_raw_syndrome_cover_verification.Frame00Part113
import P_6_2.output_graph_raw_syndrome_cover_verification.Frames
import P_6_2.output_graph_raw_syndrome_cover_verification.NormalizedTargets
import P_6_2.output_graph_raw_syndrome_cover_verification.Checks
import P_6_2.output_graph_raw_syndrome_cover_verification.AdjacentListEvaluation
import P_6_2.output_graph_raw_syndrome_cover_verification.Frame00Part112
namespace TanukiP62.RawSyndromeCover.CertificateData
open CoordinateSwapEvaluation
set_option maxHeartbeats 0
set_option maxRecDepth 100000

theorem rawFrame00Block3616_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block3616=true := by decide +kernel
theorem rawFrame00Block3616_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block3616=true := adjacent_block_sound 0 (by decide) rawFrame00Block3616 rawFrame00Block3616_adjacent_checked
theorem rawFrame00Block3616_size_checked : (rawFrame00Block3616.size==256)=true := by decide +kernel
theorem rawFrame00Block3616_boundary_checked : decide (rawFrame00Block3615[rawFrame00Block3615.size-1]!.singletonWord < rawFrame00Block3616[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block3616_checked

theorem rawFrame00Block3617_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block3617=true := by decide +kernel
theorem rawFrame00Block3617_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block3617=true := adjacent_block_sound 0 (by decide) rawFrame00Block3617 rawFrame00Block3617_adjacent_checked
theorem rawFrame00Block3617_size_checked : (rawFrame00Block3617.size==256)=true := by decide +kernel
theorem rawFrame00Block3617_boundary_checked : decide (rawFrame00Block3616[rawFrame00Block3616.size-1]!.singletonWord < rawFrame00Block3617[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block3617_checked

theorem rawFrame00Block3618_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block3618=true := by decide +kernel
theorem rawFrame00Block3618_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block3618=true := adjacent_block_sound 0 (by decide) rawFrame00Block3618 rawFrame00Block3618_adjacent_checked
theorem rawFrame00Block3618_size_checked : (rawFrame00Block3618.size==256)=true := by decide +kernel
theorem rawFrame00Block3618_boundary_checked : decide (rawFrame00Block3617[rawFrame00Block3617.size-1]!.singletonWord < rawFrame00Block3618[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block3618_checked

theorem rawFrame00Block3619_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block3619=true := by decide +kernel
theorem rawFrame00Block3619_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block3619=true := adjacent_block_sound 0 (by decide) rawFrame00Block3619 rawFrame00Block3619_adjacent_checked
theorem rawFrame00Block3619_size_checked : (rawFrame00Block3619.size==256)=true := by decide +kernel
theorem rawFrame00Block3619_boundary_checked : decide (rawFrame00Block3618[rawFrame00Block3618.size-1]!.singletonWord < rawFrame00Block3619[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block3619_checked

theorem rawFrame00Block3620_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block3620=true := by decide +kernel
theorem rawFrame00Block3620_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block3620=true := adjacent_block_sound 0 (by decide) rawFrame00Block3620 rawFrame00Block3620_adjacent_checked
theorem rawFrame00Block3620_size_checked : (rawFrame00Block3620.size==256)=true := by decide +kernel
theorem rawFrame00Block3620_boundary_checked : decide (rawFrame00Block3619[rawFrame00Block3619.size-1]!.singletonWord < rawFrame00Block3620[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block3620_checked

theorem rawFrame00Block3621_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block3621=true := by decide +kernel
theorem rawFrame00Block3621_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block3621=true := adjacent_block_sound 0 (by decide) rawFrame00Block3621 rawFrame00Block3621_adjacent_checked
theorem rawFrame00Block3621_size_checked : (rawFrame00Block3621.size==256)=true := by decide +kernel
theorem rawFrame00Block3621_boundary_checked : decide (rawFrame00Block3620[rawFrame00Block3620.size-1]!.singletonWord < rawFrame00Block3621[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block3621_checked

theorem rawFrame00Block3622_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block3622=true := by decide +kernel
theorem rawFrame00Block3622_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block3622=true := adjacent_block_sound 0 (by decide) rawFrame00Block3622 rawFrame00Block3622_adjacent_checked
theorem rawFrame00Block3622_size_checked : (rawFrame00Block3622.size==256)=true := by decide +kernel
theorem rawFrame00Block3622_boundary_checked : decide (rawFrame00Block3621[rawFrame00Block3621.size-1]!.singletonWord < rawFrame00Block3622[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block3622_checked

theorem rawFrame00Block3623_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block3623=true := by decide +kernel
theorem rawFrame00Block3623_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block3623=true := adjacent_block_sound 0 (by decide) rawFrame00Block3623 rawFrame00Block3623_adjacent_checked
theorem rawFrame00Block3623_size_checked : (rawFrame00Block3623.size==256)=true := by decide +kernel
theorem rawFrame00Block3623_boundary_checked : decide (rawFrame00Block3622[rawFrame00Block3622.size-1]!.singletonWord < rawFrame00Block3623[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block3623_checked

theorem rawFrame00Block3624_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block3624=true := by decide +kernel
theorem rawFrame00Block3624_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block3624=true := adjacent_block_sound 0 (by decide) rawFrame00Block3624 rawFrame00Block3624_adjacent_checked
theorem rawFrame00Block3624_size_checked : (rawFrame00Block3624.size==256)=true := by decide +kernel
theorem rawFrame00Block3624_boundary_checked : decide (rawFrame00Block3623[rawFrame00Block3623.size-1]!.singletonWord < rawFrame00Block3624[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block3624_checked

theorem rawFrame00Block3625_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block3625=true := by decide +kernel
theorem rawFrame00Block3625_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block3625=true := adjacent_block_sound 0 (by decide) rawFrame00Block3625 rawFrame00Block3625_adjacent_checked
theorem rawFrame00Block3625_size_checked : (rawFrame00Block3625.size==256)=true := by decide +kernel
theorem rawFrame00Block3625_boundary_checked : decide (rawFrame00Block3624[rawFrame00Block3624.size-1]!.singletonWord < rawFrame00Block3625[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block3625_checked

theorem rawFrame00Block3626_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block3626=true := by decide +kernel
theorem rawFrame00Block3626_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block3626=true := adjacent_block_sound 0 (by decide) rawFrame00Block3626 rawFrame00Block3626_adjacent_checked
theorem rawFrame00Block3626_size_checked : (rawFrame00Block3626.size==256)=true := by decide +kernel
theorem rawFrame00Block3626_boundary_checked : decide (rawFrame00Block3625[rawFrame00Block3625.size-1]!.singletonWord < rawFrame00Block3626[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block3626_checked

theorem rawFrame00Block3627_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block3627=true := by decide +kernel
theorem rawFrame00Block3627_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block3627=true := adjacent_block_sound 0 (by decide) rawFrame00Block3627 rawFrame00Block3627_adjacent_checked
theorem rawFrame00Block3627_size_checked : (rawFrame00Block3627.size==256)=true := by decide +kernel
theorem rawFrame00Block3627_boundary_checked : decide (rawFrame00Block3626[rawFrame00Block3626.size-1]!.singletonWord < rawFrame00Block3627[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block3627_checked

theorem rawFrame00Block3628_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block3628=true := by decide +kernel
theorem rawFrame00Block3628_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block3628=true := adjacent_block_sound 0 (by decide) rawFrame00Block3628 rawFrame00Block3628_adjacent_checked
theorem rawFrame00Block3628_size_checked : (rawFrame00Block3628.size==256)=true := by decide +kernel
theorem rawFrame00Block3628_boundary_checked : decide (rawFrame00Block3627[rawFrame00Block3627.size-1]!.singletonWord < rawFrame00Block3628[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block3628_checked

theorem rawFrame00Block3629_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block3629=true := by decide +kernel
theorem rawFrame00Block3629_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block3629=true := adjacent_block_sound 0 (by decide) rawFrame00Block3629 rawFrame00Block3629_adjacent_checked
theorem rawFrame00Block3629_size_checked : (rawFrame00Block3629.size==256)=true := by decide +kernel
theorem rawFrame00Block3629_boundary_checked : decide (rawFrame00Block3628[rawFrame00Block3628.size-1]!.singletonWord < rawFrame00Block3629[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block3629_checked

theorem rawFrame00Block3630_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block3630=true := by decide +kernel
theorem rawFrame00Block3630_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block3630=true := adjacent_block_sound 0 (by decide) rawFrame00Block3630 rawFrame00Block3630_adjacent_checked
theorem rawFrame00Block3630_size_checked : (rawFrame00Block3630.size==256)=true := by decide +kernel
theorem rawFrame00Block3630_boundary_checked : decide (rawFrame00Block3629[rawFrame00Block3629.size-1]!.singletonWord < rawFrame00Block3630[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block3630_checked

theorem rawFrame00Block3631_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block3631=true := by decide +kernel
theorem rawFrame00Block3631_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block3631=true := adjacent_block_sound 0 (by decide) rawFrame00Block3631 rawFrame00Block3631_adjacent_checked
theorem rawFrame00Block3631_size_checked : (rawFrame00Block3631.size==256)=true := by decide +kernel
theorem rawFrame00Block3631_boundary_checked : decide (rawFrame00Block3630[rawFrame00Block3630.size-1]!.singletonWord < rawFrame00Block3631[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block3631_checked

theorem rawFrame00Block3632_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block3632=true := by decide +kernel
theorem rawFrame00Block3632_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block3632=true := adjacent_block_sound 0 (by decide) rawFrame00Block3632 rawFrame00Block3632_adjacent_checked
theorem rawFrame00Block3632_size_checked : (rawFrame00Block3632.size==256)=true := by decide +kernel
theorem rawFrame00Block3632_boundary_checked : decide (rawFrame00Block3631[rawFrame00Block3631.size-1]!.singletonWord < rawFrame00Block3632[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block3632_checked

theorem rawFrame00Block3633_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block3633=true := by decide +kernel
theorem rawFrame00Block3633_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block3633=true := adjacent_block_sound 0 (by decide) rawFrame00Block3633 rawFrame00Block3633_adjacent_checked
theorem rawFrame00Block3633_size_checked : (rawFrame00Block3633.size==256)=true := by decide +kernel
theorem rawFrame00Block3633_boundary_checked : decide (rawFrame00Block3632[rawFrame00Block3632.size-1]!.singletonWord < rawFrame00Block3633[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block3633_checked

theorem rawFrame00Block3634_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block3634=true := by decide +kernel
theorem rawFrame00Block3634_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block3634=true := adjacent_block_sound 0 (by decide) rawFrame00Block3634 rawFrame00Block3634_adjacent_checked
theorem rawFrame00Block3634_size_checked : (rawFrame00Block3634.size==256)=true := by decide +kernel
theorem rawFrame00Block3634_boundary_checked : decide (rawFrame00Block3633[rawFrame00Block3633.size-1]!.singletonWord < rawFrame00Block3634[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block3634_checked

theorem rawFrame00Block3635_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block3635=true := by decide +kernel
theorem rawFrame00Block3635_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block3635=true := adjacent_block_sound 0 (by decide) rawFrame00Block3635 rawFrame00Block3635_adjacent_checked
theorem rawFrame00Block3635_size_checked : (rawFrame00Block3635.size==256)=true := by decide +kernel
theorem rawFrame00Block3635_boundary_checked : decide (rawFrame00Block3634[rawFrame00Block3634.size-1]!.singletonWord < rawFrame00Block3635[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block3635_checked

theorem rawFrame00Block3636_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block3636=true := by decide +kernel
theorem rawFrame00Block3636_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block3636=true := adjacent_block_sound 0 (by decide) rawFrame00Block3636 rawFrame00Block3636_adjacent_checked
theorem rawFrame00Block3636_size_checked : (rawFrame00Block3636.size==256)=true := by decide +kernel
theorem rawFrame00Block3636_boundary_checked : decide (rawFrame00Block3635[rawFrame00Block3635.size-1]!.singletonWord < rawFrame00Block3636[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block3636_checked

theorem rawFrame00Block3637_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block3637=true := by decide +kernel
theorem rawFrame00Block3637_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block3637=true := adjacent_block_sound 0 (by decide) rawFrame00Block3637 rawFrame00Block3637_adjacent_checked
theorem rawFrame00Block3637_size_checked : (rawFrame00Block3637.size==256)=true := by decide +kernel
theorem rawFrame00Block3637_boundary_checked : decide (rawFrame00Block3636[rawFrame00Block3636.size-1]!.singletonWord < rawFrame00Block3637[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block3637_checked

theorem rawFrame00Block3638_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block3638=true := by decide +kernel
theorem rawFrame00Block3638_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block3638=true := adjacent_block_sound 0 (by decide) rawFrame00Block3638 rawFrame00Block3638_adjacent_checked
theorem rawFrame00Block3638_size_checked : (rawFrame00Block3638.size==256)=true := by decide +kernel
theorem rawFrame00Block3638_boundary_checked : decide (rawFrame00Block3637[rawFrame00Block3637.size-1]!.singletonWord < rawFrame00Block3638[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block3638_checked

theorem rawFrame00Block3639_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block3639=true := by decide +kernel
theorem rawFrame00Block3639_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block3639=true := adjacent_block_sound 0 (by decide) rawFrame00Block3639 rawFrame00Block3639_adjacent_checked
theorem rawFrame00Block3639_size_checked : (rawFrame00Block3639.size==256)=true := by decide +kernel
theorem rawFrame00Block3639_boundary_checked : decide (rawFrame00Block3638[rawFrame00Block3638.size-1]!.singletonWord < rawFrame00Block3639[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block3639_checked

theorem rawFrame00Block3640_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block3640=true := by decide +kernel
theorem rawFrame00Block3640_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block3640=true := adjacent_block_sound 0 (by decide) rawFrame00Block3640 rawFrame00Block3640_adjacent_checked
theorem rawFrame00Block3640_size_checked : (rawFrame00Block3640.size==256)=true := by decide +kernel
theorem rawFrame00Block3640_boundary_checked : decide (rawFrame00Block3639[rawFrame00Block3639.size-1]!.singletonWord < rawFrame00Block3640[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block3640_checked

theorem rawFrame00Block3641_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block3641=true := by decide +kernel
theorem rawFrame00Block3641_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block3641=true := adjacent_block_sound 0 (by decide) rawFrame00Block3641 rawFrame00Block3641_adjacent_checked
theorem rawFrame00Block3641_size_checked : (rawFrame00Block3641.size==256)=true := by decide +kernel
theorem rawFrame00Block3641_boundary_checked : decide (rawFrame00Block3640[rawFrame00Block3640.size-1]!.singletonWord < rawFrame00Block3641[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block3641_checked

theorem rawFrame00Block3642_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block3642=true := by decide +kernel
theorem rawFrame00Block3642_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block3642=true := adjacent_block_sound 0 (by decide) rawFrame00Block3642 rawFrame00Block3642_adjacent_checked
theorem rawFrame00Block3642_size_checked : (rawFrame00Block3642.size==256)=true := by decide +kernel
theorem rawFrame00Block3642_boundary_checked : decide (rawFrame00Block3641[rawFrame00Block3641.size-1]!.singletonWord < rawFrame00Block3642[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block3642_checked

theorem rawFrame00Block3643_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block3643=true := by decide +kernel
theorem rawFrame00Block3643_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block3643=true := adjacent_block_sound 0 (by decide) rawFrame00Block3643 rawFrame00Block3643_adjacent_checked
theorem rawFrame00Block3643_size_checked : (rawFrame00Block3643.size==256)=true := by decide +kernel
theorem rawFrame00Block3643_boundary_checked : decide (rawFrame00Block3642[rawFrame00Block3642.size-1]!.singletonWord < rawFrame00Block3643[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block3643_checked

theorem rawFrame00Block3644_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block3644=true := by decide +kernel
theorem rawFrame00Block3644_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block3644=true := adjacent_block_sound 0 (by decide) rawFrame00Block3644 rawFrame00Block3644_adjacent_checked
theorem rawFrame00Block3644_size_checked : (rawFrame00Block3644.size==256)=true := by decide +kernel
theorem rawFrame00Block3644_boundary_checked : decide (rawFrame00Block3643[rawFrame00Block3643.size-1]!.singletonWord < rawFrame00Block3644[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block3644_checked

theorem rawFrame00Block3645_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block3645=true := by decide +kernel
theorem rawFrame00Block3645_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block3645=true := adjacent_block_sound 0 (by decide) rawFrame00Block3645 rawFrame00Block3645_adjacent_checked
theorem rawFrame00Block3645_size_checked : (rawFrame00Block3645.size==256)=true := by decide +kernel
theorem rawFrame00Block3645_boundary_checked : decide (rawFrame00Block3644[rawFrame00Block3644.size-1]!.singletonWord < rawFrame00Block3645[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block3645_checked

theorem rawFrame00Block3646_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block3646=true := by decide +kernel
theorem rawFrame00Block3646_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block3646=true := adjacent_block_sound 0 (by decide) rawFrame00Block3646 rawFrame00Block3646_adjacent_checked
theorem rawFrame00Block3646_size_checked : (rawFrame00Block3646.size==256)=true := by decide +kernel
theorem rawFrame00Block3646_boundary_checked : decide (rawFrame00Block3645[rawFrame00Block3645.size-1]!.singletonWord < rawFrame00Block3646[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block3646_checked

theorem rawFrame00Block3647_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block3647=true := by decide +kernel
theorem rawFrame00Block3647_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block3647=true := adjacent_block_sound 0 (by decide) rawFrame00Block3647 rawFrame00Block3647_adjacent_checked
theorem rawFrame00Block3647_size_checked : (rawFrame00Block3647.size==256)=true := by decide +kernel
theorem rawFrame00Block3647_boundary_checked : decide (rawFrame00Block3646[rawFrame00Block3646.size-1]!.singletonWord < rawFrame00Block3647[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block3647_checked

end TanukiP62.RawSyndromeCover.CertificateData
