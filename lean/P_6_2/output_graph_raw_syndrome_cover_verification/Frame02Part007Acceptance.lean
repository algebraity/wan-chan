import P_6_2.output_graph_raw_syndrome_cover_verification.Frame02Part007
import P_6_2.output_graph_raw_syndrome_cover_verification.Frames
import P_6_2.output_graph_raw_syndrome_cover_verification.NormalizedTargets
import P_6_2.output_graph_raw_syndrome_cover_verification.Checks
import P_6_2.output_graph_raw_syndrome_cover_verification.AdjacentListEvaluation
import P_6_2.output_graph_raw_syndrome_cover_verification.Frame02Part006
namespace TanukiP62.RawSyndromeCover.CertificateData
open CoordinateSwapEvaluation
set_option maxHeartbeats 0
set_option maxRecDepth 100000

theorem rawFrame02Block0224_adjacent_checked : adjacentBlockCheck (getRawFrame 2) targetLengths[2]! (getNormalizedTarget 2) (familyProgram 2) rawFrame02Block0224=true := by decide +kernel
theorem rawFrame02Block0224_checked : blockCheck (getRawFrame 2) targetLengths[2]! (getNormalizedTarget 2) rawFrame02Block0224=true := adjacent_block_sound 2 (by decide) rawFrame02Block0224 rawFrame02Block0224_adjacent_checked
theorem rawFrame02Block0224_size_checked : (rawFrame02Block0224.size==256)=true := by decide +kernel
theorem rawFrame02Block0224_boundary_checked : decide (rawFrame02Block0223[rawFrame02Block0223.size-1]!.singletonWord < rawFrame02Block0224[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame02Block0224_checked

theorem rawFrame02Block0225_adjacent_checked : adjacentBlockCheck (getRawFrame 2) targetLengths[2]! (getNormalizedTarget 2) (familyProgram 2) rawFrame02Block0225=true := by decide +kernel
theorem rawFrame02Block0225_checked : blockCheck (getRawFrame 2) targetLengths[2]! (getNormalizedTarget 2) rawFrame02Block0225=true := adjacent_block_sound 2 (by decide) rawFrame02Block0225 rawFrame02Block0225_adjacent_checked
theorem rawFrame02Block0225_size_checked : (rawFrame02Block0225.size==256)=true := by decide +kernel
theorem rawFrame02Block0225_boundary_checked : decide (rawFrame02Block0224[rawFrame02Block0224.size-1]!.singletonWord < rawFrame02Block0225[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame02Block0225_checked

theorem rawFrame02Block0226_adjacent_checked : adjacentBlockCheck (getRawFrame 2) targetLengths[2]! (getNormalizedTarget 2) (familyProgram 2) rawFrame02Block0226=true := by decide +kernel
theorem rawFrame02Block0226_checked : blockCheck (getRawFrame 2) targetLengths[2]! (getNormalizedTarget 2) rawFrame02Block0226=true := adjacent_block_sound 2 (by decide) rawFrame02Block0226 rawFrame02Block0226_adjacent_checked
theorem rawFrame02Block0226_size_checked : (rawFrame02Block0226.size==256)=true := by decide +kernel
theorem rawFrame02Block0226_boundary_checked : decide (rawFrame02Block0225[rawFrame02Block0225.size-1]!.singletonWord < rawFrame02Block0226[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame02Block0226_checked

theorem rawFrame02Block0227_adjacent_checked : adjacentBlockCheck (getRawFrame 2) targetLengths[2]! (getNormalizedTarget 2) (familyProgram 2) rawFrame02Block0227=true := by decide +kernel
theorem rawFrame02Block0227_checked : blockCheck (getRawFrame 2) targetLengths[2]! (getNormalizedTarget 2) rawFrame02Block0227=true := adjacent_block_sound 2 (by decide) rawFrame02Block0227 rawFrame02Block0227_adjacent_checked
theorem rawFrame02Block0227_size_checked : (rawFrame02Block0227.size==256)=true := by decide +kernel
theorem rawFrame02Block0227_boundary_checked : decide (rawFrame02Block0226[rawFrame02Block0226.size-1]!.singletonWord < rawFrame02Block0227[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame02Block0227_checked

theorem rawFrame02Block0228_adjacent_checked : adjacentBlockCheck (getRawFrame 2) targetLengths[2]! (getNormalizedTarget 2) (familyProgram 2) rawFrame02Block0228=true := by decide +kernel
theorem rawFrame02Block0228_checked : blockCheck (getRawFrame 2) targetLengths[2]! (getNormalizedTarget 2) rawFrame02Block0228=true := adjacent_block_sound 2 (by decide) rawFrame02Block0228 rawFrame02Block0228_adjacent_checked
theorem rawFrame02Block0228_size_checked : (rawFrame02Block0228.size==256)=true := by decide +kernel
theorem rawFrame02Block0228_boundary_checked : decide (rawFrame02Block0227[rawFrame02Block0227.size-1]!.singletonWord < rawFrame02Block0228[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame02Block0228_checked

theorem rawFrame02Block0229_adjacent_checked : adjacentBlockCheck (getRawFrame 2) targetLengths[2]! (getNormalizedTarget 2) (familyProgram 2) rawFrame02Block0229=true := by decide +kernel
theorem rawFrame02Block0229_checked : blockCheck (getRawFrame 2) targetLengths[2]! (getNormalizedTarget 2) rawFrame02Block0229=true := adjacent_block_sound 2 (by decide) rawFrame02Block0229 rawFrame02Block0229_adjacent_checked
theorem rawFrame02Block0229_size_checked : (rawFrame02Block0229.size==256)=true := by decide +kernel
theorem rawFrame02Block0229_boundary_checked : decide (rawFrame02Block0228[rawFrame02Block0228.size-1]!.singletonWord < rawFrame02Block0229[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame02Block0229_checked

theorem rawFrame02Block0230_adjacent_checked : adjacentBlockCheck (getRawFrame 2) targetLengths[2]! (getNormalizedTarget 2) (familyProgram 2) rawFrame02Block0230=true := by decide +kernel
theorem rawFrame02Block0230_checked : blockCheck (getRawFrame 2) targetLengths[2]! (getNormalizedTarget 2) rawFrame02Block0230=true := adjacent_block_sound 2 (by decide) rawFrame02Block0230 rawFrame02Block0230_adjacent_checked
theorem rawFrame02Block0230_size_checked : (rawFrame02Block0230.size==256)=true := by decide +kernel
theorem rawFrame02Block0230_boundary_checked : decide (rawFrame02Block0229[rawFrame02Block0229.size-1]!.singletonWord < rawFrame02Block0230[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame02Block0230_checked

theorem rawFrame02Block0231_adjacent_checked : adjacentBlockCheck (getRawFrame 2) targetLengths[2]! (getNormalizedTarget 2) (familyProgram 2) rawFrame02Block0231=true := by decide +kernel
theorem rawFrame02Block0231_checked : blockCheck (getRawFrame 2) targetLengths[2]! (getNormalizedTarget 2) rawFrame02Block0231=true := adjacent_block_sound 2 (by decide) rawFrame02Block0231 rawFrame02Block0231_adjacent_checked
theorem rawFrame02Block0231_size_checked : (rawFrame02Block0231.size==256)=true := by decide +kernel
theorem rawFrame02Block0231_boundary_checked : decide (rawFrame02Block0230[rawFrame02Block0230.size-1]!.singletonWord < rawFrame02Block0231[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame02Block0231_checked

theorem rawFrame02Block0232_adjacent_checked : adjacentBlockCheck (getRawFrame 2) targetLengths[2]! (getNormalizedTarget 2) (familyProgram 2) rawFrame02Block0232=true := by decide +kernel
theorem rawFrame02Block0232_checked : blockCheck (getRawFrame 2) targetLengths[2]! (getNormalizedTarget 2) rawFrame02Block0232=true := adjacent_block_sound 2 (by decide) rawFrame02Block0232 rawFrame02Block0232_adjacent_checked
theorem rawFrame02Block0232_size_checked : (rawFrame02Block0232.size==256)=true := by decide +kernel
theorem rawFrame02Block0232_boundary_checked : decide (rawFrame02Block0231[rawFrame02Block0231.size-1]!.singletonWord < rawFrame02Block0232[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame02Block0232_checked

theorem rawFrame02Block0233_adjacent_checked : adjacentBlockCheck (getRawFrame 2) targetLengths[2]! (getNormalizedTarget 2) (familyProgram 2) rawFrame02Block0233=true := by decide +kernel
theorem rawFrame02Block0233_checked : blockCheck (getRawFrame 2) targetLengths[2]! (getNormalizedTarget 2) rawFrame02Block0233=true := adjacent_block_sound 2 (by decide) rawFrame02Block0233 rawFrame02Block0233_adjacent_checked
theorem rawFrame02Block0233_size_checked : (rawFrame02Block0233.size==256)=true := by decide +kernel
theorem rawFrame02Block0233_boundary_checked : decide (rawFrame02Block0232[rawFrame02Block0232.size-1]!.singletonWord < rawFrame02Block0233[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame02Block0233_checked

theorem rawFrame02Block0234_adjacent_checked : adjacentBlockCheck (getRawFrame 2) targetLengths[2]! (getNormalizedTarget 2) (familyProgram 2) rawFrame02Block0234=true := by decide +kernel
theorem rawFrame02Block0234_checked : blockCheck (getRawFrame 2) targetLengths[2]! (getNormalizedTarget 2) rawFrame02Block0234=true := adjacent_block_sound 2 (by decide) rawFrame02Block0234 rawFrame02Block0234_adjacent_checked
theorem rawFrame02Block0234_size_checked : (rawFrame02Block0234.size==256)=true := by decide +kernel
theorem rawFrame02Block0234_boundary_checked : decide (rawFrame02Block0233[rawFrame02Block0233.size-1]!.singletonWord < rawFrame02Block0234[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame02Block0234_checked

theorem rawFrame02Block0235_adjacent_checked : adjacentBlockCheck (getRawFrame 2) targetLengths[2]! (getNormalizedTarget 2) (familyProgram 2) rawFrame02Block0235=true := by decide +kernel
theorem rawFrame02Block0235_checked : blockCheck (getRawFrame 2) targetLengths[2]! (getNormalizedTarget 2) rawFrame02Block0235=true := adjacent_block_sound 2 (by decide) rawFrame02Block0235 rawFrame02Block0235_adjacent_checked
theorem rawFrame02Block0235_size_checked : (rawFrame02Block0235.size==256)=true := by decide +kernel
theorem rawFrame02Block0235_boundary_checked : decide (rawFrame02Block0234[rawFrame02Block0234.size-1]!.singletonWord < rawFrame02Block0235[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame02Block0235_checked

theorem rawFrame02Block0236_adjacent_checked : adjacentBlockCheck (getRawFrame 2) targetLengths[2]! (getNormalizedTarget 2) (familyProgram 2) rawFrame02Block0236=true := by decide +kernel
theorem rawFrame02Block0236_checked : blockCheck (getRawFrame 2) targetLengths[2]! (getNormalizedTarget 2) rawFrame02Block0236=true := adjacent_block_sound 2 (by decide) rawFrame02Block0236 rawFrame02Block0236_adjacent_checked
theorem rawFrame02Block0236_size_checked : (rawFrame02Block0236.size==256)=true := by decide +kernel
theorem rawFrame02Block0236_boundary_checked : decide (rawFrame02Block0235[rawFrame02Block0235.size-1]!.singletonWord < rawFrame02Block0236[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame02Block0236_checked

theorem rawFrame02Block0237_adjacent_checked : adjacentBlockCheck (getRawFrame 2) targetLengths[2]! (getNormalizedTarget 2) (familyProgram 2) rawFrame02Block0237=true := by decide +kernel
theorem rawFrame02Block0237_checked : blockCheck (getRawFrame 2) targetLengths[2]! (getNormalizedTarget 2) rawFrame02Block0237=true := adjacent_block_sound 2 (by decide) rawFrame02Block0237 rawFrame02Block0237_adjacent_checked
theorem rawFrame02Block0237_size_checked : (rawFrame02Block0237.size==256)=true := by decide +kernel
theorem rawFrame02Block0237_boundary_checked : decide (rawFrame02Block0236[rawFrame02Block0236.size-1]!.singletonWord < rawFrame02Block0237[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame02Block0237_checked

theorem rawFrame02Block0238_adjacent_checked : adjacentBlockCheck (getRawFrame 2) targetLengths[2]! (getNormalizedTarget 2) (familyProgram 2) rawFrame02Block0238=true := by decide +kernel
theorem rawFrame02Block0238_checked : blockCheck (getRawFrame 2) targetLengths[2]! (getNormalizedTarget 2) rawFrame02Block0238=true := adjacent_block_sound 2 (by decide) rawFrame02Block0238 rawFrame02Block0238_adjacent_checked
theorem rawFrame02Block0238_size_checked : (rawFrame02Block0238.size==256)=true := by decide +kernel
theorem rawFrame02Block0238_boundary_checked : decide (rawFrame02Block0237[rawFrame02Block0237.size-1]!.singletonWord < rawFrame02Block0238[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame02Block0238_checked

theorem rawFrame02Block0239_adjacent_checked : adjacentBlockCheck (getRawFrame 2) targetLengths[2]! (getNormalizedTarget 2) (familyProgram 2) rawFrame02Block0239=true := by decide +kernel
theorem rawFrame02Block0239_checked : blockCheck (getRawFrame 2) targetLengths[2]! (getNormalizedTarget 2) rawFrame02Block0239=true := adjacent_block_sound 2 (by decide) rawFrame02Block0239 rawFrame02Block0239_adjacent_checked
theorem rawFrame02Block0239_size_checked : (rawFrame02Block0239.size==256)=true := by decide +kernel
theorem rawFrame02Block0239_boundary_checked : decide (rawFrame02Block0238[rawFrame02Block0238.size-1]!.singletonWord < rawFrame02Block0239[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame02Block0239_checked

theorem rawFrame02Block0240_adjacent_checked : adjacentBlockCheck (getRawFrame 2) targetLengths[2]! (getNormalizedTarget 2) (familyProgram 2) rawFrame02Block0240=true := by decide +kernel
theorem rawFrame02Block0240_checked : blockCheck (getRawFrame 2) targetLengths[2]! (getNormalizedTarget 2) rawFrame02Block0240=true := adjacent_block_sound 2 (by decide) rawFrame02Block0240 rawFrame02Block0240_adjacent_checked
theorem rawFrame02Block0240_size_checked : (rawFrame02Block0240.size==256)=true := by decide +kernel
theorem rawFrame02Block0240_boundary_checked : decide (rawFrame02Block0239[rawFrame02Block0239.size-1]!.singletonWord < rawFrame02Block0240[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame02Block0240_checked

theorem rawFrame02Block0241_adjacent_checked : adjacentBlockCheck (getRawFrame 2) targetLengths[2]! (getNormalizedTarget 2) (familyProgram 2) rawFrame02Block0241=true := by decide +kernel
theorem rawFrame02Block0241_checked : blockCheck (getRawFrame 2) targetLengths[2]! (getNormalizedTarget 2) rawFrame02Block0241=true := adjacent_block_sound 2 (by decide) rawFrame02Block0241 rawFrame02Block0241_adjacent_checked
theorem rawFrame02Block0241_size_checked : (rawFrame02Block0241.size==256)=true := by decide +kernel
theorem rawFrame02Block0241_boundary_checked : decide (rawFrame02Block0240[rawFrame02Block0240.size-1]!.singletonWord < rawFrame02Block0241[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame02Block0241_checked

theorem rawFrame02Block0242_adjacent_checked : adjacentBlockCheck (getRawFrame 2) targetLengths[2]! (getNormalizedTarget 2) (familyProgram 2) rawFrame02Block0242=true := by decide +kernel
theorem rawFrame02Block0242_checked : blockCheck (getRawFrame 2) targetLengths[2]! (getNormalizedTarget 2) rawFrame02Block0242=true := adjacent_block_sound 2 (by decide) rawFrame02Block0242 rawFrame02Block0242_adjacent_checked
theorem rawFrame02Block0242_size_checked : (rawFrame02Block0242.size==256)=true := by decide +kernel
theorem rawFrame02Block0242_boundary_checked : decide (rawFrame02Block0241[rawFrame02Block0241.size-1]!.singletonWord < rawFrame02Block0242[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame02Block0242_checked

theorem rawFrame02Block0243_adjacent_checked : adjacentBlockCheck (getRawFrame 2) targetLengths[2]! (getNormalizedTarget 2) (familyProgram 2) rawFrame02Block0243=true := by decide +kernel
theorem rawFrame02Block0243_checked : blockCheck (getRawFrame 2) targetLengths[2]! (getNormalizedTarget 2) rawFrame02Block0243=true := adjacent_block_sound 2 (by decide) rawFrame02Block0243 rawFrame02Block0243_adjacent_checked
theorem rawFrame02Block0243_size_checked : (rawFrame02Block0243.size==256)=true := by decide +kernel
theorem rawFrame02Block0243_boundary_checked : decide (rawFrame02Block0242[rawFrame02Block0242.size-1]!.singletonWord < rawFrame02Block0243[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame02Block0243_checked

theorem rawFrame02Block0244_adjacent_checked : adjacentBlockCheck (getRawFrame 2) targetLengths[2]! (getNormalizedTarget 2) (familyProgram 2) rawFrame02Block0244=true := by decide +kernel
theorem rawFrame02Block0244_checked : blockCheck (getRawFrame 2) targetLengths[2]! (getNormalizedTarget 2) rawFrame02Block0244=true := adjacent_block_sound 2 (by decide) rawFrame02Block0244 rawFrame02Block0244_adjacent_checked
theorem rawFrame02Block0244_size_checked : (rawFrame02Block0244.size==256)=true := by decide +kernel
theorem rawFrame02Block0244_boundary_checked : decide (rawFrame02Block0243[rawFrame02Block0243.size-1]!.singletonWord < rawFrame02Block0244[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame02Block0244_checked

theorem rawFrame02Block0245_adjacent_checked : adjacentBlockCheck (getRawFrame 2) targetLengths[2]! (getNormalizedTarget 2) (familyProgram 2) rawFrame02Block0245=true := by decide +kernel
theorem rawFrame02Block0245_checked : blockCheck (getRawFrame 2) targetLengths[2]! (getNormalizedTarget 2) rawFrame02Block0245=true := adjacent_block_sound 2 (by decide) rawFrame02Block0245 rawFrame02Block0245_adjacent_checked
theorem rawFrame02Block0245_size_checked : (rawFrame02Block0245.size==256)=true := by decide +kernel
theorem rawFrame02Block0245_boundary_checked : decide (rawFrame02Block0244[rawFrame02Block0244.size-1]!.singletonWord < rawFrame02Block0245[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame02Block0245_checked

theorem rawFrame02Block0246_adjacent_checked : adjacentBlockCheck (getRawFrame 2) targetLengths[2]! (getNormalizedTarget 2) (familyProgram 2) rawFrame02Block0246=true := by decide +kernel
theorem rawFrame02Block0246_checked : blockCheck (getRawFrame 2) targetLengths[2]! (getNormalizedTarget 2) rawFrame02Block0246=true := adjacent_block_sound 2 (by decide) rawFrame02Block0246 rawFrame02Block0246_adjacent_checked
theorem rawFrame02Block0246_size_checked : (rawFrame02Block0246.size==256)=true := by decide +kernel
theorem rawFrame02Block0246_boundary_checked : decide (rawFrame02Block0245[rawFrame02Block0245.size-1]!.singletonWord < rawFrame02Block0246[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame02Block0246_checked

theorem rawFrame02Block0247_adjacent_checked : adjacentBlockCheck (getRawFrame 2) targetLengths[2]! (getNormalizedTarget 2) (familyProgram 2) rawFrame02Block0247=true := by decide +kernel
theorem rawFrame02Block0247_checked : blockCheck (getRawFrame 2) targetLengths[2]! (getNormalizedTarget 2) rawFrame02Block0247=true := adjacent_block_sound 2 (by decide) rawFrame02Block0247 rawFrame02Block0247_adjacent_checked
theorem rawFrame02Block0247_size_checked : (rawFrame02Block0247.size==256)=true := by decide +kernel
theorem rawFrame02Block0247_boundary_checked : decide (rawFrame02Block0246[rawFrame02Block0246.size-1]!.singletonWord < rawFrame02Block0247[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame02Block0247_checked

theorem rawFrame02Block0248_adjacent_checked : adjacentBlockCheck (getRawFrame 2) targetLengths[2]! (getNormalizedTarget 2) (familyProgram 2) rawFrame02Block0248=true := by decide +kernel
theorem rawFrame02Block0248_checked : blockCheck (getRawFrame 2) targetLengths[2]! (getNormalizedTarget 2) rawFrame02Block0248=true := adjacent_block_sound 2 (by decide) rawFrame02Block0248 rawFrame02Block0248_adjacent_checked
theorem rawFrame02Block0248_size_checked : (rawFrame02Block0248.size==256)=true := by decide +kernel
theorem rawFrame02Block0248_boundary_checked : decide (rawFrame02Block0247[rawFrame02Block0247.size-1]!.singletonWord < rawFrame02Block0248[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame02Block0248_checked

theorem rawFrame02Block0249_adjacent_checked : adjacentBlockCheck (getRawFrame 2) targetLengths[2]! (getNormalizedTarget 2) (familyProgram 2) rawFrame02Block0249=true := by decide +kernel
theorem rawFrame02Block0249_checked : blockCheck (getRawFrame 2) targetLengths[2]! (getNormalizedTarget 2) rawFrame02Block0249=true := adjacent_block_sound 2 (by decide) rawFrame02Block0249 rawFrame02Block0249_adjacent_checked
theorem rawFrame02Block0249_size_checked : (rawFrame02Block0249.size==256)=true := by decide +kernel
theorem rawFrame02Block0249_boundary_checked : decide (rawFrame02Block0248[rawFrame02Block0248.size-1]!.singletonWord < rawFrame02Block0249[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame02Block0249_checked

theorem rawFrame02Block0250_adjacent_checked : adjacentBlockCheck (getRawFrame 2) targetLengths[2]! (getNormalizedTarget 2) (familyProgram 2) rawFrame02Block0250=true := by decide +kernel
theorem rawFrame02Block0250_checked : blockCheck (getRawFrame 2) targetLengths[2]! (getNormalizedTarget 2) rawFrame02Block0250=true := adjacent_block_sound 2 (by decide) rawFrame02Block0250 rawFrame02Block0250_adjacent_checked
theorem rawFrame02Block0250_size_checked : (rawFrame02Block0250.size==256)=true := by decide +kernel
theorem rawFrame02Block0250_boundary_checked : decide (rawFrame02Block0249[rawFrame02Block0249.size-1]!.singletonWord < rawFrame02Block0250[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame02Block0250_checked

theorem rawFrame02Block0251_adjacent_checked : adjacentBlockCheck (getRawFrame 2) targetLengths[2]! (getNormalizedTarget 2) (familyProgram 2) rawFrame02Block0251=true := by decide +kernel
theorem rawFrame02Block0251_checked : blockCheck (getRawFrame 2) targetLengths[2]! (getNormalizedTarget 2) rawFrame02Block0251=true := adjacent_block_sound 2 (by decide) rawFrame02Block0251 rawFrame02Block0251_adjacent_checked
theorem rawFrame02Block0251_size_checked : (rawFrame02Block0251.size==256)=true := by decide +kernel
theorem rawFrame02Block0251_boundary_checked : decide (rawFrame02Block0250[rawFrame02Block0250.size-1]!.singletonWord < rawFrame02Block0251[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame02Block0251_checked

theorem rawFrame02Block0252_adjacent_checked : adjacentBlockCheck (getRawFrame 2) targetLengths[2]! (getNormalizedTarget 2) (familyProgram 2) rawFrame02Block0252=true := by decide +kernel
theorem rawFrame02Block0252_checked : blockCheck (getRawFrame 2) targetLengths[2]! (getNormalizedTarget 2) rawFrame02Block0252=true := adjacent_block_sound 2 (by decide) rawFrame02Block0252 rawFrame02Block0252_adjacent_checked
theorem rawFrame02Block0252_size_checked : (rawFrame02Block0252.size==256)=true := by decide +kernel
theorem rawFrame02Block0252_boundary_checked : decide (rawFrame02Block0251[rawFrame02Block0251.size-1]!.singletonWord < rawFrame02Block0252[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame02Block0252_checked

theorem rawFrame02Block0253_adjacent_checked : adjacentBlockCheck (getRawFrame 2) targetLengths[2]! (getNormalizedTarget 2) (familyProgram 2) rawFrame02Block0253=true := by decide +kernel
theorem rawFrame02Block0253_checked : blockCheck (getRawFrame 2) targetLengths[2]! (getNormalizedTarget 2) rawFrame02Block0253=true := adjacent_block_sound 2 (by decide) rawFrame02Block0253 rawFrame02Block0253_adjacent_checked
theorem rawFrame02Block0253_size_checked : (rawFrame02Block0253.size==256)=true := by decide +kernel
theorem rawFrame02Block0253_boundary_checked : decide (rawFrame02Block0252[rawFrame02Block0252.size-1]!.singletonWord < rawFrame02Block0253[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame02Block0253_checked

theorem rawFrame02Block0254_adjacent_checked : adjacentBlockCheck (getRawFrame 2) targetLengths[2]! (getNormalizedTarget 2) (familyProgram 2) rawFrame02Block0254=true := by decide +kernel
theorem rawFrame02Block0254_checked : blockCheck (getRawFrame 2) targetLengths[2]! (getNormalizedTarget 2) rawFrame02Block0254=true := adjacent_block_sound 2 (by decide) rawFrame02Block0254 rawFrame02Block0254_adjacent_checked
theorem rawFrame02Block0254_size_checked : (rawFrame02Block0254.size==256)=true := by decide +kernel
theorem rawFrame02Block0254_boundary_checked : decide (rawFrame02Block0253[rawFrame02Block0253.size-1]!.singletonWord < rawFrame02Block0254[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame02Block0254_checked

theorem rawFrame02Block0255_adjacent_checked : adjacentBlockCheck (getRawFrame 2) targetLengths[2]! (getNormalizedTarget 2) (familyProgram 2) rawFrame02Block0255=true := by decide +kernel
theorem rawFrame02Block0255_checked : blockCheck (getRawFrame 2) targetLengths[2]! (getNormalizedTarget 2) rawFrame02Block0255=true := adjacent_block_sound 2 (by decide) rawFrame02Block0255 rawFrame02Block0255_adjacent_checked
theorem rawFrame02Block0255_size_checked : (rawFrame02Block0255.size==256)=true := by decide +kernel
theorem rawFrame02Block0255_boundary_checked : decide (rawFrame02Block0254[rawFrame02Block0254.size-1]!.singletonWord < rawFrame02Block0255[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame02Block0255_checked

end TanukiP62.RawSyndromeCover.CertificateData
