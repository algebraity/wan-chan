import P_6_2.output_graph_raw_syndrome_cover_verification.Frame01Part075
import P_6_2.output_graph_raw_syndrome_cover_verification.Frames
import P_6_2.output_graph_raw_syndrome_cover_verification.NormalizedTargets
import P_6_2.output_graph_raw_syndrome_cover_verification.Checks
import P_6_2.output_graph_raw_syndrome_cover_verification.AdjacentListEvaluation
import P_6_2.output_graph_raw_syndrome_cover_verification.Frame01Part074
namespace TanukiP62.RawSyndromeCover.CertificateData
open CoordinateSwapEvaluation
set_option maxHeartbeats 0
set_option maxRecDepth 100000

theorem rawFrame01Block2400_adjacent_checked : adjacentBlockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) (familyProgram 1) rawFrame01Block2400=true := by decide +kernel
theorem rawFrame01Block2400_checked : blockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) rawFrame01Block2400=true := adjacent_block_sound 1 (by decide) rawFrame01Block2400 rawFrame01Block2400_adjacent_checked
theorem rawFrame01Block2400_size_checked : (rawFrame01Block2400.size==256)=true := by decide +kernel
theorem rawFrame01Block2400_boundary_checked : decide (rawFrame01Block2399[rawFrame01Block2399.size-1]!.singletonWord < rawFrame01Block2400[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame01Block2400_checked

theorem rawFrame01Block2401_adjacent_checked : adjacentBlockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) (familyProgram 1) rawFrame01Block2401=true := by decide +kernel
theorem rawFrame01Block2401_checked : blockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) rawFrame01Block2401=true := adjacent_block_sound 1 (by decide) rawFrame01Block2401 rawFrame01Block2401_adjacent_checked
theorem rawFrame01Block2401_size_checked : (rawFrame01Block2401.size==256)=true := by decide +kernel
theorem rawFrame01Block2401_boundary_checked : decide (rawFrame01Block2400[rawFrame01Block2400.size-1]!.singletonWord < rawFrame01Block2401[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame01Block2401_checked

theorem rawFrame01Block2402_adjacent_checked : adjacentBlockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) (familyProgram 1) rawFrame01Block2402=true := by decide +kernel
theorem rawFrame01Block2402_checked : blockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) rawFrame01Block2402=true := adjacent_block_sound 1 (by decide) rawFrame01Block2402 rawFrame01Block2402_adjacent_checked
theorem rawFrame01Block2402_size_checked : (rawFrame01Block2402.size==256)=true := by decide +kernel
theorem rawFrame01Block2402_boundary_checked : decide (rawFrame01Block2401[rawFrame01Block2401.size-1]!.singletonWord < rawFrame01Block2402[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame01Block2402_checked

theorem rawFrame01Block2403_adjacent_checked : adjacentBlockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) (familyProgram 1) rawFrame01Block2403=true := by decide +kernel
theorem rawFrame01Block2403_checked : blockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) rawFrame01Block2403=true := adjacent_block_sound 1 (by decide) rawFrame01Block2403 rawFrame01Block2403_adjacent_checked
theorem rawFrame01Block2403_size_checked : (rawFrame01Block2403.size==256)=true := by decide +kernel
theorem rawFrame01Block2403_boundary_checked : decide (rawFrame01Block2402[rawFrame01Block2402.size-1]!.singletonWord < rawFrame01Block2403[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame01Block2403_checked

theorem rawFrame01Block2404_adjacent_checked : adjacentBlockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) (familyProgram 1) rawFrame01Block2404=true := by decide +kernel
theorem rawFrame01Block2404_checked : blockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) rawFrame01Block2404=true := adjacent_block_sound 1 (by decide) rawFrame01Block2404 rawFrame01Block2404_adjacent_checked
theorem rawFrame01Block2404_size_checked : (rawFrame01Block2404.size==256)=true := by decide +kernel
theorem rawFrame01Block2404_boundary_checked : decide (rawFrame01Block2403[rawFrame01Block2403.size-1]!.singletonWord < rawFrame01Block2404[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame01Block2404_checked

theorem rawFrame01Block2405_adjacent_checked : adjacentBlockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) (familyProgram 1) rawFrame01Block2405=true := by decide +kernel
theorem rawFrame01Block2405_checked : blockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) rawFrame01Block2405=true := adjacent_block_sound 1 (by decide) rawFrame01Block2405 rawFrame01Block2405_adjacent_checked
theorem rawFrame01Block2405_size_checked : (rawFrame01Block2405.size==256)=true := by decide +kernel
theorem rawFrame01Block2405_boundary_checked : decide (rawFrame01Block2404[rawFrame01Block2404.size-1]!.singletonWord < rawFrame01Block2405[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame01Block2405_checked

theorem rawFrame01Block2406_adjacent_checked : adjacentBlockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) (familyProgram 1) rawFrame01Block2406=true := by decide +kernel
theorem rawFrame01Block2406_checked : blockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) rawFrame01Block2406=true := adjacent_block_sound 1 (by decide) rawFrame01Block2406 rawFrame01Block2406_adjacent_checked
theorem rawFrame01Block2406_size_checked : (rawFrame01Block2406.size==256)=true := by decide +kernel
theorem rawFrame01Block2406_boundary_checked : decide (rawFrame01Block2405[rawFrame01Block2405.size-1]!.singletonWord < rawFrame01Block2406[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame01Block2406_checked

theorem rawFrame01Block2407_adjacent_checked : adjacentBlockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) (familyProgram 1) rawFrame01Block2407=true := by decide +kernel
theorem rawFrame01Block2407_checked : blockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) rawFrame01Block2407=true := adjacent_block_sound 1 (by decide) rawFrame01Block2407 rawFrame01Block2407_adjacent_checked
theorem rawFrame01Block2407_size_checked : (rawFrame01Block2407.size==256)=true := by decide +kernel
theorem rawFrame01Block2407_boundary_checked : decide (rawFrame01Block2406[rawFrame01Block2406.size-1]!.singletonWord < rawFrame01Block2407[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame01Block2407_checked

theorem rawFrame01Block2408_adjacent_checked : adjacentBlockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) (familyProgram 1) rawFrame01Block2408=true := by decide +kernel
theorem rawFrame01Block2408_checked : blockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) rawFrame01Block2408=true := adjacent_block_sound 1 (by decide) rawFrame01Block2408 rawFrame01Block2408_adjacent_checked
theorem rawFrame01Block2408_size_checked : (rawFrame01Block2408.size==256)=true := by decide +kernel
theorem rawFrame01Block2408_boundary_checked : decide (rawFrame01Block2407[rawFrame01Block2407.size-1]!.singletonWord < rawFrame01Block2408[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame01Block2408_checked

theorem rawFrame01Block2409_adjacent_checked : adjacentBlockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) (familyProgram 1) rawFrame01Block2409=true := by decide +kernel
theorem rawFrame01Block2409_checked : blockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) rawFrame01Block2409=true := adjacent_block_sound 1 (by decide) rawFrame01Block2409 rawFrame01Block2409_adjacent_checked
theorem rawFrame01Block2409_size_checked : (rawFrame01Block2409.size==256)=true := by decide +kernel
theorem rawFrame01Block2409_boundary_checked : decide (rawFrame01Block2408[rawFrame01Block2408.size-1]!.singletonWord < rawFrame01Block2409[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame01Block2409_checked

theorem rawFrame01Block2410_adjacent_checked : adjacentBlockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) (familyProgram 1) rawFrame01Block2410=true := by decide +kernel
theorem rawFrame01Block2410_checked : blockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) rawFrame01Block2410=true := adjacent_block_sound 1 (by decide) rawFrame01Block2410 rawFrame01Block2410_adjacent_checked
theorem rawFrame01Block2410_size_checked : (rawFrame01Block2410.size==256)=true := by decide +kernel
theorem rawFrame01Block2410_boundary_checked : decide (rawFrame01Block2409[rawFrame01Block2409.size-1]!.singletonWord < rawFrame01Block2410[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame01Block2410_checked

theorem rawFrame01Block2411_adjacent_checked : adjacentBlockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) (familyProgram 1) rawFrame01Block2411=true := by decide +kernel
theorem rawFrame01Block2411_checked : blockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) rawFrame01Block2411=true := adjacent_block_sound 1 (by decide) rawFrame01Block2411 rawFrame01Block2411_adjacent_checked
theorem rawFrame01Block2411_size_checked : (rawFrame01Block2411.size==256)=true := by decide +kernel
theorem rawFrame01Block2411_boundary_checked : decide (rawFrame01Block2410[rawFrame01Block2410.size-1]!.singletonWord < rawFrame01Block2411[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame01Block2411_checked

theorem rawFrame01Block2412_adjacent_checked : adjacentBlockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) (familyProgram 1) rawFrame01Block2412=true := by decide +kernel
theorem rawFrame01Block2412_checked : blockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) rawFrame01Block2412=true := adjacent_block_sound 1 (by decide) rawFrame01Block2412 rawFrame01Block2412_adjacent_checked
theorem rawFrame01Block2412_size_checked : (rawFrame01Block2412.size==256)=true := by decide +kernel
theorem rawFrame01Block2412_boundary_checked : decide (rawFrame01Block2411[rawFrame01Block2411.size-1]!.singletonWord < rawFrame01Block2412[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame01Block2412_checked

theorem rawFrame01Block2413_adjacent_checked : adjacentBlockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) (familyProgram 1) rawFrame01Block2413=true := by decide +kernel
theorem rawFrame01Block2413_checked : blockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) rawFrame01Block2413=true := adjacent_block_sound 1 (by decide) rawFrame01Block2413 rawFrame01Block2413_adjacent_checked
theorem rawFrame01Block2413_size_checked : (rawFrame01Block2413.size==256)=true := by decide +kernel
theorem rawFrame01Block2413_boundary_checked : decide (rawFrame01Block2412[rawFrame01Block2412.size-1]!.singletonWord < rawFrame01Block2413[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame01Block2413_checked

theorem rawFrame01Block2414_adjacent_checked : adjacentBlockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) (familyProgram 1) rawFrame01Block2414=true := by decide +kernel
theorem rawFrame01Block2414_checked : blockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) rawFrame01Block2414=true := adjacent_block_sound 1 (by decide) rawFrame01Block2414 rawFrame01Block2414_adjacent_checked
theorem rawFrame01Block2414_size_checked : (rawFrame01Block2414.size==256)=true := by decide +kernel
theorem rawFrame01Block2414_boundary_checked : decide (rawFrame01Block2413[rawFrame01Block2413.size-1]!.singletonWord < rawFrame01Block2414[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame01Block2414_checked

theorem rawFrame01Block2415_adjacent_checked : adjacentBlockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) (familyProgram 1) rawFrame01Block2415=true := by decide +kernel
theorem rawFrame01Block2415_checked : blockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) rawFrame01Block2415=true := adjacent_block_sound 1 (by decide) rawFrame01Block2415 rawFrame01Block2415_adjacent_checked
theorem rawFrame01Block2415_size_checked : (rawFrame01Block2415.size==256)=true := by decide +kernel
theorem rawFrame01Block2415_boundary_checked : decide (rawFrame01Block2414[rawFrame01Block2414.size-1]!.singletonWord < rawFrame01Block2415[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame01Block2415_checked

theorem rawFrame01Block2416_adjacent_checked : adjacentBlockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) (familyProgram 1) rawFrame01Block2416=true := by decide +kernel
theorem rawFrame01Block2416_checked : blockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) rawFrame01Block2416=true := adjacent_block_sound 1 (by decide) rawFrame01Block2416 rawFrame01Block2416_adjacent_checked
theorem rawFrame01Block2416_size_checked : (rawFrame01Block2416.size==256)=true := by decide +kernel
theorem rawFrame01Block2416_boundary_checked : decide (rawFrame01Block2415[rawFrame01Block2415.size-1]!.singletonWord < rawFrame01Block2416[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame01Block2416_checked

theorem rawFrame01Block2417_adjacent_checked : adjacentBlockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) (familyProgram 1) rawFrame01Block2417=true := by decide +kernel
theorem rawFrame01Block2417_checked : blockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) rawFrame01Block2417=true := adjacent_block_sound 1 (by decide) rawFrame01Block2417 rawFrame01Block2417_adjacent_checked
theorem rawFrame01Block2417_size_checked : (rawFrame01Block2417.size==256)=true := by decide +kernel
theorem rawFrame01Block2417_boundary_checked : decide (rawFrame01Block2416[rawFrame01Block2416.size-1]!.singletonWord < rawFrame01Block2417[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame01Block2417_checked

theorem rawFrame01Block2418_adjacent_checked : adjacentBlockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) (familyProgram 1) rawFrame01Block2418=true := by decide +kernel
theorem rawFrame01Block2418_checked : blockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) rawFrame01Block2418=true := adjacent_block_sound 1 (by decide) rawFrame01Block2418 rawFrame01Block2418_adjacent_checked
theorem rawFrame01Block2418_size_checked : (rawFrame01Block2418.size==256)=true := by decide +kernel
theorem rawFrame01Block2418_boundary_checked : decide (rawFrame01Block2417[rawFrame01Block2417.size-1]!.singletonWord < rawFrame01Block2418[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame01Block2418_checked

theorem rawFrame01Block2419_adjacent_checked : adjacentBlockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) (familyProgram 1) rawFrame01Block2419=true := by decide +kernel
theorem rawFrame01Block2419_checked : blockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) rawFrame01Block2419=true := adjacent_block_sound 1 (by decide) rawFrame01Block2419 rawFrame01Block2419_adjacent_checked
theorem rawFrame01Block2419_size_checked : (rawFrame01Block2419.size==256)=true := by decide +kernel
theorem rawFrame01Block2419_boundary_checked : decide (rawFrame01Block2418[rawFrame01Block2418.size-1]!.singletonWord < rawFrame01Block2419[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame01Block2419_checked

theorem rawFrame01Block2420_adjacent_checked : adjacentBlockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) (familyProgram 1) rawFrame01Block2420=true := by decide +kernel
theorem rawFrame01Block2420_checked : blockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) rawFrame01Block2420=true := adjacent_block_sound 1 (by decide) rawFrame01Block2420 rawFrame01Block2420_adjacent_checked
theorem rawFrame01Block2420_size_checked : (rawFrame01Block2420.size==256)=true := by decide +kernel
theorem rawFrame01Block2420_boundary_checked : decide (rawFrame01Block2419[rawFrame01Block2419.size-1]!.singletonWord < rawFrame01Block2420[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame01Block2420_checked

theorem rawFrame01Block2421_adjacent_checked : adjacentBlockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) (familyProgram 1) rawFrame01Block2421=true := by decide +kernel
theorem rawFrame01Block2421_checked : blockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) rawFrame01Block2421=true := adjacent_block_sound 1 (by decide) rawFrame01Block2421 rawFrame01Block2421_adjacent_checked
theorem rawFrame01Block2421_size_checked : (rawFrame01Block2421.size==256)=true := by decide +kernel
theorem rawFrame01Block2421_boundary_checked : decide (rawFrame01Block2420[rawFrame01Block2420.size-1]!.singletonWord < rawFrame01Block2421[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame01Block2421_checked

theorem rawFrame01Block2422_adjacent_checked : adjacentBlockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) (familyProgram 1) rawFrame01Block2422=true := by decide +kernel
theorem rawFrame01Block2422_checked : blockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) rawFrame01Block2422=true := adjacent_block_sound 1 (by decide) rawFrame01Block2422 rawFrame01Block2422_adjacent_checked
theorem rawFrame01Block2422_size_checked : (rawFrame01Block2422.size==256)=true := by decide +kernel
theorem rawFrame01Block2422_boundary_checked : decide (rawFrame01Block2421[rawFrame01Block2421.size-1]!.singletonWord < rawFrame01Block2422[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame01Block2422_checked

theorem rawFrame01Block2423_adjacent_checked : adjacentBlockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) (familyProgram 1) rawFrame01Block2423=true := by decide +kernel
theorem rawFrame01Block2423_checked : blockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) rawFrame01Block2423=true := adjacent_block_sound 1 (by decide) rawFrame01Block2423 rawFrame01Block2423_adjacent_checked
theorem rawFrame01Block2423_size_checked : (rawFrame01Block2423.size==256)=true := by decide +kernel
theorem rawFrame01Block2423_boundary_checked : decide (rawFrame01Block2422[rawFrame01Block2422.size-1]!.singletonWord < rawFrame01Block2423[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame01Block2423_checked

theorem rawFrame01Block2424_adjacent_checked : adjacentBlockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) (familyProgram 1) rawFrame01Block2424=true := by decide +kernel
theorem rawFrame01Block2424_checked : blockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) rawFrame01Block2424=true := adjacent_block_sound 1 (by decide) rawFrame01Block2424 rawFrame01Block2424_adjacent_checked
theorem rawFrame01Block2424_size_checked : (rawFrame01Block2424.size==256)=true := by decide +kernel
theorem rawFrame01Block2424_boundary_checked : decide (rawFrame01Block2423[rawFrame01Block2423.size-1]!.singletonWord < rawFrame01Block2424[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame01Block2424_checked

theorem rawFrame01Block2425_adjacent_checked : adjacentBlockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) (familyProgram 1) rawFrame01Block2425=true := by decide +kernel
theorem rawFrame01Block2425_checked : blockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) rawFrame01Block2425=true := adjacent_block_sound 1 (by decide) rawFrame01Block2425 rawFrame01Block2425_adjacent_checked
theorem rawFrame01Block2425_size_checked : (rawFrame01Block2425.size==256)=true := by decide +kernel
theorem rawFrame01Block2425_boundary_checked : decide (rawFrame01Block2424[rawFrame01Block2424.size-1]!.singletonWord < rawFrame01Block2425[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame01Block2425_checked

theorem rawFrame01Block2426_adjacent_checked : adjacentBlockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) (familyProgram 1) rawFrame01Block2426=true := by decide +kernel
theorem rawFrame01Block2426_checked : blockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) rawFrame01Block2426=true := adjacent_block_sound 1 (by decide) rawFrame01Block2426 rawFrame01Block2426_adjacent_checked
theorem rawFrame01Block2426_size_checked : (rawFrame01Block2426.size==256)=true := by decide +kernel
theorem rawFrame01Block2426_boundary_checked : decide (rawFrame01Block2425[rawFrame01Block2425.size-1]!.singletonWord < rawFrame01Block2426[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame01Block2426_checked

theorem rawFrame01Block2427_adjacent_checked : adjacentBlockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) (familyProgram 1) rawFrame01Block2427=true := by decide +kernel
theorem rawFrame01Block2427_checked : blockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) rawFrame01Block2427=true := adjacent_block_sound 1 (by decide) rawFrame01Block2427 rawFrame01Block2427_adjacent_checked
theorem rawFrame01Block2427_size_checked : (rawFrame01Block2427.size==256)=true := by decide +kernel
theorem rawFrame01Block2427_boundary_checked : decide (rawFrame01Block2426[rawFrame01Block2426.size-1]!.singletonWord < rawFrame01Block2427[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame01Block2427_checked

theorem rawFrame01Block2428_adjacent_checked : adjacentBlockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) (familyProgram 1) rawFrame01Block2428=true := by decide +kernel
theorem rawFrame01Block2428_checked : blockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) rawFrame01Block2428=true := adjacent_block_sound 1 (by decide) rawFrame01Block2428 rawFrame01Block2428_adjacent_checked
theorem rawFrame01Block2428_size_checked : (rawFrame01Block2428.size==256)=true := by decide +kernel
theorem rawFrame01Block2428_boundary_checked : decide (rawFrame01Block2427[rawFrame01Block2427.size-1]!.singletonWord < rawFrame01Block2428[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame01Block2428_checked

theorem rawFrame01Block2429_adjacent_checked : adjacentBlockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) (familyProgram 1) rawFrame01Block2429=true := by decide +kernel
theorem rawFrame01Block2429_checked : blockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) rawFrame01Block2429=true := adjacent_block_sound 1 (by decide) rawFrame01Block2429 rawFrame01Block2429_adjacent_checked
theorem rawFrame01Block2429_size_checked : (rawFrame01Block2429.size==256)=true := by decide +kernel
theorem rawFrame01Block2429_boundary_checked : decide (rawFrame01Block2428[rawFrame01Block2428.size-1]!.singletonWord < rawFrame01Block2429[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame01Block2429_checked

theorem rawFrame01Block2430_adjacent_checked : adjacentBlockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) (familyProgram 1) rawFrame01Block2430=true := by decide +kernel
theorem rawFrame01Block2430_checked : blockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) rawFrame01Block2430=true := adjacent_block_sound 1 (by decide) rawFrame01Block2430 rawFrame01Block2430_adjacent_checked
theorem rawFrame01Block2430_size_checked : (rawFrame01Block2430.size==256)=true := by decide +kernel
theorem rawFrame01Block2430_boundary_checked : decide (rawFrame01Block2429[rawFrame01Block2429.size-1]!.singletonWord < rawFrame01Block2430[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame01Block2430_checked

theorem rawFrame01Block2431_adjacent_checked : adjacentBlockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) (familyProgram 1) rawFrame01Block2431=true := by decide +kernel
theorem rawFrame01Block2431_checked : blockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) rawFrame01Block2431=true := adjacent_block_sound 1 (by decide) rawFrame01Block2431 rawFrame01Block2431_adjacent_checked
theorem rawFrame01Block2431_size_checked : (rawFrame01Block2431.size==256)=true := by decide +kernel
theorem rawFrame01Block2431_boundary_checked : decide (rawFrame01Block2430[rawFrame01Block2430.size-1]!.singletonWord < rawFrame01Block2431[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame01Block2431_checked

end TanukiP62.RawSyndromeCover.CertificateData
