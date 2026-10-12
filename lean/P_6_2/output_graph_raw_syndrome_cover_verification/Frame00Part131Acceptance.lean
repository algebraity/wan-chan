import P_6_2.output_graph_raw_syndrome_cover_verification.Frame00Part131
import P_6_2.output_graph_raw_syndrome_cover_verification.Frames
import P_6_2.output_graph_raw_syndrome_cover_verification.NormalizedTargets
import P_6_2.output_graph_raw_syndrome_cover_verification.Checks
import P_6_2.output_graph_raw_syndrome_cover_verification.AdjacentListEvaluation
import P_6_2.output_graph_raw_syndrome_cover_verification.Frame00Part130
namespace TanukiP62.RawSyndromeCover.CertificateData
open CoordinateSwapEvaluation
set_option maxHeartbeats 0
set_option maxRecDepth 100000

theorem rawFrame00Block4192_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block4192=true := by decide +kernel
theorem rawFrame00Block4192_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block4192=true := adjacent_block_sound 0 (by decide) rawFrame00Block4192 rawFrame00Block4192_adjacent_checked
theorem rawFrame00Block4192_size_checked : (rawFrame00Block4192.size==256)=true := by decide +kernel
theorem rawFrame00Block4192_boundary_checked : decide (rawFrame00Block4191[rawFrame00Block4191.size-1]!.singletonWord < rawFrame00Block4192[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block4192_checked

theorem rawFrame00Block4193_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block4193=true := by decide +kernel
theorem rawFrame00Block4193_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block4193=true := adjacent_block_sound 0 (by decide) rawFrame00Block4193 rawFrame00Block4193_adjacent_checked
theorem rawFrame00Block4193_size_checked : (rawFrame00Block4193.size==256)=true := by decide +kernel
theorem rawFrame00Block4193_boundary_checked : decide (rawFrame00Block4192[rawFrame00Block4192.size-1]!.singletonWord < rawFrame00Block4193[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block4193_checked

theorem rawFrame00Block4194_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block4194=true := by decide +kernel
theorem rawFrame00Block4194_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block4194=true := adjacent_block_sound 0 (by decide) rawFrame00Block4194 rawFrame00Block4194_adjacent_checked
theorem rawFrame00Block4194_size_checked : (rawFrame00Block4194.size==256)=true := by decide +kernel
theorem rawFrame00Block4194_boundary_checked : decide (rawFrame00Block4193[rawFrame00Block4193.size-1]!.singletonWord < rawFrame00Block4194[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block4194_checked

theorem rawFrame00Block4195_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block4195=true := by decide +kernel
theorem rawFrame00Block4195_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block4195=true := adjacent_block_sound 0 (by decide) rawFrame00Block4195 rawFrame00Block4195_adjacent_checked
theorem rawFrame00Block4195_size_checked : (rawFrame00Block4195.size==256)=true := by decide +kernel
theorem rawFrame00Block4195_boundary_checked : decide (rawFrame00Block4194[rawFrame00Block4194.size-1]!.singletonWord < rawFrame00Block4195[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block4195_checked

theorem rawFrame00Block4196_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block4196=true := by decide +kernel
theorem rawFrame00Block4196_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block4196=true := adjacent_block_sound 0 (by decide) rawFrame00Block4196 rawFrame00Block4196_adjacent_checked
theorem rawFrame00Block4196_size_checked : (rawFrame00Block4196.size==256)=true := by decide +kernel
theorem rawFrame00Block4196_boundary_checked : decide (rawFrame00Block4195[rawFrame00Block4195.size-1]!.singletonWord < rawFrame00Block4196[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block4196_checked

theorem rawFrame00Block4197_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block4197=true := by decide +kernel
theorem rawFrame00Block4197_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block4197=true := adjacent_block_sound 0 (by decide) rawFrame00Block4197 rawFrame00Block4197_adjacent_checked
theorem rawFrame00Block4197_size_checked : (rawFrame00Block4197.size==256)=true := by decide +kernel
theorem rawFrame00Block4197_boundary_checked : decide (rawFrame00Block4196[rawFrame00Block4196.size-1]!.singletonWord < rawFrame00Block4197[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block4197_checked

theorem rawFrame00Block4198_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block4198=true := by decide +kernel
theorem rawFrame00Block4198_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block4198=true := adjacent_block_sound 0 (by decide) rawFrame00Block4198 rawFrame00Block4198_adjacent_checked
theorem rawFrame00Block4198_size_checked : (rawFrame00Block4198.size==256)=true := by decide +kernel
theorem rawFrame00Block4198_boundary_checked : decide (rawFrame00Block4197[rawFrame00Block4197.size-1]!.singletonWord < rawFrame00Block4198[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block4198_checked

theorem rawFrame00Block4199_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block4199=true := by decide +kernel
theorem rawFrame00Block4199_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block4199=true := adjacent_block_sound 0 (by decide) rawFrame00Block4199 rawFrame00Block4199_adjacent_checked
theorem rawFrame00Block4199_size_checked : (rawFrame00Block4199.size==256)=true := by decide +kernel
theorem rawFrame00Block4199_boundary_checked : decide (rawFrame00Block4198[rawFrame00Block4198.size-1]!.singletonWord < rawFrame00Block4199[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block4199_checked

theorem rawFrame00Block4200_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block4200=true := by decide +kernel
theorem rawFrame00Block4200_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block4200=true := adjacent_block_sound 0 (by decide) rawFrame00Block4200 rawFrame00Block4200_adjacent_checked
theorem rawFrame00Block4200_size_checked : (rawFrame00Block4200.size==256)=true := by decide +kernel
theorem rawFrame00Block4200_boundary_checked : decide (rawFrame00Block4199[rawFrame00Block4199.size-1]!.singletonWord < rawFrame00Block4200[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block4200_checked

theorem rawFrame00Block4201_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block4201=true := by decide +kernel
theorem rawFrame00Block4201_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block4201=true := adjacent_block_sound 0 (by decide) rawFrame00Block4201 rawFrame00Block4201_adjacent_checked
theorem rawFrame00Block4201_size_checked : (rawFrame00Block4201.size==256)=true := by decide +kernel
theorem rawFrame00Block4201_boundary_checked : decide (rawFrame00Block4200[rawFrame00Block4200.size-1]!.singletonWord < rawFrame00Block4201[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block4201_checked

theorem rawFrame00Block4202_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block4202=true := by decide +kernel
theorem rawFrame00Block4202_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block4202=true := adjacent_block_sound 0 (by decide) rawFrame00Block4202 rawFrame00Block4202_adjacent_checked
theorem rawFrame00Block4202_size_checked : (rawFrame00Block4202.size==256)=true := by decide +kernel
theorem rawFrame00Block4202_boundary_checked : decide (rawFrame00Block4201[rawFrame00Block4201.size-1]!.singletonWord < rawFrame00Block4202[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block4202_checked

theorem rawFrame00Block4203_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block4203=true := by decide +kernel
theorem rawFrame00Block4203_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block4203=true := adjacent_block_sound 0 (by decide) rawFrame00Block4203 rawFrame00Block4203_adjacent_checked
theorem rawFrame00Block4203_size_checked : (rawFrame00Block4203.size==256)=true := by decide +kernel
theorem rawFrame00Block4203_boundary_checked : decide (rawFrame00Block4202[rawFrame00Block4202.size-1]!.singletonWord < rawFrame00Block4203[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block4203_checked

theorem rawFrame00Block4204_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block4204=true := by decide +kernel
theorem rawFrame00Block4204_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block4204=true := adjacent_block_sound 0 (by decide) rawFrame00Block4204 rawFrame00Block4204_adjacent_checked
theorem rawFrame00Block4204_size_checked : (rawFrame00Block4204.size==256)=true := by decide +kernel
theorem rawFrame00Block4204_boundary_checked : decide (rawFrame00Block4203[rawFrame00Block4203.size-1]!.singletonWord < rawFrame00Block4204[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block4204_checked

theorem rawFrame00Block4205_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block4205=true := by decide +kernel
theorem rawFrame00Block4205_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block4205=true := adjacent_block_sound 0 (by decide) rawFrame00Block4205 rawFrame00Block4205_adjacent_checked
theorem rawFrame00Block4205_size_checked : (rawFrame00Block4205.size==256)=true := by decide +kernel
theorem rawFrame00Block4205_boundary_checked : decide (rawFrame00Block4204[rawFrame00Block4204.size-1]!.singletonWord < rawFrame00Block4205[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block4205_checked

theorem rawFrame00Block4206_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block4206=true := by decide +kernel
theorem rawFrame00Block4206_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block4206=true := adjacent_block_sound 0 (by decide) rawFrame00Block4206 rawFrame00Block4206_adjacent_checked
theorem rawFrame00Block4206_size_checked : (rawFrame00Block4206.size==256)=true := by decide +kernel
theorem rawFrame00Block4206_boundary_checked : decide (rawFrame00Block4205[rawFrame00Block4205.size-1]!.singletonWord < rawFrame00Block4206[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block4206_checked

theorem rawFrame00Block4207_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block4207=true := by decide +kernel
theorem rawFrame00Block4207_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block4207=true := adjacent_block_sound 0 (by decide) rawFrame00Block4207 rawFrame00Block4207_adjacent_checked
theorem rawFrame00Block4207_size_checked : (rawFrame00Block4207.size==256)=true := by decide +kernel
theorem rawFrame00Block4207_boundary_checked : decide (rawFrame00Block4206[rawFrame00Block4206.size-1]!.singletonWord < rawFrame00Block4207[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block4207_checked

theorem rawFrame00Block4208_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block4208=true := by decide +kernel
theorem rawFrame00Block4208_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block4208=true := adjacent_block_sound 0 (by decide) rawFrame00Block4208 rawFrame00Block4208_adjacent_checked
theorem rawFrame00Block4208_size_checked : (rawFrame00Block4208.size==256)=true := by decide +kernel
theorem rawFrame00Block4208_boundary_checked : decide (rawFrame00Block4207[rawFrame00Block4207.size-1]!.singletonWord < rawFrame00Block4208[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block4208_checked

theorem rawFrame00Block4209_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block4209=true := by decide +kernel
theorem rawFrame00Block4209_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block4209=true := adjacent_block_sound 0 (by decide) rawFrame00Block4209 rawFrame00Block4209_adjacent_checked
theorem rawFrame00Block4209_size_checked : (rawFrame00Block4209.size==256)=true := by decide +kernel
theorem rawFrame00Block4209_boundary_checked : decide (rawFrame00Block4208[rawFrame00Block4208.size-1]!.singletonWord < rawFrame00Block4209[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block4209_checked

theorem rawFrame00Block4210_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block4210=true := by decide +kernel
theorem rawFrame00Block4210_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block4210=true := adjacent_block_sound 0 (by decide) rawFrame00Block4210 rawFrame00Block4210_adjacent_checked
theorem rawFrame00Block4210_size_checked : (rawFrame00Block4210.size==256)=true := by decide +kernel
theorem rawFrame00Block4210_boundary_checked : decide (rawFrame00Block4209[rawFrame00Block4209.size-1]!.singletonWord < rawFrame00Block4210[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block4210_checked

theorem rawFrame00Block4211_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block4211=true := by decide +kernel
theorem rawFrame00Block4211_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block4211=true := adjacent_block_sound 0 (by decide) rawFrame00Block4211 rawFrame00Block4211_adjacent_checked
theorem rawFrame00Block4211_size_checked : (rawFrame00Block4211.size==256)=true := by decide +kernel
theorem rawFrame00Block4211_boundary_checked : decide (rawFrame00Block4210[rawFrame00Block4210.size-1]!.singletonWord < rawFrame00Block4211[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block4211_checked

theorem rawFrame00Block4212_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block4212=true := by decide +kernel
theorem rawFrame00Block4212_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block4212=true := adjacent_block_sound 0 (by decide) rawFrame00Block4212 rawFrame00Block4212_adjacent_checked
theorem rawFrame00Block4212_size_checked : (rawFrame00Block4212.size==256)=true := by decide +kernel
theorem rawFrame00Block4212_boundary_checked : decide (rawFrame00Block4211[rawFrame00Block4211.size-1]!.singletonWord < rawFrame00Block4212[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block4212_checked

theorem rawFrame00Block4213_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block4213=true := by decide +kernel
theorem rawFrame00Block4213_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block4213=true := adjacent_block_sound 0 (by decide) rawFrame00Block4213 rawFrame00Block4213_adjacent_checked
theorem rawFrame00Block4213_size_checked : (rawFrame00Block4213.size==256)=true := by decide +kernel
theorem rawFrame00Block4213_boundary_checked : decide (rawFrame00Block4212[rawFrame00Block4212.size-1]!.singletonWord < rawFrame00Block4213[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block4213_checked

theorem rawFrame00Block4214_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block4214=true := by decide +kernel
theorem rawFrame00Block4214_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block4214=true := adjacent_block_sound 0 (by decide) rawFrame00Block4214 rawFrame00Block4214_adjacent_checked
theorem rawFrame00Block4214_size_checked : (rawFrame00Block4214.size==256)=true := by decide +kernel
theorem rawFrame00Block4214_boundary_checked : decide (rawFrame00Block4213[rawFrame00Block4213.size-1]!.singletonWord < rawFrame00Block4214[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block4214_checked

theorem rawFrame00Block4215_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block4215=true := by decide +kernel
theorem rawFrame00Block4215_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block4215=true := adjacent_block_sound 0 (by decide) rawFrame00Block4215 rawFrame00Block4215_adjacent_checked
theorem rawFrame00Block4215_size_checked : (rawFrame00Block4215.size==256)=true := by decide +kernel
theorem rawFrame00Block4215_boundary_checked : decide (rawFrame00Block4214[rawFrame00Block4214.size-1]!.singletonWord < rawFrame00Block4215[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block4215_checked

theorem rawFrame00Block4216_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block4216=true := by decide +kernel
theorem rawFrame00Block4216_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block4216=true := adjacent_block_sound 0 (by decide) rawFrame00Block4216 rawFrame00Block4216_adjacent_checked
theorem rawFrame00Block4216_size_checked : (rawFrame00Block4216.size==256)=true := by decide +kernel
theorem rawFrame00Block4216_boundary_checked : decide (rawFrame00Block4215[rawFrame00Block4215.size-1]!.singletonWord < rawFrame00Block4216[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block4216_checked

theorem rawFrame00Block4217_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block4217=true := by decide +kernel
theorem rawFrame00Block4217_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block4217=true := adjacent_block_sound 0 (by decide) rawFrame00Block4217 rawFrame00Block4217_adjacent_checked
theorem rawFrame00Block4217_size_checked : (rawFrame00Block4217.size==256)=true := by decide +kernel
theorem rawFrame00Block4217_boundary_checked : decide (rawFrame00Block4216[rawFrame00Block4216.size-1]!.singletonWord < rawFrame00Block4217[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block4217_checked

theorem rawFrame00Block4218_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block4218=true := by decide +kernel
theorem rawFrame00Block4218_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block4218=true := adjacent_block_sound 0 (by decide) rawFrame00Block4218 rawFrame00Block4218_adjacent_checked
theorem rawFrame00Block4218_size_checked : (rawFrame00Block4218.size==256)=true := by decide +kernel
theorem rawFrame00Block4218_boundary_checked : decide (rawFrame00Block4217[rawFrame00Block4217.size-1]!.singletonWord < rawFrame00Block4218[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block4218_checked

theorem rawFrame00Block4219_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block4219=true := by decide +kernel
theorem rawFrame00Block4219_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block4219=true := adjacent_block_sound 0 (by decide) rawFrame00Block4219 rawFrame00Block4219_adjacent_checked
theorem rawFrame00Block4219_size_checked : (rawFrame00Block4219.size==256)=true := by decide +kernel
theorem rawFrame00Block4219_boundary_checked : decide (rawFrame00Block4218[rawFrame00Block4218.size-1]!.singletonWord < rawFrame00Block4219[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block4219_checked

theorem rawFrame00Block4220_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block4220=true := by decide +kernel
theorem rawFrame00Block4220_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block4220=true := adjacent_block_sound 0 (by decide) rawFrame00Block4220 rawFrame00Block4220_adjacent_checked
theorem rawFrame00Block4220_size_checked : (rawFrame00Block4220.size==256)=true := by decide +kernel
theorem rawFrame00Block4220_boundary_checked : decide (rawFrame00Block4219[rawFrame00Block4219.size-1]!.singletonWord < rawFrame00Block4220[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block4220_checked

theorem rawFrame00Block4221_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block4221=true := by decide +kernel
theorem rawFrame00Block4221_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block4221=true := adjacent_block_sound 0 (by decide) rawFrame00Block4221 rawFrame00Block4221_adjacent_checked
theorem rawFrame00Block4221_size_checked : (rawFrame00Block4221.size==256)=true := by decide +kernel
theorem rawFrame00Block4221_boundary_checked : decide (rawFrame00Block4220[rawFrame00Block4220.size-1]!.singletonWord < rawFrame00Block4221[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block4221_checked

theorem rawFrame00Block4222_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block4222=true := by decide +kernel
theorem rawFrame00Block4222_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block4222=true := adjacent_block_sound 0 (by decide) rawFrame00Block4222 rawFrame00Block4222_adjacent_checked
theorem rawFrame00Block4222_size_checked : (rawFrame00Block4222.size==256)=true := by decide +kernel
theorem rawFrame00Block4222_boundary_checked : decide (rawFrame00Block4221[rawFrame00Block4221.size-1]!.singletonWord < rawFrame00Block4222[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block4222_checked

theorem rawFrame00Block4223_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block4223=true := by decide +kernel
theorem rawFrame00Block4223_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block4223=true := adjacent_block_sound 0 (by decide) rawFrame00Block4223 rawFrame00Block4223_adjacent_checked
theorem rawFrame00Block4223_size_checked : (rawFrame00Block4223.size==256)=true := by decide +kernel
theorem rawFrame00Block4223_boundary_checked : decide (rawFrame00Block4222[rawFrame00Block4222.size-1]!.singletonWord < rawFrame00Block4223[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block4223_checked

end TanukiP62.RawSyndromeCover.CertificateData
