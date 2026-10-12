import P_6_2.output_graph_raw_syndrome_cover_verification.Frame00Part147
import P_6_2.output_graph_raw_syndrome_cover_verification.Frames
import P_6_2.output_graph_raw_syndrome_cover_verification.NormalizedTargets
import P_6_2.output_graph_raw_syndrome_cover_verification.Checks
import P_6_2.output_graph_raw_syndrome_cover_verification.AdjacentListEvaluation
import P_6_2.output_graph_raw_syndrome_cover_verification.Frame00Part146
namespace TanukiP62.RawSyndromeCover.CertificateData
open CoordinateSwapEvaluation
set_option maxHeartbeats 0
set_option maxRecDepth 100000

theorem rawFrame00Block4704_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block4704=true := by decide +kernel
theorem rawFrame00Block4704_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block4704=true := adjacent_block_sound 0 (by decide) rawFrame00Block4704 rawFrame00Block4704_adjacent_checked
theorem rawFrame00Block4704_size_checked : (rawFrame00Block4704.size==256)=true := by decide +kernel
theorem rawFrame00Block4704_boundary_checked : decide (rawFrame00Block4703[rawFrame00Block4703.size-1]!.singletonWord < rawFrame00Block4704[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block4704_checked

theorem rawFrame00Block4705_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block4705=true := by decide +kernel
theorem rawFrame00Block4705_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block4705=true := adjacent_block_sound 0 (by decide) rawFrame00Block4705 rawFrame00Block4705_adjacent_checked
theorem rawFrame00Block4705_size_checked : (rawFrame00Block4705.size==256)=true := by decide +kernel
theorem rawFrame00Block4705_boundary_checked : decide (rawFrame00Block4704[rawFrame00Block4704.size-1]!.singletonWord < rawFrame00Block4705[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block4705_checked

theorem rawFrame00Block4706_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block4706=true := by decide +kernel
theorem rawFrame00Block4706_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block4706=true := adjacent_block_sound 0 (by decide) rawFrame00Block4706 rawFrame00Block4706_adjacent_checked
theorem rawFrame00Block4706_size_checked : (rawFrame00Block4706.size==256)=true := by decide +kernel
theorem rawFrame00Block4706_boundary_checked : decide (rawFrame00Block4705[rawFrame00Block4705.size-1]!.singletonWord < rawFrame00Block4706[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block4706_checked

theorem rawFrame00Block4707_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block4707=true := by decide +kernel
theorem rawFrame00Block4707_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block4707=true := adjacent_block_sound 0 (by decide) rawFrame00Block4707 rawFrame00Block4707_adjacent_checked
theorem rawFrame00Block4707_size_checked : (rawFrame00Block4707.size==256)=true := by decide +kernel
theorem rawFrame00Block4707_boundary_checked : decide (rawFrame00Block4706[rawFrame00Block4706.size-1]!.singletonWord < rawFrame00Block4707[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block4707_checked

theorem rawFrame00Block4708_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block4708=true := by decide +kernel
theorem rawFrame00Block4708_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block4708=true := adjacent_block_sound 0 (by decide) rawFrame00Block4708 rawFrame00Block4708_adjacent_checked
theorem rawFrame00Block4708_size_checked : (rawFrame00Block4708.size==256)=true := by decide +kernel
theorem rawFrame00Block4708_boundary_checked : decide (rawFrame00Block4707[rawFrame00Block4707.size-1]!.singletonWord < rawFrame00Block4708[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block4708_checked

theorem rawFrame00Block4709_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block4709=true := by decide +kernel
theorem rawFrame00Block4709_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block4709=true := adjacent_block_sound 0 (by decide) rawFrame00Block4709 rawFrame00Block4709_adjacent_checked
theorem rawFrame00Block4709_size_checked : (rawFrame00Block4709.size==256)=true := by decide +kernel
theorem rawFrame00Block4709_boundary_checked : decide (rawFrame00Block4708[rawFrame00Block4708.size-1]!.singletonWord < rawFrame00Block4709[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block4709_checked

theorem rawFrame00Block4710_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block4710=true := by decide +kernel
theorem rawFrame00Block4710_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block4710=true := adjacent_block_sound 0 (by decide) rawFrame00Block4710 rawFrame00Block4710_adjacent_checked
theorem rawFrame00Block4710_size_checked : (rawFrame00Block4710.size==256)=true := by decide +kernel
theorem rawFrame00Block4710_boundary_checked : decide (rawFrame00Block4709[rawFrame00Block4709.size-1]!.singletonWord < rawFrame00Block4710[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block4710_checked

theorem rawFrame00Block4711_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block4711=true := by decide +kernel
theorem rawFrame00Block4711_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block4711=true := adjacent_block_sound 0 (by decide) rawFrame00Block4711 rawFrame00Block4711_adjacent_checked
theorem rawFrame00Block4711_size_checked : (rawFrame00Block4711.size==256)=true := by decide +kernel
theorem rawFrame00Block4711_boundary_checked : decide (rawFrame00Block4710[rawFrame00Block4710.size-1]!.singletonWord < rawFrame00Block4711[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block4711_checked

theorem rawFrame00Block4712_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block4712=true := by decide +kernel
theorem rawFrame00Block4712_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block4712=true := adjacent_block_sound 0 (by decide) rawFrame00Block4712 rawFrame00Block4712_adjacent_checked
theorem rawFrame00Block4712_size_checked : (rawFrame00Block4712.size==256)=true := by decide +kernel
theorem rawFrame00Block4712_boundary_checked : decide (rawFrame00Block4711[rawFrame00Block4711.size-1]!.singletonWord < rawFrame00Block4712[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block4712_checked

theorem rawFrame00Block4713_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block4713=true := by decide +kernel
theorem rawFrame00Block4713_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block4713=true := adjacent_block_sound 0 (by decide) rawFrame00Block4713 rawFrame00Block4713_adjacent_checked
theorem rawFrame00Block4713_size_checked : (rawFrame00Block4713.size==256)=true := by decide +kernel
theorem rawFrame00Block4713_boundary_checked : decide (rawFrame00Block4712[rawFrame00Block4712.size-1]!.singletonWord < rawFrame00Block4713[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block4713_checked

theorem rawFrame00Block4714_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block4714=true := by decide +kernel
theorem rawFrame00Block4714_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block4714=true := adjacent_block_sound 0 (by decide) rawFrame00Block4714 rawFrame00Block4714_adjacent_checked
theorem rawFrame00Block4714_size_checked : (rawFrame00Block4714.size==256)=true := by decide +kernel
theorem rawFrame00Block4714_boundary_checked : decide (rawFrame00Block4713[rawFrame00Block4713.size-1]!.singletonWord < rawFrame00Block4714[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block4714_checked

theorem rawFrame00Block4715_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block4715=true := by decide +kernel
theorem rawFrame00Block4715_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block4715=true := adjacent_block_sound 0 (by decide) rawFrame00Block4715 rawFrame00Block4715_adjacent_checked
theorem rawFrame00Block4715_size_checked : (rawFrame00Block4715.size==256)=true := by decide +kernel
theorem rawFrame00Block4715_boundary_checked : decide (rawFrame00Block4714[rawFrame00Block4714.size-1]!.singletonWord < rawFrame00Block4715[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block4715_checked

theorem rawFrame00Block4716_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block4716=true := by decide +kernel
theorem rawFrame00Block4716_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block4716=true := adjacent_block_sound 0 (by decide) rawFrame00Block4716 rawFrame00Block4716_adjacent_checked
theorem rawFrame00Block4716_size_checked : (rawFrame00Block4716.size==256)=true := by decide +kernel
theorem rawFrame00Block4716_boundary_checked : decide (rawFrame00Block4715[rawFrame00Block4715.size-1]!.singletonWord < rawFrame00Block4716[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block4716_checked

theorem rawFrame00Block4717_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block4717=true := by decide +kernel
theorem rawFrame00Block4717_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block4717=true := adjacent_block_sound 0 (by decide) rawFrame00Block4717 rawFrame00Block4717_adjacent_checked
theorem rawFrame00Block4717_size_checked : (rawFrame00Block4717.size==256)=true := by decide +kernel
theorem rawFrame00Block4717_boundary_checked : decide (rawFrame00Block4716[rawFrame00Block4716.size-1]!.singletonWord < rawFrame00Block4717[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block4717_checked

theorem rawFrame00Block4718_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block4718=true := by decide +kernel
theorem rawFrame00Block4718_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block4718=true := adjacent_block_sound 0 (by decide) rawFrame00Block4718 rawFrame00Block4718_adjacent_checked
theorem rawFrame00Block4718_size_checked : (rawFrame00Block4718.size==256)=true := by decide +kernel
theorem rawFrame00Block4718_boundary_checked : decide (rawFrame00Block4717[rawFrame00Block4717.size-1]!.singletonWord < rawFrame00Block4718[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block4718_checked

theorem rawFrame00Block4719_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block4719=true := by decide +kernel
theorem rawFrame00Block4719_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block4719=true := adjacent_block_sound 0 (by decide) rawFrame00Block4719 rawFrame00Block4719_adjacent_checked
theorem rawFrame00Block4719_size_checked : (rawFrame00Block4719.size==256)=true := by decide +kernel
theorem rawFrame00Block4719_boundary_checked : decide (rawFrame00Block4718[rawFrame00Block4718.size-1]!.singletonWord < rawFrame00Block4719[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block4719_checked

theorem rawFrame00Block4720_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block4720=true := by decide +kernel
theorem rawFrame00Block4720_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block4720=true := adjacent_block_sound 0 (by decide) rawFrame00Block4720 rawFrame00Block4720_adjacent_checked
theorem rawFrame00Block4720_size_checked : (rawFrame00Block4720.size==256)=true := by decide +kernel
theorem rawFrame00Block4720_boundary_checked : decide (rawFrame00Block4719[rawFrame00Block4719.size-1]!.singletonWord < rawFrame00Block4720[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block4720_checked

theorem rawFrame00Block4721_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block4721=true := by decide +kernel
theorem rawFrame00Block4721_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block4721=true := adjacent_block_sound 0 (by decide) rawFrame00Block4721 rawFrame00Block4721_adjacent_checked
theorem rawFrame00Block4721_size_checked : (rawFrame00Block4721.size==256)=true := by decide +kernel
theorem rawFrame00Block4721_boundary_checked : decide (rawFrame00Block4720[rawFrame00Block4720.size-1]!.singletonWord < rawFrame00Block4721[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block4721_checked

theorem rawFrame00Block4722_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block4722=true := by decide +kernel
theorem rawFrame00Block4722_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block4722=true := adjacent_block_sound 0 (by decide) rawFrame00Block4722 rawFrame00Block4722_adjacent_checked
theorem rawFrame00Block4722_size_checked : (rawFrame00Block4722.size==256)=true := by decide +kernel
theorem rawFrame00Block4722_boundary_checked : decide (rawFrame00Block4721[rawFrame00Block4721.size-1]!.singletonWord < rawFrame00Block4722[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block4722_checked

theorem rawFrame00Block4723_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block4723=true := by decide +kernel
theorem rawFrame00Block4723_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block4723=true := adjacent_block_sound 0 (by decide) rawFrame00Block4723 rawFrame00Block4723_adjacent_checked
theorem rawFrame00Block4723_size_checked : (rawFrame00Block4723.size==256)=true := by decide +kernel
theorem rawFrame00Block4723_boundary_checked : decide (rawFrame00Block4722[rawFrame00Block4722.size-1]!.singletonWord < rawFrame00Block4723[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block4723_checked

theorem rawFrame00Block4724_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block4724=true := by decide +kernel
theorem rawFrame00Block4724_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block4724=true := adjacent_block_sound 0 (by decide) rawFrame00Block4724 rawFrame00Block4724_adjacent_checked
theorem rawFrame00Block4724_size_checked : (rawFrame00Block4724.size==256)=true := by decide +kernel
theorem rawFrame00Block4724_boundary_checked : decide (rawFrame00Block4723[rawFrame00Block4723.size-1]!.singletonWord < rawFrame00Block4724[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block4724_checked

theorem rawFrame00Block4725_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block4725=true := by decide +kernel
theorem rawFrame00Block4725_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block4725=true := adjacent_block_sound 0 (by decide) rawFrame00Block4725 rawFrame00Block4725_adjacent_checked
theorem rawFrame00Block4725_size_checked : (rawFrame00Block4725.size==256)=true := by decide +kernel
theorem rawFrame00Block4725_boundary_checked : decide (rawFrame00Block4724[rawFrame00Block4724.size-1]!.singletonWord < rawFrame00Block4725[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block4725_checked

theorem rawFrame00Block4726_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block4726=true := by decide +kernel
theorem rawFrame00Block4726_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block4726=true := adjacent_block_sound 0 (by decide) rawFrame00Block4726 rawFrame00Block4726_adjacent_checked
theorem rawFrame00Block4726_size_checked : (rawFrame00Block4726.size==256)=true := by decide +kernel
theorem rawFrame00Block4726_boundary_checked : decide (rawFrame00Block4725[rawFrame00Block4725.size-1]!.singletonWord < rawFrame00Block4726[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block4726_checked

theorem rawFrame00Block4727_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block4727=true := by decide +kernel
theorem rawFrame00Block4727_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block4727=true := adjacent_block_sound 0 (by decide) rawFrame00Block4727 rawFrame00Block4727_adjacent_checked
theorem rawFrame00Block4727_size_checked : (rawFrame00Block4727.size==256)=true := by decide +kernel
theorem rawFrame00Block4727_boundary_checked : decide (rawFrame00Block4726[rawFrame00Block4726.size-1]!.singletonWord < rawFrame00Block4727[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block4727_checked

theorem rawFrame00Block4728_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block4728=true := by decide +kernel
theorem rawFrame00Block4728_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block4728=true := adjacent_block_sound 0 (by decide) rawFrame00Block4728 rawFrame00Block4728_adjacent_checked
theorem rawFrame00Block4728_size_checked : (rawFrame00Block4728.size==256)=true := by decide +kernel
theorem rawFrame00Block4728_boundary_checked : decide (rawFrame00Block4727[rawFrame00Block4727.size-1]!.singletonWord < rawFrame00Block4728[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block4728_checked

theorem rawFrame00Block4729_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block4729=true := by decide +kernel
theorem rawFrame00Block4729_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block4729=true := adjacent_block_sound 0 (by decide) rawFrame00Block4729 rawFrame00Block4729_adjacent_checked
theorem rawFrame00Block4729_size_checked : (rawFrame00Block4729.size==256)=true := by decide +kernel
theorem rawFrame00Block4729_boundary_checked : decide (rawFrame00Block4728[rawFrame00Block4728.size-1]!.singletonWord < rawFrame00Block4729[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block4729_checked

theorem rawFrame00Block4730_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block4730=true := by decide +kernel
theorem rawFrame00Block4730_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block4730=true := adjacent_block_sound 0 (by decide) rawFrame00Block4730 rawFrame00Block4730_adjacent_checked
theorem rawFrame00Block4730_size_checked : (rawFrame00Block4730.size==256)=true := by decide +kernel
theorem rawFrame00Block4730_boundary_checked : decide (rawFrame00Block4729[rawFrame00Block4729.size-1]!.singletonWord < rawFrame00Block4730[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block4730_checked

theorem rawFrame00Block4731_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block4731=true := by decide +kernel
theorem rawFrame00Block4731_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block4731=true := adjacent_block_sound 0 (by decide) rawFrame00Block4731 rawFrame00Block4731_adjacent_checked
theorem rawFrame00Block4731_size_checked : (rawFrame00Block4731.size==256)=true := by decide +kernel
theorem rawFrame00Block4731_boundary_checked : decide (rawFrame00Block4730[rawFrame00Block4730.size-1]!.singletonWord < rawFrame00Block4731[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block4731_checked

theorem rawFrame00Block4732_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block4732=true := by decide +kernel
theorem rawFrame00Block4732_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block4732=true := adjacent_block_sound 0 (by decide) rawFrame00Block4732 rawFrame00Block4732_adjacent_checked
theorem rawFrame00Block4732_size_checked : (rawFrame00Block4732.size==256)=true := by decide +kernel
theorem rawFrame00Block4732_boundary_checked : decide (rawFrame00Block4731[rawFrame00Block4731.size-1]!.singletonWord < rawFrame00Block4732[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block4732_checked

theorem rawFrame00Block4733_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block4733=true := by decide +kernel
theorem rawFrame00Block4733_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block4733=true := adjacent_block_sound 0 (by decide) rawFrame00Block4733 rawFrame00Block4733_adjacent_checked
theorem rawFrame00Block4733_size_checked : (rawFrame00Block4733.size==256)=true := by decide +kernel
theorem rawFrame00Block4733_boundary_checked : decide (rawFrame00Block4732[rawFrame00Block4732.size-1]!.singletonWord < rawFrame00Block4733[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block4733_checked

theorem rawFrame00Block4734_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block4734=true := by decide +kernel
theorem rawFrame00Block4734_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block4734=true := adjacent_block_sound 0 (by decide) rawFrame00Block4734 rawFrame00Block4734_adjacent_checked
theorem rawFrame00Block4734_size_checked : (rawFrame00Block4734.size==256)=true := by decide +kernel
theorem rawFrame00Block4734_boundary_checked : decide (rawFrame00Block4733[rawFrame00Block4733.size-1]!.singletonWord < rawFrame00Block4734[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block4734_checked

theorem rawFrame00Block4735_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block4735=true := by decide +kernel
theorem rawFrame00Block4735_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block4735=true := adjacent_block_sound 0 (by decide) rawFrame00Block4735 rawFrame00Block4735_adjacent_checked
theorem rawFrame00Block4735_size_checked : (rawFrame00Block4735.size==256)=true := by decide +kernel
theorem rawFrame00Block4735_boundary_checked : decide (rawFrame00Block4734[rawFrame00Block4734.size-1]!.singletonWord < rawFrame00Block4735[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block4735_checked

end TanukiP62.RawSyndromeCover.CertificateData
