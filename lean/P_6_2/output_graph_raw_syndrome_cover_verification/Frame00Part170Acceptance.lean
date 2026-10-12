import P_6_2.output_graph_raw_syndrome_cover_verification.Frame00Part170
import P_6_2.output_graph_raw_syndrome_cover_verification.Frames
import P_6_2.output_graph_raw_syndrome_cover_verification.NormalizedTargets
import P_6_2.output_graph_raw_syndrome_cover_verification.Checks
import P_6_2.output_graph_raw_syndrome_cover_verification.AdjacentListEvaluation
import P_6_2.output_graph_raw_syndrome_cover_verification.Frame00Part169
namespace TanukiP62.RawSyndromeCover.CertificateData
open CoordinateSwapEvaluation
set_option maxHeartbeats 0
set_option maxRecDepth 100000

theorem rawFrame00Block5440_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block5440=true := by decide +kernel
theorem rawFrame00Block5440_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block5440=true := adjacent_block_sound 0 (by decide) rawFrame00Block5440 rawFrame00Block5440_adjacent_checked
theorem rawFrame00Block5440_size_checked : (rawFrame00Block5440.size==256)=true := by decide +kernel
theorem rawFrame00Block5440_boundary_checked : decide (rawFrame00Block5439[rawFrame00Block5439.size-1]!.singletonWord < rawFrame00Block5440[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block5440_checked

theorem rawFrame00Block5441_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block5441=true := by decide +kernel
theorem rawFrame00Block5441_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block5441=true := adjacent_block_sound 0 (by decide) rawFrame00Block5441 rawFrame00Block5441_adjacent_checked
theorem rawFrame00Block5441_size_checked : (rawFrame00Block5441.size==256)=true := by decide +kernel
theorem rawFrame00Block5441_boundary_checked : decide (rawFrame00Block5440[rawFrame00Block5440.size-1]!.singletonWord < rawFrame00Block5441[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block5441_checked

theorem rawFrame00Block5442_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block5442=true := by decide +kernel
theorem rawFrame00Block5442_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block5442=true := adjacent_block_sound 0 (by decide) rawFrame00Block5442 rawFrame00Block5442_adjacent_checked
theorem rawFrame00Block5442_size_checked : (rawFrame00Block5442.size==256)=true := by decide +kernel
theorem rawFrame00Block5442_boundary_checked : decide (rawFrame00Block5441[rawFrame00Block5441.size-1]!.singletonWord < rawFrame00Block5442[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block5442_checked

theorem rawFrame00Block5443_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block5443=true := by decide +kernel
theorem rawFrame00Block5443_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block5443=true := adjacent_block_sound 0 (by decide) rawFrame00Block5443 rawFrame00Block5443_adjacent_checked
theorem rawFrame00Block5443_size_checked : (rawFrame00Block5443.size==256)=true := by decide +kernel
theorem rawFrame00Block5443_boundary_checked : decide (rawFrame00Block5442[rawFrame00Block5442.size-1]!.singletonWord < rawFrame00Block5443[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block5443_checked

theorem rawFrame00Block5444_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block5444=true := by decide +kernel
theorem rawFrame00Block5444_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block5444=true := adjacent_block_sound 0 (by decide) rawFrame00Block5444 rawFrame00Block5444_adjacent_checked
theorem rawFrame00Block5444_size_checked : (rawFrame00Block5444.size==256)=true := by decide +kernel
theorem rawFrame00Block5444_boundary_checked : decide (rawFrame00Block5443[rawFrame00Block5443.size-1]!.singletonWord < rawFrame00Block5444[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block5444_checked

theorem rawFrame00Block5445_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block5445=true := by decide +kernel
theorem rawFrame00Block5445_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block5445=true := adjacent_block_sound 0 (by decide) rawFrame00Block5445 rawFrame00Block5445_adjacent_checked
theorem rawFrame00Block5445_size_checked : (rawFrame00Block5445.size==256)=true := by decide +kernel
theorem rawFrame00Block5445_boundary_checked : decide (rawFrame00Block5444[rawFrame00Block5444.size-1]!.singletonWord < rawFrame00Block5445[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block5445_checked

theorem rawFrame00Block5446_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block5446=true := by decide +kernel
theorem rawFrame00Block5446_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block5446=true := adjacent_block_sound 0 (by decide) rawFrame00Block5446 rawFrame00Block5446_adjacent_checked
theorem rawFrame00Block5446_size_checked : (rawFrame00Block5446.size==256)=true := by decide +kernel
theorem rawFrame00Block5446_boundary_checked : decide (rawFrame00Block5445[rawFrame00Block5445.size-1]!.singletonWord < rawFrame00Block5446[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block5446_checked

theorem rawFrame00Block5447_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block5447=true := by decide +kernel
theorem rawFrame00Block5447_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block5447=true := adjacent_block_sound 0 (by decide) rawFrame00Block5447 rawFrame00Block5447_adjacent_checked
theorem rawFrame00Block5447_size_checked : (rawFrame00Block5447.size==256)=true := by decide +kernel
theorem rawFrame00Block5447_boundary_checked : decide (rawFrame00Block5446[rawFrame00Block5446.size-1]!.singletonWord < rawFrame00Block5447[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block5447_checked

theorem rawFrame00Block5448_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block5448=true := by decide +kernel
theorem rawFrame00Block5448_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block5448=true := adjacent_block_sound 0 (by decide) rawFrame00Block5448 rawFrame00Block5448_adjacent_checked
theorem rawFrame00Block5448_size_checked : (rawFrame00Block5448.size==256)=true := by decide +kernel
theorem rawFrame00Block5448_boundary_checked : decide (rawFrame00Block5447[rawFrame00Block5447.size-1]!.singletonWord < rawFrame00Block5448[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block5448_checked

theorem rawFrame00Block5449_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block5449=true := by decide +kernel
theorem rawFrame00Block5449_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block5449=true := adjacent_block_sound 0 (by decide) rawFrame00Block5449 rawFrame00Block5449_adjacent_checked
theorem rawFrame00Block5449_size_checked : (rawFrame00Block5449.size==256)=true := by decide +kernel
theorem rawFrame00Block5449_boundary_checked : decide (rawFrame00Block5448[rawFrame00Block5448.size-1]!.singletonWord < rawFrame00Block5449[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block5449_checked

theorem rawFrame00Block5450_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block5450=true := by decide +kernel
theorem rawFrame00Block5450_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block5450=true := adjacent_block_sound 0 (by decide) rawFrame00Block5450 rawFrame00Block5450_adjacent_checked
theorem rawFrame00Block5450_size_checked : (rawFrame00Block5450.size==256)=true := by decide +kernel
theorem rawFrame00Block5450_boundary_checked : decide (rawFrame00Block5449[rawFrame00Block5449.size-1]!.singletonWord < rawFrame00Block5450[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block5450_checked

theorem rawFrame00Block5451_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block5451=true := by decide +kernel
theorem rawFrame00Block5451_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block5451=true := adjacent_block_sound 0 (by decide) rawFrame00Block5451 rawFrame00Block5451_adjacent_checked
theorem rawFrame00Block5451_size_checked : (rawFrame00Block5451.size==256)=true := by decide +kernel
theorem rawFrame00Block5451_boundary_checked : decide (rawFrame00Block5450[rawFrame00Block5450.size-1]!.singletonWord < rawFrame00Block5451[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block5451_checked

theorem rawFrame00Block5452_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block5452=true := by decide +kernel
theorem rawFrame00Block5452_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block5452=true := adjacent_block_sound 0 (by decide) rawFrame00Block5452 rawFrame00Block5452_adjacent_checked
theorem rawFrame00Block5452_size_checked : (rawFrame00Block5452.size==256)=true := by decide +kernel
theorem rawFrame00Block5452_boundary_checked : decide (rawFrame00Block5451[rawFrame00Block5451.size-1]!.singletonWord < rawFrame00Block5452[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block5452_checked

theorem rawFrame00Block5453_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block5453=true := by decide +kernel
theorem rawFrame00Block5453_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block5453=true := adjacent_block_sound 0 (by decide) rawFrame00Block5453 rawFrame00Block5453_adjacent_checked
theorem rawFrame00Block5453_size_checked : (rawFrame00Block5453.size==256)=true := by decide +kernel
theorem rawFrame00Block5453_boundary_checked : decide (rawFrame00Block5452[rawFrame00Block5452.size-1]!.singletonWord < rawFrame00Block5453[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block5453_checked

theorem rawFrame00Block5454_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block5454=true := by decide +kernel
theorem rawFrame00Block5454_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block5454=true := adjacent_block_sound 0 (by decide) rawFrame00Block5454 rawFrame00Block5454_adjacent_checked
theorem rawFrame00Block5454_size_checked : (rawFrame00Block5454.size==256)=true := by decide +kernel
theorem rawFrame00Block5454_boundary_checked : decide (rawFrame00Block5453[rawFrame00Block5453.size-1]!.singletonWord < rawFrame00Block5454[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block5454_checked

theorem rawFrame00Block5455_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block5455=true := by decide +kernel
theorem rawFrame00Block5455_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block5455=true := adjacent_block_sound 0 (by decide) rawFrame00Block5455 rawFrame00Block5455_adjacent_checked
theorem rawFrame00Block5455_size_checked : (rawFrame00Block5455.size==256)=true := by decide +kernel
theorem rawFrame00Block5455_boundary_checked : decide (rawFrame00Block5454[rawFrame00Block5454.size-1]!.singletonWord < rawFrame00Block5455[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block5455_checked

theorem rawFrame00Block5456_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block5456=true := by decide +kernel
theorem rawFrame00Block5456_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block5456=true := adjacent_block_sound 0 (by decide) rawFrame00Block5456 rawFrame00Block5456_adjacent_checked
theorem rawFrame00Block5456_size_checked : (rawFrame00Block5456.size==256)=true := by decide +kernel
theorem rawFrame00Block5456_boundary_checked : decide (rawFrame00Block5455[rawFrame00Block5455.size-1]!.singletonWord < rawFrame00Block5456[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block5456_checked

theorem rawFrame00Block5457_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block5457=true := by decide +kernel
theorem rawFrame00Block5457_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block5457=true := adjacent_block_sound 0 (by decide) rawFrame00Block5457 rawFrame00Block5457_adjacent_checked
theorem rawFrame00Block5457_size_checked : (rawFrame00Block5457.size==256)=true := by decide +kernel
theorem rawFrame00Block5457_boundary_checked : decide (rawFrame00Block5456[rawFrame00Block5456.size-1]!.singletonWord < rawFrame00Block5457[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block5457_checked

theorem rawFrame00Block5458_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block5458=true := by decide +kernel
theorem rawFrame00Block5458_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block5458=true := adjacent_block_sound 0 (by decide) rawFrame00Block5458 rawFrame00Block5458_adjacent_checked
theorem rawFrame00Block5458_size_checked : (rawFrame00Block5458.size==256)=true := by decide +kernel
theorem rawFrame00Block5458_boundary_checked : decide (rawFrame00Block5457[rawFrame00Block5457.size-1]!.singletonWord < rawFrame00Block5458[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block5458_checked

theorem rawFrame00Block5459_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block5459=true := by decide +kernel
theorem rawFrame00Block5459_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block5459=true := adjacent_block_sound 0 (by decide) rawFrame00Block5459 rawFrame00Block5459_adjacent_checked
theorem rawFrame00Block5459_size_checked : (rawFrame00Block5459.size==256)=true := by decide +kernel
theorem rawFrame00Block5459_boundary_checked : decide (rawFrame00Block5458[rawFrame00Block5458.size-1]!.singletonWord < rawFrame00Block5459[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block5459_checked

theorem rawFrame00Block5460_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block5460=true := by decide +kernel
theorem rawFrame00Block5460_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block5460=true := adjacent_block_sound 0 (by decide) rawFrame00Block5460 rawFrame00Block5460_adjacent_checked
theorem rawFrame00Block5460_size_checked : (rawFrame00Block5460.size==256)=true := by decide +kernel
theorem rawFrame00Block5460_boundary_checked : decide (rawFrame00Block5459[rawFrame00Block5459.size-1]!.singletonWord < rawFrame00Block5460[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block5460_checked

theorem rawFrame00Block5461_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block5461=true := by decide +kernel
theorem rawFrame00Block5461_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block5461=true := adjacent_block_sound 0 (by decide) rawFrame00Block5461 rawFrame00Block5461_adjacent_checked
theorem rawFrame00Block5461_size_checked : (rawFrame00Block5461.size==256)=true := by decide +kernel
theorem rawFrame00Block5461_boundary_checked : decide (rawFrame00Block5460[rawFrame00Block5460.size-1]!.singletonWord < rawFrame00Block5461[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block5461_checked

theorem rawFrame00Block5462_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block5462=true := by decide +kernel
theorem rawFrame00Block5462_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block5462=true := adjacent_block_sound 0 (by decide) rawFrame00Block5462 rawFrame00Block5462_adjacent_checked
theorem rawFrame00Block5462_size_checked : (rawFrame00Block5462.size==256)=true := by decide +kernel
theorem rawFrame00Block5462_boundary_checked : decide (rawFrame00Block5461[rawFrame00Block5461.size-1]!.singletonWord < rawFrame00Block5462[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block5462_checked

theorem rawFrame00Block5463_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block5463=true := by decide +kernel
theorem rawFrame00Block5463_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block5463=true := adjacent_block_sound 0 (by decide) rawFrame00Block5463 rawFrame00Block5463_adjacent_checked
theorem rawFrame00Block5463_size_checked : (rawFrame00Block5463.size==256)=true := by decide +kernel
theorem rawFrame00Block5463_boundary_checked : decide (rawFrame00Block5462[rawFrame00Block5462.size-1]!.singletonWord < rawFrame00Block5463[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block5463_checked

theorem rawFrame00Block5464_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block5464=true := by decide +kernel
theorem rawFrame00Block5464_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block5464=true := adjacent_block_sound 0 (by decide) rawFrame00Block5464 rawFrame00Block5464_adjacent_checked
theorem rawFrame00Block5464_size_checked : (rawFrame00Block5464.size==256)=true := by decide +kernel
theorem rawFrame00Block5464_boundary_checked : decide (rawFrame00Block5463[rawFrame00Block5463.size-1]!.singletonWord < rawFrame00Block5464[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block5464_checked

theorem rawFrame00Block5465_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block5465=true := by decide +kernel
theorem rawFrame00Block5465_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block5465=true := adjacent_block_sound 0 (by decide) rawFrame00Block5465 rawFrame00Block5465_adjacent_checked
theorem rawFrame00Block5465_size_checked : (rawFrame00Block5465.size==256)=true := by decide +kernel
theorem rawFrame00Block5465_boundary_checked : decide (rawFrame00Block5464[rawFrame00Block5464.size-1]!.singletonWord < rawFrame00Block5465[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block5465_checked

theorem rawFrame00Block5466_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block5466=true := by decide +kernel
theorem rawFrame00Block5466_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block5466=true := adjacent_block_sound 0 (by decide) rawFrame00Block5466 rawFrame00Block5466_adjacent_checked
theorem rawFrame00Block5466_size_checked : (rawFrame00Block5466.size==256)=true := by decide +kernel
theorem rawFrame00Block5466_boundary_checked : decide (rawFrame00Block5465[rawFrame00Block5465.size-1]!.singletonWord < rawFrame00Block5466[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block5466_checked

theorem rawFrame00Block5467_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block5467=true := by decide +kernel
theorem rawFrame00Block5467_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block5467=true := adjacent_block_sound 0 (by decide) rawFrame00Block5467 rawFrame00Block5467_adjacent_checked
theorem rawFrame00Block5467_size_checked : (rawFrame00Block5467.size==256)=true := by decide +kernel
theorem rawFrame00Block5467_boundary_checked : decide (rawFrame00Block5466[rawFrame00Block5466.size-1]!.singletonWord < rawFrame00Block5467[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block5467_checked

theorem rawFrame00Block5468_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block5468=true := by decide +kernel
theorem rawFrame00Block5468_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block5468=true := adjacent_block_sound 0 (by decide) rawFrame00Block5468 rawFrame00Block5468_adjacent_checked
theorem rawFrame00Block5468_size_checked : (rawFrame00Block5468.size==256)=true := by decide +kernel
theorem rawFrame00Block5468_boundary_checked : decide (rawFrame00Block5467[rawFrame00Block5467.size-1]!.singletonWord < rawFrame00Block5468[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block5468_checked

theorem rawFrame00Block5469_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block5469=true := by decide +kernel
theorem rawFrame00Block5469_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block5469=true := adjacent_block_sound 0 (by decide) rawFrame00Block5469 rawFrame00Block5469_adjacent_checked
theorem rawFrame00Block5469_size_checked : (rawFrame00Block5469.size==256)=true := by decide +kernel
theorem rawFrame00Block5469_boundary_checked : decide (rawFrame00Block5468[rawFrame00Block5468.size-1]!.singletonWord < rawFrame00Block5469[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block5469_checked

theorem rawFrame00Block5470_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block5470=true := by decide +kernel
theorem rawFrame00Block5470_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block5470=true := adjacent_block_sound 0 (by decide) rawFrame00Block5470 rawFrame00Block5470_adjacent_checked
theorem rawFrame00Block5470_size_checked : (rawFrame00Block5470.size==256)=true := by decide +kernel
theorem rawFrame00Block5470_boundary_checked : decide (rawFrame00Block5469[rawFrame00Block5469.size-1]!.singletonWord < rawFrame00Block5470[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block5470_checked

theorem rawFrame00Block5471_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block5471=true := by decide +kernel
theorem rawFrame00Block5471_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block5471=true := adjacent_block_sound 0 (by decide) rawFrame00Block5471 rawFrame00Block5471_adjacent_checked
theorem rawFrame00Block5471_size_checked : (rawFrame00Block5471.size==256)=true := by decide +kernel
theorem rawFrame00Block5471_boundary_checked : decide (rawFrame00Block5470[rawFrame00Block5470.size-1]!.singletonWord < rawFrame00Block5471[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block5471_checked

end TanukiP62.RawSyndromeCover.CertificateData
