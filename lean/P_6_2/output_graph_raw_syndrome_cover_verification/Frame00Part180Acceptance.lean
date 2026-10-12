import P_6_2.output_graph_raw_syndrome_cover_verification.Frame00Part180
import P_6_2.output_graph_raw_syndrome_cover_verification.Frames
import P_6_2.output_graph_raw_syndrome_cover_verification.NormalizedTargets
import P_6_2.output_graph_raw_syndrome_cover_verification.Checks
import P_6_2.output_graph_raw_syndrome_cover_verification.AdjacentListEvaluation
import P_6_2.output_graph_raw_syndrome_cover_verification.Frame00Part179
namespace TanukiP62.RawSyndromeCover.CertificateData
open CoordinateSwapEvaluation
set_option maxHeartbeats 0
set_option maxRecDepth 100000

theorem rawFrame00Block5760_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block5760=true := by decide +kernel
theorem rawFrame00Block5760_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block5760=true := adjacent_block_sound 0 (by decide) rawFrame00Block5760 rawFrame00Block5760_adjacent_checked
theorem rawFrame00Block5760_size_checked : (rawFrame00Block5760.size==256)=true := by decide +kernel
theorem rawFrame00Block5760_boundary_checked : decide (rawFrame00Block5759[rawFrame00Block5759.size-1]!.singletonWord < rawFrame00Block5760[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block5760_checked

theorem rawFrame00Block5761_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block5761=true := by decide +kernel
theorem rawFrame00Block5761_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block5761=true := adjacent_block_sound 0 (by decide) rawFrame00Block5761 rawFrame00Block5761_adjacent_checked
theorem rawFrame00Block5761_size_checked : (rawFrame00Block5761.size==256)=true := by decide +kernel
theorem rawFrame00Block5761_boundary_checked : decide (rawFrame00Block5760[rawFrame00Block5760.size-1]!.singletonWord < rawFrame00Block5761[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block5761_checked

theorem rawFrame00Block5762_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block5762=true := by decide +kernel
theorem rawFrame00Block5762_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block5762=true := adjacent_block_sound 0 (by decide) rawFrame00Block5762 rawFrame00Block5762_adjacent_checked
theorem rawFrame00Block5762_size_checked : (rawFrame00Block5762.size==256)=true := by decide +kernel
theorem rawFrame00Block5762_boundary_checked : decide (rawFrame00Block5761[rawFrame00Block5761.size-1]!.singletonWord < rawFrame00Block5762[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block5762_checked

theorem rawFrame00Block5763_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block5763=true := by decide +kernel
theorem rawFrame00Block5763_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block5763=true := adjacent_block_sound 0 (by decide) rawFrame00Block5763 rawFrame00Block5763_adjacent_checked
theorem rawFrame00Block5763_size_checked : (rawFrame00Block5763.size==256)=true := by decide +kernel
theorem rawFrame00Block5763_boundary_checked : decide (rawFrame00Block5762[rawFrame00Block5762.size-1]!.singletonWord < rawFrame00Block5763[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block5763_checked

theorem rawFrame00Block5764_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block5764=true := by decide +kernel
theorem rawFrame00Block5764_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block5764=true := adjacent_block_sound 0 (by decide) rawFrame00Block5764 rawFrame00Block5764_adjacent_checked
theorem rawFrame00Block5764_size_checked : (rawFrame00Block5764.size==256)=true := by decide +kernel
theorem rawFrame00Block5764_boundary_checked : decide (rawFrame00Block5763[rawFrame00Block5763.size-1]!.singletonWord < rawFrame00Block5764[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block5764_checked

theorem rawFrame00Block5765_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block5765=true := by decide +kernel
theorem rawFrame00Block5765_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block5765=true := adjacent_block_sound 0 (by decide) rawFrame00Block5765 rawFrame00Block5765_adjacent_checked
theorem rawFrame00Block5765_size_checked : (rawFrame00Block5765.size==256)=true := by decide +kernel
theorem rawFrame00Block5765_boundary_checked : decide (rawFrame00Block5764[rawFrame00Block5764.size-1]!.singletonWord < rawFrame00Block5765[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block5765_checked

theorem rawFrame00Block5766_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block5766=true := by decide +kernel
theorem rawFrame00Block5766_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block5766=true := adjacent_block_sound 0 (by decide) rawFrame00Block5766 rawFrame00Block5766_adjacent_checked
theorem rawFrame00Block5766_size_checked : (rawFrame00Block5766.size==256)=true := by decide +kernel
theorem rawFrame00Block5766_boundary_checked : decide (rawFrame00Block5765[rawFrame00Block5765.size-1]!.singletonWord < rawFrame00Block5766[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block5766_checked

theorem rawFrame00Block5767_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block5767=true := by decide +kernel
theorem rawFrame00Block5767_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block5767=true := adjacent_block_sound 0 (by decide) rawFrame00Block5767 rawFrame00Block5767_adjacent_checked
theorem rawFrame00Block5767_size_checked : (rawFrame00Block5767.size==256)=true := by decide +kernel
theorem rawFrame00Block5767_boundary_checked : decide (rawFrame00Block5766[rawFrame00Block5766.size-1]!.singletonWord < rawFrame00Block5767[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block5767_checked

theorem rawFrame00Block5768_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block5768=true := by decide +kernel
theorem rawFrame00Block5768_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block5768=true := adjacent_block_sound 0 (by decide) rawFrame00Block5768 rawFrame00Block5768_adjacent_checked
theorem rawFrame00Block5768_size_checked : (rawFrame00Block5768.size==256)=true := by decide +kernel
theorem rawFrame00Block5768_boundary_checked : decide (rawFrame00Block5767[rawFrame00Block5767.size-1]!.singletonWord < rawFrame00Block5768[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block5768_checked

theorem rawFrame00Block5769_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block5769=true := by decide +kernel
theorem rawFrame00Block5769_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block5769=true := adjacent_block_sound 0 (by decide) rawFrame00Block5769 rawFrame00Block5769_adjacent_checked
theorem rawFrame00Block5769_size_checked : (rawFrame00Block5769.size==256)=true := by decide +kernel
theorem rawFrame00Block5769_boundary_checked : decide (rawFrame00Block5768[rawFrame00Block5768.size-1]!.singletonWord < rawFrame00Block5769[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block5769_checked

theorem rawFrame00Block5770_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block5770=true := by decide +kernel
theorem rawFrame00Block5770_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block5770=true := adjacent_block_sound 0 (by decide) rawFrame00Block5770 rawFrame00Block5770_adjacent_checked
theorem rawFrame00Block5770_size_checked : (rawFrame00Block5770.size==256)=true := by decide +kernel
theorem rawFrame00Block5770_boundary_checked : decide (rawFrame00Block5769[rawFrame00Block5769.size-1]!.singletonWord < rawFrame00Block5770[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block5770_checked

theorem rawFrame00Block5771_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block5771=true := by decide +kernel
theorem rawFrame00Block5771_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block5771=true := adjacent_block_sound 0 (by decide) rawFrame00Block5771 rawFrame00Block5771_adjacent_checked
theorem rawFrame00Block5771_size_checked : (rawFrame00Block5771.size==256)=true := by decide +kernel
theorem rawFrame00Block5771_boundary_checked : decide (rawFrame00Block5770[rawFrame00Block5770.size-1]!.singletonWord < rawFrame00Block5771[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block5771_checked

theorem rawFrame00Block5772_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block5772=true := by decide +kernel
theorem rawFrame00Block5772_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block5772=true := adjacent_block_sound 0 (by decide) rawFrame00Block5772 rawFrame00Block5772_adjacent_checked
theorem rawFrame00Block5772_size_checked : (rawFrame00Block5772.size==256)=true := by decide +kernel
theorem rawFrame00Block5772_boundary_checked : decide (rawFrame00Block5771[rawFrame00Block5771.size-1]!.singletonWord < rawFrame00Block5772[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block5772_checked

theorem rawFrame00Block5773_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block5773=true := by decide +kernel
theorem rawFrame00Block5773_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block5773=true := adjacent_block_sound 0 (by decide) rawFrame00Block5773 rawFrame00Block5773_adjacent_checked
theorem rawFrame00Block5773_size_checked : (rawFrame00Block5773.size==256)=true := by decide +kernel
theorem rawFrame00Block5773_boundary_checked : decide (rawFrame00Block5772[rawFrame00Block5772.size-1]!.singletonWord < rawFrame00Block5773[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block5773_checked

theorem rawFrame00Block5774_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block5774=true := by decide +kernel
theorem rawFrame00Block5774_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block5774=true := adjacent_block_sound 0 (by decide) rawFrame00Block5774 rawFrame00Block5774_adjacent_checked
theorem rawFrame00Block5774_size_checked : (rawFrame00Block5774.size==256)=true := by decide +kernel
theorem rawFrame00Block5774_boundary_checked : decide (rawFrame00Block5773[rawFrame00Block5773.size-1]!.singletonWord < rawFrame00Block5774[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block5774_checked

theorem rawFrame00Block5775_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block5775=true := by decide +kernel
theorem rawFrame00Block5775_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block5775=true := adjacent_block_sound 0 (by decide) rawFrame00Block5775 rawFrame00Block5775_adjacent_checked
theorem rawFrame00Block5775_size_checked : (rawFrame00Block5775.size==256)=true := by decide +kernel
theorem rawFrame00Block5775_boundary_checked : decide (rawFrame00Block5774[rawFrame00Block5774.size-1]!.singletonWord < rawFrame00Block5775[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block5775_checked

theorem rawFrame00Block5776_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block5776=true := by decide +kernel
theorem rawFrame00Block5776_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block5776=true := adjacent_block_sound 0 (by decide) rawFrame00Block5776 rawFrame00Block5776_adjacent_checked
theorem rawFrame00Block5776_size_checked : (rawFrame00Block5776.size==256)=true := by decide +kernel
theorem rawFrame00Block5776_boundary_checked : decide (rawFrame00Block5775[rawFrame00Block5775.size-1]!.singletonWord < rawFrame00Block5776[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block5776_checked

theorem rawFrame00Block5777_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block5777=true := by decide +kernel
theorem rawFrame00Block5777_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block5777=true := adjacent_block_sound 0 (by decide) rawFrame00Block5777 rawFrame00Block5777_adjacent_checked
theorem rawFrame00Block5777_size_checked : (rawFrame00Block5777.size==256)=true := by decide +kernel
theorem rawFrame00Block5777_boundary_checked : decide (rawFrame00Block5776[rawFrame00Block5776.size-1]!.singletonWord < rawFrame00Block5777[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block5777_checked

theorem rawFrame00Block5778_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block5778=true := by decide +kernel
theorem rawFrame00Block5778_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block5778=true := adjacent_block_sound 0 (by decide) rawFrame00Block5778 rawFrame00Block5778_adjacent_checked
theorem rawFrame00Block5778_size_checked : (rawFrame00Block5778.size==256)=true := by decide +kernel
theorem rawFrame00Block5778_boundary_checked : decide (rawFrame00Block5777[rawFrame00Block5777.size-1]!.singletonWord < rawFrame00Block5778[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block5778_checked

theorem rawFrame00Block5779_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block5779=true := by decide +kernel
theorem rawFrame00Block5779_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block5779=true := adjacent_block_sound 0 (by decide) rawFrame00Block5779 rawFrame00Block5779_adjacent_checked
theorem rawFrame00Block5779_size_checked : (rawFrame00Block5779.size==256)=true := by decide +kernel
theorem rawFrame00Block5779_boundary_checked : decide (rawFrame00Block5778[rawFrame00Block5778.size-1]!.singletonWord < rawFrame00Block5779[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block5779_checked

theorem rawFrame00Block5780_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block5780=true := by decide +kernel
theorem rawFrame00Block5780_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block5780=true := adjacent_block_sound 0 (by decide) rawFrame00Block5780 rawFrame00Block5780_adjacent_checked
theorem rawFrame00Block5780_size_checked : (rawFrame00Block5780.size==256)=true := by decide +kernel
theorem rawFrame00Block5780_boundary_checked : decide (rawFrame00Block5779[rawFrame00Block5779.size-1]!.singletonWord < rawFrame00Block5780[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block5780_checked

theorem rawFrame00Block5781_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block5781=true := by decide +kernel
theorem rawFrame00Block5781_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block5781=true := adjacent_block_sound 0 (by decide) rawFrame00Block5781 rawFrame00Block5781_adjacent_checked
theorem rawFrame00Block5781_size_checked : (rawFrame00Block5781.size==256)=true := by decide +kernel
theorem rawFrame00Block5781_boundary_checked : decide (rawFrame00Block5780[rawFrame00Block5780.size-1]!.singletonWord < rawFrame00Block5781[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block5781_checked

theorem rawFrame00Block5782_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block5782=true := by decide +kernel
theorem rawFrame00Block5782_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block5782=true := adjacent_block_sound 0 (by decide) rawFrame00Block5782 rawFrame00Block5782_adjacent_checked
theorem rawFrame00Block5782_size_checked : (rawFrame00Block5782.size==256)=true := by decide +kernel
theorem rawFrame00Block5782_boundary_checked : decide (rawFrame00Block5781[rawFrame00Block5781.size-1]!.singletonWord < rawFrame00Block5782[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block5782_checked

theorem rawFrame00Block5783_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block5783=true := by decide +kernel
theorem rawFrame00Block5783_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block5783=true := adjacent_block_sound 0 (by decide) rawFrame00Block5783 rawFrame00Block5783_adjacent_checked
theorem rawFrame00Block5783_size_checked : (rawFrame00Block5783.size==256)=true := by decide +kernel
theorem rawFrame00Block5783_boundary_checked : decide (rawFrame00Block5782[rawFrame00Block5782.size-1]!.singletonWord < rawFrame00Block5783[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block5783_checked

theorem rawFrame00Block5784_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block5784=true := by decide +kernel
theorem rawFrame00Block5784_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block5784=true := adjacent_block_sound 0 (by decide) rawFrame00Block5784 rawFrame00Block5784_adjacent_checked
theorem rawFrame00Block5784_size_checked : (rawFrame00Block5784.size==256)=true := by decide +kernel
theorem rawFrame00Block5784_boundary_checked : decide (rawFrame00Block5783[rawFrame00Block5783.size-1]!.singletonWord < rawFrame00Block5784[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block5784_checked

theorem rawFrame00Block5785_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block5785=true := by decide +kernel
theorem rawFrame00Block5785_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block5785=true := adjacent_block_sound 0 (by decide) rawFrame00Block5785 rawFrame00Block5785_adjacent_checked
theorem rawFrame00Block5785_size_checked : (rawFrame00Block5785.size==256)=true := by decide +kernel
theorem rawFrame00Block5785_boundary_checked : decide (rawFrame00Block5784[rawFrame00Block5784.size-1]!.singletonWord < rawFrame00Block5785[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block5785_checked

theorem rawFrame00Block5786_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block5786=true := by decide +kernel
theorem rawFrame00Block5786_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block5786=true := adjacent_block_sound 0 (by decide) rawFrame00Block5786 rawFrame00Block5786_adjacent_checked
theorem rawFrame00Block5786_size_checked : (rawFrame00Block5786.size==256)=true := by decide +kernel
theorem rawFrame00Block5786_boundary_checked : decide (rawFrame00Block5785[rawFrame00Block5785.size-1]!.singletonWord < rawFrame00Block5786[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block5786_checked

theorem rawFrame00Block5787_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block5787=true := by decide +kernel
theorem rawFrame00Block5787_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block5787=true := adjacent_block_sound 0 (by decide) rawFrame00Block5787 rawFrame00Block5787_adjacent_checked
theorem rawFrame00Block5787_size_checked : (rawFrame00Block5787.size==256)=true := by decide +kernel
theorem rawFrame00Block5787_boundary_checked : decide (rawFrame00Block5786[rawFrame00Block5786.size-1]!.singletonWord < rawFrame00Block5787[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block5787_checked

theorem rawFrame00Block5788_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block5788=true := by decide +kernel
theorem rawFrame00Block5788_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block5788=true := adjacent_block_sound 0 (by decide) rawFrame00Block5788 rawFrame00Block5788_adjacent_checked
theorem rawFrame00Block5788_size_checked : (rawFrame00Block5788.size==256)=true := by decide +kernel
theorem rawFrame00Block5788_boundary_checked : decide (rawFrame00Block5787[rawFrame00Block5787.size-1]!.singletonWord < rawFrame00Block5788[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block5788_checked

theorem rawFrame00Block5789_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block5789=true := by decide +kernel
theorem rawFrame00Block5789_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block5789=true := adjacent_block_sound 0 (by decide) rawFrame00Block5789 rawFrame00Block5789_adjacent_checked
theorem rawFrame00Block5789_size_checked : (rawFrame00Block5789.size==256)=true := by decide +kernel
theorem rawFrame00Block5789_boundary_checked : decide (rawFrame00Block5788[rawFrame00Block5788.size-1]!.singletonWord < rawFrame00Block5789[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block5789_checked

theorem rawFrame00Block5790_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block5790=true := by decide +kernel
theorem rawFrame00Block5790_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block5790=true := adjacent_block_sound 0 (by decide) rawFrame00Block5790 rawFrame00Block5790_adjacent_checked
theorem rawFrame00Block5790_size_checked : (rawFrame00Block5790.size==256)=true := by decide +kernel
theorem rawFrame00Block5790_boundary_checked : decide (rawFrame00Block5789[rawFrame00Block5789.size-1]!.singletonWord < rawFrame00Block5790[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block5790_checked

theorem rawFrame00Block5791_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block5791=true := by decide +kernel
theorem rawFrame00Block5791_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block5791=true := adjacent_block_sound 0 (by decide) rawFrame00Block5791 rawFrame00Block5791_adjacent_checked
theorem rawFrame00Block5791_size_checked : (rawFrame00Block5791.size==256)=true := by decide +kernel
theorem rawFrame00Block5791_boundary_checked : decide (rawFrame00Block5790[rawFrame00Block5790.size-1]!.singletonWord < rawFrame00Block5791[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block5791_checked

end TanukiP62.RawSyndromeCover.CertificateData
