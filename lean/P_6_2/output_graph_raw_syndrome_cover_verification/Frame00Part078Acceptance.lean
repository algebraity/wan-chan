import P_6_2.output_graph_raw_syndrome_cover_verification.Frame00Part078
import P_6_2.output_graph_raw_syndrome_cover_verification.Frames
import P_6_2.output_graph_raw_syndrome_cover_verification.NormalizedTargets
import P_6_2.output_graph_raw_syndrome_cover_verification.Checks
import P_6_2.output_graph_raw_syndrome_cover_verification.AdjacentListEvaluation
import P_6_2.output_graph_raw_syndrome_cover_verification.Frame00Part077
namespace TanukiP62.RawSyndromeCover.CertificateData
open CoordinateSwapEvaluation
set_option maxHeartbeats 0
set_option maxRecDepth 100000

theorem rawFrame00Block2496_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block2496=true := by decide +kernel
theorem rawFrame00Block2496_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block2496=true := adjacent_block_sound 0 (by decide) rawFrame00Block2496 rawFrame00Block2496_adjacent_checked
theorem rawFrame00Block2496_size_checked : (rawFrame00Block2496.size==256)=true := by decide +kernel
theorem rawFrame00Block2496_boundary_checked : decide (rawFrame00Block2495[rawFrame00Block2495.size-1]!.singletonWord < rawFrame00Block2496[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block2496_checked

theorem rawFrame00Block2497_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block2497=true := by decide +kernel
theorem rawFrame00Block2497_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block2497=true := adjacent_block_sound 0 (by decide) rawFrame00Block2497 rawFrame00Block2497_adjacent_checked
theorem rawFrame00Block2497_size_checked : (rawFrame00Block2497.size==256)=true := by decide +kernel
theorem rawFrame00Block2497_boundary_checked : decide (rawFrame00Block2496[rawFrame00Block2496.size-1]!.singletonWord < rawFrame00Block2497[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block2497_checked

theorem rawFrame00Block2498_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block2498=true := by decide +kernel
theorem rawFrame00Block2498_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block2498=true := adjacent_block_sound 0 (by decide) rawFrame00Block2498 rawFrame00Block2498_adjacent_checked
theorem rawFrame00Block2498_size_checked : (rawFrame00Block2498.size==256)=true := by decide +kernel
theorem rawFrame00Block2498_boundary_checked : decide (rawFrame00Block2497[rawFrame00Block2497.size-1]!.singletonWord < rawFrame00Block2498[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block2498_checked

theorem rawFrame00Block2499_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block2499=true := by decide +kernel
theorem rawFrame00Block2499_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block2499=true := adjacent_block_sound 0 (by decide) rawFrame00Block2499 rawFrame00Block2499_adjacent_checked
theorem rawFrame00Block2499_size_checked : (rawFrame00Block2499.size==256)=true := by decide +kernel
theorem rawFrame00Block2499_boundary_checked : decide (rawFrame00Block2498[rawFrame00Block2498.size-1]!.singletonWord < rawFrame00Block2499[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block2499_checked

theorem rawFrame00Block2500_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block2500=true := by decide +kernel
theorem rawFrame00Block2500_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block2500=true := adjacent_block_sound 0 (by decide) rawFrame00Block2500 rawFrame00Block2500_adjacent_checked
theorem rawFrame00Block2500_size_checked : (rawFrame00Block2500.size==256)=true := by decide +kernel
theorem rawFrame00Block2500_boundary_checked : decide (rawFrame00Block2499[rawFrame00Block2499.size-1]!.singletonWord < rawFrame00Block2500[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block2500_checked

theorem rawFrame00Block2501_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block2501=true := by decide +kernel
theorem rawFrame00Block2501_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block2501=true := adjacent_block_sound 0 (by decide) rawFrame00Block2501 rawFrame00Block2501_adjacent_checked
theorem rawFrame00Block2501_size_checked : (rawFrame00Block2501.size==256)=true := by decide +kernel
theorem rawFrame00Block2501_boundary_checked : decide (rawFrame00Block2500[rawFrame00Block2500.size-1]!.singletonWord < rawFrame00Block2501[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block2501_checked

theorem rawFrame00Block2502_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block2502=true := by decide +kernel
theorem rawFrame00Block2502_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block2502=true := adjacent_block_sound 0 (by decide) rawFrame00Block2502 rawFrame00Block2502_adjacent_checked
theorem rawFrame00Block2502_size_checked : (rawFrame00Block2502.size==256)=true := by decide +kernel
theorem rawFrame00Block2502_boundary_checked : decide (rawFrame00Block2501[rawFrame00Block2501.size-1]!.singletonWord < rawFrame00Block2502[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block2502_checked

theorem rawFrame00Block2503_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block2503=true := by decide +kernel
theorem rawFrame00Block2503_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block2503=true := adjacent_block_sound 0 (by decide) rawFrame00Block2503 rawFrame00Block2503_adjacent_checked
theorem rawFrame00Block2503_size_checked : (rawFrame00Block2503.size==256)=true := by decide +kernel
theorem rawFrame00Block2503_boundary_checked : decide (rawFrame00Block2502[rawFrame00Block2502.size-1]!.singletonWord < rawFrame00Block2503[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block2503_checked

theorem rawFrame00Block2504_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block2504=true := by decide +kernel
theorem rawFrame00Block2504_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block2504=true := adjacent_block_sound 0 (by decide) rawFrame00Block2504 rawFrame00Block2504_adjacent_checked
theorem rawFrame00Block2504_size_checked : (rawFrame00Block2504.size==256)=true := by decide +kernel
theorem rawFrame00Block2504_boundary_checked : decide (rawFrame00Block2503[rawFrame00Block2503.size-1]!.singletonWord < rawFrame00Block2504[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block2504_checked

theorem rawFrame00Block2505_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block2505=true := by decide +kernel
theorem rawFrame00Block2505_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block2505=true := adjacent_block_sound 0 (by decide) rawFrame00Block2505 rawFrame00Block2505_adjacent_checked
theorem rawFrame00Block2505_size_checked : (rawFrame00Block2505.size==256)=true := by decide +kernel
theorem rawFrame00Block2505_boundary_checked : decide (rawFrame00Block2504[rawFrame00Block2504.size-1]!.singletonWord < rawFrame00Block2505[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block2505_checked

theorem rawFrame00Block2506_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block2506=true := by decide +kernel
theorem rawFrame00Block2506_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block2506=true := adjacent_block_sound 0 (by decide) rawFrame00Block2506 rawFrame00Block2506_adjacent_checked
theorem rawFrame00Block2506_size_checked : (rawFrame00Block2506.size==256)=true := by decide +kernel
theorem rawFrame00Block2506_boundary_checked : decide (rawFrame00Block2505[rawFrame00Block2505.size-1]!.singletonWord < rawFrame00Block2506[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block2506_checked

theorem rawFrame00Block2507_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block2507=true := by decide +kernel
theorem rawFrame00Block2507_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block2507=true := adjacent_block_sound 0 (by decide) rawFrame00Block2507 rawFrame00Block2507_adjacent_checked
theorem rawFrame00Block2507_size_checked : (rawFrame00Block2507.size==256)=true := by decide +kernel
theorem rawFrame00Block2507_boundary_checked : decide (rawFrame00Block2506[rawFrame00Block2506.size-1]!.singletonWord < rawFrame00Block2507[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block2507_checked

theorem rawFrame00Block2508_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block2508=true := by decide +kernel
theorem rawFrame00Block2508_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block2508=true := adjacent_block_sound 0 (by decide) rawFrame00Block2508 rawFrame00Block2508_adjacent_checked
theorem rawFrame00Block2508_size_checked : (rawFrame00Block2508.size==256)=true := by decide +kernel
theorem rawFrame00Block2508_boundary_checked : decide (rawFrame00Block2507[rawFrame00Block2507.size-1]!.singletonWord < rawFrame00Block2508[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block2508_checked

theorem rawFrame00Block2509_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block2509=true := by decide +kernel
theorem rawFrame00Block2509_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block2509=true := adjacent_block_sound 0 (by decide) rawFrame00Block2509 rawFrame00Block2509_adjacent_checked
theorem rawFrame00Block2509_size_checked : (rawFrame00Block2509.size==256)=true := by decide +kernel
theorem rawFrame00Block2509_boundary_checked : decide (rawFrame00Block2508[rawFrame00Block2508.size-1]!.singletonWord < rawFrame00Block2509[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block2509_checked

theorem rawFrame00Block2510_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block2510=true := by decide +kernel
theorem rawFrame00Block2510_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block2510=true := adjacent_block_sound 0 (by decide) rawFrame00Block2510 rawFrame00Block2510_adjacent_checked
theorem rawFrame00Block2510_size_checked : (rawFrame00Block2510.size==256)=true := by decide +kernel
theorem rawFrame00Block2510_boundary_checked : decide (rawFrame00Block2509[rawFrame00Block2509.size-1]!.singletonWord < rawFrame00Block2510[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block2510_checked

theorem rawFrame00Block2511_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block2511=true := by decide +kernel
theorem rawFrame00Block2511_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block2511=true := adjacent_block_sound 0 (by decide) rawFrame00Block2511 rawFrame00Block2511_adjacent_checked
theorem rawFrame00Block2511_size_checked : (rawFrame00Block2511.size==256)=true := by decide +kernel
theorem rawFrame00Block2511_boundary_checked : decide (rawFrame00Block2510[rawFrame00Block2510.size-1]!.singletonWord < rawFrame00Block2511[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block2511_checked

theorem rawFrame00Block2512_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block2512=true := by decide +kernel
theorem rawFrame00Block2512_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block2512=true := adjacent_block_sound 0 (by decide) rawFrame00Block2512 rawFrame00Block2512_adjacent_checked
theorem rawFrame00Block2512_size_checked : (rawFrame00Block2512.size==256)=true := by decide +kernel
theorem rawFrame00Block2512_boundary_checked : decide (rawFrame00Block2511[rawFrame00Block2511.size-1]!.singletonWord < rawFrame00Block2512[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block2512_checked

theorem rawFrame00Block2513_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block2513=true := by decide +kernel
theorem rawFrame00Block2513_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block2513=true := adjacent_block_sound 0 (by decide) rawFrame00Block2513 rawFrame00Block2513_adjacent_checked
theorem rawFrame00Block2513_size_checked : (rawFrame00Block2513.size==256)=true := by decide +kernel
theorem rawFrame00Block2513_boundary_checked : decide (rawFrame00Block2512[rawFrame00Block2512.size-1]!.singletonWord < rawFrame00Block2513[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block2513_checked

theorem rawFrame00Block2514_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block2514=true := by decide +kernel
theorem rawFrame00Block2514_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block2514=true := adjacent_block_sound 0 (by decide) rawFrame00Block2514 rawFrame00Block2514_adjacent_checked
theorem rawFrame00Block2514_size_checked : (rawFrame00Block2514.size==256)=true := by decide +kernel
theorem rawFrame00Block2514_boundary_checked : decide (rawFrame00Block2513[rawFrame00Block2513.size-1]!.singletonWord < rawFrame00Block2514[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block2514_checked

theorem rawFrame00Block2515_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block2515=true := by decide +kernel
theorem rawFrame00Block2515_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block2515=true := adjacent_block_sound 0 (by decide) rawFrame00Block2515 rawFrame00Block2515_adjacent_checked
theorem rawFrame00Block2515_size_checked : (rawFrame00Block2515.size==256)=true := by decide +kernel
theorem rawFrame00Block2515_boundary_checked : decide (rawFrame00Block2514[rawFrame00Block2514.size-1]!.singletonWord < rawFrame00Block2515[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block2515_checked

theorem rawFrame00Block2516_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block2516=true := by decide +kernel
theorem rawFrame00Block2516_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block2516=true := adjacent_block_sound 0 (by decide) rawFrame00Block2516 rawFrame00Block2516_adjacent_checked
theorem rawFrame00Block2516_size_checked : (rawFrame00Block2516.size==256)=true := by decide +kernel
theorem rawFrame00Block2516_boundary_checked : decide (rawFrame00Block2515[rawFrame00Block2515.size-1]!.singletonWord < rawFrame00Block2516[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block2516_checked

theorem rawFrame00Block2517_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block2517=true := by decide +kernel
theorem rawFrame00Block2517_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block2517=true := adjacent_block_sound 0 (by decide) rawFrame00Block2517 rawFrame00Block2517_adjacent_checked
theorem rawFrame00Block2517_size_checked : (rawFrame00Block2517.size==256)=true := by decide +kernel
theorem rawFrame00Block2517_boundary_checked : decide (rawFrame00Block2516[rawFrame00Block2516.size-1]!.singletonWord < rawFrame00Block2517[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block2517_checked

theorem rawFrame00Block2518_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block2518=true := by decide +kernel
theorem rawFrame00Block2518_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block2518=true := adjacent_block_sound 0 (by decide) rawFrame00Block2518 rawFrame00Block2518_adjacent_checked
theorem rawFrame00Block2518_size_checked : (rawFrame00Block2518.size==256)=true := by decide +kernel
theorem rawFrame00Block2518_boundary_checked : decide (rawFrame00Block2517[rawFrame00Block2517.size-1]!.singletonWord < rawFrame00Block2518[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block2518_checked

theorem rawFrame00Block2519_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block2519=true := by decide +kernel
theorem rawFrame00Block2519_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block2519=true := adjacent_block_sound 0 (by decide) rawFrame00Block2519 rawFrame00Block2519_adjacent_checked
theorem rawFrame00Block2519_size_checked : (rawFrame00Block2519.size==256)=true := by decide +kernel
theorem rawFrame00Block2519_boundary_checked : decide (rawFrame00Block2518[rawFrame00Block2518.size-1]!.singletonWord < rawFrame00Block2519[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block2519_checked

theorem rawFrame00Block2520_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block2520=true := by decide +kernel
theorem rawFrame00Block2520_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block2520=true := adjacent_block_sound 0 (by decide) rawFrame00Block2520 rawFrame00Block2520_adjacent_checked
theorem rawFrame00Block2520_size_checked : (rawFrame00Block2520.size==256)=true := by decide +kernel
theorem rawFrame00Block2520_boundary_checked : decide (rawFrame00Block2519[rawFrame00Block2519.size-1]!.singletonWord < rawFrame00Block2520[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block2520_checked

theorem rawFrame00Block2521_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block2521=true := by decide +kernel
theorem rawFrame00Block2521_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block2521=true := adjacent_block_sound 0 (by decide) rawFrame00Block2521 rawFrame00Block2521_adjacent_checked
theorem rawFrame00Block2521_size_checked : (rawFrame00Block2521.size==256)=true := by decide +kernel
theorem rawFrame00Block2521_boundary_checked : decide (rawFrame00Block2520[rawFrame00Block2520.size-1]!.singletonWord < rawFrame00Block2521[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block2521_checked

theorem rawFrame00Block2522_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block2522=true := by decide +kernel
theorem rawFrame00Block2522_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block2522=true := adjacent_block_sound 0 (by decide) rawFrame00Block2522 rawFrame00Block2522_adjacent_checked
theorem rawFrame00Block2522_size_checked : (rawFrame00Block2522.size==256)=true := by decide +kernel
theorem rawFrame00Block2522_boundary_checked : decide (rawFrame00Block2521[rawFrame00Block2521.size-1]!.singletonWord < rawFrame00Block2522[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block2522_checked

theorem rawFrame00Block2523_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block2523=true := by decide +kernel
theorem rawFrame00Block2523_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block2523=true := adjacent_block_sound 0 (by decide) rawFrame00Block2523 rawFrame00Block2523_adjacent_checked
theorem rawFrame00Block2523_size_checked : (rawFrame00Block2523.size==256)=true := by decide +kernel
theorem rawFrame00Block2523_boundary_checked : decide (rawFrame00Block2522[rawFrame00Block2522.size-1]!.singletonWord < rawFrame00Block2523[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block2523_checked

theorem rawFrame00Block2524_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block2524=true := by decide +kernel
theorem rawFrame00Block2524_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block2524=true := adjacent_block_sound 0 (by decide) rawFrame00Block2524 rawFrame00Block2524_adjacent_checked
theorem rawFrame00Block2524_size_checked : (rawFrame00Block2524.size==256)=true := by decide +kernel
theorem rawFrame00Block2524_boundary_checked : decide (rawFrame00Block2523[rawFrame00Block2523.size-1]!.singletonWord < rawFrame00Block2524[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block2524_checked

theorem rawFrame00Block2525_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block2525=true := by decide +kernel
theorem rawFrame00Block2525_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block2525=true := adjacent_block_sound 0 (by decide) rawFrame00Block2525 rawFrame00Block2525_adjacent_checked
theorem rawFrame00Block2525_size_checked : (rawFrame00Block2525.size==256)=true := by decide +kernel
theorem rawFrame00Block2525_boundary_checked : decide (rawFrame00Block2524[rawFrame00Block2524.size-1]!.singletonWord < rawFrame00Block2525[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block2525_checked

theorem rawFrame00Block2526_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block2526=true := by decide +kernel
theorem rawFrame00Block2526_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block2526=true := adjacent_block_sound 0 (by decide) rawFrame00Block2526 rawFrame00Block2526_adjacent_checked
theorem rawFrame00Block2526_size_checked : (rawFrame00Block2526.size==256)=true := by decide +kernel
theorem rawFrame00Block2526_boundary_checked : decide (rawFrame00Block2525[rawFrame00Block2525.size-1]!.singletonWord < rawFrame00Block2526[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block2526_checked

theorem rawFrame00Block2527_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block2527=true := by decide +kernel
theorem rawFrame00Block2527_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block2527=true := adjacent_block_sound 0 (by decide) rawFrame00Block2527 rawFrame00Block2527_adjacent_checked
theorem rawFrame00Block2527_size_checked : (rawFrame00Block2527.size==256)=true := by decide +kernel
theorem rawFrame00Block2527_boundary_checked : decide (rawFrame00Block2526[rawFrame00Block2526.size-1]!.singletonWord < rawFrame00Block2527[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block2527_checked

end TanukiP62.RawSyndromeCover.CertificateData
