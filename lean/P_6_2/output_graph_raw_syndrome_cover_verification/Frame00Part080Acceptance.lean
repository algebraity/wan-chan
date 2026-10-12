import P_6_2.output_graph_raw_syndrome_cover_verification.Frame00Part080
import P_6_2.output_graph_raw_syndrome_cover_verification.Frames
import P_6_2.output_graph_raw_syndrome_cover_verification.NormalizedTargets
import P_6_2.output_graph_raw_syndrome_cover_verification.Checks
import P_6_2.output_graph_raw_syndrome_cover_verification.AdjacentListEvaluation
import P_6_2.output_graph_raw_syndrome_cover_verification.Frame00Part079
namespace TanukiP62.RawSyndromeCover.CertificateData
open CoordinateSwapEvaluation
set_option maxHeartbeats 0
set_option maxRecDepth 100000

theorem rawFrame00Block2560_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block2560=true := by decide +kernel
theorem rawFrame00Block2560_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block2560=true := adjacent_block_sound 0 (by decide) rawFrame00Block2560 rawFrame00Block2560_adjacent_checked
theorem rawFrame00Block2560_size_checked : (rawFrame00Block2560.size==256)=true := by decide +kernel
theorem rawFrame00Block2560_boundary_checked : decide (rawFrame00Block2559[rawFrame00Block2559.size-1]!.singletonWord < rawFrame00Block2560[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block2560_checked

theorem rawFrame00Block2561_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block2561=true := by decide +kernel
theorem rawFrame00Block2561_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block2561=true := adjacent_block_sound 0 (by decide) rawFrame00Block2561 rawFrame00Block2561_adjacent_checked
theorem rawFrame00Block2561_size_checked : (rawFrame00Block2561.size==256)=true := by decide +kernel
theorem rawFrame00Block2561_boundary_checked : decide (rawFrame00Block2560[rawFrame00Block2560.size-1]!.singletonWord < rawFrame00Block2561[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block2561_checked

theorem rawFrame00Block2562_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block2562=true := by decide +kernel
theorem rawFrame00Block2562_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block2562=true := adjacent_block_sound 0 (by decide) rawFrame00Block2562 rawFrame00Block2562_adjacent_checked
theorem rawFrame00Block2562_size_checked : (rawFrame00Block2562.size==256)=true := by decide +kernel
theorem rawFrame00Block2562_boundary_checked : decide (rawFrame00Block2561[rawFrame00Block2561.size-1]!.singletonWord < rawFrame00Block2562[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block2562_checked

theorem rawFrame00Block2563_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block2563=true := by decide +kernel
theorem rawFrame00Block2563_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block2563=true := adjacent_block_sound 0 (by decide) rawFrame00Block2563 rawFrame00Block2563_adjacent_checked
theorem rawFrame00Block2563_size_checked : (rawFrame00Block2563.size==256)=true := by decide +kernel
theorem rawFrame00Block2563_boundary_checked : decide (rawFrame00Block2562[rawFrame00Block2562.size-1]!.singletonWord < rawFrame00Block2563[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block2563_checked

theorem rawFrame00Block2564_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block2564=true := by decide +kernel
theorem rawFrame00Block2564_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block2564=true := adjacent_block_sound 0 (by decide) rawFrame00Block2564 rawFrame00Block2564_adjacent_checked
theorem rawFrame00Block2564_size_checked : (rawFrame00Block2564.size==256)=true := by decide +kernel
theorem rawFrame00Block2564_boundary_checked : decide (rawFrame00Block2563[rawFrame00Block2563.size-1]!.singletonWord < rawFrame00Block2564[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block2564_checked

theorem rawFrame00Block2565_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block2565=true := by decide +kernel
theorem rawFrame00Block2565_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block2565=true := adjacent_block_sound 0 (by decide) rawFrame00Block2565 rawFrame00Block2565_adjacent_checked
theorem rawFrame00Block2565_size_checked : (rawFrame00Block2565.size==256)=true := by decide +kernel
theorem rawFrame00Block2565_boundary_checked : decide (rawFrame00Block2564[rawFrame00Block2564.size-1]!.singletonWord < rawFrame00Block2565[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block2565_checked

theorem rawFrame00Block2566_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block2566=true := by decide +kernel
theorem rawFrame00Block2566_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block2566=true := adjacent_block_sound 0 (by decide) rawFrame00Block2566 rawFrame00Block2566_adjacent_checked
theorem rawFrame00Block2566_size_checked : (rawFrame00Block2566.size==256)=true := by decide +kernel
theorem rawFrame00Block2566_boundary_checked : decide (rawFrame00Block2565[rawFrame00Block2565.size-1]!.singletonWord < rawFrame00Block2566[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block2566_checked

theorem rawFrame00Block2567_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block2567=true := by decide +kernel
theorem rawFrame00Block2567_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block2567=true := adjacent_block_sound 0 (by decide) rawFrame00Block2567 rawFrame00Block2567_adjacent_checked
theorem rawFrame00Block2567_size_checked : (rawFrame00Block2567.size==256)=true := by decide +kernel
theorem rawFrame00Block2567_boundary_checked : decide (rawFrame00Block2566[rawFrame00Block2566.size-1]!.singletonWord < rawFrame00Block2567[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block2567_checked

theorem rawFrame00Block2568_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block2568=true := by decide +kernel
theorem rawFrame00Block2568_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block2568=true := adjacent_block_sound 0 (by decide) rawFrame00Block2568 rawFrame00Block2568_adjacent_checked
theorem rawFrame00Block2568_size_checked : (rawFrame00Block2568.size==256)=true := by decide +kernel
theorem rawFrame00Block2568_boundary_checked : decide (rawFrame00Block2567[rawFrame00Block2567.size-1]!.singletonWord < rawFrame00Block2568[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block2568_checked

theorem rawFrame00Block2569_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block2569=true := by decide +kernel
theorem rawFrame00Block2569_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block2569=true := adjacent_block_sound 0 (by decide) rawFrame00Block2569 rawFrame00Block2569_adjacent_checked
theorem rawFrame00Block2569_size_checked : (rawFrame00Block2569.size==256)=true := by decide +kernel
theorem rawFrame00Block2569_boundary_checked : decide (rawFrame00Block2568[rawFrame00Block2568.size-1]!.singletonWord < rawFrame00Block2569[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block2569_checked

theorem rawFrame00Block2570_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block2570=true := by decide +kernel
theorem rawFrame00Block2570_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block2570=true := adjacent_block_sound 0 (by decide) rawFrame00Block2570 rawFrame00Block2570_adjacent_checked
theorem rawFrame00Block2570_size_checked : (rawFrame00Block2570.size==256)=true := by decide +kernel
theorem rawFrame00Block2570_boundary_checked : decide (rawFrame00Block2569[rawFrame00Block2569.size-1]!.singletonWord < rawFrame00Block2570[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block2570_checked

theorem rawFrame00Block2571_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block2571=true := by decide +kernel
theorem rawFrame00Block2571_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block2571=true := adjacent_block_sound 0 (by decide) rawFrame00Block2571 rawFrame00Block2571_adjacent_checked
theorem rawFrame00Block2571_size_checked : (rawFrame00Block2571.size==256)=true := by decide +kernel
theorem rawFrame00Block2571_boundary_checked : decide (rawFrame00Block2570[rawFrame00Block2570.size-1]!.singletonWord < rawFrame00Block2571[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block2571_checked

theorem rawFrame00Block2572_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block2572=true := by decide +kernel
theorem rawFrame00Block2572_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block2572=true := adjacent_block_sound 0 (by decide) rawFrame00Block2572 rawFrame00Block2572_adjacent_checked
theorem rawFrame00Block2572_size_checked : (rawFrame00Block2572.size==256)=true := by decide +kernel
theorem rawFrame00Block2572_boundary_checked : decide (rawFrame00Block2571[rawFrame00Block2571.size-1]!.singletonWord < rawFrame00Block2572[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block2572_checked

theorem rawFrame00Block2573_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block2573=true := by decide +kernel
theorem rawFrame00Block2573_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block2573=true := adjacent_block_sound 0 (by decide) rawFrame00Block2573 rawFrame00Block2573_adjacent_checked
theorem rawFrame00Block2573_size_checked : (rawFrame00Block2573.size==256)=true := by decide +kernel
theorem rawFrame00Block2573_boundary_checked : decide (rawFrame00Block2572[rawFrame00Block2572.size-1]!.singletonWord < rawFrame00Block2573[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block2573_checked

theorem rawFrame00Block2574_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block2574=true := by decide +kernel
theorem rawFrame00Block2574_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block2574=true := adjacent_block_sound 0 (by decide) rawFrame00Block2574 rawFrame00Block2574_adjacent_checked
theorem rawFrame00Block2574_size_checked : (rawFrame00Block2574.size==256)=true := by decide +kernel
theorem rawFrame00Block2574_boundary_checked : decide (rawFrame00Block2573[rawFrame00Block2573.size-1]!.singletonWord < rawFrame00Block2574[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block2574_checked

theorem rawFrame00Block2575_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block2575=true := by decide +kernel
theorem rawFrame00Block2575_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block2575=true := adjacent_block_sound 0 (by decide) rawFrame00Block2575 rawFrame00Block2575_adjacent_checked
theorem rawFrame00Block2575_size_checked : (rawFrame00Block2575.size==256)=true := by decide +kernel
theorem rawFrame00Block2575_boundary_checked : decide (rawFrame00Block2574[rawFrame00Block2574.size-1]!.singletonWord < rawFrame00Block2575[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block2575_checked

theorem rawFrame00Block2576_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block2576=true := by decide +kernel
theorem rawFrame00Block2576_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block2576=true := adjacent_block_sound 0 (by decide) rawFrame00Block2576 rawFrame00Block2576_adjacent_checked
theorem rawFrame00Block2576_size_checked : (rawFrame00Block2576.size==256)=true := by decide +kernel
theorem rawFrame00Block2576_boundary_checked : decide (rawFrame00Block2575[rawFrame00Block2575.size-1]!.singletonWord < rawFrame00Block2576[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block2576_checked

theorem rawFrame00Block2577_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block2577=true := by decide +kernel
theorem rawFrame00Block2577_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block2577=true := adjacent_block_sound 0 (by decide) rawFrame00Block2577 rawFrame00Block2577_adjacent_checked
theorem rawFrame00Block2577_size_checked : (rawFrame00Block2577.size==256)=true := by decide +kernel
theorem rawFrame00Block2577_boundary_checked : decide (rawFrame00Block2576[rawFrame00Block2576.size-1]!.singletonWord < rawFrame00Block2577[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block2577_checked

theorem rawFrame00Block2578_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block2578=true := by decide +kernel
theorem rawFrame00Block2578_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block2578=true := adjacent_block_sound 0 (by decide) rawFrame00Block2578 rawFrame00Block2578_adjacent_checked
theorem rawFrame00Block2578_size_checked : (rawFrame00Block2578.size==256)=true := by decide +kernel
theorem rawFrame00Block2578_boundary_checked : decide (rawFrame00Block2577[rawFrame00Block2577.size-1]!.singletonWord < rawFrame00Block2578[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block2578_checked

theorem rawFrame00Block2579_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block2579=true := by decide +kernel
theorem rawFrame00Block2579_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block2579=true := adjacent_block_sound 0 (by decide) rawFrame00Block2579 rawFrame00Block2579_adjacent_checked
theorem rawFrame00Block2579_size_checked : (rawFrame00Block2579.size==256)=true := by decide +kernel
theorem rawFrame00Block2579_boundary_checked : decide (rawFrame00Block2578[rawFrame00Block2578.size-1]!.singletonWord < rawFrame00Block2579[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block2579_checked

theorem rawFrame00Block2580_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block2580=true := by decide +kernel
theorem rawFrame00Block2580_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block2580=true := adjacent_block_sound 0 (by decide) rawFrame00Block2580 rawFrame00Block2580_adjacent_checked
theorem rawFrame00Block2580_size_checked : (rawFrame00Block2580.size==256)=true := by decide +kernel
theorem rawFrame00Block2580_boundary_checked : decide (rawFrame00Block2579[rawFrame00Block2579.size-1]!.singletonWord < rawFrame00Block2580[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block2580_checked

theorem rawFrame00Block2581_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block2581=true := by decide +kernel
theorem rawFrame00Block2581_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block2581=true := adjacent_block_sound 0 (by decide) rawFrame00Block2581 rawFrame00Block2581_adjacent_checked
theorem rawFrame00Block2581_size_checked : (rawFrame00Block2581.size==256)=true := by decide +kernel
theorem rawFrame00Block2581_boundary_checked : decide (rawFrame00Block2580[rawFrame00Block2580.size-1]!.singletonWord < rawFrame00Block2581[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block2581_checked

theorem rawFrame00Block2582_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block2582=true := by decide +kernel
theorem rawFrame00Block2582_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block2582=true := adjacent_block_sound 0 (by decide) rawFrame00Block2582 rawFrame00Block2582_adjacent_checked
theorem rawFrame00Block2582_size_checked : (rawFrame00Block2582.size==256)=true := by decide +kernel
theorem rawFrame00Block2582_boundary_checked : decide (rawFrame00Block2581[rawFrame00Block2581.size-1]!.singletonWord < rawFrame00Block2582[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block2582_checked

theorem rawFrame00Block2583_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block2583=true := by decide +kernel
theorem rawFrame00Block2583_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block2583=true := adjacent_block_sound 0 (by decide) rawFrame00Block2583 rawFrame00Block2583_adjacent_checked
theorem rawFrame00Block2583_size_checked : (rawFrame00Block2583.size==256)=true := by decide +kernel
theorem rawFrame00Block2583_boundary_checked : decide (rawFrame00Block2582[rawFrame00Block2582.size-1]!.singletonWord < rawFrame00Block2583[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block2583_checked

theorem rawFrame00Block2584_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block2584=true := by decide +kernel
theorem rawFrame00Block2584_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block2584=true := adjacent_block_sound 0 (by decide) rawFrame00Block2584 rawFrame00Block2584_adjacent_checked
theorem rawFrame00Block2584_size_checked : (rawFrame00Block2584.size==256)=true := by decide +kernel
theorem rawFrame00Block2584_boundary_checked : decide (rawFrame00Block2583[rawFrame00Block2583.size-1]!.singletonWord < rawFrame00Block2584[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block2584_checked

theorem rawFrame00Block2585_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block2585=true := by decide +kernel
theorem rawFrame00Block2585_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block2585=true := adjacent_block_sound 0 (by decide) rawFrame00Block2585 rawFrame00Block2585_adjacent_checked
theorem rawFrame00Block2585_size_checked : (rawFrame00Block2585.size==256)=true := by decide +kernel
theorem rawFrame00Block2585_boundary_checked : decide (rawFrame00Block2584[rawFrame00Block2584.size-1]!.singletonWord < rawFrame00Block2585[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block2585_checked

theorem rawFrame00Block2586_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block2586=true := by decide +kernel
theorem rawFrame00Block2586_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block2586=true := adjacent_block_sound 0 (by decide) rawFrame00Block2586 rawFrame00Block2586_adjacent_checked
theorem rawFrame00Block2586_size_checked : (rawFrame00Block2586.size==256)=true := by decide +kernel
theorem rawFrame00Block2586_boundary_checked : decide (rawFrame00Block2585[rawFrame00Block2585.size-1]!.singletonWord < rawFrame00Block2586[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block2586_checked

theorem rawFrame00Block2587_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block2587=true := by decide +kernel
theorem rawFrame00Block2587_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block2587=true := adjacent_block_sound 0 (by decide) rawFrame00Block2587 rawFrame00Block2587_adjacent_checked
theorem rawFrame00Block2587_size_checked : (rawFrame00Block2587.size==256)=true := by decide +kernel
theorem rawFrame00Block2587_boundary_checked : decide (rawFrame00Block2586[rawFrame00Block2586.size-1]!.singletonWord < rawFrame00Block2587[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block2587_checked

theorem rawFrame00Block2588_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block2588=true := by decide +kernel
theorem rawFrame00Block2588_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block2588=true := adjacent_block_sound 0 (by decide) rawFrame00Block2588 rawFrame00Block2588_adjacent_checked
theorem rawFrame00Block2588_size_checked : (rawFrame00Block2588.size==256)=true := by decide +kernel
theorem rawFrame00Block2588_boundary_checked : decide (rawFrame00Block2587[rawFrame00Block2587.size-1]!.singletonWord < rawFrame00Block2588[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block2588_checked

theorem rawFrame00Block2589_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block2589=true := by decide +kernel
theorem rawFrame00Block2589_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block2589=true := adjacent_block_sound 0 (by decide) rawFrame00Block2589 rawFrame00Block2589_adjacent_checked
theorem rawFrame00Block2589_size_checked : (rawFrame00Block2589.size==256)=true := by decide +kernel
theorem rawFrame00Block2589_boundary_checked : decide (rawFrame00Block2588[rawFrame00Block2588.size-1]!.singletonWord < rawFrame00Block2589[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block2589_checked

theorem rawFrame00Block2590_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block2590=true := by decide +kernel
theorem rawFrame00Block2590_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block2590=true := adjacent_block_sound 0 (by decide) rawFrame00Block2590 rawFrame00Block2590_adjacent_checked
theorem rawFrame00Block2590_size_checked : (rawFrame00Block2590.size==256)=true := by decide +kernel
theorem rawFrame00Block2590_boundary_checked : decide (rawFrame00Block2589[rawFrame00Block2589.size-1]!.singletonWord < rawFrame00Block2590[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block2590_checked

theorem rawFrame00Block2591_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block2591=true := by decide +kernel
theorem rawFrame00Block2591_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block2591=true := adjacent_block_sound 0 (by decide) rawFrame00Block2591 rawFrame00Block2591_adjacent_checked
theorem rawFrame00Block2591_size_checked : (rawFrame00Block2591.size==256)=true := by decide +kernel
theorem rawFrame00Block2591_boundary_checked : decide (rawFrame00Block2590[rawFrame00Block2590.size-1]!.singletonWord < rawFrame00Block2591[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block2591_checked

end TanukiP62.RawSyndromeCover.CertificateData
