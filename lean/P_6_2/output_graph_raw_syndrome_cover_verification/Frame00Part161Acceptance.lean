import P_6_2.output_graph_raw_syndrome_cover_verification.Frame00Part161
import P_6_2.output_graph_raw_syndrome_cover_verification.Frames
import P_6_2.output_graph_raw_syndrome_cover_verification.NormalizedTargets
import P_6_2.output_graph_raw_syndrome_cover_verification.Checks
import P_6_2.output_graph_raw_syndrome_cover_verification.AdjacentListEvaluation
import P_6_2.output_graph_raw_syndrome_cover_verification.Frame00Part160
namespace TanukiP62.RawSyndromeCover.CertificateData
open CoordinateSwapEvaluation
set_option maxHeartbeats 0
set_option maxRecDepth 100000

theorem rawFrame00Block5152_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block5152=true := by decide +kernel
theorem rawFrame00Block5152_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block5152=true := adjacent_block_sound 0 (by decide) rawFrame00Block5152 rawFrame00Block5152_adjacent_checked
theorem rawFrame00Block5152_size_checked : (rawFrame00Block5152.size==256)=true := by decide +kernel
theorem rawFrame00Block5152_boundary_checked : decide (rawFrame00Block5151[rawFrame00Block5151.size-1]!.singletonWord < rawFrame00Block5152[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block5152_checked

theorem rawFrame00Block5153_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block5153=true := by decide +kernel
theorem rawFrame00Block5153_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block5153=true := adjacent_block_sound 0 (by decide) rawFrame00Block5153 rawFrame00Block5153_adjacent_checked
theorem rawFrame00Block5153_size_checked : (rawFrame00Block5153.size==256)=true := by decide +kernel
theorem rawFrame00Block5153_boundary_checked : decide (rawFrame00Block5152[rawFrame00Block5152.size-1]!.singletonWord < rawFrame00Block5153[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block5153_checked

theorem rawFrame00Block5154_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block5154=true := by decide +kernel
theorem rawFrame00Block5154_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block5154=true := adjacent_block_sound 0 (by decide) rawFrame00Block5154 rawFrame00Block5154_adjacent_checked
theorem rawFrame00Block5154_size_checked : (rawFrame00Block5154.size==256)=true := by decide +kernel
theorem rawFrame00Block5154_boundary_checked : decide (rawFrame00Block5153[rawFrame00Block5153.size-1]!.singletonWord < rawFrame00Block5154[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block5154_checked

theorem rawFrame00Block5155_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block5155=true := by decide +kernel
theorem rawFrame00Block5155_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block5155=true := adjacent_block_sound 0 (by decide) rawFrame00Block5155 rawFrame00Block5155_adjacent_checked
theorem rawFrame00Block5155_size_checked : (rawFrame00Block5155.size==256)=true := by decide +kernel
theorem rawFrame00Block5155_boundary_checked : decide (rawFrame00Block5154[rawFrame00Block5154.size-1]!.singletonWord < rawFrame00Block5155[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block5155_checked

theorem rawFrame00Block5156_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block5156=true := by decide +kernel
theorem rawFrame00Block5156_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block5156=true := adjacent_block_sound 0 (by decide) rawFrame00Block5156 rawFrame00Block5156_adjacent_checked
theorem rawFrame00Block5156_size_checked : (rawFrame00Block5156.size==256)=true := by decide +kernel
theorem rawFrame00Block5156_boundary_checked : decide (rawFrame00Block5155[rawFrame00Block5155.size-1]!.singletonWord < rawFrame00Block5156[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block5156_checked

theorem rawFrame00Block5157_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block5157=true := by decide +kernel
theorem rawFrame00Block5157_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block5157=true := adjacent_block_sound 0 (by decide) rawFrame00Block5157 rawFrame00Block5157_adjacent_checked
theorem rawFrame00Block5157_size_checked : (rawFrame00Block5157.size==256)=true := by decide +kernel
theorem rawFrame00Block5157_boundary_checked : decide (rawFrame00Block5156[rawFrame00Block5156.size-1]!.singletonWord < rawFrame00Block5157[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block5157_checked

theorem rawFrame00Block5158_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block5158=true := by decide +kernel
theorem rawFrame00Block5158_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block5158=true := adjacent_block_sound 0 (by decide) rawFrame00Block5158 rawFrame00Block5158_adjacent_checked
theorem rawFrame00Block5158_size_checked : (rawFrame00Block5158.size==256)=true := by decide +kernel
theorem rawFrame00Block5158_boundary_checked : decide (rawFrame00Block5157[rawFrame00Block5157.size-1]!.singletonWord < rawFrame00Block5158[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block5158_checked

theorem rawFrame00Block5159_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block5159=true := by decide +kernel
theorem rawFrame00Block5159_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block5159=true := adjacent_block_sound 0 (by decide) rawFrame00Block5159 rawFrame00Block5159_adjacent_checked
theorem rawFrame00Block5159_size_checked : (rawFrame00Block5159.size==256)=true := by decide +kernel
theorem rawFrame00Block5159_boundary_checked : decide (rawFrame00Block5158[rawFrame00Block5158.size-1]!.singletonWord < rawFrame00Block5159[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block5159_checked

theorem rawFrame00Block5160_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block5160=true := by decide +kernel
theorem rawFrame00Block5160_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block5160=true := adjacent_block_sound 0 (by decide) rawFrame00Block5160 rawFrame00Block5160_adjacent_checked
theorem rawFrame00Block5160_size_checked : (rawFrame00Block5160.size==256)=true := by decide +kernel
theorem rawFrame00Block5160_boundary_checked : decide (rawFrame00Block5159[rawFrame00Block5159.size-1]!.singletonWord < rawFrame00Block5160[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block5160_checked

theorem rawFrame00Block5161_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block5161=true := by decide +kernel
theorem rawFrame00Block5161_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block5161=true := adjacent_block_sound 0 (by decide) rawFrame00Block5161 rawFrame00Block5161_adjacent_checked
theorem rawFrame00Block5161_size_checked : (rawFrame00Block5161.size==256)=true := by decide +kernel
theorem rawFrame00Block5161_boundary_checked : decide (rawFrame00Block5160[rawFrame00Block5160.size-1]!.singletonWord < rawFrame00Block5161[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block5161_checked

theorem rawFrame00Block5162_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block5162=true := by decide +kernel
theorem rawFrame00Block5162_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block5162=true := adjacent_block_sound 0 (by decide) rawFrame00Block5162 rawFrame00Block5162_adjacent_checked
theorem rawFrame00Block5162_size_checked : (rawFrame00Block5162.size==256)=true := by decide +kernel
theorem rawFrame00Block5162_boundary_checked : decide (rawFrame00Block5161[rawFrame00Block5161.size-1]!.singletonWord < rawFrame00Block5162[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block5162_checked

theorem rawFrame00Block5163_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block5163=true := by decide +kernel
theorem rawFrame00Block5163_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block5163=true := adjacent_block_sound 0 (by decide) rawFrame00Block5163 rawFrame00Block5163_adjacent_checked
theorem rawFrame00Block5163_size_checked : (rawFrame00Block5163.size==256)=true := by decide +kernel
theorem rawFrame00Block5163_boundary_checked : decide (rawFrame00Block5162[rawFrame00Block5162.size-1]!.singletonWord < rawFrame00Block5163[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block5163_checked

theorem rawFrame00Block5164_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block5164=true := by decide +kernel
theorem rawFrame00Block5164_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block5164=true := adjacent_block_sound 0 (by decide) rawFrame00Block5164 rawFrame00Block5164_adjacent_checked
theorem rawFrame00Block5164_size_checked : (rawFrame00Block5164.size==256)=true := by decide +kernel
theorem rawFrame00Block5164_boundary_checked : decide (rawFrame00Block5163[rawFrame00Block5163.size-1]!.singletonWord < rawFrame00Block5164[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block5164_checked

theorem rawFrame00Block5165_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block5165=true := by decide +kernel
theorem rawFrame00Block5165_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block5165=true := adjacent_block_sound 0 (by decide) rawFrame00Block5165 rawFrame00Block5165_adjacent_checked
theorem rawFrame00Block5165_size_checked : (rawFrame00Block5165.size==256)=true := by decide +kernel
theorem rawFrame00Block5165_boundary_checked : decide (rawFrame00Block5164[rawFrame00Block5164.size-1]!.singletonWord < rawFrame00Block5165[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block5165_checked

theorem rawFrame00Block5166_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block5166=true := by decide +kernel
theorem rawFrame00Block5166_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block5166=true := adjacent_block_sound 0 (by decide) rawFrame00Block5166 rawFrame00Block5166_adjacent_checked
theorem rawFrame00Block5166_size_checked : (rawFrame00Block5166.size==256)=true := by decide +kernel
theorem rawFrame00Block5166_boundary_checked : decide (rawFrame00Block5165[rawFrame00Block5165.size-1]!.singletonWord < rawFrame00Block5166[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block5166_checked

theorem rawFrame00Block5167_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block5167=true := by decide +kernel
theorem rawFrame00Block5167_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block5167=true := adjacent_block_sound 0 (by decide) rawFrame00Block5167 rawFrame00Block5167_adjacent_checked
theorem rawFrame00Block5167_size_checked : (rawFrame00Block5167.size==256)=true := by decide +kernel
theorem rawFrame00Block5167_boundary_checked : decide (rawFrame00Block5166[rawFrame00Block5166.size-1]!.singletonWord < rawFrame00Block5167[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block5167_checked

theorem rawFrame00Block5168_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block5168=true := by decide +kernel
theorem rawFrame00Block5168_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block5168=true := adjacent_block_sound 0 (by decide) rawFrame00Block5168 rawFrame00Block5168_adjacent_checked
theorem rawFrame00Block5168_size_checked : (rawFrame00Block5168.size==256)=true := by decide +kernel
theorem rawFrame00Block5168_boundary_checked : decide (rawFrame00Block5167[rawFrame00Block5167.size-1]!.singletonWord < rawFrame00Block5168[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block5168_checked

theorem rawFrame00Block5169_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block5169=true := by decide +kernel
theorem rawFrame00Block5169_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block5169=true := adjacent_block_sound 0 (by decide) rawFrame00Block5169 rawFrame00Block5169_adjacent_checked
theorem rawFrame00Block5169_size_checked : (rawFrame00Block5169.size==256)=true := by decide +kernel
theorem rawFrame00Block5169_boundary_checked : decide (rawFrame00Block5168[rawFrame00Block5168.size-1]!.singletonWord < rawFrame00Block5169[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block5169_checked

theorem rawFrame00Block5170_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block5170=true := by decide +kernel
theorem rawFrame00Block5170_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block5170=true := adjacent_block_sound 0 (by decide) rawFrame00Block5170 rawFrame00Block5170_adjacent_checked
theorem rawFrame00Block5170_size_checked : (rawFrame00Block5170.size==256)=true := by decide +kernel
theorem rawFrame00Block5170_boundary_checked : decide (rawFrame00Block5169[rawFrame00Block5169.size-1]!.singletonWord < rawFrame00Block5170[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block5170_checked

theorem rawFrame00Block5171_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block5171=true := by decide +kernel
theorem rawFrame00Block5171_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block5171=true := adjacent_block_sound 0 (by decide) rawFrame00Block5171 rawFrame00Block5171_adjacent_checked
theorem rawFrame00Block5171_size_checked : (rawFrame00Block5171.size==256)=true := by decide +kernel
theorem rawFrame00Block5171_boundary_checked : decide (rawFrame00Block5170[rawFrame00Block5170.size-1]!.singletonWord < rawFrame00Block5171[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block5171_checked

theorem rawFrame00Block5172_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block5172=true := by decide +kernel
theorem rawFrame00Block5172_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block5172=true := adjacent_block_sound 0 (by decide) rawFrame00Block5172 rawFrame00Block5172_adjacent_checked
theorem rawFrame00Block5172_size_checked : (rawFrame00Block5172.size==256)=true := by decide +kernel
theorem rawFrame00Block5172_boundary_checked : decide (rawFrame00Block5171[rawFrame00Block5171.size-1]!.singletonWord < rawFrame00Block5172[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block5172_checked

theorem rawFrame00Block5173_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block5173=true := by decide +kernel
theorem rawFrame00Block5173_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block5173=true := adjacent_block_sound 0 (by decide) rawFrame00Block5173 rawFrame00Block5173_adjacent_checked
theorem rawFrame00Block5173_size_checked : (rawFrame00Block5173.size==256)=true := by decide +kernel
theorem rawFrame00Block5173_boundary_checked : decide (rawFrame00Block5172[rawFrame00Block5172.size-1]!.singletonWord < rawFrame00Block5173[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block5173_checked

theorem rawFrame00Block5174_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block5174=true := by decide +kernel
theorem rawFrame00Block5174_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block5174=true := adjacent_block_sound 0 (by decide) rawFrame00Block5174 rawFrame00Block5174_adjacent_checked
theorem rawFrame00Block5174_size_checked : (rawFrame00Block5174.size==256)=true := by decide +kernel
theorem rawFrame00Block5174_boundary_checked : decide (rawFrame00Block5173[rawFrame00Block5173.size-1]!.singletonWord < rawFrame00Block5174[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block5174_checked

theorem rawFrame00Block5175_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block5175=true := by decide +kernel
theorem rawFrame00Block5175_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block5175=true := adjacent_block_sound 0 (by decide) rawFrame00Block5175 rawFrame00Block5175_adjacent_checked
theorem rawFrame00Block5175_size_checked : (rawFrame00Block5175.size==256)=true := by decide +kernel
theorem rawFrame00Block5175_boundary_checked : decide (rawFrame00Block5174[rawFrame00Block5174.size-1]!.singletonWord < rawFrame00Block5175[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block5175_checked

theorem rawFrame00Block5176_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block5176=true := by decide +kernel
theorem rawFrame00Block5176_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block5176=true := adjacent_block_sound 0 (by decide) rawFrame00Block5176 rawFrame00Block5176_adjacent_checked
theorem rawFrame00Block5176_size_checked : (rawFrame00Block5176.size==256)=true := by decide +kernel
theorem rawFrame00Block5176_boundary_checked : decide (rawFrame00Block5175[rawFrame00Block5175.size-1]!.singletonWord < rawFrame00Block5176[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block5176_checked

theorem rawFrame00Block5177_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block5177=true := by decide +kernel
theorem rawFrame00Block5177_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block5177=true := adjacent_block_sound 0 (by decide) rawFrame00Block5177 rawFrame00Block5177_adjacent_checked
theorem rawFrame00Block5177_size_checked : (rawFrame00Block5177.size==256)=true := by decide +kernel
theorem rawFrame00Block5177_boundary_checked : decide (rawFrame00Block5176[rawFrame00Block5176.size-1]!.singletonWord < rawFrame00Block5177[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block5177_checked

theorem rawFrame00Block5178_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block5178=true := by decide +kernel
theorem rawFrame00Block5178_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block5178=true := adjacent_block_sound 0 (by decide) rawFrame00Block5178 rawFrame00Block5178_adjacent_checked
theorem rawFrame00Block5178_size_checked : (rawFrame00Block5178.size==256)=true := by decide +kernel
theorem rawFrame00Block5178_boundary_checked : decide (rawFrame00Block5177[rawFrame00Block5177.size-1]!.singletonWord < rawFrame00Block5178[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block5178_checked

theorem rawFrame00Block5179_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block5179=true := by decide +kernel
theorem rawFrame00Block5179_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block5179=true := adjacent_block_sound 0 (by decide) rawFrame00Block5179 rawFrame00Block5179_adjacent_checked
theorem rawFrame00Block5179_size_checked : (rawFrame00Block5179.size==256)=true := by decide +kernel
theorem rawFrame00Block5179_boundary_checked : decide (rawFrame00Block5178[rawFrame00Block5178.size-1]!.singletonWord < rawFrame00Block5179[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block5179_checked

theorem rawFrame00Block5180_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block5180=true := by decide +kernel
theorem rawFrame00Block5180_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block5180=true := adjacent_block_sound 0 (by decide) rawFrame00Block5180 rawFrame00Block5180_adjacent_checked
theorem rawFrame00Block5180_size_checked : (rawFrame00Block5180.size==256)=true := by decide +kernel
theorem rawFrame00Block5180_boundary_checked : decide (rawFrame00Block5179[rawFrame00Block5179.size-1]!.singletonWord < rawFrame00Block5180[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block5180_checked

theorem rawFrame00Block5181_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block5181=true := by decide +kernel
theorem rawFrame00Block5181_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block5181=true := adjacent_block_sound 0 (by decide) rawFrame00Block5181 rawFrame00Block5181_adjacent_checked
theorem rawFrame00Block5181_size_checked : (rawFrame00Block5181.size==256)=true := by decide +kernel
theorem rawFrame00Block5181_boundary_checked : decide (rawFrame00Block5180[rawFrame00Block5180.size-1]!.singletonWord < rawFrame00Block5181[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block5181_checked

theorem rawFrame00Block5182_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block5182=true := by decide +kernel
theorem rawFrame00Block5182_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block5182=true := adjacent_block_sound 0 (by decide) rawFrame00Block5182 rawFrame00Block5182_adjacent_checked
theorem rawFrame00Block5182_size_checked : (rawFrame00Block5182.size==256)=true := by decide +kernel
theorem rawFrame00Block5182_boundary_checked : decide (rawFrame00Block5181[rawFrame00Block5181.size-1]!.singletonWord < rawFrame00Block5182[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block5182_checked

theorem rawFrame00Block5183_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block5183=true := by decide +kernel
theorem rawFrame00Block5183_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block5183=true := adjacent_block_sound 0 (by decide) rawFrame00Block5183 rawFrame00Block5183_adjacent_checked
theorem rawFrame00Block5183_size_checked : (rawFrame00Block5183.size==256)=true := by decide +kernel
theorem rawFrame00Block5183_boundary_checked : decide (rawFrame00Block5182[rawFrame00Block5182.size-1]!.singletonWord < rawFrame00Block5183[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block5183_checked

end TanukiP62.RawSyndromeCover.CertificateData
