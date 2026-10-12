import P_6_2.output_graph_raw_syndrome_cover_verification.Frame00Part076
import P_6_2.output_graph_raw_syndrome_cover_verification.Frames
import P_6_2.output_graph_raw_syndrome_cover_verification.NormalizedTargets
import P_6_2.output_graph_raw_syndrome_cover_verification.Checks
import P_6_2.output_graph_raw_syndrome_cover_verification.AdjacentListEvaluation
import P_6_2.output_graph_raw_syndrome_cover_verification.Frame00Part075
namespace TanukiP62.RawSyndromeCover.CertificateData
open CoordinateSwapEvaluation
set_option maxHeartbeats 0
set_option maxRecDepth 100000

theorem rawFrame00Block2432_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block2432=true := by decide +kernel
theorem rawFrame00Block2432_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block2432=true := adjacent_block_sound 0 (by decide) rawFrame00Block2432 rawFrame00Block2432_adjacent_checked
theorem rawFrame00Block2432_size_checked : (rawFrame00Block2432.size==256)=true := by decide +kernel
theorem rawFrame00Block2432_boundary_checked : decide (rawFrame00Block2431[rawFrame00Block2431.size-1]!.singletonWord < rawFrame00Block2432[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block2432_checked

theorem rawFrame00Block2433_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block2433=true := by decide +kernel
theorem rawFrame00Block2433_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block2433=true := adjacent_block_sound 0 (by decide) rawFrame00Block2433 rawFrame00Block2433_adjacent_checked
theorem rawFrame00Block2433_size_checked : (rawFrame00Block2433.size==256)=true := by decide +kernel
theorem rawFrame00Block2433_boundary_checked : decide (rawFrame00Block2432[rawFrame00Block2432.size-1]!.singletonWord < rawFrame00Block2433[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block2433_checked

theorem rawFrame00Block2434_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block2434=true := by decide +kernel
theorem rawFrame00Block2434_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block2434=true := adjacent_block_sound 0 (by decide) rawFrame00Block2434 rawFrame00Block2434_adjacent_checked
theorem rawFrame00Block2434_size_checked : (rawFrame00Block2434.size==256)=true := by decide +kernel
theorem rawFrame00Block2434_boundary_checked : decide (rawFrame00Block2433[rawFrame00Block2433.size-1]!.singletonWord < rawFrame00Block2434[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block2434_checked

theorem rawFrame00Block2435_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block2435=true := by decide +kernel
theorem rawFrame00Block2435_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block2435=true := adjacent_block_sound 0 (by decide) rawFrame00Block2435 rawFrame00Block2435_adjacent_checked
theorem rawFrame00Block2435_size_checked : (rawFrame00Block2435.size==256)=true := by decide +kernel
theorem rawFrame00Block2435_boundary_checked : decide (rawFrame00Block2434[rawFrame00Block2434.size-1]!.singletonWord < rawFrame00Block2435[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block2435_checked

theorem rawFrame00Block2436_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block2436=true := by decide +kernel
theorem rawFrame00Block2436_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block2436=true := adjacent_block_sound 0 (by decide) rawFrame00Block2436 rawFrame00Block2436_adjacent_checked
theorem rawFrame00Block2436_size_checked : (rawFrame00Block2436.size==256)=true := by decide +kernel
theorem rawFrame00Block2436_boundary_checked : decide (rawFrame00Block2435[rawFrame00Block2435.size-1]!.singletonWord < rawFrame00Block2436[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block2436_checked

theorem rawFrame00Block2437_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block2437=true := by decide +kernel
theorem rawFrame00Block2437_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block2437=true := adjacent_block_sound 0 (by decide) rawFrame00Block2437 rawFrame00Block2437_adjacent_checked
theorem rawFrame00Block2437_size_checked : (rawFrame00Block2437.size==256)=true := by decide +kernel
theorem rawFrame00Block2437_boundary_checked : decide (rawFrame00Block2436[rawFrame00Block2436.size-1]!.singletonWord < rawFrame00Block2437[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block2437_checked

theorem rawFrame00Block2438_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block2438=true := by decide +kernel
theorem rawFrame00Block2438_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block2438=true := adjacent_block_sound 0 (by decide) rawFrame00Block2438 rawFrame00Block2438_adjacent_checked
theorem rawFrame00Block2438_size_checked : (rawFrame00Block2438.size==256)=true := by decide +kernel
theorem rawFrame00Block2438_boundary_checked : decide (rawFrame00Block2437[rawFrame00Block2437.size-1]!.singletonWord < rawFrame00Block2438[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block2438_checked

theorem rawFrame00Block2439_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block2439=true := by decide +kernel
theorem rawFrame00Block2439_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block2439=true := adjacent_block_sound 0 (by decide) rawFrame00Block2439 rawFrame00Block2439_adjacent_checked
theorem rawFrame00Block2439_size_checked : (rawFrame00Block2439.size==256)=true := by decide +kernel
theorem rawFrame00Block2439_boundary_checked : decide (rawFrame00Block2438[rawFrame00Block2438.size-1]!.singletonWord < rawFrame00Block2439[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block2439_checked

theorem rawFrame00Block2440_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block2440=true := by decide +kernel
theorem rawFrame00Block2440_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block2440=true := adjacent_block_sound 0 (by decide) rawFrame00Block2440 rawFrame00Block2440_adjacent_checked
theorem rawFrame00Block2440_size_checked : (rawFrame00Block2440.size==256)=true := by decide +kernel
theorem rawFrame00Block2440_boundary_checked : decide (rawFrame00Block2439[rawFrame00Block2439.size-1]!.singletonWord < rawFrame00Block2440[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block2440_checked

theorem rawFrame00Block2441_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block2441=true := by decide +kernel
theorem rawFrame00Block2441_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block2441=true := adjacent_block_sound 0 (by decide) rawFrame00Block2441 rawFrame00Block2441_adjacent_checked
theorem rawFrame00Block2441_size_checked : (rawFrame00Block2441.size==256)=true := by decide +kernel
theorem rawFrame00Block2441_boundary_checked : decide (rawFrame00Block2440[rawFrame00Block2440.size-1]!.singletonWord < rawFrame00Block2441[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block2441_checked

theorem rawFrame00Block2442_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block2442=true := by decide +kernel
theorem rawFrame00Block2442_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block2442=true := adjacent_block_sound 0 (by decide) rawFrame00Block2442 rawFrame00Block2442_adjacent_checked
theorem rawFrame00Block2442_size_checked : (rawFrame00Block2442.size==256)=true := by decide +kernel
theorem rawFrame00Block2442_boundary_checked : decide (rawFrame00Block2441[rawFrame00Block2441.size-1]!.singletonWord < rawFrame00Block2442[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block2442_checked

theorem rawFrame00Block2443_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block2443=true := by decide +kernel
theorem rawFrame00Block2443_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block2443=true := adjacent_block_sound 0 (by decide) rawFrame00Block2443 rawFrame00Block2443_adjacent_checked
theorem rawFrame00Block2443_size_checked : (rawFrame00Block2443.size==256)=true := by decide +kernel
theorem rawFrame00Block2443_boundary_checked : decide (rawFrame00Block2442[rawFrame00Block2442.size-1]!.singletonWord < rawFrame00Block2443[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block2443_checked

theorem rawFrame00Block2444_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block2444=true := by decide +kernel
theorem rawFrame00Block2444_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block2444=true := adjacent_block_sound 0 (by decide) rawFrame00Block2444 rawFrame00Block2444_adjacent_checked
theorem rawFrame00Block2444_size_checked : (rawFrame00Block2444.size==256)=true := by decide +kernel
theorem rawFrame00Block2444_boundary_checked : decide (rawFrame00Block2443[rawFrame00Block2443.size-1]!.singletonWord < rawFrame00Block2444[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block2444_checked

theorem rawFrame00Block2445_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block2445=true := by decide +kernel
theorem rawFrame00Block2445_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block2445=true := adjacent_block_sound 0 (by decide) rawFrame00Block2445 rawFrame00Block2445_adjacent_checked
theorem rawFrame00Block2445_size_checked : (rawFrame00Block2445.size==256)=true := by decide +kernel
theorem rawFrame00Block2445_boundary_checked : decide (rawFrame00Block2444[rawFrame00Block2444.size-1]!.singletonWord < rawFrame00Block2445[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block2445_checked

theorem rawFrame00Block2446_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block2446=true := by decide +kernel
theorem rawFrame00Block2446_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block2446=true := adjacent_block_sound 0 (by decide) rawFrame00Block2446 rawFrame00Block2446_adjacent_checked
theorem rawFrame00Block2446_size_checked : (rawFrame00Block2446.size==256)=true := by decide +kernel
theorem rawFrame00Block2446_boundary_checked : decide (rawFrame00Block2445[rawFrame00Block2445.size-1]!.singletonWord < rawFrame00Block2446[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block2446_checked

theorem rawFrame00Block2447_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block2447=true := by decide +kernel
theorem rawFrame00Block2447_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block2447=true := adjacent_block_sound 0 (by decide) rawFrame00Block2447 rawFrame00Block2447_adjacent_checked
theorem rawFrame00Block2447_size_checked : (rawFrame00Block2447.size==256)=true := by decide +kernel
theorem rawFrame00Block2447_boundary_checked : decide (rawFrame00Block2446[rawFrame00Block2446.size-1]!.singletonWord < rawFrame00Block2447[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block2447_checked

theorem rawFrame00Block2448_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block2448=true := by decide +kernel
theorem rawFrame00Block2448_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block2448=true := adjacent_block_sound 0 (by decide) rawFrame00Block2448 rawFrame00Block2448_adjacent_checked
theorem rawFrame00Block2448_size_checked : (rawFrame00Block2448.size==256)=true := by decide +kernel
theorem rawFrame00Block2448_boundary_checked : decide (rawFrame00Block2447[rawFrame00Block2447.size-1]!.singletonWord < rawFrame00Block2448[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block2448_checked

theorem rawFrame00Block2449_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block2449=true := by decide +kernel
theorem rawFrame00Block2449_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block2449=true := adjacent_block_sound 0 (by decide) rawFrame00Block2449 rawFrame00Block2449_adjacent_checked
theorem rawFrame00Block2449_size_checked : (rawFrame00Block2449.size==256)=true := by decide +kernel
theorem rawFrame00Block2449_boundary_checked : decide (rawFrame00Block2448[rawFrame00Block2448.size-1]!.singletonWord < rawFrame00Block2449[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block2449_checked

theorem rawFrame00Block2450_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block2450=true := by decide +kernel
theorem rawFrame00Block2450_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block2450=true := adjacent_block_sound 0 (by decide) rawFrame00Block2450 rawFrame00Block2450_adjacent_checked
theorem rawFrame00Block2450_size_checked : (rawFrame00Block2450.size==256)=true := by decide +kernel
theorem rawFrame00Block2450_boundary_checked : decide (rawFrame00Block2449[rawFrame00Block2449.size-1]!.singletonWord < rawFrame00Block2450[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block2450_checked

theorem rawFrame00Block2451_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block2451=true := by decide +kernel
theorem rawFrame00Block2451_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block2451=true := adjacent_block_sound 0 (by decide) rawFrame00Block2451 rawFrame00Block2451_adjacent_checked
theorem rawFrame00Block2451_size_checked : (rawFrame00Block2451.size==256)=true := by decide +kernel
theorem rawFrame00Block2451_boundary_checked : decide (rawFrame00Block2450[rawFrame00Block2450.size-1]!.singletonWord < rawFrame00Block2451[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block2451_checked

theorem rawFrame00Block2452_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block2452=true := by decide +kernel
theorem rawFrame00Block2452_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block2452=true := adjacent_block_sound 0 (by decide) rawFrame00Block2452 rawFrame00Block2452_adjacent_checked
theorem rawFrame00Block2452_size_checked : (rawFrame00Block2452.size==256)=true := by decide +kernel
theorem rawFrame00Block2452_boundary_checked : decide (rawFrame00Block2451[rawFrame00Block2451.size-1]!.singletonWord < rawFrame00Block2452[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block2452_checked

theorem rawFrame00Block2453_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block2453=true := by decide +kernel
theorem rawFrame00Block2453_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block2453=true := adjacent_block_sound 0 (by decide) rawFrame00Block2453 rawFrame00Block2453_adjacent_checked
theorem rawFrame00Block2453_size_checked : (rawFrame00Block2453.size==256)=true := by decide +kernel
theorem rawFrame00Block2453_boundary_checked : decide (rawFrame00Block2452[rawFrame00Block2452.size-1]!.singletonWord < rawFrame00Block2453[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block2453_checked

theorem rawFrame00Block2454_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block2454=true := by decide +kernel
theorem rawFrame00Block2454_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block2454=true := adjacent_block_sound 0 (by decide) rawFrame00Block2454 rawFrame00Block2454_adjacent_checked
theorem rawFrame00Block2454_size_checked : (rawFrame00Block2454.size==256)=true := by decide +kernel
theorem rawFrame00Block2454_boundary_checked : decide (rawFrame00Block2453[rawFrame00Block2453.size-1]!.singletonWord < rawFrame00Block2454[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block2454_checked

theorem rawFrame00Block2455_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block2455=true := by decide +kernel
theorem rawFrame00Block2455_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block2455=true := adjacent_block_sound 0 (by decide) rawFrame00Block2455 rawFrame00Block2455_adjacent_checked
theorem rawFrame00Block2455_size_checked : (rawFrame00Block2455.size==256)=true := by decide +kernel
theorem rawFrame00Block2455_boundary_checked : decide (rawFrame00Block2454[rawFrame00Block2454.size-1]!.singletonWord < rawFrame00Block2455[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block2455_checked

theorem rawFrame00Block2456_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block2456=true := by decide +kernel
theorem rawFrame00Block2456_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block2456=true := adjacent_block_sound 0 (by decide) rawFrame00Block2456 rawFrame00Block2456_adjacent_checked
theorem rawFrame00Block2456_size_checked : (rawFrame00Block2456.size==256)=true := by decide +kernel
theorem rawFrame00Block2456_boundary_checked : decide (rawFrame00Block2455[rawFrame00Block2455.size-1]!.singletonWord < rawFrame00Block2456[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block2456_checked

theorem rawFrame00Block2457_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block2457=true := by decide +kernel
theorem rawFrame00Block2457_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block2457=true := adjacent_block_sound 0 (by decide) rawFrame00Block2457 rawFrame00Block2457_adjacent_checked
theorem rawFrame00Block2457_size_checked : (rawFrame00Block2457.size==256)=true := by decide +kernel
theorem rawFrame00Block2457_boundary_checked : decide (rawFrame00Block2456[rawFrame00Block2456.size-1]!.singletonWord < rawFrame00Block2457[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block2457_checked

theorem rawFrame00Block2458_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block2458=true := by decide +kernel
theorem rawFrame00Block2458_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block2458=true := adjacent_block_sound 0 (by decide) rawFrame00Block2458 rawFrame00Block2458_adjacent_checked
theorem rawFrame00Block2458_size_checked : (rawFrame00Block2458.size==256)=true := by decide +kernel
theorem rawFrame00Block2458_boundary_checked : decide (rawFrame00Block2457[rawFrame00Block2457.size-1]!.singletonWord < rawFrame00Block2458[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block2458_checked

theorem rawFrame00Block2459_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block2459=true := by decide +kernel
theorem rawFrame00Block2459_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block2459=true := adjacent_block_sound 0 (by decide) rawFrame00Block2459 rawFrame00Block2459_adjacent_checked
theorem rawFrame00Block2459_size_checked : (rawFrame00Block2459.size==256)=true := by decide +kernel
theorem rawFrame00Block2459_boundary_checked : decide (rawFrame00Block2458[rawFrame00Block2458.size-1]!.singletonWord < rawFrame00Block2459[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block2459_checked

theorem rawFrame00Block2460_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block2460=true := by decide +kernel
theorem rawFrame00Block2460_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block2460=true := adjacent_block_sound 0 (by decide) rawFrame00Block2460 rawFrame00Block2460_adjacent_checked
theorem rawFrame00Block2460_size_checked : (rawFrame00Block2460.size==256)=true := by decide +kernel
theorem rawFrame00Block2460_boundary_checked : decide (rawFrame00Block2459[rawFrame00Block2459.size-1]!.singletonWord < rawFrame00Block2460[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block2460_checked

theorem rawFrame00Block2461_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block2461=true := by decide +kernel
theorem rawFrame00Block2461_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block2461=true := adjacent_block_sound 0 (by decide) rawFrame00Block2461 rawFrame00Block2461_adjacent_checked
theorem rawFrame00Block2461_size_checked : (rawFrame00Block2461.size==256)=true := by decide +kernel
theorem rawFrame00Block2461_boundary_checked : decide (rawFrame00Block2460[rawFrame00Block2460.size-1]!.singletonWord < rawFrame00Block2461[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block2461_checked

theorem rawFrame00Block2462_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block2462=true := by decide +kernel
theorem rawFrame00Block2462_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block2462=true := adjacent_block_sound 0 (by decide) rawFrame00Block2462 rawFrame00Block2462_adjacent_checked
theorem rawFrame00Block2462_size_checked : (rawFrame00Block2462.size==256)=true := by decide +kernel
theorem rawFrame00Block2462_boundary_checked : decide (rawFrame00Block2461[rawFrame00Block2461.size-1]!.singletonWord < rawFrame00Block2462[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block2462_checked

theorem rawFrame00Block2463_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block2463=true := by decide +kernel
theorem rawFrame00Block2463_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block2463=true := adjacent_block_sound 0 (by decide) rawFrame00Block2463 rawFrame00Block2463_adjacent_checked
theorem rawFrame00Block2463_size_checked : (rawFrame00Block2463.size==256)=true := by decide +kernel
theorem rawFrame00Block2463_boundary_checked : decide (rawFrame00Block2462[rawFrame00Block2462.size-1]!.singletonWord < rawFrame00Block2463[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block2463_checked

end TanukiP62.RawSyndromeCover.CertificateData
