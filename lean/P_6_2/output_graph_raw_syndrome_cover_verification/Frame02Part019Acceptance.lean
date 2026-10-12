import P_6_2.output_graph_raw_syndrome_cover_verification.Frame02Part019
import P_6_2.output_graph_raw_syndrome_cover_verification.Frames
import P_6_2.output_graph_raw_syndrome_cover_verification.NormalizedTargets
import P_6_2.output_graph_raw_syndrome_cover_verification.Checks
import P_6_2.output_graph_raw_syndrome_cover_verification.AdjacentListEvaluation
import P_6_2.output_graph_raw_syndrome_cover_verification.Frame02Part018
namespace TanukiP62.RawSyndromeCover.CertificateData
open CoordinateSwapEvaluation
set_option maxHeartbeats 0
set_option maxRecDepth 100000

theorem rawFrame02Block0608_adjacent_checked : adjacentBlockCheck (getRawFrame 2) targetLengths[2]! (getNormalizedTarget 2) (familyProgram 2) rawFrame02Block0608=true := by decide +kernel
theorem rawFrame02Block0608_checked : blockCheck (getRawFrame 2) targetLengths[2]! (getNormalizedTarget 2) rawFrame02Block0608=true := adjacent_block_sound 2 (by decide) rawFrame02Block0608 rawFrame02Block0608_adjacent_checked
theorem rawFrame02Block0608_size_checked : (rawFrame02Block0608.size==256)=true := by decide +kernel
theorem rawFrame02Block0608_boundary_checked : decide (rawFrame02Block0607[rawFrame02Block0607.size-1]!.singletonWord < rawFrame02Block0608[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame02Block0608_checked

theorem rawFrame02Block0609_adjacent_checked : adjacentBlockCheck (getRawFrame 2) targetLengths[2]! (getNormalizedTarget 2) (familyProgram 2) rawFrame02Block0609=true := by decide +kernel
theorem rawFrame02Block0609_checked : blockCheck (getRawFrame 2) targetLengths[2]! (getNormalizedTarget 2) rawFrame02Block0609=true := adjacent_block_sound 2 (by decide) rawFrame02Block0609 rawFrame02Block0609_adjacent_checked
theorem rawFrame02Block0609_size_checked : (rawFrame02Block0609.size==256)=true := by decide +kernel
theorem rawFrame02Block0609_boundary_checked : decide (rawFrame02Block0608[rawFrame02Block0608.size-1]!.singletonWord < rawFrame02Block0609[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame02Block0609_checked

theorem rawFrame02Block0610_adjacent_checked : adjacentBlockCheck (getRawFrame 2) targetLengths[2]! (getNormalizedTarget 2) (familyProgram 2) rawFrame02Block0610=true := by decide +kernel
theorem rawFrame02Block0610_checked : blockCheck (getRawFrame 2) targetLengths[2]! (getNormalizedTarget 2) rawFrame02Block0610=true := adjacent_block_sound 2 (by decide) rawFrame02Block0610 rawFrame02Block0610_adjacent_checked
theorem rawFrame02Block0610_size_checked : (rawFrame02Block0610.size==256)=true := by decide +kernel
theorem rawFrame02Block0610_boundary_checked : decide (rawFrame02Block0609[rawFrame02Block0609.size-1]!.singletonWord < rawFrame02Block0610[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame02Block0610_checked

theorem rawFrame02Block0611_adjacent_checked : adjacentBlockCheck (getRawFrame 2) targetLengths[2]! (getNormalizedTarget 2) (familyProgram 2) rawFrame02Block0611=true := by decide +kernel
theorem rawFrame02Block0611_checked : blockCheck (getRawFrame 2) targetLengths[2]! (getNormalizedTarget 2) rawFrame02Block0611=true := adjacent_block_sound 2 (by decide) rawFrame02Block0611 rawFrame02Block0611_adjacent_checked
theorem rawFrame02Block0611_size_checked : (rawFrame02Block0611.size==256)=true := by decide +kernel
theorem rawFrame02Block0611_boundary_checked : decide (rawFrame02Block0610[rawFrame02Block0610.size-1]!.singletonWord < rawFrame02Block0611[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame02Block0611_checked

theorem rawFrame02Block0612_adjacent_checked : adjacentBlockCheck (getRawFrame 2) targetLengths[2]! (getNormalizedTarget 2) (familyProgram 2) rawFrame02Block0612=true := by decide +kernel
theorem rawFrame02Block0612_checked : blockCheck (getRawFrame 2) targetLengths[2]! (getNormalizedTarget 2) rawFrame02Block0612=true := adjacent_block_sound 2 (by decide) rawFrame02Block0612 rawFrame02Block0612_adjacent_checked
theorem rawFrame02Block0612_size_checked : (rawFrame02Block0612.size==256)=true := by decide +kernel
theorem rawFrame02Block0612_boundary_checked : decide (rawFrame02Block0611[rawFrame02Block0611.size-1]!.singletonWord < rawFrame02Block0612[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame02Block0612_checked

theorem rawFrame02Block0613_adjacent_checked : adjacentBlockCheck (getRawFrame 2) targetLengths[2]! (getNormalizedTarget 2) (familyProgram 2) rawFrame02Block0613=true := by decide +kernel
theorem rawFrame02Block0613_checked : blockCheck (getRawFrame 2) targetLengths[2]! (getNormalizedTarget 2) rawFrame02Block0613=true := adjacent_block_sound 2 (by decide) rawFrame02Block0613 rawFrame02Block0613_adjacent_checked
theorem rawFrame02Block0613_size_checked : (rawFrame02Block0613.size==256)=true := by decide +kernel
theorem rawFrame02Block0613_boundary_checked : decide (rawFrame02Block0612[rawFrame02Block0612.size-1]!.singletonWord < rawFrame02Block0613[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame02Block0613_checked

theorem rawFrame02Block0614_adjacent_checked : adjacentBlockCheck (getRawFrame 2) targetLengths[2]! (getNormalizedTarget 2) (familyProgram 2) rawFrame02Block0614=true := by decide +kernel
theorem rawFrame02Block0614_checked : blockCheck (getRawFrame 2) targetLengths[2]! (getNormalizedTarget 2) rawFrame02Block0614=true := adjacent_block_sound 2 (by decide) rawFrame02Block0614 rawFrame02Block0614_adjacent_checked
theorem rawFrame02Block0614_size_checked : (rawFrame02Block0614.size==256)=true := by decide +kernel
theorem rawFrame02Block0614_boundary_checked : decide (rawFrame02Block0613[rawFrame02Block0613.size-1]!.singletonWord < rawFrame02Block0614[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame02Block0614_checked

theorem rawFrame02Block0615_adjacent_checked : adjacentBlockCheck (getRawFrame 2) targetLengths[2]! (getNormalizedTarget 2) (familyProgram 2) rawFrame02Block0615=true := by decide +kernel
theorem rawFrame02Block0615_checked : blockCheck (getRawFrame 2) targetLengths[2]! (getNormalizedTarget 2) rawFrame02Block0615=true := adjacent_block_sound 2 (by decide) rawFrame02Block0615 rawFrame02Block0615_adjacent_checked
theorem rawFrame02Block0615_size_checked : (rawFrame02Block0615.size==256)=true := by decide +kernel
theorem rawFrame02Block0615_boundary_checked : decide (rawFrame02Block0614[rawFrame02Block0614.size-1]!.singletonWord < rawFrame02Block0615[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame02Block0615_checked

theorem rawFrame02Block0616_adjacent_checked : adjacentBlockCheck (getRawFrame 2) targetLengths[2]! (getNormalizedTarget 2) (familyProgram 2) rawFrame02Block0616=true := by decide +kernel
theorem rawFrame02Block0616_checked : blockCheck (getRawFrame 2) targetLengths[2]! (getNormalizedTarget 2) rawFrame02Block0616=true := adjacent_block_sound 2 (by decide) rawFrame02Block0616 rawFrame02Block0616_adjacent_checked
theorem rawFrame02Block0616_size_checked : (rawFrame02Block0616.size==256)=true := by decide +kernel
theorem rawFrame02Block0616_boundary_checked : decide (rawFrame02Block0615[rawFrame02Block0615.size-1]!.singletonWord < rawFrame02Block0616[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame02Block0616_checked

theorem rawFrame02Block0617_adjacent_checked : adjacentBlockCheck (getRawFrame 2) targetLengths[2]! (getNormalizedTarget 2) (familyProgram 2) rawFrame02Block0617=true := by decide +kernel
theorem rawFrame02Block0617_checked : blockCheck (getRawFrame 2) targetLengths[2]! (getNormalizedTarget 2) rawFrame02Block0617=true := adjacent_block_sound 2 (by decide) rawFrame02Block0617 rawFrame02Block0617_adjacent_checked
theorem rawFrame02Block0617_size_checked : (rawFrame02Block0617.size==256)=true := by decide +kernel
theorem rawFrame02Block0617_boundary_checked : decide (rawFrame02Block0616[rawFrame02Block0616.size-1]!.singletonWord < rawFrame02Block0617[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame02Block0617_checked

theorem rawFrame02Block0618_adjacent_checked : adjacentBlockCheck (getRawFrame 2) targetLengths[2]! (getNormalizedTarget 2) (familyProgram 2) rawFrame02Block0618=true := by decide +kernel
theorem rawFrame02Block0618_checked : blockCheck (getRawFrame 2) targetLengths[2]! (getNormalizedTarget 2) rawFrame02Block0618=true := adjacent_block_sound 2 (by decide) rawFrame02Block0618 rawFrame02Block0618_adjacent_checked
theorem rawFrame02Block0618_size_checked : (rawFrame02Block0618.size==256)=true := by decide +kernel
theorem rawFrame02Block0618_boundary_checked : decide (rawFrame02Block0617[rawFrame02Block0617.size-1]!.singletonWord < rawFrame02Block0618[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame02Block0618_checked

theorem rawFrame02Block0619_adjacent_checked : adjacentBlockCheck (getRawFrame 2) targetLengths[2]! (getNormalizedTarget 2) (familyProgram 2) rawFrame02Block0619=true := by decide +kernel
theorem rawFrame02Block0619_checked : blockCheck (getRawFrame 2) targetLengths[2]! (getNormalizedTarget 2) rawFrame02Block0619=true := adjacent_block_sound 2 (by decide) rawFrame02Block0619 rawFrame02Block0619_adjacent_checked
theorem rawFrame02Block0619_size_checked : (rawFrame02Block0619.size==256)=true := by decide +kernel
theorem rawFrame02Block0619_boundary_checked : decide (rawFrame02Block0618[rawFrame02Block0618.size-1]!.singletonWord < rawFrame02Block0619[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame02Block0619_checked

theorem rawFrame02Block0620_adjacent_checked : adjacentBlockCheck (getRawFrame 2) targetLengths[2]! (getNormalizedTarget 2) (familyProgram 2) rawFrame02Block0620=true := by decide +kernel
theorem rawFrame02Block0620_checked : blockCheck (getRawFrame 2) targetLengths[2]! (getNormalizedTarget 2) rawFrame02Block0620=true := adjacent_block_sound 2 (by decide) rawFrame02Block0620 rawFrame02Block0620_adjacent_checked
theorem rawFrame02Block0620_size_checked : (rawFrame02Block0620.size==256)=true := by decide +kernel
theorem rawFrame02Block0620_boundary_checked : decide (rawFrame02Block0619[rawFrame02Block0619.size-1]!.singletonWord < rawFrame02Block0620[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame02Block0620_checked

theorem rawFrame02Block0621_adjacent_checked : adjacentBlockCheck (getRawFrame 2) targetLengths[2]! (getNormalizedTarget 2) (familyProgram 2) rawFrame02Block0621=true := by decide +kernel
theorem rawFrame02Block0621_checked : blockCheck (getRawFrame 2) targetLengths[2]! (getNormalizedTarget 2) rawFrame02Block0621=true := adjacent_block_sound 2 (by decide) rawFrame02Block0621 rawFrame02Block0621_adjacent_checked
theorem rawFrame02Block0621_size_checked : (rawFrame02Block0621.size==256)=true := by decide +kernel
theorem rawFrame02Block0621_boundary_checked : decide (rawFrame02Block0620[rawFrame02Block0620.size-1]!.singletonWord < rawFrame02Block0621[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame02Block0621_checked

theorem rawFrame02Block0622_adjacent_checked : adjacentBlockCheck (getRawFrame 2) targetLengths[2]! (getNormalizedTarget 2) (familyProgram 2) rawFrame02Block0622=true := by decide +kernel
theorem rawFrame02Block0622_checked : blockCheck (getRawFrame 2) targetLengths[2]! (getNormalizedTarget 2) rawFrame02Block0622=true := adjacent_block_sound 2 (by decide) rawFrame02Block0622 rawFrame02Block0622_adjacent_checked
theorem rawFrame02Block0622_size_checked : (rawFrame02Block0622.size==256)=true := by decide +kernel
theorem rawFrame02Block0622_boundary_checked : decide (rawFrame02Block0621[rawFrame02Block0621.size-1]!.singletonWord < rawFrame02Block0622[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame02Block0622_checked

theorem rawFrame02Block0623_adjacent_checked : adjacentBlockCheck (getRawFrame 2) targetLengths[2]! (getNormalizedTarget 2) (familyProgram 2) rawFrame02Block0623=true := by decide +kernel
theorem rawFrame02Block0623_checked : blockCheck (getRawFrame 2) targetLengths[2]! (getNormalizedTarget 2) rawFrame02Block0623=true := adjacent_block_sound 2 (by decide) rawFrame02Block0623 rawFrame02Block0623_adjacent_checked
theorem rawFrame02Block0623_size_checked : (rawFrame02Block0623.size==256)=true := by decide +kernel
theorem rawFrame02Block0623_boundary_checked : decide (rawFrame02Block0622[rawFrame02Block0622.size-1]!.singletonWord < rawFrame02Block0623[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame02Block0623_checked

theorem rawFrame02Block0624_adjacent_checked : adjacentBlockCheck (getRawFrame 2) targetLengths[2]! (getNormalizedTarget 2) (familyProgram 2) rawFrame02Block0624=true := by decide +kernel
theorem rawFrame02Block0624_checked : blockCheck (getRawFrame 2) targetLengths[2]! (getNormalizedTarget 2) rawFrame02Block0624=true := adjacent_block_sound 2 (by decide) rawFrame02Block0624 rawFrame02Block0624_adjacent_checked
theorem rawFrame02Block0624_size_checked : (rawFrame02Block0624.size==256)=true := by decide +kernel
theorem rawFrame02Block0624_boundary_checked : decide (rawFrame02Block0623[rawFrame02Block0623.size-1]!.singletonWord < rawFrame02Block0624[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame02Block0624_checked

theorem rawFrame02Block0625_adjacent_checked : adjacentBlockCheck (getRawFrame 2) targetLengths[2]! (getNormalizedTarget 2) (familyProgram 2) rawFrame02Block0625=true := by decide +kernel
theorem rawFrame02Block0625_checked : blockCheck (getRawFrame 2) targetLengths[2]! (getNormalizedTarget 2) rawFrame02Block0625=true := adjacent_block_sound 2 (by decide) rawFrame02Block0625 rawFrame02Block0625_adjacent_checked
theorem rawFrame02Block0625_size_checked : (rawFrame02Block0625.size==256)=true := by decide +kernel
theorem rawFrame02Block0625_boundary_checked : decide (rawFrame02Block0624[rawFrame02Block0624.size-1]!.singletonWord < rawFrame02Block0625[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame02Block0625_checked

theorem rawFrame02Block0626_adjacent_checked : adjacentBlockCheck (getRawFrame 2) targetLengths[2]! (getNormalizedTarget 2) (familyProgram 2) rawFrame02Block0626=true := by decide +kernel
theorem rawFrame02Block0626_checked : blockCheck (getRawFrame 2) targetLengths[2]! (getNormalizedTarget 2) rawFrame02Block0626=true := adjacent_block_sound 2 (by decide) rawFrame02Block0626 rawFrame02Block0626_adjacent_checked
theorem rawFrame02Block0626_size_checked : (rawFrame02Block0626.size==256)=true := by decide +kernel
theorem rawFrame02Block0626_boundary_checked : decide (rawFrame02Block0625[rawFrame02Block0625.size-1]!.singletonWord < rawFrame02Block0626[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame02Block0626_checked

theorem rawFrame02Block0627_adjacent_checked : adjacentBlockCheck (getRawFrame 2) targetLengths[2]! (getNormalizedTarget 2) (familyProgram 2) rawFrame02Block0627=true := by decide +kernel
theorem rawFrame02Block0627_checked : blockCheck (getRawFrame 2) targetLengths[2]! (getNormalizedTarget 2) rawFrame02Block0627=true := adjacent_block_sound 2 (by decide) rawFrame02Block0627 rawFrame02Block0627_adjacent_checked
theorem rawFrame02Block0627_size_checked : (rawFrame02Block0627.size==256)=true := by decide +kernel
theorem rawFrame02Block0627_boundary_checked : decide (rawFrame02Block0626[rawFrame02Block0626.size-1]!.singletonWord < rawFrame02Block0627[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame02Block0627_checked

theorem rawFrame02Block0628_adjacent_checked : adjacentBlockCheck (getRawFrame 2) targetLengths[2]! (getNormalizedTarget 2) (familyProgram 2) rawFrame02Block0628=true := by decide +kernel
theorem rawFrame02Block0628_checked : blockCheck (getRawFrame 2) targetLengths[2]! (getNormalizedTarget 2) rawFrame02Block0628=true := adjacent_block_sound 2 (by decide) rawFrame02Block0628 rawFrame02Block0628_adjacent_checked
theorem rawFrame02Block0628_size_checked : (rawFrame02Block0628.size==256)=true := by decide +kernel
theorem rawFrame02Block0628_boundary_checked : decide (rawFrame02Block0627[rawFrame02Block0627.size-1]!.singletonWord < rawFrame02Block0628[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame02Block0628_checked

theorem rawFrame02Block0629_adjacent_checked : adjacentBlockCheck (getRawFrame 2) targetLengths[2]! (getNormalizedTarget 2) (familyProgram 2) rawFrame02Block0629=true := by decide +kernel
theorem rawFrame02Block0629_checked : blockCheck (getRawFrame 2) targetLengths[2]! (getNormalizedTarget 2) rawFrame02Block0629=true := adjacent_block_sound 2 (by decide) rawFrame02Block0629 rawFrame02Block0629_adjacent_checked
theorem rawFrame02Block0629_size_checked : (rawFrame02Block0629.size==256)=true := by decide +kernel
theorem rawFrame02Block0629_boundary_checked : decide (rawFrame02Block0628[rawFrame02Block0628.size-1]!.singletonWord < rawFrame02Block0629[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame02Block0629_checked

theorem rawFrame02Block0630_adjacent_checked : adjacentBlockCheck (getRawFrame 2) targetLengths[2]! (getNormalizedTarget 2) (familyProgram 2) rawFrame02Block0630=true := by decide +kernel
theorem rawFrame02Block0630_checked : blockCheck (getRawFrame 2) targetLengths[2]! (getNormalizedTarget 2) rawFrame02Block0630=true := adjacent_block_sound 2 (by decide) rawFrame02Block0630 rawFrame02Block0630_adjacent_checked
theorem rawFrame02Block0630_size_checked : (rawFrame02Block0630.size==256)=true := by decide +kernel
theorem rawFrame02Block0630_boundary_checked : decide (rawFrame02Block0629[rawFrame02Block0629.size-1]!.singletonWord < rawFrame02Block0630[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame02Block0630_checked

theorem rawFrame02Block0631_adjacent_checked : adjacentBlockCheck (getRawFrame 2) targetLengths[2]! (getNormalizedTarget 2) (familyProgram 2) rawFrame02Block0631=true := by decide +kernel
theorem rawFrame02Block0631_checked : blockCheck (getRawFrame 2) targetLengths[2]! (getNormalizedTarget 2) rawFrame02Block0631=true := adjacent_block_sound 2 (by decide) rawFrame02Block0631 rawFrame02Block0631_adjacent_checked
theorem rawFrame02Block0631_size_checked : (rawFrame02Block0631.size==256)=true := by decide +kernel
theorem rawFrame02Block0631_boundary_checked : decide (rawFrame02Block0630[rawFrame02Block0630.size-1]!.singletonWord < rawFrame02Block0631[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame02Block0631_checked

theorem rawFrame02Block0632_adjacent_checked : adjacentBlockCheck (getRawFrame 2) targetLengths[2]! (getNormalizedTarget 2) (familyProgram 2) rawFrame02Block0632=true := by decide +kernel
theorem rawFrame02Block0632_checked : blockCheck (getRawFrame 2) targetLengths[2]! (getNormalizedTarget 2) rawFrame02Block0632=true := adjacent_block_sound 2 (by decide) rawFrame02Block0632 rawFrame02Block0632_adjacent_checked
theorem rawFrame02Block0632_size_checked : (rawFrame02Block0632.size==256)=true := by decide +kernel
theorem rawFrame02Block0632_boundary_checked : decide (rawFrame02Block0631[rawFrame02Block0631.size-1]!.singletonWord < rawFrame02Block0632[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame02Block0632_checked

theorem rawFrame02Block0633_adjacent_checked : adjacentBlockCheck (getRawFrame 2) targetLengths[2]! (getNormalizedTarget 2) (familyProgram 2) rawFrame02Block0633=true := by decide +kernel
theorem rawFrame02Block0633_checked : blockCheck (getRawFrame 2) targetLengths[2]! (getNormalizedTarget 2) rawFrame02Block0633=true := adjacent_block_sound 2 (by decide) rawFrame02Block0633 rawFrame02Block0633_adjacent_checked
theorem rawFrame02Block0633_size_checked : (rawFrame02Block0633.size==256)=true := by decide +kernel
theorem rawFrame02Block0633_boundary_checked : decide (rawFrame02Block0632[rawFrame02Block0632.size-1]!.singletonWord < rawFrame02Block0633[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame02Block0633_checked

theorem rawFrame02Block0634_adjacent_checked : adjacentBlockCheck (getRawFrame 2) targetLengths[2]! (getNormalizedTarget 2) (familyProgram 2) rawFrame02Block0634=true := by decide +kernel
theorem rawFrame02Block0634_checked : blockCheck (getRawFrame 2) targetLengths[2]! (getNormalizedTarget 2) rawFrame02Block0634=true := adjacent_block_sound 2 (by decide) rawFrame02Block0634 rawFrame02Block0634_adjacent_checked
theorem rawFrame02Block0634_size_checked : (rawFrame02Block0634.size==256)=true := by decide +kernel
theorem rawFrame02Block0634_boundary_checked : decide (rawFrame02Block0633[rawFrame02Block0633.size-1]!.singletonWord < rawFrame02Block0634[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame02Block0634_checked

theorem rawFrame02Block0635_adjacent_checked : adjacentBlockCheck (getRawFrame 2) targetLengths[2]! (getNormalizedTarget 2) (familyProgram 2) rawFrame02Block0635=true := by decide +kernel
theorem rawFrame02Block0635_checked : blockCheck (getRawFrame 2) targetLengths[2]! (getNormalizedTarget 2) rawFrame02Block0635=true := adjacent_block_sound 2 (by decide) rawFrame02Block0635 rawFrame02Block0635_adjacent_checked
theorem rawFrame02Block0635_size_checked : (rawFrame02Block0635.size==256)=true := by decide +kernel
theorem rawFrame02Block0635_boundary_checked : decide (rawFrame02Block0634[rawFrame02Block0634.size-1]!.singletonWord < rawFrame02Block0635[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame02Block0635_checked

theorem rawFrame02Block0636_adjacent_checked : adjacentBlockCheck (getRawFrame 2) targetLengths[2]! (getNormalizedTarget 2) (familyProgram 2) rawFrame02Block0636=true := by decide +kernel
theorem rawFrame02Block0636_checked : blockCheck (getRawFrame 2) targetLengths[2]! (getNormalizedTarget 2) rawFrame02Block0636=true := adjacent_block_sound 2 (by decide) rawFrame02Block0636 rawFrame02Block0636_adjacent_checked
theorem rawFrame02Block0636_size_checked : (rawFrame02Block0636.size==256)=true := by decide +kernel
theorem rawFrame02Block0636_boundary_checked : decide (rawFrame02Block0635[rawFrame02Block0635.size-1]!.singletonWord < rawFrame02Block0636[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame02Block0636_checked

theorem rawFrame02Block0637_adjacent_checked : adjacentBlockCheck (getRawFrame 2) targetLengths[2]! (getNormalizedTarget 2) (familyProgram 2) rawFrame02Block0637=true := by decide +kernel
theorem rawFrame02Block0637_checked : blockCheck (getRawFrame 2) targetLengths[2]! (getNormalizedTarget 2) rawFrame02Block0637=true := adjacent_block_sound 2 (by decide) rawFrame02Block0637 rawFrame02Block0637_adjacent_checked
theorem rawFrame02Block0637_size_checked : (rawFrame02Block0637.size==256)=true := by decide +kernel
theorem rawFrame02Block0637_boundary_checked : decide (rawFrame02Block0636[rawFrame02Block0636.size-1]!.singletonWord < rawFrame02Block0637[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame02Block0637_checked

theorem rawFrame02Block0638_adjacent_checked : adjacentBlockCheck (getRawFrame 2) targetLengths[2]! (getNormalizedTarget 2) (familyProgram 2) rawFrame02Block0638=true := by decide +kernel
theorem rawFrame02Block0638_checked : blockCheck (getRawFrame 2) targetLengths[2]! (getNormalizedTarget 2) rawFrame02Block0638=true := adjacent_block_sound 2 (by decide) rawFrame02Block0638 rawFrame02Block0638_adjacent_checked
theorem rawFrame02Block0638_size_checked : (rawFrame02Block0638.size==256)=true := by decide +kernel
theorem rawFrame02Block0638_boundary_checked : decide (rawFrame02Block0637[rawFrame02Block0637.size-1]!.singletonWord < rawFrame02Block0638[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame02Block0638_checked

theorem rawFrame02Block0639_adjacent_checked : adjacentBlockCheck (getRawFrame 2) targetLengths[2]! (getNormalizedTarget 2) (familyProgram 2) rawFrame02Block0639=true := by decide +kernel
theorem rawFrame02Block0639_checked : blockCheck (getRawFrame 2) targetLengths[2]! (getNormalizedTarget 2) rawFrame02Block0639=true := adjacent_block_sound 2 (by decide) rawFrame02Block0639 rawFrame02Block0639_adjacent_checked
theorem rawFrame02Block0639_size_checked : (rawFrame02Block0639.size==256)=true := by decide +kernel
theorem rawFrame02Block0639_boundary_checked : decide (rawFrame02Block0638[rawFrame02Block0638.size-1]!.singletonWord < rawFrame02Block0639[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame02Block0639_checked

end TanukiP62.RawSyndromeCover.CertificateData
