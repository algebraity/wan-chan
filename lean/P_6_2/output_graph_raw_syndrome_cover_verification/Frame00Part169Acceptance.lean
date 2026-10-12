import P_6_2.output_graph_raw_syndrome_cover_verification.Frame00Part169
import P_6_2.output_graph_raw_syndrome_cover_verification.Frames
import P_6_2.output_graph_raw_syndrome_cover_verification.NormalizedTargets
import P_6_2.output_graph_raw_syndrome_cover_verification.Checks
import P_6_2.output_graph_raw_syndrome_cover_verification.AdjacentListEvaluation
import P_6_2.output_graph_raw_syndrome_cover_verification.Frame00Part168
namespace TanukiP62.RawSyndromeCover.CertificateData
open CoordinateSwapEvaluation
set_option maxHeartbeats 0
set_option maxRecDepth 100000

theorem rawFrame00Block5408_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block5408=true := by decide +kernel
theorem rawFrame00Block5408_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block5408=true := adjacent_block_sound 0 (by decide) rawFrame00Block5408 rawFrame00Block5408_adjacent_checked
theorem rawFrame00Block5408_size_checked : (rawFrame00Block5408.size==256)=true := by decide +kernel
theorem rawFrame00Block5408_boundary_checked : decide (rawFrame00Block5407[rawFrame00Block5407.size-1]!.singletonWord < rawFrame00Block5408[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block5408_checked

theorem rawFrame00Block5409_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block5409=true := by decide +kernel
theorem rawFrame00Block5409_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block5409=true := adjacent_block_sound 0 (by decide) rawFrame00Block5409 rawFrame00Block5409_adjacent_checked
theorem rawFrame00Block5409_size_checked : (rawFrame00Block5409.size==256)=true := by decide +kernel
theorem rawFrame00Block5409_boundary_checked : decide (rawFrame00Block5408[rawFrame00Block5408.size-1]!.singletonWord < rawFrame00Block5409[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block5409_checked

theorem rawFrame00Block5410_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block5410=true := by decide +kernel
theorem rawFrame00Block5410_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block5410=true := adjacent_block_sound 0 (by decide) rawFrame00Block5410 rawFrame00Block5410_adjacent_checked
theorem rawFrame00Block5410_size_checked : (rawFrame00Block5410.size==256)=true := by decide +kernel
theorem rawFrame00Block5410_boundary_checked : decide (rawFrame00Block5409[rawFrame00Block5409.size-1]!.singletonWord < rawFrame00Block5410[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block5410_checked

theorem rawFrame00Block5411_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block5411=true := by decide +kernel
theorem rawFrame00Block5411_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block5411=true := adjacent_block_sound 0 (by decide) rawFrame00Block5411 rawFrame00Block5411_adjacent_checked
theorem rawFrame00Block5411_size_checked : (rawFrame00Block5411.size==256)=true := by decide +kernel
theorem rawFrame00Block5411_boundary_checked : decide (rawFrame00Block5410[rawFrame00Block5410.size-1]!.singletonWord < rawFrame00Block5411[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block5411_checked

theorem rawFrame00Block5412_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block5412=true := by decide +kernel
theorem rawFrame00Block5412_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block5412=true := adjacent_block_sound 0 (by decide) rawFrame00Block5412 rawFrame00Block5412_adjacent_checked
theorem rawFrame00Block5412_size_checked : (rawFrame00Block5412.size==256)=true := by decide +kernel
theorem rawFrame00Block5412_boundary_checked : decide (rawFrame00Block5411[rawFrame00Block5411.size-1]!.singletonWord < rawFrame00Block5412[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block5412_checked

theorem rawFrame00Block5413_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block5413=true := by decide +kernel
theorem rawFrame00Block5413_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block5413=true := adjacent_block_sound 0 (by decide) rawFrame00Block5413 rawFrame00Block5413_adjacent_checked
theorem rawFrame00Block5413_size_checked : (rawFrame00Block5413.size==256)=true := by decide +kernel
theorem rawFrame00Block5413_boundary_checked : decide (rawFrame00Block5412[rawFrame00Block5412.size-1]!.singletonWord < rawFrame00Block5413[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block5413_checked

theorem rawFrame00Block5414_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block5414=true := by decide +kernel
theorem rawFrame00Block5414_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block5414=true := adjacent_block_sound 0 (by decide) rawFrame00Block5414 rawFrame00Block5414_adjacent_checked
theorem rawFrame00Block5414_size_checked : (rawFrame00Block5414.size==256)=true := by decide +kernel
theorem rawFrame00Block5414_boundary_checked : decide (rawFrame00Block5413[rawFrame00Block5413.size-1]!.singletonWord < rawFrame00Block5414[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block5414_checked

theorem rawFrame00Block5415_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block5415=true := by decide +kernel
theorem rawFrame00Block5415_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block5415=true := adjacent_block_sound 0 (by decide) rawFrame00Block5415 rawFrame00Block5415_adjacent_checked
theorem rawFrame00Block5415_size_checked : (rawFrame00Block5415.size==256)=true := by decide +kernel
theorem rawFrame00Block5415_boundary_checked : decide (rawFrame00Block5414[rawFrame00Block5414.size-1]!.singletonWord < rawFrame00Block5415[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block5415_checked

theorem rawFrame00Block5416_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block5416=true := by decide +kernel
theorem rawFrame00Block5416_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block5416=true := adjacent_block_sound 0 (by decide) rawFrame00Block5416 rawFrame00Block5416_adjacent_checked
theorem rawFrame00Block5416_size_checked : (rawFrame00Block5416.size==256)=true := by decide +kernel
theorem rawFrame00Block5416_boundary_checked : decide (rawFrame00Block5415[rawFrame00Block5415.size-1]!.singletonWord < rawFrame00Block5416[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block5416_checked

theorem rawFrame00Block5417_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block5417=true := by decide +kernel
theorem rawFrame00Block5417_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block5417=true := adjacent_block_sound 0 (by decide) rawFrame00Block5417 rawFrame00Block5417_adjacent_checked
theorem rawFrame00Block5417_size_checked : (rawFrame00Block5417.size==256)=true := by decide +kernel
theorem rawFrame00Block5417_boundary_checked : decide (rawFrame00Block5416[rawFrame00Block5416.size-1]!.singletonWord < rawFrame00Block5417[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block5417_checked

theorem rawFrame00Block5418_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block5418=true := by decide +kernel
theorem rawFrame00Block5418_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block5418=true := adjacent_block_sound 0 (by decide) rawFrame00Block5418 rawFrame00Block5418_adjacent_checked
theorem rawFrame00Block5418_size_checked : (rawFrame00Block5418.size==256)=true := by decide +kernel
theorem rawFrame00Block5418_boundary_checked : decide (rawFrame00Block5417[rawFrame00Block5417.size-1]!.singletonWord < rawFrame00Block5418[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block5418_checked

theorem rawFrame00Block5419_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block5419=true := by decide +kernel
theorem rawFrame00Block5419_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block5419=true := adjacent_block_sound 0 (by decide) rawFrame00Block5419 rawFrame00Block5419_adjacent_checked
theorem rawFrame00Block5419_size_checked : (rawFrame00Block5419.size==256)=true := by decide +kernel
theorem rawFrame00Block5419_boundary_checked : decide (rawFrame00Block5418[rawFrame00Block5418.size-1]!.singletonWord < rawFrame00Block5419[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block5419_checked

theorem rawFrame00Block5420_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block5420=true := by decide +kernel
theorem rawFrame00Block5420_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block5420=true := adjacent_block_sound 0 (by decide) rawFrame00Block5420 rawFrame00Block5420_adjacent_checked
theorem rawFrame00Block5420_size_checked : (rawFrame00Block5420.size==256)=true := by decide +kernel
theorem rawFrame00Block5420_boundary_checked : decide (rawFrame00Block5419[rawFrame00Block5419.size-1]!.singletonWord < rawFrame00Block5420[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block5420_checked

theorem rawFrame00Block5421_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block5421=true := by decide +kernel
theorem rawFrame00Block5421_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block5421=true := adjacent_block_sound 0 (by decide) rawFrame00Block5421 rawFrame00Block5421_adjacent_checked
theorem rawFrame00Block5421_size_checked : (rawFrame00Block5421.size==256)=true := by decide +kernel
theorem rawFrame00Block5421_boundary_checked : decide (rawFrame00Block5420[rawFrame00Block5420.size-1]!.singletonWord < rawFrame00Block5421[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block5421_checked

theorem rawFrame00Block5422_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block5422=true := by decide +kernel
theorem rawFrame00Block5422_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block5422=true := adjacent_block_sound 0 (by decide) rawFrame00Block5422 rawFrame00Block5422_adjacent_checked
theorem rawFrame00Block5422_size_checked : (rawFrame00Block5422.size==256)=true := by decide +kernel
theorem rawFrame00Block5422_boundary_checked : decide (rawFrame00Block5421[rawFrame00Block5421.size-1]!.singletonWord < rawFrame00Block5422[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block5422_checked

theorem rawFrame00Block5423_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block5423=true := by decide +kernel
theorem rawFrame00Block5423_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block5423=true := adjacent_block_sound 0 (by decide) rawFrame00Block5423 rawFrame00Block5423_adjacent_checked
theorem rawFrame00Block5423_size_checked : (rawFrame00Block5423.size==256)=true := by decide +kernel
theorem rawFrame00Block5423_boundary_checked : decide (rawFrame00Block5422[rawFrame00Block5422.size-1]!.singletonWord < rawFrame00Block5423[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block5423_checked

theorem rawFrame00Block5424_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block5424=true := by decide +kernel
theorem rawFrame00Block5424_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block5424=true := adjacent_block_sound 0 (by decide) rawFrame00Block5424 rawFrame00Block5424_adjacent_checked
theorem rawFrame00Block5424_size_checked : (rawFrame00Block5424.size==256)=true := by decide +kernel
theorem rawFrame00Block5424_boundary_checked : decide (rawFrame00Block5423[rawFrame00Block5423.size-1]!.singletonWord < rawFrame00Block5424[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block5424_checked

theorem rawFrame00Block5425_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block5425=true := by decide +kernel
theorem rawFrame00Block5425_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block5425=true := adjacent_block_sound 0 (by decide) rawFrame00Block5425 rawFrame00Block5425_adjacent_checked
theorem rawFrame00Block5425_size_checked : (rawFrame00Block5425.size==256)=true := by decide +kernel
theorem rawFrame00Block5425_boundary_checked : decide (rawFrame00Block5424[rawFrame00Block5424.size-1]!.singletonWord < rawFrame00Block5425[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block5425_checked

theorem rawFrame00Block5426_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block5426=true := by decide +kernel
theorem rawFrame00Block5426_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block5426=true := adjacent_block_sound 0 (by decide) rawFrame00Block5426 rawFrame00Block5426_adjacent_checked
theorem rawFrame00Block5426_size_checked : (rawFrame00Block5426.size==256)=true := by decide +kernel
theorem rawFrame00Block5426_boundary_checked : decide (rawFrame00Block5425[rawFrame00Block5425.size-1]!.singletonWord < rawFrame00Block5426[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block5426_checked

theorem rawFrame00Block5427_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block5427=true := by decide +kernel
theorem rawFrame00Block5427_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block5427=true := adjacent_block_sound 0 (by decide) rawFrame00Block5427 rawFrame00Block5427_adjacent_checked
theorem rawFrame00Block5427_size_checked : (rawFrame00Block5427.size==256)=true := by decide +kernel
theorem rawFrame00Block5427_boundary_checked : decide (rawFrame00Block5426[rawFrame00Block5426.size-1]!.singletonWord < rawFrame00Block5427[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block5427_checked

theorem rawFrame00Block5428_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block5428=true := by decide +kernel
theorem rawFrame00Block5428_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block5428=true := adjacent_block_sound 0 (by decide) rawFrame00Block5428 rawFrame00Block5428_adjacent_checked
theorem rawFrame00Block5428_size_checked : (rawFrame00Block5428.size==256)=true := by decide +kernel
theorem rawFrame00Block5428_boundary_checked : decide (rawFrame00Block5427[rawFrame00Block5427.size-1]!.singletonWord < rawFrame00Block5428[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block5428_checked

theorem rawFrame00Block5429_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block5429=true := by decide +kernel
theorem rawFrame00Block5429_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block5429=true := adjacent_block_sound 0 (by decide) rawFrame00Block5429 rawFrame00Block5429_adjacent_checked
theorem rawFrame00Block5429_size_checked : (rawFrame00Block5429.size==256)=true := by decide +kernel
theorem rawFrame00Block5429_boundary_checked : decide (rawFrame00Block5428[rawFrame00Block5428.size-1]!.singletonWord < rawFrame00Block5429[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block5429_checked

theorem rawFrame00Block5430_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block5430=true := by decide +kernel
theorem rawFrame00Block5430_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block5430=true := adjacent_block_sound 0 (by decide) rawFrame00Block5430 rawFrame00Block5430_adjacent_checked
theorem rawFrame00Block5430_size_checked : (rawFrame00Block5430.size==256)=true := by decide +kernel
theorem rawFrame00Block5430_boundary_checked : decide (rawFrame00Block5429[rawFrame00Block5429.size-1]!.singletonWord < rawFrame00Block5430[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block5430_checked

theorem rawFrame00Block5431_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block5431=true := by decide +kernel
theorem rawFrame00Block5431_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block5431=true := adjacent_block_sound 0 (by decide) rawFrame00Block5431 rawFrame00Block5431_adjacent_checked
theorem rawFrame00Block5431_size_checked : (rawFrame00Block5431.size==256)=true := by decide +kernel
theorem rawFrame00Block5431_boundary_checked : decide (rawFrame00Block5430[rawFrame00Block5430.size-1]!.singletonWord < rawFrame00Block5431[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block5431_checked

theorem rawFrame00Block5432_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block5432=true := by decide +kernel
theorem rawFrame00Block5432_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block5432=true := adjacent_block_sound 0 (by decide) rawFrame00Block5432 rawFrame00Block5432_adjacent_checked
theorem rawFrame00Block5432_size_checked : (rawFrame00Block5432.size==256)=true := by decide +kernel
theorem rawFrame00Block5432_boundary_checked : decide (rawFrame00Block5431[rawFrame00Block5431.size-1]!.singletonWord < rawFrame00Block5432[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block5432_checked

theorem rawFrame00Block5433_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block5433=true := by decide +kernel
theorem rawFrame00Block5433_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block5433=true := adjacent_block_sound 0 (by decide) rawFrame00Block5433 rawFrame00Block5433_adjacent_checked
theorem rawFrame00Block5433_size_checked : (rawFrame00Block5433.size==256)=true := by decide +kernel
theorem rawFrame00Block5433_boundary_checked : decide (rawFrame00Block5432[rawFrame00Block5432.size-1]!.singletonWord < rawFrame00Block5433[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block5433_checked

theorem rawFrame00Block5434_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block5434=true := by decide +kernel
theorem rawFrame00Block5434_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block5434=true := adjacent_block_sound 0 (by decide) rawFrame00Block5434 rawFrame00Block5434_adjacent_checked
theorem rawFrame00Block5434_size_checked : (rawFrame00Block5434.size==256)=true := by decide +kernel
theorem rawFrame00Block5434_boundary_checked : decide (rawFrame00Block5433[rawFrame00Block5433.size-1]!.singletonWord < rawFrame00Block5434[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block5434_checked

theorem rawFrame00Block5435_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block5435=true := by decide +kernel
theorem rawFrame00Block5435_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block5435=true := adjacent_block_sound 0 (by decide) rawFrame00Block5435 rawFrame00Block5435_adjacent_checked
theorem rawFrame00Block5435_size_checked : (rawFrame00Block5435.size==256)=true := by decide +kernel
theorem rawFrame00Block5435_boundary_checked : decide (rawFrame00Block5434[rawFrame00Block5434.size-1]!.singletonWord < rawFrame00Block5435[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block5435_checked

theorem rawFrame00Block5436_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block5436=true := by decide +kernel
theorem rawFrame00Block5436_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block5436=true := adjacent_block_sound 0 (by decide) rawFrame00Block5436 rawFrame00Block5436_adjacent_checked
theorem rawFrame00Block5436_size_checked : (rawFrame00Block5436.size==256)=true := by decide +kernel
theorem rawFrame00Block5436_boundary_checked : decide (rawFrame00Block5435[rawFrame00Block5435.size-1]!.singletonWord < rawFrame00Block5436[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block5436_checked

theorem rawFrame00Block5437_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block5437=true := by decide +kernel
theorem rawFrame00Block5437_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block5437=true := adjacent_block_sound 0 (by decide) rawFrame00Block5437 rawFrame00Block5437_adjacent_checked
theorem rawFrame00Block5437_size_checked : (rawFrame00Block5437.size==256)=true := by decide +kernel
theorem rawFrame00Block5437_boundary_checked : decide (rawFrame00Block5436[rawFrame00Block5436.size-1]!.singletonWord < rawFrame00Block5437[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block5437_checked

theorem rawFrame00Block5438_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block5438=true := by decide +kernel
theorem rawFrame00Block5438_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block5438=true := adjacent_block_sound 0 (by decide) rawFrame00Block5438 rawFrame00Block5438_adjacent_checked
theorem rawFrame00Block5438_size_checked : (rawFrame00Block5438.size==256)=true := by decide +kernel
theorem rawFrame00Block5438_boundary_checked : decide (rawFrame00Block5437[rawFrame00Block5437.size-1]!.singletonWord < rawFrame00Block5438[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block5438_checked

theorem rawFrame00Block5439_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block5439=true := by decide +kernel
theorem rawFrame00Block5439_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block5439=true := adjacent_block_sound 0 (by decide) rawFrame00Block5439 rawFrame00Block5439_adjacent_checked
theorem rawFrame00Block5439_size_checked : (rawFrame00Block5439.size==256)=true := by decide +kernel
theorem rawFrame00Block5439_boundary_checked : decide (rawFrame00Block5438[rawFrame00Block5438.size-1]!.singletonWord < rawFrame00Block5439[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block5439_checked

end TanukiP62.RawSyndromeCover.CertificateData
