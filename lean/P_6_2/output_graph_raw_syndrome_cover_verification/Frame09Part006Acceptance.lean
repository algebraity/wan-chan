import P_6_2.output_graph_raw_syndrome_cover_verification.Frame09Part006
import P_6_2.output_graph_raw_syndrome_cover_verification.Frames
import P_6_2.output_graph_raw_syndrome_cover_verification.NormalizedTargets
import P_6_2.output_graph_raw_syndrome_cover_verification.Checks
import P_6_2.output_graph_raw_syndrome_cover_verification.AdjacentListEvaluation
import P_6_2.output_graph_raw_syndrome_cover_verification.Frame09Part005
namespace TanukiP62.RawSyndromeCover.CertificateData
open CoordinateSwapEvaluation
set_option maxHeartbeats 0
set_option maxRecDepth 100000

theorem rawFrame09Block0192_adjacent_checked : adjacentBlockCheck (getRawFrame 9) targetLengths[9]! (getNormalizedTarget 9) (familyProgram 9) rawFrame09Block0192=true := by decide +kernel
theorem rawFrame09Block0192_checked : blockCheck (getRawFrame 9) targetLengths[9]! (getNormalizedTarget 9) rawFrame09Block0192=true := adjacent_block_sound 9 (by decide) rawFrame09Block0192 rawFrame09Block0192_adjacent_checked
theorem rawFrame09Block0192_size_checked : (rawFrame09Block0192.size==256)=true := by decide +kernel
theorem rawFrame09Block0192_boundary_checked : decide (rawFrame09Block0191[rawFrame09Block0191.size-1]!.singletonWord < rawFrame09Block0192[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame09Block0192_checked

theorem rawFrame09Block0193_adjacent_checked : adjacentBlockCheck (getRawFrame 9) targetLengths[9]! (getNormalizedTarget 9) (familyProgram 9) rawFrame09Block0193=true := by decide +kernel
theorem rawFrame09Block0193_checked : blockCheck (getRawFrame 9) targetLengths[9]! (getNormalizedTarget 9) rawFrame09Block0193=true := adjacent_block_sound 9 (by decide) rawFrame09Block0193 rawFrame09Block0193_adjacent_checked
theorem rawFrame09Block0193_size_checked : (rawFrame09Block0193.size==256)=true := by decide +kernel
theorem rawFrame09Block0193_boundary_checked : decide (rawFrame09Block0192[rawFrame09Block0192.size-1]!.singletonWord < rawFrame09Block0193[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame09Block0193_checked

theorem rawFrame09Block0194_adjacent_checked : adjacentBlockCheck (getRawFrame 9) targetLengths[9]! (getNormalizedTarget 9) (familyProgram 9) rawFrame09Block0194=true := by decide +kernel
theorem rawFrame09Block0194_checked : blockCheck (getRawFrame 9) targetLengths[9]! (getNormalizedTarget 9) rawFrame09Block0194=true := adjacent_block_sound 9 (by decide) rawFrame09Block0194 rawFrame09Block0194_adjacent_checked
theorem rawFrame09Block0194_size_checked : (rawFrame09Block0194.size==256)=true := by decide +kernel
theorem rawFrame09Block0194_boundary_checked : decide (rawFrame09Block0193[rawFrame09Block0193.size-1]!.singletonWord < rawFrame09Block0194[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame09Block0194_checked

theorem rawFrame09Block0195_adjacent_checked : adjacentBlockCheck (getRawFrame 9) targetLengths[9]! (getNormalizedTarget 9) (familyProgram 9) rawFrame09Block0195=true := by decide +kernel
theorem rawFrame09Block0195_checked : blockCheck (getRawFrame 9) targetLengths[9]! (getNormalizedTarget 9) rawFrame09Block0195=true := adjacent_block_sound 9 (by decide) rawFrame09Block0195 rawFrame09Block0195_adjacent_checked
theorem rawFrame09Block0195_size_checked : (rawFrame09Block0195.size==256)=true := by decide +kernel
theorem rawFrame09Block0195_boundary_checked : decide (rawFrame09Block0194[rawFrame09Block0194.size-1]!.singletonWord < rawFrame09Block0195[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame09Block0195_checked

theorem rawFrame09Block0196_adjacent_checked : adjacentBlockCheck (getRawFrame 9) targetLengths[9]! (getNormalizedTarget 9) (familyProgram 9) rawFrame09Block0196=true := by decide +kernel
theorem rawFrame09Block0196_checked : blockCheck (getRawFrame 9) targetLengths[9]! (getNormalizedTarget 9) rawFrame09Block0196=true := adjacent_block_sound 9 (by decide) rawFrame09Block0196 rawFrame09Block0196_adjacent_checked
theorem rawFrame09Block0196_size_checked : (rawFrame09Block0196.size==256)=true := by decide +kernel
theorem rawFrame09Block0196_boundary_checked : decide (rawFrame09Block0195[rawFrame09Block0195.size-1]!.singletonWord < rawFrame09Block0196[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame09Block0196_checked

theorem rawFrame09Block0197_adjacent_checked : adjacentBlockCheck (getRawFrame 9) targetLengths[9]! (getNormalizedTarget 9) (familyProgram 9) rawFrame09Block0197=true := by decide +kernel
theorem rawFrame09Block0197_checked : blockCheck (getRawFrame 9) targetLengths[9]! (getNormalizedTarget 9) rawFrame09Block0197=true := adjacent_block_sound 9 (by decide) rawFrame09Block0197 rawFrame09Block0197_adjacent_checked
theorem rawFrame09Block0197_size_checked : (rawFrame09Block0197.size==256)=true := by decide +kernel
theorem rawFrame09Block0197_boundary_checked : decide (rawFrame09Block0196[rawFrame09Block0196.size-1]!.singletonWord < rawFrame09Block0197[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame09Block0197_checked

theorem rawFrame09Block0198_adjacent_checked : adjacentBlockCheck (getRawFrame 9) targetLengths[9]! (getNormalizedTarget 9) (familyProgram 9) rawFrame09Block0198=true := by decide +kernel
theorem rawFrame09Block0198_checked : blockCheck (getRawFrame 9) targetLengths[9]! (getNormalizedTarget 9) rawFrame09Block0198=true := adjacent_block_sound 9 (by decide) rawFrame09Block0198 rawFrame09Block0198_adjacent_checked
theorem rawFrame09Block0198_size_checked : (rawFrame09Block0198.size==256)=true := by decide +kernel
theorem rawFrame09Block0198_boundary_checked : decide (rawFrame09Block0197[rawFrame09Block0197.size-1]!.singletonWord < rawFrame09Block0198[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame09Block0198_checked

theorem rawFrame09Block0199_adjacent_checked : adjacentBlockCheck (getRawFrame 9) targetLengths[9]! (getNormalizedTarget 9) (familyProgram 9) rawFrame09Block0199=true := by decide +kernel
theorem rawFrame09Block0199_checked : blockCheck (getRawFrame 9) targetLengths[9]! (getNormalizedTarget 9) rawFrame09Block0199=true := adjacent_block_sound 9 (by decide) rawFrame09Block0199 rawFrame09Block0199_adjacent_checked
theorem rawFrame09Block0199_size_checked : (rawFrame09Block0199.size==256)=true := by decide +kernel
theorem rawFrame09Block0199_boundary_checked : decide (rawFrame09Block0198[rawFrame09Block0198.size-1]!.singletonWord < rawFrame09Block0199[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame09Block0199_checked

theorem rawFrame09Block0200_adjacent_checked : adjacentBlockCheck (getRawFrame 9) targetLengths[9]! (getNormalizedTarget 9) (familyProgram 9) rawFrame09Block0200=true := by decide +kernel
theorem rawFrame09Block0200_checked : blockCheck (getRawFrame 9) targetLengths[9]! (getNormalizedTarget 9) rawFrame09Block0200=true := adjacent_block_sound 9 (by decide) rawFrame09Block0200 rawFrame09Block0200_adjacent_checked
theorem rawFrame09Block0200_size_checked : (rawFrame09Block0200.size==256)=true := by decide +kernel
theorem rawFrame09Block0200_boundary_checked : decide (rawFrame09Block0199[rawFrame09Block0199.size-1]!.singletonWord < rawFrame09Block0200[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame09Block0200_checked

theorem rawFrame09Block0201_adjacent_checked : adjacentBlockCheck (getRawFrame 9) targetLengths[9]! (getNormalizedTarget 9) (familyProgram 9) rawFrame09Block0201=true := by decide +kernel
theorem rawFrame09Block0201_checked : blockCheck (getRawFrame 9) targetLengths[9]! (getNormalizedTarget 9) rawFrame09Block0201=true := adjacent_block_sound 9 (by decide) rawFrame09Block0201 rawFrame09Block0201_adjacent_checked
theorem rawFrame09Block0201_size_checked : (rawFrame09Block0201.size==256)=true := by decide +kernel
theorem rawFrame09Block0201_boundary_checked : decide (rawFrame09Block0200[rawFrame09Block0200.size-1]!.singletonWord < rawFrame09Block0201[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame09Block0201_checked

theorem rawFrame09Block0202_adjacent_checked : adjacentBlockCheck (getRawFrame 9) targetLengths[9]! (getNormalizedTarget 9) (familyProgram 9) rawFrame09Block0202=true := by decide +kernel
theorem rawFrame09Block0202_checked : blockCheck (getRawFrame 9) targetLengths[9]! (getNormalizedTarget 9) rawFrame09Block0202=true := adjacent_block_sound 9 (by decide) rawFrame09Block0202 rawFrame09Block0202_adjacent_checked
theorem rawFrame09Block0202_size_checked : (rawFrame09Block0202.size==256)=true := by decide +kernel
theorem rawFrame09Block0202_boundary_checked : decide (rawFrame09Block0201[rawFrame09Block0201.size-1]!.singletonWord < rawFrame09Block0202[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame09Block0202_checked

theorem rawFrame09Block0203_adjacent_checked : adjacentBlockCheck (getRawFrame 9) targetLengths[9]! (getNormalizedTarget 9) (familyProgram 9) rawFrame09Block0203=true := by decide +kernel
theorem rawFrame09Block0203_checked : blockCheck (getRawFrame 9) targetLengths[9]! (getNormalizedTarget 9) rawFrame09Block0203=true := adjacent_block_sound 9 (by decide) rawFrame09Block0203 rawFrame09Block0203_adjacent_checked
theorem rawFrame09Block0203_size_checked : (rawFrame09Block0203.size==256)=true := by decide +kernel
theorem rawFrame09Block0203_boundary_checked : decide (rawFrame09Block0202[rawFrame09Block0202.size-1]!.singletonWord < rawFrame09Block0203[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame09Block0203_checked

theorem rawFrame09Block0204_adjacent_checked : adjacentBlockCheck (getRawFrame 9) targetLengths[9]! (getNormalizedTarget 9) (familyProgram 9) rawFrame09Block0204=true := by decide +kernel
theorem rawFrame09Block0204_checked : blockCheck (getRawFrame 9) targetLengths[9]! (getNormalizedTarget 9) rawFrame09Block0204=true := adjacent_block_sound 9 (by decide) rawFrame09Block0204 rawFrame09Block0204_adjacent_checked
theorem rawFrame09Block0204_size_checked : (rawFrame09Block0204.size==256)=true := by decide +kernel
theorem rawFrame09Block0204_boundary_checked : decide (rawFrame09Block0203[rawFrame09Block0203.size-1]!.singletonWord < rawFrame09Block0204[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame09Block0204_checked

theorem rawFrame09Block0205_adjacent_checked : adjacentBlockCheck (getRawFrame 9) targetLengths[9]! (getNormalizedTarget 9) (familyProgram 9) rawFrame09Block0205=true := by decide +kernel
theorem rawFrame09Block0205_checked : blockCheck (getRawFrame 9) targetLengths[9]! (getNormalizedTarget 9) rawFrame09Block0205=true := adjacent_block_sound 9 (by decide) rawFrame09Block0205 rawFrame09Block0205_adjacent_checked
theorem rawFrame09Block0205_size_checked : (rawFrame09Block0205.size==256)=true := by decide +kernel
theorem rawFrame09Block0205_boundary_checked : decide (rawFrame09Block0204[rawFrame09Block0204.size-1]!.singletonWord < rawFrame09Block0205[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame09Block0205_checked

theorem rawFrame09Block0206_adjacent_checked : adjacentBlockCheck (getRawFrame 9) targetLengths[9]! (getNormalizedTarget 9) (familyProgram 9) rawFrame09Block0206=true := by decide +kernel
theorem rawFrame09Block0206_checked : blockCheck (getRawFrame 9) targetLengths[9]! (getNormalizedTarget 9) rawFrame09Block0206=true := adjacent_block_sound 9 (by decide) rawFrame09Block0206 rawFrame09Block0206_adjacent_checked
theorem rawFrame09Block0206_size_checked : (rawFrame09Block0206.size==256)=true := by decide +kernel
theorem rawFrame09Block0206_boundary_checked : decide (rawFrame09Block0205[rawFrame09Block0205.size-1]!.singletonWord < rawFrame09Block0206[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame09Block0206_checked

theorem rawFrame09Block0207_adjacent_checked : adjacentBlockCheck (getRawFrame 9) targetLengths[9]! (getNormalizedTarget 9) (familyProgram 9) rawFrame09Block0207=true := by decide +kernel
theorem rawFrame09Block0207_checked : blockCheck (getRawFrame 9) targetLengths[9]! (getNormalizedTarget 9) rawFrame09Block0207=true := adjacent_block_sound 9 (by decide) rawFrame09Block0207 rawFrame09Block0207_adjacent_checked
theorem rawFrame09Block0207_size_checked : (rawFrame09Block0207.size==256)=true := by decide +kernel
theorem rawFrame09Block0207_boundary_checked : decide (rawFrame09Block0206[rawFrame09Block0206.size-1]!.singletonWord < rawFrame09Block0207[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame09Block0207_checked

theorem rawFrame09Block0208_adjacent_checked : adjacentBlockCheck (getRawFrame 9) targetLengths[9]! (getNormalizedTarget 9) (familyProgram 9) rawFrame09Block0208=true := by decide +kernel
theorem rawFrame09Block0208_checked : blockCheck (getRawFrame 9) targetLengths[9]! (getNormalizedTarget 9) rawFrame09Block0208=true := adjacent_block_sound 9 (by decide) rawFrame09Block0208 rawFrame09Block0208_adjacent_checked
theorem rawFrame09Block0208_size_checked : (rawFrame09Block0208.size==256)=true := by decide +kernel
theorem rawFrame09Block0208_boundary_checked : decide (rawFrame09Block0207[rawFrame09Block0207.size-1]!.singletonWord < rawFrame09Block0208[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame09Block0208_checked

theorem rawFrame09Block0209_adjacent_checked : adjacentBlockCheck (getRawFrame 9) targetLengths[9]! (getNormalizedTarget 9) (familyProgram 9) rawFrame09Block0209=true := by decide +kernel
theorem rawFrame09Block0209_checked : blockCheck (getRawFrame 9) targetLengths[9]! (getNormalizedTarget 9) rawFrame09Block0209=true := adjacent_block_sound 9 (by decide) rawFrame09Block0209 rawFrame09Block0209_adjacent_checked
theorem rawFrame09Block0209_size_checked : (rawFrame09Block0209.size==256)=true := by decide +kernel
theorem rawFrame09Block0209_boundary_checked : decide (rawFrame09Block0208[rawFrame09Block0208.size-1]!.singletonWord < rawFrame09Block0209[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame09Block0209_checked

theorem rawFrame09Block0210_adjacent_checked : adjacentBlockCheck (getRawFrame 9) targetLengths[9]! (getNormalizedTarget 9) (familyProgram 9) rawFrame09Block0210=true := by decide +kernel
theorem rawFrame09Block0210_checked : blockCheck (getRawFrame 9) targetLengths[9]! (getNormalizedTarget 9) rawFrame09Block0210=true := adjacent_block_sound 9 (by decide) rawFrame09Block0210 rawFrame09Block0210_adjacent_checked
theorem rawFrame09Block0210_size_checked : (rawFrame09Block0210.size==256)=true := by decide +kernel
theorem rawFrame09Block0210_boundary_checked : decide (rawFrame09Block0209[rawFrame09Block0209.size-1]!.singletonWord < rawFrame09Block0210[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame09Block0210_checked

theorem rawFrame09Block0211_adjacent_checked : adjacentBlockCheck (getRawFrame 9) targetLengths[9]! (getNormalizedTarget 9) (familyProgram 9) rawFrame09Block0211=true := by decide +kernel
theorem rawFrame09Block0211_checked : blockCheck (getRawFrame 9) targetLengths[9]! (getNormalizedTarget 9) rawFrame09Block0211=true := adjacent_block_sound 9 (by decide) rawFrame09Block0211 rawFrame09Block0211_adjacent_checked
theorem rawFrame09Block0211_size_checked : (rawFrame09Block0211.size==256)=true := by decide +kernel
theorem rawFrame09Block0211_boundary_checked : decide (rawFrame09Block0210[rawFrame09Block0210.size-1]!.singletonWord < rawFrame09Block0211[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame09Block0211_checked

theorem rawFrame09Block0212_adjacent_checked : adjacentBlockCheck (getRawFrame 9) targetLengths[9]! (getNormalizedTarget 9) (familyProgram 9) rawFrame09Block0212=true := by decide +kernel
theorem rawFrame09Block0212_checked : blockCheck (getRawFrame 9) targetLengths[9]! (getNormalizedTarget 9) rawFrame09Block0212=true := adjacent_block_sound 9 (by decide) rawFrame09Block0212 rawFrame09Block0212_adjacent_checked
theorem rawFrame09Block0212_size_checked : (rawFrame09Block0212.size==256)=true := by decide +kernel
theorem rawFrame09Block0212_boundary_checked : decide (rawFrame09Block0211[rawFrame09Block0211.size-1]!.singletonWord < rawFrame09Block0212[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame09Block0212_checked

theorem rawFrame09Block0213_adjacent_checked : adjacentBlockCheck (getRawFrame 9) targetLengths[9]! (getNormalizedTarget 9) (familyProgram 9) rawFrame09Block0213=true := by decide +kernel
theorem rawFrame09Block0213_checked : blockCheck (getRawFrame 9) targetLengths[9]! (getNormalizedTarget 9) rawFrame09Block0213=true := adjacent_block_sound 9 (by decide) rawFrame09Block0213 rawFrame09Block0213_adjacent_checked
theorem rawFrame09Block0213_size_checked : (rawFrame09Block0213.size==256)=true := by decide +kernel
theorem rawFrame09Block0213_boundary_checked : decide (rawFrame09Block0212[rawFrame09Block0212.size-1]!.singletonWord < rawFrame09Block0213[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame09Block0213_checked

theorem rawFrame09Block0214_adjacent_checked : adjacentBlockCheck (getRawFrame 9) targetLengths[9]! (getNormalizedTarget 9) (familyProgram 9) rawFrame09Block0214=true := by decide +kernel
theorem rawFrame09Block0214_checked : blockCheck (getRawFrame 9) targetLengths[9]! (getNormalizedTarget 9) rawFrame09Block0214=true := adjacent_block_sound 9 (by decide) rawFrame09Block0214 rawFrame09Block0214_adjacent_checked
theorem rawFrame09Block0214_size_checked : (rawFrame09Block0214.size==256)=true := by decide +kernel
theorem rawFrame09Block0214_boundary_checked : decide (rawFrame09Block0213[rawFrame09Block0213.size-1]!.singletonWord < rawFrame09Block0214[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame09Block0214_checked

theorem rawFrame09Block0215_adjacent_checked : adjacentBlockCheck (getRawFrame 9) targetLengths[9]! (getNormalizedTarget 9) (familyProgram 9) rawFrame09Block0215=true := by decide +kernel
theorem rawFrame09Block0215_checked : blockCheck (getRawFrame 9) targetLengths[9]! (getNormalizedTarget 9) rawFrame09Block0215=true := adjacent_block_sound 9 (by decide) rawFrame09Block0215 rawFrame09Block0215_adjacent_checked
theorem rawFrame09Block0215_size_checked : (rawFrame09Block0215.size==256)=true := by decide +kernel
theorem rawFrame09Block0215_boundary_checked : decide (rawFrame09Block0214[rawFrame09Block0214.size-1]!.singletonWord < rawFrame09Block0215[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame09Block0215_checked

theorem rawFrame09Block0216_adjacent_checked : adjacentBlockCheck (getRawFrame 9) targetLengths[9]! (getNormalizedTarget 9) (familyProgram 9) rawFrame09Block0216=true := by decide +kernel
theorem rawFrame09Block0216_checked : blockCheck (getRawFrame 9) targetLengths[9]! (getNormalizedTarget 9) rawFrame09Block0216=true := adjacent_block_sound 9 (by decide) rawFrame09Block0216 rawFrame09Block0216_adjacent_checked
theorem rawFrame09Block0216_size_checked : (rawFrame09Block0216.size==256)=true := by decide +kernel
theorem rawFrame09Block0216_boundary_checked : decide (rawFrame09Block0215[rawFrame09Block0215.size-1]!.singletonWord < rawFrame09Block0216[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame09Block0216_checked

theorem rawFrame09Block0217_adjacent_checked : adjacentBlockCheck (getRawFrame 9) targetLengths[9]! (getNormalizedTarget 9) (familyProgram 9) rawFrame09Block0217=true := by decide +kernel
theorem rawFrame09Block0217_checked : blockCheck (getRawFrame 9) targetLengths[9]! (getNormalizedTarget 9) rawFrame09Block0217=true := adjacent_block_sound 9 (by decide) rawFrame09Block0217 rawFrame09Block0217_adjacent_checked
theorem rawFrame09Block0217_size_checked : (rawFrame09Block0217.size==256)=true := by decide +kernel
theorem rawFrame09Block0217_boundary_checked : decide (rawFrame09Block0216[rawFrame09Block0216.size-1]!.singletonWord < rawFrame09Block0217[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame09Block0217_checked

theorem rawFrame09Block0218_adjacent_checked : adjacentBlockCheck (getRawFrame 9) targetLengths[9]! (getNormalizedTarget 9) (familyProgram 9) rawFrame09Block0218=true := by decide +kernel
theorem rawFrame09Block0218_checked : blockCheck (getRawFrame 9) targetLengths[9]! (getNormalizedTarget 9) rawFrame09Block0218=true := adjacent_block_sound 9 (by decide) rawFrame09Block0218 rawFrame09Block0218_adjacent_checked
theorem rawFrame09Block0218_size_checked : (rawFrame09Block0218.size==256)=true := by decide +kernel
theorem rawFrame09Block0218_boundary_checked : decide (rawFrame09Block0217[rawFrame09Block0217.size-1]!.singletonWord < rawFrame09Block0218[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame09Block0218_checked

theorem rawFrame09Block0219_adjacent_checked : adjacentBlockCheck (getRawFrame 9) targetLengths[9]! (getNormalizedTarget 9) (familyProgram 9) rawFrame09Block0219=true := by decide +kernel
theorem rawFrame09Block0219_checked : blockCheck (getRawFrame 9) targetLengths[9]! (getNormalizedTarget 9) rawFrame09Block0219=true := adjacent_block_sound 9 (by decide) rawFrame09Block0219 rawFrame09Block0219_adjacent_checked
theorem rawFrame09Block0219_size_checked : (rawFrame09Block0219.size==256)=true := by decide +kernel
theorem rawFrame09Block0219_boundary_checked : decide (rawFrame09Block0218[rawFrame09Block0218.size-1]!.singletonWord < rawFrame09Block0219[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame09Block0219_checked

theorem rawFrame09Block0220_adjacent_checked : adjacentBlockCheck (getRawFrame 9) targetLengths[9]! (getNormalizedTarget 9) (familyProgram 9) rawFrame09Block0220=true := by decide +kernel
theorem rawFrame09Block0220_checked : blockCheck (getRawFrame 9) targetLengths[9]! (getNormalizedTarget 9) rawFrame09Block0220=true := adjacent_block_sound 9 (by decide) rawFrame09Block0220 rawFrame09Block0220_adjacent_checked
theorem rawFrame09Block0220_size_checked : (rawFrame09Block0220.size==256)=true := by decide +kernel
theorem rawFrame09Block0220_boundary_checked : decide (rawFrame09Block0219[rawFrame09Block0219.size-1]!.singletonWord < rawFrame09Block0220[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame09Block0220_checked

theorem rawFrame09Block0221_adjacent_checked : adjacentBlockCheck (getRawFrame 9) targetLengths[9]! (getNormalizedTarget 9) (familyProgram 9) rawFrame09Block0221=true := by decide +kernel
theorem rawFrame09Block0221_checked : blockCheck (getRawFrame 9) targetLengths[9]! (getNormalizedTarget 9) rawFrame09Block0221=true := adjacent_block_sound 9 (by decide) rawFrame09Block0221 rawFrame09Block0221_adjacent_checked
theorem rawFrame09Block0221_size_checked : (rawFrame09Block0221.size==256)=true := by decide +kernel
theorem rawFrame09Block0221_boundary_checked : decide (rawFrame09Block0220[rawFrame09Block0220.size-1]!.singletonWord < rawFrame09Block0221[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame09Block0221_checked

theorem rawFrame09Block0222_adjacent_checked : adjacentBlockCheck (getRawFrame 9) targetLengths[9]! (getNormalizedTarget 9) (familyProgram 9) rawFrame09Block0222=true := by decide +kernel
theorem rawFrame09Block0222_checked : blockCheck (getRawFrame 9) targetLengths[9]! (getNormalizedTarget 9) rawFrame09Block0222=true := adjacent_block_sound 9 (by decide) rawFrame09Block0222 rawFrame09Block0222_adjacent_checked
theorem rawFrame09Block0222_size_checked : (rawFrame09Block0222.size==256)=true := by decide +kernel
theorem rawFrame09Block0222_boundary_checked : decide (rawFrame09Block0221[rawFrame09Block0221.size-1]!.singletonWord < rawFrame09Block0222[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame09Block0222_checked

theorem rawFrame09Block0223_adjacent_checked : adjacentBlockCheck (getRawFrame 9) targetLengths[9]! (getNormalizedTarget 9) (familyProgram 9) rawFrame09Block0223=true := by decide +kernel
theorem rawFrame09Block0223_checked : blockCheck (getRawFrame 9) targetLengths[9]! (getNormalizedTarget 9) rawFrame09Block0223=true := adjacent_block_sound 9 (by decide) rawFrame09Block0223 rawFrame09Block0223_adjacent_checked
theorem rawFrame09Block0223_size_checked : (rawFrame09Block0223.size==256)=true := by decide +kernel
theorem rawFrame09Block0223_boundary_checked : decide (rawFrame09Block0222[rawFrame09Block0222.size-1]!.singletonWord < rawFrame09Block0223[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame09Block0223_checked

end TanukiP62.RawSyndromeCover.CertificateData
