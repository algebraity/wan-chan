import P_6_2.output_graph_raw_syndrome_cover_verification.Frame00Part164
import P_6_2.output_graph_raw_syndrome_cover_verification.Frames
import P_6_2.output_graph_raw_syndrome_cover_verification.NormalizedTargets
import P_6_2.output_graph_raw_syndrome_cover_verification.Checks
import P_6_2.output_graph_raw_syndrome_cover_verification.AdjacentListEvaluation
import P_6_2.output_graph_raw_syndrome_cover_verification.Frame00Part163
namespace TanukiP62.RawSyndromeCover.CertificateData
open CoordinateSwapEvaluation
set_option maxHeartbeats 0
set_option maxRecDepth 100000

theorem rawFrame00Block5248_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block5248=true := by decide +kernel
theorem rawFrame00Block5248_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block5248=true := adjacent_block_sound 0 (by decide) rawFrame00Block5248 rawFrame00Block5248_adjacent_checked
theorem rawFrame00Block5248_size_checked : (rawFrame00Block5248.size==256)=true := by decide +kernel
theorem rawFrame00Block5248_boundary_checked : decide (rawFrame00Block5247[rawFrame00Block5247.size-1]!.singletonWord < rawFrame00Block5248[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block5248_checked

theorem rawFrame00Block5249_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block5249=true := by decide +kernel
theorem rawFrame00Block5249_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block5249=true := adjacent_block_sound 0 (by decide) rawFrame00Block5249 rawFrame00Block5249_adjacent_checked
theorem rawFrame00Block5249_size_checked : (rawFrame00Block5249.size==256)=true := by decide +kernel
theorem rawFrame00Block5249_boundary_checked : decide (rawFrame00Block5248[rawFrame00Block5248.size-1]!.singletonWord < rawFrame00Block5249[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block5249_checked

theorem rawFrame00Block5250_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block5250=true := by decide +kernel
theorem rawFrame00Block5250_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block5250=true := adjacent_block_sound 0 (by decide) rawFrame00Block5250 rawFrame00Block5250_adjacent_checked
theorem rawFrame00Block5250_size_checked : (rawFrame00Block5250.size==256)=true := by decide +kernel
theorem rawFrame00Block5250_boundary_checked : decide (rawFrame00Block5249[rawFrame00Block5249.size-1]!.singletonWord < rawFrame00Block5250[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block5250_checked

theorem rawFrame00Block5251_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block5251=true := by decide +kernel
theorem rawFrame00Block5251_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block5251=true := adjacent_block_sound 0 (by decide) rawFrame00Block5251 rawFrame00Block5251_adjacent_checked
theorem rawFrame00Block5251_size_checked : (rawFrame00Block5251.size==256)=true := by decide +kernel
theorem rawFrame00Block5251_boundary_checked : decide (rawFrame00Block5250[rawFrame00Block5250.size-1]!.singletonWord < rawFrame00Block5251[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block5251_checked

theorem rawFrame00Block5252_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block5252=true := by decide +kernel
theorem rawFrame00Block5252_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block5252=true := adjacent_block_sound 0 (by decide) rawFrame00Block5252 rawFrame00Block5252_adjacent_checked
theorem rawFrame00Block5252_size_checked : (rawFrame00Block5252.size==256)=true := by decide +kernel
theorem rawFrame00Block5252_boundary_checked : decide (rawFrame00Block5251[rawFrame00Block5251.size-1]!.singletonWord < rawFrame00Block5252[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block5252_checked

theorem rawFrame00Block5253_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block5253=true := by decide +kernel
theorem rawFrame00Block5253_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block5253=true := adjacent_block_sound 0 (by decide) rawFrame00Block5253 rawFrame00Block5253_adjacent_checked
theorem rawFrame00Block5253_size_checked : (rawFrame00Block5253.size==256)=true := by decide +kernel
theorem rawFrame00Block5253_boundary_checked : decide (rawFrame00Block5252[rawFrame00Block5252.size-1]!.singletonWord < rawFrame00Block5253[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block5253_checked

theorem rawFrame00Block5254_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block5254=true := by decide +kernel
theorem rawFrame00Block5254_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block5254=true := adjacent_block_sound 0 (by decide) rawFrame00Block5254 rawFrame00Block5254_adjacent_checked
theorem rawFrame00Block5254_size_checked : (rawFrame00Block5254.size==256)=true := by decide +kernel
theorem rawFrame00Block5254_boundary_checked : decide (rawFrame00Block5253[rawFrame00Block5253.size-1]!.singletonWord < rawFrame00Block5254[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block5254_checked

theorem rawFrame00Block5255_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block5255=true := by decide +kernel
theorem rawFrame00Block5255_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block5255=true := adjacent_block_sound 0 (by decide) rawFrame00Block5255 rawFrame00Block5255_adjacent_checked
theorem rawFrame00Block5255_size_checked : (rawFrame00Block5255.size==256)=true := by decide +kernel
theorem rawFrame00Block5255_boundary_checked : decide (rawFrame00Block5254[rawFrame00Block5254.size-1]!.singletonWord < rawFrame00Block5255[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block5255_checked

theorem rawFrame00Block5256_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block5256=true := by decide +kernel
theorem rawFrame00Block5256_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block5256=true := adjacent_block_sound 0 (by decide) rawFrame00Block5256 rawFrame00Block5256_adjacent_checked
theorem rawFrame00Block5256_size_checked : (rawFrame00Block5256.size==256)=true := by decide +kernel
theorem rawFrame00Block5256_boundary_checked : decide (rawFrame00Block5255[rawFrame00Block5255.size-1]!.singletonWord < rawFrame00Block5256[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block5256_checked

theorem rawFrame00Block5257_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block5257=true := by decide +kernel
theorem rawFrame00Block5257_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block5257=true := adjacent_block_sound 0 (by decide) rawFrame00Block5257 rawFrame00Block5257_adjacent_checked
theorem rawFrame00Block5257_size_checked : (rawFrame00Block5257.size==256)=true := by decide +kernel
theorem rawFrame00Block5257_boundary_checked : decide (rawFrame00Block5256[rawFrame00Block5256.size-1]!.singletonWord < rawFrame00Block5257[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block5257_checked

theorem rawFrame00Block5258_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block5258=true := by decide +kernel
theorem rawFrame00Block5258_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block5258=true := adjacent_block_sound 0 (by decide) rawFrame00Block5258 rawFrame00Block5258_adjacent_checked
theorem rawFrame00Block5258_size_checked : (rawFrame00Block5258.size==256)=true := by decide +kernel
theorem rawFrame00Block5258_boundary_checked : decide (rawFrame00Block5257[rawFrame00Block5257.size-1]!.singletonWord < rawFrame00Block5258[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block5258_checked

theorem rawFrame00Block5259_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block5259=true := by decide +kernel
theorem rawFrame00Block5259_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block5259=true := adjacent_block_sound 0 (by decide) rawFrame00Block5259 rawFrame00Block5259_adjacent_checked
theorem rawFrame00Block5259_size_checked : (rawFrame00Block5259.size==256)=true := by decide +kernel
theorem rawFrame00Block5259_boundary_checked : decide (rawFrame00Block5258[rawFrame00Block5258.size-1]!.singletonWord < rawFrame00Block5259[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block5259_checked

theorem rawFrame00Block5260_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block5260=true := by decide +kernel
theorem rawFrame00Block5260_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block5260=true := adjacent_block_sound 0 (by decide) rawFrame00Block5260 rawFrame00Block5260_adjacent_checked
theorem rawFrame00Block5260_size_checked : (rawFrame00Block5260.size==256)=true := by decide +kernel
theorem rawFrame00Block5260_boundary_checked : decide (rawFrame00Block5259[rawFrame00Block5259.size-1]!.singletonWord < rawFrame00Block5260[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block5260_checked

theorem rawFrame00Block5261_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block5261=true := by decide +kernel
theorem rawFrame00Block5261_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block5261=true := adjacent_block_sound 0 (by decide) rawFrame00Block5261 rawFrame00Block5261_adjacent_checked
theorem rawFrame00Block5261_size_checked : (rawFrame00Block5261.size==256)=true := by decide +kernel
theorem rawFrame00Block5261_boundary_checked : decide (rawFrame00Block5260[rawFrame00Block5260.size-1]!.singletonWord < rawFrame00Block5261[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block5261_checked

theorem rawFrame00Block5262_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block5262=true := by decide +kernel
theorem rawFrame00Block5262_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block5262=true := adjacent_block_sound 0 (by decide) rawFrame00Block5262 rawFrame00Block5262_adjacent_checked
theorem rawFrame00Block5262_size_checked : (rawFrame00Block5262.size==256)=true := by decide +kernel
theorem rawFrame00Block5262_boundary_checked : decide (rawFrame00Block5261[rawFrame00Block5261.size-1]!.singletonWord < rawFrame00Block5262[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block5262_checked

theorem rawFrame00Block5263_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block5263=true := by decide +kernel
theorem rawFrame00Block5263_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block5263=true := adjacent_block_sound 0 (by decide) rawFrame00Block5263 rawFrame00Block5263_adjacent_checked
theorem rawFrame00Block5263_size_checked : (rawFrame00Block5263.size==256)=true := by decide +kernel
theorem rawFrame00Block5263_boundary_checked : decide (rawFrame00Block5262[rawFrame00Block5262.size-1]!.singletonWord < rawFrame00Block5263[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block5263_checked

theorem rawFrame00Block5264_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block5264=true := by decide +kernel
theorem rawFrame00Block5264_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block5264=true := adjacent_block_sound 0 (by decide) rawFrame00Block5264 rawFrame00Block5264_adjacent_checked
theorem rawFrame00Block5264_size_checked : (rawFrame00Block5264.size==256)=true := by decide +kernel
theorem rawFrame00Block5264_boundary_checked : decide (rawFrame00Block5263[rawFrame00Block5263.size-1]!.singletonWord < rawFrame00Block5264[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block5264_checked

theorem rawFrame00Block5265_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block5265=true := by decide +kernel
theorem rawFrame00Block5265_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block5265=true := adjacent_block_sound 0 (by decide) rawFrame00Block5265 rawFrame00Block5265_adjacent_checked
theorem rawFrame00Block5265_size_checked : (rawFrame00Block5265.size==256)=true := by decide +kernel
theorem rawFrame00Block5265_boundary_checked : decide (rawFrame00Block5264[rawFrame00Block5264.size-1]!.singletonWord < rawFrame00Block5265[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block5265_checked

theorem rawFrame00Block5266_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block5266=true := by decide +kernel
theorem rawFrame00Block5266_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block5266=true := adjacent_block_sound 0 (by decide) rawFrame00Block5266 rawFrame00Block5266_adjacent_checked
theorem rawFrame00Block5266_size_checked : (rawFrame00Block5266.size==256)=true := by decide +kernel
theorem rawFrame00Block5266_boundary_checked : decide (rawFrame00Block5265[rawFrame00Block5265.size-1]!.singletonWord < rawFrame00Block5266[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block5266_checked

theorem rawFrame00Block5267_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block5267=true := by decide +kernel
theorem rawFrame00Block5267_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block5267=true := adjacent_block_sound 0 (by decide) rawFrame00Block5267 rawFrame00Block5267_adjacent_checked
theorem rawFrame00Block5267_size_checked : (rawFrame00Block5267.size==256)=true := by decide +kernel
theorem rawFrame00Block5267_boundary_checked : decide (rawFrame00Block5266[rawFrame00Block5266.size-1]!.singletonWord < rawFrame00Block5267[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block5267_checked

theorem rawFrame00Block5268_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block5268=true := by decide +kernel
theorem rawFrame00Block5268_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block5268=true := adjacent_block_sound 0 (by decide) rawFrame00Block5268 rawFrame00Block5268_adjacent_checked
theorem rawFrame00Block5268_size_checked : (rawFrame00Block5268.size==256)=true := by decide +kernel
theorem rawFrame00Block5268_boundary_checked : decide (rawFrame00Block5267[rawFrame00Block5267.size-1]!.singletonWord < rawFrame00Block5268[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block5268_checked

theorem rawFrame00Block5269_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block5269=true := by decide +kernel
theorem rawFrame00Block5269_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block5269=true := adjacent_block_sound 0 (by decide) rawFrame00Block5269 rawFrame00Block5269_adjacent_checked
theorem rawFrame00Block5269_size_checked : (rawFrame00Block5269.size==256)=true := by decide +kernel
theorem rawFrame00Block5269_boundary_checked : decide (rawFrame00Block5268[rawFrame00Block5268.size-1]!.singletonWord < rawFrame00Block5269[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block5269_checked

theorem rawFrame00Block5270_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block5270=true := by decide +kernel
theorem rawFrame00Block5270_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block5270=true := adjacent_block_sound 0 (by decide) rawFrame00Block5270 rawFrame00Block5270_adjacent_checked
theorem rawFrame00Block5270_size_checked : (rawFrame00Block5270.size==256)=true := by decide +kernel
theorem rawFrame00Block5270_boundary_checked : decide (rawFrame00Block5269[rawFrame00Block5269.size-1]!.singletonWord < rawFrame00Block5270[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block5270_checked

theorem rawFrame00Block5271_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block5271=true := by decide +kernel
theorem rawFrame00Block5271_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block5271=true := adjacent_block_sound 0 (by decide) rawFrame00Block5271 rawFrame00Block5271_adjacent_checked
theorem rawFrame00Block5271_size_checked : (rawFrame00Block5271.size==256)=true := by decide +kernel
theorem rawFrame00Block5271_boundary_checked : decide (rawFrame00Block5270[rawFrame00Block5270.size-1]!.singletonWord < rawFrame00Block5271[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block5271_checked

theorem rawFrame00Block5272_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block5272=true := by decide +kernel
theorem rawFrame00Block5272_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block5272=true := adjacent_block_sound 0 (by decide) rawFrame00Block5272 rawFrame00Block5272_adjacent_checked
theorem rawFrame00Block5272_size_checked : (rawFrame00Block5272.size==256)=true := by decide +kernel
theorem rawFrame00Block5272_boundary_checked : decide (rawFrame00Block5271[rawFrame00Block5271.size-1]!.singletonWord < rawFrame00Block5272[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block5272_checked

theorem rawFrame00Block5273_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block5273=true := by decide +kernel
theorem rawFrame00Block5273_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block5273=true := adjacent_block_sound 0 (by decide) rawFrame00Block5273 rawFrame00Block5273_adjacent_checked
theorem rawFrame00Block5273_size_checked : (rawFrame00Block5273.size==256)=true := by decide +kernel
theorem rawFrame00Block5273_boundary_checked : decide (rawFrame00Block5272[rawFrame00Block5272.size-1]!.singletonWord < rawFrame00Block5273[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block5273_checked

theorem rawFrame00Block5274_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block5274=true := by decide +kernel
theorem rawFrame00Block5274_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block5274=true := adjacent_block_sound 0 (by decide) rawFrame00Block5274 rawFrame00Block5274_adjacent_checked
theorem rawFrame00Block5274_size_checked : (rawFrame00Block5274.size==256)=true := by decide +kernel
theorem rawFrame00Block5274_boundary_checked : decide (rawFrame00Block5273[rawFrame00Block5273.size-1]!.singletonWord < rawFrame00Block5274[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block5274_checked

theorem rawFrame00Block5275_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block5275=true := by decide +kernel
theorem rawFrame00Block5275_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block5275=true := adjacent_block_sound 0 (by decide) rawFrame00Block5275 rawFrame00Block5275_adjacent_checked
theorem rawFrame00Block5275_size_checked : (rawFrame00Block5275.size==256)=true := by decide +kernel
theorem rawFrame00Block5275_boundary_checked : decide (rawFrame00Block5274[rawFrame00Block5274.size-1]!.singletonWord < rawFrame00Block5275[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block5275_checked

theorem rawFrame00Block5276_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block5276=true := by decide +kernel
theorem rawFrame00Block5276_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block5276=true := adjacent_block_sound 0 (by decide) rawFrame00Block5276 rawFrame00Block5276_adjacent_checked
theorem rawFrame00Block5276_size_checked : (rawFrame00Block5276.size==256)=true := by decide +kernel
theorem rawFrame00Block5276_boundary_checked : decide (rawFrame00Block5275[rawFrame00Block5275.size-1]!.singletonWord < rawFrame00Block5276[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block5276_checked

theorem rawFrame00Block5277_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block5277=true := by decide +kernel
theorem rawFrame00Block5277_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block5277=true := adjacent_block_sound 0 (by decide) rawFrame00Block5277 rawFrame00Block5277_adjacent_checked
theorem rawFrame00Block5277_size_checked : (rawFrame00Block5277.size==256)=true := by decide +kernel
theorem rawFrame00Block5277_boundary_checked : decide (rawFrame00Block5276[rawFrame00Block5276.size-1]!.singletonWord < rawFrame00Block5277[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block5277_checked

theorem rawFrame00Block5278_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block5278=true := by decide +kernel
theorem rawFrame00Block5278_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block5278=true := adjacent_block_sound 0 (by decide) rawFrame00Block5278 rawFrame00Block5278_adjacent_checked
theorem rawFrame00Block5278_size_checked : (rawFrame00Block5278.size==256)=true := by decide +kernel
theorem rawFrame00Block5278_boundary_checked : decide (rawFrame00Block5277[rawFrame00Block5277.size-1]!.singletonWord < rawFrame00Block5278[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block5278_checked

theorem rawFrame00Block5279_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block5279=true := by decide +kernel
theorem rawFrame00Block5279_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block5279=true := adjacent_block_sound 0 (by decide) rawFrame00Block5279 rawFrame00Block5279_adjacent_checked
theorem rawFrame00Block5279_size_checked : (rawFrame00Block5279.size==256)=true := by decide +kernel
theorem rawFrame00Block5279_boundary_checked : decide (rawFrame00Block5278[rawFrame00Block5278.size-1]!.singletonWord < rawFrame00Block5279[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block5279_checked

end TanukiP62.RawSyndromeCover.CertificateData
