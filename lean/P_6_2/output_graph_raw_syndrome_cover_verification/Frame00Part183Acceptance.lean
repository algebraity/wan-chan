import P_6_2.output_graph_raw_syndrome_cover_verification.Frame00Part183
import P_6_2.output_graph_raw_syndrome_cover_verification.Frames
import P_6_2.output_graph_raw_syndrome_cover_verification.NormalizedTargets
import P_6_2.output_graph_raw_syndrome_cover_verification.Checks
import P_6_2.output_graph_raw_syndrome_cover_verification.AdjacentListEvaluation
import P_6_2.output_graph_raw_syndrome_cover_verification.Frame00Part182
namespace TanukiP62.RawSyndromeCover.CertificateData
open CoordinateSwapEvaluation
set_option maxHeartbeats 0
set_option maxRecDepth 100000

theorem rawFrame00Block5856_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block5856=true := by decide +kernel
theorem rawFrame00Block5856_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block5856=true := adjacent_block_sound 0 (by decide) rawFrame00Block5856 rawFrame00Block5856_adjacent_checked
theorem rawFrame00Block5856_size_checked : (rawFrame00Block5856.size==256)=true := by decide +kernel
theorem rawFrame00Block5856_boundary_checked : decide (rawFrame00Block5855[rawFrame00Block5855.size-1]!.singletonWord < rawFrame00Block5856[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block5856_checked

theorem rawFrame00Block5857_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block5857=true := by decide +kernel
theorem rawFrame00Block5857_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block5857=true := adjacent_block_sound 0 (by decide) rawFrame00Block5857 rawFrame00Block5857_adjacent_checked
theorem rawFrame00Block5857_size_checked : (rawFrame00Block5857.size==256)=true := by decide +kernel
theorem rawFrame00Block5857_boundary_checked : decide (rawFrame00Block5856[rawFrame00Block5856.size-1]!.singletonWord < rawFrame00Block5857[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block5857_checked

theorem rawFrame00Block5858_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block5858=true := by decide +kernel
theorem rawFrame00Block5858_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block5858=true := adjacent_block_sound 0 (by decide) rawFrame00Block5858 rawFrame00Block5858_adjacent_checked
theorem rawFrame00Block5858_size_checked : (rawFrame00Block5858.size==256)=true := by decide +kernel
theorem rawFrame00Block5858_boundary_checked : decide (rawFrame00Block5857[rawFrame00Block5857.size-1]!.singletonWord < rawFrame00Block5858[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block5858_checked

theorem rawFrame00Block5859_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block5859=true := by decide +kernel
theorem rawFrame00Block5859_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block5859=true := adjacent_block_sound 0 (by decide) rawFrame00Block5859 rawFrame00Block5859_adjacent_checked
theorem rawFrame00Block5859_size_checked : (rawFrame00Block5859.size==256)=true := by decide +kernel
theorem rawFrame00Block5859_boundary_checked : decide (rawFrame00Block5858[rawFrame00Block5858.size-1]!.singletonWord < rawFrame00Block5859[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block5859_checked

theorem rawFrame00Block5860_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block5860=true := by decide +kernel
theorem rawFrame00Block5860_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block5860=true := adjacent_block_sound 0 (by decide) rawFrame00Block5860 rawFrame00Block5860_adjacent_checked
theorem rawFrame00Block5860_size_checked : (rawFrame00Block5860.size==256)=true := by decide +kernel
theorem rawFrame00Block5860_boundary_checked : decide (rawFrame00Block5859[rawFrame00Block5859.size-1]!.singletonWord < rawFrame00Block5860[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block5860_checked

theorem rawFrame00Block5861_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block5861=true := by decide +kernel
theorem rawFrame00Block5861_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block5861=true := adjacent_block_sound 0 (by decide) rawFrame00Block5861 rawFrame00Block5861_adjacent_checked
theorem rawFrame00Block5861_size_checked : (rawFrame00Block5861.size==256)=true := by decide +kernel
theorem rawFrame00Block5861_boundary_checked : decide (rawFrame00Block5860[rawFrame00Block5860.size-1]!.singletonWord < rawFrame00Block5861[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block5861_checked

theorem rawFrame00Block5862_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block5862=true := by decide +kernel
theorem rawFrame00Block5862_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block5862=true := adjacent_block_sound 0 (by decide) rawFrame00Block5862 rawFrame00Block5862_adjacent_checked
theorem rawFrame00Block5862_size_checked : (rawFrame00Block5862.size==256)=true := by decide +kernel
theorem rawFrame00Block5862_boundary_checked : decide (rawFrame00Block5861[rawFrame00Block5861.size-1]!.singletonWord < rawFrame00Block5862[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block5862_checked

theorem rawFrame00Block5863_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block5863=true := by decide +kernel
theorem rawFrame00Block5863_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block5863=true := adjacent_block_sound 0 (by decide) rawFrame00Block5863 rawFrame00Block5863_adjacent_checked
theorem rawFrame00Block5863_size_checked : (rawFrame00Block5863.size==256)=true := by decide +kernel
theorem rawFrame00Block5863_boundary_checked : decide (rawFrame00Block5862[rawFrame00Block5862.size-1]!.singletonWord < rawFrame00Block5863[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block5863_checked

theorem rawFrame00Block5864_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block5864=true := by decide +kernel
theorem rawFrame00Block5864_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block5864=true := adjacent_block_sound 0 (by decide) rawFrame00Block5864 rawFrame00Block5864_adjacent_checked
theorem rawFrame00Block5864_size_checked : (rawFrame00Block5864.size==256)=true := by decide +kernel
theorem rawFrame00Block5864_boundary_checked : decide (rawFrame00Block5863[rawFrame00Block5863.size-1]!.singletonWord < rawFrame00Block5864[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block5864_checked

theorem rawFrame00Block5865_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block5865=true := by decide +kernel
theorem rawFrame00Block5865_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block5865=true := adjacent_block_sound 0 (by decide) rawFrame00Block5865 rawFrame00Block5865_adjacent_checked
theorem rawFrame00Block5865_size_checked : (rawFrame00Block5865.size==256)=true := by decide +kernel
theorem rawFrame00Block5865_boundary_checked : decide (rawFrame00Block5864[rawFrame00Block5864.size-1]!.singletonWord < rawFrame00Block5865[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block5865_checked

theorem rawFrame00Block5866_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block5866=true := by decide +kernel
theorem rawFrame00Block5866_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block5866=true := adjacent_block_sound 0 (by decide) rawFrame00Block5866 rawFrame00Block5866_adjacent_checked
theorem rawFrame00Block5866_size_checked : (rawFrame00Block5866.size==256)=true := by decide +kernel
theorem rawFrame00Block5866_boundary_checked : decide (rawFrame00Block5865[rawFrame00Block5865.size-1]!.singletonWord < rawFrame00Block5866[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block5866_checked

theorem rawFrame00Block5867_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block5867=true := by decide +kernel
theorem rawFrame00Block5867_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block5867=true := adjacent_block_sound 0 (by decide) rawFrame00Block5867 rawFrame00Block5867_adjacent_checked
theorem rawFrame00Block5867_size_checked : (rawFrame00Block5867.size==256)=true := by decide +kernel
theorem rawFrame00Block5867_boundary_checked : decide (rawFrame00Block5866[rawFrame00Block5866.size-1]!.singletonWord < rawFrame00Block5867[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block5867_checked

theorem rawFrame00Block5868_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block5868=true := by decide +kernel
theorem rawFrame00Block5868_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block5868=true := adjacent_block_sound 0 (by decide) rawFrame00Block5868 rawFrame00Block5868_adjacent_checked
theorem rawFrame00Block5868_size_checked : (rawFrame00Block5868.size==256)=true := by decide +kernel
theorem rawFrame00Block5868_boundary_checked : decide (rawFrame00Block5867[rawFrame00Block5867.size-1]!.singletonWord < rawFrame00Block5868[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block5868_checked

theorem rawFrame00Block5869_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block5869=true := by decide +kernel
theorem rawFrame00Block5869_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block5869=true := adjacent_block_sound 0 (by decide) rawFrame00Block5869 rawFrame00Block5869_adjacent_checked
theorem rawFrame00Block5869_size_checked : (rawFrame00Block5869.size==256)=true := by decide +kernel
theorem rawFrame00Block5869_boundary_checked : decide (rawFrame00Block5868[rawFrame00Block5868.size-1]!.singletonWord < rawFrame00Block5869[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block5869_checked

theorem rawFrame00Block5870_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block5870=true := by decide +kernel
theorem rawFrame00Block5870_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block5870=true := adjacent_block_sound 0 (by decide) rawFrame00Block5870 rawFrame00Block5870_adjacent_checked
theorem rawFrame00Block5870_size_checked : (rawFrame00Block5870.size==256)=true := by decide +kernel
theorem rawFrame00Block5870_boundary_checked : decide (rawFrame00Block5869[rawFrame00Block5869.size-1]!.singletonWord < rawFrame00Block5870[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block5870_checked

theorem rawFrame00Block5871_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block5871=true := by decide +kernel
theorem rawFrame00Block5871_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block5871=true := adjacent_block_sound 0 (by decide) rawFrame00Block5871 rawFrame00Block5871_adjacent_checked
theorem rawFrame00Block5871_size_checked : (rawFrame00Block5871.size==256)=true := by decide +kernel
theorem rawFrame00Block5871_boundary_checked : decide (rawFrame00Block5870[rawFrame00Block5870.size-1]!.singletonWord < rawFrame00Block5871[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block5871_checked

theorem rawFrame00Block5872_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block5872=true := by decide +kernel
theorem rawFrame00Block5872_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block5872=true := adjacent_block_sound 0 (by decide) rawFrame00Block5872 rawFrame00Block5872_adjacent_checked
theorem rawFrame00Block5872_size_checked : (rawFrame00Block5872.size==256)=true := by decide +kernel
theorem rawFrame00Block5872_boundary_checked : decide (rawFrame00Block5871[rawFrame00Block5871.size-1]!.singletonWord < rawFrame00Block5872[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block5872_checked

theorem rawFrame00Block5873_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block5873=true := by decide +kernel
theorem rawFrame00Block5873_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block5873=true := adjacent_block_sound 0 (by decide) rawFrame00Block5873 rawFrame00Block5873_adjacent_checked
theorem rawFrame00Block5873_size_checked : (rawFrame00Block5873.size==256)=true := by decide +kernel
theorem rawFrame00Block5873_boundary_checked : decide (rawFrame00Block5872[rawFrame00Block5872.size-1]!.singletonWord < rawFrame00Block5873[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block5873_checked

theorem rawFrame00Block5874_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block5874=true := by decide +kernel
theorem rawFrame00Block5874_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block5874=true := adjacent_block_sound 0 (by decide) rawFrame00Block5874 rawFrame00Block5874_adjacent_checked
theorem rawFrame00Block5874_size_checked : (rawFrame00Block5874.size==256)=true := by decide +kernel
theorem rawFrame00Block5874_boundary_checked : decide (rawFrame00Block5873[rawFrame00Block5873.size-1]!.singletonWord < rawFrame00Block5874[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block5874_checked

theorem rawFrame00Block5875_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block5875=true := by decide +kernel
theorem rawFrame00Block5875_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block5875=true := adjacent_block_sound 0 (by decide) rawFrame00Block5875 rawFrame00Block5875_adjacent_checked
theorem rawFrame00Block5875_size_checked : (rawFrame00Block5875.size==256)=true := by decide +kernel
theorem rawFrame00Block5875_boundary_checked : decide (rawFrame00Block5874[rawFrame00Block5874.size-1]!.singletonWord < rawFrame00Block5875[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block5875_checked

theorem rawFrame00Block5876_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block5876=true := by decide +kernel
theorem rawFrame00Block5876_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block5876=true := adjacent_block_sound 0 (by decide) rawFrame00Block5876 rawFrame00Block5876_adjacent_checked
theorem rawFrame00Block5876_size_checked : (rawFrame00Block5876.size==256)=true := by decide +kernel
theorem rawFrame00Block5876_boundary_checked : decide (rawFrame00Block5875[rawFrame00Block5875.size-1]!.singletonWord < rawFrame00Block5876[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block5876_checked

theorem rawFrame00Block5877_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block5877=true := by decide +kernel
theorem rawFrame00Block5877_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block5877=true := adjacent_block_sound 0 (by decide) rawFrame00Block5877 rawFrame00Block5877_adjacent_checked
theorem rawFrame00Block5877_size_checked : (rawFrame00Block5877.size==256)=true := by decide +kernel
theorem rawFrame00Block5877_boundary_checked : decide (rawFrame00Block5876[rawFrame00Block5876.size-1]!.singletonWord < rawFrame00Block5877[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block5877_checked

theorem rawFrame00Block5878_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block5878=true := by decide +kernel
theorem rawFrame00Block5878_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block5878=true := adjacent_block_sound 0 (by decide) rawFrame00Block5878 rawFrame00Block5878_adjacent_checked
theorem rawFrame00Block5878_size_checked : (rawFrame00Block5878.size==256)=true := by decide +kernel
theorem rawFrame00Block5878_boundary_checked : decide (rawFrame00Block5877[rawFrame00Block5877.size-1]!.singletonWord < rawFrame00Block5878[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block5878_checked

theorem rawFrame00Block5879_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block5879=true := by decide +kernel
theorem rawFrame00Block5879_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block5879=true := adjacent_block_sound 0 (by decide) rawFrame00Block5879 rawFrame00Block5879_adjacent_checked
theorem rawFrame00Block5879_size_checked : (rawFrame00Block5879.size==256)=true := by decide +kernel
theorem rawFrame00Block5879_boundary_checked : decide (rawFrame00Block5878[rawFrame00Block5878.size-1]!.singletonWord < rawFrame00Block5879[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block5879_checked

theorem rawFrame00Block5880_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block5880=true := by decide +kernel
theorem rawFrame00Block5880_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block5880=true := adjacent_block_sound 0 (by decide) rawFrame00Block5880 rawFrame00Block5880_adjacent_checked
theorem rawFrame00Block5880_size_checked : (rawFrame00Block5880.size==256)=true := by decide +kernel
theorem rawFrame00Block5880_boundary_checked : decide (rawFrame00Block5879[rawFrame00Block5879.size-1]!.singletonWord < rawFrame00Block5880[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block5880_checked

theorem rawFrame00Block5881_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block5881=true := by decide +kernel
theorem rawFrame00Block5881_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block5881=true := adjacent_block_sound 0 (by decide) rawFrame00Block5881 rawFrame00Block5881_adjacent_checked
theorem rawFrame00Block5881_size_checked : (rawFrame00Block5881.size==256)=true := by decide +kernel
theorem rawFrame00Block5881_boundary_checked : decide (rawFrame00Block5880[rawFrame00Block5880.size-1]!.singletonWord < rawFrame00Block5881[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block5881_checked

theorem rawFrame00Block5882_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block5882=true := by decide +kernel
theorem rawFrame00Block5882_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block5882=true := adjacent_block_sound 0 (by decide) rawFrame00Block5882 rawFrame00Block5882_adjacent_checked
theorem rawFrame00Block5882_size_checked : (rawFrame00Block5882.size==256)=true := by decide +kernel
theorem rawFrame00Block5882_boundary_checked : decide (rawFrame00Block5881[rawFrame00Block5881.size-1]!.singletonWord < rawFrame00Block5882[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block5882_checked

theorem rawFrame00Block5883_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block5883=true := by decide +kernel
theorem rawFrame00Block5883_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block5883=true := adjacent_block_sound 0 (by decide) rawFrame00Block5883 rawFrame00Block5883_adjacent_checked
theorem rawFrame00Block5883_size_checked : (rawFrame00Block5883.size==256)=true := by decide +kernel
theorem rawFrame00Block5883_boundary_checked : decide (rawFrame00Block5882[rawFrame00Block5882.size-1]!.singletonWord < rawFrame00Block5883[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block5883_checked

theorem rawFrame00Block5884_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block5884=true := by decide +kernel
theorem rawFrame00Block5884_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block5884=true := adjacent_block_sound 0 (by decide) rawFrame00Block5884 rawFrame00Block5884_adjacent_checked
theorem rawFrame00Block5884_size_checked : (rawFrame00Block5884.size==256)=true := by decide +kernel
theorem rawFrame00Block5884_boundary_checked : decide (rawFrame00Block5883[rawFrame00Block5883.size-1]!.singletonWord < rawFrame00Block5884[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block5884_checked

theorem rawFrame00Block5885_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block5885=true := by decide +kernel
theorem rawFrame00Block5885_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block5885=true := adjacent_block_sound 0 (by decide) rawFrame00Block5885 rawFrame00Block5885_adjacent_checked
theorem rawFrame00Block5885_size_checked : (rawFrame00Block5885.size==256)=true := by decide +kernel
theorem rawFrame00Block5885_boundary_checked : decide (rawFrame00Block5884[rawFrame00Block5884.size-1]!.singletonWord < rawFrame00Block5885[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block5885_checked

theorem rawFrame00Block5886_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block5886=true := by decide +kernel
theorem rawFrame00Block5886_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block5886=true := adjacent_block_sound 0 (by decide) rawFrame00Block5886 rawFrame00Block5886_adjacent_checked
theorem rawFrame00Block5886_size_checked : (rawFrame00Block5886.size==256)=true := by decide +kernel
theorem rawFrame00Block5886_boundary_checked : decide (rawFrame00Block5885[rawFrame00Block5885.size-1]!.singletonWord < rawFrame00Block5886[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block5886_checked

theorem rawFrame00Block5887_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block5887=true := by decide +kernel
theorem rawFrame00Block5887_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block5887=true := adjacent_block_sound 0 (by decide) rawFrame00Block5887 rawFrame00Block5887_adjacent_checked
theorem rawFrame00Block5887_size_checked : (rawFrame00Block5887.size==256)=true := by decide +kernel
theorem rawFrame00Block5887_boundary_checked : decide (rawFrame00Block5886[rawFrame00Block5886.size-1]!.singletonWord < rawFrame00Block5887[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block5887_checked

end TanukiP62.RawSyndromeCover.CertificateData
