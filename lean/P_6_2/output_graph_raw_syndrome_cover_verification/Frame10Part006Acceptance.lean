import P_6_2.output_graph_raw_syndrome_cover_verification.Frame10Part006
import P_6_2.output_graph_raw_syndrome_cover_verification.Frames
import P_6_2.output_graph_raw_syndrome_cover_verification.NormalizedTargets
import P_6_2.output_graph_raw_syndrome_cover_verification.Checks
import P_6_2.output_graph_raw_syndrome_cover_verification.AdjacentListEvaluation
import P_6_2.output_graph_raw_syndrome_cover_verification.Frame10Part005
namespace TanukiP62.RawSyndromeCover.CertificateData
open CoordinateSwapEvaluation
set_option maxHeartbeats 0
set_option maxRecDepth 100000

theorem rawFrame10Block0192_adjacent_checked : adjacentBlockCheck (getRawFrame 10) targetLengths[10]! (getNormalizedTarget 10) (familyProgram 10) rawFrame10Block0192=true := by decide +kernel
theorem rawFrame10Block0192_checked : blockCheck (getRawFrame 10) targetLengths[10]! (getNormalizedTarget 10) rawFrame10Block0192=true := adjacent_block_sound 10 (by decide) rawFrame10Block0192 rawFrame10Block0192_adjacent_checked
theorem rawFrame10Block0192_size_checked : (rawFrame10Block0192.size==256)=true := by decide +kernel
theorem rawFrame10Block0192_boundary_checked : decide (rawFrame10Block0191[rawFrame10Block0191.size-1]!.singletonWord < rawFrame10Block0192[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame10Block0192_checked

theorem rawFrame10Block0193_adjacent_checked : adjacentBlockCheck (getRawFrame 10) targetLengths[10]! (getNormalizedTarget 10) (familyProgram 10) rawFrame10Block0193=true := by decide +kernel
theorem rawFrame10Block0193_checked : blockCheck (getRawFrame 10) targetLengths[10]! (getNormalizedTarget 10) rawFrame10Block0193=true := adjacent_block_sound 10 (by decide) rawFrame10Block0193 rawFrame10Block0193_adjacent_checked
theorem rawFrame10Block0193_size_checked : (rawFrame10Block0193.size==256)=true := by decide +kernel
theorem rawFrame10Block0193_boundary_checked : decide (rawFrame10Block0192[rawFrame10Block0192.size-1]!.singletonWord < rawFrame10Block0193[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame10Block0193_checked

theorem rawFrame10Block0194_adjacent_checked : adjacentBlockCheck (getRawFrame 10) targetLengths[10]! (getNormalizedTarget 10) (familyProgram 10) rawFrame10Block0194=true := by decide +kernel
theorem rawFrame10Block0194_checked : blockCheck (getRawFrame 10) targetLengths[10]! (getNormalizedTarget 10) rawFrame10Block0194=true := adjacent_block_sound 10 (by decide) rawFrame10Block0194 rawFrame10Block0194_adjacent_checked
theorem rawFrame10Block0194_size_checked : (rawFrame10Block0194.size==256)=true := by decide +kernel
theorem rawFrame10Block0194_boundary_checked : decide (rawFrame10Block0193[rawFrame10Block0193.size-1]!.singletonWord < rawFrame10Block0194[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame10Block0194_checked

theorem rawFrame10Block0195_adjacent_checked : adjacentBlockCheck (getRawFrame 10) targetLengths[10]! (getNormalizedTarget 10) (familyProgram 10) rawFrame10Block0195=true := by decide +kernel
theorem rawFrame10Block0195_checked : blockCheck (getRawFrame 10) targetLengths[10]! (getNormalizedTarget 10) rawFrame10Block0195=true := adjacent_block_sound 10 (by decide) rawFrame10Block0195 rawFrame10Block0195_adjacent_checked
theorem rawFrame10Block0195_size_checked : (rawFrame10Block0195.size==256)=true := by decide +kernel
theorem rawFrame10Block0195_boundary_checked : decide (rawFrame10Block0194[rawFrame10Block0194.size-1]!.singletonWord < rawFrame10Block0195[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame10Block0195_checked

theorem rawFrame10Block0196_adjacent_checked : adjacentBlockCheck (getRawFrame 10) targetLengths[10]! (getNormalizedTarget 10) (familyProgram 10) rawFrame10Block0196=true := by decide +kernel
theorem rawFrame10Block0196_checked : blockCheck (getRawFrame 10) targetLengths[10]! (getNormalizedTarget 10) rawFrame10Block0196=true := adjacent_block_sound 10 (by decide) rawFrame10Block0196 rawFrame10Block0196_adjacent_checked
theorem rawFrame10Block0196_size_checked : (rawFrame10Block0196.size==256)=true := by decide +kernel
theorem rawFrame10Block0196_boundary_checked : decide (rawFrame10Block0195[rawFrame10Block0195.size-1]!.singletonWord < rawFrame10Block0196[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame10Block0196_checked

theorem rawFrame10Block0197_adjacent_checked : adjacentBlockCheck (getRawFrame 10) targetLengths[10]! (getNormalizedTarget 10) (familyProgram 10) rawFrame10Block0197=true := by decide +kernel
theorem rawFrame10Block0197_checked : blockCheck (getRawFrame 10) targetLengths[10]! (getNormalizedTarget 10) rawFrame10Block0197=true := adjacent_block_sound 10 (by decide) rawFrame10Block0197 rawFrame10Block0197_adjacent_checked
theorem rawFrame10Block0197_size_checked : (rawFrame10Block0197.size==256)=true := by decide +kernel
theorem rawFrame10Block0197_boundary_checked : decide (rawFrame10Block0196[rawFrame10Block0196.size-1]!.singletonWord < rawFrame10Block0197[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame10Block0197_checked

theorem rawFrame10Block0198_adjacent_checked : adjacentBlockCheck (getRawFrame 10) targetLengths[10]! (getNormalizedTarget 10) (familyProgram 10) rawFrame10Block0198=true := by decide +kernel
theorem rawFrame10Block0198_checked : blockCheck (getRawFrame 10) targetLengths[10]! (getNormalizedTarget 10) rawFrame10Block0198=true := adjacent_block_sound 10 (by decide) rawFrame10Block0198 rawFrame10Block0198_adjacent_checked
theorem rawFrame10Block0198_size_checked : (rawFrame10Block0198.size==256)=true := by decide +kernel
theorem rawFrame10Block0198_boundary_checked : decide (rawFrame10Block0197[rawFrame10Block0197.size-1]!.singletonWord < rawFrame10Block0198[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame10Block0198_checked

theorem rawFrame10Block0199_adjacent_checked : adjacentBlockCheck (getRawFrame 10) targetLengths[10]! (getNormalizedTarget 10) (familyProgram 10) rawFrame10Block0199=true := by decide +kernel
theorem rawFrame10Block0199_checked : blockCheck (getRawFrame 10) targetLengths[10]! (getNormalizedTarget 10) rawFrame10Block0199=true := adjacent_block_sound 10 (by decide) rawFrame10Block0199 rawFrame10Block0199_adjacent_checked
theorem rawFrame10Block0199_size_checked : (rawFrame10Block0199.size==256)=true := by decide +kernel
theorem rawFrame10Block0199_boundary_checked : decide (rawFrame10Block0198[rawFrame10Block0198.size-1]!.singletonWord < rawFrame10Block0199[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame10Block0199_checked

theorem rawFrame10Block0200_adjacent_checked : adjacentBlockCheck (getRawFrame 10) targetLengths[10]! (getNormalizedTarget 10) (familyProgram 10) rawFrame10Block0200=true := by decide +kernel
theorem rawFrame10Block0200_checked : blockCheck (getRawFrame 10) targetLengths[10]! (getNormalizedTarget 10) rawFrame10Block0200=true := adjacent_block_sound 10 (by decide) rawFrame10Block0200 rawFrame10Block0200_adjacent_checked
theorem rawFrame10Block0200_size_checked : (rawFrame10Block0200.size==256)=true := by decide +kernel
theorem rawFrame10Block0200_boundary_checked : decide (rawFrame10Block0199[rawFrame10Block0199.size-1]!.singletonWord < rawFrame10Block0200[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame10Block0200_checked

theorem rawFrame10Block0201_adjacent_checked : adjacentBlockCheck (getRawFrame 10) targetLengths[10]! (getNormalizedTarget 10) (familyProgram 10) rawFrame10Block0201=true := by decide +kernel
theorem rawFrame10Block0201_checked : blockCheck (getRawFrame 10) targetLengths[10]! (getNormalizedTarget 10) rawFrame10Block0201=true := adjacent_block_sound 10 (by decide) rawFrame10Block0201 rawFrame10Block0201_adjacent_checked
theorem rawFrame10Block0201_size_checked : (rawFrame10Block0201.size==256)=true := by decide +kernel
theorem rawFrame10Block0201_boundary_checked : decide (rawFrame10Block0200[rawFrame10Block0200.size-1]!.singletonWord < rawFrame10Block0201[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame10Block0201_checked

theorem rawFrame10Block0202_adjacent_checked : adjacentBlockCheck (getRawFrame 10) targetLengths[10]! (getNormalizedTarget 10) (familyProgram 10) rawFrame10Block0202=true := by decide +kernel
theorem rawFrame10Block0202_checked : blockCheck (getRawFrame 10) targetLengths[10]! (getNormalizedTarget 10) rawFrame10Block0202=true := adjacent_block_sound 10 (by decide) rawFrame10Block0202 rawFrame10Block0202_adjacent_checked
theorem rawFrame10Block0202_size_checked : (rawFrame10Block0202.size==256)=true := by decide +kernel
theorem rawFrame10Block0202_boundary_checked : decide (rawFrame10Block0201[rawFrame10Block0201.size-1]!.singletonWord < rawFrame10Block0202[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame10Block0202_checked

theorem rawFrame10Block0203_adjacent_checked : adjacentBlockCheck (getRawFrame 10) targetLengths[10]! (getNormalizedTarget 10) (familyProgram 10) rawFrame10Block0203=true := by decide +kernel
theorem rawFrame10Block0203_checked : blockCheck (getRawFrame 10) targetLengths[10]! (getNormalizedTarget 10) rawFrame10Block0203=true := adjacent_block_sound 10 (by decide) rawFrame10Block0203 rawFrame10Block0203_adjacent_checked
theorem rawFrame10Block0203_size_checked : (rawFrame10Block0203.size==256)=true := by decide +kernel
theorem rawFrame10Block0203_boundary_checked : decide (rawFrame10Block0202[rawFrame10Block0202.size-1]!.singletonWord < rawFrame10Block0203[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame10Block0203_checked

theorem rawFrame10Block0204_adjacent_checked : adjacentBlockCheck (getRawFrame 10) targetLengths[10]! (getNormalizedTarget 10) (familyProgram 10) rawFrame10Block0204=true := by decide +kernel
theorem rawFrame10Block0204_checked : blockCheck (getRawFrame 10) targetLengths[10]! (getNormalizedTarget 10) rawFrame10Block0204=true := adjacent_block_sound 10 (by decide) rawFrame10Block0204 rawFrame10Block0204_adjacent_checked
theorem rawFrame10Block0204_size_checked : (rawFrame10Block0204.size==256)=true := by decide +kernel
theorem rawFrame10Block0204_boundary_checked : decide (rawFrame10Block0203[rawFrame10Block0203.size-1]!.singletonWord < rawFrame10Block0204[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame10Block0204_checked

theorem rawFrame10Block0205_adjacent_checked : adjacentBlockCheck (getRawFrame 10) targetLengths[10]! (getNormalizedTarget 10) (familyProgram 10) rawFrame10Block0205=true := by decide +kernel
theorem rawFrame10Block0205_checked : blockCheck (getRawFrame 10) targetLengths[10]! (getNormalizedTarget 10) rawFrame10Block0205=true := adjacent_block_sound 10 (by decide) rawFrame10Block0205 rawFrame10Block0205_adjacent_checked
theorem rawFrame10Block0205_size_checked : (rawFrame10Block0205.size==256)=true := by decide +kernel
theorem rawFrame10Block0205_boundary_checked : decide (rawFrame10Block0204[rawFrame10Block0204.size-1]!.singletonWord < rawFrame10Block0205[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame10Block0205_checked

theorem rawFrame10Block0206_adjacent_checked : adjacentBlockCheck (getRawFrame 10) targetLengths[10]! (getNormalizedTarget 10) (familyProgram 10) rawFrame10Block0206=true := by decide +kernel
theorem rawFrame10Block0206_checked : blockCheck (getRawFrame 10) targetLengths[10]! (getNormalizedTarget 10) rawFrame10Block0206=true := adjacent_block_sound 10 (by decide) rawFrame10Block0206 rawFrame10Block0206_adjacent_checked
theorem rawFrame10Block0206_size_checked : (rawFrame10Block0206.size==256)=true := by decide +kernel
theorem rawFrame10Block0206_boundary_checked : decide (rawFrame10Block0205[rawFrame10Block0205.size-1]!.singletonWord < rawFrame10Block0206[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame10Block0206_checked

theorem rawFrame10Block0207_adjacent_checked : adjacentBlockCheck (getRawFrame 10) targetLengths[10]! (getNormalizedTarget 10) (familyProgram 10) rawFrame10Block0207=true := by decide +kernel
theorem rawFrame10Block0207_checked : blockCheck (getRawFrame 10) targetLengths[10]! (getNormalizedTarget 10) rawFrame10Block0207=true := adjacent_block_sound 10 (by decide) rawFrame10Block0207 rawFrame10Block0207_adjacent_checked
theorem rawFrame10Block0207_size_checked : (rawFrame10Block0207.size==138)=true := by decide +kernel
theorem rawFrame10Block0207_boundary_checked : decide (rawFrame10Block0206[rawFrame10Block0206.size-1]!.singletonWord < rawFrame10Block0207[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame10Block0207_checked

end TanukiP62.RawSyndromeCover.CertificateData
