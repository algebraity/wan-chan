import P_6_2.output_graph_raw_syndrome_cover_verification.Frame00Part149
import P_6_2.output_graph_raw_syndrome_cover_verification.Frames
import P_6_2.output_graph_raw_syndrome_cover_verification.NormalizedTargets
import P_6_2.output_graph_raw_syndrome_cover_verification.Checks
import P_6_2.output_graph_raw_syndrome_cover_verification.AdjacentListEvaluation
import P_6_2.output_graph_raw_syndrome_cover_verification.Frame00Part148
namespace TanukiP62.RawSyndromeCover.CertificateData
open CoordinateSwapEvaluation
set_option maxHeartbeats 0
set_option maxRecDepth 100000

theorem rawFrame00Block4768_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block4768=true := by decide +kernel
theorem rawFrame00Block4768_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block4768=true := adjacent_block_sound 0 (by decide) rawFrame00Block4768 rawFrame00Block4768_adjacent_checked
theorem rawFrame00Block4768_size_checked : (rawFrame00Block4768.size==256)=true := by decide +kernel
theorem rawFrame00Block4768_boundary_checked : decide (rawFrame00Block4767[rawFrame00Block4767.size-1]!.singletonWord < rawFrame00Block4768[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block4768_checked

theorem rawFrame00Block4769_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block4769=true := by decide +kernel
theorem rawFrame00Block4769_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block4769=true := adjacent_block_sound 0 (by decide) rawFrame00Block4769 rawFrame00Block4769_adjacent_checked
theorem rawFrame00Block4769_size_checked : (rawFrame00Block4769.size==256)=true := by decide +kernel
theorem rawFrame00Block4769_boundary_checked : decide (rawFrame00Block4768[rawFrame00Block4768.size-1]!.singletonWord < rawFrame00Block4769[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block4769_checked

theorem rawFrame00Block4770_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block4770=true := by decide +kernel
theorem rawFrame00Block4770_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block4770=true := adjacent_block_sound 0 (by decide) rawFrame00Block4770 rawFrame00Block4770_adjacent_checked
theorem rawFrame00Block4770_size_checked : (rawFrame00Block4770.size==256)=true := by decide +kernel
theorem rawFrame00Block4770_boundary_checked : decide (rawFrame00Block4769[rawFrame00Block4769.size-1]!.singletonWord < rawFrame00Block4770[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block4770_checked

theorem rawFrame00Block4771_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block4771=true := by decide +kernel
theorem rawFrame00Block4771_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block4771=true := adjacent_block_sound 0 (by decide) rawFrame00Block4771 rawFrame00Block4771_adjacent_checked
theorem rawFrame00Block4771_size_checked : (rawFrame00Block4771.size==256)=true := by decide +kernel
theorem rawFrame00Block4771_boundary_checked : decide (rawFrame00Block4770[rawFrame00Block4770.size-1]!.singletonWord < rawFrame00Block4771[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block4771_checked

theorem rawFrame00Block4772_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block4772=true := by decide +kernel
theorem rawFrame00Block4772_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block4772=true := adjacent_block_sound 0 (by decide) rawFrame00Block4772 rawFrame00Block4772_adjacent_checked
theorem rawFrame00Block4772_size_checked : (rawFrame00Block4772.size==256)=true := by decide +kernel
theorem rawFrame00Block4772_boundary_checked : decide (rawFrame00Block4771[rawFrame00Block4771.size-1]!.singletonWord < rawFrame00Block4772[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block4772_checked

theorem rawFrame00Block4773_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block4773=true := by decide +kernel
theorem rawFrame00Block4773_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block4773=true := adjacent_block_sound 0 (by decide) rawFrame00Block4773 rawFrame00Block4773_adjacent_checked
theorem rawFrame00Block4773_size_checked : (rawFrame00Block4773.size==256)=true := by decide +kernel
theorem rawFrame00Block4773_boundary_checked : decide (rawFrame00Block4772[rawFrame00Block4772.size-1]!.singletonWord < rawFrame00Block4773[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block4773_checked

theorem rawFrame00Block4774_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block4774=true := by decide +kernel
theorem rawFrame00Block4774_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block4774=true := adjacent_block_sound 0 (by decide) rawFrame00Block4774 rawFrame00Block4774_adjacent_checked
theorem rawFrame00Block4774_size_checked : (rawFrame00Block4774.size==256)=true := by decide +kernel
theorem rawFrame00Block4774_boundary_checked : decide (rawFrame00Block4773[rawFrame00Block4773.size-1]!.singletonWord < rawFrame00Block4774[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block4774_checked

theorem rawFrame00Block4775_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block4775=true := by decide +kernel
theorem rawFrame00Block4775_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block4775=true := adjacent_block_sound 0 (by decide) rawFrame00Block4775 rawFrame00Block4775_adjacent_checked
theorem rawFrame00Block4775_size_checked : (rawFrame00Block4775.size==256)=true := by decide +kernel
theorem rawFrame00Block4775_boundary_checked : decide (rawFrame00Block4774[rawFrame00Block4774.size-1]!.singletonWord < rawFrame00Block4775[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block4775_checked

theorem rawFrame00Block4776_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block4776=true := by decide +kernel
theorem rawFrame00Block4776_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block4776=true := adjacent_block_sound 0 (by decide) rawFrame00Block4776 rawFrame00Block4776_adjacent_checked
theorem rawFrame00Block4776_size_checked : (rawFrame00Block4776.size==256)=true := by decide +kernel
theorem rawFrame00Block4776_boundary_checked : decide (rawFrame00Block4775[rawFrame00Block4775.size-1]!.singletonWord < rawFrame00Block4776[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block4776_checked

theorem rawFrame00Block4777_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block4777=true := by decide +kernel
theorem rawFrame00Block4777_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block4777=true := adjacent_block_sound 0 (by decide) rawFrame00Block4777 rawFrame00Block4777_adjacent_checked
theorem rawFrame00Block4777_size_checked : (rawFrame00Block4777.size==256)=true := by decide +kernel
theorem rawFrame00Block4777_boundary_checked : decide (rawFrame00Block4776[rawFrame00Block4776.size-1]!.singletonWord < rawFrame00Block4777[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block4777_checked

theorem rawFrame00Block4778_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block4778=true := by decide +kernel
theorem rawFrame00Block4778_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block4778=true := adjacent_block_sound 0 (by decide) rawFrame00Block4778 rawFrame00Block4778_adjacent_checked
theorem rawFrame00Block4778_size_checked : (rawFrame00Block4778.size==256)=true := by decide +kernel
theorem rawFrame00Block4778_boundary_checked : decide (rawFrame00Block4777[rawFrame00Block4777.size-1]!.singletonWord < rawFrame00Block4778[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block4778_checked

theorem rawFrame00Block4779_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block4779=true := by decide +kernel
theorem rawFrame00Block4779_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block4779=true := adjacent_block_sound 0 (by decide) rawFrame00Block4779 rawFrame00Block4779_adjacent_checked
theorem rawFrame00Block4779_size_checked : (rawFrame00Block4779.size==256)=true := by decide +kernel
theorem rawFrame00Block4779_boundary_checked : decide (rawFrame00Block4778[rawFrame00Block4778.size-1]!.singletonWord < rawFrame00Block4779[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block4779_checked

theorem rawFrame00Block4780_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block4780=true := by decide +kernel
theorem rawFrame00Block4780_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block4780=true := adjacent_block_sound 0 (by decide) rawFrame00Block4780 rawFrame00Block4780_adjacent_checked
theorem rawFrame00Block4780_size_checked : (rawFrame00Block4780.size==256)=true := by decide +kernel
theorem rawFrame00Block4780_boundary_checked : decide (rawFrame00Block4779[rawFrame00Block4779.size-1]!.singletonWord < rawFrame00Block4780[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block4780_checked

theorem rawFrame00Block4781_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block4781=true := by decide +kernel
theorem rawFrame00Block4781_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block4781=true := adjacent_block_sound 0 (by decide) rawFrame00Block4781 rawFrame00Block4781_adjacent_checked
theorem rawFrame00Block4781_size_checked : (rawFrame00Block4781.size==256)=true := by decide +kernel
theorem rawFrame00Block4781_boundary_checked : decide (rawFrame00Block4780[rawFrame00Block4780.size-1]!.singletonWord < rawFrame00Block4781[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block4781_checked

theorem rawFrame00Block4782_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block4782=true := by decide +kernel
theorem rawFrame00Block4782_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block4782=true := adjacent_block_sound 0 (by decide) rawFrame00Block4782 rawFrame00Block4782_adjacent_checked
theorem rawFrame00Block4782_size_checked : (rawFrame00Block4782.size==256)=true := by decide +kernel
theorem rawFrame00Block4782_boundary_checked : decide (rawFrame00Block4781[rawFrame00Block4781.size-1]!.singletonWord < rawFrame00Block4782[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block4782_checked

theorem rawFrame00Block4783_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block4783=true := by decide +kernel
theorem rawFrame00Block4783_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block4783=true := adjacent_block_sound 0 (by decide) rawFrame00Block4783 rawFrame00Block4783_adjacent_checked
theorem rawFrame00Block4783_size_checked : (rawFrame00Block4783.size==256)=true := by decide +kernel
theorem rawFrame00Block4783_boundary_checked : decide (rawFrame00Block4782[rawFrame00Block4782.size-1]!.singletonWord < rawFrame00Block4783[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block4783_checked

theorem rawFrame00Block4784_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block4784=true := by decide +kernel
theorem rawFrame00Block4784_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block4784=true := adjacent_block_sound 0 (by decide) rawFrame00Block4784 rawFrame00Block4784_adjacent_checked
theorem rawFrame00Block4784_size_checked : (rawFrame00Block4784.size==256)=true := by decide +kernel
theorem rawFrame00Block4784_boundary_checked : decide (rawFrame00Block4783[rawFrame00Block4783.size-1]!.singletonWord < rawFrame00Block4784[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block4784_checked

theorem rawFrame00Block4785_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block4785=true := by decide +kernel
theorem rawFrame00Block4785_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block4785=true := adjacent_block_sound 0 (by decide) rawFrame00Block4785 rawFrame00Block4785_adjacent_checked
theorem rawFrame00Block4785_size_checked : (rawFrame00Block4785.size==256)=true := by decide +kernel
theorem rawFrame00Block4785_boundary_checked : decide (rawFrame00Block4784[rawFrame00Block4784.size-1]!.singletonWord < rawFrame00Block4785[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block4785_checked

theorem rawFrame00Block4786_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block4786=true := by decide +kernel
theorem rawFrame00Block4786_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block4786=true := adjacent_block_sound 0 (by decide) rawFrame00Block4786 rawFrame00Block4786_adjacent_checked
theorem rawFrame00Block4786_size_checked : (rawFrame00Block4786.size==256)=true := by decide +kernel
theorem rawFrame00Block4786_boundary_checked : decide (rawFrame00Block4785[rawFrame00Block4785.size-1]!.singletonWord < rawFrame00Block4786[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block4786_checked

theorem rawFrame00Block4787_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block4787=true := by decide +kernel
theorem rawFrame00Block4787_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block4787=true := adjacent_block_sound 0 (by decide) rawFrame00Block4787 rawFrame00Block4787_adjacent_checked
theorem rawFrame00Block4787_size_checked : (rawFrame00Block4787.size==256)=true := by decide +kernel
theorem rawFrame00Block4787_boundary_checked : decide (rawFrame00Block4786[rawFrame00Block4786.size-1]!.singletonWord < rawFrame00Block4787[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block4787_checked

theorem rawFrame00Block4788_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block4788=true := by decide +kernel
theorem rawFrame00Block4788_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block4788=true := adjacent_block_sound 0 (by decide) rawFrame00Block4788 rawFrame00Block4788_adjacent_checked
theorem rawFrame00Block4788_size_checked : (rawFrame00Block4788.size==256)=true := by decide +kernel
theorem rawFrame00Block4788_boundary_checked : decide (rawFrame00Block4787[rawFrame00Block4787.size-1]!.singletonWord < rawFrame00Block4788[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block4788_checked

theorem rawFrame00Block4789_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block4789=true := by decide +kernel
theorem rawFrame00Block4789_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block4789=true := adjacent_block_sound 0 (by decide) rawFrame00Block4789 rawFrame00Block4789_adjacent_checked
theorem rawFrame00Block4789_size_checked : (rawFrame00Block4789.size==256)=true := by decide +kernel
theorem rawFrame00Block4789_boundary_checked : decide (rawFrame00Block4788[rawFrame00Block4788.size-1]!.singletonWord < rawFrame00Block4789[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block4789_checked

theorem rawFrame00Block4790_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block4790=true := by decide +kernel
theorem rawFrame00Block4790_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block4790=true := adjacent_block_sound 0 (by decide) rawFrame00Block4790 rawFrame00Block4790_adjacent_checked
theorem rawFrame00Block4790_size_checked : (rawFrame00Block4790.size==256)=true := by decide +kernel
theorem rawFrame00Block4790_boundary_checked : decide (rawFrame00Block4789[rawFrame00Block4789.size-1]!.singletonWord < rawFrame00Block4790[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block4790_checked

theorem rawFrame00Block4791_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block4791=true := by decide +kernel
theorem rawFrame00Block4791_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block4791=true := adjacent_block_sound 0 (by decide) rawFrame00Block4791 rawFrame00Block4791_adjacent_checked
theorem rawFrame00Block4791_size_checked : (rawFrame00Block4791.size==256)=true := by decide +kernel
theorem rawFrame00Block4791_boundary_checked : decide (rawFrame00Block4790[rawFrame00Block4790.size-1]!.singletonWord < rawFrame00Block4791[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block4791_checked

theorem rawFrame00Block4792_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block4792=true := by decide +kernel
theorem rawFrame00Block4792_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block4792=true := adjacent_block_sound 0 (by decide) rawFrame00Block4792 rawFrame00Block4792_adjacent_checked
theorem rawFrame00Block4792_size_checked : (rawFrame00Block4792.size==256)=true := by decide +kernel
theorem rawFrame00Block4792_boundary_checked : decide (rawFrame00Block4791[rawFrame00Block4791.size-1]!.singletonWord < rawFrame00Block4792[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block4792_checked

theorem rawFrame00Block4793_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block4793=true := by decide +kernel
theorem rawFrame00Block4793_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block4793=true := adjacent_block_sound 0 (by decide) rawFrame00Block4793 rawFrame00Block4793_adjacent_checked
theorem rawFrame00Block4793_size_checked : (rawFrame00Block4793.size==256)=true := by decide +kernel
theorem rawFrame00Block4793_boundary_checked : decide (rawFrame00Block4792[rawFrame00Block4792.size-1]!.singletonWord < rawFrame00Block4793[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block4793_checked

theorem rawFrame00Block4794_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block4794=true := by decide +kernel
theorem rawFrame00Block4794_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block4794=true := adjacent_block_sound 0 (by decide) rawFrame00Block4794 rawFrame00Block4794_adjacent_checked
theorem rawFrame00Block4794_size_checked : (rawFrame00Block4794.size==256)=true := by decide +kernel
theorem rawFrame00Block4794_boundary_checked : decide (rawFrame00Block4793[rawFrame00Block4793.size-1]!.singletonWord < rawFrame00Block4794[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block4794_checked

theorem rawFrame00Block4795_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block4795=true := by decide +kernel
theorem rawFrame00Block4795_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block4795=true := adjacent_block_sound 0 (by decide) rawFrame00Block4795 rawFrame00Block4795_adjacent_checked
theorem rawFrame00Block4795_size_checked : (rawFrame00Block4795.size==256)=true := by decide +kernel
theorem rawFrame00Block4795_boundary_checked : decide (rawFrame00Block4794[rawFrame00Block4794.size-1]!.singletonWord < rawFrame00Block4795[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block4795_checked

theorem rawFrame00Block4796_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block4796=true := by decide +kernel
theorem rawFrame00Block4796_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block4796=true := adjacent_block_sound 0 (by decide) rawFrame00Block4796 rawFrame00Block4796_adjacent_checked
theorem rawFrame00Block4796_size_checked : (rawFrame00Block4796.size==256)=true := by decide +kernel
theorem rawFrame00Block4796_boundary_checked : decide (rawFrame00Block4795[rawFrame00Block4795.size-1]!.singletonWord < rawFrame00Block4796[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block4796_checked

theorem rawFrame00Block4797_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block4797=true := by decide +kernel
theorem rawFrame00Block4797_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block4797=true := adjacent_block_sound 0 (by decide) rawFrame00Block4797 rawFrame00Block4797_adjacent_checked
theorem rawFrame00Block4797_size_checked : (rawFrame00Block4797.size==256)=true := by decide +kernel
theorem rawFrame00Block4797_boundary_checked : decide (rawFrame00Block4796[rawFrame00Block4796.size-1]!.singletonWord < rawFrame00Block4797[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block4797_checked

theorem rawFrame00Block4798_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block4798=true := by decide +kernel
theorem rawFrame00Block4798_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block4798=true := adjacent_block_sound 0 (by decide) rawFrame00Block4798 rawFrame00Block4798_adjacent_checked
theorem rawFrame00Block4798_size_checked : (rawFrame00Block4798.size==256)=true := by decide +kernel
theorem rawFrame00Block4798_boundary_checked : decide (rawFrame00Block4797[rawFrame00Block4797.size-1]!.singletonWord < rawFrame00Block4798[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block4798_checked

theorem rawFrame00Block4799_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block4799=true := by decide +kernel
theorem rawFrame00Block4799_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block4799=true := adjacent_block_sound 0 (by decide) rawFrame00Block4799 rawFrame00Block4799_adjacent_checked
theorem rawFrame00Block4799_size_checked : (rawFrame00Block4799.size==256)=true := by decide +kernel
theorem rawFrame00Block4799_boundary_checked : decide (rawFrame00Block4798[rawFrame00Block4798.size-1]!.singletonWord < rawFrame00Block4799[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block4799_checked

end TanukiP62.RawSyndromeCover.CertificateData
