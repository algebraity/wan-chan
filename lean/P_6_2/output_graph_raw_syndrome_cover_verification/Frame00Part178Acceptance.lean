import P_6_2.output_graph_raw_syndrome_cover_verification.Frame00Part178
import P_6_2.output_graph_raw_syndrome_cover_verification.Frames
import P_6_2.output_graph_raw_syndrome_cover_verification.NormalizedTargets
import P_6_2.output_graph_raw_syndrome_cover_verification.Checks
import P_6_2.output_graph_raw_syndrome_cover_verification.AdjacentListEvaluation
import P_6_2.output_graph_raw_syndrome_cover_verification.Frame00Part177
namespace TanukiP62.RawSyndromeCover.CertificateData
open CoordinateSwapEvaluation
set_option maxHeartbeats 0
set_option maxRecDepth 100000

theorem rawFrame00Block5696_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block5696=true := by decide +kernel
theorem rawFrame00Block5696_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block5696=true := adjacent_block_sound 0 (by decide) rawFrame00Block5696 rawFrame00Block5696_adjacent_checked
theorem rawFrame00Block5696_size_checked : (rawFrame00Block5696.size==256)=true := by decide +kernel
theorem rawFrame00Block5696_boundary_checked : decide (rawFrame00Block5695[rawFrame00Block5695.size-1]!.singletonWord < rawFrame00Block5696[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block5696_checked

theorem rawFrame00Block5697_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block5697=true := by decide +kernel
theorem rawFrame00Block5697_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block5697=true := adjacent_block_sound 0 (by decide) rawFrame00Block5697 rawFrame00Block5697_adjacent_checked
theorem rawFrame00Block5697_size_checked : (rawFrame00Block5697.size==256)=true := by decide +kernel
theorem rawFrame00Block5697_boundary_checked : decide (rawFrame00Block5696[rawFrame00Block5696.size-1]!.singletonWord < rawFrame00Block5697[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block5697_checked

theorem rawFrame00Block5698_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block5698=true := by decide +kernel
theorem rawFrame00Block5698_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block5698=true := adjacent_block_sound 0 (by decide) rawFrame00Block5698 rawFrame00Block5698_adjacent_checked
theorem rawFrame00Block5698_size_checked : (rawFrame00Block5698.size==256)=true := by decide +kernel
theorem rawFrame00Block5698_boundary_checked : decide (rawFrame00Block5697[rawFrame00Block5697.size-1]!.singletonWord < rawFrame00Block5698[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block5698_checked

theorem rawFrame00Block5699_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block5699=true := by decide +kernel
theorem rawFrame00Block5699_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block5699=true := adjacent_block_sound 0 (by decide) rawFrame00Block5699 rawFrame00Block5699_adjacent_checked
theorem rawFrame00Block5699_size_checked : (rawFrame00Block5699.size==256)=true := by decide +kernel
theorem rawFrame00Block5699_boundary_checked : decide (rawFrame00Block5698[rawFrame00Block5698.size-1]!.singletonWord < rawFrame00Block5699[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block5699_checked

theorem rawFrame00Block5700_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block5700=true := by decide +kernel
theorem rawFrame00Block5700_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block5700=true := adjacent_block_sound 0 (by decide) rawFrame00Block5700 rawFrame00Block5700_adjacent_checked
theorem rawFrame00Block5700_size_checked : (rawFrame00Block5700.size==256)=true := by decide +kernel
theorem rawFrame00Block5700_boundary_checked : decide (rawFrame00Block5699[rawFrame00Block5699.size-1]!.singletonWord < rawFrame00Block5700[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block5700_checked

theorem rawFrame00Block5701_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block5701=true := by decide +kernel
theorem rawFrame00Block5701_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block5701=true := adjacent_block_sound 0 (by decide) rawFrame00Block5701 rawFrame00Block5701_adjacent_checked
theorem rawFrame00Block5701_size_checked : (rawFrame00Block5701.size==256)=true := by decide +kernel
theorem rawFrame00Block5701_boundary_checked : decide (rawFrame00Block5700[rawFrame00Block5700.size-1]!.singletonWord < rawFrame00Block5701[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block5701_checked

theorem rawFrame00Block5702_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block5702=true := by decide +kernel
theorem rawFrame00Block5702_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block5702=true := adjacent_block_sound 0 (by decide) rawFrame00Block5702 rawFrame00Block5702_adjacent_checked
theorem rawFrame00Block5702_size_checked : (rawFrame00Block5702.size==256)=true := by decide +kernel
theorem rawFrame00Block5702_boundary_checked : decide (rawFrame00Block5701[rawFrame00Block5701.size-1]!.singletonWord < rawFrame00Block5702[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block5702_checked

theorem rawFrame00Block5703_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block5703=true := by decide +kernel
theorem rawFrame00Block5703_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block5703=true := adjacent_block_sound 0 (by decide) rawFrame00Block5703 rawFrame00Block5703_adjacent_checked
theorem rawFrame00Block5703_size_checked : (rawFrame00Block5703.size==256)=true := by decide +kernel
theorem rawFrame00Block5703_boundary_checked : decide (rawFrame00Block5702[rawFrame00Block5702.size-1]!.singletonWord < rawFrame00Block5703[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block5703_checked

theorem rawFrame00Block5704_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block5704=true := by decide +kernel
theorem rawFrame00Block5704_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block5704=true := adjacent_block_sound 0 (by decide) rawFrame00Block5704 rawFrame00Block5704_adjacent_checked
theorem rawFrame00Block5704_size_checked : (rawFrame00Block5704.size==256)=true := by decide +kernel
theorem rawFrame00Block5704_boundary_checked : decide (rawFrame00Block5703[rawFrame00Block5703.size-1]!.singletonWord < rawFrame00Block5704[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block5704_checked

theorem rawFrame00Block5705_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block5705=true := by decide +kernel
theorem rawFrame00Block5705_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block5705=true := adjacent_block_sound 0 (by decide) rawFrame00Block5705 rawFrame00Block5705_adjacent_checked
theorem rawFrame00Block5705_size_checked : (rawFrame00Block5705.size==256)=true := by decide +kernel
theorem rawFrame00Block5705_boundary_checked : decide (rawFrame00Block5704[rawFrame00Block5704.size-1]!.singletonWord < rawFrame00Block5705[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block5705_checked

theorem rawFrame00Block5706_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block5706=true := by decide +kernel
theorem rawFrame00Block5706_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block5706=true := adjacent_block_sound 0 (by decide) rawFrame00Block5706 rawFrame00Block5706_adjacent_checked
theorem rawFrame00Block5706_size_checked : (rawFrame00Block5706.size==256)=true := by decide +kernel
theorem rawFrame00Block5706_boundary_checked : decide (rawFrame00Block5705[rawFrame00Block5705.size-1]!.singletonWord < rawFrame00Block5706[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block5706_checked

theorem rawFrame00Block5707_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block5707=true := by decide +kernel
theorem rawFrame00Block5707_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block5707=true := adjacent_block_sound 0 (by decide) rawFrame00Block5707 rawFrame00Block5707_adjacent_checked
theorem rawFrame00Block5707_size_checked : (rawFrame00Block5707.size==256)=true := by decide +kernel
theorem rawFrame00Block5707_boundary_checked : decide (rawFrame00Block5706[rawFrame00Block5706.size-1]!.singletonWord < rawFrame00Block5707[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block5707_checked

theorem rawFrame00Block5708_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block5708=true := by decide +kernel
theorem rawFrame00Block5708_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block5708=true := adjacent_block_sound 0 (by decide) rawFrame00Block5708 rawFrame00Block5708_adjacent_checked
theorem rawFrame00Block5708_size_checked : (rawFrame00Block5708.size==256)=true := by decide +kernel
theorem rawFrame00Block5708_boundary_checked : decide (rawFrame00Block5707[rawFrame00Block5707.size-1]!.singletonWord < rawFrame00Block5708[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block5708_checked

theorem rawFrame00Block5709_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block5709=true := by decide +kernel
theorem rawFrame00Block5709_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block5709=true := adjacent_block_sound 0 (by decide) rawFrame00Block5709 rawFrame00Block5709_adjacent_checked
theorem rawFrame00Block5709_size_checked : (rawFrame00Block5709.size==256)=true := by decide +kernel
theorem rawFrame00Block5709_boundary_checked : decide (rawFrame00Block5708[rawFrame00Block5708.size-1]!.singletonWord < rawFrame00Block5709[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block5709_checked

theorem rawFrame00Block5710_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block5710=true := by decide +kernel
theorem rawFrame00Block5710_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block5710=true := adjacent_block_sound 0 (by decide) rawFrame00Block5710 rawFrame00Block5710_adjacent_checked
theorem rawFrame00Block5710_size_checked : (rawFrame00Block5710.size==256)=true := by decide +kernel
theorem rawFrame00Block5710_boundary_checked : decide (rawFrame00Block5709[rawFrame00Block5709.size-1]!.singletonWord < rawFrame00Block5710[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block5710_checked

theorem rawFrame00Block5711_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block5711=true := by decide +kernel
theorem rawFrame00Block5711_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block5711=true := adjacent_block_sound 0 (by decide) rawFrame00Block5711 rawFrame00Block5711_adjacent_checked
theorem rawFrame00Block5711_size_checked : (rawFrame00Block5711.size==256)=true := by decide +kernel
theorem rawFrame00Block5711_boundary_checked : decide (rawFrame00Block5710[rawFrame00Block5710.size-1]!.singletonWord < rawFrame00Block5711[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block5711_checked

theorem rawFrame00Block5712_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block5712=true := by decide +kernel
theorem rawFrame00Block5712_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block5712=true := adjacent_block_sound 0 (by decide) rawFrame00Block5712 rawFrame00Block5712_adjacent_checked
theorem rawFrame00Block5712_size_checked : (rawFrame00Block5712.size==256)=true := by decide +kernel
theorem rawFrame00Block5712_boundary_checked : decide (rawFrame00Block5711[rawFrame00Block5711.size-1]!.singletonWord < rawFrame00Block5712[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block5712_checked

theorem rawFrame00Block5713_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block5713=true := by decide +kernel
theorem rawFrame00Block5713_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block5713=true := adjacent_block_sound 0 (by decide) rawFrame00Block5713 rawFrame00Block5713_adjacent_checked
theorem rawFrame00Block5713_size_checked : (rawFrame00Block5713.size==256)=true := by decide +kernel
theorem rawFrame00Block5713_boundary_checked : decide (rawFrame00Block5712[rawFrame00Block5712.size-1]!.singletonWord < rawFrame00Block5713[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block5713_checked

theorem rawFrame00Block5714_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block5714=true := by decide +kernel
theorem rawFrame00Block5714_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block5714=true := adjacent_block_sound 0 (by decide) rawFrame00Block5714 rawFrame00Block5714_adjacent_checked
theorem rawFrame00Block5714_size_checked : (rawFrame00Block5714.size==256)=true := by decide +kernel
theorem rawFrame00Block5714_boundary_checked : decide (rawFrame00Block5713[rawFrame00Block5713.size-1]!.singletonWord < rawFrame00Block5714[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block5714_checked

theorem rawFrame00Block5715_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block5715=true := by decide +kernel
theorem rawFrame00Block5715_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block5715=true := adjacent_block_sound 0 (by decide) rawFrame00Block5715 rawFrame00Block5715_adjacent_checked
theorem rawFrame00Block5715_size_checked : (rawFrame00Block5715.size==256)=true := by decide +kernel
theorem rawFrame00Block5715_boundary_checked : decide (rawFrame00Block5714[rawFrame00Block5714.size-1]!.singletonWord < rawFrame00Block5715[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block5715_checked

theorem rawFrame00Block5716_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block5716=true := by decide +kernel
theorem rawFrame00Block5716_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block5716=true := adjacent_block_sound 0 (by decide) rawFrame00Block5716 rawFrame00Block5716_adjacent_checked
theorem rawFrame00Block5716_size_checked : (rawFrame00Block5716.size==256)=true := by decide +kernel
theorem rawFrame00Block5716_boundary_checked : decide (rawFrame00Block5715[rawFrame00Block5715.size-1]!.singletonWord < rawFrame00Block5716[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block5716_checked

theorem rawFrame00Block5717_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block5717=true := by decide +kernel
theorem rawFrame00Block5717_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block5717=true := adjacent_block_sound 0 (by decide) rawFrame00Block5717 rawFrame00Block5717_adjacent_checked
theorem rawFrame00Block5717_size_checked : (rawFrame00Block5717.size==256)=true := by decide +kernel
theorem rawFrame00Block5717_boundary_checked : decide (rawFrame00Block5716[rawFrame00Block5716.size-1]!.singletonWord < rawFrame00Block5717[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block5717_checked

theorem rawFrame00Block5718_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block5718=true := by decide +kernel
theorem rawFrame00Block5718_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block5718=true := adjacent_block_sound 0 (by decide) rawFrame00Block5718 rawFrame00Block5718_adjacent_checked
theorem rawFrame00Block5718_size_checked : (rawFrame00Block5718.size==256)=true := by decide +kernel
theorem rawFrame00Block5718_boundary_checked : decide (rawFrame00Block5717[rawFrame00Block5717.size-1]!.singletonWord < rawFrame00Block5718[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block5718_checked

theorem rawFrame00Block5719_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block5719=true := by decide +kernel
theorem rawFrame00Block5719_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block5719=true := adjacent_block_sound 0 (by decide) rawFrame00Block5719 rawFrame00Block5719_adjacent_checked
theorem rawFrame00Block5719_size_checked : (rawFrame00Block5719.size==256)=true := by decide +kernel
theorem rawFrame00Block5719_boundary_checked : decide (rawFrame00Block5718[rawFrame00Block5718.size-1]!.singletonWord < rawFrame00Block5719[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block5719_checked

theorem rawFrame00Block5720_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block5720=true := by decide +kernel
theorem rawFrame00Block5720_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block5720=true := adjacent_block_sound 0 (by decide) rawFrame00Block5720 rawFrame00Block5720_adjacent_checked
theorem rawFrame00Block5720_size_checked : (rawFrame00Block5720.size==256)=true := by decide +kernel
theorem rawFrame00Block5720_boundary_checked : decide (rawFrame00Block5719[rawFrame00Block5719.size-1]!.singletonWord < rawFrame00Block5720[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block5720_checked

theorem rawFrame00Block5721_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block5721=true := by decide +kernel
theorem rawFrame00Block5721_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block5721=true := adjacent_block_sound 0 (by decide) rawFrame00Block5721 rawFrame00Block5721_adjacent_checked
theorem rawFrame00Block5721_size_checked : (rawFrame00Block5721.size==256)=true := by decide +kernel
theorem rawFrame00Block5721_boundary_checked : decide (rawFrame00Block5720[rawFrame00Block5720.size-1]!.singletonWord < rawFrame00Block5721[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block5721_checked

theorem rawFrame00Block5722_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block5722=true := by decide +kernel
theorem rawFrame00Block5722_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block5722=true := adjacent_block_sound 0 (by decide) rawFrame00Block5722 rawFrame00Block5722_adjacent_checked
theorem rawFrame00Block5722_size_checked : (rawFrame00Block5722.size==256)=true := by decide +kernel
theorem rawFrame00Block5722_boundary_checked : decide (rawFrame00Block5721[rawFrame00Block5721.size-1]!.singletonWord < rawFrame00Block5722[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block5722_checked

theorem rawFrame00Block5723_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block5723=true := by decide +kernel
theorem rawFrame00Block5723_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block5723=true := adjacent_block_sound 0 (by decide) rawFrame00Block5723 rawFrame00Block5723_adjacent_checked
theorem rawFrame00Block5723_size_checked : (rawFrame00Block5723.size==256)=true := by decide +kernel
theorem rawFrame00Block5723_boundary_checked : decide (rawFrame00Block5722[rawFrame00Block5722.size-1]!.singletonWord < rawFrame00Block5723[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block5723_checked

theorem rawFrame00Block5724_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block5724=true := by decide +kernel
theorem rawFrame00Block5724_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block5724=true := adjacent_block_sound 0 (by decide) rawFrame00Block5724 rawFrame00Block5724_adjacent_checked
theorem rawFrame00Block5724_size_checked : (rawFrame00Block5724.size==256)=true := by decide +kernel
theorem rawFrame00Block5724_boundary_checked : decide (rawFrame00Block5723[rawFrame00Block5723.size-1]!.singletonWord < rawFrame00Block5724[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block5724_checked

theorem rawFrame00Block5725_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block5725=true := by decide +kernel
theorem rawFrame00Block5725_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block5725=true := adjacent_block_sound 0 (by decide) rawFrame00Block5725 rawFrame00Block5725_adjacent_checked
theorem rawFrame00Block5725_size_checked : (rawFrame00Block5725.size==256)=true := by decide +kernel
theorem rawFrame00Block5725_boundary_checked : decide (rawFrame00Block5724[rawFrame00Block5724.size-1]!.singletonWord < rawFrame00Block5725[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block5725_checked

theorem rawFrame00Block5726_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block5726=true := by decide +kernel
theorem rawFrame00Block5726_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block5726=true := adjacent_block_sound 0 (by decide) rawFrame00Block5726 rawFrame00Block5726_adjacent_checked
theorem rawFrame00Block5726_size_checked : (rawFrame00Block5726.size==256)=true := by decide +kernel
theorem rawFrame00Block5726_boundary_checked : decide (rawFrame00Block5725[rawFrame00Block5725.size-1]!.singletonWord < rawFrame00Block5726[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block5726_checked

theorem rawFrame00Block5727_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block5727=true := by decide +kernel
theorem rawFrame00Block5727_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block5727=true := adjacent_block_sound 0 (by decide) rawFrame00Block5727 rawFrame00Block5727_adjacent_checked
theorem rawFrame00Block5727_size_checked : (rawFrame00Block5727.size==256)=true := by decide +kernel
theorem rawFrame00Block5727_boundary_checked : decide (rawFrame00Block5726[rawFrame00Block5726.size-1]!.singletonWord < rawFrame00Block5727[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block5727_checked

end TanukiP62.RawSyndromeCover.CertificateData
