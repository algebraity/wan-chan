import P_6_2.output_graph_raw_syndrome_cover_verification.Frame00Part162
import P_6_2.output_graph_raw_syndrome_cover_verification.Frames
import P_6_2.output_graph_raw_syndrome_cover_verification.NormalizedTargets
import P_6_2.output_graph_raw_syndrome_cover_verification.Checks
import P_6_2.output_graph_raw_syndrome_cover_verification.AdjacentListEvaluation
import P_6_2.output_graph_raw_syndrome_cover_verification.Frame00Part161
namespace TanukiP62.RawSyndromeCover.CertificateData
open CoordinateSwapEvaluation
set_option maxHeartbeats 0
set_option maxRecDepth 100000

theorem rawFrame00Block5184_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block5184=true := by decide +kernel
theorem rawFrame00Block5184_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block5184=true := adjacent_block_sound 0 (by decide) rawFrame00Block5184 rawFrame00Block5184_adjacent_checked
theorem rawFrame00Block5184_size_checked : (rawFrame00Block5184.size==256)=true := by decide +kernel
theorem rawFrame00Block5184_boundary_checked : decide (rawFrame00Block5183[rawFrame00Block5183.size-1]!.singletonWord < rawFrame00Block5184[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block5184_checked

theorem rawFrame00Block5185_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block5185=true := by decide +kernel
theorem rawFrame00Block5185_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block5185=true := adjacent_block_sound 0 (by decide) rawFrame00Block5185 rawFrame00Block5185_adjacent_checked
theorem rawFrame00Block5185_size_checked : (rawFrame00Block5185.size==256)=true := by decide +kernel
theorem rawFrame00Block5185_boundary_checked : decide (rawFrame00Block5184[rawFrame00Block5184.size-1]!.singletonWord < rawFrame00Block5185[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block5185_checked

theorem rawFrame00Block5186_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block5186=true := by decide +kernel
theorem rawFrame00Block5186_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block5186=true := adjacent_block_sound 0 (by decide) rawFrame00Block5186 rawFrame00Block5186_adjacent_checked
theorem rawFrame00Block5186_size_checked : (rawFrame00Block5186.size==256)=true := by decide +kernel
theorem rawFrame00Block5186_boundary_checked : decide (rawFrame00Block5185[rawFrame00Block5185.size-1]!.singletonWord < rawFrame00Block5186[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block5186_checked

theorem rawFrame00Block5187_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block5187=true := by decide +kernel
theorem rawFrame00Block5187_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block5187=true := adjacent_block_sound 0 (by decide) rawFrame00Block5187 rawFrame00Block5187_adjacent_checked
theorem rawFrame00Block5187_size_checked : (rawFrame00Block5187.size==256)=true := by decide +kernel
theorem rawFrame00Block5187_boundary_checked : decide (rawFrame00Block5186[rawFrame00Block5186.size-1]!.singletonWord < rawFrame00Block5187[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block5187_checked

theorem rawFrame00Block5188_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block5188=true := by decide +kernel
theorem rawFrame00Block5188_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block5188=true := adjacent_block_sound 0 (by decide) rawFrame00Block5188 rawFrame00Block5188_adjacent_checked
theorem rawFrame00Block5188_size_checked : (rawFrame00Block5188.size==256)=true := by decide +kernel
theorem rawFrame00Block5188_boundary_checked : decide (rawFrame00Block5187[rawFrame00Block5187.size-1]!.singletonWord < rawFrame00Block5188[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block5188_checked

theorem rawFrame00Block5189_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block5189=true := by decide +kernel
theorem rawFrame00Block5189_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block5189=true := adjacent_block_sound 0 (by decide) rawFrame00Block5189 rawFrame00Block5189_adjacent_checked
theorem rawFrame00Block5189_size_checked : (rawFrame00Block5189.size==256)=true := by decide +kernel
theorem rawFrame00Block5189_boundary_checked : decide (rawFrame00Block5188[rawFrame00Block5188.size-1]!.singletonWord < rawFrame00Block5189[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block5189_checked

theorem rawFrame00Block5190_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block5190=true := by decide +kernel
theorem rawFrame00Block5190_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block5190=true := adjacent_block_sound 0 (by decide) rawFrame00Block5190 rawFrame00Block5190_adjacent_checked
theorem rawFrame00Block5190_size_checked : (rawFrame00Block5190.size==256)=true := by decide +kernel
theorem rawFrame00Block5190_boundary_checked : decide (rawFrame00Block5189[rawFrame00Block5189.size-1]!.singletonWord < rawFrame00Block5190[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block5190_checked

theorem rawFrame00Block5191_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block5191=true := by decide +kernel
theorem rawFrame00Block5191_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block5191=true := adjacent_block_sound 0 (by decide) rawFrame00Block5191 rawFrame00Block5191_adjacent_checked
theorem rawFrame00Block5191_size_checked : (rawFrame00Block5191.size==256)=true := by decide +kernel
theorem rawFrame00Block5191_boundary_checked : decide (rawFrame00Block5190[rawFrame00Block5190.size-1]!.singletonWord < rawFrame00Block5191[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block5191_checked

theorem rawFrame00Block5192_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block5192=true := by decide +kernel
theorem rawFrame00Block5192_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block5192=true := adjacent_block_sound 0 (by decide) rawFrame00Block5192 rawFrame00Block5192_adjacent_checked
theorem rawFrame00Block5192_size_checked : (rawFrame00Block5192.size==256)=true := by decide +kernel
theorem rawFrame00Block5192_boundary_checked : decide (rawFrame00Block5191[rawFrame00Block5191.size-1]!.singletonWord < rawFrame00Block5192[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block5192_checked

theorem rawFrame00Block5193_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block5193=true := by decide +kernel
theorem rawFrame00Block5193_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block5193=true := adjacent_block_sound 0 (by decide) rawFrame00Block5193 rawFrame00Block5193_adjacent_checked
theorem rawFrame00Block5193_size_checked : (rawFrame00Block5193.size==256)=true := by decide +kernel
theorem rawFrame00Block5193_boundary_checked : decide (rawFrame00Block5192[rawFrame00Block5192.size-1]!.singletonWord < rawFrame00Block5193[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block5193_checked

theorem rawFrame00Block5194_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block5194=true := by decide +kernel
theorem rawFrame00Block5194_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block5194=true := adjacent_block_sound 0 (by decide) rawFrame00Block5194 rawFrame00Block5194_adjacent_checked
theorem rawFrame00Block5194_size_checked : (rawFrame00Block5194.size==256)=true := by decide +kernel
theorem rawFrame00Block5194_boundary_checked : decide (rawFrame00Block5193[rawFrame00Block5193.size-1]!.singletonWord < rawFrame00Block5194[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block5194_checked

theorem rawFrame00Block5195_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block5195=true := by decide +kernel
theorem rawFrame00Block5195_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block5195=true := adjacent_block_sound 0 (by decide) rawFrame00Block5195 rawFrame00Block5195_adjacent_checked
theorem rawFrame00Block5195_size_checked : (rawFrame00Block5195.size==256)=true := by decide +kernel
theorem rawFrame00Block5195_boundary_checked : decide (rawFrame00Block5194[rawFrame00Block5194.size-1]!.singletonWord < rawFrame00Block5195[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block5195_checked

theorem rawFrame00Block5196_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block5196=true := by decide +kernel
theorem rawFrame00Block5196_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block5196=true := adjacent_block_sound 0 (by decide) rawFrame00Block5196 rawFrame00Block5196_adjacent_checked
theorem rawFrame00Block5196_size_checked : (rawFrame00Block5196.size==256)=true := by decide +kernel
theorem rawFrame00Block5196_boundary_checked : decide (rawFrame00Block5195[rawFrame00Block5195.size-1]!.singletonWord < rawFrame00Block5196[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block5196_checked

theorem rawFrame00Block5197_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block5197=true := by decide +kernel
theorem rawFrame00Block5197_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block5197=true := adjacent_block_sound 0 (by decide) rawFrame00Block5197 rawFrame00Block5197_adjacent_checked
theorem rawFrame00Block5197_size_checked : (rawFrame00Block5197.size==256)=true := by decide +kernel
theorem rawFrame00Block5197_boundary_checked : decide (rawFrame00Block5196[rawFrame00Block5196.size-1]!.singletonWord < rawFrame00Block5197[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block5197_checked

theorem rawFrame00Block5198_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block5198=true := by decide +kernel
theorem rawFrame00Block5198_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block5198=true := adjacent_block_sound 0 (by decide) rawFrame00Block5198 rawFrame00Block5198_adjacent_checked
theorem rawFrame00Block5198_size_checked : (rawFrame00Block5198.size==256)=true := by decide +kernel
theorem rawFrame00Block5198_boundary_checked : decide (rawFrame00Block5197[rawFrame00Block5197.size-1]!.singletonWord < rawFrame00Block5198[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block5198_checked

theorem rawFrame00Block5199_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block5199=true := by decide +kernel
theorem rawFrame00Block5199_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block5199=true := adjacent_block_sound 0 (by decide) rawFrame00Block5199 rawFrame00Block5199_adjacent_checked
theorem rawFrame00Block5199_size_checked : (rawFrame00Block5199.size==256)=true := by decide +kernel
theorem rawFrame00Block5199_boundary_checked : decide (rawFrame00Block5198[rawFrame00Block5198.size-1]!.singletonWord < rawFrame00Block5199[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block5199_checked

theorem rawFrame00Block5200_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block5200=true := by decide +kernel
theorem rawFrame00Block5200_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block5200=true := adjacent_block_sound 0 (by decide) rawFrame00Block5200 rawFrame00Block5200_adjacent_checked
theorem rawFrame00Block5200_size_checked : (rawFrame00Block5200.size==256)=true := by decide +kernel
theorem rawFrame00Block5200_boundary_checked : decide (rawFrame00Block5199[rawFrame00Block5199.size-1]!.singletonWord < rawFrame00Block5200[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block5200_checked

theorem rawFrame00Block5201_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block5201=true := by decide +kernel
theorem rawFrame00Block5201_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block5201=true := adjacent_block_sound 0 (by decide) rawFrame00Block5201 rawFrame00Block5201_adjacent_checked
theorem rawFrame00Block5201_size_checked : (rawFrame00Block5201.size==256)=true := by decide +kernel
theorem rawFrame00Block5201_boundary_checked : decide (rawFrame00Block5200[rawFrame00Block5200.size-1]!.singletonWord < rawFrame00Block5201[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block5201_checked

theorem rawFrame00Block5202_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block5202=true := by decide +kernel
theorem rawFrame00Block5202_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block5202=true := adjacent_block_sound 0 (by decide) rawFrame00Block5202 rawFrame00Block5202_adjacent_checked
theorem rawFrame00Block5202_size_checked : (rawFrame00Block5202.size==256)=true := by decide +kernel
theorem rawFrame00Block5202_boundary_checked : decide (rawFrame00Block5201[rawFrame00Block5201.size-1]!.singletonWord < rawFrame00Block5202[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block5202_checked

theorem rawFrame00Block5203_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block5203=true := by decide +kernel
theorem rawFrame00Block5203_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block5203=true := adjacent_block_sound 0 (by decide) rawFrame00Block5203 rawFrame00Block5203_adjacent_checked
theorem rawFrame00Block5203_size_checked : (rawFrame00Block5203.size==256)=true := by decide +kernel
theorem rawFrame00Block5203_boundary_checked : decide (rawFrame00Block5202[rawFrame00Block5202.size-1]!.singletonWord < rawFrame00Block5203[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block5203_checked

theorem rawFrame00Block5204_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block5204=true := by decide +kernel
theorem rawFrame00Block5204_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block5204=true := adjacent_block_sound 0 (by decide) rawFrame00Block5204 rawFrame00Block5204_adjacent_checked
theorem rawFrame00Block5204_size_checked : (rawFrame00Block5204.size==256)=true := by decide +kernel
theorem rawFrame00Block5204_boundary_checked : decide (rawFrame00Block5203[rawFrame00Block5203.size-1]!.singletonWord < rawFrame00Block5204[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block5204_checked

theorem rawFrame00Block5205_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block5205=true := by decide +kernel
theorem rawFrame00Block5205_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block5205=true := adjacent_block_sound 0 (by decide) rawFrame00Block5205 rawFrame00Block5205_adjacent_checked
theorem rawFrame00Block5205_size_checked : (rawFrame00Block5205.size==256)=true := by decide +kernel
theorem rawFrame00Block5205_boundary_checked : decide (rawFrame00Block5204[rawFrame00Block5204.size-1]!.singletonWord < rawFrame00Block5205[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block5205_checked

theorem rawFrame00Block5206_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block5206=true := by decide +kernel
theorem rawFrame00Block5206_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block5206=true := adjacent_block_sound 0 (by decide) rawFrame00Block5206 rawFrame00Block5206_adjacent_checked
theorem rawFrame00Block5206_size_checked : (rawFrame00Block5206.size==256)=true := by decide +kernel
theorem rawFrame00Block5206_boundary_checked : decide (rawFrame00Block5205[rawFrame00Block5205.size-1]!.singletonWord < rawFrame00Block5206[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block5206_checked

theorem rawFrame00Block5207_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block5207=true := by decide +kernel
theorem rawFrame00Block5207_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block5207=true := adjacent_block_sound 0 (by decide) rawFrame00Block5207 rawFrame00Block5207_adjacent_checked
theorem rawFrame00Block5207_size_checked : (rawFrame00Block5207.size==256)=true := by decide +kernel
theorem rawFrame00Block5207_boundary_checked : decide (rawFrame00Block5206[rawFrame00Block5206.size-1]!.singletonWord < rawFrame00Block5207[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block5207_checked

theorem rawFrame00Block5208_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block5208=true := by decide +kernel
theorem rawFrame00Block5208_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block5208=true := adjacent_block_sound 0 (by decide) rawFrame00Block5208 rawFrame00Block5208_adjacent_checked
theorem rawFrame00Block5208_size_checked : (rawFrame00Block5208.size==256)=true := by decide +kernel
theorem rawFrame00Block5208_boundary_checked : decide (rawFrame00Block5207[rawFrame00Block5207.size-1]!.singletonWord < rawFrame00Block5208[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block5208_checked

theorem rawFrame00Block5209_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block5209=true := by decide +kernel
theorem rawFrame00Block5209_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block5209=true := adjacent_block_sound 0 (by decide) rawFrame00Block5209 rawFrame00Block5209_adjacent_checked
theorem rawFrame00Block5209_size_checked : (rawFrame00Block5209.size==256)=true := by decide +kernel
theorem rawFrame00Block5209_boundary_checked : decide (rawFrame00Block5208[rawFrame00Block5208.size-1]!.singletonWord < rawFrame00Block5209[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block5209_checked

theorem rawFrame00Block5210_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block5210=true := by decide +kernel
theorem rawFrame00Block5210_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block5210=true := adjacent_block_sound 0 (by decide) rawFrame00Block5210 rawFrame00Block5210_adjacent_checked
theorem rawFrame00Block5210_size_checked : (rawFrame00Block5210.size==256)=true := by decide +kernel
theorem rawFrame00Block5210_boundary_checked : decide (rawFrame00Block5209[rawFrame00Block5209.size-1]!.singletonWord < rawFrame00Block5210[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block5210_checked

theorem rawFrame00Block5211_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block5211=true := by decide +kernel
theorem rawFrame00Block5211_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block5211=true := adjacent_block_sound 0 (by decide) rawFrame00Block5211 rawFrame00Block5211_adjacent_checked
theorem rawFrame00Block5211_size_checked : (rawFrame00Block5211.size==256)=true := by decide +kernel
theorem rawFrame00Block5211_boundary_checked : decide (rawFrame00Block5210[rawFrame00Block5210.size-1]!.singletonWord < rawFrame00Block5211[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block5211_checked

theorem rawFrame00Block5212_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block5212=true := by decide +kernel
theorem rawFrame00Block5212_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block5212=true := adjacent_block_sound 0 (by decide) rawFrame00Block5212 rawFrame00Block5212_adjacent_checked
theorem rawFrame00Block5212_size_checked : (rawFrame00Block5212.size==256)=true := by decide +kernel
theorem rawFrame00Block5212_boundary_checked : decide (rawFrame00Block5211[rawFrame00Block5211.size-1]!.singletonWord < rawFrame00Block5212[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block5212_checked

theorem rawFrame00Block5213_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block5213=true := by decide +kernel
theorem rawFrame00Block5213_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block5213=true := adjacent_block_sound 0 (by decide) rawFrame00Block5213 rawFrame00Block5213_adjacent_checked
theorem rawFrame00Block5213_size_checked : (rawFrame00Block5213.size==256)=true := by decide +kernel
theorem rawFrame00Block5213_boundary_checked : decide (rawFrame00Block5212[rawFrame00Block5212.size-1]!.singletonWord < rawFrame00Block5213[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block5213_checked

theorem rawFrame00Block5214_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block5214=true := by decide +kernel
theorem rawFrame00Block5214_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block5214=true := adjacent_block_sound 0 (by decide) rawFrame00Block5214 rawFrame00Block5214_adjacent_checked
theorem rawFrame00Block5214_size_checked : (rawFrame00Block5214.size==256)=true := by decide +kernel
theorem rawFrame00Block5214_boundary_checked : decide (rawFrame00Block5213[rawFrame00Block5213.size-1]!.singletonWord < rawFrame00Block5214[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block5214_checked

theorem rawFrame00Block5215_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block5215=true := by decide +kernel
theorem rawFrame00Block5215_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block5215=true := adjacent_block_sound 0 (by decide) rawFrame00Block5215 rawFrame00Block5215_adjacent_checked
theorem rawFrame00Block5215_size_checked : (rawFrame00Block5215.size==256)=true := by decide +kernel
theorem rawFrame00Block5215_boundary_checked : decide (rawFrame00Block5214[rawFrame00Block5214.size-1]!.singletonWord < rawFrame00Block5215[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block5215_checked

end TanukiP62.RawSyndromeCover.CertificateData
