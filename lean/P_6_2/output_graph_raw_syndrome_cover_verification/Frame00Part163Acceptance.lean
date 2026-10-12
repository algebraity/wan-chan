import P_6_2.output_graph_raw_syndrome_cover_verification.Frame00Part163
import P_6_2.output_graph_raw_syndrome_cover_verification.Frames
import P_6_2.output_graph_raw_syndrome_cover_verification.NormalizedTargets
import P_6_2.output_graph_raw_syndrome_cover_verification.Checks
import P_6_2.output_graph_raw_syndrome_cover_verification.AdjacentListEvaluation
import P_6_2.output_graph_raw_syndrome_cover_verification.Frame00Part162
namespace TanukiP62.RawSyndromeCover.CertificateData
open CoordinateSwapEvaluation
set_option maxHeartbeats 0
set_option maxRecDepth 100000

theorem rawFrame00Block5216_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block5216=true := by decide +kernel
theorem rawFrame00Block5216_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block5216=true := adjacent_block_sound 0 (by decide) rawFrame00Block5216 rawFrame00Block5216_adjacent_checked
theorem rawFrame00Block5216_size_checked : (rawFrame00Block5216.size==256)=true := by decide +kernel
theorem rawFrame00Block5216_boundary_checked : decide (rawFrame00Block5215[rawFrame00Block5215.size-1]!.singletonWord < rawFrame00Block5216[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block5216_checked

theorem rawFrame00Block5217_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block5217=true := by decide +kernel
theorem rawFrame00Block5217_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block5217=true := adjacent_block_sound 0 (by decide) rawFrame00Block5217 rawFrame00Block5217_adjacent_checked
theorem rawFrame00Block5217_size_checked : (rawFrame00Block5217.size==256)=true := by decide +kernel
theorem rawFrame00Block5217_boundary_checked : decide (rawFrame00Block5216[rawFrame00Block5216.size-1]!.singletonWord < rawFrame00Block5217[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block5217_checked

theorem rawFrame00Block5218_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block5218=true := by decide +kernel
theorem rawFrame00Block5218_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block5218=true := adjacent_block_sound 0 (by decide) rawFrame00Block5218 rawFrame00Block5218_adjacent_checked
theorem rawFrame00Block5218_size_checked : (rawFrame00Block5218.size==256)=true := by decide +kernel
theorem rawFrame00Block5218_boundary_checked : decide (rawFrame00Block5217[rawFrame00Block5217.size-1]!.singletonWord < rawFrame00Block5218[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block5218_checked

theorem rawFrame00Block5219_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block5219=true := by decide +kernel
theorem rawFrame00Block5219_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block5219=true := adjacent_block_sound 0 (by decide) rawFrame00Block5219 rawFrame00Block5219_adjacent_checked
theorem rawFrame00Block5219_size_checked : (rawFrame00Block5219.size==256)=true := by decide +kernel
theorem rawFrame00Block5219_boundary_checked : decide (rawFrame00Block5218[rawFrame00Block5218.size-1]!.singletonWord < rawFrame00Block5219[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block5219_checked

theorem rawFrame00Block5220_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block5220=true := by decide +kernel
theorem rawFrame00Block5220_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block5220=true := adjacent_block_sound 0 (by decide) rawFrame00Block5220 rawFrame00Block5220_adjacent_checked
theorem rawFrame00Block5220_size_checked : (rawFrame00Block5220.size==256)=true := by decide +kernel
theorem rawFrame00Block5220_boundary_checked : decide (rawFrame00Block5219[rawFrame00Block5219.size-1]!.singletonWord < rawFrame00Block5220[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block5220_checked

theorem rawFrame00Block5221_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block5221=true := by decide +kernel
theorem rawFrame00Block5221_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block5221=true := adjacent_block_sound 0 (by decide) rawFrame00Block5221 rawFrame00Block5221_adjacent_checked
theorem rawFrame00Block5221_size_checked : (rawFrame00Block5221.size==256)=true := by decide +kernel
theorem rawFrame00Block5221_boundary_checked : decide (rawFrame00Block5220[rawFrame00Block5220.size-1]!.singletonWord < rawFrame00Block5221[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block5221_checked

theorem rawFrame00Block5222_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block5222=true := by decide +kernel
theorem rawFrame00Block5222_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block5222=true := adjacent_block_sound 0 (by decide) rawFrame00Block5222 rawFrame00Block5222_adjacent_checked
theorem rawFrame00Block5222_size_checked : (rawFrame00Block5222.size==256)=true := by decide +kernel
theorem rawFrame00Block5222_boundary_checked : decide (rawFrame00Block5221[rawFrame00Block5221.size-1]!.singletonWord < rawFrame00Block5222[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block5222_checked

theorem rawFrame00Block5223_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block5223=true := by decide +kernel
theorem rawFrame00Block5223_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block5223=true := adjacent_block_sound 0 (by decide) rawFrame00Block5223 rawFrame00Block5223_adjacent_checked
theorem rawFrame00Block5223_size_checked : (rawFrame00Block5223.size==256)=true := by decide +kernel
theorem rawFrame00Block5223_boundary_checked : decide (rawFrame00Block5222[rawFrame00Block5222.size-1]!.singletonWord < rawFrame00Block5223[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block5223_checked

theorem rawFrame00Block5224_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block5224=true := by decide +kernel
theorem rawFrame00Block5224_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block5224=true := adjacent_block_sound 0 (by decide) rawFrame00Block5224 rawFrame00Block5224_adjacent_checked
theorem rawFrame00Block5224_size_checked : (rawFrame00Block5224.size==256)=true := by decide +kernel
theorem rawFrame00Block5224_boundary_checked : decide (rawFrame00Block5223[rawFrame00Block5223.size-1]!.singletonWord < rawFrame00Block5224[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block5224_checked

theorem rawFrame00Block5225_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block5225=true := by decide +kernel
theorem rawFrame00Block5225_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block5225=true := adjacent_block_sound 0 (by decide) rawFrame00Block5225 rawFrame00Block5225_adjacent_checked
theorem rawFrame00Block5225_size_checked : (rawFrame00Block5225.size==256)=true := by decide +kernel
theorem rawFrame00Block5225_boundary_checked : decide (rawFrame00Block5224[rawFrame00Block5224.size-1]!.singletonWord < rawFrame00Block5225[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block5225_checked

theorem rawFrame00Block5226_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block5226=true := by decide +kernel
theorem rawFrame00Block5226_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block5226=true := adjacent_block_sound 0 (by decide) rawFrame00Block5226 rawFrame00Block5226_adjacent_checked
theorem rawFrame00Block5226_size_checked : (rawFrame00Block5226.size==256)=true := by decide +kernel
theorem rawFrame00Block5226_boundary_checked : decide (rawFrame00Block5225[rawFrame00Block5225.size-1]!.singletonWord < rawFrame00Block5226[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block5226_checked

theorem rawFrame00Block5227_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block5227=true := by decide +kernel
theorem rawFrame00Block5227_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block5227=true := adjacent_block_sound 0 (by decide) rawFrame00Block5227 rawFrame00Block5227_adjacent_checked
theorem rawFrame00Block5227_size_checked : (rawFrame00Block5227.size==256)=true := by decide +kernel
theorem rawFrame00Block5227_boundary_checked : decide (rawFrame00Block5226[rawFrame00Block5226.size-1]!.singletonWord < rawFrame00Block5227[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block5227_checked

theorem rawFrame00Block5228_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block5228=true := by decide +kernel
theorem rawFrame00Block5228_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block5228=true := adjacent_block_sound 0 (by decide) rawFrame00Block5228 rawFrame00Block5228_adjacent_checked
theorem rawFrame00Block5228_size_checked : (rawFrame00Block5228.size==256)=true := by decide +kernel
theorem rawFrame00Block5228_boundary_checked : decide (rawFrame00Block5227[rawFrame00Block5227.size-1]!.singletonWord < rawFrame00Block5228[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block5228_checked

theorem rawFrame00Block5229_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block5229=true := by decide +kernel
theorem rawFrame00Block5229_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block5229=true := adjacent_block_sound 0 (by decide) rawFrame00Block5229 rawFrame00Block5229_adjacent_checked
theorem rawFrame00Block5229_size_checked : (rawFrame00Block5229.size==256)=true := by decide +kernel
theorem rawFrame00Block5229_boundary_checked : decide (rawFrame00Block5228[rawFrame00Block5228.size-1]!.singletonWord < rawFrame00Block5229[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block5229_checked

theorem rawFrame00Block5230_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block5230=true := by decide +kernel
theorem rawFrame00Block5230_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block5230=true := adjacent_block_sound 0 (by decide) rawFrame00Block5230 rawFrame00Block5230_adjacent_checked
theorem rawFrame00Block5230_size_checked : (rawFrame00Block5230.size==256)=true := by decide +kernel
theorem rawFrame00Block5230_boundary_checked : decide (rawFrame00Block5229[rawFrame00Block5229.size-1]!.singletonWord < rawFrame00Block5230[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block5230_checked

theorem rawFrame00Block5231_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block5231=true := by decide +kernel
theorem rawFrame00Block5231_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block5231=true := adjacent_block_sound 0 (by decide) rawFrame00Block5231 rawFrame00Block5231_adjacent_checked
theorem rawFrame00Block5231_size_checked : (rawFrame00Block5231.size==256)=true := by decide +kernel
theorem rawFrame00Block5231_boundary_checked : decide (rawFrame00Block5230[rawFrame00Block5230.size-1]!.singletonWord < rawFrame00Block5231[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block5231_checked

theorem rawFrame00Block5232_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block5232=true := by decide +kernel
theorem rawFrame00Block5232_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block5232=true := adjacent_block_sound 0 (by decide) rawFrame00Block5232 rawFrame00Block5232_adjacent_checked
theorem rawFrame00Block5232_size_checked : (rawFrame00Block5232.size==256)=true := by decide +kernel
theorem rawFrame00Block5232_boundary_checked : decide (rawFrame00Block5231[rawFrame00Block5231.size-1]!.singletonWord < rawFrame00Block5232[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block5232_checked

theorem rawFrame00Block5233_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block5233=true := by decide +kernel
theorem rawFrame00Block5233_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block5233=true := adjacent_block_sound 0 (by decide) rawFrame00Block5233 rawFrame00Block5233_adjacent_checked
theorem rawFrame00Block5233_size_checked : (rawFrame00Block5233.size==256)=true := by decide +kernel
theorem rawFrame00Block5233_boundary_checked : decide (rawFrame00Block5232[rawFrame00Block5232.size-1]!.singletonWord < rawFrame00Block5233[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block5233_checked

theorem rawFrame00Block5234_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block5234=true := by decide +kernel
theorem rawFrame00Block5234_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block5234=true := adjacent_block_sound 0 (by decide) rawFrame00Block5234 rawFrame00Block5234_adjacent_checked
theorem rawFrame00Block5234_size_checked : (rawFrame00Block5234.size==256)=true := by decide +kernel
theorem rawFrame00Block5234_boundary_checked : decide (rawFrame00Block5233[rawFrame00Block5233.size-1]!.singletonWord < rawFrame00Block5234[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block5234_checked

theorem rawFrame00Block5235_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block5235=true := by decide +kernel
theorem rawFrame00Block5235_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block5235=true := adjacent_block_sound 0 (by decide) rawFrame00Block5235 rawFrame00Block5235_adjacent_checked
theorem rawFrame00Block5235_size_checked : (rawFrame00Block5235.size==256)=true := by decide +kernel
theorem rawFrame00Block5235_boundary_checked : decide (rawFrame00Block5234[rawFrame00Block5234.size-1]!.singletonWord < rawFrame00Block5235[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block5235_checked

theorem rawFrame00Block5236_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block5236=true := by decide +kernel
theorem rawFrame00Block5236_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block5236=true := adjacent_block_sound 0 (by decide) rawFrame00Block5236 rawFrame00Block5236_adjacent_checked
theorem rawFrame00Block5236_size_checked : (rawFrame00Block5236.size==256)=true := by decide +kernel
theorem rawFrame00Block5236_boundary_checked : decide (rawFrame00Block5235[rawFrame00Block5235.size-1]!.singletonWord < rawFrame00Block5236[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block5236_checked

theorem rawFrame00Block5237_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block5237=true := by decide +kernel
theorem rawFrame00Block5237_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block5237=true := adjacent_block_sound 0 (by decide) rawFrame00Block5237 rawFrame00Block5237_adjacent_checked
theorem rawFrame00Block5237_size_checked : (rawFrame00Block5237.size==256)=true := by decide +kernel
theorem rawFrame00Block5237_boundary_checked : decide (rawFrame00Block5236[rawFrame00Block5236.size-1]!.singletonWord < rawFrame00Block5237[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block5237_checked

theorem rawFrame00Block5238_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block5238=true := by decide +kernel
theorem rawFrame00Block5238_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block5238=true := adjacent_block_sound 0 (by decide) rawFrame00Block5238 rawFrame00Block5238_adjacent_checked
theorem rawFrame00Block5238_size_checked : (rawFrame00Block5238.size==256)=true := by decide +kernel
theorem rawFrame00Block5238_boundary_checked : decide (rawFrame00Block5237[rawFrame00Block5237.size-1]!.singletonWord < rawFrame00Block5238[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block5238_checked

theorem rawFrame00Block5239_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block5239=true := by decide +kernel
theorem rawFrame00Block5239_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block5239=true := adjacent_block_sound 0 (by decide) rawFrame00Block5239 rawFrame00Block5239_adjacent_checked
theorem rawFrame00Block5239_size_checked : (rawFrame00Block5239.size==256)=true := by decide +kernel
theorem rawFrame00Block5239_boundary_checked : decide (rawFrame00Block5238[rawFrame00Block5238.size-1]!.singletonWord < rawFrame00Block5239[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block5239_checked

theorem rawFrame00Block5240_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block5240=true := by decide +kernel
theorem rawFrame00Block5240_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block5240=true := adjacent_block_sound 0 (by decide) rawFrame00Block5240 rawFrame00Block5240_adjacent_checked
theorem rawFrame00Block5240_size_checked : (rawFrame00Block5240.size==256)=true := by decide +kernel
theorem rawFrame00Block5240_boundary_checked : decide (rawFrame00Block5239[rawFrame00Block5239.size-1]!.singletonWord < rawFrame00Block5240[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block5240_checked

theorem rawFrame00Block5241_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block5241=true := by decide +kernel
theorem rawFrame00Block5241_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block5241=true := adjacent_block_sound 0 (by decide) rawFrame00Block5241 rawFrame00Block5241_adjacent_checked
theorem rawFrame00Block5241_size_checked : (rawFrame00Block5241.size==256)=true := by decide +kernel
theorem rawFrame00Block5241_boundary_checked : decide (rawFrame00Block5240[rawFrame00Block5240.size-1]!.singletonWord < rawFrame00Block5241[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block5241_checked

theorem rawFrame00Block5242_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block5242=true := by decide +kernel
theorem rawFrame00Block5242_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block5242=true := adjacent_block_sound 0 (by decide) rawFrame00Block5242 rawFrame00Block5242_adjacent_checked
theorem rawFrame00Block5242_size_checked : (rawFrame00Block5242.size==256)=true := by decide +kernel
theorem rawFrame00Block5242_boundary_checked : decide (rawFrame00Block5241[rawFrame00Block5241.size-1]!.singletonWord < rawFrame00Block5242[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block5242_checked

theorem rawFrame00Block5243_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block5243=true := by decide +kernel
theorem rawFrame00Block5243_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block5243=true := adjacent_block_sound 0 (by decide) rawFrame00Block5243 rawFrame00Block5243_adjacent_checked
theorem rawFrame00Block5243_size_checked : (rawFrame00Block5243.size==256)=true := by decide +kernel
theorem rawFrame00Block5243_boundary_checked : decide (rawFrame00Block5242[rawFrame00Block5242.size-1]!.singletonWord < rawFrame00Block5243[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block5243_checked

theorem rawFrame00Block5244_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block5244=true := by decide +kernel
theorem rawFrame00Block5244_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block5244=true := adjacent_block_sound 0 (by decide) rawFrame00Block5244 rawFrame00Block5244_adjacent_checked
theorem rawFrame00Block5244_size_checked : (rawFrame00Block5244.size==256)=true := by decide +kernel
theorem rawFrame00Block5244_boundary_checked : decide (rawFrame00Block5243[rawFrame00Block5243.size-1]!.singletonWord < rawFrame00Block5244[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block5244_checked

theorem rawFrame00Block5245_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block5245=true := by decide +kernel
theorem rawFrame00Block5245_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block5245=true := adjacent_block_sound 0 (by decide) rawFrame00Block5245 rawFrame00Block5245_adjacent_checked
theorem rawFrame00Block5245_size_checked : (rawFrame00Block5245.size==256)=true := by decide +kernel
theorem rawFrame00Block5245_boundary_checked : decide (rawFrame00Block5244[rawFrame00Block5244.size-1]!.singletonWord < rawFrame00Block5245[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block5245_checked

theorem rawFrame00Block5246_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block5246=true := by decide +kernel
theorem rawFrame00Block5246_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block5246=true := adjacent_block_sound 0 (by decide) rawFrame00Block5246 rawFrame00Block5246_adjacent_checked
theorem rawFrame00Block5246_size_checked : (rawFrame00Block5246.size==256)=true := by decide +kernel
theorem rawFrame00Block5246_boundary_checked : decide (rawFrame00Block5245[rawFrame00Block5245.size-1]!.singletonWord < rawFrame00Block5246[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block5246_checked

theorem rawFrame00Block5247_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block5247=true := by decide +kernel
theorem rawFrame00Block5247_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block5247=true := adjacent_block_sound 0 (by decide) rawFrame00Block5247 rawFrame00Block5247_adjacent_checked
theorem rawFrame00Block5247_size_checked : (rawFrame00Block5247.size==256)=true := by decide +kernel
theorem rawFrame00Block5247_boundary_checked : decide (rawFrame00Block5246[rawFrame00Block5246.size-1]!.singletonWord < rawFrame00Block5247[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block5247_checked

end TanukiP62.RawSyndromeCover.CertificateData
