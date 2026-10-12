import P_6_2.output_graph_raw_syndrome_cover_verification.Frame00Part101
import P_6_2.output_graph_raw_syndrome_cover_verification.Frames
import P_6_2.output_graph_raw_syndrome_cover_verification.NormalizedTargets
import P_6_2.output_graph_raw_syndrome_cover_verification.Checks
import P_6_2.output_graph_raw_syndrome_cover_verification.AdjacentListEvaluation
import P_6_2.output_graph_raw_syndrome_cover_verification.Frame00Part100
namespace TanukiP62.RawSyndromeCover.CertificateData
open CoordinateSwapEvaluation
set_option maxHeartbeats 0
set_option maxRecDepth 100000

theorem rawFrame00Block3232_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block3232=true := by decide +kernel
theorem rawFrame00Block3232_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block3232=true := adjacent_block_sound 0 (by decide) rawFrame00Block3232 rawFrame00Block3232_adjacent_checked
theorem rawFrame00Block3232_size_checked : (rawFrame00Block3232.size==256)=true := by decide +kernel
theorem rawFrame00Block3232_boundary_checked : decide (rawFrame00Block3231[rawFrame00Block3231.size-1]!.singletonWord < rawFrame00Block3232[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block3232_checked

theorem rawFrame00Block3233_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block3233=true := by decide +kernel
theorem rawFrame00Block3233_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block3233=true := adjacent_block_sound 0 (by decide) rawFrame00Block3233 rawFrame00Block3233_adjacent_checked
theorem rawFrame00Block3233_size_checked : (rawFrame00Block3233.size==256)=true := by decide +kernel
theorem rawFrame00Block3233_boundary_checked : decide (rawFrame00Block3232[rawFrame00Block3232.size-1]!.singletonWord < rawFrame00Block3233[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block3233_checked

theorem rawFrame00Block3234_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block3234=true := by decide +kernel
theorem rawFrame00Block3234_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block3234=true := adjacent_block_sound 0 (by decide) rawFrame00Block3234 rawFrame00Block3234_adjacent_checked
theorem rawFrame00Block3234_size_checked : (rawFrame00Block3234.size==256)=true := by decide +kernel
theorem rawFrame00Block3234_boundary_checked : decide (rawFrame00Block3233[rawFrame00Block3233.size-1]!.singletonWord < rawFrame00Block3234[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block3234_checked

theorem rawFrame00Block3235_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block3235=true := by decide +kernel
theorem rawFrame00Block3235_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block3235=true := adjacent_block_sound 0 (by decide) rawFrame00Block3235 rawFrame00Block3235_adjacent_checked
theorem rawFrame00Block3235_size_checked : (rawFrame00Block3235.size==256)=true := by decide +kernel
theorem rawFrame00Block3235_boundary_checked : decide (rawFrame00Block3234[rawFrame00Block3234.size-1]!.singletonWord < rawFrame00Block3235[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block3235_checked

theorem rawFrame00Block3236_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block3236=true := by decide +kernel
theorem rawFrame00Block3236_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block3236=true := adjacent_block_sound 0 (by decide) rawFrame00Block3236 rawFrame00Block3236_adjacent_checked
theorem rawFrame00Block3236_size_checked : (rawFrame00Block3236.size==256)=true := by decide +kernel
theorem rawFrame00Block3236_boundary_checked : decide (rawFrame00Block3235[rawFrame00Block3235.size-1]!.singletonWord < rawFrame00Block3236[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block3236_checked

theorem rawFrame00Block3237_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block3237=true := by decide +kernel
theorem rawFrame00Block3237_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block3237=true := adjacent_block_sound 0 (by decide) rawFrame00Block3237 rawFrame00Block3237_adjacent_checked
theorem rawFrame00Block3237_size_checked : (rawFrame00Block3237.size==256)=true := by decide +kernel
theorem rawFrame00Block3237_boundary_checked : decide (rawFrame00Block3236[rawFrame00Block3236.size-1]!.singletonWord < rawFrame00Block3237[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block3237_checked

theorem rawFrame00Block3238_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block3238=true := by decide +kernel
theorem rawFrame00Block3238_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block3238=true := adjacent_block_sound 0 (by decide) rawFrame00Block3238 rawFrame00Block3238_adjacent_checked
theorem rawFrame00Block3238_size_checked : (rawFrame00Block3238.size==256)=true := by decide +kernel
theorem rawFrame00Block3238_boundary_checked : decide (rawFrame00Block3237[rawFrame00Block3237.size-1]!.singletonWord < rawFrame00Block3238[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block3238_checked

theorem rawFrame00Block3239_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block3239=true := by decide +kernel
theorem rawFrame00Block3239_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block3239=true := adjacent_block_sound 0 (by decide) rawFrame00Block3239 rawFrame00Block3239_adjacent_checked
theorem rawFrame00Block3239_size_checked : (rawFrame00Block3239.size==256)=true := by decide +kernel
theorem rawFrame00Block3239_boundary_checked : decide (rawFrame00Block3238[rawFrame00Block3238.size-1]!.singletonWord < rawFrame00Block3239[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block3239_checked

theorem rawFrame00Block3240_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block3240=true := by decide +kernel
theorem rawFrame00Block3240_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block3240=true := adjacent_block_sound 0 (by decide) rawFrame00Block3240 rawFrame00Block3240_adjacent_checked
theorem rawFrame00Block3240_size_checked : (rawFrame00Block3240.size==256)=true := by decide +kernel
theorem rawFrame00Block3240_boundary_checked : decide (rawFrame00Block3239[rawFrame00Block3239.size-1]!.singletonWord < rawFrame00Block3240[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block3240_checked

theorem rawFrame00Block3241_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block3241=true := by decide +kernel
theorem rawFrame00Block3241_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block3241=true := adjacent_block_sound 0 (by decide) rawFrame00Block3241 rawFrame00Block3241_adjacent_checked
theorem rawFrame00Block3241_size_checked : (rawFrame00Block3241.size==256)=true := by decide +kernel
theorem rawFrame00Block3241_boundary_checked : decide (rawFrame00Block3240[rawFrame00Block3240.size-1]!.singletonWord < rawFrame00Block3241[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block3241_checked

theorem rawFrame00Block3242_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block3242=true := by decide +kernel
theorem rawFrame00Block3242_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block3242=true := adjacent_block_sound 0 (by decide) rawFrame00Block3242 rawFrame00Block3242_adjacent_checked
theorem rawFrame00Block3242_size_checked : (rawFrame00Block3242.size==256)=true := by decide +kernel
theorem rawFrame00Block3242_boundary_checked : decide (rawFrame00Block3241[rawFrame00Block3241.size-1]!.singletonWord < rawFrame00Block3242[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block3242_checked

theorem rawFrame00Block3243_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block3243=true := by decide +kernel
theorem rawFrame00Block3243_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block3243=true := adjacent_block_sound 0 (by decide) rawFrame00Block3243 rawFrame00Block3243_adjacent_checked
theorem rawFrame00Block3243_size_checked : (rawFrame00Block3243.size==256)=true := by decide +kernel
theorem rawFrame00Block3243_boundary_checked : decide (rawFrame00Block3242[rawFrame00Block3242.size-1]!.singletonWord < rawFrame00Block3243[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block3243_checked

theorem rawFrame00Block3244_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block3244=true := by decide +kernel
theorem rawFrame00Block3244_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block3244=true := adjacent_block_sound 0 (by decide) rawFrame00Block3244 rawFrame00Block3244_adjacent_checked
theorem rawFrame00Block3244_size_checked : (rawFrame00Block3244.size==256)=true := by decide +kernel
theorem rawFrame00Block3244_boundary_checked : decide (rawFrame00Block3243[rawFrame00Block3243.size-1]!.singletonWord < rawFrame00Block3244[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block3244_checked

theorem rawFrame00Block3245_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block3245=true := by decide +kernel
theorem rawFrame00Block3245_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block3245=true := adjacent_block_sound 0 (by decide) rawFrame00Block3245 rawFrame00Block3245_adjacent_checked
theorem rawFrame00Block3245_size_checked : (rawFrame00Block3245.size==256)=true := by decide +kernel
theorem rawFrame00Block3245_boundary_checked : decide (rawFrame00Block3244[rawFrame00Block3244.size-1]!.singletonWord < rawFrame00Block3245[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block3245_checked

theorem rawFrame00Block3246_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block3246=true := by decide +kernel
theorem rawFrame00Block3246_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block3246=true := adjacent_block_sound 0 (by decide) rawFrame00Block3246 rawFrame00Block3246_adjacent_checked
theorem rawFrame00Block3246_size_checked : (rawFrame00Block3246.size==256)=true := by decide +kernel
theorem rawFrame00Block3246_boundary_checked : decide (rawFrame00Block3245[rawFrame00Block3245.size-1]!.singletonWord < rawFrame00Block3246[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block3246_checked

theorem rawFrame00Block3247_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block3247=true := by decide +kernel
theorem rawFrame00Block3247_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block3247=true := adjacent_block_sound 0 (by decide) rawFrame00Block3247 rawFrame00Block3247_adjacent_checked
theorem rawFrame00Block3247_size_checked : (rawFrame00Block3247.size==256)=true := by decide +kernel
theorem rawFrame00Block3247_boundary_checked : decide (rawFrame00Block3246[rawFrame00Block3246.size-1]!.singletonWord < rawFrame00Block3247[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block3247_checked

theorem rawFrame00Block3248_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block3248=true := by decide +kernel
theorem rawFrame00Block3248_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block3248=true := adjacent_block_sound 0 (by decide) rawFrame00Block3248 rawFrame00Block3248_adjacent_checked
theorem rawFrame00Block3248_size_checked : (rawFrame00Block3248.size==256)=true := by decide +kernel
theorem rawFrame00Block3248_boundary_checked : decide (rawFrame00Block3247[rawFrame00Block3247.size-1]!.singletonWord < rawFrame00Block3248[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block3248_checked

theorem rawFrame00Block3249_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block3249=true := by decide +kernel
theorem rawFrame00Block3249_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block3249=true := adjacent_block_sound 0 (by decide) rawFrame00Block3249 rawFrame00Block3249_adjacent_checked
theorem rawFrame00Block3249_size_checked : (rawFrame00Block3249.size==256)=true := by decide +kernel
theorem rawFrame00Block3249_boundary_checked : decide (rawFrame00Block3248[rawFrame00Block3248.size-1]!.singletonWord < rawFrame00Block3249[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block3249_checked

theorem rawFrame00Block3250_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block3250=true := by decide +kernel
theorem rawFrame00Block3250_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block3250=true := adjacent_block_sound 0 (by decide) rawFrame00Block3250 rawFrame00Block3250_adjacent_checked
theorem rawFrame00Block3250_size_checked : (rawFrame00Block3250.size==256)=true := by decide +kernel
theorem rawFrame00Block3250_boundary_checked : decide (rawFrame00Block3249[rawFrame00Block3249.size-1]!.singletonWord < rawFrame00Block3250[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block3250_checked

theorem rawFrame00Block3251_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block3251=true := by decide +kernel
theorem rawFrame00Block3251_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block3251=true := adjacent_block_sound 0 (by decide) rawFrame00Block3251 rawFrame00Block3251_adjacent_checked
theorem rawFrame00Block3251_size_checked : (rawFrame00Block3251.size==256)=true := by decide +kernel
theorem rawFrame00Block3251_boundary_checked : decide (rawFrame00Block3250[rawFrame00Block3250.size-1]!.singletonWord < rawFrame00Block3251[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block3251_checked

theorem rawFrame00Block3252_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block3252=true := by decide +kernel
theorem rawFrame00Block3252_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block3252=true := adjacent_block_sound 0 (by decide) rawFrame00Block3252 rawFrame00Block3252_adjacent_checked
theorem rawFrame00Block3252_size_checked : (rawFrame00Block3252.size==256)=true := by decide +kernel
theorem rawFrame00Block3252_boundary_checked : decide (rawFrame00Block3251[rawFrame00Block3251.size-1]!.singletonWord < rawFrame00Block3252[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block3252_checked

theorem rawFrame00Block3253_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block3253=true := by decide +kernel
theorem rawFrame00Block3253_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block3253=true := adjacent_block_sound 0 (by decide) rawFrame00Block3253 rawFrame00Block3253_adjacent_checked
theorem rawFrame00Block3253_size_checked : (rawFrame00Block3253.size==256)=true := by decide +kernel
theorem rawFrame00Block3253_boundary_checked : decide (rawFrame00Block3252[rawFrame00Block3252.size-1]!.singletonWord < rawFrame00Block3253[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block3253_checked

theorem rawFrame00Block3254_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block3254=true := by decide +kernel
theorem rawFrame00Block3254_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block3254=true := adjacent_block_sound 0 (by decide) rawFrame00Block3254 rawFrame00Block3254_adjacent_checked
theorem rawFrame00Block3254_size_checked : (rawFrame00Block3254.size==256)=true := by decide +kernel
theorem rawFrame00Block3254_boundary_checked : decide (rawFrame00Block3253[rawFrame00Block3253.size-1]!.singletonWord < rawFrame00Block3254[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block3254_checked

theorem rawFrame00Block3255_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block3255=true := by decide +kernel
theorem rawFrame00Block3255_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block3255=true := adjacent_block_sound 0 (by decide) rawFrame00Block3255 rawFrame00Block3255_adjacent_checked
theorem rawFrame00Block3255_size_checked : (rawFrame00Block3255.size==256)=true := by decide +kernel
theorem rawFrame00Block3255_boundary_checked : decide (rawFrame00Block3254[rawFrame00Block3254.size-1]!.singletonWord < rawFrame00Block3255[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block3255_checked

theorem rawFrame00Block3256_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block3256=true := by decide +kernel
theorem rawFrame00Block3256_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block3256=true := adjacent_block_sound 0 (by decide) rawFrame00Block3256 rawFrame00Block3256_adjacent_checked
theorem rawFrame00Block3256_size_checked : (rawFrame00Block3256.size==256)=true := by decide +kernel
theorem rawFrame00Block3256_boundary_checked : decide (rawFrame00Block3255[rawFrame00Block3255.size-1]!.singletonWord < rawFrame00Block3256[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block3256_checked

theorem rawFrame00Block3257_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block3257=true := by decide +kernel
theorem rawFrame00Block3257_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block3257=true := adjacent_block_sound 0 (by decide) rawFrame00Block3257 rawFrame00Block3257_adjacent_checked
theorem rawFrame00Block3257_size_checked : (rawFrame00Block3257.size==256)=true := by decide +kernel
theorem rawFrame00Block3257_boundary_checked : decide (rawFrame00Block3256[rawFrame00Block3256.size-1]!.singletonWord < rawFrame00Block3257[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block3257_checked

theorem rawFrame00Block3258_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block3258=true := by decide +kernel
theorem rawFrame00Block3258_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block3258=true := adjacent_block_sound 0 (by decide) rawFrame00Block3258 rawFrame00Block3258_adjacent_checked
theorem rawFrame00Block3258_size_checked : (rawFrame00Block3258.size==256)=true := by decide +kernel
theorem rawFrame00Block3258_boundary_checked : decide (rawFrame00Block3257[rawFrame00Block3257.size-1]!.singletonWord < rawFrame00Block3258[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block3258_checked

theorem rawFrame00Block3259_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block3259=true := by decide +kernel
theorem rawFrame00Block3259_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block3259=true := adjacent_block_sound 0 (by decide) rawFrame00Block3259 rawFrame00Block3259_adjacent_checked
theorem rawFrame00Block3259_size_checked : (rawFrame00Block3259.size==256)=true := by decide +kernel
theorem rawFrame00Block3259_boundary_checked : decide (rawFrame00Block3258[rawFrame00Block3258.size-1]!.singletonWord < rawFrame00Block3259[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block3259_checked

theorem rawFrame00Block3260_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block3260=true := by decide +kernel
theorem rawFrame00Block3260_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block3260=true := adjacent_block_sound 0 (by decide) rawFrame00Block3260 rawFrame00Block3260_adjacent_checked
theorem rawFrame00Block3260_size_checked : (rawFrame00Block3260.size==256)=true := by decide +kernel
theorem rawFrame00Block3260_boundary_checked : decide (rawFrame00Block3259[rawFrame00Block3259.size-1]!.singletonWord < rawFrame00Block3260[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block3260_checked

theorem rawFrame00Block3261_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block3261=true := by decide +kernel
theorem rawFrame00Block3261_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block3261=true := adjacent_block_sound 0 (by decide) rawFrame00Block3261 rawFrame00Block3261_adjacent_checked
theorem rawFrame00Block3261_size_checked : (rawFrame00Block3261.size==256)=true := by decide +kernel
theorem rawFrame00Block3261_boundary_checked : decide (rawFrame00Block3260[rawFrame00Block3260.size-1]!.singletonWord < rawFrame00Block3261[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block3261_checked

theorem rawFrame00Block3262_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block3262=true := by decide +kernel
theorem rawFrame00Block3262_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block3262=true := adjacent_block_sound 0 (by decide) rawFrame00Block3262 rawFrame00Block3262_adjacent_checked
theorem rawFrame00Block3262_size_checked : (rawFrame00Block3262.size==256)=true := by decide +kernel
theorem rawFrame00Block3262_boundary_checked : decide (rawFrame00Block3261[rawFrame00Block3261.size-1]!.singletonWord < rawFrame00Block3262[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block3262_checked

theorem rawFrame00Block3263_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block3263=true := by decide +kernel
theorem rawFrame00Block3263_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block3263=true := adjacent_block_sound 0 (by decide) rawFrame00Block3263 rawFrame00Block3263_adjacent_checked
theorem rawFrame00Block3263_size_checked : (rawFrame00Block3263.size==256)=true := by decide +kernel
theorem rawFrame00Block3263_boundary_checked : decide (rawFrame00Block3262[rawFrame00Block3262.size-1]!.singletonWord < rawFrame00Block3263[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block3263_checked

end TanukiP62.RawSyndromeCover.CertificateData
