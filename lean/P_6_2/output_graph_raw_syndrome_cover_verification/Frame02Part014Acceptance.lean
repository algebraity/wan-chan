import P_6_2.output_graph_raw_syndrome_cover_verification.Frame02Part014
import P_6_2.output_graph_raw_syndrome_cover_verification.Frames
import P_6_2.output_graph_raw_syndrome_cover_verification.NormalizedTargets
import P_6_2.output_graph_raw_syndrome_cover_verification.Checks
import P_6_2.output_graph_raw_syndrome_cover_verification.AdjacentListEvaluation
import P_6_2.output_graph_raw_syndrome_cover_verification.Frame02Part013
namespace TanukiP62.RawSyndromeCover.CertificateData
open CoordinateSwapEvaluation
set_option maxHeartbeats 0
set_option maxRecDepth 100000

theorem rawFrame02Block0448_adjacent_checked : adjacentBlockCheck (getRawFrame 2) targetLengths[2]! (getNormalizedTarget 2) (familyProgram 2) rawFrame02Block0448=true := by decide +kernel
theorem rawFrame02Block0448_checked : blockCheck (getRawFrame 2) targetLengths[2]! (getNormalizedTarget 2) rawFrame02Block0448=true := adjacent_block_sound 2 (by decide) rawFrame02Block0448 rawFrame02Block0448_adjacent_checked
theorem rawFrame02Block0448_size_checked : (rawFrame02Block0448.size==256)=true := by decide +kernel
theorem rawFrame02Block0448_boundary_checked : decide (rawFrame02Block0447[rawFrame02Block0447.size-1]!.singletonWord < rawFrame02Block0448[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame02Block0448_checked

theorem rawFrame02Block0449_adjacent_checked : adjacentBlockCheck (getRawFrame 2) targetLengths[2]! (getNormalizedTarget 2) (familyProgram 2) rawFrame02Block0449=true := by decide +kernel
theorem rawFrame02Block0449_checked : blockCheck (getRawFrame 2) targetLengths[2]! (getNormalizedTarget 2) rawFrame02Block0449=true := adjacent_block_sound 2 (by decide) rawFrame02Block0449 rawFrame02Block0449_adjacent_checked
theorem rawFrame02Block0449_size_checked : (rawFrame02Block0449.size==256)=true := by decide +kernel
theorem rawFrame02Block0449_boundary_checked : decide (rawFrame02Block0448[rawFrame02Block0448.size-1]!.singletonWord < rawFrame02Block0449[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame02Block0449_checked

theorem rawFrame02Block0450_adjacent_checked : adjacentBlockCheck (getRawFrame 2) targetLengths[2]! (getNormalizedTarget 2) (familyProgram 2) rawFrame02Block0450=true := by decide +kernel
theorem rawFrame02Block0450_checked : blockCheck (getRawFrame 2) targetLengths[2]! (getNormalizedTarget 2) rawFrame02Block0450=true := adjacent_block_sound 2 (by decide) rawFrame02Block0450 rawFrame02Block0450_adjacent_checked
theorem rawFrame02Block0450_size_checked : (rawFrame02Block0450.size==256)=true := by decide +kernel
theorem rawFrame02Block0450_boundary_checked : decide (rawFrame02Block0449[rawFrame02Block0449.size-1]!.singletonWord < rawFrame02Block0450[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame02Block0450_checked

theorem rawFrame02Block0451_adjacent_checked : adjacentBlockCheck (getRawFrame 2) targetLengths[2]! (getNormalizedTarget 2) (familyProgram 2) rawFrame02Block0451=true := by decide +kernel
theorem rawFrame02Block0451_checked : blockCheck (getRawFrame 2) targetLengths[2]! (getNormalizedTarget 2) rawFrame02Block0451=true := adjacent_block_sound 2 (by decide) rawFrame02Block0451 rawFrame02Block0451_adjacent_checked
theorem rawFrame02Block0451_size_checked : (rawFrame02Block0451.size==256)=true := by decide +kernel
theorem rawFrame02Block0451_boundary_checked : decide (rawFrame02Block0450[rawFrame02Block0450.size-1]!.singletonWord < rawFrame02Block0451[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame02Block0451_checked

theorem rawFrame02Block0452_adjacent_checked : adjacentBlockCheck (getRawFrame 2) targetLengths[2]! (getNormalizedTarget 2) (familyProgram 2) rawFrame02Block0452=true := by decide +kernel
theorem rawFrame02Block0452_checked : blockCheck (getRawFrame 2) targetLengths[2]! (getNormalizedTarget 2) rawFrame02Block0452=true := adjacent_block_sound 2 (by decide) rawFrame02Block0452 rawFrame02Block0452_adjacent_checked
theorem rawFrame02Block0452_size_checked : (rawFrame02Block0452.size==256)=true := by decide +kernel
theorem rawFrame02Block0452_boundary_checked : decide (rawFrame02Block0451[rawFrame02Block0451.size-1]!.singletonWord < rawFrame02Block0452[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame02Block0452_checked

theorem rawFrame02Block0453_adjacent_checked : adjacentBlockCheck (getRawFrame 2) targetLengths[2]! (getNormalizedTarget 2) (familyProgram 2) rawFrame02Block0453=true := by decide +kernel
theorem rawFrame02Block0453_checked : blockCheck (getRawFrame 2) targetLengths[2]! (getNormalizedTarget 2) rawFrame02Block0453=true := adjacent_block_sound 2 (by decide) rawFrame02Block0453 rawFrame02Block0453_adjacent_checked
theorem rawFrame02Block0453_size_checked : (rawFrame02Block0453.size==256)=true := by decide +kernel
theorem rawFrame02Block0453_boundary_checked : decide (rawFrame02Block0452[rawFrame02Block0452.size-1]!.singletonWord < rawFrame02Block0453[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame02Block0453_checked

theorem rawFrame02Block0454_adjacent_checked : adjacentBlockCheck (getRawFrame 2) targetLengths[2]! (getNormalizedTarget 2) (familyProgram 2) rawFrame02Block0454=true := by decide +kernel
theorem rawFrame02Block0454_checked : blockCheck (getRawFrame 2) targetLengths[2]! (getNormalizedTarget 2) rawFrame02Block0454=true := adjacent_block_sound 2 (by decide) rawFrame02Block0454 rawFrame02Block0454_adjacent_checked
theorem rawFrame02Block0454_size_checked : (rawFrame02Block0454.size==256)=true := by decide +kernel
theorem rawFrame02Block0454_boundary_checked : decide (rawFrame02Block0453[rawFrame02Block0453.size-1]!.singletonWord < rawFrame02Block0454[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame02Block0454_checked

theorem rawFrame02Block0455_adjacent_checked : adjacentBlockCheck (getRawFrame 2) targetLengths[2]! (getNormalizedTarget 2) (familyProgram 2) rawFrame02Block0455=true := by decide +kernel
theorem rawFrame02Block0455_checked : blockCheck (getRawFrame 2) targetLengths[2]! (getNormalizedTarget 2) rawFrame02Block0455=true := adjacent_block_sound 2 (by decide) rawFrame02Block0455 rawFrame02Block0455_adjacent_checked
theorem rawFrame02Block0455_size_checked : (rawFrame02Block0455.size==256)=true := by decide +kernel
theorem rawFrame02Block0455_boundary_checked : decide (rawFrame02Block0454[rawFrame02Block0454.size-1]!.singletonWord < rawFrame02Block0455[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame02Block0455_checked

theorem rawFrame02Block0456_adjacent_checked : adjacentBlockCheck (getRawFrame 2) targetLengths[2]! (getNormalizedTarget 2) (familyProgram 2) rawFrame02Block0456=true := by decide +kernel
theorem rawFrame02Block0456_checked : blockCheck (getRawFrame 2) targetLengths[2]! (getNormalizedTarget 2) rawFrame02Block0456=true := adjacent_block_sound 2 (by decide) rawFrame02Block0456 rawFrame02Block0456_adjacent_checked
theorem rawFrame02Block0456_size_checked : (rawFrame02Block0456.size==256)=true := by decide +kernel
theorem rawFrame02Block0456_boundary_checked : decide (rawFrame02Block0455[rawFrame02Block0455.size-1]!.singletonWord < rawFrame02Block0456[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame02Block0456_checked

theorem rawFrame02Block0457_adjacent_checked : adjacentBlockCheck (getRawFrame 2) targetLengths[2]! (getNormalizedTarget 2) (familyProgram 2) rawFrame02Block0457=true := by decide +kernel
theorem rawFrame02Block0457_checked : blockCheck (getRawFrame 2) targetLengths[2]! (getNormalizedTarget 2) rawFrame02Block0457=true := adjacent_block_sound 2 (by decide) rawFrame02Block0457 rawFrame02Block0457_adjacent_checked
theorem rawFrame02Block0457_size_checked : (rawFrame02Block0457.size==256)=true := by decide +kernel
theorem rawFrame02Block0457_boundary_checked : decide (rawFrame02Block0456[rawFrame02Block0456.size-1]!.singletonWord < rawFrame02Block0457[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame02Block0457_checked

theorem rawFrame02Block0458_adjacent_checked : adjacentBlockCheck (getRawFrame 2) targetLengths[2]! (getNormalizedTarget 2) (familyProgram 2) rawFrame02Block0458=true := by decide +kernel
theorem rawFrame02Block0458_checked : blockCheck (getRawFrame 2) targetLengths[2]! (getNormalizedTarget 2) rawFrame02Block0458=true := adjacent_block_sound 2 (by decide) rawFrame02Block0458 rawFrame02Block0458_adjacent_checked
theorem rawFrame02Block0458_size_checked : (rawFrame02Block0458.size==256)=true := by decide +kernel
theorem rawFrame02Block0458_boundary_checked : decide (rawFrame02Block0457[rawFrame02Block0457.size-1]!.singletonWord < rawFrame02Block0458[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame02Block0458_checked

theorem rawFrame02Block0459_adjacent_checked : adjacentBlockCheck (getRawFrame 2) targetLengths[2]! (getNormalizedTarget 2) (familyProgram 2) rawFrame02Block0459=true := by decide +kernel
theorem rawFrame02Block0459_checked : blockCheck (getRawFrame 2) targetLengths[2]! (getNormalizedTarget 2) rawFrame02Block0459=true := adjacent_block_sound 2 (by decide) rawFrame02Block0459 rawFrame02Block0459_adjacent_checked
theorem rawFrame02Block0459_size_checked : (rawFrame02Block0459.size==256)=true := by decide +kernel
theorem rawFrame02Block0459_boundary_checked : decide (rawFrame02Block0458[rawFrame02Block0458.size-1]!.singletonWord < rawFrame02Block0459[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame02Block0459_checked

theorem rawFrame02Block0460_adjacent_checked : adjacentBlockCheck (getRawFrame 2) targetLengths[2]! (getNormalizedTarget 2) (familyProgram 2) rawFrame02Block0460=true := by decide +kernel
theorem rawFrame02Block0460_checked : blockCheck (getRawFrame 2) targetLengths[2]! (getNormalizedTarget 2) rawFrame02Block0460=true := adjacent_block_sound 2 (by decide) rawFrame02Block0460 rawFrame02Block0460_adjacent_checked
theorem rawFrame02Block0460_size_checked : (rawFrame02Block0460.size==256)=true := by decide +kernel
theorem rawFrame02Block0460_boundary_checked : decide (rawFrame02Block0459[rawFrame02Block0459.size-1]!.singletonWord < rawFrame02Block0460[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame02Block0460_checked

theorem rawFrame02Block0461_adjacent_checked : adjacentBlockCheck (getRawFrame 2) targetLengths[2]! (getNormalizedTarget 2) (familyProgram 2) rawFrame02Block0461=true := by decide +kernel
theorem rawFrame02Block0461_checked : blockCheck (getRawFrame 2) targetLengths[2]! (getNormalizedTarget 2) rawFrame02Block0461=true := adjacent_block_sound 2 (by decide) rawFrame02Block0461 rawFrame02Block0461_adjacent_checked
theorem rawFrame02Block0461_size_checked : (rawFrame02Block0461.size==256)=true := by decide +kernel
theorem rawFrame02Block0461_boundary_checked : decide (rawFrame02Block0460[rawFrame02Block0460.size-1]!.singletonWord < rawFrame02Block0461[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame02Block0461_checked

theorem rawFrame02Block0462_adjacent_checked : adjacentBlockCheck (getRawFrame 2) targetLengths[2]! (getNormalizedTarget 2) (familyProgram 2) rawFrame02Block0462=true := by decide +kernel
theorem rawFrame02Block0462_checked : blockCheck (getRawFrame 2) targetLengths[2]! (getNormalizedTarget 2) rawFrame02Block0462=true := adjacent_block_sound 2 (by decide) rawFrame02Block0462 rawFrame02Block0462_adjacent_checked
theorem rawFrame02Block0462_size_checked : (rawFrame02Block0462.size==256)=true := by decide +kernel
theorem rawFrame02Block0462_boundary_checked : decide (rawFrame02Block0461[rawFrame02Block0461.size-1]!.singletonWord < rawFrame02Block0462[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame02Block0462_checked

theorem rawFrame02Block0463_adjacent_checked : adjacentBlockCheck (getRawFrame 2) targetLengths[2]! (getNormalizedTarget 2) (familyProgram 2) rawFrame02Block0463=true := by decide +kernel
theorem rawFrame02Block0463_checked : blockCheck (getRawFrame 2) targetLengths[2]! (getNormalizedTarget 2) rawFrame02Block0463=true := adjacent_block_sound 2 (by decide) rawFrame02Block0463 rawFrame02Block0463_adjacent_checked
theorem rawFrame02Block0463_size_checked : (rawFrame02Block0463.size==256)=true := by decide +kernel
theorem rawFrame02Block0463_boundary_checked : decide (rawFrame02Block0462[rawFrame02Block0462.size-1]!.singletonWord < rawFrame02Block0463[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame02Block0463_checked

theorem rawFrame02Block0464_adjacent_checked : adjacentBlockCheck (getRawFrame 2) targetLengths[2]! (getNormalizedTarget 2) (familyProgram 2) rawFrame02Block0464=true := by decide +kernel
theorem rawFrame02Block0464_checked : blockCheck (getRawFrame 2) targetLengths[2]! (getNormalizedTarget 2) rawFrame02Block0464=true := adjacent_block_sound 2 (by decide) rawFrame02Block0464 rawFrame02Block0464_adjacent_checked
theorem rawFrame02Block0464_size_checked : (rawFrame02Block0464.size==256)=true := by decide +kernel
theorem rawFrame02Block0464_boundary_checked : decide (rawFrame02Block0463[rawFrame02Block0463.size-1]!.singletonWord < rawFrame02Block0464[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame02Block0464_checked

theorem rawFrame02Block0465_adjacent_checked : adjacentBlockCheck (getRawFrame 2) targetLengths[2]! (getNormalizedTarget 2) (familyProgram 2) rawFrame02Block0465=true := by decide +kernel
theorem rawFrame02Block0465_checked : blockCheck (getRawFrame 2) targetLengths[2]! (getNormalizedTarget 2) rawFrame02Block0465=true := adjacent_block_sound 2 (by decide) rawFrame02Block0465 rawFrame02Block0465_adjacent_checked
theorem rawFrame02Block0465_size_checked : (rawFrame02Block0465.size==256)=true := by decide +kernel
theorem rawFrame02Block0465_boundary_checked : decide (rawFrame02Block0464[rawFrame02Block0464.size-1]!.singletonWord < rawFrame02Block0465[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame02Block0465_checked

theorem rawFrame02Block0466_adjacent_checked : adjacentBlockCheck (getRawFrame 2) targetLengths[2]! (getNormalizedTarget 2) (familyProgram 2) rawFrame02Block0466=true := by decide +kernel
theorem rawFrame02Block0466_checked : blockCheck (getRawFrame 2) targetLengths[2]! (getNormalizedTarget 2) rawFrame02Block0466=true := adjacent_block_sound 2 (by decide) rawFrame02Block0466 rawFrame02Block0466_adjacent_checked
theorem rawFrame02Block0466_size_checked : (rawFrame02Block0466.size==256)=true := by decide +kernel
theorem rawFrame02Block0466_boundary_checked : decide (rawFrame02Block0465[rawFrame02Block0465.size-1]!.singletonWord < rawFrame02Block0466[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame02Block0466_checked

theorem rawFrame02Block0467_adjacent_checked : adjacentBlockCheck (getRawFrame 2) targetLengths[2]! (getNormalizedTarget 2) (familyProgram 2) rawFrame02Block0467=true := by decide +kernel
theorem rawFrame02Block0467_checked : blockCheck (getRawFrame 2) targetLengths[2]! (getNormalizedTarget 2) rawFrame02Block0467=true := adjacent_block_sound 2 (by decide) rawFrame02Block0467 rawFrame02Block0467_adjacent_checked
theorem rawFrame02Block0467_size_checked : (rawFrame02Block0467.size==256)=true := by decide +kernel
theorem rawFrame02Block0467_boundary_checked : decide (rawFrame02Block0466[rawFrame02Block0466.size-1]!.singletonWord < rawFrame02Block0467[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame02Block0467_checked

theorem rawFrame02Block0468_adjacent_checked : adjacentBlockCheck (getRawFrame 2) targetLengths[2]! (getNormalizedTarget 2) (familyProgram 2) rawFrame02Block0468=true := by decide +kernel
theorem rawFrame02Block0468_checked : blockCheck (getRawFrame 2) targetLengths[2]! (getNormalizedTarget 2) rawFrame02Block0468=true := adjacent_block_sound 2 (by decide) rawFrame02Block0468 rawFrame02Block0468_adjacent_checked
theorem rawFrame02Block0468_size_checked : (rawFrame02Block0468.size==256)=true := by decide +kernel
theorem rawFrame02Block0468_boundary_checked : decide (rawFrame02Block0467[rawFrame02Block0467.size-1]!.singletonWord < rawFrame02Block0468[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame02Block0468_checked

theorem rawFrame02Block0469_adjacent_checked : adjacentBlockCheck (getRawFrame 2) targetLengths[2]! (getNormalizedTarget 2) (familyProgram 2) rawFrame02Block0469=true := by decide +kernel
theorem rawFrame02Block0469_checked : blockCheck (getRawFrame 2) targetLengths[2]! (getNormalizedTarget 2) rawFrame02Block0469=true := adjacent_block_sound 2 (by decide) rawFrame02Block0469 rawFrame02Block0469_adjacent_checked
theorem rawFrame02Block0469_size_checked : (rawFrame02Block0469.size==256)=true := by decide +kernel
theorem rawFrame02Block0469_boundary_checked : decide (rawFrame02Block0468[rawFrame02Block0468.size-1]!.singletonWord < rawFrame02Block0469[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame02Block0469_checked

theorem rawFrame02Block0470_adjacent_checked : adjacentBlockCheck (getRawFrame 2) targetLengths[2]! (getNormalizedTarget 2) (familyProgram 2) rawFrame02Block0470=true := by decide +kernel
theorem rawFrame02Block0470_checked : blockCheck (getRawFrame 2) targetLengths[2]! (getNormalizedTarget 2) rawFrame02Block0470=true := adjacent_block_sound 2 (by decide) rawFrame02Block0470 rawFrame02Block0470_adjacent_checked
theorem rawFrame02Block0470_size_checked : (rawFrame02Block0470.size==256)=true := by decide +kernel
theorem rawFrame02Block0470_boundary_checked : decide (rawFrame02Block0469[rawFrame02Block0469.size-1]!.singletonWord < rawFrame02Block0470[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame02Block0470_checked

theorem rawFrame02Block0471_adjacent_checked : adjacentBlockCheck (getRawFrame 2) targetLengths[2]! (getNormalizedTarget 2) (familyProgram 2) rawFrame02Block0471=true := by decide +kernel
theorem rawFrame02Block0471_checked : blockCheck (getRawFrame 2) targetLengths[2]! (getNormalizedTarget 2) rawFrame02Block0471=true := adjacent_block_sound 2 (by decide) rawFrame02Block0471 rawFrame02Block0471_adjacent_checked
theorem rawFrame02Block0471_size_checked : (rawFrame02Block0471.size==256)=true := by decide +kernel
theorem rawFrame02Block0471_boundary_checked : decide (rawFrame02Block0470[rawFrame02Block0470.size-1]!.singletonWord < rawFrame02Block0471[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame02Block0471_checked

theorem rawFrame02Block0472_adjacent_checked : adjacentBlockCheck (getRawFrame 2) targetLengths[2]! (getNormalizedTarget 2) (familyProgram 2) rawFrame02Block0472=true := by decide +kernel
theorem rawFrame02Block0472_checked : blockCheck (getRawFrame 2) targetLengths[2]! (getNormalizedTarget 2) rawFrame02Block0472=true := adjacent_block_sound 2 (by decide) rawFrame02Block0472 rawFrame02Block0472_adjacent_checked
theorem rawFrame02Block0472_size_checked : (rawFrame02Block0472.size==256)=true := by decide +kernel
theorem rawFrame02Block0472_boundary_checked : decide (rawFrame02Block0471[rawFrame02Block0471.size-1]!.singletonWord < rawFrame02Block0472[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame02Block0472_checked

theorem rawFrame02Block0473_adjacent_checked : adjacentBlockCheck (getRawFrame 2) targetLengths[2]! (getNormalizedTarget 2) (familyProgram 2) rawFrame02Block0473=true := by decide +kernel
theorem rawFrame02Block0473_checked : blockCheck (getRawFrame 2) targetLengths[2]! (getNormalizedTarget 2) rawFrame02Block0473=true := adjacent_block_sound 2 (by decide) rawFrame02Block0473 rawFrame02Block0473_adjacent_checked
theorem rawFrame02Block0473_size_checked : (rawFrame02Block0473.size==256)=true := by decide +kernel
theorem rawFrame02Block0473_boundary_checked : decide (rawFrame02Block0472[rawFrame02Block0472.size-1]!.singletonWord < rawFrame02Block0473[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame02Block0473_checked

theorem rawFrame02Block0474_adjacent_checked : adjacentBlockCheck (getRawFrame 2) targetLengths[2]! (getNormalizedTarget 2) (familyProgram 2) rawFrame02Block0474=true := by decide +kernel
theorem rawFrame02Block0474_checked : blockCheck (getRawFrame 2) targetLengths[2]! (getNormalizedTarget 2) rawFrame02Block0474=true := adjacent_block_sound 2 (by decide) rawFrame02Block0474 rawFrame02Block0474_adjacent_checked
theorem rawFrame02Block0474_size_checked : (rawFrame02Block0474.size==256)=true := by decide +kernel
theorem rawFrame02Block0474_boundary_checked : decide (rawFrame02Block0473[rawFrame02Block0473.size-1]!.singletonWord < rawFrame02Block0474[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame02Block0474_checked

theorem rawFrame02Block0475_adjacent_checked : adjacentBlockCheck (getRawFrame 2) targetLengths[2]! (getNormalizedTarget 2) (familyProgram 2) rawFrame02Block0475=true := by decide +kernel
theorem rawFrame02Block0475_checked : blockCheck (getRawFrame 2) targetLengths[2]! (getNormalizedTarget 2) rawFrame02Block0475=true := adjacent_block_sound 2 (by decide) rawFrame02Block0475 rawFrame02Block0475_adjacent_checked
theorem rawFrame02Block0475_size_checked : (rawFrame02Block0475.size==256)=true := by decide +kernel
theorem rawFrame02Block0475_boundary_checked : decide (rawFrame02Block0474[rawFrame02Block0474.size-1]!.singletonWord < rawFrame02Block0475[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame02Block0475_checked

theorem rawFrame02Block0476_adjacent_checked : adjacentBlockCheck (getRawFrame 2) targetLengths[2]! (getNormalizedTarget 2) (familyProgram 2) rawFrame02Block0476=true := by decide +kernel
theorem rawFrame02Block0476_checked : blockCheck (getRawFrame 2) targetLengths[2]! (getNormalizedTarget 2) rawFrame02Block0476=true := adjacent_block_sound 2 (by decide) rawFrame02Block0476 rawFrame02Block0476_adjacent_checked
theorem rawFrame02Block0476_size_checked : (rawFrame02Block0476.size==256)=true := by decide +kernel
theorem rawFrame02Block0476_boundary_checked : decide (rawFrame02Block0475[rawFrame02Block0475.size-1]!.singletonWord < rawFrame02Block0476[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame02Block0476_checked

theorem rawFrame02Block0477_adjacent_checked : adjacentBlockCheck (getRawFrame 2) targetLengths[2]! (getNormalizedTarget 2) (familyProgram 2) rawFrame02Block0477=true := by decide +kernel
theorem rawFrame02Block0477_checked : blockCheck (getRawFrame 2) targetLengths[2]! (getNormalizedTarget 2) rawFrame02Block0477=true := adjacent_block_sound 2 (by decide) rawFrame02Block0477 rawFrame02Block0477_adjacent_checked
theorem rawFrame02Block0477_size_checked : (rawFrame02Block0477.size==256)=true := by decide +kernel
theorem rawFrame02Block0477_boundary_checked : decide (rawFrame02Block0476[rawFrame02Block0476.size-1]!.singletonWord < rawFrame02Block0477[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame02Block0477_checked

theorem rawFrame02Block0478_adjacent_checked : adjacentBlockCheck (getRawFrame 2) targetLengths[2]! (getNormalizedTarget 2) (familyProgram 2) rawFrame02Block0478=true := by decide +kernel
theorem rawFrame02Block0478_checked : blockCheck (getRawFrame 2) targetLengths[2]! (getNormalizedTarget 2) rawFrame02Block0478=true := adjacent_block_sound 2 (by decide) rawFrame02Block0478 rawFrame02Block0478_adjacent_checked
theorem rawFrame02Block0478_size_checked : (rawFrame02Block0478.size==256)=true := by decide +kernel
theorem rawFrame02Block0478_boundary_checked : decide (rawFrame02Block0477[rawFrame02Block0477.size-1]!.singletonWord < rawFrame02Block0478[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame02Block0478_checked

theorem rawFrame02Block0479_adjacent_checked : adjacentBlockCheck (getRawFrame 2) targetLengths[2]! (getNormalizedTarget 2) (familyProgram 2) rawFrame02Block0479=true := by decide +kernel
theorem rawFrame02Block0479_checked : blockCheck (getRawFrame 2) targetLengths[2]! (getNormalizedTarget 2) rawFrame02Block0479=true := adjacent_block_sound 2 (by decide) rawFrame02Block0479 rawFrame02Block0479_adjacent_checked
theorem rawFrame02Block0479_size_checked : (rawFrame02Block0479.size==256)=true := by decide +kernel
theorem rawFrame02Block0479_boundary_checked : decide (rawFrame02Block0478[rawFrame02Block0478.size-1]!.singletonWord < rawFrame02Block0479[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame02Block0479_checked

end TanukiP62.RawSyndromeCover.CertificateData
