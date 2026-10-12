import P_6_2.output_graph_raw_syndrome_cover_verification.Frame00Part079
import P_6_2.output_graph_raw_syndrome_cover_verification.Frames
import P_6_2.output_graph_raw_syndrome_cover_verification.NormalizedTargets
import P_6_2.output_graph_raw_syndrome_cover_verification.Checks
import P_6_2.output_graph_raw_syndrome_cover_verification.AdjacentListEvaluation
import P_6_2.output_graph_raw_syndrome_cover_verification.Frame00Part078
namespace TanukiP62.RawSyndromeCover.CertificateData
open CoordinateSwapEvaluation
set_option maxHeartbeats 0
set_option maxRecDepth 100000

theorem rawFrame00Block2528_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block2528=true := by decide +kernel
theorem rawFrame00Block2528_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block2528=true := adjacent_block_sound 0 (by decide) rawFrame00Block2528 rawFrame00Block2528_adjacent_checked
theorem rawFrame00Block2528_size_checked : (rawFrame00Block2528.size==256)=true := by decide +kernel
theorem rawFrame00Block2528_boundary_checked : decide (rawFrame00Block2527[rawFrame00Block2527.size-1]!.singletonWord < rawFrame00Block2528[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block2528_checked

theorem rawFrame00Block2529_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block2529=true := by decide +kernel
theorem rawFrame00Block2529_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block2529=true := adjacent_block_sound 0 (by decide) rawFrame00Block2529 rawFrame00Block2529_adjacent_checked
theorem rawFrame00Block2529_size_checked : (rawFrame00Block2529.size==256)=true := by decide +kernel
theorem rawFrame00Block2529_boundary_checked : decide (rawFrame00Block2528[rawFrame00Block2528.size-1]!.singletonWord < rawFrame00Block2529[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block2529_checked

theorem rawFrame00Block2530_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block2530=true := by decide +kernel
theorem rawFrame00Block2530_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block2530=true := adjacent_block_sound 0 (by decide) rawFrame00Block2530 rawFrame00Block2530_adjacent_checked
theorem rawFrame00Block2530_size_checked : (rawFrame00Block2530.size==256)=true := by decide +kernel
theorem rawFrame00Block2530_boundary_checked : decide (rawFrame00Block2529[rawFrame00Block2529.size-1]!.singletonWord < rawFrame00Block2530[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block2530_checked

theorem rawFrame00Block2531_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block2531=true := by decide +kernel
theorem rawFrame00Block2531_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block2531=true := adjacent_block_sound 0 (by decide) rawFrame00Block2531 rawFrame00Block2531_adjacent_checked
theorem rawFrame00Block2531_size_checked : (rawFrame00Block2531.size==256)=true := by decide +kernel
theorem rawFrame00Block2531_boundary_checked : decide (rawFrame00Block2530[rawFrame00Block2530.size-1]!.singletonWord < rawFrame00Block2531[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block2531_checked

theorem rawFrame00Block2532_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block2532=true := by decide +kernel
theorem rawFrame00Block2532_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block2532=true := adjacent_block_sound 0 (by decide) rawFrame00Block2532 rawFrame00Block2532_adjacent_checked
theorem rawFrame00Block2532_size_checked : (rawFrame00Block2532.size==256)=true := by decide +kernel
theorem rawFrame00Block2532_boundary_checked : decide (rawFrame00Block2531[rawFrame00Block2531.size-1]!.singletonWord < rawFrame00Block2532[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block2532_checked

theorem rawFrame00Block2533_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block2533=true := by decide +kernel
theorem rawFrame00Block2533_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block2533=true := adjacent_block_sound 0 (by decide) rawFrame00Block2533 rawFrame00Block2533_adjacent_checked
theorem rawFrame00Block2533_size_checked : (rawFrame00Block2533.size==256)=true := by decide +kernel
theorem rawFrame00Block2533_boundary_checked : decide (rawFrame00Block2532[rawFrame00Block2532.size-1]!.singletonWord < rawFrame00Block2533[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block2533_checked

theorem rawFrame00Block2534_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block2534=true := by decide +kernel
theorem rawFrame00Block2534_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block2534=true := adjacent_block_sound 0 (by decide) rawFrame00Block2534 rawFrame00Block2534_adjacent_checked
theorem rawFrame00Block2534_size_checked : (rawFrame00Block2534.size==256)=true := by decide +kernel
theorem rawFrame00Block2534_boundary_checked : decide (rawFrame00Block2533[rawFrame00Block2533.size-1]!.singletonWord < rawFrame00Block2534[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block2534_checked

theorem rawFrame00Block2535_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block2535=true := by decide +kernel
theorem rawFrame00Block2535_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block2535=true := adjacent_block_sound 0 (by decide) rawFrame00Block2535 rawFrame00Block2535_adjacent_checked
theorem rawFrame00Block2535_size_checked : (rawFrame00Block2535.size==256)=true := by decide +kernel
theorem rawFrame00Block2535_boundary_checked : decide (rawFrame00Block2534[rawFrame00Block2534.size-1]!.singletonWord < rawFrame00Block2535[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block2535_checked

theorem rawFrame00Block2536_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block2536=true := by decide +kernel
theorem rawFrame00Block2536_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block2536=true := adjacent_block_sound 0 (by decide) rawFrame00Block2536 rawFrame00Block2536_adjacent_checked
theorem rawFrame00Block2536_size_checked : (rawFrame00Block2536.size==256)=true := by decide +kernel
theorem rawFrame00Block2536_boundary_checked : decide (rawFrame00Block2535[rawFrame00Block2535.size-1]!.singletonWord < rawFrame00Block2536[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block2536_checked

theorem rawFrame00Block2537_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block2537=true := by decide +kernel
theorem rawFrame00Block2537_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block2537=true := adjacent_block_sound 0 (by decide) rawFrame00Block2537 rawFrame00Block2537_adjacent_checked
theorem rawFrame00Block2537_size_checked : (rawFrame00Block2537.size==256)=true := by decide +kernel
theorem rawFrame00Block2537_boundary_checked : decide (rawFrame00Block2536[rawFrame00Block2536.size-1]!.singletonWord < rawFrame00Block2537[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block2537_checked

theorem rawFrame00Block2538_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block2538=true := by decide +kernel
theorem rawFrame00Block2538_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block2538=true := adjacent_block_sound 0 (by decide) rawFrame00Block2538 rawFrame00Block2538_adjacent_checked
theorem rawFrame00Block2538_size_checked : (rawFrame00Block2538.size==256)=true := by decide +kernel
theorem rawFrame00Block2538_boundary_checked : decide (rawFrame00Block2537[rawFrame00Block2537.size-1]!.singletonWord < rawFrame00Block2538[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block2538_checked

theorem rawFrame00Block2539_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block2539=true := by decide +kernel
theorem rawFrame00Block2539_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block2539=true := adjacent_block_sound 0 (by decide) rawFrame00Block2539 rawFrame00Block2539_adjacent_checked
theorem rawFrame00Block2539_size_checked : (rawFrame00Block2539.size==256)=true := by decide +kernel
theorem rawFrame00Block2539_boundary_checked : decide (rawFrame00Block2538[rawFrame00Block2538.size-1]!.singletonWord < rawFrame00Block2539[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block2539_checked

theorem rawFrame00Block2540_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block2540=true := by decide +kernel
theorem rawFrame00Block2540_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block2540=true := adjacent_block_sound 0 (by decide) rawFrame00Block2540 rawFrame00Block2540_adjacent_checked
theorem rawFrame00Block2540_size_checked : (rawFrame00Block2540.size==256)=true := by decide +kernel
theorem rawFrame00Block2540_boundary_checked : decide (rawFrame00Block2539[rawFrame00Block2539.size-1]!.singletonWord < rawFrame00Block2540[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block2540_checked

theorem rawFrame00Block2541_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block2541=true := by decide +kernel
theorem rawFrame00Block2541_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block2541=true := adjacent_block_sound 0 (by decide) rawFrame00Block2541 rawFrame00Block2541_adjacent_checked
theorem rawFrame00Block2541_size_checked : (rawFrame00Block2541.size==256)=true := by decide +kernel
theorem rawFrame00Block2541_boundary_checked : decide (rawFrame00Block2540[rawFrame00Block2540.size-1]!.singletonWord < rawFrame00Block2541[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block2541_checked

theorem rawFrame00Block2542_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block2542=true := by decide +kernel
theorem rawFrame00Block2542_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block2542=true := adjacent_block_sound 0 (by decide) rawFrame00Block2542 rawFrame00Block2542_adjacent_checked
theorem rawFrame00Block2542_size_checked : (rawFrame00Block2542.size==256)=true := by decide +kernel
theorem rawFrame00Block2542_boundary_checked : decide (rawFrame00Block2541[rawFrame00Block2541.size-1]!.singletonWord < rawFrame00Block2542[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block2542_checked

theorem rawFrame00Block2543_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block2543=true := by decide +kernel
theorem rawFrame00Block2543_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block2543=true := adjacent_block_sound 0 (by decide) rawFrame00Block2543 rawFrame00Block2543_adjacent_checked
theorem rawFrame00Block2543_size_checked : (rawFrame00Block2543.size==256)=true := by decide +kernel
theorem rawFrame00Block2543_boundary_checked : decide (rawFrame00Block2542[rawFrame00Block2542.size-1]!.singletonWord < rawFrame00Block2543[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block2543_checked

theorem rawFrame00Block2544_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block2544=true := by decide +kernel
theorem rawFrame00Block2544_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block2544=true := adjacent_block_sound 0 (by decide) rawFrame00Block2544 rawFrame00Block2544_adjacent_checked
theorem rawFrame00Block2544_size_checked : (rawFrame00Block2544.size==256)=true := by decide +kernel
theorem rawFrame00Block2544_boundary_checked : decide (rawFrame00Block2543[rawFrame00Block2543.size-1]!.singletonWord < rawFrame00Block2544[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block2544_checked

theorem rawFrame00Block2545_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block2545=true := by decide +kernel
theorem rawFrame00Block2545_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block2545=true := adjacent_block_sound 0 (by decide) rawFrame00Block2545 rawFrame00Block2545_adjacent_checked
theorem rawFrame00Block2545_size_checked : (rawFrame00Block2545.size==256)=true := by decide +kernel
theorem rawFrame00Block2545_boundary_checked : decide (rawFrame00Block2544[rawFrame00Block2544.size-1]!.singletonWord < rawFrame00Block2545[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block2545_checked

theorem rawFrame00Block2546_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block2546=true := by decide +kernel
theorem rawFrame00Block2546_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block2546=true := adjacent_block_sound 0 (by decide) rawFrame00Block2546 rawFrame00Block2546_adjacent_checked
theorem rawFrame00Block2546_size_checked : (rawFrame00Block2546.size==256)=true := by decide +kernel
theorem rawFrame00Block2546_boundary_checked : decide (rawFrame00Block2545[rawFrame00Block2545.size-1]!.singletonWord < rawFrame00Block2546[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block2546_checked

theorem rawFrame00Block2547_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block2547=true := by decide +kernel
theorem rawFrame00Block2547_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block2547=true := adjacent_block_sound 0 (by decide) rawFrame00Block2547 rawFrame00Block2547_adjacent_checked
theorem rawFrame00Block2547_size_checked : (rawFrame00Block2547.size==256)=true := by decide +kernel
theorem rawFrame00Block2547_boundary_checked : decide (rawFrame00Block2546[rawFrame00Block2546.size-1]!.singletonWord < rawFrame00Block2547[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block2547_checked

theorem rawFrame00Block2548_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block2548=true := by decide +kernel
theorem rawFrame00Block2548_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block2548=true := adjacent_block_sound 0 (by decide) rawFrame00Block2548 rawFrame00Block2548_adjacent_checked
theorem rawFrame00Block2548_size_checked : (rawFrame00Block2548.size==256)=true := by decide +kernel
theorem rawFrame00Block2548_boundary_checked : decide (rawFrame00Block2547[rawFrame00Block2547.size-1]!.singletonWord < rawFrame00Block2548[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block2548_checked

theorem rawFrame00Block2549_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block2549=true := by decide +kernel
theorem rawFrame00Block2549_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block2549=true := adjacent_block_sound 0 (by decide) rawFrame00Block2549 rawFrame00Block2549_adjacent_checked
theorem rawFrame00Block2549_size_checked : (rawFrame00Block2549.size==256)=true := by decide +kernel
theorem rawFrame00Block2549_boundary_checked : decide (rawFrame00Block2548[rawFrame00Block2548.size-1]!.singletonWord < rawFrame00Block2549[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block2549_checked

theorem rawFrame00Block2550_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block2550=true := by decide +kernel
theorem rawFrame00Block2550_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block2550=true := adjacent_block_sound 0 (by decide) rawFrame00Block2550 rawFrame00Block2550_adjacent_checked
theorem rawFrame00Block2550_size_checked : (rawFrame00Block2550.size==256)=true := by decide +kernel
theorem rawFrame00Block2550_boundary_checked : decide (rawFrame00Block2549[rawFrame00Block2549.size-1]!.singletonWord < rawFrame00Block2550[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block2550_checked

theorem rawFrame00Block2551_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block2551=true := by decide +kernel
theorem rawFrame00Block2551_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block2551=true := adjacent_block_sound 0 (by decide) rawFrame00Block2551 rawFrame00Block2551_adjacent_checked
theorem rawFrame00Block2551_size_checked : (rawFrame00Block2551.size==256)=true := by decide +kernel
theorem rawFrame00Block2551_boundary_checked : decide (rawFrame00Block2550[rawFrame00Block2550.size-1]!.singletonWord < rawFrame00Block2551[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block2551_checked

theorem rawFrame00Block2552_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block2552=true := by decide +kernel
theorem rawFrame00Block2552_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block2552=true := adjacent_block_sound 0 (by decide) rawFrame00Block2552 rawFrame00Block2552_adjacent_checked
theorem rawFrame00Block2552_size_checked : (rawFrame00Block2552.size==256)=true := by decide +kernel
theorem rawFrame00Block2552_boundary_checked : decide (rawFrame00Block2551[rawFrame00Block2551.size-1]!.singletonWord < rawFrame00Block2552[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block2552_checked

theorem rawFrame00Block2553_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block2553=true := by decide +kernel
theorem rawFrame00Block2553_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block2553=true := adjacent_block_sound 0 (by decide) rawFrame00Block2553 rawFrame00Block2553_adjacent_checked
theorem rawFrame00Block2553_size_checked : (rawFrame00Block2553.size==256)=true := by decide +kernel
theorem rawFrame00Block2553_boundary_checked : decide (rawFrame00Block2552[rawFrame00Block2552.size-1]!.singletonWord < rawFrame00Block2553[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block2553_checked

theorem rawFrame00Block2554_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block2554=true := by decide +kernel
theorem rawFrame00Block2554_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block2554=true := adjacent_block_sound 0 (by decide) rawFrame00Block2554 rawFrame00Block2554_adjacent_checked
theorem rawFrame00Block2554_size_checked : (rawFrame00Block2554.size==256)=true := by decide +kernel
theorem rawFrame00Block2554_boundary_checked : decide (rawFrame00Block2553[rawFrame00Block2553.size-1]!.singletonWord < rawFrame00Block2554[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block2554_checked

theorem rawFrame00Block2555_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block2555=true := by decide +kernel
theorem rawFrame00Block2555_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block2555=true := adjacent_block_sound 0 (by decide) rawFrame00Block2555 rawFrame00Block2555_adjacent_checked
theorem rawFrame00Block2555_size_checked : (rawFrame00Block2555.size==256)=true := by decide +kernel
theorem rawFrame00Block2555_boundary_checked : decide (rawFrame00Block2554[rawFrame00Block2554.size-1]!.singletonWord < rawFrame00Block2555[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block2555_checked

theorem rawFrame00Block2556_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block2556=true := by decide +kernel
theorem rawFrame00Block2556_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block2556=true := adjacent_block_sound 0 (by decide) rawFrame00Block2556 rawFrame00Block2556_adjacent_checked
theorem rawFrame00Block2556_size_checked : (rawFrame00Block2556.size==256)=true := by decide +kernel
theorem rawFrame00Block2556_boundary_checked : decide (rawFrame00Block2555[rawFrame00Block2555.size-1]!.singletonWord < rawFrame00Block2556[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block2556_checked

theorem rawFrame00Block2557_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block2557=true := by decide +kernel
theorem rawFrame00Block2557_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block2557=true := adjacent_block_sound 0 (by decide) rawFrame00Block2557 rawFrame00Block2557_adjacent_checked
theorem rawFrame00Block2557_size_checked : (rawFrame00Block2557.size==256)=true := by decide +kernel
theorem rawFrame00Block2557_boundary_checked : decide (rawFrame00Block2556[rawFrame00Block2556.size-1]!.singletonWord < rawFrame00Block2557[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block2557_checked

theorem rawFrame00Block2558_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block2558=true := by decide +kernel
theorem rawFrame00Block2558_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block2558=true := adjacent_block_sound 0 (by decide) rawFrame00Block2558 rawFrame00Block2558_adjacent_checked
theorem rawFrame00Block2558_size_checked : (rawFrame00Block2558.size==256)=true := by decide +kernel
theorem rawFrame00Block2558_boundary_checked : decide (rawFrame00Block2557[rawFrame00Block2557.size-1]!.singletonWord < rawFrame00Block2558[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block2558_checked

theorem rawFrame00Block2559_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block2559=true := by decide +kernel
theorem rawFrame00Block2559_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block2559=true := adjacent_block_sound 0 (by decide) rawFrame00Block2559 rawFrame00Block2559_adjacent_checked
theorem rawFrame00Block2559_size_checked : (rawFrame00Block2559.size==256)=true := by decide +kernel
theorem rawFrame00Block2559_boundary_checked : decide (rawFrame00Block2558[rawFrame00Block2558.size-1]!.singletonWord < rawFrame00Block2559[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block2559_checked

end TanukiP62.RawSyndromeCover.CertificateData
