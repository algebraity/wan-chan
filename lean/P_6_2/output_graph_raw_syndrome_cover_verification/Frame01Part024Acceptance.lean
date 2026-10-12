import P_6_2.output_graph_raw_syndrome_cover_verification.Frame01Part024
import P_6_2.output_graph_raw_syndrome_cover_verification.Frames
import P_6_2.output_graph_raw_syndrome_cover_verification.NormalizedTargets
import P_6_2.output_graph_raw_syndrome_cover_verification.Checks
import P_6_2.output_graph_raw_syndrome_cover_verification.AdjacentListEvaluation
import P_6_2.output_graph_raw_syndrome_cover_verification.Frame01Part023
namespace TanukiP62.RawSyndromeCover.CertificateData
open CoordinateSwapEvaluation
set_option maxHeartbeats 0
set_option maxRecDepth 100000

theorem rawFrame01Block0768_adjacent_checked : adjacentBlockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) (familyProgram 1) rawFrame01Block0768=true := by decide +kernel
theorem rawFrame01Block0768_checked : blockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) rawFrame01Block0768=true := adjacent_block_sound 1 (by decide) rawFrame01Block0768 rawFrame01Block0768_adjacent_checked
theorem rawFrame01Block0768_size_checked : (rawFrame01Block0768.size==256)=true := by decide +kernel
theorem rawFrame01Block0768_boundary_checked : decide (rawFrame01Block0767[rawFrame01Block0767.size-1]!.singletonWord < rawFrame01Block0768[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame01Block0768_checked

theorem rawFrame01Block0769_adjacent_checked : adjacentBlockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) (familyProgram 1) rawFrame01Block0769=true := by decide +kernel
theorem rawFrame01Block0769_checked : blockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) rawFrame01Block0769=true := adjacent_block_sound 1 (by decide) rawFrame01Block0769 rawFrame01Block0769_adjacent_checked
theorem rawFrame01Block0769_size_checked : (rawFrame01Block0769.size==256)=true := by decide +kernel
theorem rawFrame01Block0769_boundary_checked : decide (rawFrame01Block0768[rawFrame01Block0768.size-1]!.singletonWord < rawFrame01Block0769[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame01Block0769_checked

theorem rawFrame01Block0770_adjacent_checked : adjacentBlockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) (familyProgram 1) rawFrame01Block0770=true := by decide +kernel
theorem rawFrame01Block0770_checked : blockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) rawFrame01Block0770=true := adjacent_block_sound 1 (by decide) rawFrame01Block0770 rawFrame01Block0770_adjacent_checked
theorem rawFrame01Block0770_size_checked : (rawFrame01Block0770.size==256)=true := by decide +kernel
theorem rawFrame01Block0770_boundary_checked : decide (rawFrame01Block0769[rawFrame01Block0769.size-1]!.singletonWord < rawFrame01Block0770[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame01Block0770_checked

theorem rawFrame01Block0771_adjacent_checked : adjacentBlockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) (familyProgram 1) rawFrame01Block0771=true := by decide +kernel
theorem rawFrame01Block0771_checked : blockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) rawFrame01Block0771=true := adjacent_block_sound 1 (by decide) rawFrame01Block0771 rawFrame01Block0771_adjacent_checked
theorem rawFrame01Block0771_size_checked : (rawFrame01Block0771.size==256)=true := by decide +kernel
theorem rawFrame01Block0771_boundary_checked : decide (rawFrame01Block0770[rawFrame01Block0770.size-1]!.singletonWord < rawFrame01Block0771[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame01Block0771_checked

theorem rawFrame01Block0772_adjacent_checked : adjacentBlockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) (familyProgram 1) rawFrame01Block0772=true := by decide +kernel
theorem rawFrame01Block0772_checked : blockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) rawFrame01Block0772=true := adjacent_block_sound 1 (by decide) rawFrame01Block0772 rawFrame01Block0772_adjacent_checked
theorem rawFrame01Block0772_size_checked : (rawFrame01Block0772.size==256)=true := by decide +kernel
theorem rawFrame01Block0772_boundary_checked : decide (rawFrame01Block0771[rawFrame01Block0771.size-1]!.singletonWord < rawFrame01Block0772[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame01Block0772_checked

theorem rawFrame01Block0773_adjacent_checked : adjacentBlockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) (familyProgram 1) rawFrame01Block0773=true := by decide +kernel
theorem rawFrame01Block0773_checked : blockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) rawFrame01Block0773=true := adjacent_block_sound 1 (by decide) rawFrame01Block0773 rawFrame01Block0773_adjacent_checked
theorem rawFrame01Block0773_size_checked : (rawFrame01Block0773.size==256)=true := by decide +kernel
theorem rawFrame01Block0773_boundary_checked : decide (rawFrame01Block0772[rawFrame01Block0772.size-1]!.singletonWord < rawFrame01Block0773[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame01Block0773_checked

theorem rawFrame01Block0774_adjacent_checked : adjacentBlockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) (familyProgram 1) rawFrame01Block0774=true := by decide +kernel
theorem rawFrame01Block0774_checked : blockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) rawFrame01Block0774=true := adjacent_block_sound 1 (by decide) rawFrame01Block0774 rawFrame01Block0774_adjacent_checked
theorem rawFrame01Block0774_size_checked : (rawFrame01Block0774.size==256)=true := by decide +kernel
theorem rawFrame01Block0774_boundary_checked : decide (rawFrame01Block0773[rawFrame01Block0773.size-1]!.singletonWord < rawFrame01Block0774[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame01Block0774_checked

theorem rawFrame01Block0775_adjacent_checked : adjacentBlockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) (familyProgram 1) rawFrame01Block0775=true := by decide +kernel
theorem rawFrame01Block0775_checked : blockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) rawFrame01Block0775=true := adjacent_block_sound 1 (by decide) rawFrame01Block0775 rawFrame01Block0775_adjacent_checked
theorem rawFrame01Block0775_size_checked : (rawFrame01Block0775.size==256)=true := by decide +kernel
theorem rawFrame01Block0775_boundary_checked : decide (rawFrame01Block0774[rawFrame01Block0774.size-1]!.singletonWord < rawFrame01Block0775[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame01Block0775_checked

theorem rawFrame01Block0776_adjacent_checked : adjacentBlockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) (familyProgram 1) rawFrame01Block0776=true := by decide +kernel
theorem rawFrame01Block0776_checked : blockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) rawFrame01Block0776=true := adjacent_block_sound 1 (by decide) rawFrame01Block0776 rawFrame01Block0776_adjacent_checked
theorem rawFrame01Block0776_size_checked : (rawFrame01Block0776.size==256)=true := by decide +kernel
theorem rawFrame01Block0776_boundary_checked : decide (rawFrame01Block0775[rawFrame01Block0775.size-1]!.singletonWord < rawFrame01Block0776[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame01Block0776_checked

theorem rawFrame01Block0777_adjacent_checked : adjacentBlockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) (familyProgram 1) rawFrame01Block0777=true := by decide +kernel
theorem rawFrame01Block0777_checked : blockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) rawFrame01Block0777=true := adjacent_block_sound 1 (by decide) rawFrame01Block0777 rawFrame01Block0777_adjacent_checked
theorem rawFrame01Block0777_size_checked : (rawFrame01Block0777.size==256)=true := by decide +kernel
theorem rawFrame01Block0777_boundary_checked : decide (rawFrame01Block0776[rawFrame01Block0776.size-1]!.singletonWord < rawFrame01Block0777[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame01Block0777_checked

theorem rawFrame01Block0778_adjacent_checked : adjacentBlockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) (familyProgram 1) rawFrame01Block0778=true := by decide +kernel
theorem rawFrame01Block0778_checked : blockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) rawFrame01Block0778=true := adjacent_block_sound 1 (by decide) rawFrame01Block0778 rawFrame01Block0778_adjacent_checked
theorem rawFrame01Block0778_size_checked : (rawFrame01Block0778.size==256)=true := by decide +kernel
theorem rawFrame01Block0778_boundary_checked : decide (rawFrame01Block0777[rawFrame01Block0777.size-1]!.singletonWord < rawFrame01Block0778[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame01Block0778_checked

theorem rawFrame01Block0779_adjacent_checked : adjacentBlockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) (familyProgram 1) rawFrame01Block0779=true := by decide +kernel
theorem rawFrame01Block0779_checked : blockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) rawFrame01Block0779=true := adjacent_block_sound 1 (by decide) rawFrame01Block0779 rawFrame01Block0779_adjacent_checked
theorem rawFrame01Block0779_size_checked : (rawFrame01Block0779.size==256)=true := by decide +kernel
theorem rawFrame01Block0779_boundary_checked : decide (rawFrame01Block0778[rawFrame01Block0778.size-1]!.singletonWord < rawFrame01Block0779[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame01Block0779_checked

theorem rawFrame01Block0780_adjacent_checked : adjacentBlockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) (familyProgram 1) rawFrame01Block0780=true := by decide +kernel
theorem rawFrame01Block0780_checked : blockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) rawFrame01Block0780=true := adjacent_block_sound 1 (by decide) rawFrame01Block0780 rawFrame01Block0780_adjacent_checked
theorem rawFrame01Block0780_size_checked : (rawFrame01Block0780.size==256)=true := by decide +kernel
theorem rawFrame01Block0780_boundary_checked : decide (rawFrame01Block0779[rawFrame01Block0779.size-1]!.singletonWord < rawFrame01Block0780[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame01Block0780_checked

theorem rawFrame01Block0781_adjacent_checked : adjacentBlockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) (familyProgram 1) rawFrame01Block0781=true := by decide +kernel
theorem rawFrame01Block0781_checked : blockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) rawFrame01Block0781=true := adjacent_block_sound 1 (by decide) rawFrame01Block0781 rawFrame01Block0781_adjacent_checked
theorem rawFrame01Block0781_size_checked : (rawFrame01Block0781.size==256)=true := by decide +kernel
theorem rawFrame01Block0781_boundary_checked : decide (rawFrame01Block0780[rawFrame01Block0780.size-1]!.singletonWord < rawFrame01Block0781[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame01Block0781_checked

theorem rawFrame01Block0782_adjacent_checked : adjacentBlockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) (familyProgram 1) rawFrame01Block0782=true := by decide +kernel
theorem rawFrame01Block0782_checked : blockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) rawFrame01Block0782=true := adjacent_block_sound 1 (by decide) rawFrame01Block0782 rawFrame01Block0782_adjacent_checked
theorem rawFrame01Block0782_size_checked : (rawFrame01Block0782.size==256)=true := by decide +kernel
theorem rawFrame01Block0782_boundary_checked : decide (rawFrame01Block0781[rawFrame01Block0781.size-1]!.singletonWord < rawFrame01Block0782[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame01Block0782_checked

theorem rawFrame01Block0783_adjacent_checked : adjacentBlockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) (familyProgram 1) rawFrame01Block0783=true := by decide +kernel
theorem rawFrame01Block0783_checked : blockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) rawFrame01Block0783=true := adjacent_block_sound 1 (by decide) rawFrame01Block0783 rawFrame01Block0783_adjacent_checked
theorem rawFrame01Block0783_size_checked : (rawFrame01Block0783.size==256)=true := by decide +kernel
theorem rawFrame01Block0783_boundary_checked : decide (rawFrame01Block0782[rawFrame01Block0782.size-1]!.singletonWord < rawFrame01Block0783[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame01Block0783_checked

theorem rawFrame01Block0784_adjacent_checked : adjacentBlockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) (familyProgram 1) rawFrame01Block0784=true := by decide +kernel
theorem rawFrame01Block0784_checked : blockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) rawFrame01Block0784=true := adjacent_block_sound 1 (by decide) rawFrame01Block0784 rawFrame01Block0784_adjacent_checked
theorem rawFrame01Block0784_size_checked : (rawFrame01Block0784.size==256)=true := by decide +kernel
theorem rawFrame01Block0784_boundary_checked : decide (rawFrame01Block0783[rawFrame01Block0783.size-1]!.singletonWord < rawFrame01Block0784[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame01Block0784_checked

theorem rawFrame01Block0785_adjacent_checked : adjacentBlockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) (familyProgram 1) rawFrame01Block0785=true := by decide +kernel
theorem rawFrame01Block0785_checked : blockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) rawFrame01Block0785=true := adjacent_block_sound 1 (by decide) rawFrame01Block0785 rawFrame01Block0785_adjacent_checked
theorem rawFrame01Block0785_size_checked : (rawFrame01Block0785.size==256)=true := by decide +kernel
theorem rawFrame01Block0785_boundary_checked : decide (rawFrame01Block0784[rawFrame01Block0784.size-1]!.singletonWord < rawFrame01Block0785[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame01Block0785_checked

theorem rawFrame01Block0786_adjacent_checked : adjacentBlockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) (familyProgram 1) rawFrame01Block0786=true := by decide +kernel
theorem rawFrame01Block0786_checked : blockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) rawFrame01Block0786=true := adjacent_block_sound 1 (by decide) rawFrame01Block0786 rawFrame01Block0786_adjacent_checked
theorem rawFrame01Block0786_size_checked : (rawFrame01Block0786.size==256)=true := by decide +kernel
theorem rawFrame01Block0786_boundary_checked : decide (rawFrame01Block0785[rawFrame01Block0785.size-1]!.singletonWord < rawFrame01Block0786[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame01Block0786_checked

theorem rawFrame01Block0787_adjacent_checked : adjacentBlockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) (familyProgram 1) rawFrame01Block0787=true := by decide +kernel
theorem rawFrame01Block0787_checked : blockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) rawFrame01Block0787=true := adjacent_block_sound 1 (by decide) rawFrame01Block0787 rawFrame01Block0787_adjacent_checked
theorem rawFrame01Block0787_size_checked : (rawFrame01Block0787.size==256)=true := by decide +kernel
theorem rawFrame01Block0787_boundary_checked : decide (rawFrame01Block0786[rawFrame01Block0786.size-1]!.singletonWord < rawFrame01Block0787[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame01Block0787_checked

theorem rawFrame01Block0788_adjacent_checked : adjacentBlockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) (familyProgram 1) rawFrame01Block0788=true := by decide +kernel
theorem rawFrame01Block0788_checked : blockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) rawFrame01Block0788=true := adjacent_block_sound 1 (by decide) rawFrame01Block0788 rawFrame01Block0788_adjacent_checked
theorem rawFrame01Block0788_size_checked : (rawFrame01Block0788.size==256)=true := by decide +kernel
theorem rawFrame01Block0788_boundary_checked : decide (rawFrame01Block0787[rawFrame01Block0787.size-1]!.singletonWord < rawFrame01Block0788[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame01Block0788_checked

theorem rawFrame01Block0789_adjacent_checked : adjacentBlockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) (familyProgram 1) rawFrame01Block0789=true := by decide +kernel
theorem rawFrame01Block0789_checked : blockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) rawFrame01Block0789=true := adjacent_block_sound 1 (by decide) rawFrame01Block0789 rawFrame01Block0789_adjacent_checked
theorem rawFrame01Block0789_size_checked : (rawFrame01Block0789.size==256)=true := by decide +kernel
theorem rawFrame01Block0789_boundary_checked : decide (rawFrame01Block0788[rawFrame01Block0788.size-1]!.singletonWord < rawFrame01Block0789[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame01Block0789_checked

theorem rawFrame01Block0790_adjacent_checked : adjacentBlockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) (familyProgram 1) rawFrame01Block0790=true := by decide +kernel
theorem rawFrame01Block0790_checked : blockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) rawFrame01Block0790=true := adjacent_block_sound 1 (by decide) rawFrame01Block0790 rawFrame01Block0790_adjacent_checked
theorem rawFrame01Block0790_size_checked : (rawFrame01Block0790.size==256)=true := by decide +kernel
theorem rawFrame01Block0790_boundary_checked : decide (rawFrame01Block0789[rawFrame01Block0789.size-1]!.singletonWord < rawFrame01Block0790[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame01Block0790_checked

theorem rawFrame01Block0791_adjacent_checked : adjacentBlockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) (familyProgram 1) rawFrame01Block0791=true := by decide +kernel
theorem rawFrame01Block0791_checked : blockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) rawFrame01Block0791=true := adjacent_block_sound 1 (by decide) rawFrame01Block0791 rawFrame01Block0791_adjacent_checked
theorem rawFrame01Block0791_size_checked : (rawFrame01Block0791.size==256)=true := by decide +kernel
theorem rawFrame01Block0791_boundary_checked : decide (rawFrame01Block0790[rawFrame01Block0790.size-1]!.singletonWord < rawFrame01Block0791[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame01Block0791_checked

theorem rawFrame01Block0792_adjacent_checked : adjacentBlockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) (familyProgram 1) rawFrame01Block0792=true := by decide +kernel
theorem rawFrame01Block0792_checked : blockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) rawFrame01Block0792=true := adjacent_block_sound 1 (by decide) rawFrame01Block0792 rawFrame01Block0792_adjacent_checked
theorem rawFrame01Block0792_size_checked : (rawFrame01Block0792.size==256)=true := by decide +kernel
theorem rawFrame01Block0792_boundary_checked : decide (rawFrame01Block0791[rawFrame01Block0791.size-1]!.singletonWord < rawFrame01Block0792[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame01Block0792_checked

theorem rawFrame01Block0793_adjacent_checked : adjacentBlockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) (familyProgram 1) rawFrame01Block0793=true := by decide +kernel
theorem rawFrame01Block0793_checked : blockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) rawFrame01Block0793=true := adjacent_block_sound 1 (by decide) rawFrame01Block0793 rawFrame01Block0793_adjacent_checked
theorem rawFrame01Block0793_size_checked : (rawFrame01Block0793.size==256)=true := by decide +kernel
theorem rawFrame01Block0793_boundary_checked : decide (rawFrame01Block0792[rawFrame01Block0792.size-1]!.singletonWord < rawFrame01Block0793[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame01Block0793_checked

theorem rawFrame01Block0794_adjacent_checked : adjacentBlockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) (familyProgram 1) rawFrame01Block0794=true := by decide +kernel
theorem rawFrame01Block0794_checked : blockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) rawFrame01Block0794=true := adjacent_block_sound 1 (by decide) rawFrame01Block0794 rawFrame01Block0794_adjacent_checked
theorem rawFrame01Block0794_size_checked : (rawFrame01Block0794.size==256)=true := by decide +kernel
theorem rawFrame01Block0794_boundary_checked : decide (rawFrame01Block0793[rawFrame01Block0793.size-1]!.singletonWord < rawFrame01Block0794[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame01Block0794_checked

theorem rawFrame01Block0795_adjacent_checked : adjacentBlockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) (familyProgram 1) rawFrame01Block0795=true := by decide +kernel
theorem rawFrame01Block0795_checked : blockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) rawFrame01Block0795=true := adjacent_block_sound 1 (by decide) rawFrame01Block0795 rawFrame01Block0795_adjacent_checked
theorem rawFrame01Block0795_size_checked : (rawFrame01Block0795.size==256)=true := by decide +kernel
theorem rawFrame01Block0795_boundary_checked : decide (rawFrame01Block0794[rawFrame01Block0794.size-1]!.singletonWord < rawFrame01Block0795[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame01Block0795_checked

theorem rawFrame01Block0796_adjacent_checked : adjacentBlockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) (familyProgram 1) rawFrame01Block0796=true := by decide +kernel
theorem rawFrame01Block0796_checked : blockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) rawFrame01Block0796=true := adjacent_block_sound 1 (by decide) rawFrame01Block0796 rawFrame01Block0796_adjacent_checked
theorem rawFrame01Block0796_size_checked : (rawFrame01Block0796.size==256)=true := by decide +kernel
theorem rawFrame01Block0796_boundary_checked : decide (rawFrame01Block0795[rawFrame01Block0795.size-1]!.singletonWord < rawFrame01Block0796[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame01Block0796_checked

theorem rawFrame01Block0797_adjacent_checked : adjacentBlockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) (familyProgram 1) rawFrame01Block0797=true := by decide +kernel
theorem rawFrame01Block0797_checked : blockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) rawFrame01Block0797=true := adjacent_block_sound 1 (by decide) rawFrame01Block0797 rawFrame01Block0797_adjacent_checked
theorem rawFrame01Block0797_size_checked : (rawFrame01Block0797.size==256)=true := by decide +kernel
theorem rawFrame01Block0797_boundary_checked : decide (rawFrame01Block0796[rawFrame01Block0796.size-1]!.singletonWord < rawFrame01Block0797[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame01Block0797_checked

theorem rawFrame01Block0798_adjacent_checked : adjacentBlockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) (familyProgram 1) rawFrame01Block0798=true := by decide +kernel
theorem rawFrame01Block0798_checked : blockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) rawFrame01Block0798=true := adjacent_block_sound 1 (by decide) rawFrame01Block0798 rawFrame01Block0798_adjacent_checked
theorem rawFrame01Block0798_size_checked : (rawFrame01Block0798.size==256)=true := by decide +kernel
theorem rawFrame01Block0798_boundary_checked : decide (rawFrame01Block0797[rawFrame01Block0797.size-1]!.singletonWord < rawFrame01Block0798[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame01Block0798_checked

theorem rawFrame01Block0799_adjacent_checked : adjacentBlockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) (familyProgram 1) rawFrame01Block0799=true := by decide +kernel
theorem rawFrame01Block0799_checked : blockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) rawFrame01Block0799=true := adjacent_block_sound 1 (by decide) rawFrame01Block0799 rawFrame01Block0799_adjacent_checked
theorem rawFrame01Block0799_size_checked : (rawFrame01Block0799.size==256)=true := by decide +kernel
theorem rawFrame01Block0799_boundary_checked : decide (rawFrame01Block0798[rawFrame01Block0798.size-1]!.singletonWord < rawFrame01Block0799[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame01Block0799_checked

end TanukiP62.RawSyndromeCover.CertificateData
