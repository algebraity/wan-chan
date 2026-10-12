import P_6_2.output_graph_raw_syndrome_cover_verification.Frame09Part012
import P_6_2.output_graph_raw_syndrome_cover_verification.Frames
import P_6_2.output_graph_raw_syndrome_cover_verification.NormalizedTargets
import P_6_2.output_graph_raw_syndrome_cover_verification.Checks
import P_6_2.output_graph_raw_syndrome_cover_verification.AdjacentListEvaluation
import P_6_2.output_graph_raw_syndrome_cover_verification.Frame09Part011
namespace TanukiP62.RawSyndromeCover.CertificateData
open CoordinateSwapEvaluation
set_option maxHeartbeats 0
set_option maxRecDepth 100000

theorem rawFrame09Block0384_adjacent_checked : adjacentBlockCheck (getRawFrame 9) targetLengths[9]! (getNormalizedTarget 9) (familyProgram 9) rawFrame09Block0384=true := by decide +kernel
theorem rawFrame09Block0384_checked : blockCheck (getRawFrame 9) targetLengths[9]! (getNormalizedTarget 9) rawFrame09Block0384=true := adjacent_block_sound 9 (by decide) rawFrame09Block0384 rawFrame09Block0384_adjacent_checked
theorem rawFrame09Block0384_size_checked : (rawFrame09Block0384.size==256)=true := by decide +kernel
theorem rawFrame09Block0384_boundary_checked : decide (rawFrame09Block0383[rawFrame09Block0383.size-1]!.singletonWord < rawFrame09Block0384[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame09Block0384_checked

theorem rawFrame09Block0385_adjacent_checked : adjacentBlockCheck (getRawFrame 9) targetLengths[9]! (getNormalizedTarget 9) (familyProgram 9) rawFrame09Block0385=true := by decide +kernel
theorem rawFrame09Block0385_checked : blockCheck (getRawFrame 9) targetLengths[9]! (getNormalizedTarget 9) rawFrame09Block0385=true := adjacent_block_sound 9 (by decide) rawFrame09Block0385 rawFrame09Block0385_adjacent_checked
theorem rawFrame09Block0385_size_checked : (rawFrame09Block0385.size==256)=true := by decide +kernel
theorem rawFrame09Block0385_boundary_checked : decide (rawFrame09Block0384[rawFrame09Block0384.size-1]!.singletonWord < rawFrame09Block0385[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame09Block0385_checked

theorem rawFrame09Block0386_adjacent_checked : adjacentBlockCheck (getRawFrame 9) targetLengths[9]! (getNormalizedTarget 9) (familyProgram 9) rawFrame09Block0386=true := by decide +kernel
theorem rawFrame09Block0386_checked : blockCheck (getRawFrame 9) targetLengths[9]! (getNormalizedTarget 9) rawFrame09Block0386=true := adjacent_block_sound 9 (by decide) rawFrame09Block0386 rawFrame09Block0386_adjacent_checked
theorem rawFrame09Block0386_size_checked : (rawFrame09Block0386.size==256)=true := by decide +kernel
theorem rawFrame09Block0386_boundary_checked : decide (rawFrame09Block0385[rawFrame09Block0385.size-1]!.singletonWord < rawFrame09Block0386[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame09Block0386_checked

theorem rawFrame09Block0387_adjacent_checked : adjacentBlockCheck (getRawFrame 9) targetLengths[9]! (getNormalizedTarget 9) (familyProgram 9) rawFrame09Block0387=true := by decide +kernel
theorem rawFrame09Block0387_checked : blockCheck (getRawFrame 9) targetLengths[9]! (getNormalizedTarget 9) rawFrame09Block0387=true := adjacent_block_sound 9 (by decide) rawFrame09Block0387 rawFrame09Block0387_adjacent_checked
theorem rawFrame09Block0387_size_checked : (rawFrame09Block0387.size==256)=true := by decide +kernel
theorem rawFrame09Block0387_boundary_checked : decide (rawFrame09Block0386[rawFrame09Block0386.size-1]!.singletonWord < rawFrame09Block0387[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame09Block0387_checked

theorem rawFrame09Block0388_adjacent_checked : adjacentBlockCheck (getRawFrame 9) targetLengths[9]! (getNormalizedTarget 9) (familyProgram 9) rawFrame09Block0388=true := by decide +kernel
theorem rawFrame09Block0388_checked : blockCheck (getRawFrame 9) targetLengths[9]! (getNormalizedTarget 9) rawFrame09Block0388=true := adjacent_block_sound 9 (by decide) rawFrame09Block0388 rawFrame09Block0388_adjacent_checked
theorem rawFrame09Block0388_size_checked : (rawFrame09Block0388.size==256)=true := by decide +kernel
theorem rawFrame09Block0388_boundary_checked : decide (rawFrame09Block0387[rawFrame09Block0387.size-1]!.singletonWord < rawFrame09Block0388[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame09Block0388_checked

theorem rawFrame09Block0389_adjacent_checked : adjacentBlockCheck (getRawFrame 9) targetLengths[9]! (getNormalizedTarget 9) (familyProgram 9) rawFrame09Block0389=true := by decide +kernel
theorem rawFrame09Block0389_checked : blockCheck (getRawFrame 9) targetLengths[9]! (getNormalizedTarget 9) rawFrame09Block0389=true := adjacent_block_sound 9 (by decide) rawFrame09Block0389 rawFrame09Block0389_adjacent_checked
theorem rawFrame09Block0389_size_checked : (rawFrame09Block0389.size==256)=true := by decide +kernel
theorem rawFrame09Block0389_boundary_checked : decide (rawFrame09Block0388[rawFrame09Block0388.size-1]!.singletonWord < rawFrame09Block0389[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame09Block0389_checked

theorem rawFrame09Block0390_adjacent_checked : adjacentBlockCheck (getRawFrame 9) targetLengths[9]! (getNormalizedTarget 9) (familyProgram 9) rawFrame09Block0390=true := by decide +kernel
theorem rawFrame09Block0390_checked : blockCheck (getRawFrame 9) targetLengths[9]! (getNormalizedTarget 9) rawFrame09Block0390=true := adjacent_block_sound 9 (by decide) rawFrame09Block0390 rawFrame09Block0390_adjacent_checked
theorem rawFrame09Block0390_size_checked : (rawFrame09Block0390.size==256)=true := by decide +kernel
theorem rawFrame09Block0390_boundary_checked : decide (rawFrame09Block0389[rawFrame09Block0389.size-1]!.singletonWord < rawFrame09Block0390[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame09Block0390_checked

theorem rawFrame09Block0391_adjacent_checked : adjacentBlockCheck (getRawFrame 9) targetLengths[9]! (getNormalizedTarget 9) (familyProgram 9) rawFrame09Block0391=true := by decide +kernel
theorem rawFrame09Block0391_checked : blockCheck (getRawFrame 9) targetLengths[9]! (getNormalizedTarget 9) rawFrame09Block0391=true := adjacent_block_sound 9 (by decide) rawFrame09Block0391 rawFrame09Block0391_adjacent_checked
theorem rawFrame09Block0391_size_checked : (rawFrame09Block0391.size==256)=true := by decide +kernel
theorem rawFrame09Block0391_boundary_checked : decide (rawFrame09Block0390[rawFrame09Block0390.size-1]!.singletonWord < rawFrame09Block0391[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame09Block0391_checked

theorem rawFrame09Block0392_adjacent_checked : adjacentBlockCheck (getRawFrame 9) targetLengths[9]! (getNormalizedTarget 9) (familyProgram 9) rawFrame09Block0392=true := by decide +kernel
theorem rawFrame09Block0392_checked : blockCheck (getRawFrame 9) targetLengths[9]! (getNormalizedTarget 9) rawFrame09Block0392=true := adjacent_block_sound 9 (by decide) rawFrame09Block0392 rawFrame09Block0392_adjacent_checked
theorem rawFrame09Block0392_size_checked : (rawFrame09Block0392.size==256)=true := by decide +kernel
theorem rawFrame09Block0392_boundary_checked : decide (rawFrame09Block0391[rawFrame09Block0391.size-1]!.singletonWord < rawFrame09Block0392[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame09Block0392_checked

theorem rawFrame09Block0393_adjacent_checked : adjacentBlockCheck (getRawFrame 9) targetLengths[9]! (getNormalizedTarget 9) (familyProgram 9) rawFrame09Block0393=true := by decide +kernel
theorem rawFrame09Block0393_checked : blockCheck (getRawFrame 9) targetLengths[9]! (getNormalizedTarget 9) rawFrame09Block0393=true := adjacent_block_sound 9 (by decide) rawFrame09Block0393 rawFrame09Block0393_adjacent_checked
theorem rawFrame09Block0393_size_checked : (rawFrame09Block0393.size==256)=true := by decide +kernel
theorem rawFrame09Block0393_boundary_checked : decide (rawFrame09Block0392[rawFrame09Block0392.size-1]!.singletonWord < rawFrame09Block0393[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame09Block0393_checked

theorem rawFrame09Block0394_adjacent_checked : adjacentBlockCheck (getRawFrame 9) targetLengths[9]! (getNormalizedTarget 9) (familyProgram 9) rawFrame09Block0394=true := by decide +kernel
theorem rawFrame09Block0394_checked : blockCheck (getRawFrame 9) targetLengths[9]! (getNormalizedTarget 9) rawFrame09Block0394=true := adjacent_block_sound 9 (by decide) rawFrame09Block0394 rawFrame09Block0394_adjacent_checked
theorem rawFrame09Block0394_size_checked : (rawFrame09Block0394.size==256)=true := by decide +kernel
theorem rawFrame09Block0394_boundary_checked : decide (rawFrame09Block0393[rawFrame09Block0393.size-1]!.singletonWord < rawFrame09Block0394[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame09Block0394_checked

theorem rawFrame09Block0395_adjacent_checked : adjacentBlockCheck (getRawFrame 9) targetLengths[9]! (getNormalizedTarget 9) (familyProgram 9) rawFrame09Block0395=true := by decide +kernel
theorem rawFrame09Block0395_checked : blockCheck (getRawFrame 9) targetLengths[9]! (getNormalizedTarget 9) rawFrame09Block0395=true := adjacent_block_sound 9 (by decide) rawFrame09Block0395 rawFrame09Block0395_adjacent_checked
theorem rawFrame09Block0395_size_checked : (rawFrame09Block0395.size==256)=true := by decide +kernel
theorem rawFrame09Block0395_boundary_checked : decide (rawFrame09Block0394[rawFrame09Block0394.size-1]!.singletonWord < rawFrame09Block0395[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame09Block0395_checked

theorem rawFrame09Block0396_adjacent_checked : adjacentBlockCheck (getRawFrame 9) targetLengths[9]! (getNormalizedTarget 9) (familyProgram 9) rawFrame09Block0396=true := by decide +kernel
theorem rawFrame09Block0396_checked : blockCheck (getRawFrame 9) targetLengths[9]! (getNormalizedTarget 9) rawFrame09Block0396=true := adjacent_block_sound 9 (by decide) rawFrame09Block0396 rawFrame09Block0396_adjacent_checked
theorem rawFrame09Block0396_size_checked : (rawFrame09Block0396.size==256)=true := by decide +kernel
theorem rawFrame09Block0396_boundary_checked : decide (rawFrame09Block0395[rawFrame09Block0395.size-1]!.singletonWord < rawFrame09Block0396[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame09Block0396_checked

theorem rawFrame09Block0397_adjacent_checked : adjacentBlockCheck (getRawFrame 9) targetLengths[9]! (getNormalizedTarget 9) (familyProgram 9) rawFrame09Block0397=true := by decide +kernel
theorem rawFrame09Block0397_checked : blockCheck (getRawFrame 9) targetLengths[9]! (getNormalizedTarget 9) rawFrame09Block0397=true := adjacent_block_sound 9 (by decide) rawFrame09Block0397 rawFrame09Block0397_adjacent_checked
theorem rawFrame09Block0397_size_checked : (rawFrame09Block0397.size==256)=true := by decide +kernel
theorem rawFrame09Block0397_boundary_checked : decide (rawFrame09Block0396[rawFrame09Block0396.size-1]!.singletonWord < rawFrame09Block0397[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame09Block0397_checked

theorem rawFrame09Block0398_adjacent_checked : adjacentBlockCheck (getRawFrame 9) targetLengths[9]! (getNormalizedTarget 9) (familyProgram 9) rawFrame09Block0398=true := by decide +kernel
theorem rawFrame09Block0398_checked : blockCheck (getRawFrame 9) targetLengths[9]! (getNormalizedTarget 9) rawFrame09Block0398=true := adjacent_block_sound 9 (by decide) rawFrame09Block0398 rawFrame09Block0398_adjacent_checked
theorem rawFrame09Block0398_size_checked : (rawFrame09Block0398.size==256)=true := by decide +kernel
theorem rawFrame09Block0398_boundary_checked : decide (rawFrame09Block0397[rawFrame09Block0397.size-1]!.singletonWord < rawFrame09Block0398[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame09Block0398_checked

theorem rawFrame09Block0399_adjacent_checked : adjacentBlockCheck (getRawFrame 9) targetLengths[9]! (getNormalizedTarget 9) (familyProgram 9) rawFrame09Block0399=true := by decide +kernel
theorem rawFrame09Block0399_checked : blockCheck (getRawFrame 9) targetLengths[9]! (getNormalizedTarget 9) rawFrame09Block0399=true := adjacent_block_sound 9 (by decide) rawFrame09Block0399 rawFrame09Block0399_adjacent_checked
theorem rawFrame09Block0399_size_checked : (rawFrame09Block0399.size==256)=true := by decide +kernel
theorem rawFrame09Block0399_boundary_checked : decide (rawFrame09Block0398[rawFrame09Block0398.size-1]!.singletonWord < rawFrame09Block0399[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame09Block0399_checked

theorem rawFrame09Block0400_adjacent_checked : adjacentBlockCheck (getRawFrame 9) targetLengths[9]! (getNormalizedTarget 9) (familyProgram 9) rawFrame09Block0400=true := by decide +kernel
theorem rawFrame09Block0400_checked : blockCheck (getRawFrame 9) targetLengths[9]! (getNormalizedTarget 9) rawFrame09Block0400=true := adjacent_block_sound 9 (by decide) rawFrame09Block0400 rawFrame09Block0400_adjacent_checked
theorem rawFrame09Block0400_size_checked : (rawFrame09Block0400.size==256)=true := by decide +kernel
theorem rawFrame09Block0400_boundary_checked : decide (rawFrame09Block0399[rawFrame09Block0399.size-1]!.singletonWord < rawFrame09Block0400[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame09Block0400_checked

theorem rawFrame09Block0401_adjacent_checked : adjacentBlockCheck (getRawFrame 9) targetLengths[9]! (getNormalizedTarget 9) (familyProgram 9) rawFrame09Block0401=true := by decide +kernel
theorem rawFrame09Block0401_checked : blockCheck (getRawFrame 9) targetLengths[9]! (getNormalizedTarget 9) rawFrame09Block0401=true := adjacent_block_sound 9 (by decide) rawFrame09Block0401 rawFrame09Block0401_adjacent_checked
theorem rawFrame09Block0401_size_checked : (rawFrame09Block0401.size==256)=true := by decide +kernel
theorem rawFrame09Block0401_boundary_checked : decide (rawFrame09Block0400[rawFrame09Block0400.size-1]!.singletonWord < rawFrame09Block0401[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame09Block0401_checked

theorem rawFrame09Block0402_adjacent_checked : adjacentBlockCheck (getRawFrame 9) targetLengths[9]! (getNormalizedTarget 9) (familyProgram 9) rawFrame09Block0402=true := by decide +kernel
theorem rawFrame09Block0402_checked : blockCheck (getRawFrame 9) targetLengths[9]! (getNormalizedTarget 9) rawFrame09Block0402=true := adjacent_block_sound 9 (by decide) rawFrame09Block0402 rawFrame09Block0402_adjacent_checked
theorem rawFrame09Block0402_size_checked : (rawFrame09Block0402.size==256)=true := by decide +kernel
theorem rawFrame09Block0402_boundary_checked : decide (rawFrame09Block0401[rawFrame09Block0401.size-1]!.singletonWord < rawFrame09Block0402[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame09Block0402_checked

theorem rawFrame09Block0403_adjacent_checked : adjacentBlockCheck (getRawFrame 9) targetLengths[9]! (getNormalizedTarget 9) (familyProgram 9) rawFrame09Block0403=true := by decide +kernel
theorem rawFrame09Block0403_checked : blockCheck (getRawFrame 9) targetLengths[9]! (getNormalizedTarget 9) rawFrame09Block0403=true := adjacent_block_sound 9 (by decide) rawFrame09Block0403 rawFrame09Block0403_adjacent_checked
theorem rawFrame09Block0403_size_checked : (rawFrame09Block0403.size==256)=true := by decide +kernel
theorem rawFrame09Block0403_boundary_checked : decide (rawFrame09Block0402[rawFrame09Block0402.size-1]!.singletonWord < rawFrame09Block0403[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame09Block0403_checked

theorem rawFrame09Block0404_adjacent_checked : adjacentBlockCheck (getRawFrame 9) targetLengths[9]! (getNormalizedTarget 9) (familyProgram 9) rawFrame09Block0404=true := by decide +kernel
theorem rawFrame09Block0404_checked : blockCheck (getRawFrame 9) targetLengths[9]! (getNormalizedTarget 9) rawFrame09Block0404=true := adjacent_block_sound 9 (by decide) rawFrame09Block0404 rawFrame09Block0404_adjacent_checked
theorem rawFrame09Block0404_size_checked : (rawFrame09Block0404.size==256)=true := by decide +kernel
theorem rawFrame09Block0404_boundary_checked : decide (rawFrame09Block0403[rawFrame09Block0403.size-1]!.singletonWord < rawFrame09Block0404[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame09Block0404_checked

theorem rawFrame09Block0405_adjacent_checked : adjacentBlockCheck (getRawFrame 9) targetLengths[9]! (getNormalizedTarget 9) (familyProgram 9) rawFrame09Block0405=true := by decide +kernel
theorem rawFrame09Block0405_checked : blockCheck (getRawFrame 9) targetLengths[9]! (getNormalizedTarget 9) rawFrame09Block0405=true := adjacent_block_sound 9 (by decide) rawFrame09Block0405 rawFrame09Block0405_adjacent_checked
theorem rawFrame09Block0405_size_checked : (rawFrame09Block0405.size==256)=true := by decide +kernel
theorem rawFrame09Block0405_boundary_checked : decide (rawFrame09Block0404[rawFrame09Block0404.size-1]!.singletonWord < rawFrame09Block0405[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame09Block0405_checked

theorem rawFrame09Block0406_adjacent_checked : adjacentBlockCheck (getRawFrame 9) targetLengths[9]! (getNormalizedTarget 9) (familyProgram 9) rawFrame09Block0406=true := by decide +kernel
theorem rawFrame09Block0406_checked : blockCheck (getRawFrame 9) targetLengths[9]! (getNormalizedTarget 9) rawFrame09Block0406=true := adjacent_block_sound 9 (by decide) rawFrame09Block0406 rawFrame09Block0406_adjacent_checked
theorem rawFrame09Block0406_size_checked : (rawFrame09Block0406.size==256)=true := by decide +kernel
theorem rawFrame09Block0406_boundary_checked : decide (rawFrame09Block0405[rawFrame09Block0405.size-1]!.singletonWord < rawFrame09Block0406[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame09Block0406_checked

theorem rawFrame09Block0407_adjacent_checked : adjacentBlockCheck (getRawFrame 9) targetLengths[9]! (getNormalizedTarget 9) (familyProgram 9) rawFrame09Block0407=true := by decide +kernel
theorem rawFrame09Block0407_checked : blockCheck (getRawFrame 9) targetLengths[9]! (getNormalizedTarget 9) rawFrame09Block0407=true := adjacent_block_sound 9 (by decide) rawFrame09Block0407 rawFrame09Block0407_adjacent_checked
theorem rawFrame09Block0407_size_checked : (rawFrame09Block0407.size==256)=true := by decide +kernel
theorem rawFrame09Block0407_boundary_checked : decide (rawFrame09Block0406[rawFrame09Block0406.size-1]!.singletonWord < rawFrame09Block0407[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame09Block0407_checked

theorem rawFrame09Block0408_adjacent_checked : adjacentBlockCheck (getRawFrame 9) targetLengths[9]! (getNormalizedTarget 9) (familyProgram 9) rawFrame09Block0408=true := by decide +kernel
theorem rawFrame09Block0408_checked : blockCheck (getRawFrame 9) targetLengths[9]! (getNormalizedTarget 9) rawFrame09Block0408=true := adjacent_block_sound 9 (by decide) rawFrame09Block0408 rawFrame09Block0408_adjacent_checked
theorem rawFrame09Block0408_size_checked : (rawFrame09Block0408.size==256)=true := by decide +kernel
theorem rawFrame09Block0408_boundary_checked : decide (rawFrame09Block0407[rawFrame09Block0407.size-1]!.singletonWord < rawFrame09Block0408[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame09Block0408_checked

theorem rawFrame09Block0409_adjacent_checked : adjacentBlockCheck (getRawFrame 9) targetLengths[9]! (getNormalizedTarget 9) (familyProgram 9) rawFrame09Block0409=true := by decide +kernel
theorem rawFrame09Block0409_checked : blockCheck (getRawFrame 9) targetLengths[9]! (getNormalizedTarget 9) rawFrame09Block0409=true := adjacent_block_sound 9 (by decide) rawFrame09Block0409 rawFrame09Block0409_adjacent_checked
theorem rawFrame09Block0409_size_checked : (rawFrame09Block0409.size==256)=true := by decide +kernel
theorem rawFrame09Block0409_boundary_checked : decide (rawFrame09Block0408[rawFrame09Block0408.size-1]!.singletonWord < rawFrame09Block0409[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame09Block0409_checked

theorem rawFrame09Block0410_adjacent_checked : adjacentBlockCheck (getRawFrame 9) targetLengths[9]! (getNormalizedTarget 9) (familyProgram 9) rawFrame09Block0410=true := by decide +kernel
theorem rawFrame09Block0410_checked : blockCheck (getRawFrame 9) targetLengths[9]! (getNormalizedTarget 9) rawFrame09Block0410=true := adjacent_block_sound 9 (by decide) rawFrame09Block0410 rawFrame09Block0410_adjacent_checked
theorem rawFrame09Block0410_size_checked : (rawFrame09Block0410.size==256)=true := by decide +kernel
theorem rawFrame09Block0410_boundary_checked : decide (rawFrame09Block0409[rawFrame09Block0409.size-1]!.singletonWord < rawFrame09Block0410[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame09Block0410_checked

theorem rawFrame09Block0411_adjacent_checked : adjacentBlockCheck (getRawFrame 9) targetLengths[9]! (getNormalizedTarget 9) (familyProgram 9) rawFrame09Block0411=true := by decide +kernel
theorem rawFrame09Block0411_checked : blockCheck (getRawFrame 9) targetLengths[9]! (getNormalizedTarget 9) rawFrame09Block0411=true := adjacent_block_sound 9 (by decide) rawFrame09Block0411 rawFrame09Block0411_adjacent_checked
theorem rawFrame09Block0411_size_checked : (rawFrame09Block0411.size==256)=true := by decide +kernel
theorem rawFrame09Block0411_boundary_checked : decide (rawFrame09Block0410[rawFrame09Block0410.size-1]!.singletonWord < rawFrame09Block0411[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame09Block0411_checked

theorem rawFrame09Block0412_adjacent_checked : adjacentBlockCheck (getRawFrame 9) targetLengths[9]! (getNormalizedTarget 9) (familyProgram 9) rawFrame09Block0412=true := by decide +kernel
theorem rawFrame09Block0412_checked : blockCheck (getRawFrame 9) targetLengths[9]! (getNormalizedTarget 9) rawFrame09Block0412=true := adjacent_block_sound 9 (by decide) rawFrame09Block0412 rawFrame09Block0412_adjacent_checked
theorem rawFrame09Block0412_size_checked : (rawFrame09Block0412.size==256)=true := by decide +kernel
theorem rawFrame09Block0412_boundary_checked : decide (rawFrame09Block0411[rawFrame09Block0411.size-1]!.singletonWord < rawFrame09Block0412[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame09Block0412_checked

theorem rawFrame09Block0413_adjacent_checked : adjacentBlockCheck (getRawFrame 9) targetLengths[9]! (getNormalizedTarget 9) (familyProgram 9) rawFrame09Block0413=true := by decide +kernel
theorem rawFrame09Block0413_checked : blockCheck (getRawFrame 9) targetLengths[9]! (getNormalizedTarget 9) rawFrame09Block0413=true := adjacent_block_sound 9 (by decide) rawFrame09Block0413 rawFrame09Block0413_adjacent_checked
theorem rawFrame09Block0413_size_checked : (rawFrame09Block0413.size==256)=true := by decide +kernel
theorem rawFrame09Block0413_boundary_checked : decide (rawFrame09Block0412[rawFrame09Block0412.size-1]!.singletonWord < rawFrame09Block0413[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame09Block0413_checked

theorem rawFrame09Block0414_adjacent_checked : adjacentBlockCheck (getRawFrame 9) targetLengths[9]! (getNormalizedTarget 9) (familyProgram 9) rawFrame09Block0414=true := by decide +kernel
theorem rawFrame09Block0414_checked : blockCheck (getRawFrame 9) targetLengths[9]! (getNormalizedTarget 9) rawFrame09Block0414=true := adjacent_block_sound 9 (by decide) rawFrame09Block0414 rawFrame09Block0414_adjacent_checked
theorem rawFrame09Block0414_size_checked : (rawFrame09Block0414.size==256)=true := by decide +kernel
theorem rawFrame09Block0414_boundary_checked : decide (rawFrame09Block0413[rawFrame09Block0413.size-1]!.singletonWord < rawFrame09Block0414[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame09Block0414_checked

theorem rawFrame09Block0415_adjacent_checked : adjacentBlockCheck (getRawFrame 9) targetLengths[9]! (getNormalizedTarget 9) (familyProgram 9) rawFrame09Block0415=true := by decide +kernel
theorem rawFrame09Block0415_checked : blockCheck (getRawFrame 9) targetLengths[9]! (getNormalizedTarget 9) rawFrame09Block0415=true := adjacent_block_sound 9 (by decide) rawFrame09Block0415 rawFrame09Block0415_adjacent_checked
theorem rawFrame09Block0415_size_checked : (rawFrame09Block0415.size==256)=true := by decide +kernel
theorem rawFrame09Block0415_boundary_checked : decide (rawFrame09Block0414[rawFrame09Block0414.size-1]!.singletonWord < rawFrame09Block0415[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame09Block0415_checked

end TanukiP62.RawSyndromeCover.CertificateData
