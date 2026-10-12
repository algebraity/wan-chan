import P_6_2.output_graph_raw_syndrome_cover_verification.Frame00Part077
import P_6_2.output_graph_raw_syndrome_cover_verification.Frames
import P_6_2.output_graph_raw_syndrome_cover_verification.NormalizedTargets
import P_6_2.output_graph_raw_syndrome_cover_verification.Checks
import P_6_2.output_graph_raw_syndrome_cover_verification.AdjacentListEvaluation
import P_6_2.output_graph_raw_syndrome_cover_verification.Frame00Part076
namespace TanukiP62.RawSyndromeCover.CertificateData
open CoordinateSwapEvaluation
set_option maxHeartbeats 0
set_option maxRecDepth 100000

theorem rawFrame00Block2464_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block2464=true := by decide +kernel
theorem rawFrame00Block2464_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block2464=true := adjacent_block_sound 0 (by decide) rawFrame00Block2464 rawFrame00Block2464_adjacent_checked
theorem rawFrame00Block2464_size_checked : (rawFrame00Block2464.size==256)=true := by decide +kernel
theorem rawFrame00Block2464_boundary_checked : decide (rawFrame00Block2463[rawFrame00Block2463.size-1]!.singletonWord < rawFrame00Block2464[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block2464_checked

theorem rawFrame00Block2465_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block2465=true := by decide +kernel
theorem rawFrame00Block2465_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block2465=true := adjacent_block_sound 0 (by decide) rawFrame00Block2465 rawFrame00Block2465_adjacent_checked
theorem rawFrame00Block2465_size_checked : (rawFrame00Block2465.size==256)=true := by decide +kernel
theorem rawFrame00Block2465_boundary_checked : decide (rawFrame00Block2464[rawFrame00Block2464.size-1]!.singletonWord < rawFrame00Block2465[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block2465_checked

theorem rawFrame00Block2466_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block2466=true := by decide +kernel
theorem rawFrame00Block2466_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block2466=true := adjacent_block_sound 0 (by decide) rawFrame00Block2466 rawFrame00Block2466_adjacent_checked
theorem rawFrame00Block2466_size_checked : (rawFrame00Block2466.size==256)=true := by decide +kernel
theorem rawFrame00Block2466_boundary_checked : decide (rawFrame00Block2465[rawFrame00Block2465.size-1]!.singletonWord < rawFrame00Block2466[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block2466_checked

theorem rawFrame00Block2467_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block2467=true := by decide +kernel
theorem rawFrame00Block2467_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block2467=true := adjacent_block_sound 0 (by decide) rawFrame00Block2467 rawFrame00Block2467_adjacent_checked
theorem rawFrame00Block2467_size_checked : (rawFrame00Block2467.size==256)=true := by decide +kernel
theorem rawFrame00Block2467_boundary_checked : decide (rawFrame00Block2466[rawFrame00Block2466.size-1]!.singletonWord < rawFrame00Block2467[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block2467_checked

theorem rawFrame00Block2468_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block2468=true := by decide +kernel
theorem rawFrame00Block2468_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block2468=true := adjacent_block_sound 0 (by decide) rawFrame00Block2468 rawFrame00Block2468_adjacent_checked
theorem rawFrame00Block2468_size_checked : (rawFrame00Block2468.size==256)=true := by decide +kernel
theorem rawFrame00Block2468_boundary_checked : decide (rawFrame00Block2467[rawFrame00Block2467.size-1]!.singletonWord < rawFrame00Block2468[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block2468_checked

theorem rawFrame00Block2469_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block2469=true := by decide +kernel
theorem rawFrame00Block2469_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block2469=true := adjacent_block_sound 0 (by decide) rawFrame00Block2469 rawFrame00Block2469_adjacent_checked
theorem rawFrame00Block2469_size_checked : (rawFrame00Block2469.size==256)=true := by decide +kernel
theorem rawFrame00Block2469_boundary_checked : decide (rawFrame00Block2468[rawFrame00Block2468.size-1]!.singletonWord < rawFrame00Block2469[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block2469_checked

theorem rawFrame00Block2470_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block2470=true := by decide +kernel
theorem rawFrame00Block2470_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block2470=true := adjacent_block_sound 0 (by decide) rawFrame00Block2470 rawFrame00Block2470_adjacent_checked
theorem rawFrame00Block2470_size_checked : (rawFrame00Block2470.size==256)=true := by decide +kernel
theorem rawFrame00Block2470_boundary_checked : decide (rawFrame00Block2469[rawFrame00Block2469.size-1]!.singletonWord < rawFrame00Block2470[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block2470_checked

theorem rawFrame00Block2471_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block2471=true := by decide +kernel
theorem rawFrame00Block2471_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block2471=true := adjacent_block_sound 0 (by decide) rawFrame00Block2471 rawFrame00Block2471_adjacent_checked
theorem rawFrame00Block2471_size_checked : (rawFrame00Block2471.size==256)=true := by decide +kernel
theorem rawFrame00Block2471_boundary_checked : decide (rawFrame00Block2470[rawFrame00Block2470.size-1]!.singletonWord < rawFrame00Block2471[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block2471_checked

theorem rawFrame00Block2472_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block2472=true := by decide +kernel
theorem rawFrame00Block2472_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block2472=true := adjacent_block_sound 0 (by decide) rawFrame00Block2472 rawFrame00Block2472_adjacent_checked
theorem rawFrame00Block2472_size_checked : (rawFrame00Block2472.size==256)=true := by decide +kernel
theorem rawFrame00Block2472_boundary_checked : decide (rawFrame00Block2471[rawFrame00Block2471.size-1]!.singletonWord < rawFrame00Block2472[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block2472_checked

theorem rawFrame00Block2473_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block2473=true := by decide +kernel
theorem rawFrame00Block2473_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block2473=true := adjacent_block_sound 0 (by decide) rawFrame00Block2473 rawFrame00Block2473_adjacent_checked
theorem rawFrame00Block2473_size_checked : (rawFrame00Block2473.size==256)=true := by decide +kernel
theorem rawFrame00Block2473_boundary_checked : decide (rawFrame00Block2472[rawFrame00Block2472.size-1]!.singletonWord < rawFrame00Block2473[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block2473_checked

theorem rawFrame00Block2474_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block2474=true := by decide +kernel
theorem rawFrame00Block2474_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block2474=true := adjacent_block_sound 0 (by decide) rawFrame00Block2474 rawFrame00Block2474_adjacent_checked
theorem rawFrame00Block2474_size_checked : (rawFrame00Block2474.size==256)=true := by decide +kernel
theorem rawFrame00Block2474_boundary_checked : decide (rawFrame00Block2473[rawFrame00Block2473.size-1]!.singletonWord < rawFrame00Block2474[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block2474_checked

theorem rawFrame00Block2475_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block2475=true := by decide +kernel
theorem rawFrame00Block2475_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block2475=true := adjacent_block_sound 0 (by decide) rawFrame00Block2475 rawFrame00Block2475_adjacent_checked
theorem rawFrame00Block2475_size_checked : (rawFrame00Block2475.size==256)=true := by decide +kernel
theorem rawFrame00Block2475_boundary_checked : decide (rawFrame00Block2474[rawFrame00Block2474.size-1]!.singletonWord < rawFrame00Block2475[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block2475_checked

theorem rawFrame00Block2476_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block2476=true := by decide +kernel
theorem rawFrame00Block2476_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block2476=true := adjacent_block_sound 0 (by decide) rawFrame00Block2476 rawFrame00Block2476_adjacent_checked
theorem rawFrame00Block2476_size_checked : (rawFrame00Block2476.size==256)=true := by decide +kernel
theorem rawFrame00Block2476_boundary_checked : decide (rawFrame00Block2475[rawFrame00Block2475.size-1]!.singletonWord < rawFrame00Block2476[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block2476_checked

theorem rawFrame00Block2477_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block2477=true := by decide +kernel
theorem rawFrame00Block2477_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block2477=true := adjacent_block_sound 0 (by decide) rawFrame00Block2477 rawFrame00Block2477_adjacent_checked
theorem rawFrame00Block2477_size_checked : (rawFrame00Block2477.size==256)=true := by decide +kernel
theorem rawFrame00Block2477_boundary_checked : decide (rawFrame00Block2476[rawFrame00Block2476.size-1]!.singletonWord < rawFrame00Block2477[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block2477_checked

theorem rawFrame00Block2478_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block2478=true := by decide +kernel
theorem rawFrame00Block2478_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block2478=true := adjacent_block_sound 0 (by decide) rawFrame00Block2478 rawFrame00Block2478_adjacent_checked
theorem rawFrame00Block2478_size_checked : (rawFrame00Block2478.size==256)=true := by decide +kernel
theorem rawFrame00Block2478_boundary_checked : decide (rawFrame00Block2477[rawFrame00Block2477.size-1]!.singletonWord < rawFrame00Block2478[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block2478_checked

theorem rawFrame00Block2479_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block2479=true := by decide +kernel
theorem rawFrame00Block2479_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block2479=true := adjacent_block_sound 0 (by decide) rawFrame00Block2479 rawFrame00Block2479_adjacent_checked
theorem rawFrame00Block2479_size_checked : (rawFrame00Block2479.size==256)=true := by decide +kernel
theorem rawFrame00Block2479_boundary_checked : decide (rawFrame00Block2478[rawFrame00Block2478.size-1]!.singletonWord < rawFrame00Block2479[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block2479_checked

theorem rawFrame00Block2480_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block2480=true := by decide +kernel
theorem rawFrame00Block2480_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block2480=true := adjacent_block_sound 0 (by decide) rawFrame00Block2480 rawFrame00Block2480_adjacent_checked
theorem rawFrame00Block2480_size_checked : (rawFrame00Block2480.size==256)=true := by decide +kernel
theorem rawFrame00Block2480_boundary_checked : decide (rawFrame00Block2479[rawFrame00Block2479.size-1]!.singletonWord < rawFrame00Block2480[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block2480_checked

theorem rawFrame00Block2481_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block2481=true := by decide +kernel
theorem rawFrame00Block2481_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block2481=true := adjacent_block_sound 0 (by decide) rawFrame00Block2481 rawFrame00Block2481_adjacent_checked
theorem rawFrame00Block2481_size_checked : (rawFrame00Block2481.size==256)=true := by decide +kernel
theorem rawFrame00Block2481_boundary_checked : decide (rawFrame00Block2480[rawFrame00Block2480.size-1]!.singletonWord < rawFrame00Block2481[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block2481_checked

theorem rawFrame00Block2482_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block2482=true := by decide +kernel
theorem rawFrame00Block2482_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block2482=true := adjacent_block_sound 0 (by decide) rawFrame00Block2482 rawFrame00Block2482_adjacent_checked
theorem rawFrame00Block2482_size_checked : (rawFrame00Block2482.size==256)=true := by decide +kernel
theorem rawFrame00Block2482_boundary_checked : decide (rawFrame00Block2481[rawFrame00Block2481.size-1]!.singletonWord < rawFrame00Block2482[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block2482_checked

theorem rawFrame00Block2483_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block2483=true := by decide +kernel
theorem rawFrame00Block2483_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block2483=true := adjacent_block_sound 0 (by decide) rawFrame00Block2483 rawFrame00Block2483_adjacent_checked
theorem rawFrame00Block2483_size_checked : (rawFrame00Block2483.size==256)=true := by decide +kernel
theorem rawFrame00Block2483_boundary_checked : decide (rawFrame00Block2482[rawFrame00Block2482.size-1]!.singletonWord < rawFrame00Block2483[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block2483_checked

theorem rawFrame00Block2484_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block2484=true := by decide +kernel
theorem rawFrame00Block2484_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block2484=true := adjacent_block_sound 0 (by decide) rawFrame00Block2484 rawFrame00Block2484_adjacent_checked
theorem rawFrame00Block2484_size_checked : (rawFrame00Block2484.size==256)=true := by decide +kernel
theorem rawFrame00Block2484_boundary_checked : decide (rawFrame00Block2483[rawFrame00Block2483.size-1]!.singletonWord < rawFrame00Block2484[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block2484_checked

theorem rawFrame00Block2485_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block2485=true := by decide +kernel
theorem rawFrame00Block2485_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block2485=true := adjacent_block_sound 0 (by decide) rawFrame00Block2485 rawFrame00Block2485_adjacent_checked
theorem rawFrame00Block2485_size_checked : (rawFrame00Block2485.size==256)=true := by decide +kernel
theorem rawFrame00Block2485_boundary_checked : decide (rawFrame00Block2484[rawFrame00Block2484.size-1]!.singletonWord < rawFrame00Block2485[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block2485_checked

theorem rawFrame00Block2486_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block2486=true := by decide +kernel
theorem rawFrame00Block2486_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block2486=true := adjacent_block_sound 0 (by decide) rawFrame00Block2486 rawFrame00Block2486_adjacent_checked
theorem rawFrame00Block2486_size_checked : (rawFrame00Block2486.size==256)=true := by decide +kernel
theorem rawFrame00Block2486_boundary_checked : decide (rawFrame00Block2485[rawFrame00Block2485.size-1]!.singletonWord < rawFrame00Block2486[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block2486_checked

theorem rawFrame00Block2487_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block2487=true := by decide +kernel
theorem rawFrame00Block2487_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block2487=true := adjacent_block_sound 0 (by decide) rawFrame00Block2487 rawFrame00Block2487_adjacent_checked
theorem rawFrame00Block2487_size_checked : (rawFrame00Block2487.size==256)=true := by decide +kernel
theorem rawFrame00Block2487_boundary_checked : decide (rawFrame00Block2486[rawFrame00Block2486.size-1]!.singletonWord < rawFrame00Block2487[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block2487_checked

theorem rawFrame00Block2488_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block2488=true := by decide +kernel
theorem rawFrame00Block2488_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block2488=true := adjacent_block_sound 0 (by decide) rawFrame00Block2488 rawFrame00Block2488_adjacent_checked
theorem rawFrame00Block2488_size_checked : (rawFrame00Block2488.size==256)=true := by decide +kernel
theorem rawFrame00Block2488_boundary_checked : decide (rawFrame00Block2487[rawFrame00Block2487.size-1]!.singletonWord < rawFrame00Block2488[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block2488_checked

theorem rawFrame00Block2489_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block2489=true := by decide +kernel
theorem rawFrame00Block2489_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block2489=true := adjacent_block_sound 0 (by decide) rawFrame00Block2489 rawFrame00Block2489_adjacent_checked
theorem rawFrame00Block2489_size_checked : (rawFrame00Block2489.size==256)=true := by decide +kernel
theorem rawFrame00Block2489_boundary_checked : decide (rawFrame00Block2488[rawFrame00Block2488.size-1]!.singletonWord < rawFrame00Block2489[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block2489_checked

theorem rawFrame00Block2490_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block2490=true := by decide +kernel
theorem rawFrame00Block2490_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block2490=true := adjacent_block_sound 0 (by decide) rawFrame00Block2490 rawFrame00Block2490_adjacent_checked
theorem rawFrame00Block2490_size_checked : (rawFrame00Block2490.size==256)=true := by decide +kernel
theorem rawFrame00Block2490_boundary_checked : decide (rawFrame00Block2489[rawFrame00Block2489.size-1]!.singletonWord < rawFrame00Block2490[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block2490_checked

theorem rawFrame00Block2491_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block2491=true := by decide +kernel
theorem rawFrame00Block2491_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block2491=true := adjacent_block_sound 0 (by decide) rawFrame00Block2491 rawFrame00Block2491_adjacent_checked
theorem rawFrame00Block2491_size_checked : (rawFrame00Block2491.size==256)=true := by decide +kernel
theorem rawFrame00Block2491_boundary_checked : decide (rawFrame00Block2490[rawFrame00Block2490.size-1]!.singletonWord < rawFrame00Block2491[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block2491_checked

theorem rawFrame00Block2492_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block2492=true := by decide +kernel
theorem rawFrame00Block2492_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block2492=true := adjacent_block_sound 0 (by decide) rawFrame00Block2492 rawFrame00Block2492_adjacent_checked
theorem rawFrame00Block2492_size_checked : (rawFrame00Block2492.size==256)=true := by decide +kernel
theorem rawFrame00Block2492_boundary_checked : decide (rawFrame00Block2491[rawFrame00Block2491.size-1]!.singletonWord < rawFrame00Block2492[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block2492_checked

theorem rawFrame00Block2493_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block2493=true := by decide +kernel
theorem rawFrame00Block2493_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block2493=true := adjacent_block_sound 0 (by decide) rawFrame00Block2493 rawFrame00Block2493_adjacent_checked
theorem rawFrame00Block2493_size_checked : (rawFrame00Block2493.size==256)=true := by decide +kernel
theorem rawFrame00Block2493_boundary_checked : decide (rawFrame00Block2492[rawFrame00Block2492.size-1]!.singletonWord < rawFrame00Block2493[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block2493_checked

theorem rawFrame00Block2494_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block2494=true := by decide +kernel
theorem rawFrame00Block2494_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block2494=true := adjacent_block_sound 0 (by decide) rawFrame00Block2494 rawFrame00Block2494_adjacent_checked
theorem rawFrame00Block2494_size_checked : (rawFrame00Block2494.size==256)=true := by decide +kernel
theorem rawFrame00Block2494_boundary_checked : decide (rawFrame00Block2493[rawFrame00Block2493.size-1]!.singletonWord < rawFrame00Block2494[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block2494_checked

theorem rawFrame00Block2495_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block2495=true := by decide +kernel
theorem rawFrame00Block2495_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block2495=true := adjacent_block_sound 0 (by decide) rawFrame00Block2495 rawFrame00Block2495_adjacent_checked
theorem rawFrame00Block2495_size_checked : (rawFrame00Block2495.size==256)=true := by decide +kernel
theorem rawFrame00Block2495_boundary_checked : decide (rawFrame00Block2494[rawFrame00Block2494.size-1]!.singletonWord < rawFrame00Block2495[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block2495_checked

end TanukiP62.RawSyndromeCover.CertificateData
