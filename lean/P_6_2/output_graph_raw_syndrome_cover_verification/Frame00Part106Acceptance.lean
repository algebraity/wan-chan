import P_6_2.output_graph_raw_syndrome_cover_verification.Frame00Part106
import P_6_2.output_graph_raw_syndrome_cover_verification.Frames
import P_6_2.output_graph_raw_syndrome_cover_verification.NormalizedTargets
import P_6_2.output_graph_raw_syndrome_cover_verification.Checks
import P_6_2.output_graph_raw_syndrome_cover_verification.AdjacentListEvaluation
import P_6_2.output_graph_raw_syndrome_cover_verification.Frame00Part105
namespace TanukiP62.RawSyndromeCover.CertificateData
open CoordinateSwapEvaluation
set_option maxHeartbeats 0
set_option maxRecDepth 100000

theorem rawFrame00Block3392_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block3392=true := by decide +kernel
theorem rawFrame00Block3392_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block3392=true := adjacent_block_sound 0 (by decide) rawFrame00Block3392 rawFrame00Block3392_adjacent_checked
theorem rawFrame00Block3392_size_checked : (rawFrame00Block3392.size==256)=true := by decide +kernel
theorem rawFrame00Block3392_boundary_checked : decide (rawFrame00Block3391[rawFrame00Block3391.size-1]!.singletonWord < rawFrame00Block3392[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block3392_checked

theorem rawFrame00Block3393_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block3393=true := by decide +kernel
theorem rawFrame00Block3393_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block3393=true := adjacent_block_sound 0 (by decide) rawFrame00Block3393 rawFrame00Block3393_adjacent_checked
theorem rawFrame00Block3393_size_checked : (rawFrame00Block3393.size==256)=true := by decide +kernel
theorem rawFrame00Block3393_boundary_checked : decide (rawFrame00Block3392[rawFrame00Block3392.size-1]!.singletonWord < rawFrame00Block3393[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block3393_checked

theorem rawFrame00Block3394_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block3394=true := by decide +kernel
theorem rawFrame00Block3394_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block3394=true := adjacent_block_sound 0 (by decide) rawFrame00Block3394 rawFrame00Block3394_adjacent_checked
theorem rawFrame00Block3394_size_checked : (rawFrame00Block3394.size==256)=true := by decide +kernel
theorem rawFrame00Block3394_boundary_checked : decide (rawFrame00Block3393[rawFrame00Block3393.size-1]!.singletonWord < rawFrame00Block3394[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block3394_checked

theorem rawFrame00Block3395_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block3395=true := by decide +kernel
theorem rawFrame00Block3395_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block3395=true := adjacent_block_sound 0 (by decide) rawFrame00Block3395 rawFrame00Block3395_adjacent_checked
theorem rawFrame00Block3395_size_checked : (rawFrame00Block3395.size==256)=true := by decide +kernel
theorem rawFrame00Block3395_boundary_checked : decide (rawFrame00Block3394[rawFrame00Block3394.size-1]!.singletonWord < rawFrame00Block3395[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block3395_checked

theorem rawFrame00Block3396_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block3396=true := by decide +kernel
theorem rawFrame00Block3396_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block3396=true := adjacent_block_sound 0 (by decide) rawFrame00Block3396 rawFrame00Block3396_adjacent_checked
theorem rawFrame00Block3396_size_checked : (rawFrame00Block3396.size==256)=true := by decide +kernel
theorem rawFrame00Block3396_boundary_checked : decide (rawFrame00Block3395[rawFrame00Block3395.size-1]!.singletonWord < rawFrame00Block3396[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block3396_checked

theorem rawFrame00Block3397_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block3397=true := by decide +kernel
theorem rawFrame00Block3397_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block3397=true := adjacent_block_sound 0 (by decide) rawFrame00Block3397 rawFrame00Block3397_adjacent_checked
theorem rawFrame00Block3397_size_checked : (rawFrame00Block3397.size==256)=true := by decide +kernel
theorem rawFrame00Block3397_boundary_checked : decide (rawFrame00Block3396[rawFrame00Block3396.size-1]!.singletonWord < rawFrame00Block3397[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block3397_checked

theorem rawFrame00Block3398_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block3398=true := by decide +kernel
theorem rawFrame00Block3398_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block3398=true := adjacent_block_sound 0 (by decide) rawFrame00Block3398 rawFrame00Block3398_adjacent_checked
theorem rawFrame00Block3398_size_checked : (rawFrame00Block3398.size==256)=true := by decide +kernel
theorem rawFrame00Block3398_boundary_checked : decide (rawFrame00Block3397[rawFrame00Block3397.size-1]!.singletonWord < rawFrame00Block3398[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block3398_checked

theorem rawFrame00Block3399_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block3399=true := by decide +kernel
theorem rawFrame00Block3399_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block3399=true := adjacent_block_sound 0 (by decide) rawFrame00Block3399 rawFrame00Block3399_adjacent_checked
theorem rawFrame00Block3399_size_checked : (rawFrame00Block3399.size==256)=true := by decide +kernel
theorem rawFrame00Block3399_boundary_checked : decide (rawFrame00Block3398[rawFrame00Block3398.size-1]!.singletonWord < rawFrame00Block3399[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block3399_checked

theorem rawFrame00Block3400_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block3400=true := by decide +kernel
theorem rawFrame00Block3400_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block3400=true := adjacent_block_sound 0 (by decide) rawFrame00Block3400 rawFrame00Block3400_adjacent_checked
theorem rawFrame00Block3400_size_checked : (rawFrame00Block3400.size==256)=true := by decide +kernel
theorem rawFrame00Block3400_boundary_checked : decide (rawFrame00Block3399[rawFrame00Block3399.size-1]!.singletonWord < rawFrame00Block3400[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block3400_checked

theorem rawFrame00Block3401_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block3401=true := by decide +kernel
theorem rawFrame00Block3401_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block3401=true := adjacent_block_sound 0 (by decide) rawFrame00Block3401 rawFrame00Block3401_adjacent_checked
theorem rawFrame00Block3401_size_checked : (rawFrame00Block3401.size==256)=true := by decide +kernel
theorem rawFrame00Block3401_boundary_checked : decide (rawFrame00Block3400[rawFrame00Block3400.size-1]!.singletonWord < rawFrame00Block3401[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block3401_checked

theorem rawFrame00Block3402_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block3402=true := by decide +kernel
theorem rawFrame00Block3402_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block3402=true := adjacent_block_sound 0 (by decide) rawFrame00Block3402 rawFrame00Block3402_adjacent_checked
theorem rawFrame00Block3402_size_checked : (rawFrame00Block3402.size==256)=true := by decide +kernel
theorem rawFrame00Block3402_boundary_checked : decide (rawFrame00Block3401[rawFrame00Block3401.size-1]!.singletonWord < rawFrame00Block3402[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block3402_checked

theorem rawFrame00Block3403_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block3403=true := by decide +kernel
theorem rawFrame00Block3403_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block3403=true := adjacent_block_sound 0 (by decide) rawFrame00Block3403 rawFrame00Block3403_adjacent_checked
theorem rawFrame00Block3403_size_checked : (rawFrame00Block3403.size==256)=true := by decide +kernel
theorem rawFrame00Block3403_boundary_checked : decide (rawFrame00Block3402[rawFrame00Block3402.size-1]!.singletonWord < rawFrame00Block3403[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block3403_checked

theorem rawFrame00Block3404_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block3404=true := by decide +kernel
theorem rawFrame00Block3404_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block3404=true := adjacent_block_sound 0 (by decide) rawFrame00Block3404 rawFrame00Block3404_adjacent_checked
theorem rawFrame00Block3404_size_checked : (rawFrame00Block3404.size==256)=true := by decide +kernel
theorem rawFrame00Block3404_boundary_checked : decide (rawFrame00Block3403[rawFrame00Block3403.size-1]!.singletonWord < rawFrame00Block3404[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block3404_checked

theorem rawFrame00Block3405_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block3405=true := by decide +kernel
theorem rawFrame00Block3405_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block3405=true := adjacent_block_sound 0 (by decide) rawFrame00Block3405 rawFrame00Block3405_adjacent_checked
theorem rawFrame00Block3405_size_checked : (rawFrame00Block3405.size==256)=true := by decide +kernel
theorem rawFrame00Block3405_boundary_checked : decide (rawFrame00Block3404[rawFrame00Block3404.size-1]!.singletonWord < rawFrame00Block3405[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block3405_checked

theorem rawFrame00Block3406_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block3406=true := by decide +kernel
theorem rawFrame00Block3406_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block3406=true := adjacent_block_sound 0 (by decide) rawFrame00Block3406 rawFrame00Block3406_adjacent_checked
theorem rawFrame00Block3406_size_checked : (rawFrame00Block3406.size==256)=true := by decide +kernel
theorem rawFrame00Block3406_boundary_checked : decide (rawFrame00Block3405[rawFrame00Block3405.size-1]!.singletonWord < rawFrame00Block3406[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block3406_checked

theorem rawFrame00Block3407_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block3407=true := by decide +kernel
theorem rawFrame00Block3407_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block3407=true := adjacent_block_sound 0 (by decide) rawFrame00Block3407 rawFrame00Block3407_adjacent_checked
theorem rawFrame00Block3407_size_checked : (rawFrame00Block3407.size==256)=true := by decide +kernel
theorem rawFrame00Block3407_boundary_checked : decide (rawFrame00Block3406[rawFrame00Block3406.size-1]!.singletonWord < rawFrame00Block3407[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block3407_checked

theorem rawFrame00Block3408_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block3408=true := by decide +kernel
theorem rawFrame00Block3408_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block3408=true := adjacent_block_sound 0 (by decide) rawFrame00Block3408 rawFrame00Block3408_adjacent_checked
theorem rawFrame00Block3408_size_checked : (rawFrame00Block3408.size==256)=true := by decide +kernel
theorem rawFrame00Block3408_boundary_checked : decide (rawFrame00Block3407[rawFrame00Block3407.size-1]!.singletonWord < rawFrame00Block3408[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block3408_checked

theorem rawFrame00Block3409_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block3409=true := by decide +kernel
theorem rawFrame00Block3409_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block3409=true := adjacent_block_sound 0 (by decide) rawFrame00Block3409 rawFrame00Block3409_adjacent_checked
theorem rawFrame00Block3409_size_checked : (rawFrame00Block3409.size==256)=true := by decide +kernel
theorem rawFrame00Block3409_boundary_checked : decide (rawFrame00Block3408[rawFrame00Block3408.size-1]!.singletonWord < rawFrame00Block3409[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block3409_checked

theorem rawFrame00Block3410_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block3410=true := by decide +kernel
theorem rawFrame00Block3410_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block3410=true := adjacent_block_sound 0 (by decide) rawFrame00Block3410 rawFrame00Block3410_adjacent_checked
theorem rawFrame00Block3410_size_checked : (rawFrame00Block3410.size==256)=true := by decide +kernel
theorem rawFrame00Block3410_boundary_checked : decide (rawFrame00Block3409[rawFrame00Block3409.size-1]!.singletonWord < rawFrame00Block3410[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block3410_checked

theorem rawFrame00Block3411_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block3411=true := by decide +kernel
theorem rawFrame00Block3411_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block3411=true := adjacent_block_sound 0 (by decide) rawFrame00Block3411 rawFrame00Block3411_adjacent_checked
theorem rawFrame00Block3411_size_checked : (rawFrame00Block3411.size==256)=true := by decide +kernel
theorem rawFrame00Block3411_boundary_checked : decide (rawFrame00Block3410[rawFrame00Block3410.size-1]!.singletonWord < rawFrame00Block3411[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block3411_checked

theorem rawFrame00Block3412_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block3412=true := by decide +kernel
theorem rawFrame00Block3412_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block3412=true := adjacent_block_sound 0 (by decide) rawFrame00Block3412 rawFrame00Block3412_adjacent_checked
theorem rawFrame00Block3412_size_checked : (rawFrame00Block3412.size==256)=true := by decide +kernel
theorem rawFrame00Block3412_boundary_checked : decide (rawFrame00Block3411[rawFrame00Block3411.size-1]!.singletonWord < rawFrame00Block3412[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block3412_checked

theorem rawFrame00Block3413_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block3413=true := by decide +kernel
theorem rawFrame00Block3413_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block3413=true := adjacent_block_sound 0 (by decide) rawFrame00Block3413 rawFrame00Block3413_adjacent_checked
theorem rawFrame00Block3413_size_checked : (rawFrame00Block3413.size==256)=true := by decide +kernel
theorem rawFrame00Block3413_boundary_checked : decide (rawFrame00Block3412[rawFrame00Block3412.size-1]!.singletonWord < rawFrame00Block3413[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block3413_checked

theorem rawFrame00Block3414_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block3414=true := by decide +kernel
theorem rawFrame00Block3414_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block3414=true := adjacent_block_sound 0 (by decide) rawFrame00Block3414 rawFrame00Block3414_adjacent_checked
theorem rawFrame00Block3414_size_checked : (rawFrame00Block3414.size==256)=true := by decide +kernel
theorem rawFrame00Block3414_boundary_checked : decide (rawFrame00Block3413[rawFrame00Block3413.size-1]!.singletonWord < rawFrame00Block3414[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block3414_checked

theorem rawFrame00Block3415_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block3415=true := by decide +kernel
theorem rawFrame00Block3415_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block3415=true := adjacent_block_sound 0 (by decide) rawFrame00Block3415 rawFrame00Block3415_adjacent_checked
theorem rawFrame00Block3415_size_checked : (rawFrame00Block3415.size==256)=true := by decide +kernel
theorem rawFrame00Block3415_boundary_checked : decide (rawFrame00Block3414[rawFrame00Block3414.size-1]!.singletonWord < rawFrame00Block3415[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block3415_checked

theorem rawFrame00Block3416_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block3416=true := by decide +kernel
theorem rawFrame00Block3416_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block3416=true := adjacent_block_sound 0 (by decide) rawFrame00Block3416 rawFrame00Block3416_adjacent_checked
theorem rawFrame00Block3416_size_checked : (rawFrame00Block3416.size==256)=true := by decide +kernel
theorem rawFrame00Block3416_boundary_checked : decide (rawFrame00Block3415[rawFrame00Block3415.size-1]!.singletonWord < rawFrame00Block3416[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block3416_checked

theorem rawFrame00Block3417_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block3417=true := by decide +kernel
theorem rawFrame00Block3417_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block3417=true := adjacent_block_sound 0 (by decide) rawFrame00Block3417 rawFrame00Block3417_adjacent_checked
theorem rawFrame00Block3417_size_checked : (rawFrame00Block3417.size==256)=true := by decide +kernel
theorem rawFrame00Block3417_boundary_checked : decide (rawFrame00Block3416[rawFrame00Block3416.size-1]!.singletonWord < rawFrame00Block3417[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block3417_checked

theorem rawFrame00Block3418_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block3418=true := by decide +kernel
theorem rawFrame00Block3418_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block3418=true := adjacent_block_sound 0 (by decide) rawFrame00Block3418 rawFrame00Block3418_adjacent_checked
theorem rawFrame00Block3418_size_checked : (rawFrame00Block3418.size==256)=true := by decide +kernel
theorem rawFrame00Block3418_boundary_checked : decide (rawFrame00Block3417[rawFrame00Block3417.size-1]!.singletonWord < rawFrame00Block3418[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block3418_checked

theorem rawFrame00Block3419_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block3419=true := by decide +kernel
theorem rawFrame00Block3419_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block3419=true := adjacent_block_sound 0 (by decide) rawFrame00Block3419 rawFrame00Block3419_adjacent_checked
theorem rawFrame00Block3419_size_checked : (rawFrame00Block3419.size==256)=true := by decide +kernel
theorem rawFrame00Block3419_boundary_checked : decide (rawFrame00Block3418[rawFrame00Block3418.size-1]!.singletonWord < rawFrame00Block3419[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block3419_checked

theorem rawFrame00Block3420_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block3420=true := by decide +kernel
theorem rawFrame00Block3420_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block3420=true := adjacent_block_sound 0 (by decide) rawFrame00Block3420 rawFrame00Block3420_adjacent_checked
theorem rawFrame00Block3420_size_checked : (rawFrame00Block3420.size==256)=true := by decide +kernel
theorem rawFrame00Block3420_boundary_checked : decide (rawFrame00Block3419[rawFrame00Block3419.size-1]!.singletonWord < rawFrame00Block3420[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block3420_checked

theorem rawFrame00Block3421_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block3421=true := by decide +kernel
theorem rawFrame00Block3421_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block3421=true := adjacent_block_sound 0 (by decide) rawFrame00Block3421 rawFrame00Block3421_adjacent_checked
theorem rawFrame00Block3421_size_checked : (rawFrame00Block3421.size==256)=true := by decide +kernel
theorem rawFrame00Block3421_boundary_checked : decide (rawFrame00Block3420[rawFrame00Block3420.size-1]!.singletonWord < rawFrame00Block3421[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block3421_checked

theorem rawFrame00Block3422_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block3422=true := by decide +kernel
theorem rawFrame00Block3422_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block3422=true := adjacent_block_sound 0 (by decide) rawFrame00Block3422 rawFrame00Block3422_adjacent_checked
theorem rawFrame00Block3422_size_checked : (rawFrame00Block3422.size==256)=true := by decide +kernel
theorem rawFrame00Block3422_boundary_checked : decide (rawFrame00Block3421[rawFrame00Block3421.size-1]!.singletonWord < rawFrame00Block3422[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block3422_checked

theorem rawFrame00Block3423_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block3423=true := by decide +kernel
theorem rawFrame00Block3423_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block3423=true := adjacent_block_sound 0 (by decide) rawFrame00Block3423 rawFrame00Block3423_adjacent_checked
theorem rawFrame00Block3423_size_checked : (rawFrame00Block3423.size==256)=true := by decide +kernel
theorem rawFrame00Block3423_boundary_checked : decide (rawFrame00Block3422[rawFrame00Block3422.size-1]!.singletonWord < rawFrame00Block3423[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block3423_checked

end TanukiP62.RawSyndromeCover.CertificateData
