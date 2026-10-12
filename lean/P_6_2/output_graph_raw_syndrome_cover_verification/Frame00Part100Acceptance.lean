import P_6_2.output_graph_raw_syndrome_cover_verification.Frame00Part100
import P_6_2.output_graph_raw_syndrome_cover_verification.Frames
import P_6_2.output_graph_raw_syndrome_cover_verification.NormalizedTargets
import P_6_2.output_graph_raw_syndrome_cover_verification.Checks
import P_6_2.output_graph_raw_syndrome_cover_verification.AdjacentListEvaluation
import P_6_2.output_graph_raw_syndrome_cover_verification.Frame00Part099
namespace TanukiP62.RawSyndromeCover.CertificateData
open CoordinateSwapEvaluation
set_option maxHeartbeats 0
set_option maxRecDepth 100000

theorem rawFrame00Block3200_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block3200=true := by decide +kernel
theorem rawFrame00Block3200_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block3200=true := adjacent_block_sound 0 (by decide) rawFrame00Block3200 rawFrame00Block3200_adjacent_checked
theorem rawFrame00Block3200_size_checked : (rawFrame00Block3200.size==256)=true := by decide +kernel
theorem rawFrame00Block3200_boundary_checked : decide (rawFrame00Block3199[rawFrame00Block3199.size-1]!.singletonWord < rawFrame00Block3200[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block3200_checked

theorem rawFrame00Block3201_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block3201=true := by decide +kernel
theorem rawFrame00Block3201_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block3201=true := adjacent_block_sound 0 (by decide) rawFrame00Block3201 rawFrame00Block3201_adjacent_checked
theorem rawFrame00Block3201_size_checked : (rawFrame00Block3201.size==256)=true := by decide +kernel
theorem rawFrame00Block3201_boundary_checked : decide (rawFrame00Block3200[rawFrame00Block3200.size-1]!.singletonWord < rawFrame00Block3201[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block3201_checked

theorem rawFrame00Block3202_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block3202=true := by decide +kernel
theorem rawFrame00Block3202_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block3202=true := adjacent_block_sound 0 (by decide) rawFrame00Block3202 rawFrame00Block3202_adjacent_checked
theorem rawFrame00Block3202_size_checked : (rawFrame00Block3202.size==256)=true := by decide +kernel
theorem rawFrame00Block3202_boundary_checked : decide (rawFrame00Block3201[rawFrame00Block3201.size-1]!.singletonWord < rawFrame00Block3202[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block3202_checked

theorem rawFrame00Block3203_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block3203=true := by decide +kernel
theorem rawFrame00Block3203_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block3203=true := adjacent_block_sound 0 (by decide) rawFrame00Block3203 rawFrame00Block3203_adjacent_checked
theorem rawFrame00Block3203_size_checked : (rawFrame00Block3203.size==256)=true := by decide +kernel
theorem rawFrame00Block3203_boundary_checked : decide (rawFrame00Block3202[rawFrame00Block3202.size-1]!.singletonWord < rawFrame00Block3203[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block3203_checked

theorem rawFrame00Block3204_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block3204=true := by decide +kernel
theorem rawFrame00Block3204_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block3204=true := adjacent_block_sound 0 (by decide) rawFrame00Block3204 rawFrame00Block3204_adjacent_checked
theorem rawFrame00Block3204_size_checked : (rawFrame00Block3204.size==256)=true := by decide +kernel
theorem rawFrame00Block3204_boundary_checked : decide (rawFrame00Block3203[rawFrame00Block3203.size-1]!.singletonWord < rawFrame00Block3204[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block3204_checked

theorem rawFrame00Block3205_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block3205=true := by decide +kernel
theorem rawFrame00Block3205_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block3205=true := adjacent_block_sound 0 (by decide) rawFrame00Block3205 rawFrame00Block3205_adjacent_checked
theorem rawFrame00Block3205_size_checked : (rawFrame00Block3205.size==256)=true := by decide +kernel
theorem rawFrame00Block3205_boundary_checked : decide (rawFrame00Block3204[rawFrame00Block3204.size-1]!.singletonWord < rawFrame00Block3205[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block3205_checked

theorem rawFrame00Block3206_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block3206=true := by decide +kernel
theorem rawFrame00Block3206_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block3206=true := adjacent_block_sound 0 (by decide) rawFrame00Block3206 rawFrame00Block3206_adjacent_checked
theorem rawFrame00Block3206_size_checked : (rawFrame00Block3206.size==256)=true := by decide +kernel
theorem rawFrame00Block3206_boundary_checked : decide (rawFrame00Block3205[rawFrame00Block3205.size-1]!.singletonWord < rawFrame00Block3206[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block3206_checked

theorem rawFrame00Block3207_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block3207=true := by decide +kernel
theorem rawFrame00Block3207_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block3207=true := adjacent_block_sound 0 (by decide) rawFrame00Block3207 rawFrame00Block3207_adjacent_checked
theorem rawFrame00Block3207_size_checked : (rawFrame00Block3207.size==256)=true := by decide +kernel
theorem rawFrame00Block3207_boundary_checked : decide (rawFrame00Block3206[rawFrame00Block3206.size-1]!.singletonWord < rawFrame00Block3207[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block3207_checked

theorem rawFrame00Block3208_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block3208=true := by decide +kernel
theorem rawFrame00Block3208_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block3208=true := adjacent_block_sound 0 (by decide) rawFrame00Block3208 rawFrame00Block3208_adjacent_checked
theorem rawFrame00Block3208_size_checked : (rawFrame00Block3208.size==256)=true := by decide +kernel
theorem rawFrame00Block3208_boundary_checked : decide (rawFrame00Block3207[rawFrame00Block3207.size-1]!.singletonWord < rawFrame00Block3208[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block3208_checked

theorem rawFrame00Block3209_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block3209=true := by decide +kernel
theorem rawFrame00Block3209_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block3209=true := adjacent_block_sound 0 (by decide) rawFrame00Block3209 rawFrame00Block3209_adjacent_checked
theorem rawFrame00Block3209_size_checked : (rawFrame00Block3209.size==256)=true := by decide +kernel
theorem rawFrame00Block3209_boundary_checked : decide (rawFrame00Block3208[rawFrame00Block3208.size-1]!.singletonWord < rawFrame00Block3209[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block3209_checked

theorem rawFrame00Block3210_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block3210=true := by decide +kernel
theorem rawFrame00Block3210_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block3210=true := adjacent_block_sound 0 (by decide) rawFrame00Block3210 rawFrame00Block3210_adjacent_checked
theorem rawFrame00Block3210_size_checked : (rawFrame00Block3210.size==256)=true := by decide +kernel
theorem rawFrame00Block3210_boundary_checked : decide (rawFrame00Block3209[rawFrame00Block3209.size-1]!.singletonWord < rawFrame00Block3210[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block3210_checked

theorem rawFrame00Block3211_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block3211=true := by decide +kernel
theorem rawFrame00Block3211_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block3211=true := adjacent_block_sound 0 (by decide) rawFrame00Block3211 rawFrame00Block3211_adjacent_checked
theorem rawFrame00Block3211_size_checked : (rawFrame00Block3211.size==256)=true := by decide +kernel
theorem rawFrame00Block3211_boundary_checked : decide (rawFrame00Block3210[rawFrame00Block3210.size-1]!.singletonWord < rawFrame00Block3211[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block3211_checked

theorem rawFrame00Block3212_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block3212=true := by decide +kernel
theorem rawFrame00Block3212_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block3212=true := adjacent_block_sound 0 (by decide) rawFrame00Block3212 rawFrame00Block3212_adjacent_checked
theorem rawFrame00Block3212_size_checked : (rawFrame00Block3212.size==256)=true := by decide +kernel
theorem rawFrame00Block3212_boundary_checked : decide (rawFrame00Block3211[rawFrame00Block3211.size-1]!.singletonWord < rawFrame00Block3212[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block3212_checked

theorem rawFrame00Block3213_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block3213=true := by decide +kernel
theorem rawFrame00Block3213_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block3213=true := adjacent_block_sound 0 (by decide) rawFrame00Block3213 rawFrame00Block3213_adjacent_checked
theorem rawFrame00Block3213_size_checked : (rawFrame00Block3213.size==256)=true := by decide +kernel
theorem rawFrame00Block3213_boundary_checked : decide (rawFrame00Block3212[rawFrame00Block3212.size-1]!.singletonWord < rawFrame00Block3213[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block3213_checked

theorem rawFrame00Block3214_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block3214=true := by decide +kernel
theorem rawFrame00Block3214_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block3214=true := adjacent_block_sound 0 (by decide) rawFrame00Block3214 rawFrame00Block3214_adjacent_checked
theorem rawFrame00Block3214_size_checked : (rawFrame00Block3214.size==256)=true := by decide +kernel
theorem rawFrame00Block3214_boundary_checked : decide (rawFrame00Block3213[rawFrame00Block3213.size-1]!.singletonWord < rawFrame00Block3214[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block3214_checked

theorem rawFrame00Block3215_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block3215=true := by decide +kernel
theorem rawFrame00Block3215_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block3215=true := adjacent_block_sound 0 (by decide) rawFrame00Block3215 rawFrame00Block3215_adjacent_checked
theorem rawFrame00Block3215_size_checked : (rawFrame00Block3215.size==256)=true := by decide +kernel
theorem rawFrame00Block3215_boundary_checked : decide (rawFrame00Block3214[rawFrame00Block3214.size-1]!.singletonWord < rawFrame00Block3215[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block3215_checked

theorem rawFrame00Block3216_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block3216=true := by decide +kernel
theorem rawFrame00Block3216_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block3216=true := adjacent_block_sound 0 (by decide) rawFrame00Block3216 rawFrame00Block3216_adjacent_checked
theorem rawFrame00Block3216_size_checked : (rawFrame00Block3216.size==256)=true := by decide +kernel
theorem rawFrame00Block3216_boundary_checked : decide (rawFrame00Block3215[rawFrame00Block3215.size-1]!.singletonWord < rawFrame00Block3216[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block3216_checked

theorem rawFrame00Block3217_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block3217=true := by decide +kernel
theorem rawFrame00Block3217_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block3217=true := adjacent_block_sound 0 (by decide) rawFrame00Block3217 rawFrame00Block3217_adjacent_checked
theorem rawFrame00Block3217_size_checked : (rawFrame00Block3217.size==256)=true := by decide +kernel
theorem rawFrame00Block3217_boundary_checked : decide (rawFrame00Block3216[rawFrame00Block3216.size-1]!.singletonWord < rawFrame00Block3217[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block3217_checked

theorem rawFrame00Block3218_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block3218=true := by decide +kernel
theorem rawFrame00Block3218_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block3218=true := adjacent_block_sound 0 (by decide) rawFrame00Block3218 rawFrame00Block3218_adjacent_checked
theorem rawFrame00Block3218_size_checked : (rawFrame00Block3218.size==256)=true := by decide +kernel
theorem rawFrame00Block3218_boundary_checked : decide (rawFrame00Block3217[rawFrame00Block3217.size-1]!.singletonWord < rawFrame00Block3218[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block3218_checked

theorem rawFrame00Block3219_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block3219=true := by decide +kernel
theorem rawFrame00Block3219_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block3219=true := adjacent_block_sound 0 (by decide) rawFrame00Block3219 rawFrame00Block3219_adjacent_checked
theorem rawFrame00Block3219_size_checked : (rawFrame00Block3219.size==256)=true := by decide +kernel
theorem rawFrame00Block3219_boundary_checked : decide (rawFrame00Block3218[rawFrame00Block3218.size-1]!.singletonWord < rawFrame00Block3219[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block3219_checked

theorem rawFrame00Block3220_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block3220=true := by decide +kernel
theorem rawFrame00Block3220_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block3220=true := adjacent_block_sound 0 (by decide) rawFrame00Block3220 rawFrame00Block3220_adjacent_checked
theorem rawFrame00Block3220_size_checked : (rawFrame00Block3220.size==256)=true := by decide +kernel
theorem rawFrame00Block3220_boundary_checked : decide (rawFrame00Block3219[rawFrame00Block3219.size-1]!.singletonWord < rawFrame00Block3220[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block3220_checked

theorem rawFrame00Block3221_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block3221=true := by decide +kernel
theorem rawFrame00Block3221_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block3221=true := adjacent_block_sound 0 (by decide) rawFrame00Block3221 rawFrame00Block3221_adjacent_checked
theorem rawFrame00Block3221_size_checked : (rawFrame00Block3221.size==256)=true := by decide +kernel
theorem rawFrame00Block3221_boundary_checked : decide (rawFrame00Block3220[rawFrame00Block3220.size-1]!.singletonWord < rawFrame00Block3221[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block3221_checked

theorem rawFrame00Block3222_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block3222=true := by decide +kernel
theorem rawFrame00Block3222_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block3222=true := adjacent_block_sound 0 (by decide) rawFrame00Block3222 rawFrame00Block3222_adjacent_checked
theorem rawFrame00Block3222_size_checked : (rawFrame00Block3222.size==256)=true := by decide +kernel
theorem rawFrame00Block3222_boundary_checked : decide (rawFrame00Block3221[rawFrame00Block3221.size-1]!.singletonWord < rawFrame00Block3222[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block3222_checked

theorem rawFrame00Block3223_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block3223=true := by decide +kernel
theorem rawFrame00Block3223_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block3223=true := adjacent_block_sound 0 (by decide) rawFrame00Block3223 rawFrame00Block3223_adjacent_checked
theorem rawFrame00Block3223_size_checked : (rawFrame00Block3223.size==256)=true := by decide +kernel
theorem rawFrame00Block3223_boundary_checked : decide (rawFrame00Block3222[rawFrame00Block3222.size-1]!.singletonWord < rawFrame00Block3223[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block3223_checked

theorem rawFrame00Block3224_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block3224=true := by decide +kernel
theorem rawFrame00Block3224_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block3224=true := adjacent_block_sound 0 (by decide) rawFrame00Block3224 rawFrame00Block3224_adjacent_checked
theorem rawFrame00Block3224_size_checked : (rawFrame00Block3224.size==256)=true := by decide +kernel
theorem rawFrame00Block3224_boundary_checked : decide (rawFrame00Block3223[rawFrame00Block3223.size-1]!.singletonWord < rawFrame00Block3224[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block3224_checked

theorem rawFrame00Block3225_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block3225=true := by decide +kernel
theorem rawFrame00Block3225_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block3225=true := adjacent_block_sound 0 (by decide) rawFrame00Block3225 rawFrame00Block3225_adjacent_checked
theorem rawFrame00Block3225_size_checked : (rawFrame00Block3225.size==256)=true := by decide +kernel
theorem rawFrame00Block3225_boundary_checked : decide (rawFrame00Block3224[rawFrame00Block3224.size-1]!.singletonWord < rawFrame00Block3225[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block3225_checked

theorem rawFrame00Block3226_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block3226=true := by decide +kernel
theorem rawFrame00Block3226_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block3226=true := adjacent_block_sound 0 (by decide) rawFrame00Block3226 rawFrame00Block3226_adjacent_checked
theorem rawFrame00Block3226_size_checked : (rawFrame00Block3226.size==256)=true := by decide +kernel
theorem rawFrame00Block3226_boundary_checked : decide (rawFrame00Block3225[rawFrame00Block3225.size-1]!.singletonWord < rawFrame00Block3226[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block3226_checked

theorem rawFrame00Block3227_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block3227=true := by decide +kernel
theorem rawFrame00Block3227_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block3227=true := adjacent_block_sound 0 (by decide) rawFrame00Block3227 rawFrame00Block3227_adjacent_checked
theorem rawFrame00Block3227_size_checked : (rawFrame00Block3227.size==256)=true := by decide +kernel
theorem rawFrame00Block3227_boundary_checked : decide (rawFrame00Block3226[rawFrame00Block3226.size-1]!.singletonWord < rawFrame00Block3227[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block3227_checked

theorem rawFrame00Block3228_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block3228=true := by decide +kernel
theorem rawFrame00Block3228_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block3228=true := adjacent_block_sound 0 (by decide) rawFrame00Block3228 rawFrame00Block3228_adjacent_checked
theorem rawFrame00Block3228_size_checked : (rawFrame00Block3228.size==256)=true := by decide +kernel
theorem rawFrame00Block3228_boundary_checked : decide (rawFrame00Block3227[rawFrame00Block3227.size-1]!.singletonWord < rawFrame00Block3228[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block3228_checked

theorem rawFrame00Block3229_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block3229=true := by decide +kernel
theorem rawFrame00Block3229_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block3229=true := adjacent_block_sound 0 (by decide) rawFrame00Block3229 rawFrame00Block3229_adjacent_checked
theorem rawFrame00Block3229_size_checked : (rawFrame00Block3229.size==256)=true := by decide +kernel
theorem rawFrame00Block3229_boundary_checked : decide (rawFrame00Block3228[rawFrame00Block3228.size-1]!.singletonWord < rawFrame00Block3229[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block3229_checked

theorem rawFrame00Block3230_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block3230=true := by decide +kernel
theorem rawFrame00Block3230_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block3230=true := adjacent_block_sound 0 (by decide) rawFrame00Block3230 rawFrame00Block3230_adjacent_checked
theorem rawFrame00Block3230_size_checked : (rawFrame00Block3230.size==256)=true := by decide +kernel
theorem rawFrame00Block3230_boundary_checked : decide (rawFrame00Block3229[rawFrame00Block3229.size-1]!.singletonWord < rawFrame00Block3230[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block3230_checked

theorem rawFrame00Block3231_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block3231=true := by decide +kernel
theorem rawFrame00Block3231_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block3231=true := adjacent_block_sound 0 (by decide) rawFrame00Block3231 rawFrame00Block3231_adjacent_checked
theorem rawFrame00Block3231_size_checked : (rawFrame00Block3231.size==256)=true := by decide +kernel
theorem rawFrame00Block3231_boundary_checked : decide (rawFrame00Block3230[rawFrame00Block3230.size-1]!.singletonWord < rawFrame00Block3231[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block3231_checked

end TanukiP62.RawSyndromeCover.CertificateData
