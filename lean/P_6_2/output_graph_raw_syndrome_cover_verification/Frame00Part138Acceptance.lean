import P_6_2.output_graph_raw_syndrome_cover_verification.Frame00Part138
import P_6_2.output_graph_raw_syndrome_cover_verification.Frames
import P_6_2.output_graph_raw_syndrome_cover_verification.NormalizedTargets
import P_6_2.output_graph_raw_syndrome_cover_verification.Checks
import P_6_2.output_graph_raw_syndrome_cover_verification.AdjacentListEvaluation
import P_6_2.output_graph_raw_syndrome_cover_verification.Frame00Part137
namespace TanukiP62.RawSyndromeCover.CertificateData
open CoordinateSwapEvaluation
set_option maxHeartbeats 0
set_option maxRecDepth 100000

theorem rawFrame00Block4416_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block4416=true := by decide +kernel
theorem rawFrame00Block4416_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block4416=true := adjacent_block_sound 0 (by decide) rawFrame00Block4416 rawFrame00Block4416_adjacent_checked
theorem rawFrame00Block4416_size_checked : (rawFrame00Block4416.size==256)=true := by decide +kernel
theorem rawFrame00Block4416_boundary_checked : decide (rawFrame00Block4415[rawFrame00Block4415.size-1]!.singletonWord < rawFrame00Block4416[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block4416_checked

theorem rawFrame00Block4417_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block4417=true := by decide +kernel
theorem rawFrame00Block4417_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block4417=true := adjacent_block_sound 0 (by decide) rawFrame00Block4417 rawFrame00Block4417_adjacent_checked
theorem rawFrame00Block4417_size_checked : (rawFrame00Block4417.size==256)=true := by decide +kernel
theorem rawFrame00Block4417_boundary_checked : decide (rawFrame00Block4416[rawFrame00Block4416.size-1]!.singletonWord < rawFrame00Block4417[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block4417_checked

theorem rawFrame00Block4418_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block4418=true := by decide +kernel
theorem rawFrame00Block4418_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block4418=true := adjacent_block_sound 0 (by decide) rawFrame00Block4418 rawFrame00Block4418_adjacent_checked
theorem rawFrame00Block4418_size_checked : (rawFrame00Block4418.size==256)=true := by decide +kernel
theorem rawFrame00Block4418_boundary_checked : decide (rawFrame00Block4417[rawFrame00Block4417.size-1]!.singletonWord < rawFrame00Block4418[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block4418_checked

theorem rawFrame00Block4419_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block4419=true := by decide +kernel
theorem rawFrame00Block4419_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block4419=true := adjacent_block_sound 0 (by decide) rawFrame00Block4419 rawFrame00Block4419_adjacent_checked
theorem rawFrame00Block4419_size_checked : (rawFrame00Block4419.size==256)=true := by decide +kernel
theorem rawFrame00Block4419_boundary_checked : decide (rawFrame00Block4418[rawFrame00Block4418.size-1]!.singletonWord < rawFrame00Block4419[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block4419_checked

theorem rawFrame00Block4420_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block4420=true := by decide +kernel
theorem rawFrame00Block4420_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block4420=true := adjacent_block_sound 0 (by decide) rawFrame00Block4420 rawFrame00Block4420_adjacent_checked
theorem rawFrame00Block4420_size_checked : (rawFrame00Block4420.size==256)=true := by decide +kernel
theorem rawFrame00Block4420_boundary_checked : decide (rawFrame00Block4419[rawFrame00Block4419.size-1]!.singletonWord < rawFrame00Block4420[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block4420_checked

theorem rawFrame00Block4421_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block4421=true := by decide +kernel
theorem rawFrame00Block4421_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block4421=true := adjacent_block_sound 0 (by decide) rawFrame00Block4421 rawFrame00Block4421_adjacent_checked
theorem rawFrame00Block4421_size_checked : (rawFrame00Block4421.size==256)=true := by decide +kernel
theorem rawFrame00Block4421_boundary_checked : decide (rawFrame00Block4420[rawFrame00Block4420.size-1]!.singletonWord < rawFrame00Block4421[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block4421_checked

theorem rawFrame00Block4422_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block4422=true := by decide +kernel
theorem rawFrame00Block4422_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block4422=true := adjacent_block_sound 0 (by decide) rawFrame00Block4422 rawFrame00Block4422_adjacent_checked
theorem rawFrame00Block4422_size_checked : (rawFrame00Block4422.size==256)=true := by decide +kernel
theorem rawFrame00Block4422_boundary_checked : decide (rawFrame00Block4421[rawFrame00Block4421.size-1]!.singletonWord < rawFrame00Block4422[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block4422_checked

theorem rawFrame00Block4423_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block4423=true := by decide +kernel
theorem rawFrame00Block4423_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block4423=true := adjacent_block_sound 0 (by decide) rawFrame00Block4423 rawFrame00Block4423_adjacent_checked
theorem rawFrame00Block4423_size_checked : (rawFrame00Block4423.size==256)=true := by decide +kernel
theorem rawFrame00Block4423_boundary_checked : decide (rawFrame00Block4422[rawFrame00Block4422.size-1]!.singletonWord < rawFrame00Block4423[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block4423_checked

theorem rawFrame00Block4424_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block4424=true := by decide +kernel
theorem rawFrame00Block4424_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block4424=true := adjacent_block_sound 0 (by decide) rawFrame00Block4424 rawFrame00Block4424_adjacent_checked
theorem rawFrame00Block4424_size_checked : (rawFrame00Block4424.size==256)=true := by decide +kernel
theorem rawFrame00Block4424_boundary_checked : decide (rawFrame00Block4423[rawFrame00Block4423.size-1]!.singletonWord < rawFrame00Block4424[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block4424_checked

theorem rawFrame00Block4425_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block4425=true := by decide +kernel
theorem rawFrame00Block4425_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block4425=true := adjacent_block_sound 0 (by decide) rawFrame00Block4425 rawFrame00Block4425_adjacent_checked
theorem rawFrame00Block4425_size_checked : (rawFrame00Block4425.size==256)=true := by decide +kernel
theorem rawFrame00Block4425_boundary_checked : decide (rawFrame00Block4424[rawFrame00Block4424.size-1]!.singletonWord < rawFrame00Block4425[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block4425_checked

theorem rawFrame00Block4426_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block4426=true := by decide +kernel
theorem rawFrame00Block4426_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block4426=true := adjacent_block_sound 0 (by decide) rawFrame00Block4426 rawFrame00Block4426_adjacent_checked
theorem rawFrame00Block4426_size_checked : (rawFrame00Block4426.size==256)=true := by decide +kernel
theorem rawFrame00Block4426_boundary_checked : decide (rawFrame00Block4425[rawFrame00Block4425.size-1]!.singletonWord < rawFrame00Block4426[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block4426_checked

theorem rawFrame00Block4427_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block4427=true := by decide +kernel
theorem rawFrame00Block4427_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block4427=true := adjacent_block_sound 0 (by decide) rawFrame00Block4427 rawFrame00Block4427_adjacent_checked
theorem rawFrame00Block4427_size_checked : (rawFrame00Block4427.size==256)=true := by decide +kernel
theorem rawFrame00Block4427_boundary_checked : decide (rawFrame00Block4426[rawFrame00Block4426.size-1]!.singletonWord < rawFrame00Block4427[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block4427_checked

theorem rawFrame00Block4428_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block4428=true := by decide +kernel
theorem rawFrame00Block4428_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block4428=true := adjacent_block_sound 0 (by decide) rawFrame00Block4428 rawFrame00Block4428_adjacent_checked
theorem rawFrame00Block4428_size_checked : (rawFrame00Block4428.size==256)=true := by decide +kernel
theorem rawFrame00Block4428_boundary_checked : decide (rawFrame00Block4427[rawFrame00Block4427.size-1]!.singletonWord < rawFrame00Block4428[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block4428_checked

theorem rawFrame00Block4429_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block4429=true := by decide +kernel
theorem rawFrame00Block4429_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block4429=true := adjacent_block_sound 0 (by decide) rawFrame00Block4429 rawFrame00Block4429_adjacent_checked
theorem rawFrame00Block4429_size_checked : (rawFrame00Block4429.size==256)=true := by decide +kernel
theorem rawFrame00Block4429_boundary_checked : decide (rawFrame00Block4428[rawFrame00Block4428.size-1]!.singletonWord < rawFrame00Block4429[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block4429_checked

theorem rawFrame00Block4430_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block4430=true := by decide +kernel
theorem rawFrame00Block4430_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block4430=true := adjacent_block_sound 0 (by decide) rawFrame00Block4430 rawFrame00Block4430_adjacent_checked
theorem rawFrame00Block4430_size_checked : (rawFrame00Block4430.size==256)=true := by decide +kernel
theorem rawFrame00Block4430_boundary_checked : decide (rawFrame00Block4429[rawFrame00Block4429.size-1]!.singletonWord < rawFrame00Block4430[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block4430_checked

theorem rawFrame00Block4431_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block4431=true := by decide +kernel
theorem rawFrame00Block4431_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block4431=true := adjacent_block_sound 0 (by decide) rawFrame00Block4431 rawFrame00Block4431_adjacent_checked
theorem rawFrame00Block4431_size_checked : (rawFrame00Block4431.size==256)=true := by decide +kernel
theorem rawFrame00Block4431_boundary_checked : decide (rawFrame00Block4430[rawFrame00Block4430.size-1]!.singletonWord < rawFrame00Block4431[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block4431_checked

theorem rawFrame00Block4432_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block4432=true := by decide +kernel
theorem rawFrame00Block4432_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block4432=true := adjacent_block_sound 0 (by decide) rawFrame00Block4432 rawFrame00Block4432_adjacent_checked
theorem rawFrame00Block4432_size_checked : (rawFrame00Block4432.size==256)=true := by decide +kernel
theorem rawFrame00Block4432_boundary_checked : decide (rawFrame00Block4431[rawFrame00Block4431.size-1]!.singletonWord < rawFrame00Block4432[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block4432_checked

theorem rawFrame00Block4433_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block4433=true := by decide +kernel
theorem rawFrame00Block4433_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block4433=true := adjacent_block_sound 0 (by decide) rawFrame00Block4433 rawFrame00Block4433_adjacent_checked
theorem rawFrame00Block4433_size_checked : (rawFrame00Block4433.size==256)=true := by decide +kernel
theorem rawFrame00Block4433_boundary_checked : decide (rawFrame00Block4432[rawFrame00Block4432.size-1]!.singletonWord < rawFrame00Block4433[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block4433_checked

theorem rawFrame00Block4434_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block4434=true := by decide +kernel
theorem rawFrame00Block4434_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block4434=true := adjacent_block_sound 0 (by decide) rawFrame00Block4434 rawFrame00Block4434_adjacent_checked
theorem rawFrame00Block4434_size_checked : (rawFrame00Block4434.size==256)=true := by decide +kernel
theorem rawFrame00Block4434_boundary_checked : decide (rawFrame00Block4433[rawFrame00Block4433.size-1]!.singletonWord < rawFrame00Block4434[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block4434_checked

theorem rawFrame00Block4435_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block4435=true := by decide +kernel
theorem rawFrame00Block4435_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block4435=true := adjacent_block_sound 0 (by decide) rawFrame00Block4435 rawFrame00Block4435_adjacent_checked
theorem rawFrame00Block4435_size_checked : (rawFrame00Block4435.size==256)=true := by decide +kernel
theorem rawFrame00Block4435_boundary_checked : decide (rawFrame00Block4434[rawFrame00Block4434.size-1]!.singletonWord < rawFrame00Block4435[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block4435_checked

theorem rawFrame00Block4436_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block4436=true := by decide +kernel
theorem rawFrame00Block4436_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block4436=true := adjacent_block_sound 0 (by decide) rawFrame00Block4436 rawFrame00Block4436_adjacent_checked
theorem rawFrame00Block4436_size_checked : (rawFrame00Block4436.size==256)=true := by decide +kernel
theorem rawFrame00Block4436_boundary_checked : decide (rawFrame00Block4435[rawFrame00Block4435.size-1]!.singletonWord < rawFrame00Block4436[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block4436_checked

theorem rawFrame00Block4437_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block4437=true := by decide +kernel
theorem rawFrame00Block4437_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block4437=true := adjacent_block_sound 0 (by decide) rawFrame00Block4437 rawFrame00Block4437_adjacent_checked
theorem rawFrame00Block4437_size_checked : (rawFrame00Block4437.size==256)=true := by decide +kernel
theorem rawFrame00Block4437_boundary_checked : decide (rawFrame00Block4436[rawFrame00Block4436.size-1]!.singletonWord < rawFrame00Block4437[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block4437_checked

theorem rawFrame00Block4438_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block4438=true := by decide +kernel
theorem rawFrame00Block4438_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block4438=true := adjacent_block_sound 0 (by decide) rawFrame00Block4438 rawFrame00Block4438_adjacent_checked
theorem rawFrame00Block4438_size_checked : (rawFrame00Block4438.size==256)=true := by decide +kernel
theorem rawFrame00Block4438_boundary_checked : decide (rawFrame00Block4437[rawFrame00Block4437.size-1]!.singletonWord < rawFrame00Block4438[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block4438_checked

theorem rawFrame00Block4439_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block4439=true := by decide +kernel
theorem rawFrame00Block4439_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block4439=true := adjacent_block_sound 0 (by decide) rawFrame00Block4439 rawFrame00Block4439_adjacent_checked
theorem rawFrame00Block4439_size_checked : (rawFrame00Block4439.size==256)=true := by decide +kernel
theorem rawFrame00Block4439_boundary_checked : decide (rawFrame00Block4438[rawFrame00Block4438.size-1]!.singletonWord < rawFrame00Block4439[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block4439_checked

theorem rawFrame00Block4440_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block4440=true := by decide +kernel
theorem rawFrame00Block4440_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block4440=true := adjacent_block_sound 0 (by decide) rawFrame00Block4440 rawFrame00Block4440_adjacent_checked
theorem rawFrame00Block4440_size_checked : (rawFrame00Block4440.size==256)=true := by decide +kernel
theorem rawFrame00Block4440_boundary_checked : decide (rawFrame00Block4439[rawFrame00Block4439.size-1]!.singletonWord < rawFrame00Block4440[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block4440_checked

theorem rawFrame00Block4441_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block4441=true := by decide +kernel
theorem rawFrame00Block4441_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block4441=true := adjacent_block_sound 0 (by decide) rawFrame00Block4441 rawFrame00Block4441_adjacent_checked
theorem rawFrame00Block4441_size_checked : (rawFrame00Block4441.size==256)=true := by decide +kernel
theorem rawFrame00Block4441_boundary_checked : decide (rawFrame00Block4440[rawFrame00Block4440.size-1]!.singletonWord < rawFrame00Block4441[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block4441_checked

theorem rawFrame00Block4442_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block4442=true := by decide +kernel
theorem rawFrame00Block4442_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block4442=true := adjacent_block_sound 0 (by decide) rawFrame00Block4442 rawFrame00Block4442_adjacent_checked
theorem rawFrame00Block4442_size_checked : (rawFrame00Block4442.size==256)=true := by decide +kernel
theorem rawFrame00Block4442_boundary_checked : decide (rawFrame00Block4441[rawFrame00Block4441.size-1]!.singletonWord < rawFrame00Block4442[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block4442_checked

theorem rawFrame00Block4443_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block4443=true := by decide +kernel
theorem rawFrame00Block4443_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block4443=true := adjacent_block_sound 0 (by decide) rawFrame00Block4443 rawFrame00Block4443_adjacent_checked
theorem rawFrame00Block4443_size_checked : (rawFrame00Block4443.size==256)=true := by decide +kernel
theorem rawFrame00Block4443_boundary_checked : decide (rawFrame00Block4442[rawFrame00Block4442.size-1]!.singletonWord < rawFrame00Block4443[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block4443_checked

theorem rawFrame00Block4444_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block4444=true := by decide +kernel
theorem rawFrame00Block4444_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block4444=true := adjacent_block_sound 0 (by decide) rawFrame00Block4444 rawFrame00Block4444_adjacent_checked
theorem rawFrame00Block4444_size_checked : (rawFrame00Block4444.size==256)=true := by decide +kernel
theorem rawFrame00Block4444_boundary_checked : decide (rawFrame00Block4443[rawFrame00Block4443.size-1]!.singletonWord < rawFrame00Block4444[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block4444_checked

theorem rawFrame00Block4445_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block4445=true := by decide +kernel
theorem rawFrame00Block4445_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block4445=true := adjacent_block_sound 0 (by decide) rawFrame00Block4445 rawFrame00Block4445_adjacent_checked
theorem rawFrame00Block4445_size_checked : (rawFrame00Block4445.size==256)=true := by decide +kernel
theorem rawFrame00Block4445_boundary_checked : decide (rawFrame00Block4444[rawFrame00Block4444.size-1]!.singletonWord < rawFrame00Block4445[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block4445_checked

theorem rawFrame00Block4446_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block4446=true := by decide +kernel
theorem rawFrame00Block4446_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block4446=true := adjacent_block_sound 0 (by decide) rawFrame00Block4446 rawFrame00Block4446_adjacent_checked
theorem rawFrame00Block4446_size_checked : (rawFrame00Block4446.size==256)=true := by decide +kernel
theorem rawFrame00Block4446_boundary_checked : decide (rawFrame00Block4445[rawFrame00Block4445.size-1]!.singletonWord < rawFrame00Block4446[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block4446_checked

theorem rawFrame00Block4447_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block4447=true := by decide +kernel
theorem rawFrame00Block4447_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block4447=true := adjacent_block_sound 0 (by decide) rawFrame00Block4447 rawFrame00Block4447_adjacent_checked
theorem rawFrame00Block4447_size_checked : (rawFrame00Block4447.size==256)=true := by decide +kernel
theorem rawFrame00Block4447_boundary_checked : decide (rawFrame00Block4446[rawFrame00Block4446.size-1]!.singletonWord < rawFrame00Block4447[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block4447_checked

end TanukiP62.RawSyndromeCover.CertificateData
