import P_6_2.output_graph_raw_syndrome_cover_verification.Frame09Part026
import P_6_2.output_graph_raw_syndrome_cover_verification.Frames
import P_6_2.output_graph_raw_syndrome_cover_verification.NormalizedTargets
import P_6_2.output_graph_raw_syndrome_cover_verification.Checks
import P_6_2.output_graph_raw_syndrome_cover_verification.AdjacentListEvaluation
import P_6_2.output_graph_raw_syndrome_cover_verification.Frame09Part025
namespace TanukiP62.RawSyndromeCover.CertificateData
open CoordinateSwapEvaluation
set_option maxHeartbeats 0
set_option maxRecDepth 100000

theorem rawFrame09Block0832_adjacent_checked : adjacentBlockCheck (getRawFrame 9) targetLengths[9]! (getNormalizedTarget 9) (familyProgram 9) rawFrame09Block0832=true := by decide +kernel
theorem rawFrame09Block0832_checked : blockCheck (getRawFrame 9) targetLengths[9]! (getNormalizedTarget 9) rawFrame09Block0832=true := adjacent_block_sound 9 (by decide) rawFrame09Block0832 rawFrame09Block0832_adjacent_checked
theorem rawFrame09Block0832_size_checked : (rawFrame09Block0832.size==256)=true := by decide +kernel
theorem rawFrame09Block0832_boundary_checked : decide (rawFrame09Block0831[rawFrame09Block0831.size-1]!.singletonWord < rawFrame09Block0832[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame09Block0832_checked

theorem rawFrame09Block0833_adjacent_checked : adjacentBlockCheck (getRawFrame 9) targetLengths[9]! (getNormalizedTarget 9) (familyProgram 9) rawFrame09Block0833=true := by decide +kernel
theorem rawFrame09Block0833_checked : blockCheck (getRawFrame 9) targetLengths[9]! (getNormalizedTarget 9) rawFrame09Block0833=true := adjacent_block_sound 9 (by decide) rawFrame09Block0833 rawFrame09Block0833_adjacent_checked
theorem rawFrame09Block0833_size_checked : (rawFrame09Block0833.size==256)=true := by decide +kernel
theorem rawFrame09Block0833_boundary_checked : decide (rawFrame09Block0832[rawFrame09Block0832.size-1]!.singletonWord < rawFrame09Block0833[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame09Block0833_checked

theorem rawFrame09Block0834_adjacent_checked : adjacentBlockCheck (getRawFrame 9) targetLengths[9]! (getNormalizedTarget 9) (familyProgram 9) rawFrame09Block0834=true := by decide +kernel
theorem rawFrame09Block0834_checked : blockCheck (getRawFrame 9) targetLengths[9]! (getNormalizedTarget 9) rawFrame09Block0834=true := adjacent_block_sound 9 (by decide) rawFrame09Block0834 rawFrame09Block0834_adjacent_checked
theorem rawFrame09Block0834_size_checked : (rawFrame09Block0834.size==256)=true := by decide +kernel
theorem rawFrame09Block0834_boundary_checked : decide (rawFrame09Block0833[rawFrame09Block0833.size-1]!.singletonWord < rawFrame09Block0834[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame09Block0834_checked

theorem rawFrame09Block0835_adjacent_checked : adjacentBlockCheck (getRawFrame 9) targetLengths[9]! (getNormalizedTarget 9) (familyProgram 9) rawFrame09Block0835=true := by decide +kernel
theorem rawFrame09Block0835_checked : blockCheck (getRawFrame 9) targetLengths[9]! (getNormalizedTarget 9) rawFrame09Block0835=true := adjacent_block_sound 9 (by decide) rawFrame09Block0835 rawFrame09Block0835_adjacent_checked
theorem rawFrame09Block0835_size_checked : (rawFrame09Block0835.size==256)=true := by decide +kernel
theorem rawFrame09Block0835_boundary_checked : decide (rawFrame09Block0834[rawFrame09Block0834.size-1]!.singletonWord < rawFrame09Block0835[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame09Block0835_checked

theorem rawFrame09Block0836_adjacent_checked : adjacentBlockCheck (getRawFrame 9) targetLengths[9]! (getNormalizedTarget 9) (familyProgram 9) rawFrame09Block0836=true := by decide +kernel
theorem rawFrame09Block0836_checked : blockCheck (getRawFrame 9) targetLengths[9]! (getNormalizedTarget 9) rawFrame09Block0836=true := adjacent_block_sound 9 (by decide) rawFrame09Block0836 rawFrame09Block0836_adjacent_checked
theorem rawFrame09Block0836_size_checked : (rawFrame09Block0836.size==256)=true := by decide +kernel
theorem rawFrame09Block0836_boundary_checked : decide (rawFrame09Block0835[rawFrame09Block0835.size-1]!.singletonWord < rawFrame09Block0836[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame09Block0836_checked

theorem rawFrame09Block0837_adjacent_checked : adjacentBlockCheck (getRawFrame 9) targetLengths[9]! (getNormalizedTarget 9) (familyProgram 9) rawFrame09Block0837=true := by decide +kernel
theorem rawFrame09Block0837_checked : blockCheck (getRawFrame 9) targetLengths[9]! (getNormalizedTarget 9) rawFrame09Block0837=true := adjacent_block_sound 9 (by decide) rawFrame09Block0837 rawFrame09Block0837_adjacent_checked
theorem rawFrame09Block0837_size_checked : (rawFrame09Block0837.size==256)=true := by decide +kernel
theorem rawFrame09Block0837_boundary_checked : decide (rawFrame09Block0836[rawFrame09Block0836.size-1]!.singletonWord < rawFrame09Block0837[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame09Block0837_checked

theorem rawFrame09Block0838_adjacent_checked : adjacentBlockCheck (getRawFrame 9) targetLengths[9]! (getNormalizedTarget 9) (familyProgram 9) rawFrame09Block0838=true := by decide +kernel
theorem rawFrame09Block0838_checked : blockCheck (getRawFrame 9) targetLengths[9]! (getNormalizedTarget 9) rawFrame09Block0838=true := adjacent_block_sound 9 (by decide) rawFrame09Block0838 rawFrame09Block0838_adjacent_checked
theorem rawFrame09Block0838_size_checked : (rawFrame09Block0838.size==256)=true := by decide +kernel
theorem rawFrame09Block0838_boundary_checked : decide (rawFrame09Block0837[rawFrame09Block0837.size-1]!.singletonWord < rawFrame09Block0838[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame09Block0838_checked

theorem rawFrame09Block0839_adjacent_checked : adjacentBlockCheck (getRawFrame 9) targetLengths[9]! (getNormalizedTarget 9) (familyProgram 9) rawFrame09Block0839=true := by decide +kernel
theorem rawFrame09Block0839_checked : blockCheck (getRawFrame 9) targetLengths[9]! (getNormalizedTarget 9) rawFrame09Block0839=true := adjacent_block_sound 9 (by decide) rawFrame09Block0839 rawFrame09Block0839_adjacent_checked
theorem rawFrame09Block0839_size_checked : (rawFrame09Block0839.size==256)=true := by decide +kernel
theorem rawFrame09Block0839_boundary_checked : decide (rawFrame09Block0838[rawFrame09Block0838.size-1]!.singletonWord < rawFrame09Block0839[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame09Block0839_checked

theorem rawFrame09Block0840_adjacent_checked : adjacentBlockCheck (getRawFrame 9) targetLengths[9]! (getNormalizedTarget 9) (familyProgram 9) rawFrame09Block0840=true := by decide +kernel
theorem rawFrame09Block0840_checked : blockCheck (getRawFrame 9) targetLengths[9]! (getNormalizedTarget 9) rawFrame09Block0840=true := adjacent_block_sound 9 (by decide) rawFrame09Block0840 rawFrame09Block0840_adjacent_checked
theorem rawFrame09Block0840_size_checked : (rawFrame09Block0840.size==256)=true := by decide +kernel
theorem rawFrame09Block0840_boundary_checked : decide (rawFrame09Block0839[rawFrame09Block0839.size-1]!.singletonWord < rawFrame09Block0840[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame09Block0840_checked

theorem rawFrame09Block0841_adjacent_checked : adjacentBlockCheck (getRawFrame 9) targetLengths[9]! (getNormalizedTarget 9) (familyProgram 9) rawFrame09Block0841=true := by decide +kernel
theorem rawFrame09Block0841_checked : blockCheck (getRawFrame 9) targetLengths[9]! (getNormalizedTarget 9) rawFrame09Block0841=true := adjacent_block_sound 9 (by decide) rawFrame09Block0841 rawFrame09Block0841_adjacent_checked
theorem rawFrame09Block0841_size_checked : (rawFrame09Block0841.size==256)=true := by decide +kernel
theorem rawFrame09Block0841_boundary_checked : decide (rawFrame09Block0840[rawFrame09Block0840.size-1]!.singletonWord < rawFrame09Block0841[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame09Block0841_checked

theorem rawFrame09Block0842_adjacent_checked : adjacentBlockCheck (getRawFrame 9) targetLengths[9]! (getNormalizedTarget 9) (familyProgram 9) rawFrame09Block0842=true := by decide +kernel
theorem rawFrame09Block0842_checked : blockCheck (getRawFrame 9) targetLengths[9]! (getNormalizedTarget 9) rawFrame09Block0842=true := adjacent_block_sound 9 (by decide) rawFrame09Block0842 rawFrame09Block0842_adjacent_checked
theorem rawFrame09Block0842_size_checked : (rawFrame09Block0842.size==256)=true := by decide +kernel
theorem rawFrame09Block0842_boundary_checked : decide (rawFrame09Block0841[rawFrame09Block0841.size-1]!.singletonWord < rawFrame09Block0842[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame09Block0842_checked

theorem rawFrame09Block0843_adjacent_checked : adjacentBlockCheck (getRawFrame 9) targetLengths[9]! (getNormalizedTarget 9) (familyProgram 9) rawFrame09Block0843=true := by decide +kernel
theorem rawFrame09Block0843_checked : blockCheck (getRawFrame 9) targetLengths[9]! (getNormalizedTarget 9) rawFrame09Block0843=true := adjacent_block_sound 9 (by decide) rawFrame09Block0843 rawFrame09Block0843_adjacent_checked
theorem rawFrame09Block0843_size_checked : (rawFrame09Block0843.size==256)=true := by decide +kernel
theorem rawFrame09Block0843_boundary_checked : decide (rawFrame09Block0842[rawFrame09Block0842.size-1]!.singletonWord < rawFrame09Block0843[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame09Block0843_checked

theorem rawFrame09Block0844_adjacent_checked : adjacentBlockCheck (getRawFrame 9) targetLengths[9]! (getNormalizedTarget 9) (familyProgram 9) rawFrame09Block0844=true := by decide +kernel
theorem rawFrame09Block0844_checked : blockCheck (getRawFrame 9) targetLengths[9]! (getNormalizedTarget 9) rawFrame09Block0844=true := adjacent_block_sound 9 (by decide) rawFrame09Block0844 rawFrame09Block0844_adjacent_checked
theorem rawFrame09Block0844_size_checked : (rawFrame09Block0844.size==256)=true := by decide +kernel
theorem rawFrame09Block0844_boundary_checked : decide (rawFrame09Block0843[rawFrame09Block0843.size-1]!.singletonWord < rawFrame09Block0844[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame09Block0844_checked

theorem rawFrame09Block0845_adjacent_checked : adjacentBlockCheck (getRawFrame 9) targetLengths[9]! (getNormalizedTarget 9) (familyProgram 9) rawFrame09Block0845=true := by decide +kernel
theorem rawFrame09Block0845_checked : blockCheck (getRawFrame 9) targetLengths[9]! (getNormalizedTarget 9) rawFrame09Block0845=true := adjacent_block_sound 9 (by decide) rawFrame09Block0845 rawFrame09Block0845_adjacent_checked
theorem rawFrame09Block0845_size_checked : (rawFrame09Block0845.size==256)=true := by decide +kernel
theorem rawFrame09Block0845_boundary_checked : decide (rawFrame09Block0844[rawFrame09Block0844.size-1]!.singletonWord < rawFrame09Block0845[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame09Block0845_checked

theorem rawFrame09Block0846_adjacent_checked : adjacentBlockCheck (getRawFrame 9) targetLengths[9]! (getNormalizedTarget 9) (familyProgram 9) rawFrame09Block0846=true := by decide +kernel
theorem rawFrame09Block0846_checked : blockCheck (getRawFrame 9) targetLengths[9]! (getNormalizedTarget 9) rawFrame09Block0846=true := adjacent_block_sound 9 (by decide) rawFrame09Block0846 rawFrame09Block0846_adjacent_checked
theorem rawFrame09Block0846_size_checked : (rawFrame09Block0846.size==256)=true := by decide +kernel
theorem rawFrame09Block0846_boundary_checked : decide (rawFrame09Block0845[rawFrame09Block0845.size-1]!.singletonWord < rawFrame09Block0846[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame09Block0846_checked

theorem rawFrame09Block0847_adjacent_checked : adjacentBlockCheck (getRawFrame 9) targetLengths[9]! (getNormalizedTarget 9) (familyProgram 9) rawFrame09Block0847=true := by decide +kernel
theorem rawFrame09Block0847_checked : blockCheck (getRawFrame 9) targetLengths[9]! (getNormalizedTarget 9) rawFrame09Block0847=true := adjacent_block_sound 9 (by decide) rawFrame09Block0847 rawFrame09Block0847_adjacent_checked
theorem rawFrame09Block0847_size_checked : (rawFrame09Block0847.size==256)=true := by decide +kernel
theorem rawFrame09Block0847_boundary_checked : decide (rawFrame09Block0846[rawFrame09Block0846.size-1]!.singletonWord < rawFrame09Block0847[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame09Block0847_checked

theorem rawFrame09Block0848_adjacent_checked : adjacentBlockCheck (getRawFrame 9) targetLengths[9]! (getNormalizedTarget 9) (familyProgram 9) rawFrame09Block0848=true := by decide +kernel
theorem rawFrame09Block0848_checked : blockCheck (getRawFrame 9) targetLengths[9]! (getNormalizedTarget 9) rawFrame09Block0848=true := adjacent_block_sound 9 (by decide) rawFrame09Block0848 rawFrame09Block0848_adjacent_checked
theorem rawFrame09Block0848_size_checked : (rawFrame09Block0848.size==256)=true := by decide +kernel
theorem rawFrame09Block0848_boundary_checked : decide (rawFrame09Block0847[rawFrame09Block0847.size-1]!.singletonWord < rawFrame09Block0848[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame09Block0848_checked

theorem rawFrame09Block0849_adjacent_checked : adjacentBlockCheck (getRawFrame 9) targetLengths[9]! (getNormalizedTarget 9) (familyProgram 9) rawFrame09Block0849=true := by decide +kernel
theorem rawFrame09Block0849_checked : blockCheck (getRawFrame 9) targetLengths[9]! (getNormalizedTarget 9) rawFrame09Block0849=true := adjacent_block_sound 9 (by decide) rawFrame09Block0849 rawFrame09Block0849_adjacent_checked
theorem rawFrame09Block0849_size_checked : (rawFrame09Block0849.size==256)=true := by decide +kernel
theorem rawFrame09Block0849_boundary_checked : decide (rawFrame09Block0848[rawFrame09Block0848.size-1]!.singletonWord < rawFrame09Block0849[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame09Block0849_checked

theorem rawFrame09Block0850_adjacent_checked : adjacentBlockCheck (getRawFrame 9) targetLengths[9]! (getNormalizedTarget 9) (familyProgram 9) rawFrame09Block0850=true := by decide +kernel
theorem rawFrame09Block0850_checked : blockCheck (getRawFrame 9) targetLengths[9]! (getNormalizedTarget 9) rawFrame09Block0850=true := adjacent_block_sound 9 (by decide) rawFrame09Block0850 rawFrame09Block0850_adjacent_checked
theorem rawFrame09Block0850_size_checked : (rawFrame09Block0850.size==256)=true := by decide +kernel
theorem rawFrame09Block0850_boundary_checked : decide (rawFrame09Block0849[rawFrame09Block0849.size-1]!.singletonWord < rawFrame09Block0850[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame09Block0850_checked

theorem rawFrame09Block0851_adjacent_checked : adjacentBlockCheck (getRawFrame 9) targetLengths[9]! (getNormalizedTarget 9) (familyProgram 9) rawFrame09Block0851=true := by decide +kernel
theorem rawFrame09Block0851_checked : blockCheck (getRawFrame 9) targetLengths[9]! (getNormalizedTarget 9) rawFrame09Block0851=true := adjacent_block_sound 9 (by decide) rawFrame09Block0851 rawFrame09Block0851_adjacent_checked
theorem rawFrame09Block0851_size_checked : (rawFrame09Block0851.size==256)=true := by decide +kernel
theorem rawFrame09Block0851_boundary_checked : decide (rawFrame09Block0850[rawFrame09Block0850.size-1]!.singletonWord < rawFrame09Block0851[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame09Block0851_checked

theorem rawFrame09Block0852_adjacent_checked : adjacentBlockCheck (getRawFrame 9) targetLengths[9]! (getNormalizedTarget 9) (familyProgram 9) rawFrame09Block0852=true := by decide +kernel
theorem rawFrame09Block0852_checked : blockCheck (getRawFrame 9) targetLengths[9]! (getNormalizedTarget 9) rawFrame09Block0852=true := adjacent_block_sound 9 (by decide) rawFrame09Block0852 rawFrame09Block0852_adjacent_checked
theorem rawFrame09Block0852_size_checked : (rawFrame09Block0852.size==256)=true := by decide +kernel
theorem rawFrame09Block0852_boundary_checked : decide (rawFrame09Block0851[rawFrame09Block0851.size-1]!.singletonWord < rawFrame09Block0852[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame09Block0852_checked

theorem rawFrame09Block0853_adjacent_checked : adjacentBlockCheck (getRawFrame 9) targetLengths[9]! (getNormalizedTarget 9) (familyProgram 9) rawFrame09Block0853=true := by decide +kernel
theorem rawFrame09Block0853_checked : blockCheck (getRawFrame 9) targetLengths[9]! (getNormalizedTarget 9) rawFrame09Block0853=true := adjacent_block_sound 9 (by decide) rawFrame09Block0853 rawFrame09Block0853_adjacent_checked
theorem rawFrame09Block0853_size_checked : (rawFrame09Block0853.size==256)=true := by decide +kernel
theorem rawFrame09Block0853_boundary_checked : decide (rawFrame09Block0852[rawFrame09Block0852.size-1]!.singletonWord < rawFrame09Block0853[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame09Block0853_checked

theorem rawFrame09Block0854_adjacent_checked : adjacentBlockCheck (getRawFrame 9) targetLengths[9]! (getNormalizedTarget 9) (familyProgram 9) rawFrame09Block0854=true := by decide +kernel
theorem rawFrame09Block0854_checked : blockCheck (getRawFrame 9) targetLengths[9]! (getNormalizedTarget 9) rawFrame09Block0854=true := adjacent_block_sound 9 (by decide) rawFrame09Block0854 rawFrame09Block0854_adjacent_checked
theorem rawFrame09Block0854_size_checked : (rawFrame09Block0854.size==256)=true := by decide +kernel
theorem rawFrame09Block0854_boundary_checked : decide (rawFrame09Block0853[rawFrame09Block0853.size-1]!.singletonWord < rawFrame09Block0854[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame09Block0854_checked

theorem rawFrame09Block0855_adjacent_checked : adjacentBlockCheck (getRawFrame 9) targetLengths[9]! (getNormalizedTarget 9) (familyProgram 9) rawFrame09Block0855=true := by decide +kernel
theorem rawFrame09Block0855_checked : blockCheck (getRawFrame 9) targetLengths[9]! (getNormalizedTarget 9) rawFrame09Block0855=true := adjacent_block_sound 9 (by decide) rawFrame09Block0855 rawFrame09Block0855_adjacent_checked
theorem rawFrame09Block0855_size_checked : (rawFrame09Block0855.size==256)=true := by decide +kernel
theorem rawFrame09Block0855_boundary_checked : decide (rawFrame09Block0854[rawFrame09Block0854.size-1]!.singletonWord < rawFrame09Block0855[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame09Block0855_checked

theorem rawFrame09Block0856_adjacent_checked : adjacentBlockCheck (getRawFrame 9) targetLengths[9]! (getNormalizedTarget 9) (familyProgram 9) rawFrame09Block0856=true := by decide +kernel
theorem rawFrame09Block0856_checked : blockCheck (getRawFrame 9) targetLengths[9]! (getNormalizedTarget 9) rawFrame09Block0856=true := adjacent_block_sound 9 (by decide) rawFrame09Block0856 rawFrame09Block0856_adjacent_checked
theorem rawFrame09Block0856_size_checked : (rawFrame09Block0856.size==256)=true := by decide +kernel
theorem rawFrame09Block0856_boundary_checked : decide (rawFrame09Block0855[rawFrame09Block0855.size-1]!.singletonWord < rawFrame09Block0856[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame09Block0856_checked

theorem rawFrame09Block0857_adjacent_checked : adjacentBlockCheck (getRawFrame 9) targetLengths[9]! (getNormalizedTarget 9) (familyProgram 9) rawFrame09Block0857=true := by decide +kernel
theorem rawFrame09Block0857_checked : blockCheck (getRawFrame 9) targetLengths[9]! (getNormalizedTarget 9) rawFrame09Block0857=true := adjacent_block_sound 9 (by decide) rawFrame09Block0857 rawFrame09Block0857_adjacent_checked
theorem rawFrame09Block0857_size_checked : (rawFrame09Block0857.size==256)=true := by decide +kernel
theorem rawFrame09Block0857_boundary_checked : decide (rawFrame09Block0856[rawFrame09Block0856.size-1]!.singletonWord < rawFrame09Block0857[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame09Block0857_checked

theorem rawFrame09Block0858_adjacent_checked : adjacentBlockCheck (getRawFrame 9) targetLengths[9]! (getNormalizedTarget 9) (familyProgram 9) rawFrame09Block0858=true := by decide +kernel
theorem rawFrame09Block0858_checked : blockCheck (getRawFrame 9) targetLengths[9]! (getNormalizedTarget 9) rawFrame09Block0858=true := adjacent_block_sound 9 (by decide) rawFrame09Block0858 rawFrame09Block0858_adjacent_checked
theorem rawFrame09Block0858_size_checked : (rawFrame09Block0858.size==256)=true := by decide +kernel
theorem rawFrame09Block0858_boundary_checked : decide (rawFrame09Block0857[rawFrame09Block0857.size-1]!.singletonWord < rawFrame09Block0858[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame09Block0858_checked

theorem rawFrame09Block0859_adjacent_checked : adjacentBlockCheck (getRawFrame 9) targetLengths[9]! (getNormalizedTarget 9) (familyProgram 9) rawFrame09Block0859=true := by decide +kernel
theorem rawFrame09Block0859_checked : blockCheck (getRawFrame 9) targetLengths[9]! (getNormalizedTarget 9) rawFrame09Block0859=true := adjacent_block_sound 9 (by decide) rawFrame09Block0859 rawFrame09Block0859_adjacent_checked
theorem rawFrame09Block0859_size_checked : (rawFrame09Block0859.size==256)=true := by decide +kernel
theorem rawFrame09Block0859_boundary_checked : decide (rawFrame09Block0858[rawFrame09Block0858.size-1]!.singletonWord < rawFrame09Block0859[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame09Block0859_checked

theorem rawFrame09Block0860_adjacent_checked : adjacentBlockCheck (getRawFrame 9) targetLengths[9]! (getNormalizedTarget 9) (familyProgram 9) rawFrame09Block0860=true := by decide +kernel
theorem rawFrame09Block0860_checked : blockCheck (getRawFrame 9) targetLengths[9]! (getNormalizedTarget 9) rawFrame09Block0860=true := adjacent_block_sound 9 (by decide) rawFrame09Block0860 rawFrame09Block0860_adjacent_checked
theorem rawFrame09Block0860_size_checked : (rawFrame09Block0860.size==256)=true := by decide +kernel
theorem rawFrame09Block0860_boundary_checked : decide (rawFrame09Block0859[rawFrame09Block0859.size-1]!.singletonWord < rawFrame09Block0860[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame09Block0860_checked

theorem rawFrame09Block0861_adjacent_checked : adjacentBlockCheck (getRawFrame 9) targetLengths[9]! (getNormalizedTarget 9) (familyProgram 9) rawFrame09Block0861=true := by decide +kernel
theorem rawFrame09Block0861_checked : blockCheck (getRawFrame 9) targetLengths[9]! (getNormalizedTarget 9) rawFrame09Block0861=true := adjacent_block_sound 9 (by decide) rawFrame09Block0861 rawFrame09Block0861_adjacent_checked
theorem rawFrame09Block0861_size_checked : (rawFrame09Block0861.size==256)=true := by decide +kernel
theorem rawFrame09Block0861_boundary_checked : decide (rawFrame09Block0860[rawFrame09Block0860.size-1]!.singletonWord < rawFrame09Block0861[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame09Block0861_checked

theorem rawFrame09Block0862_adjacent_checked : adjacentBlockCheck (getRawFrame 9) targetLengths[9]! (getNormalizedTarget 9) (familyProgram 9) rawFrame09Block0862=true := by decide +kernel
theorem rawFrame09Block0862_checked : blockCheck (getRawFrame 9) targetLengths[9]! (getNormalizedTarget 9) rawFrame09Block0862=true := adjacent_block_sound 9 (by decide) rawFrame09Block0862 rawFrame09Block0862_adjacent_checked
theorem rawFrame09Block0862_size_checked : (rawFrame09Block0862.size==256)=true := by decide +kernel
theorem rawFrame09Block0862_boundary_checked : decide (rawFrame09Block0861[rawFrame09Block0861.size-1]!.singletonWord < rawFrame09Block0862[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame09Block0862_checked

theorem rawFrame09Block0863_adjacent_checked : adjacentBlockCheck (getRawFrame 9) targetLengths[9]! (getNormalizedTarget 9) (familyProgram 9) rawFrame09Block0863=true := by decide +kernel
theorem rawFrame09Block0863_checked : blockCheck (getRawFrame 9) targetLengths[9]! (getNormalizedTarget 9) rawFrame09Block0863=true := adjacent_block_sound 9 (by decide) rawFrame09Block0863 rawFrame09Block0863_adjacent_checked
theorem rawFrame09Block0863_size_checked : (rawFrame09Block0863.size==256)=true := by decide +kernel
theorem rawFrame09Block0863_boundary_checked : decide (rawFrame09Block0862[rawFrame09Block0862.size-1]!.singletonWord < rawFrame09Block0863[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame09Block0863_checked

end TanukiP62.RawSyndromeCover.CertificateData
