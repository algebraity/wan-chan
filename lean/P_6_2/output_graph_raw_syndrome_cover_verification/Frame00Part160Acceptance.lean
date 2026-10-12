import P_6_2.output_graph_raw_syndrome_cover_verification.Frame00Part160
import P_6_2.output_graph_raw_syndrome_cover_verification.Frames
import P_6_2.output_graph_raw_syndrome_cover_verification.NormalizedTargets
import P_6_2.output_graph_raw_syndrome_cover_verification.Checks
import P_6_2.output_graph_raw_syndrome_cover_verification.AdjacentListEvaluation
import P_6_2.output_graph_raw_syndrome_cover_verification.Frame00Part159
namespace TanukiP62.RawSyndromeCover.CertificateData
open CoordinateSwapEvaluation
set_option maxHeartbeats 0
set_option maxRecDepth 100000

theorem rawFrame00Block5120_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block5120=true := by decide +kernel
theorem rawFrame00Block5120_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block5120=true := adjacent_block_sound 0 (by decide) rawFrame00Block5120 rawFrame00Block5120_adjacent_checked
theorem rawFrame00Block5120_size_checked : (rawFrame00Block5120.size==256)=true := by decide +kernel
theorem rawFrame00Block5120_boundary_checked : decide (rawFrame00Block5119[rawFrame00Block5119.size-1]!.singletonWord < rawFrame00Block5120[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block5120_checked

theorem rawFrame00Block5121_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block5121=true := by decide +kernel
theorem rawFrame00Block5121_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block5121=true := adjacent_block_sound 0 (by decide) rawFrame00Block5121 rawFrame00Block5121_adjacent_checked
theorem rawFrame00Block5121_size_checked : (rawFrame00Block5121.size==256)=true := by decide +kernel
theorem rawFrame00Block5121_boundary_checked : decide (rawFrame00Block5120[rawFrame00Block5120.size-1]!.singletonWord < rawFrame00Block5121[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block5121_checked

theorem rawFrame00Block5122_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block5122=true := by decide +kernel
theorem rawFrame00Block5122_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block5122=true := adjacent_block_sound 0 (by decide) rawFrame00Block5122 rawFrame00Block5122_adjacent_checked
theorem rawFrame00Block5122_size_checked : (rawFrame00Block5122.size==256)=true := by decide +kernel
theorem rawFrame00Block5122_boundary_checked : decide (rawFrame00Block5121[rawFrame00Block5121.size-1]!.singletonWord < rawFrame00Block5122[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block5122_checked

theorem rawFrame00Block5123_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block5123=true := by decide +kernel
theorem rawFrame00Block5123_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block5123=true := adjacent_block_sound 0 (by decide) rawFrame00Block5123 rawFrame00Block5123_adjacent_checked
theorem rawFrame00Block5123_size_checked : (rawFrame00Block5123.size==256)=true := by decide +kernel
theorem rawFrame00Block5123_boundary_checked : decide (rawFrame00Block5122[rawFrame00Block5122.size-1]!.singletonWord < rawFrame00Block5123[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block5123_checked

theorem rawFrame00Block5124_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block5124=true := by decide +kernel
theorem rawFrame00Block5124_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block5124=true := adjacent_block_sound 0 (by decide) rawFrame00Block5124 rawFrame00Block5124_adjacent_checked
theorem rawFrame00Block5124_size_checked : (rawFrame00Block5124.size==256)=true := by decide +kernel
theorem rawFrame00Block5124_boundary_checked : decide (rawFrame00Block5123[rawFrame00Block5123.size-1]!.singletonWord < rawFrame00Block5124[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block5124_checked

theorem rawFrame00Block5125_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block5125=true := by decide +kernel
theorem rawFrame00Block5125_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block5125=true := adjacent_block_sound 0 (by decide) rawFrame00Block5125 rawFrame00Block5125_adjacent_checked
theorem rawFrame00Block5125_size_checked : (rawFrame00Block5125.size==256)=true := by decide +kernel
theorem rawFrame00Block5125_boundary_checked : decide (rawFrame00Block5124[rawFrame00Block5124.size-1]!.singletonWord < rawFrame00Block5125[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block5125_checked

theorem rawFrame00Block5126_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block5126=true := by decide +kernel
theorem rawFrame00Block5126_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block5126=true := adjacent_block_sound 0 (by decide) rawFrame00Block5126 rawFrame00Block5126_adjacent_checked
theorem rawFrame00Block5126_size_checked : (rawFrame00Block5126.size==256)=true := by decide +kernel
theorem rawFrame00Block5126_boundary_checked : decide (rawFrame00Block5125[rawFrame00Block5125.size-1]!.singletonWord < rawFrame00Block5126[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block5126_checked

theorem rawFrame00Block5127_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block5127=true := by decide +kernel
theorem rawFrame00Block5127_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block5127=true := adjacent_block_sound 0 (by decide) rawFrame00Block5127 rawFrame00Block5127_adjacent_checked
theorem rawFrame00Block5127_size_checked : (rawFrame00Block5127.size==256)=true := by decide +kernel
theorem rawFrame00Block5127_boundary_checked : decide (rawFrame00Block5126[rawFrame00Block5126.size-1]!.singletonWord < rawFrame00Block5127[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block5127_checked

theorem rawFrame00Block5128_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block5128=true := by decide +kernel
theorem rawFrame00Block5128_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block5128=true := adjacent_block_sound 0 (by decide) rawFrame00Block5128 rawFrame00Block5128_adjacent_checked
theorem rawFrame00Block5128_size_checked : (rawFrame00Block5128.size==256)=true := by decide +kernel
theorem rawFrame00Block5128_boundary_checked : decide (rawFrame00Block5127[rawFrame00Block5127.size-1]!.singletonWord < rawFrame00Block5128[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block5128_checked

theorem rawFrame00Block5129_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block5129=true := by decide +kernel
theorem rawFrame00Block5129_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block5129=true := adjacent_block_sound 0 (by decide) rawFrame00Block5129 rawFrame00Block5129_adjacent_checked
theorem rawFrame00Block5129_size_checked : (rawFrame00Block5129.size==256)=true := by decide +kernel
theorem rawFrame00Block5129_boundary_checked : decide (rawFrame00Block5128[rawFrame00Block5128.size-1]!.singletonWord < rawFrame00Block5129[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block5129_checked

theorem rawFrame00Block5130_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block5130=true := by decide +kernel
theorem rawFrame00Block5130_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block5130=true := adjacent_block_sound 0 (by decide) rawFrame00Block5130 rawFrame00Block5130_adjacent_checked
theorem rawFrame00Block5130_size_checked : (rawFrame00Block5130.size==256)=true := by decide +kernel
theorem rawFrame00Block5130_boundary_checked : decide (rawFrame00Block5129[rawFrame00Block5129.size-1]!.singletonWord < rawFrame00Block5130[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block5130_checked

theorem rawFrame00Block5131_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block5131=true := by decide +kernel
theorem rawFrame00Block5131_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block5131=true := adjacent_block_sound 0 (by decide) rawFrame00Block5131 rawFrame00Block5131_adjacent_checked
theorem rawFrame00Block5131_size_checked : (rawFrame00Block5131.size==256)=true := by decide +kernel
theorem rawFrame00Block5131_boundary_checked : decide (rawFrame00Block5130[rawFrame00Block5130.size-1]!.singletonWord < rawFrame00Block5131[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block5131_checked

theorem rawFrame00Block5132_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block5132=true := by decide +kernel
theorem rawFrame00Block5132_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block5132=true := adjacent_block_sound 0 (by decide) rawFrame00Block5132 rawFrame00Block5132_adjacent_checked
theorem rawFrame00Block5132_size_checked : (rawFrame00Block5132.size==256)=true := by decide +kernel
theorem rawFrame00Block5132_boundary_checked : decide (rawFrame00Block5131[rawFrame00Block5131.size-1]!.singletonWord < rawFrame00Block5132[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block5132_checked

theorem rawFrame00Block5133_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block5133=true := by decide +kernel
theorem rawFrame00Block5133_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block5133=true := adjacent_block_sound 0 (by decide) rawFrame00Block5133 rawFrame00Block5133_adjacent_checked
theorem rawFrame00Block5133_size_checked : (rawFrame00Block5133.size==256)=true := by decide +kernel
theorem rawFrame00Block5133_boundary_checked : decide (rawFrame00Block5132[rawFrame00Block5132.size-1]!.singletonWord < rawFrame00Block5133[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block5133_checked

theorem rawFrame00Block5134_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block5134=true := by decide +kernel
theorem rawFrame00Block5134_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block5134=true := adjacent_block_sound 0 (by decide) rawFrame00Block5134 rawFrame00Block5134_adjacent_checked
theorem rawFrame00Block5134_size_checked : (rawFrame00Block5134.size==256)=true := by decide +kernel
theorem rawFrame00Block5134_boundary_checked : decide (rawFrame00Block5133[rawFrame00Block5133.size-1]!.singletonWord < rawFrame00Block5134[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block5134_checked

theorem rawFrame00Block5135_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block5135=true := by decide +kernel
theorem rawFrame00Block5135_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block5135=true := adjacent_block_sound 0 (by decide) rawFrame00Block5135 rawFrame00Block5135_adjacent_checked
theorem rawFrame00Block5135_size_checked : (rawFrame00Block5135.size==256)=true := by decide +kernel
theorem rawFrame00Block5135_boundary_checked : decide (rawFrame00Block5134[rawFrame00Block5134.size-1]!.singletonWord < rawFrame00Block5135[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block5135_checked

theorem rawFrame00Block5136_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block5136=true := by decide +kernel
theorem rawFrame00Block5136_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block5136=true := adjacent_block_sound 0 (by decide) rawFrame00Block5136 rawFrame00Block5136_adjacent_checked
theorem rawFrame00Block5136_size_checked : (rawFrame00Block5136.size==256)=true := by decide +kernel
theorem rawFrame00Block5136_boundary_checked : decide (rawFrame00Block5135[rawFrame00Block5135.size-1]!.singletonWord < rawFrame00Block5136[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block5136_checked

theorem rawFrame00Block5137_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block5137=true := by decide +kernel
theorem rawFrame00Block5137_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block5137=true := adjacent_block_sound 0 (by decide) rawFrame00Block5137 rawFrame00Block5137_adjacent_checked
theorem rawFrame00Block5137_size_checked : (rawFrame00Block5137.size==256)=true := by decide +kernel
theorem rawFrame00Block5137_boundary_checked : decide (rawFrame00Block5136[rawFrame00Block5136.size-1]!.singletonWord < rawFrame00Block5137[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block5137_checked

theorem rawFrame00Block5138_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block5138=true := by decide +kernel
theorem rawFrame00Block5138_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block5138=true := adjacent_block_sound 0 (by decide) rawFrame00Block5138 rawFrame00Block5138_adjacent_checked
theorem rawFrame00Block5138_size_checked : (rawFrame00Block5138.size==256)=true := by decide +kernel
theorem rawFrame00Block5138_boundary_checked : decide (rawFrame00Block5137[rawFrame00Block5137.size-1]!.singletonWord < rawFrame00Block5138[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block5138_checked

theorem rawFrame00Block5139_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block5139=true := by decide +kernel
theorem rawFrame00Block5139_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block5139=true := adjacent_block_sound 0 (by decide) rawFrame00Block5139 rawFrame00Block5139_adjacent_checked
theorem rawFrame00Block5139_size_checked : (rawFrame00Block5139.size==256)=true := by decide +kernel
theorem rawFrame00Block5139_boundary_checked : decide (rawFrame00Block5138[rawFrame00Block5138.size-1]!.singletonWord < rawFrame00Block5139[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block5139_checked

theorem rawFrame00Block5140_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block5140=true := by decide +kernel
theorem rawFrame00Block5140_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block5140=true := adjacent_block_sound 0 (by decide) rawFrame00Block5140 rawFrame00Block5140_adjacent_checked
theorem rawFrame00Block5140_size_checked : (rawFrame00Block5140.size==256)=true := by decide +kernel
theorem rawFrame00Block5140_boundary_checked : decide (rawFrame00Block5139[rawFrame00Block5139.size-1]!.singletonWord < rawFrame00Block5140[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block5140_checked

theorem rawFrame00Block5141_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block5141=true := by decide +kernel
theorem rawFrame00Block5141_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block5141=true := adjacent_block_sound 0 (by decide) rawFrame00Block5141 rawFrame00Block5141_adjacent_checked
theorem rawFrame00Block5141_size_checked : (rawFrame00Block5141.size==256)=true := by decide +kernel
theorem rawFrame00Block5141_boundary_checked : decide (rawFrame00Block5140[rawFrame00Block5140.size-1]!.singletonWord < rawFrame00Block5141[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block5141_checked

theorem rawFrame00Block5142_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block5142=true := by decide +kernel
theorem rawFrame00Block5142_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block5142=true := adjacent_block_sound 0 (by decide) rawFrame00Block5142 rawFrame00Block5142_adjacent_checked
theorem rawFrame00Block5142_size_checked : (rawFrame00Block5142.size==256)=true := by decide +kernel
theorem rawFrame00Block5142_boundary_checked : decide (rawFrame00Block5141[rawFrame00Block5141.size-1]!.singletonWord < rawFrame00Block5142[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block5142_checked

theorem rawFrame00Block5143_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block5143=true := by decide +kernel
theorem rawFrame00Block5143_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block5143=true := adjacent_block_sound 0 (by decide) rawFrame00Block5143 rawFrame00Block5143_adjacent_checked
theorem rawFrame00Block5143_size_checked : (rawFrame00Block5143.size==256)=true := by decide +kernel
theorem rawFrame00Block5143_boundary_checked : decide (rawFrame00Block5142[rawFrame00Block5142.size-1]!.singletonWord < rawFrame00Block5143[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block5143_checked

theorem rawFrame00Block5144_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block5144=true := by decide +kernel
theorem rawFrame00Block5144_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block5144=true := adjacent_block_sound 0 (by decide) rawFrame00Block5144 rawFrame00Block5144_adjacent_checked
theorem rawFrame00Block5144_size_checked : (rawFrame00Block5144.size==256)=true := by decide +kernel
theorem rawFrame00Block5144_boundary_checked : decide (rawFrame00Block5143[rawFrame00Block5143.size-1]!.singletonWord < rawFrame00Block5144[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block5144_checked

theorem rawFrame00Block5145_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block5145=true := by decide +kernel
theorem rawFrame00Block5145_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block5145=true := adjacent_block_sound 0 (by decide) rawFrame00Block5145 rawFrame00Block5145_adjacent_checked
theorem rawFrame00Block5145_size_checked : (rawFrame00Block5145.size==256)=true := by decide +kernel
theorem rawFrame00Block5145_boundary_checked : decide (rawFrame00Block5144[rawFrame00Block5144.size-1]!.singletonWord < rawFrame00Block5145[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block5145_checked

theorem rawFrame00Block5146_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block5146=true := by decide +kernel
theorem rawFrame00Block5146_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block5146=true := adjacent_block_sound 0 (by decide) rawFrame00Block5146 rawFrame00Block5146_adjacent_checked
theorem rawFrame00Block5146_size_checked : (rawFrame00Block5146.size==256)=true := by decide +kernel
theorem rawFrame00Block5146_boundary_checked : decide (rawFrame00Block5145[rawFrame00Block5145.size-1]!.singletonWord < rawFrame00Block5146[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block5146_checked

theorem rawFrame00Block5147_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block5147=true := by decide +kernel
theorem rawFrame00Block5147_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block5147=true := adjacent_block_sound 0 (by decide) rawFrame00Block5147 rawFrame00Block5147_adjacent_checked
theorem rawFrame00Block5147_size_checked : (rawFrame00Block5147.size==256)=true := by decide +kernel
theorem rawFrame00Block5147_boundary_checked : decide (rawFrame00Block5146[rawFrame00Block5146.size-1]!.singletonWord < rawFrame00Block5147[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block5147_checked

theorem rawFrame00Block5148_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block5148=true := by decide +kernel
theorem rawFrame00Block5148_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block5148=true := adjacent_block_sound 0 (by decide) rawFrame00Block5148 rawFrame00Block5148_adjacent_checked
theorem rawFrame00Block5148_size_checked : (rawFrame00Block5148.size==256)=true := by decide +kernel
theorem rawFrame00Block5148_boundary_checked : decide (rawFrame00Block5147[rawFrame00Block5147.size-1]!.singletonWord < rawFrame00Block5148[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block5148_checked

theorem rawFrame00Block5149_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block5149=true := by decide +kernel
theorem rawFrame00Block5149_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block5149=true := adjacent_block_sound 0 (by decide) rawFrame00Block5149 rawFrame00Block5149_adjacent_checked
theorem rawFrame00Block5149_size_checked : (rawFrame00Block5149.size==256)=true := by decide +kernel
theorem rawFrame00Block5149_boundary_checked : decide (rawFrame00Block5148[rawFrame00Block5148.size-1]!.singletonWord < rawFrame00Block5149[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block5149_checked

theorem rawFrame00Block5150_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block5150=true := by decide +kernel
theorem rawFrame00Block5150_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block5150=true := adjacent_block_sound 0 (by decide) rawFrame00Block5150 rawFrame00Block5150_adjacent_checked
theorem rawFrame00Block5150_size_checked : (rawFrame00Block5150.size==256)=true := by decide +kernel
theorem rawFrame00Block5150_boundary_checked : decide (rawFrame00Block5149[rawFrame00Block5149.size-1]!.singletonWord < rawFrame00Block5150[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block5150_checked

theorem rawFrame00Block5151_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block5151=true := by decide +kernel
theorem rawFrame00Block5151_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block5151=true := adjacent_block_sound 0 (by decide) rawFrame00Block5151 rawFrame00Block5151_adjacent_checked
theorem rawFrame00Block5151_size_checked : (rawFrame00Block5151.size==256)=true := by decide +kernel
theorem rawFrame00Block5151_boundary_checked : decide (rawFrame00Block5150[rawFrame00Block5150.size-1]!.singletonWord < rawFrame00Block5151[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block5151_checked

end TanukiP62.RawSyndromeCover.CertificateData
