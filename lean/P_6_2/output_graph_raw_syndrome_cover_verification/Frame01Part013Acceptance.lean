import P_6_2.output_graph_raw_syndrome_cover_verification.Frame01Part013
import P_6_2.output_graph_raw_syndrome_cover_verification.Frames
import P_6_2.output_graph_raw_syndrome_cover_verification.NormalizedTargets
import P_6_2.output_graph_raw_syndrome_cover_verification.Checks
import P_6_2.output_graph_raw_syndrome_cover_verification.AdjacentListEvaluation
import P_6_2.output_graph_raw_syndrome_cover_verification.Frame01Part012
namespace TanukiP62.RawSyndromeCover.CertificateData
open CoordinateSwapEvaluation
set_option maxHeartbeats 0
set_option maxRecDepth 100000

theorem rawFrame01Block0416_adjacent_checked : adjacentBlockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) (familyProgram 1) rawFrame01Block0416=true := by decide +kernel
theorem rawFrame01Block0416_checked : blockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) rawFrame01Block0416=true := adjacent_block_sound 1 (by decide) rawFrame01Block0416 rawFrame01Block0416_adjacent_checked
theorem rawFrame01Block0416_size_checked : (rawFrame01Block0416.size==256)=true := by decide +kernel
theorem rawFrame01Block0416_boundary_checked : decide (rawFrame01Block0415[rawFrame01Block0415.size-1]!.singletonWord < rawFrame01Block0416[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame01Block0416_checked

theorem rawFrame01Block0417_adjacent_checked : adjacentBlockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) (familyProgram 1) rawFrame01Block0417=true := by decide +kernel
theorem rawFrame01Block0417_checked : blockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) rawFrame01Block0417=true := adjacent_block_sound 1 (by decide) rawFrame01Block0417 rawFrame01Block0417_adjacent_checked
theorem rawFrame01Block0417_size_checked : (rawFrame01Block0417.size==256)=true := by decide +kernel
theorem rawFrame01Block0417_boundary_checked : decide (rawFrame01Block0416[rawFrame01Block0416.size-1]!.singletonWord < rawFrame01Block0417[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame01Block0417_checked

theorem rawFrame01Block0418_adjacent_checked : adjacentBlockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) (familyProgram 1) rawFrame01Block0418=true := by decide +kernel
theorem rawFrame01Block0418_checked : blockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) rawFrame01Block0418=true := adjacent_block_sound 1 (by decide) rawFrame01Block0418 rawFrame01Block0418_adjacent_checked
theorem rawFrame01Block0418_size_checked : (rawFrame01Block0418.size==256)=true := by decide +kernel
theorem rawFrame01Block0418_boundary_checked : decide (rawFrame01Block0417[rawFrame01Block0417.size-1]!.singletonWord < rawFrame01Block0418[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame01Block0418_checked

theorem rawFrame01Block0419_adjacent_checked : adjacentBlockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) (familyProgram 1) rawFrame01Block0419=true := by decide +kernel
theorem rawFrame01Block0419_checked : blockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) rawFrame01Block0419=true := adjacent_block_sound 1 (by decide) rawFrame01Block0419 rawFrame01Block0419_adjacent_checked
theorem rawFrame01Block0419_size_checked : (rawFrame01Block0419.size==256)=true := by decide +kernel
theorem rawFrame01Block0419_boundary_checked : decide (rawFrame01Block0418[rawFrame01Block0418.size-1]!.singletonWord < rawFrame01Block0419[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame01Block0419_checked

theorem rawFrame01Block0420_adjacent_checked : adjacentBlockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) (familyProgram 1) rawFrame01Block0420=true := by decide +kernel
theorem rawFrame01Block0420_checked : blockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) rawFrame01Block0420=true := adjacent_block_sound 1 (by decide) rawFrame01Block0420 rawFrame01Block0420_adjacent_checked
theorem rawFrame01Block0420_size_checked : (rawFrame01Block0420.size==256)=true := by decide +kernel
theorem rawFrame01Block0420_boundary_checked : decide (rawFrame01Block0419[rawFrame01Block0419.size-1]!.singletonWord < rawFrame01Block0420[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame01Block0420_checked

theorem rawFrame01Block0421_adjacent_checked : adjacentBlockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) (familyProgram 1) rawFrame01Block0421=true := by decide +kernel
theorem rawFrame01Block0421_checked : blockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) rawFrame01Block0421=true := adjacent_block_sound 1 (by decide) rawFrame01Block0421 rawFrame01Block0421_adjacent_checked
theorem rawFrame01Block0421_size_checked : (rawFrame01Block0421.size==256)=true := by decide +kernel
theorem rawFrame01Block0421_boundary_checked : decide (rawFrame01Block0420[rawFrame01Block0420.size-1]!.singletonWord < rawFrame01Block0421[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame01Block0421_checked

theorem rawFrame01Block0422_adjacent_checked : adjacentBlockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) (familyProgram 1) rawFrame01Block0422=true := by decide +kernel
theorem rawFrame01Block0422_checked : blockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) rawFrame01Block0422=true := adjacent_block_sound 1 (by decide) rawFrame01Block0422 rawFrame01Block0422_adjacent_checked
theorem rawFrame01Block0422_size_checked : (rawFrame01Block0422.size==256)=true := by decide +kernel
theorem rawFrame01Block0422_boundary_checked : decide (rawFrame01Block0421[rawFrame01Block0421.size-1]!.singletonWord < rawFrame01Block0422[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame01Block0422_checked

theorem rawFrame01Block0423_adjacent_checked : adjacentBlockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) (familyProgram 1) rawFrame01Block0423=true := by decide +kernel
theorem rawFrame01Block0423_checked : blockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) rawFrame01Block0423=true := adjacent_block_sound 1 (by decide) rawFrame01Block0423 rawFrame01Block0423_adjacent_checked
theorem rawFrame01Block0423_size_checked : (rawFrame01Block0423.size==256)=true := by decide +kernel
theorem rawFrame01Block0423_boundary_checked : decide (rawFrame01Block0422[rawFrame01Block0422.size-1]!.singletonWord < rawFrame01Block0423[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame01Block0423_checked

theorem rawFrame01Block0424_adjacent_checked : adjacentBlockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) (familyProgram 1) rawFrame01Block0424=true := by decide +kernel
theorem rawFrame01Block0424_checked : blockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) rawFrame01Block0424=true := adjacent_block_sound 1 (by decide) rawFrame01Block0424 rawFrame01Block0424_adjacent_checked
theorem rawFrame01Block0424_size_checked : (rawFrame01Block0424.size==256)=true := by decide +kernel
theorem rawFrame01Block0424_boundary_checked : decide (rawFrame01Block0423[rawFrame01Block0423.size-1]!.singletonWord < rawFrame01Block0424[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame01Block0424_checked

theorem rawFrame01Block0425_adjacent_checked : adjacentBlockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) (familyProgram 1) rawFrame01Block0425=true := by decide +kernel
theorem rawFrame01Block0425_checked : blockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) rawFrame01Block0425=true := adjacent_block_sound 1 (by decide) rawFrame01Block0425 rawFrame01Block0425_adjacent_checked
theorem rawFrame01Block0425_size_checked : (rawFrame01Block0425.size==256)=true := by decide +kernel
theorem rawFrame01Block0425_boundary_checked : decide (rawFrame01Block0424[rawFrame01Block0424.size-1]!.singletonWord < rawFrame01Block0425[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame01Block0425_checked

theorem rawFrame01Block0426_adjacent_checked : adjacentBlockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) (familyProgram 1) rawFrame01Block0426=true := by decide +kernel
theorem rawFrame01Block0426_checked : blockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) rawFrame01Block0426=true := adjacent_block_sound 1 (by decide) rawFrame01Block0426 rawFrame01Block0426_adjacent_checked
theorem rawFrame01Block0426_size_checked : (rawFrame01Block0426.size==256)=true := by decide +kernel
theorem rawFrame01Block0426_boundary_checked : decide (rawFrame01Block0425[rawFrame01Block0425.size-1]!.singletonWord < rawFrame01Block0426[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame01Block0426_checked

theorem rawFrame01Block0427_adjacent_checked : adjacentBlockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) (familyProgram 1) rawFrame01Block0427=true := by decide +kernel
theorem rawFrame01Block0427_checked : blockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) rawFrame01Block0427=true := adjacent_block_sound 1 (by decide) rawFrame01Block0427 rawFrame01Block0427_adjacent_checked
theorem rawFrame01Block0427_size_checked : (rawFrame01Block0427.size==256)=true := by decide +kernel
theorem rawFrame01Block0427_boundary_checked : decide (rawFrame01Block0426[rawFrame01Block0426.size-1]!.singletonWord < rawFrame01Block0427[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame01Block0427_checked

theorem rawFrame01Block0428_adjacent_checked : adjacentBlockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) (familyProgram 1) rawFrame01Block0428=true := by decide +kernel
theorem rawFrame01Block0428_checked : blockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) rawFrame01Block0428=true := adjacent_block_sound 1 (by decide) rawFrame01Block0428 rawFrame01Block0428_adjacent_checked
theorem rawFrame01Block0428_size_checked : (rawFrame01Block0428.size==256)=true := by decide +kernel
theorem rawFrame01Block0428_boundary_checked : decide (rawFrame01Block0427[rawFrame01Block0427.size-1]!.singletonWord < rawFrame01Block0428[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame01Block0428_checked

theorem rawFrame01Block0429_adjacent_checked : adjacentBlockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) (familyProgram 1) rawFrame01Block0429=true := by decide +kernel
theorem rawFrame01Block0429_checked : blockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) rawFrame01Block0429=true := adjacent_block_sound 1 (by decide) rawFrame01Block0429 rawFrame01Block0429_adjacent_checked
theorem rawFrame01Block0429_size_checked : (rawFrame01Block0429.size==256)=true := by decide +kernel
theorem rawFrame01Block0429_boundary_checked : decide (rawFrame01Block0428[rawFrame01Block0428.size-1]!.singletonWord < rawFrame01Block0429[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame01Block0429_checked

theorem rawFrame01Block0430_adjacent_checked : adjacentBlockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) (familyProgram 1) rawFrame01Block0430=true := by decide +kernel
theorem rawFrame01Block0430_checked : blockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) rawFrame01Block0430=true := adjacent_block_sound 1 (by decide) rawFrame01Block0430 rawFrame01Block0430_adjacent_checked
theorem rawFrame01Block0430_size_checked : (rawFrame01Block0430.size==256)=true := by decide +kernel
theorem rawFrame01Block0430_boundary_checked : decide (rawFrame01Block0429[rawFrame01Block0429.size-1]!.singletonWord < rawFrame01Block0430[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame01Block0430_checked

theorem rawFrame01Block0431_adjacent_checked : adjacentBlockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) (familyProgram 1) rawFrame01Block0431=true := by decide +kernel
theorem rawFrame01Block0431_checked : blockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) rawFrame01Block0431=true := adjacent_block_sound 1 (by decide) rawFrame01Block0431 rawFrame01Block0431_adjacent_checked
theorem rawFrame01Block0431_size_checked : (rawFrame01Block0431.size==256)=true := by decide +kernel
theorem rawFrame01Block0431_boundary_checked : decide (rawFrame01Block0430[rawFrame01Block0430.size-1]!.singletonWord < rawFrame01Block0431[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame01Block0431_checked

theorem rawFrame01Block0432_adjacent_checked : adjacentBlockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) (familyProgram 1) rawFrame01Block0432=true := by decide +kernel
theorem rawFrame01Block0432_checked : blockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) rawFrame01Block0432=true := adjacent_block_sound 1 (by decide) rawFrame01Block0432 rawFrame01Block0432_adjacent_checked
theorem rawFrame01Block0432_size_checked : (rawFrame01Block0432.size==256)=true := by decide +kernel
theorem rawFrame01Block0432_boundary_checked : decide (rawFrame01Block0431[rawFrame01Block0431.size-1]!.singletonWord < rawFrame01Block0432[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame01Block0432_checked

theorem rawFrame01Block0433_adjacent_checked : adjacentBlockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) (familyProgram 1) rawFrame01Block0433=true := by decide +kernel
theorem rawFrame01Block0433_checked : blockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) rawFrame01Block0433=true := adjacent_block_sound 1 (by decide) rawFrame01Block0433 rawFrame01Block0433_adjacent_checked
theorem rawFrame01Block0433_size_checked : (rawFrame01Block0433.size==256)=true := by decide +kernel
theorem rawFrame01Block0433_boundary_checked : decide (rawFrame01Block0432[rawFrame01Block0432.size-1]!.singletonWord < rawFrame01Block0433[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame01Block0433_checked

theorem rawFrame01Block0434_adjacent_checked : adjacentBlockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) (familyProgram 1) rawFrame01Block0434=true := by decide +kernel
theorem rawFrame01Block0434_checked : blockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) rawFrame01Block0434=true := adjacent_block_sound 1 (by decide) rawFrame01Block0434 rawFrame01Block0434_adjacent_checked
theorem rawFrame01Block0434_size_checked : (rawFrame01Block0434.size==256)=true := by decide +kernel
theorem rawFrame01Block0434_boundary_checked : decide (rawFrame01Block0433[rawFrame01Block0433.size-1]!.singletonWord < rawFrame01Block0434[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame01Block0434_checked

theorem rawFrame01Block0435_adjacent_checked : adjacentBlockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) (familyProgram 1) rawFrame01Block0435=true := by decide +kernel
theorem rawFrame01Block0435_checked : blockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) rawFrame01Block0435=true := adjacent_block_sound 1 (by decide) rawFrame01Block0435 rawFrame01Block0435_adjacent_checked
theorem rawFrame01Block0435_size_checked : (rawFrame01Block0435.size==256)=true := by decide +kernel
theorem rawFrame01Block0435_boundary_checked : decide (rawFrame01Block0434[rawFrame01Block0434.size-1]!.singletonWord < rawFrame01Block0435[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame01Block0435_checked

theorem rawFrame01Block0436_adjacent_checked : adjacentBlockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) (familyProgram 1) rawFrame01Block0436=true := by decide +kernel
theorem rawFrame01Block0436_checked : blockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) rawFrame01Block0436=true := adjacent_block_sound 1 (by decide) rawFrame01Block0436 rawFrame01Block0436_adjacent_checked
theorem rawFrame01Block0436_size_checked : (rawFrame01Block0436.size==256)=true := by decide +kernel
theorem rawFrame01Block0436_boundary_checked : decide (rawFrame01Block0435[rawFrame01Block0435.size-1]!.singletonWord < rawFrame01Block0436[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame01Block0436_checked

theorem rawFrame01Block0437_adjacent_checked : adjacentBlockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) (familyProgram 1) rawFrame01Block0437=true := by decide +kernel
theorem rawFrame01Block0437_checked : blockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) rawFrame01Block0437=true := adjacent_block_sound 1 (by decide) rawFrame01Block0437 rawFrame01Block0437_adjacent_checked
theorem rawFrame01Block0437_size_checked : (rawFrame01Block0437.size==256)=true := by decide +kernel
theorem rawFrame01Block0437_boundary_checked : decide (rawFrame01Block0436[rawFrame01Block0436.size-1]!.singletonWord < rawFrame01Block0437[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame01Block0437_checked

theorem rawFrame01Block0438_adjacent_checked : adjacentBlockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) (familyProgram 1) rawFrame01Block0438=true := by decide +kernel
theorem rawFrame01Block0438_checked : blockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) rawFrame01Block0438=true := adjacent_block_sound 1 (by decide) rawFrame01Block0438 rawFrame01Block0438_adjacent_checked
theorem rawFrame01Block0438_size_checked : (rawFrame01Block0438.size==256)=true := by decide +kernel
theorem rawFrame01Block0438_boundary_checked : decide (rawFrame01Block0437[rawFrame01Block0437.size-1]!.singletonWord < rawFrame01Block0438[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame01Block0438_checked

theorem rawFrame01Block0439_adjacent_checked : adjacentBlockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) (familyProgram 1) rawFrame01Block0439=true := by decide +kernel
theorem rawFrame01Block0439_checked : blockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) rawFrame01Block0439=true := adjacent_block_sound 1 (by decide) rawFrame01Block0439 rawFrame01Block0439_adjacent_checked
theorem rawFrame01Block0439_size_checked : (rawFrame01Block0439.size==256)=true := by decide +kernel
theorem rawFrame01Block0439_boundary_checked : decide (rawFrame01Block0438[rawFrame01Block0438.size-1]!.singletonWord < rawFrame01Block0439[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame01Block0439_checked

theorem rawFrame01Block0440_adjacent_checked : adjacentBlockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) (familyProgram 1) rawFrame01Block0440=true := by decide +kernel
theorem rawFrame01Block0440_checked : blockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) rawFrame01Block0440=true := adjacent_block_sound 1 (by decide) rawFrame01Block0440 rawFrame01Block0440_adjacent_checked
theorem rawFrame01Block0440_size_checked : (rawFrame01Block0440.size==256)=true := by decide +kernel
theorem rawFrame01Block0440_boundary_checked : decide (rawFrame01Block0439[rawFrame01Block0439.size-1]!.singletonWord < rawFrame01Block0440[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame01Block0440_checked

theorem rawFrame01Block0441_adjacent_checked : adjacentBlockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) (familyProgram 1) rawFrame01Block0441=true := by decide +kernel
theorem rawFrame01Block0441_checked : blockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) rawFrame01Block0441=true := adjacent_block_sound 1 (by decide) rawFrame01Block0441 rawFrame01Block0441_adjacent_checked
theorem rawFrame01Block0441_size_checked : (rawFrame01Block0441.size==256)=true := by decide +kernel
theorem rawFrame01Block0441_boundary_checked : decide (rawFrame01Block0440[rawFrame01Block0440.size-1]!.singletonWord < rawFrame01Block0441[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame01Block0441_checked

theorem rawFrame01Block0442_adjacent_checked : adjacentBlockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) (familyProgram 1) rawFrame01Block0442=true := by decide +kernel
theorem rawFrame01Block0442_checked : blockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) rawFrame01Block0442=true := adjacent_block_sound 1 (by decide) rawFrame01Block0442 rawFrame01Block0442_adjacent_checked
theorem rawFrame01Block0442_size_checked : (rawFrame01Block0442.size==256)=true := by decide +kernel
theorem rawFrame01Block0442_boundary_checked : decide (rawFrame01Block0441[rawFrame01Block0441.size-1]!.singletonWord < rawFrame01Block0442[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame01Block0442_checked

theorem rawFrame01Block0443_adjacent_checked : adjacentBlockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) (familyProgram 1) rawFrame01Block0443=true := by decide +kernel
theorem rawFrame01Block0443_checked : blockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) rawFrame01Block0443=true := adjacent_block_sound 1 (by decide) rawFrame01Block0443 rawFrame01Block0443_adjacent_checked
theorem rawFrame01Block0443_size_checked : (rawFrame01Block0443.size==256)=true := by decide +kernel
theorem rawFrame01Block0443_boundary_checked : decide (rawFrame01Block0442[rawFrame01Block0442.size-1]!.singletonWord < rawFrame01Block0443[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame01Block0443_checked

theorem rawFrame01Block0444_adjacent_checked : adjacentBlockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) (familyProgram 1) rawFrame01Block0444=true := by decide +kernel
theorem rawFrame01Block0444_checked : blockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) rawFrame01Block0444=true := adjacent_block_sound 1 (by decide) rawFrame01Block0444 rawFrame01Block0444_adjacent_checked
theorem rawFrame01Block0444_size_checked : (rawFrame01Block0444.size==256)=true := by decide +kernel
theorem rawFrame01Block0444_boundary_checked : decide (rawFrame01Block0443[rawFrame01Block0443.size-1]!.singletonWord < rawFrame01Block0444[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame01Block0444_checked

theorem rawFrame01Block0445_adjacent_checked : adjacentBlockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) (familyProgram 1) rawFrame01Block0445=true := by decide +kernel
theorem rawFrame01Block0445_checked : blockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) rawFrame01Block0445=true := adjacent_block_sound 1 (by decide) rawFrame01Block0445 rawFrame01Block0445_adjacent_checked
theorem rawFrame01Block0445_size_checked : (rawFrame01Block0445.size==256)=true := by decide +kernel
theorem rawFrame01Block0445_boundary_checked : decide (rawFrame01Block0444[rawFrame01Block0444.size-1]!.singletonWord < rawFrame01Block0445[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame01Block0445_checked

theorem rawFrame01Block0446_adjacent_checked : adjacentBlockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) (familyProgram 1) rawFrame01Block0446=true := by decide +kernel
theorem rawFrame01Block0446_checked : blockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) rawFrame01Block0446=true := adjacent_block_sound 1 (by decide) rawFrame01Block0446 rawFrame01Block0446_adjacent_checked
theorem rawFrame01Block0446_size_checked : (rawFrame01Block0446.size==256)=true := by decide +kernel
theorem rawFrame01Block0446_boundary_checked : decide (rawFrame01Block0445[rawFrame01Block0445.size-1]!.singletonWord < rawFrame01Block0446[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame01Block0446_checked

theorem rawFrame01Block0447_adjacent_checked : adjacentBlockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) (familyProgram 1) rawFrame01Block0447=true := by decide +kernel
theorem rawFrame01Block0447_checked : blockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) rawFrame01Block0447=true := adjacent_block_sound 1 (by decide) rawFrame01Block0447 rawFrame01Block0447_adjacent_checked
theorem rawFrame01Block0447_size_checked : (rawFrame01Block0447.size==256)=true := by decide +kernel
theorem rawFrame01Block0447_boundary_checked : decide (rawFrame01Block0446[rawFrame01Block0446.size-1]!.singletonWord < rawFrame01Block0447[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame01Block0447_checked

end TanukiP62.RawSyndromeCover.CertificateData
