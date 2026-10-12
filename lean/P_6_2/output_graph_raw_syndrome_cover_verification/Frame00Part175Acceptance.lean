import P_6_2.output_graph_raw_syndrome_cover_verification.Frame00Part175
import P_6_2.output_graph_raw_syndrome_cover_verification.Frames
import P_6_2.output_graph_raw_syndrome_cover_verification.NormalizedTargets
import P_6_2.output_graph_raw_syndrome_cover_verification.Checks
import P_6_2.output_graph_raw_syndrome_cover_verification.AdjacentListEvaluation
import P_6_2.output_graph_raw_syndrome_cover_verification.Frame00Part174
namespace TanukiP62.RawSyndromeCover.CertificateData
open CoordinateSwapEvaluation
set_option maxHeartbeats 0
set_option maxRecDepth 100000

theorem rawFrame00Block5600_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block5600=true := by decide +kernel
theorem rawFrame00Block5600_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block5600=true := adjacent_block_sound 0 (by decide) rawFrame00Block5600 rawFrame00Block5600_adjacent_checked
theorem rawFrame00Block5600_size_checked : (rawFrame00Block5600.size==256)=true := by decide +kernel
theorem rawFrame00Block5600_boundary_checked : decide (rawFrame00Block5599[rawFrame00Block5599.size-1]!.singletonWord < rawFrame00Block5600[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block5600_checked

theorem rawFrame00Block5601_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block5601=true := by decide +kernel
theorem rawFrame00Block5601_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block5601=true := adjacent_block_sound 0 (by decide) rawFrame00Block5601 rawFrame00Block5601_adjacent_checked
theorem rawFrame00Block5601_size_checked : (rawFrame00Block5601.size==256)=true := by decide +kernel
theorem rawFrame00Block5601_boundary_checked : decide (rawFrame00Block5600[rawFrame00Block5600.size-1]!.singletonWord < rawFrame00Block5601[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block5601_checked

theorem rawFrame00Block5602_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block5602=true := by decide +kernel
theorem rawFrame00Block5602_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block5602=true := adjacent_block_sound 0 (by decide) rawFrame00Block5602 rawFrame00Block5602_adjacent_checked
theorem rawFrame00Block5602_size_checked : (rawFrame00Block5602.size==256)=true := by decide +kernel
theorem rawFrame00Block5602_boundary_checked : decide (rawFrame00Block5601[rawFrame00Block5601.size-1]!.singletonWord < rawFrame00Block5602[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block5602_checked

theorem rawFrame00Block5603_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block5603=true := by decide +kernel
theorem rawFrame00Block5603_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block5603=true := adjacent_block_sound 0 (by decide) rawFrame00Block5603 rawFrame00Block5603_adjacent_checked
theorem rawFrame00Block5603_size_checked : (rawFrame00Block5603.size==256)=true := by decide +kernel
theorem rawFrame00Block5603_boundary_checked : decide (rawFrame00Block5602[rawFrame00Block5602.size-1]!.singletonWord < rawFrame00Block5603[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block5603_checked

theorem rawFrame00Block5604_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block5604=true := by decide +kernel
theorem rawFrame00Block5604_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block5604=true := adjacent_block_sound 0 (by decide) rawFrame00Block5604 rawFrame00Block5604_adjacent_checked
theorem rawFrame00Block5604_size_checked : (rawFrame00Block5604.size==256)=true := by decide +kernel
theorem rawFrame00Block5604_boundary_checked : decide (rawFrame00Block5603[rawFrame00Block5603.size-1]!.singletonWord < rawFrame00Block5604[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block5604_checked

theorem rawFrame00Block5605_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block5605=true := by decide +kernel
theorem rawFrame00Block5605_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block5605=true := adjacent_block_sound 0 (by decide) rawFrame00Block5605 rawFrame00Block5605_adjacent_checked
theorem rawFrame00Block5605_size_checked : (rawFrame00Block5605.size==256)=true := by decide +kernel
theorem rawFrame00Block5605_boundary_checked : decide (rawFrame00Block5604[rawFrame00Block5604.size-1]!.singletonWord < rawFrame00Block5605[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block5605_checked

theorem rawFrame00Block5606_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block5606=true := by decide +kernel
theorem rawFrame00Block5606_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block5606=true := adjacent_block_sound 0 (by decide) rawFrame00Block5606 rawFrame00Block5606_adjacent_checked
theorem rawFrame00Block5606_size_checked : (rawFrame00Block5606.size==256)=true := by decide +kernel
theorem rawFrame00Block5606_boundary_checked : decide (rawFrame00Block5605[rawFrame00Block5605.size-1]!.singletonWord < rawFrame00Block5606[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block5606_checked

theorem rawFrame00Block5607_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block5607=true := by decide +kernel
theorem rawFrame00Block5607_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block5607=true := adjacent_block_sound 0 (by decide) rawFrame00Block5607 rawFrame00Block5607_adjacent_checked
theorem rawFrame00Block5607_size_checked : (rawFrame00Block5607.size==256)=true := by decide +kernel
theorem rawFrame00Block5607_boundary_checked : decide (rawFrame00Block5606[rawFrame00Block5606.size-1]!.singletonWord < rawFrame00Block5607[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block5607_checked

theorem rawFrame00Block5608_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block5608=true := by decide +kernel
theorem rawFrame00Block5608_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block5608=true := adjacent_block_sound 0 (by decide) rawFrame00Block5608 rawFrame00Block5608_adjacent_checked
theorem rawFrame00Block5608_size_checked : (rawFrame00Block5608.size==256)=true := by decide +kernel
theorem rawFrame00Block5608_boundary_checked : decide (rawFrame00Block5607[rawFrame00Block5607.size-1]!.singletonWord < rawFrame00Block5608[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block5608_checked

theorem rawFrame00Block5609_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block5609=true := by decide +kernel
theorem rawFrame00Block5609_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block5609=true := adjacent_block_sound 0 (by decide) rawFrame00Block5609 rawFrame00Block5609_adjacent_checked
theorem rawFrame00Block5609_size_checked : (rawFrame00Block5609.size==256)=true := by decide +kernel
theorem rawFrame00Block5609_boundary_checked : decide (rawFrame00Block5608[rawFrame00Block5608.size-1]!.singletonWord < rawFrame00Block5609[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block5609_checked

theorem rawFrame00Block5610_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block5610=true := by decide +kernel
theorem rawFrame00Block5610_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block5610=true := adjacent_block_sound 0 (by decide) rawFrame00Block5610 rawFrame00Block5610_adjacent_checked
theorem rawFrame00Block5610_size_checked : (rawFrame00Block5610.size==256)=true := by decide +kernel
theorem rawFrame00Block5610_boundary_checked : decide (rawFrame00Block5609[rawFrame00Block5609.size-1]!.singletonWord < rawFrame00Block5610[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block5610_checked

theorem rawFrame00Block5611_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block5611=true := by decide +kernel
theorem rawFrame00Block5611_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block5611=true := adjacent_block_sound 0 (by decide) rawFrame00Block5611 rawFrame00Block5611_adjacent_checked
theorem rawFrame00Block5611_size_checked : (rawFrame00Block5611.size==256)=true := by decide +kernel
theorem rawFrame00Block5611_boundary_checked : decide (rawFrame00Block5610[rawFrame00Block5610.size-1]!.singletonWord < rawFrame00Block5611[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block5611_checked

theorem rawFrame00Block5612_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block5612=true := by decide +kernel
theorem rawFrame00Block5612_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block5612=true := adjacent_block_sound 0 (by decide) rawFrame00Block5612 rawFrame00Block5612_adjacent_checked
theorem rawFrame00Block5612_size_checked : (rawFrame00Block5612.size==256)=true := by decide +kernel
theorem rawFrame00Block5612_boundary_checked : decide (rawFrame00Block5611[rawFrame00Block5611.size-1]!.singletonWord < rawFrame00Block5612[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block5612_checked

theorem rawFrame00Block5613_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block5613=true := by decide +kernel
theorem rawFrame00Block5613_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block5613=true := adjacent_block_sound 0 (by decide) rawFrame00Block5613 rawFrame00Block5613_adjacent_checked
theorem rawFrame00Block5613_size_checked : (rawFrame00Block5613.size==256)=true := by decide +kernel
theorem rawFrame00Block5613_boundary_checked : decide (rawFrame00Block5612[rawFrame00Block5612.size-1]!.singletonWord < rawFrame00Block5613[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block5613_checked

theorem rawFrame00Block5614_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block5614=true := by decide +kernel
theorem rawFrame00Block5614_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block5614=true := adjacent_block_sound 0 (by decide) rawFrame00Block5614 rawFrame00Block5614_adjacent_checked
theorem rawFrame00Block5614_size_checked : (rawFrame00Block5614.size==256)=true := by decide +kernel
theorem rawFrame00Block5614_boundary_checked : decide (rawFrame00Block5613[rawFrame00Block5613.size-1]!.singletonWord < rawFrame00Block5614[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block5614_checked

theorem rawFrame00Block5615_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block5615=true := by decide +kernel
theorem rawFrame00Block5615_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block5615=true := adjacent_block_sound 0 (by decide) rawFrame00Block5615 rawFrame00Block5615_adjacent_checked
theorem rawFrame00Block5615_size_checked : (rawFrame00Block5615.size==256)=true := by decide +kernel
theorem rawFrame00Block5615_boundary_checked : decide (rawFrame00Block5614[rawFrame00Block5614.size-1]!.singletonWord < rawFrame00Block5615[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block5615_checked

theorem rawFrame00Block5616_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block5616=true := by decide +kernel
theorem rawFrame00Block5616_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block5616=true := adjacent_block_sound 0 (by decide) rawFrame00Block5616 rawFrame00Block5616_adjacent_checked
theorem rawFrame00Block5616_size_checked : (rawFrame00Block5616.size==256)=true := by decide +kernel
theorem rawFrame00Block5616_boundary_checked : decide (rawFrame00Block5615[rawFrame00Block5615.size-1]!.singletonWord < rawFrame00Block5616[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block5616_checked

theorem rawFrame00Block5617_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block5617=true := by decide +kernel
theorem rawFrame00Block5617_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block5617=true := adjacent_block_sound 0 (by decide) rawFrame00Block5617 rawFrame00Block5617_adjacent_checked
theorem rawFrame00Block5617_size_checked : (rawFrame00Block5617.size==256)=true := by decide +kernel
theorem rawFrame00Block5617_boundary_checked : decide (rawFrame00Block5616[rawFrame00Block5616.size-1]!.singletonWord < rawFrame00Block5617[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block5617_checked

theorem rawFrame00Block5618_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block5618=true := by decide +kernel
theorem rawFrame00Block5618_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block5618=true := adjacent_block_sound 0 (by decide) rawFrame00Block5618 rawFrame00Block5618_adjacent_checked
theorem rawFrame00Block5618_size_checked : (rawFrame00Block5618.size==256)=true := by decide +kernel
theorem rawFrame00Block5618_boundary_checked : decide (rawFrame00Block5617[rawFrame00Block5617.size-1]!.singletonWord < rawFrame00Block5618[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block5618_checked

theorem rawFrame00Block5619_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block5619=true := by decide +kernel
theorem rawFrame00Block5619_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block5619=true := adjacent_block_sound 0 (by decide) rawFrame00Block5619 rawFrame00Block5619_adjacent_checked
theorem rawFrame00Block5619_size_checked : (rawFrame00Block5619.size==256)=true := by decide +kernel
theorem rawFrame00Block5619_boundary_checked : decide (rawFrame00Block5618[rawFrame00Block5618.size-1]!.singletonWord < rawFrame00Block5619[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block5619_checked

theorem rawFrame00Block5620_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block5620=true := by decide +kernel
theorem rawFrame00Block5620_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block5620=true := adjacent_block_sound 0 (by decide) rawFrame00Block5620 rawFrame00Block5620_adjacent_checked
theorem rawFrame00Block5620_size_checked : (rawFrame00Block5620.size==256)=true := by decide +kernel
theorem rawFrame00Block5620_boundary_checked : decide (rawFrame00Block5619[rawFrame00Block5619.size-1]!.singletonWord < rawFrame00Block5620[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block5620_checked

theorem rawFrame00Block5621_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block5621=true := by decide +kernel
theorem rawFrame00Block5621_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block5621=true := adjacent_block_sound 0 (by decide) rawFrame00Block5621 rawFrame00Block5621_adjacent_checked
theorem rawFrame00Block5621_size_checked : (rawFrame00Block5621.size==256)=true := by decide +kernel
theorem rawFrame00Block5621_boundary_checked : decide (rawFrame00Block5620[rawFrame00Block5620.size-1]!.singletonWord < rawFrame00Block5621[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block5621_checked

theorem rawFrame00Block5622_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block5622=true := by decide +kernel
theorem rawFrame00Block5622_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block5622=true := adjacent_block_sound 0 (by decide) rawFrame00Block5622 rawFrame00Block5622_adjacent_checked
theorem rawFrame00Block5622_size_checked : (rawFrame00Block5622.size==256)=true := by decide +kernel
theorem rawFrame00Block5622_boundary_checked : decide (rawFrame00Block5621[rawFrame00Block5621.size-1]!.singletonWord < rawFrame00Block5622[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block5622_checked

theorem rawFrame00Block5623_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block5623=true := by decide +kernel
theorem rawFrame00Block5623_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block5623=true := adjacent_block_sound 0 (by decide) rawFrame00Block5623 rawFrame00Block5623_adjacent_checked
theorem rawFrame00Block5623_size_checked : (rawFrame00Block5623.size==256)=true := by decide +kernel
theorem rawFrame00Block5623_boundary_checked : decide (rawFrame00Block5622[rawFrame00Block5622.size-1]!.singletonWord < rawFrame00Block5623[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block5623_checked

theorem rawFrame00Block5624_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block5624=true := by decide +kernel
theorem rawFrame00Block5624_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block5624=true := adjacent_block_sound 0 (by decide) rawFrame00Block5624 rawFrame00Block5624_adjacent_checked
theorem rawFrame00Block5624_size_checked : (rawFrame00Block5624.size==256)=true := by decide +kernel
theorem rawFrame00Block5624_boundary_checked : decide (rawFrame00Block5623[rawFrame00Block5623.size-1]!.singletonWord < rawFrame00Block5624[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block5624_checked

theorem rawFrame00Block5625_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block5625=true := by decide +kernel
theorem rawFrame00Block5625_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block5625=true := adjacent_block_sound 0 (by decide) rawFrame00Block5625 rawFrame00Block5625_adjacent_checked
theorem rawFrame00Block5625_size_checked : (rawFrame00Block5625.size==256)=true := by decide +kernel
theorem rawFrame00Block5625_boundary_checked : decide (rawFrame00Block5624[rawFrame00Block5624.size-1]!.singletonWord < rawFrame00Block5625[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block5625_checked

theorem rawFrame00Block5626_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block5626=true := by decide +kernel
theorem rawFrame00Block5626_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block5626=true := adjacent_block_sound 0 (by decide) rawFrame00Block5626 rawFrame00Block5626_adjacent_checked
theorem rawFrame00Block5626_size_checked : (rawFrame00Block5626.size==256)=true := by decide +kernel
theorem rawFrame00Block5626_boundary_checked : decide (rawFrame00Block5625[rawFrame00Block5625.size-1]!.singletonWord < rawFrame00Block5626[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block5626_checked

theorem rawFrame00Block5627_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block5627=true := by decide +kernel
theorem rawFrame00Block5627_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block5627=true := adjacent_block_sound 0 (by decide) rawFrame00Block5627 rawFrame00Block5627_adjacent_checked
theorem rawFrame00Block5627_size_checked : (rawFrame00Block5627.size==256)=true := by decide +kernel
theorem rawFrame00Block5627_boundary_checked : decide (rawFrame00Block5626[rawFrame00Block5626.size-1]!.singletonWord < rawFrame00Block5627[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block5627_checked

theorem rawFrame00Block5628_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block5628=true := by decide +kernel
theorem rawFrame00Block5628_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block5628=true := adjacent_block_sound 0 (by decide) rawFrame00Block5628 rawFrame00Block5628_adjacent_checked
theorem rawFrame00Block5628_size_checked : (rawFrame00Block5628.size==256)=true := by decide +kernel
theorem rawFrame00Block5628_boundary_checked : decide (rawFrame00Block5627[rawFrame00Block5627.size-1]!.singletonWord < rawFrame00Block5628[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block5628_checked

theorem rawFrame00Block5629_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block5629=true := by decide +kernel
theorem rawFrame00Block5629_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block5629=true := adjacent_block_sound 0 (by decide) rawFrame00Block5629 rawFrame00Block5629_adjacent_checked
theorem rawFrame00Block5629_size_checked : (rawFrame00Block5629.size==256)=true := by decide +kernel
theorem rawFrame00Block5629_boundary_checked : decide (rawFrame00Block5628[rawFrame00Block5628.size-1]!.singletonWord < rawFrame00Block5629[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block5629_checked

theorem rawFrame00Block5630_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block5630=true := by decide +kernel
theorem rawFrame00Block5630_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block5630=true := adjacent_block_sound 0 (by decide) rawFrame00Block5630 rawFrame00Block5630_adjacent_checked
theorem rawFrame00Block5630_size_checked : (rawFrame00Block5630.size==256)=true := by decide +kernel
theorem rawFrame00Block5630_boundary_checked : decide (rawFrame00Block5629[rawFrame00Block5629.size-1]!.singletonWord < rawFrame00Block5630[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block5630_checked

theorem rawFrame00Block5631_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block5631=true := by decide +kernel
theorem rawFrame00Block5631_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block5631=true := adjacent_block_sound 0 (by decide) rawFrame00Block5631 rawFrame00Block5631_adjacent_checked
theorem rawFrame00Block5631_size_checked : (rawFrame00Block5631.size==256)=true := by decide +kernel
theorem rawFrame00Block5631_boundary_checked : decide (rawFrame00Block5630[rawFrame00Block5630.size-1]!.singletonWord < rawFrame00Block5631[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block5631_checked

end TanukiP62.RawSyndromeCover.CertificateData
