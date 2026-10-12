import P_6_2.output_graph_raw_syndrome_cover_verification.Frame00Part190
import P_6_2.output_graph_raw_syndrome_cover_verification.Frames
import P_6_2.output_graph_raw_syndrome_cover_verification.NormalizedTargets
import P_6_2.output_graph_raw_syndrome_cover_verification.Checks
import P_6_2.output_graph_raw_syndrome_cover_verification.AdjacentListEvaluation
import P_6_2.output_graph_raw_syndrome_cover_verification.Frame00Part189
namespace TanukiP62.RawSyndromeCover.CertificateData
open CoordinateSwapEvaluation
set_option maxHeartbeats 0
set_option maxRecDepth 100000

theorem rawFrame00Block6080_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block6080=true := by decide +kernel
theorem rawFrame00Block6080_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block6080=true := adjacent_block_sound 0 (by decide) rawFrame00Block6080 rawFrame00Block6080_adjacent_checked
theorem rawFrame00Block6080_size_checked : (rawFrame00Block6080.size==256)=true := by decide +kernel
theorem rawFrame00Block6080_boundary_checked : decide (rawFrame00Block6079[rawFrame00Block6079.size-1]!.singletonWord < rawFrame00Block6080[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block6080_checked

theorem rawFrame00Block6081_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block6081=true := by decide +kernel
theorem rawFrame00Block6081_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block6081=true := adjacent_block_sound 0 (by decide) rawFrame00Block6081 rawFrame00Block6081_adjacent_checked
theorem rawFrame00Block6081_size_checked : (rawFrame00Block6081.size==256)=true := by decide +kernel
theorem rawFrame00Block6081_boundary_checked : decide (rawFrame00Block6080[rawFrame00Block6080.size-1]!.singletonWord < rawFrame00Block6081[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block6081_checked

theorem rawFrame00Block6082_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block6082=true := by decide +kernel
theorem rawFrame00Block6082_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block6082=true := adjacent_block_sound 0 (by decide) rawFrame00Block6082 rawFrame00Block6082_adjacent_checked
theorem rawFrame00Block6082_size_checked : (rawFrame00Block6082.size==256)=true := by decide +kernel
theorem rawFrame00Block6082_boundary_checked : decide (rawFrame00Block6081[rawFrame00Block6081.size-1]!.singletonWord < rawFrame00Block6082[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block6082_checked

theorem rawFrame00Block6083_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block6083=true := by decide +kernel
theorem rawFrame00Block6083_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block6083=true := adjacent_block_sound 0 (by decide) rawFrame00Block6083 rawFrame00Block6083_adjacent_checked
theorem rawFrame00Block6083_size_checked : (rawFrame00Block6083.size==256)=true := by decide +kernel
theorem rawFrame00Block6083_boundary_checked : decide (rawFrame00Block6082[rawFrame00Block6082.size-1]!.singletonWord < rawFrame00Block6083[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block6083_checked

theorem rawFrame00Block6084_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block6084=true := by decide +kernel
theorem rawFrame00Block6084_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block6084=true := adjacent_block_sound 0 (by decide) rawFrame00Block6084 rawFrame00Block6084_adjacent_checked
theorem rawFrame00Block6084_size_checked : (rawFrame00Block6084.size==256)=true := by decide +kernel
theorem rawFrame00Block6084_boundary_checked : decide (rawFrame00Block6083[rawFrame00Block6083.size-1]!.singletonWord < rawFrame00Block6084[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block6084_checked

theorem rawFrame00Block6085_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block6085=true := by decide +kernel
theorem rawFrame00Block6085_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block6085=true := adjacent_block_sound 0 (by decide) rawFrame00Block6085 rawFrame00Block6085_adjacent_checked
theorem rawFrame00Block6085_size_checked : (rawFrame00Block6085.size==256)=true := by decide +kernel
theorem rawFrame00Block6085_boundary_checked : decide (rawFrame00Block6084[rawFrame00Block6084.size-1]!.singletonWord < rawFrame00Block6085[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block6085_checked

theorem rawFrame00Block6086_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block6086=true := by decide +kernel
theorem rawFrame00Block6086_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block6086=true := adjacent_block_sound 0 (by decide) rawFrame00Block6086 rawFrame00Block6086_adjacent_checked
theorem rawFrame00Block6086_size_checked : (rawFrame00Block6086.size==256)=true := by decide +kernel
theorem rawFrame00Block6086_boundary_checked : decide (rawFrame00Block6085[rawFrame00Block6085.size-1]!.singletonWord < rawFrame00Block6086[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block6086_checked

theorem rawFrame00Block6087_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block6087=true := by decide +kernel
theorem rawFrame00Block6087_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block6087=true := adjacent_block_sound 0 (by decide) rawFrame00Block6087 rawFrame00Block6087_adjacent_checked
theorem rawFrame00Block6087_size_checked : (rawFrame00Block6087.size==256)=true := by decide +kernel
theorem rawFrame00Block6087_boundary_checked : decide (rawFrame00Block6086[rawFrame00Block6086.size-1]!.singletonWord < rawFrame00Block6087[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block6087_checked

theorem rawFrame00Block6088_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block6088=true := by decide +kernel
theorem rawFrame00Block6088_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block6088=true := adjacent_block_sound 0 (by decide) rawFrame00Block6088 rawFrame00Block6088_adjacent_checked
theorem rawFrame00Block6088_size_checked : (rawFrame00Block6088.size==256)=true := by decide +kernel
theorem rawFrame00Block6088_boundary_checked : decide (rawFrame00Block6087[rawFrame00Block6087.size-1]!.singletonWord < rawFrame00Block6088[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block6088_checked

theorem rawFrame00Block6089_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block6089=true := by decide +kernel
theorem rawFrame00Block6089_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block6089=true := adjacent_block_sound 0 (by decide) rawFrame00Block6089 rawFrame00Block6089_adjacent_checked
theorem rawFrame00Block6089_size_checked : (rawFrame00Block6089.size==256)=true := by decide +kernel
theorem rawFrame00Block6089_boundary_checked : decide (rawFrame00Block6088[rawFrame00Block6088.size-1]!.singletonWord < rawFrame00Block6089[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block6089_checked

theorem rawFrame00Block6090_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block6090=true := by decide +kernel
theorem rawFrame00Block6090_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block6090=true := adjacent_block_sound 0 (by decide) rawFrame00Block6090 rawFrame00Block6090_adjacent_checked
theorem rawFrame00Block6090_size_checked : (rawFrame00Block6090.size==256)=true := by decide +kernel
theorem rawFrame00Block6090_boundary_checked : decide (rawFrame00Block6089[rawFrame00Block6089.size-1]!.singletonWord < rawFrame00Block6090[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block6090_checked

theorem rawFrame00Block6091_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block6091=true := by decide +kernel
theorem rawFrame00Block6091_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block6091=true := adjacent_block_sound 0 (by decide) rawFrame00Block6091 rawFrame00Block6091_adjacent_checked
theorem rawFrame00Block6091_size_checked : (rawFrame00Block6091.size==256)=true := by decide +kernel
theorem rawFrame00Block6091_boundary_checked : decide (rawFrame00Block6090[rawFrame00Block6090.size-1]!.singletonWord < rawFrame00Block6091[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block6091_checked

theorem rawFrame00Block6092_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block6092=true := by decide +kernel
theorem rawFrame00Block6092_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block6092=true := adjacent_block_sound 0 (by decide) rawFrame00Block6092 rawFrame00Block6092_adjacent_checked
theorem rawFrame00Block6092_size_checked : (rawFrame00Block6092.size==256)=true := by decide +kernel
theorem rawFrame00Block6092_boundary_checked : decide (rawFrame00Block6091[rawFrame00Block6091.size-1]!.singletonWord < rawFrame00Block6092[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block6092_checked

theorem rawFrame00Block6093_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block6093=true := by decide +kernel
theorem rawFrame00Block6093_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block6093=true := adjacent_block_sound 0 (by decide) rawFrame00Block6093 rawFrame00Block6093_adjacent_checked
theorem rawFrame00Block6093_size_checked : (rawFrame00Block6093.size==256)=true := by decide +kernel
theorem rawFrame00Block6093_boundary_checked : decide (rawFrame00Block6092[rawFrame00Block6092.size-1]!.singletonWord < rawFrame00Block6093[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block6093_checked

theorem rawFrame00Block6094_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block6094=true := by decide +kernel
theorem rawFrame00Block6094_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block6094=true := adjacent_block_sound 0 (by decide) rawFrame00Block6094 rawFrame00Block6094_adjacent_checked
theorem rawFrame00Block6094_size_checked : (rawFrame00Block6094.size==256)=true := by decide +kernel
theorem rawFrame00Block6094_boundary_checked : decide (rawFrame00Block6093[rawFrame00Block6093.size-1]!.singletonWord < rawFrame00Block6094[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block6094_checked

theorem rawFrame00Block6095_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block6095=true := by decide +kernel
theorem rawFrame00Block6095_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block6095=true := adjacent_block_sound 0 (by decide) rawFrame00Block6095 rawFrame00Block6095_adjacent_checked
theorem rawFrame00Block6095_size_checked : (rawFrame00Block6095.size==256)=true := by decide +kernel
theorem rawFrame00Block6095_boundary_checked : decide (rawFrame00Block6094[rawFrame00Block6094.size-1]!.singletonWord < rawFrame00Block6095[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block6095_checked

theorem rawFrame00Block6096_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block6096=true := by decide +kernel
theorem rawFrame00Block6096_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block6096=true := adjacent_block_sound 0 (by decide) rawFrame00Block6096 rawFrame00Block6096_adjacent_checked
theorem rawFrame00Block6096_size_checked : (rawFrame00Block6096.size==256)=true := by decide +kernel
theorem rawFrame00Block6096_boundary_checked : decide (rawFrame00Block6095[rawFrame00Block6095.size-1]!.singletonWord < rawFrame00Block6096[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block6096_checked

theorem rawFrame00Block6097_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block6097=true := by decide +kernel
theorem rawFrame00Block6097_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block6097=true := adjacent_block_sound 0 (by decide) rawFrame00Block6097 rawFrame00Block6097_adjacent_checked
theorem rawFrame00Block6097_size_checked : (rawFrame00Block6097.size==256)=true := by decide +kernel
theorem rawFrame00Block6097_boundary_checked : decide (rawFrame00Block6096[rawFrame00Block6096.size-1]!.singletonWord < rawFrame00Block6097[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block6097_checked

theorem rawFrame00Block6098_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block6098=true := by decide +kernel
theorem rawFrame00Block6098_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block6098=true := adjacent_block_sound 0 (by decide) rawFrame00Block6098 rawFrame00Block6098_adjacent_checked
theorem rawFrame00Block6098_size_checked : (rawFrame00Block6098.size==256)=true := by decide +kernel
theorem rawFrame00Block6098_boundary_checked : decide (rawFrame00Block6097[rawFrame00Block6097.size-1]!.singletonWord < rawFrame00Block6098[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block6098_checked

theorem rawFrame00Block6099_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block6099=true := by decide +kernel
theorem rawFrame00Block6099_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block6099=true := adjacent_block_sound 0 (by decide) rawFrame00Block6099 rawFrame00Block6099_adjacent_checked
theorem rawFrame00Block6099_size_checked : (rawFrame00Block6099.size==256)=true := by decide +kernel
theorem rawFrame00Block6099_boundary_checked : decide (rawFrame00Block6098[rawFrame00Block6098.size-1]!.singletonWord < rawFrame00Block6099[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block6099_checked

theorem rawFrame00Block6100_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block6100=true := by decide +kernel
theorem rawFrame00Block6100_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block6100=true := adjacent_block_sound 0 (by decide) rawFrame00Block6100 rawFrame00Block6100_adjacent_checked
theorem rawFrame00Block6100_size_checked : (rawFrame00Block6100.size==256)=true := by decide +kernel
theorem rawFrame00Block6100_boundary_checked : decide (rawFrame00Block6099[rawFrame00Block6099.size-1]!.singletonWord < rawFrame00Block6100[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block6100_checked

theorem rawFrame00Block6101_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block6101=true := by decide +kernel
theorem rawFrame00Block6101_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block6101=true := adjacent_block_sound 0 (by decide) rawFrame00Block6101 rawFrame00Block6101_adjacent_checked
theorem rawFrame00Block6101_size_checked : (rawFrame00Block6101.size==256)=true := by decide +kernel
theorem rawFrame00Block6101_boundary_checked : decide (rawFrame00Block6100[rawFrame00Block6100.size-1]!.singletonWord < rawFrame00Block6101[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block6101_checked

theorem rawFrame00Block6102_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block6102=true := by decide +kernel
theorem rawFrame00Block6102_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block6102=true := adjacent_block_sound 0 (by decide) rawFrame00Block6102 rawFrame00Block6102_adjacent_checked
theorem rawFrame00Block6102_size_checked : (rawFrame00Block6102.size==163)=true := by decide +kernel
theorem rawFrame00Block6102_boundary_checked : decide (rawFrame00Block6101[rawFrame00Block6101.size-1]!.singletonWord < rawFrame00Block6102[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block6102_checked

end TanukiP62.RawSyndromeCover.CertificateData
