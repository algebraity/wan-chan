import P_6_2.output_graph_raw_syndrome_cover_verification.Frame09Part022
import P_6_2.output_graph_raw_syndrome_cover_verification.Frames
import P_6_2.output_graph_raw_syndrome_cover_verification.NormalizedTargets
import P_6_2.output_graph_raw_syndrome_cover_verification.Checks
import P_6_2.output_graph_raw_syndrome_cover_verification.AdjacentListEvaluation
import P_6_2.output_graph_raw_syndrome_cover_verification.Frame09Part021
namespace TanukiP62.RawSyndromeCover.CertificateData
open CoordinateSwapEvaluation
set_option maxHeartbeats 0
set_option maxRecDepth 100000

theorem rawFrame09Block0704_adjacent_checked : adjacentBlockCheck (getRawFrame 9) targetLengths[9]! (getNormalizedTarget 9) (familyProgram 9) rawFrame09Block0704=true := by decide +kernel
theorem rawFrame09Block0704_checked : blockCheck (getRawFrame 9) targetLengths[9]! (getNormalizedTarget 9) rawFrame09Block0704=true := adjacent_block_sound 9 (by decide) rawFrame09Block0704 rawFrame09Block0704_adjacent_checked
theorem rawFrame09Block0704_size_checked : (rawFrame09Block0704.size==256)=true := by decide +kernel
theorem rawFrame09Block0704_boundary_checked : decide (rawFrame09Block0703[rawFrame09Block0703.size-1]!.singletonWord < rawFrame09Block0704[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame09Block0704_checked

theorem rawFrame09Block0705_adjacent_checked : adjacentBlockCheck (getRawFrame 9) targetLengths[9]! (getNormalizedTarget 9) (familyProgram 9) rawFrame09Block0705=true := by decide +kernel
theorem rawFrame09Block0705_checked : blockCheck (getRawFrame 9) targetLengths[9]! (getNormalizedTarget 9) rawFrame09Block0705=true := adjacent_block_sound 9 (by decide) rawFrame09Block0705 rawFrame09Block0705_adjacent_checked
theorem rawFrame09Block0705_size_checked : (rawFrame09Block0705.size==256)=true := by decide +kernel
theorem rawFrame09Block0705_boundary_checked : decide (rawFrame09Block0704[rawFrame09Block0704.size-1]!.singletonWord < rawFrame09Block0705[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame09Block0705_checked

theorem rawFrame09Block0706_adjacent_checked : adjacentBlockCheck (getRawFrame 9) targetLengths[9]! (getNormalizedTarget 9) (familyProgram 9) rawFrame09Block0706=true := by decide +kernel
theorem rawFrame09Block0706_checked : blockCheck (getRawFrame 9) targetLengths[9]! (getNormalizedTarget 9) rawFrame09Block0706=true := adjacent_block_sound 9 (by decide) rawFrame09Block0706 rawFrame09Block0706_adjacent_checked
theorem rawFrame09Block0706_size_checked : (rawFrame09Block0706.size==256)=true := by decide +kernel
theorem rawFrame09Block0706_boundary_checked : decide (rawFrame09Block0705[rawFrame09Block0705.size-1]!.singletonWord < rawFrame09Block0706[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame09Block0706_checked

theorem rawFrame09Block0707_adjacent_checked : adjacentBlockCheck (getRawFrame 9) targetLengths[9]! (getNormalizedTarget 9) (familyProgram 9) rawFrame09Block0707=true := by decide +kernel
theorem rawFrame09Block0707_checked : blockCheck (getRawFrame 9) targetLengths[9]! (getNormalizedTarget 9) rawFrame09Block0707=true := adjacent_block_sound 9 (by decide) rawFrame09Block0707 rawFrame09Block0707_adjacent_checked
theorem rawFrame09Block0707_size_checked : (rawFrame09Block0707.size==256)=true := by decide +kernel
theorem rawFrame09Block0707_boundary_checked : decide (rawFrame09Block0706[rawFrame09Block0706.size-1]!.singletonWord < rawFrame09Block0707[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame09Block0707_checked

theorem rawFrame09Block0708_adjacent_checked : adjacentBlockCheck (getRawFrame 9) targetLengths[9]! (getNormalizedTarget 9) (familyProgram 9) rawFrame09Block0708=true := by decide +kernel
theorem rawFrame09Block0708_checked : blockCheck (getRawFrame 9) targetLengths[9]! (getNormalizedTarget 9) rawFrame09Block0708=true := adjacent_block_sound 9 (by decide) rawFrame09Block0708 rawFrame09Block0708_adjacent_checked
theorem rawFrame09Block0708_size_checked : (rawFrame09Block0708.size==256)=true := by decide +kernel
theorem rawFrame09Block0708_boundary_checked : decide (rawFrame09Block0707[rawFrame09Block0707.size-1]!.singletonWord < rawFrame09Block0708[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame09Block0708_checked

theorem rawFrame09Block0709_adjacent_checked : adjacentBlockCheck (getRawFrame 9) targetLengths[9]! (getNormalizedTarget 9) (familyProgram 9) rawFrame09Block0709=true := by decide +kernel
theorem rawFrame09Block0709_checked : blockCheck (getRawFrame 9) targetLengths[9]! (getNormalizedTarget 9) rawFrame09Block0709=true := adjacent_block_sound 9 (by decide) rawFrame09Block0709 rawFrame09Block0709_adjacent_checked
theorem rawFrame09Block0709_size_checked : (rawFrame09Block0709.size==256)=true := by decide +kernel
theorem rawFrame09Block0709_boundary_checked : decide (rawFrame09Block0708[rawFrame09Block0708.size-1]!.singletonWord < rawFrame09Block0709[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame09Block0709_checked

theorem rawFrame09Block0710_adjacent_checked : adjacentBlockCheck (getRawFrame 9) targetLengths[9]! (getNormalizedTarget 9) (familyProgram 9) rawFrame09Block0710=true := by decide +kernel
theorem rawFrame09Block0710_checked : blockCheck (getRawFrame 9) targetLengths[9]! (getNormalizedTarget 9) rawFrame09Block0710=true := adjacent_block_sound 9 (by decide) rawFrame09Block0710 rawFrame09Block0710_adjacent_checked
theorem rawFrame09Block0710_size_checked : (rawFrame09Block0710.size==256)=true := by decide +kernel
theorem rawFrame09Block0710_boundary_checked : decide (rawFrame09Block0709[rawFrame09Block0709.size-1]!.singletonWord < rawFrame09Block0710[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame09Block0710_checked

theorem rawFrame09Block0711_adjacent_checked : adjacentBlockCheck (getRawFrame 9) targetLengths[9]! (getNormalizedTarget 9) (familyProgram 9) rawFrame09Block0711=true := by decide +kernel
theorem rawFrame09Block0711_checked : blockCheck (getRawFrame 9) targetLengths[9]! (getNormalizedTarget 9) rawFrame09Block0711=true := adjacent_block_sound 9 (by decide) rawFrame09Block0711 rawFrame09Block0711_adjacent_checked
theorem rawFrame09Block0711_size_checked : (rawFrame09Block0711.size==256)=true := by decide +kernel
theorem rawFrame09Block0711_boundary_checked : decide (rawFrame09Block0710[rawFrame09Block0710.size-1]!.singletonWord < rawFrame09Block0711[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame09Block0711_checked

theorem rawFrame09Block0712_adjacent_checked : adjacentBlockCheck (getRawFrame 9) targetLengths[9]! (getNormalizedTarget 9) (familyProgram 9) rawFrame09Block0712=true := by decide +kernel
theorem rawFrame09Block0712_checked : blockCheck (getRawFrame 9) targetLengths[9]! (getNormalizedTarget 9) rawFrame09Block0712=true := adjacent_block_sound 9 (by decide) rawFrame09Block0712 rawFrame09Block0712_adjacent_checked
theorem rawFrame09Block0712_size_checked : (rawFrame09Block0712.size==256)=true := by decide +kernel
theorem rawFrame09Block0712_boundary_checked : decide (rawFrame09Block0711[rawFrame09Block0711.size-1]!.singletonWord < rawFrame09Block0712[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame09Block0712_checked

theorem rawFrame09Block0713_adjacent_checked : adjacentBlockCheck (getRawFrame 9) targetLengths[9]! (getNormalizedTarget 9) (familyProgram 9) rawFrame09Block0713=true := by decide +kernel
theorem rawFrame09Block0713_checked : blockCheck (getRawFrame 9) targetLengths[9]! (getNormalizedTarget 9) rawFrame09Block0713=true := adjacent_block_sound 9 (by decide) rawFrame09Block0713 rawFrame09Block0713_adjacent_checked
theorem rawFrame09Block0713_size_checked : (rawFrame09Block0713.size==256)=true := by decide +kernel
theorem rawFrame09Block0713_boundary_checked : decide (rawFrame09Block0712[rawFrame09Block0712.size-1]!.singletonWord < rawFrame09Block0713[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame09Block0713_checked

theorem rawFrame09Block0714_adjacent_checked : adjacentBlockCheck (getRawFrame 9) targetLengths[9]! (getNormalizedTarget 9) (familyProgram 9) rawFrame09Block0714=true := by decide +kernel
theorem rawFrame09Block0714_checked : blockCheck (getRawFrame 9) targetLengths[9]! (getNormalizedTarget 9) rawFrame09Block0714=true := adjacent_block_sound 9 (by decide) rawFrame09Block0714 rawFrame09Block0714_adjacent_checked
theorem rawFrame09Block0714_size_checked : (rawFrame09Block0714.size==256)=true := by decide +kernel
theorem rawFrame09Block0714_boundary_checked : decide (rawFrame09Block0713[rawFrame09Block0713.size-1]!.singletonWord < rawFrame09Block0714[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame09Block0714_checked

theorem rawFrame09Block0715_adjacent_checked : adjacentBlockCheck (getRawFrame 9) targetLengths[9]! (getNormalizedTarget 9) (familyProgram 9) rawFrame09Block0715=true := by decide +kernel
theorem rawFrame09Block0715_checked : blockCheck (getRawFrame 9) targetLengths[9]! (getNormalizedTarget 9) rawFrame09Block0715=true := adjacent_block_sound 9 (by decide) rawFrame09Block0715 rawFrame09Block0715_adjacent_checked
theorem rawFrame09Block0715_size_checked : (rawFrame09Block0715.size==256)=true := by decide +kernel
theorem rawFrame09Block0715_boundary_checked : decide (rawFrame09Block0714[rawFrame09Block0714.size-1]!.singletonWord < rawFrame09Block0715[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame09Block0715_checked

theorem rawFrame09Block0716_adjacent_checked : adjacentBlockCheck (getRawFrame 9) targetLengths[9]! (getNormalizedTarget 9) (familyProgram 9) rawFrame09Block0716=true := by decide +kernel
theorem rawFrame09Block0716_checked : blockCheck (getRawFrame 9) targetLengths[9]! (getNormalizedTarget 9) rawFrame09Block0716=true := adjacent_block_sound 9 (by decide) rawFrame09Block0716 rawFrame09Block0716_adjacent_checked
theorem rawFrame09Block0716_size_checked : (rawFrame09Block0716.size==256)=true := by decide +kernel
theorem rawFrame09Block0716_boundary_checked : decide (rawFrame09Block0715[rawFrame09Block0715.size-1]!.singletonWord < rawFrame09Block0716[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame09Block0716_checked

theorem rawFrame09Block0717_adjacent_checked : adjacentBlockCheck (getRawFrame 9) targetLengths[9]! (getNormalizedTarget 9) (familyProgram 9) rawFrame09Block0717=true := by decide +kernel
theorem rawFrame09Block0717_checked : blockCheck (getRawFrame 9) targetLengths[9]! (getNormalizedTarget 9) rawFrame09Block0717=true := adjacent_block_sound 9 (by decide) rawFrame09Block0717 rawFrame09Block0717_adjacent_checked
theorem rawFrame09Block0717_size_checked : (rawFrame09Block0717.size==256)=true := by decide +kernel
theorem rawFrame09Block0717_boundary_checked : decide (rawFrame09Block0716[rawFrame09Block0716.size-1]!.singletonWord < rawFrame09Block0717[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame09Block0717_checked

theorem rawFrame09Block0718_adjacent_checked : adjacentBlockCheck (getRawFrame 9) targetLengths[9]! (getNormalizedTarget 9) (familyProgram 9) rawFrame09Block0718=true := by decide +kernel
theorem rawFrame09Block0718_checked : blockCheck (getRawFrame 9) targetLengths[9]! (getNormalizedTarget 9) rawFrame09Block0718=true := adjacent_block_sound 9 (by decide) rawFrame09Block0718 rawFrame09Block0718_adjacent_checked
theorem rawFrame09Block0718_size_checked : (rawFrame09Block0718.size==256)=true := by decide +kernel
theorem rawFrame09Block0718_boundary_checked : decide (rawFrame09Block0717[rawFrame09Block0717.size-1]!.singletonWord < rawFrame09Block0718[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame09Block0718_checked

theorem rawFrame09Block0719_adjacent_checked : adjacentBlockCheck (getRawFrame 9) targetLengths[9]! (getNormalizedTarget 9) (familyProgram 9) rawFrame09Block0719=true := by decide +kernel
theorem rawFrame09Block0719_checked : blockCheck (getRawFrame 9) targetLengths[9]! (getNormalizedTarget 9) rawFrame09Block0719=true := adjacent_block_sound 9 (by decide) rawFrame09Block0719 rawFrame09Block0719_adjacent_checked
theorem rawFrame09Block0719_size_checked : (rawFrame09Block0719.size==256)=true := by decide +kernel
theorem rawFrame09Block0719_boundary_checked : decide (rawFrame09Block0718[rawFrame09Block0718.size-1]!.singletonWord < rawFrame09Block0719[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame09Block0719_checked

theorem rawFrame09Block0720_adjacent_checked : adjacentBlockCheck (getRawFrame 9) targetLengths[9]! (getNormalizedTarget 9) (familyProgram 9) rawFrame09Block0720=true := by decide +kernel
theorem rawFrame09Block0720_checked : blockCheck (getRawFrame 9) targetLengths[9]! (getNormalizedTarget 9) rawFrame09Block0720=true := adjacent_block_sound 9 (by decide) rawFrame09Block0720 rawFrame09Block0720_adjacent_checked
theorem rawFrame09Block0720_size_checked : (rawFrame09Block0720.size==256)=true := by decide +kernel
theorem rawFrame09Block0720_boundary_checked : decide (rawFrame09Block0719[rawFrame09Block0719.size-1]!.singletonWord < rawFrame09Block0720[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame09Block0720_checked

theorem rawFrame09Block0721_adjacent_checked : adjacentBlockCheck (getRawFrame 9) targetLengths[9]! (getNormalizedTarget 9) (familyProgram 9) rawFrame09Block0721=true := by decide +kernel
theorem rawFrame09Block0721_checked : blockCheck (getRawFrame 9) targetLengths[9]! (getNormalizedTarget 9) rawFrame09Block0721=true := adjacent_block_sound 9 (by decide) rawFrame09Block0721 rawFrame09Block0721_adjacent_checked
theorem rawFrame09Block0721_size_checked : (rawFrame09Block0721.size==256)=true := by decide +kernel
theorem rawFrame09Block0721_boundary_checked : decide (rawFrame09Block0720[rawFrame09Block0720.size-1]!.singletonWord < rawFrame09Block0721[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame09Block0721_checked

theorem rawFrame09Block0722_adjacent_checked : adjacentBlockCheck (getRawFrame 9) targetLengths[9]! (getNormalizedTarget 9) (familyProgram 9) rawFrame09Block0722=true := by decide +kernel
theorem rawFrame09Block0722_checked : blockCheck (getRawFrame 9) targetLengths[9]! (getNormalizedTarget 9) rawFrame09Block0722=true := adjacent_block_sound 9 (by decide) rawFrame09Block0722 rawFrame09Block0722_adjacent_checked
theorem rawFrame09Block0722_size_checked : (rawFrame09Block0722.size==256)=true := by decide +kernel
theorem rawFrame09Block0722_boundary_checked : decide (rawFrame09Block0721[rawFrame09Block0721.size-1]!.singletonWord < rawFrame09Block0722[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame09Block0722_checked

theorem rawFrame09Block0723_adjacent_checked : adjacentBlockCheck (getRawFrame 9) targetLengths[9]! (getNormalizedTarget 9) (familyProgram 9) rawFrame09Block0723=true := by decide +kernel
theorem rawFrame09Block0723_checked : blockCheck (getRawFrame 9) targetLengths[9]! (getNormalizedTarget 9) rawFrame09Block0723=true := adjacent_block_sound 9 (by decide) rawFrame09Block0723 rawFrame09Block0723_adjacent_checked
theorem rawFrame09Block0723_size_checked : (rawFrame09Block0723.size==256)=true := by decide +kernel
theorem rawFrame09Block0723_boundary_checked : decide (rawFrame09Block0722[rawFrame09Block0722.size-1]!.singletonWord < rawFrame09Block0723[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame09Block0723_checked

theorem rawFrame09Block0724_adjacent_checked : adjacentBlockCheck (getRawFrame 9) targetLengths[9]! (getNormalizedTarget 9) (familyProgram 9) rawFrame09Block0724=true := by decide +kernel
theorem rawFrame09Block0724_checked : blockCheck (getRawFrame 9) targetLengths[9]! (getNormalizedTarget 9) rawFrame09Block0724=true := adjacent_block_sound 9 (by decide) rawFrame09Block0724 rawFrame09Block0724_adjacent_checked
theorem rawFrame09Block0724_size_checked : (rawFrame09Block0724.size==256)=true := by decide +kernel
theorem rawFrame09Block0724_boundary_checked : decide (rawFrame09Block0723[rawFrame09Block0723.size-1]!.singletonWord < rawFrame09Block0724[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame09Block0724_checked

theorem rawFrame09Block0725_adjacent_checked : adjacentBlockCheck (getRawFrame 9) targetLengths[9]! (getNormalizedTarget 9) (familyProgram 9) rawFrame09Block0725=true := by decide +kernel
theorem rawFrame09Block0725_checked : blockCheck (getRawFrame 9) targetLengths[9]! (getNormalizedTarget 9) rawFrame09Block0725=true := adjacent_block_sound 9 (by decide) rawFrame09Block0725 rawFrame09Block0725_adjacent_checked
theorem rawFrame09Block0725_size_checked : (rawFrame09Block0725.size==256)=true := by decide +kernel
theorem rawFrame09Block0725_boundary_checked : decide (rawFrame09Block0724[rawFrame09Block0724.size-1]!.singletonWord < rawFrame09Block0725[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame09Block0725_checked

theorem rawFrame09Block0726_adjacent_checked : adjacentBlockCheck (getRawFrame 9) targetLengths[9]! (getNormalizedTarget 9) (familyProgram 9) rawFrame09Block0726=true := by decide +kernel
theorem rawFrame09Block0726_checked : blockCheck (getRawFrame 9) targetLengths[9]! (getNormalizedTarget 9) rawFrame09Block0726=true := adjacent_block_sound 9 (by decide) rawFrame09Block0726 rawFrame09Block0726_adjacent_checked
theorem rawFrame09Block0726_size_checked : (rawFrame09Block0726.size==256)=true := by decide +kernel
theorem rawFrame09Block0726_boundary_checked : decide (rawFrame09Block0725[rawFrame09Block0725.size-1]!.singletonWord < rawFrame09Block0726[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame09Block0726_checked

theorem rawFrame09Block0727_adjacent_checked : adjacentBlockCheck (getRawFrame 9) targetLengths[9]! (getNormalizedTarget 9) (familyProgram 9) rawFrame09Block0727=true := by decide +kernel
theorem rawFrame09Block0727_checked : blockCheck (getRawFrame 9) targetLengths[9]! (getNormalizedTarget 9) rawFrame09Block0727=true := adjacent_block_sound 9 (by decide) rawFrame09Block0727 rawFrame09Block0727_adjacent_checked
theorem rawFrame09Block0727_size_checked : (rawFrame09Block0727.size==256)=true := by decide +kernel
theorem rawFrame09Block0727_boundary_checked : decide (rawFrame09Block0726[rawFrame09Block0726.size-1]!.singletonWord < rawFrame09Block0727[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame09Block0727_checked

theorem rawFrame09Block0728_adjacent_checked : adjacentBlockCheck (getRawFrame 9) targetLengths[9]! (getNormalizedTarget 9) (familyProgram 9) rawFrame09Block0728=true := by decide +kernel
theorem rawFrame09Block0728_checked : blockCheck (getRawFrame 9) targetLengths[9]! (getNormalizedTarget 9) rawFrame09Block0728=true := adjacent_block_sound 9 (by decide) rawFrame09Block0728 rawFrame09Block0728_adjacent_checked
theorem rawFrame09Block0728_size_checked : (rawFrame09Block0728.size==256)=true := by decide +kernel
theorem rawFrame09Block0728_boundary_checked : decide (rawFrame09Block0727[rawFrame09Block0727.size-1]!.singletonWord < rawFrame09Block0728[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame09Block0728_checked

theorem rawFrame09Block0729_adjacent_checked : adjacentBlockCheck (getRawFrame 9) targetLengths[9]! (getNormalizedTarget 9) (familyProgram 9) rawFrame09Block0729=true := by decide +kernel
theorem rawFrame09Block0729_checked : blockCheck (getRawFrame 9) targetLengths[9]! (getNormalizedTarget 9) rawFrame09Block0729=true := adjacent_block_sound 9 (by decide) rawFrame09Block0729 rawFrame09Block0729_adjacent_checked
theorem rawFrame09Block0729_size_checked : (rawFrame09Block0729.size==256)=true := by decide +kernel
theorem rawFrame09Block0729_boundary_checked : decide (rawFrame09Block0728[rawFrame09Block0728.size-1]!.singletonWord < rawFrame09Block0729[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame09Block0729_checked

theorem rawFrame09Block0730_adjacent_checked : adjacentBlockCheck (getRawFrame 9) targetLengths[9]! (getNormalizedTarget 9) (familyProgram 9) rawFrame09Block0730=true := by decide +kernel
theorem rawFrame09Block0730_checked : blockCheck (getRawFrame 9) targetLengths[9]! (getNormalizedTarget 9) rawFrame09Block0730=true := adjacent_block_sound 9 (by decide) rawFrame09Block0730 rawFrame09Block0730_adjacent_checked
theorem rawFrame09Block0730_size_checked : (rawFrame09Block0730.size==256)=true := by decide +kernel
theorem rawFrame09Block0730_boundary_checked : decide (rawFrame09Block0729[rawFrame09Block0729.size-1]!.singletonWord < rawFrame09Block0730[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame09Block0730_checked

theorem rawFrame09Block0731_adjacent_checked : adjacentBlockCheck (getRawFrame 9) targetLengths[9]! (getNormalizedTarget 9) (familyProgram 9) rawFrame09Block0731=true := by decide +kernel
theorem rawFrame09Block0731_checked : blockCheck (getRawFrame 9) targetLengths[9]! (getNormalizedTarget 9) rawFrame09Block0731=true := adjacent_block_sound 9 (by decide) rawFrame09Block0731 rawFrame09Block0731_adjacent_checked
theorem rawFrame09Block0731_size_checked : (rawFrame09Block0731.size==256)=true := by decide +kernel
theorem rawFrame09Block0731_boundary_checked : decide (rawFrame09Block0730[rawFrame09Block0730.size-1]!.singletonWord < rawFrame09Block0731[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame09Block0731_checked

theorem rawFrame09Block0732_adjacent_checked : adjacentBlockCheck (getRawFrame 9) targetLengths[9]! (getNormalizedTarget 9) (familyProgram 9) rawFrame09Block0732=true := by decide +kernel
theorem rawFrame09Block0732_checked : blockCheck (getRawFrame 9) targetLengths[9]! (getNormalizedTarget 9) rawFrame09Block0732=true := adjacent_block_sound 9 (by decide) rawFrame09Block0732 rawFrame09Block0732_adjacent_checked
theorem rawFrame09Block0732_size_checked : (rawFrame09Block0732.size==256)=true := by decide +kernel
theorem rawFrame09Block0732_boundary_checked : decide (rawFrame09Block0731[rawFrame09Block0731.size-1]!.singletonWord < rawFrame09Block0732[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame09Block0732_checked

theorem rawFrame09Block0733_adjacent_checked : adjacentBlockCheck (getRawFrame 9) targetLengths[9]! (getNormalizedTarget 9) (familyProgram 9) rawFrame09Block0733=true := by decide +kernel
theorem rawFrame09Block0733_checked : blockCheck (getRawFrame 9) targetLengths[9]! (getNormalizedTarget 9) rawFrame09Block0733=true := adjacent_block_sound 9 (by decide) rawFrame09Block0733 rawFrame09Block0733_adjacent_checked
theorem rawFrame09Block0733_size_checked : (rawFrame09Block0733.size==256)=true := by decide +kernel
theorem rawFrame09Block0733_boundary_checked : decide (rawFrame09Block0732[rawFrame09Block0732.size-1]!.singletonWord < rawFrame09Block0733[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame09Block0733_checked

theorem rawFrame09Block0734_adjacent_checked : adjacentBlockCheck (getRawFrame 9) targetLengths[9]! (getNormalizedTarget 9) (familyProgram 9) rawFrame09Block0734=true := by decide +kernel
theorem rawFrame09Block0734_checked : blockCheck (getRawFrame 9) targetLengths[9]! (getNormalizedTarget 9) rawFrame09Block0734=true := adjacent_block_sound 9 (by decide) rawFrame09Block0734 rawFrame09Block0734_adjacent_checked
theorem rawFrame09Block0734_size_checked : (rawFrame09Block0734.size==256)=true := by decide +kernel
theorem rawFrame09Block0734_boundary_checked : decide (rawFrame09Block0733[rawFrame09Block0733.size-1]!.singletonWord < rawFrame09Block0734[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame09Block0734_checked

theorem rawFrame09Block0735_adjacent_checked : adjacentBlockCheck (getRawFrame 9) targetLengths[9]! (getNormalizedTarget 9) (familyProgram 9) rawFrame09Block0735=true := by decide +kernel
theorem rawFrame09Block0735_checked : blockCheck (getRawFrame 9) targetLengths[9]! (getNormalizedTarget 9) rawFrame09Block0735=true := adjacent_block_sound 9 (by decide) rawFrame09Block0735 rawFrame09Block0735_adjacent_checked
theorem rawFrame09Block0735_size_checked : (rawFrame09Block0735.size==256)=true := by decide +kernel
theorem rawFrame09Block0735_boundary_checked : decide (rawFrame09Block0734[rawFrame09Block0734.size-1]!.singletonWord < rawFrame09Block0735[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame09Block0735_checked

end TanukiP62.RawSyndromeCover.CertificateData
