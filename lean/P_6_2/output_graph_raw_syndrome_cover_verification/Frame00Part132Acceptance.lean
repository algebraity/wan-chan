import P_6_2.output_graph_raw_syndrome_cover_verification.Frame00Part132
import P_6_2.output_graph_raw_syndrome_cover_verification.Frames
import P_6_2.output_graph_raw_syndrome_cover_verification.NormalizedTargets
import P_6_2.output_graph_raw_syndrome_cover_verification.Checks
import P_6_2.output_graph_raw_syndrome_cover_verification.AdjacentListEvaluation
import P_6_2.output_graph_raw_syndrome_cover_verification.Frame00Part131
namespace TanukiP62.RawSyndromeCover.CertificateData
open CoordinateSwapEvaluation
set_option maxHeartbeats 0
set_option maxRecDepth 100000

theorem rawFrame00Block4224_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block4224=true := by decide +kernel
theorem rawFrame00Block4224_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block4224=true := adjacent_block_sound 0 (by decide) rawFrame00Block4224 rawFrame00Block4224_adjacent_checked
theorem rawFrame00Block4224_size_checked : (rawFrame00Block4224.size==256)=true := by decide +kernel
theorem rawFrame00Block4224_boundary_checked : decide (rawFrame00Block4223[rawFrame00Block4223.size-1]!.singletonWord < rawFrame00Block4224[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block4224_checked

theorem rawFrame00Block4225_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block4225=true := by decide +kernel
theorem rawFrame00Block4225_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block4225=true := adjacent_block_sound 0 (by decide) rawFrame00Block4225 rawFrame00Block4225_adjacent_checked
theorem rawFrame00Block4225_size_checked : (rawFrame00Block4225.size==256)=true := by decide +kernel
theorem rawFrame00Block4225_boundary_checked : decide (rawFrame00Block4224[rawFrame00Block4224.size-1]!.singletonWord < rawFrame00Block4225[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block4225_checked

theorem rawFrame00Block4226_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block4226=true := by decide +kernel
theorem rawFrame00Block4226_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block4226=true := adjacent_block_sound 0 (by decide) rawFrame00Block4226 rawFrame00Block4226_adjacent_checked
theorem rawFrame00Block4226_size_checked : (rawFrame00Block4226.size==256)=true := by decide +kernel
theorem rawFrame00Block4226_boundary_checked : decide (rawFrame00Block4225[rawFrame00Block4225.size-1]!.singletonWord < rawFrame00Block4226[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block4226_checked

theorem rawFrame00Block4227_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block4227=true := by decide +kernel
theorem rawFrame00Block4227_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block4227=true := adjacent_block_sound 0 (by decide) rawFrame00Block4227 rawFrame00Block4227_adjacent_checked
theorem rawFrame00Block4227_size_checked : (rawFrame00Block4227.size==256)=true := by decide +kernel
theorem rawFrame00Block4227_boundary_checked : decide (rawFrame00Block4226[rawFrame00Block4226.size-1]!.singletonWord < rawFrame00Block4227[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block4227_checked

theorem rawFrame00Block4228_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block4228=true := by decide +kernel
theorem rawFrame00Block4228_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block4228=true := adjacent_block_sound 0 (by decide) rawFrame00Block4228 rawFrame00Block4228_adjacent_checked
theorem rawFrame00Block4228_size_checked : (rawFrame00Block4228.size==256)=true := by decide +kernel
theorem rawFrame00Block4228_boundary_checked : decide (rawFrame00Block4227[rawFrame00Block4227.size-1]!.singletonWord < rawFrame00Block4228[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block4228_checked

theorem rawFrame00Block4229_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block4229=true := by decide +kernel
theorem rawFrame00Block4229_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block4229=true := adjacent_block_sound 0 (by decide) rawFrame00Block4229 rawFrame00Block4229_adjacent_checked
theorem rawFrame00Block4229_size_checked : (rawFrame00Block4229.size==256)=true := by decide +kernel
theorem rawFrame00Block4229_boundary_checked : decide (rawFrame00Block4228[rawFrame00Block4228.size-1]!.singletonWord < rawFrame00Block4229[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block4229_checked

theorem rawFrame00Block4230_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block4230=true := by decide +kernel
theorem rawFrame00Block4230_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block4230=true := adjacent_block_sound 0 (by decide) rawFrame00Block4230 rawFrame00Block4230_adjacent_checked
theorem rawFrame00Block4230_size_checked : (rawFrame00Block4230.size==256)=true := by decide +kernel
theorem rawFrame00Block4230_boundary_checked : decide (rawFrame00Block4229[rawFrame00Block4229.size-1]!.singletonWord < rawFrame00Block4230[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block4230_checked

theorem rawFrame00Block4231_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block4231=true := by decide +kernel
theorem rawFrame00Block4231_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block4231=true := adjacent_block_sound 0 (by decide) rawFrame00Block4231 rawFrame00Block4231_adjacent_checked
theorem rawFrame00Block4231_size_checked : (rawFrame00Block4231.size==256)=true := by decide +kernel
theorem rawFrame00Block4231_boundary_checked : decide (rawFrame00Block4230[rawFrame00Block4230.size-1]!.singletonWord < rawFrame00Block4231[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block4231_checked

theorem rawFrame00Block4232_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block4232=true := by decide +kernel
theorem rawFrame00Block4232_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block4232=true := adjacent_block_sound 0 (by decide) rawFrame00Block4232 rawFrame00Block4232_adjacent_checked
theorem rawFrame00Block4232_size_checked : (rawFrame00Block4232.size==256)=true := by decide +kernel
theorem rawFrame00Block4232_boundary_checked : decide (rawFrame00Block4231[rawFrame00Block4231.size-1]!.singletonWord < rawFrame00Block4232[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block4232_checked

theorem rawFrame00Block4233_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block4233=true := by decide +kernel
theorem rawFrame00Block4233_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block4233=true := adjacent_block_sound 0 (by decide) rawFrame00Block4233 rawFrame00Block4233_adjacent_checked
theorem rawFrame00Block4233_size_checked : (rawFrame00Block4233.size==256)=true := by decide +kernel
theorem rawFrame00Block4233_boundary_checked : decide (rawFrame00Block4232[rawFrame00Block4232.size-1]!.singletonWord < rawFrame00Block4233[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block4233_checked

theorem rawFrame00Block4234_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block4234=true := by decide +kernel
theorem rawFrame00Block4234_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block4234=true := adjacent_block_sound 0 (by decide) rawFrame00Block4234 rawFrame00Block4234_adjacent_checked
theorem rawFrame00Block4234_size_checked : (rawFrame00Block4234.size==256)=true := by decide +kernel
theorem rawFrame00Block4234_boundary_checked : decide (rawFrame00Block4233[rawFrame00Block4233.size-1]!.singletonWord < rawFrame00Block4234[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block4234_checked

theorem rawFrame00Block4235_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block4235=true := by decide +kernel
theorem rawFrame00Block4235_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block4235=true := adjacent_block_sound 0 (by decide) rawFrame00Block4235 rawFrame00Block4235_adjacent_checked
theorem rawFrame00Block4235_size_checked : (rawFrame00Block4235.size==256)=true := by decide +kernel
theorem rawFrame00Block4235_boundary_checked : decide (rawFrame00Block4234[rawFrame00Block4234.size-1]!.singletonWord < rawFrame00Block4235[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block4235_checked

theorem rawFrame00Block4236_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block4236=true := by decide +kernel
theorem rawFrame00Block4236_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block4236=true := adjacent_block_sound 0 (by decide) rawFrame00Block4236 rawFrame00Block4236_adjacent_checked
theorem rawFrame00Block4236_size_checked : (rawFrame00Block4236.size==256)=true := by decide +kernel
theorem rawFrame00Block4236_boundary_checked : decide (rawFrame00Block4235[rawFrame00Block4235.size-1]!.singletonWord < rawFrame00Block4236[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block4236_checked

theorem rawFrame00Block4237_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block4237=true := by decide +kernel
theorem rawFrame00Block4237_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block4237=true := adjacent_block_sound 0 (by decide) rawFrame00Block4237 rawFrame00Block4237_adjacent_checked
theorem rawFrame00Block4237_size_checked : (rawFrame00Block4237.size==256)=true := by decide +kernel
theorem rawFrame00Block4237_boundary_checked : decide (rawFrame00Block4236[rawFrame00Block4236.size-1]!.singletonWord < rawFrame00Block4237[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block4237_checked

theorem rawFrame00Block4238_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block4238=true := by decide +kernel
theorem rawFrame00Block4238_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block4238=true := adjacent_block_sound 0 (by decide) rawFrame00Block4238 rawFrame00Block4238_adjacent_checked
theorem rawFrame00Block4238_size_checked : (rawFrame00Block4238.size==256)=true := by decide +kernel
theorem rawFrame00Block4238_boundary_checked : decide (rawFrame00Block4237[rawFrame00Block4237.size-1]!.singletonWord < rawFrame00Block4238[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block4238_checked

theorem rawFrame00Block4239_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block4239=true := by decide +kernel
theorem rawFrame00Block4239_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block4239=true := adjacent_block_sound 0 (by decide) rawFrame00Block4239 rawFrame00Block4239_adjacent_checked
theorem rawFrame00Block4239_size_checked : (rawFrame00Block4239.size==256)=true := by decide +kernel
theorem rawFrame00Block4239_boundary_checked : decide (rawFrame00Block4238[rawFrame00Block4238.size-1]!.singletonWord < rawFrame00Block4239[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block4239_checked

theorem rawFrame00Block4240_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block4240=true := by decide +kernel
theorem rawFrame00Block4240_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block4240=true := adjacent_block_sound 0 (by decide) rawFrame00Block4240 rawFrame00Block4240_adjacent_checked
theorem rawFrame00Block4240_size_checked : (rawFrame00Block4240.size==256)=true := by decide +kernel
theorem rawFrame00Block4240_boundary_checked : decide (rawFrame00Block4239[rawFrame00Block4239.size-1]!.singletonWord < rawFrame00Block4240[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block4240_checked

theorem rawFrame00Block4241_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block4241=true := by decide +kernel
theorem rawFrame00Block4241_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block4241=true := adjacent_block_sound 0 (by decide) rawFrame00Block4241 rawFrame00Block4241_adjacent_checked
theorem rawFrame00Block4241_size_checked : (rawFrame00Block4241.size==256)=true := by decide +kernel
theorem rawFrame00Block4241_boundary_checked : decide (rawFrame00Block4240[rawFrame00Block4240.size-1]!.singletonWord < rawFrame00Block4241[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block4241_checked

theorem rawFrame00Block4242_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block4242=true := by decide +kernel
theorem rawFrame00Block4242_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block4242=true := adjacent_block_sound 0 (by decide) rawFrame00Block4242 rawFrame00Block4242_adjacent_checked
theorem rawFrame00Block4242_size_checked : (rawFrame00Block4242.size==256)=true := by decide +kernel
theorem rawFrame00Block4242_boundary_checked : decide (rawFrame00Block4241[rawFrame00Block4241.size-1]!.singletonWord < rawFrame00Block4242[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block4242_checked

theorem rawFrame00Block4243_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block4243=true := by decide +kernel
theorem rawFrame00Block4243_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block4243=true := adjacent_block_sound 0 (by decide) rawFrame00Block4243 rawFrame00Block4243_adjacent_checked
theorem rawFrame00Block4243_size_checked : (rawFrame00Block4243.size==256)=true := by decide +kernel
theorem rawFrame00Block4243_boundary_checked : decide (rawFrame00Block4242[rawFrame00Block4242.size-1]!.singletonWord < rawFrame00Block4243[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block4243_checked

theorem rawFrame00Block4244_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block4244=true := by decide +kernel
theorem rawFrame00Block4244_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block4244=true := adjacent_block_sound 0 (by decide) rawFrame00Block4244 rawFrame00Block4244_adjacent_checked
theorem rawFrame00Block4244_size_checked : (rawFrame00Block4244.size==256)=true := by decide +kernel
theorem rawFrame00Block4244_boundary_checked : decide (rawFrame00Block4243[rawFrame00Block4243.size-1]!.singletonWord < rawFrame00Block4244[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block4244_checked

theorem rawFrame00Block4245_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block4245=true := by decide +kernel
theorem rawFrame00Block4245_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block4245=true := adjacent_block_sound 0 (by decide) rawFrame00Block4245 rawFrame00Block4245_adjacent_checked
theorem rawFrame00Block4245_size_checked : (rawFrame00Block4245.size==256)=true := by decide +kernel
theorem rawFrame00Block4245_boundary_checked : decide (rawFrame00Block4244[rawFrame00Block4244.size-1]!.singletonWord < rawFrame00Block4245[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block4245_checked

theorem rawFrame00Block4246_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block4246=true := by decide +kernel
theorem rawFrame00Block4246_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block4246=true := adjacent_block_sound 0 (by decide) rawFrame00Block4246 rawFrame00Block4246_adjacent_checked
theorem rawFrame00Block4246_size_checked : (rawFrame00Block4246.size==256)=true := by decide +kernel
theorem rawFrame00Block4246_boundary_checked : decide (rawFrame00Block4245[rawFrame00Block4245.size-1]!.singletonWord < rawFrame00Block4246[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block4246_checked

theorem rawFrame00Block4247_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block4247=true := by decide +kernel
theorem rawFrame00Block4247_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block4247=true := adjacent_block_sound 0 (by decide) rawFrame00Block4247 rawFrame00Block4247_adjacent_checked
theorem rawFrame00Block4247_size_checked : (rawFrame00Block4247.size==256)=true := by decide +kernel
theorem rawFrame00Block4247_boundary_checked : decide (rawFrame00Block4246[rawFrame00Block4246.size-1]!.singletonWord < rawFrame00Block4247[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block4247_checked

theorem rawFrame00Block4248_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block4248=true := by decide +kernel
theorem rawFrame00Block4248_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block4248=true := adjacent_block_sound 0 (by decide) rawFrame00Block4248 rawFrame00Block4248_adjacent_checked
theorem rawFrame00Block4248_size_checked : (rawFrame00Block4248.size==256)=true := by decide +kernel
theorem rawFrame00Block4248_boundary_checked : decide (rawFrame00Block4247[rawFrame00Block4247.size-1]!.singletonWord < rawFrame00Block4248[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block4248_checked

theorem rawFrame00Block4249_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block4249=true := by decide +kernel
theorem rawFrame00Block4249_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block4249=true := adjacent_block_sound 0 (by decide) rawFrame00Block4249 rawFrame00Block4249_adjacent_checked
theorem rawFrame00Block4249_size_checked : (rawFrame00Block4249.size==256)=true := by decide +kernel
theorem rawFrame00Block4249_boundary_checked : decide (rawFrame00Block4248[rawFrame00Block4248.size-1]!.singletonWord < rawFrame00Block4249[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block4249_checked

theorem rawFrame00Block4250_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block4250=true := by decide +kernel
theorem rawFrame00Block4250_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block4250=true := adjacent_block_sound 0 (by decide) rawFrame00Block4250 rawFrame00Block4250_adjacent_checked
theorem rawFrame00Block4250_size_checked : (rawFrame00Block4250.size==256)=true := by decide +kernel
theorem rawFrame00Block4250_boundary_checked : decide (rawFrame00Block4249[rawFrame00Block4249.size-1]!.singletonWord < rawFrame00Block4250[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block4250_checked

theorem rawFrame00Block4251_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block4251=true := by decide +kernel
theorem rawFrame00Block4251_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block4251=true := adjacent_block_sound 0 (by decide) rawFrame00Block4251 rawFrame00Block4251_adjacent_checked
theorem rawFrame00Block4251_size_checked : (rawFrame00Block4251.size==256)=true := by decide +kernel
theorem rawFrame00Block4251_boundary_checked : decide (rawFrame00Block4250[rawFrame00Block4250.size-1]!.singletonWord < rawFrame00Block4251[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block4251_checked

theorem rawFrame00Block4252_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block4252=true := by decide +kernel
theorem rawFrame00Block4252_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block4252=true := adjacent_block_sound 0 (by decide) rawFrame00Block4252 rawFrame00Block4252_adjacent_checked
theorem rawFrame00Block4252_size_checked : (rawFrame00Block4252.size==256)=true := by decide +kernel
theorem rawFrame00Block4252_boundary_checked : decide (rawFrame00Block4251[rawFrame00Block4251.size-1]!.singletonWord < rawFrame00Block4252[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block4252_checked

theorem rawFrame00Block4253_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block4253=true := by decide +kernel
theorem rawFrame00Block4253_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block4253=true := adjacent_block_sound 0 (by decide) rawFrame00Block4253 rawFrame00Block4253_adjacent_checked
theorem rawFrame00Block4253_size_checked : (rawFrame00Block4253.size==256)=true := by decide +kernel
theorem rawFrame00Block4253_boundary_checked : decide (rawFrame00Block4252[rawFrame00Block4252.size-1]!.singletonWord < rawFrame00Block4253[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block4253_checked

theorem rawFrame00Block4254_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block4254=true := by decide +kernel
theorem rawFrame00Block4254_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block4254=true := adjacent_block_sound 0 (by decide) rawFrame00Block4254 rawFrame00Block4254_adjacent_checked
theorem rawFrame00Block4254_size_checked : (rawFrame00Block4254.size==256)=true := by decide +kernel
theorem rawFrame00Block4254_boundary_checked : decide (rawFrame00Block4253[rawFrame00Block4253.size-1]!.singletonWord < rawFrame00Block4254[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block4254_checked

theorem rawFrame00Block4255_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block4255=true := by decide +kernel
theorem rawFrame00Block4255_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block4255=true := adjacent_block_sound 0 (by decide) rawFrame00Block4255 rawFrame00Block4255_adjacent_checked
theorem rawFrame00Block4255_size_checked : (rawFrame00Block4255.size==256)=true := by decide +kernel
theorem rawFrame00Block4255_boundary_checked : decide (rawFrame00Block4254[rawFrame00Block4254.size-1]!.singletonWord < rawFrame00Block4255[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block4255_checked

end TanukiP62.RawSyndromeCover.CertificateData
