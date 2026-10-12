import P_6_2.output_graph_raw_syndrome_cover_verification.Frame00Part151
import P_6_2.output_graph_raw_syndrome_cover_verification.Frames
import P_6_2.output_graph_raw_syndrome_cover_verification.NormalizedTargets
import P_6_2.output_graph_raw_syndrome_cover_verification.Checks
import P_6_2.output_graph_raw_syndrome_cover_verification.AdjacentListEvaluation
import P_6_2.output_graph_raw_syndrome_cover_verification.Frame00Part150
namespace TanukiP62.RawSyndromeCover.CertificateData
open CoordinateSwapEvaluation
set_option maxHeartbeats 0
set_option maxRecDepth 100000

theorem rawFrame00Block4832_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block4832=true := by decide +kernel
theorem rawFrame00Block4832_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block4832=true := adjacent_block_sound 0 (by decide) rawFrame00Block4832 rawFrame00Block4832_adjacent_checked
theorem rawFrame00Block4832_size_checked : (rawFrame00Block4832.size==256)=true := by decide +kernel
theorem rawFrame00Block4832_boundary_checked : decide (rawFrame00Block4831[rawFrame00Block4831.size-1]!.singletonWord < rawFrame00Block4832[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block4832_checked

theorem rawFrame00Block4833_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block4833=true := by decide +kernel
theorem rawFrame00Block4833_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block4833=true := adjacent_block_sound 0 (by decide) rawFrame00Block4833 rawFrame00Block4833_adjacent_checked
theorem rawFrame00Block4833_size_checked : (rawFrame00Block4833.size==256)=true := by decide +kernel
theorem rawFrame00Block4833_boundary_checked : decide (rawFrame00Block4832[rawFrame00Block4832.size-1]!.singletonWord < rawFrame00Block4833[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block4833_checked

theorem rawFrame00Block4834_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block4834=true := by decide +kernel
theorem rawFrame00Block4834_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block4834=true := adjacent_block_sound 0 (by decide) rawFrame00Block4834 rawFrame00Block4834_adjacent_checked
theorem rawFrame00Block4834_size_checked : (rawFrame00Block4834.size==256)=true := by decide +kernel
theorem rawFrame00Block4834_boundary_checked : decide (rawFrame00Block4833[rawFrame00Block4833.size-1]!.singletonWord < rawFrame00Block4834[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block4834_checked

theorem rawFrame00Block4835_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block4835=true := by decide +kernel
theorem rawFrame00Block4835_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block4835=true := adjacent_block_sound 0 (by decide) rawFrame00Block4835 rawFrame00Block4835_adjacent_checked
theorem rawFrame00Block4835_size_checked : (rawFrame00Block4835.size==256)=true := by decide +kernel
theorem rawFrame00Block4835_boundary_checked : decide (rawFrame00Block4834[rawFrame00Block4834.size-1]!.singletonWord < rawFrame00Block4835[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block4835_checked

theorem rawFrame00Block4836_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block4836=true := by decide +kernel
theorem rawFrame00Block4836_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block4836=true := adjacent_block_sound 0 (by decide) rawFrame00Block4836 rawFrame00Block4836_adjacent_checked
theorem rawFrame00Block4836_size_checked : (rawFrame00Block4836.size==256)=true := by decide +kernel
theorem rawFrame00Block4836_boundary_checked : decide (rawFrame00Block4835[rawFrame00Block4835.size-1]!.singletonWord < rawFrame00Block4836[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block4836_checked

theorem rawFrame00Block4837_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block4837=true := by decide +kernel
theorem rawFrame00Block4837_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block4837=true := adjacent_block_sound 0 (by decide) rawFrame00Block4837 rawFrame00Block4837_adjacent_checked
theorem rawFrame00Block4837_size_checked : (rawFrame00Block4837.size==256)=true := by decide +kernel
theorem rawFrame00Block4837_boundary_checked : decide (rawFrame00Block4836[rawFrame00Block4836.size-1]!.singletonWord < rawFrame00Block4837[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block4837_checked

theorem rawFrame00Block4838_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block4838=true := by decide +kernel
theorem rawFrame00Block4838_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block4838=true := adjacent_block_sound 0 (by decide) rawFrame00Block4838 rawFrame00Block4838_adjacent_checked
theorem rawFrame00Block4838_size_checked : (rawFrame00Block4838.size==256)=true := by decide +kernel
theorem rawFrame00Block4838_boundary_checked : decide (rawFrame00Block4837[rawFrame00Block4837.size-1]!.singletonWord < rawFrame00Block4838[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block4838_checked

theorem rawFrame00Block4839_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block4839=true := by decide +kernel
theorem rawFrame00Block4839_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block4839=true := adjacent_block_sound 0 (by decide) rawFrame00Block4839 rawFrame00Block4839_adjacent_checked
theorem rawFrame00Block4839_size_checked : (rawFrame00Block4839.size==256)=true := by decide +kernel
theorem rawFrame00Block4839_boundary_checked : decide (rawFrame00Block4838[rawFrame00Block4838.size-1]!.singletonWord < rawFrame00Block4839[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block4839_checked

theorem rawFrame00Block4840_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block4840=true := by decide +kernel
theorem rawFrame00Block4840_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block4840=true := adjacent_block_sound 0 (by decide) rawFrame00Block4840 rawFrame00Block4840_adjacent_checked
theorem rawFrame00Block4840_size_checked : (rawFrame00Block4840.size==256)=true := by decide +kernel
theorem rawFrame00Block4840_boundary_checked : decide (rawFrame00Block4839[rawFrame00Block4839.size-1]!.singletonWord < rawFrame00Block4840[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block4840_checked

theorem rawFrame00Block4841_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block4841=true := by decide +kernel
theorem rawFrame00Block4841_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block4841=true := adjacent_block_sound 0 (by decide) rawFrame00Block4841 rawFrame00Block4841_adjacent_checked
theorem rawFrame00Block4841_size_checked : (rawFrame00Block4841.size==256)=true := by decide +kernel
theorem rawFrame00Block4841_boundary_checked : decide (rawFrame00Block4840[rawFrame00Block4840.size-1]!.singletonWord < rawFrame00Block4841[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block4841_checked

theorem rawFrame00Block4842_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block4842=true := by decide +kernel
theorem rawFrame00Block4842_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block4842=true := adjacent_block_sound 0 (by decide) rawFrame00Block4842 rawFrame00Block4842_adjacent_checked
theorem rawFrame00Block4842_size_checked : (rawFrame00Block4842.size==256)=true := by decide +kernel
theorem rawFrame00Block4842_boundary_checked : decide (rawFrame00Block4841[rawFrame00Block4841.size-1]!.singletonWord < rawFrame00Block4842[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block4842_checked

theorem rawFrame00Block4843_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block4843=true := by decide +kernel
theorem rawFrame00Block4843_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block4843=true := adjacent_block_sound 0 (by decide) rawFrame00Block4843 rawFrame00Block4843_adjacent_checked
theorem rawFrame00Block4843_size_checked : (rawFrame00Block4843.size==256)=true := by decide +kernel
theorem rawFrame00Block4843_boundary_checked : decide (rawFrame00Block4842[rawFrame00Block4842.size-1]!.singletonWord < rawFrame00Block4843[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block4843_checked

theorem rawFrame00Block4844_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block4844=true := by decide +kernel
theorem rawFrame00Block4844_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block4844=true := adjacent_block_sound 0 (by decide) rawFrame00Block4844 rawFrame00Block4844_adjacent_checked
theorem rawFrame00Block4844_size_checked : (rawFrame00Block4844.size==256)=true := by decide +kernel
theorem rawFrame00Block4844_boundary_checked : decide (rawFrame00Block4843[rawFrame00Block4843.size-1]!.singletonWord < rawFrame00Block4844[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block4844_checked

theorem rawFrame00Block4845_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block4845=true := by decide +kernel
theorem rawFrame00Block4845_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block4845=true := adjacent_block_sound 0 (by decide) rawFrame00Block4845 rawFrame00Block4845_adjacent_checked
theorem rawFrame00Block4845_size_checked : (rawFrame00Block4845.size==256)=true := by decide +kernel
theorem rawFrame00Block4845_boundary_checked : decide (rawFrame00Block4844[rawFrame00Block4844.size-1]!.singletonWord < rawFrame00Block4845[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block4845_checked

theorem rawFrame00Block4846_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block4846=true := by decide +kernel
theorem rawFrame00Block4846_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block4846=true := adjacent_block_sound 0 (by decide) rawFrame00Block4846 rawFrame00Block4846_adjacent_checked
theorem rawFrame00Block4846_size_checked : (rawFrame00Block4846.size==256)=true := by decide +kernel
theorem rawFrame00Block4846_boundary_checked : decide (rawFrame00Block4845[rawFrame00Block4845.size-1]!.singletonWord < rawFrame00Block4846[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block4846_checked

theorem rawFrame00Block4847_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block4847=true := by decide +kernel
theorem rawFrame00Block4847_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block4847=true := adjacent_block_sound 0 (by decide) rawFrame00Block4847 rawFrame00Block4847_adjacent_checked
theorem rawFrame00Block4847_size_checked : (rawFrame00Block4847.size==256)=true := by decide +kernel
theorem rawFrame00Block4847_boundary_checked : decide (rawFrame00Block4846[rawFrame00Block4846.size-1]!.singletonWord < rawFrame00Block4847[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block4847_checked

theorem rawFrame00Block4848_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block4848=true := by decide +kernel
theorem rawFrame00Block4848_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block4848=true := adjacent_block_sound 0 (by decide) rawFrame00Block4848 rawFrame00Block4848_adjacent_checked
theorem rawFrame00Block4848_size_checked : (rawFrame00Block4848.size==256)=true := by decide +kernel
theorem rawFrame00Block4848_boundary_checked : decide (rawFrame00Block4847[rawFrame00Block4847.size-1]!.singletonWord < rawFrame00Block4848[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block4848_checked

theorem rawFrame00Block4849_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block4849=true := by decide +kernel
theorem rawFrame00Block4849_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block4849=true := adjacent_block_sound 0 (by decide) rawFrame00Block4849 rawFrame00Block4849_adjacent_checked
theorem rawFrame00Block4849_size_checked : (rawFrame00Block4849.size==256)=true := by decide +kernel
theorem rawFrame00Block4849_boundary_checked : decide (rawFrame00Block4848[rawFrame00Block4848.size-1]!.singletonWord < rawFrame00Block4849[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block4849_checked

theorem rawFrame00Block4850_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block4850=true := by decide +kernel
theorem rawFrame00Block4850_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block4850=true := adjacent_block_sound 0 (by decide) rawFrame00Block4850 rawFrame00Block4850_adjacent_checked
theorem rawFrame00Block4850_size_checked : (rawFrame00Block4850.size==256)=true := by decide +kernel
theorem rawFrame00Block4850_boundary_checked : decide (rawFrame00Block4849[rawFrame00Block4849.size-1]!.singletonWord < rawFrame00Block4850[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block4850_checked

theorem rawFrame00Block4851_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block4851=true := by decide +kernel
theorem rawFrame00Block4851_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block4851=true := adjacent_block_sound 0 (by decide) rawFrame00Block4851 rawFrame00Block4851_adjacent_checked
theorem rawFrame00Block4851_size_checked : (rawFrame00Block4851.size==256)=true := by decide +kernel
theorem rawFrame00Block4851_boundary_checked : decide (rawFrame00Block4850[rawFrame00Block4850.size-1]!.singletonWord < rawFrame00Block4851[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block4851_checked

theorem rawFrame00Block4852_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block4852=true := by decide +kernel
theorem rawFrame00Block4852_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block4852=true := adjacent_block_sound 0 (by decide) rawFrame00Block4852 rawFrame00Block4852_adjacent_checked
theorem rawFrame00Block4852_size_checked : (rawFrame00Block4852.size==256)=true := by decide +kernel
theorem rawFrame00Block4852_boundary_checked : decide (rawFrame00Block4851[rawFrame00Block4851.size-1]!.singletonWord < rawFrame00Block4852[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block4852_checked

theorem rawFrame00Block4853_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block4853=true := by decide +kernel
theorem rawFrame00Block4853_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block4853=true := adjacent_block_sound 0 (by decide) rawFrame00Block4853 rawFrame00Block4853_adjacent_checked
theorem rawFrame00Block4853_size_checked : (rawFrame00Block4853.size==256)=true := by decide +kernel
theorem rawFrame00Block4853_boundary_checked : decide (rawFrame00Block4852[rawFrame00Block4852.size-1]!.singletonWord < rawFrame00Block4853[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block4853_checked

theorem rawFrame00Block4854_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block4854=true := by decide +kernel
theorem rawFrame00Block4854_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block4854=true := adjacent_block_sound 0 (by decide) rawFrame00Block4854 rawFrame00Block4854_adjacent_checked
theorem rawFrame00Block4854_size_checked : (rawFrame00Block4854.size==256)=true := by decide +kernel
theorem rawFrame00Block4854_boundary_checked : decide (rawFrame00Block4853[rawFrame00Block4853.size-1]!.singletonWord < rawFrame00Block4854[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block4854_checked

theorem rawFrame00Block4855_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block4855=true := by decide +kernel
theorem rawFrame00Block4855_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block4855=true := adjacent_block_sound 0 (by decide) rawFrame00Block4855 rawFrame00Block4855_adjacent_checked
theorem rawFrame00Block4855_size_checked : (rawFrame00Block4855.size==256)=true := by decide +kernel
theorem rawFrame00Block4855_boundary_checked : decide (rawFrame00Block4854[rawFrame00Block4854.size-1]!.singletonWord < rawFrame00Block4855[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block4855_checked

theorem rawFrame00Block4856_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block4856=true := by decide +kernel
theorem rawFrame00Block4856_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block4856=true := adjacent_block_sound 0 (by decide) rawFrame00Block4856 rawFrame00Block4856_adjacent_checked
theorem rawFrame00Block4856_size_checked : (rawFrame00Block4856.size==256)=true := by decide +kernel
theorem rawFrame00Block4856_boundary_checked : decide (rawFrame00Block4855[rawFrame00Block4855.size-1]!.singletonWord < rawFrame00Block4856[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block4856_checked

theorem rawFrame00Block4857_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block4857=true := by decide +kernel
theorem rawFrame00Block4857_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block4857=true := adjacent_block_sound 0 (by decide) rawFrame00Block4857 rawFrame00Block4857_adjacent_checked
theorem rawFrame00Block4857_size_checked : (rawFrame00Block4857.size==256)=true := by decide +kernel
theorem rawFrame00Block4857_boundary_checked : decide (rawFrame00Block4856[rawFrame00Block4856.size-1]!.singletonWord < rawFrame00Block4857[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block4857_checked

theorem rawFrame00Block4858_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block4858=true := by decide +kernel
theorem rawFrame00Block4858_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block4858=true := adjacent_block_sound 0 (by decide) rawFrame00Block4858 rawFrame00Block4858_adjacent_checked
theorem rawFrame00Block4858_size_checked : (rawFrame00Block4858.size==256)=true := by decide +kernel
theorem rawFrame00Block4858_boundary_checked : decide (rawFrame00Block4857[rawFrame00Block4857.size-1]!.singletonWord < rawFrame00Block4858[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block4858_checked

theorem rawFrame00Block4859_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block4859=true := by decide +kernel
theorem rawFrame00Block4859_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block4859=true := adjacent_block_sound 0 (by decide) rawFrame00Block4859 rawFrame00Block4859_adjacent_checked
theorem rawFrame00Block4859_size_checked : (rawFrame00Block4859.size==256)=true := by decide +kernel
theorem rawFrame00Block4859_boundary_checked : decide (rawFrame00Block4858[rawFrame00Block4858.size-1]!.singletonWord < rawFrame00Block4859[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block4859_checked

theorem rawFrame00Block4860_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block4860=true := by decide +kernel
theorem rawFrame00Block4860_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block4860=true := adjacent_block_sound 0 (by decide) rawFrame00Block4860 rawFrame00Block4860_adjacent_checked
theorem rawFrame00Block4860_size_checked : (rawFrame00Block4860.size==256)=true := by decide +kernel
theorem rawFrame00Block4860_boundary_checked : decide (rawFrame00Block4859[rawFrame00Block4859.size-1]!.singletonWord < rawFrame00Block4860[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block4860_checked

theorem rawFrame00Block4861_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block4861=true := by decide +kernel
theorem rawFrame00Block4861_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block4861=true := adjacent_block_sound 0 (by decide) rawFrame00Block4861 rawFrame00Block4861_adjacent_checked
theorem rawFrame00Block4861_size_checked : (rawFrame00Block4861.size==256)=true := by decide +kernel
theorem rawFrame00Block4861_boundary_checked : decide (rawFrame00Block4860[rawFrame00Block4860.size-1]!.singletonWord < rawFrame00Block4861[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block4861_checked

theorem rawFrame00Block4862_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block4862=true := by decide +kernel
theorem rawFrame00Block4862_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block4862=true := adjacent_block_sound 0 (by decide) rawFrame00Block4862 rawFrame00Block4862_adjacent_checked
theorem rawFrame00Block4862_size_checked : (rawFrame00Block4862.size==256)=true := by decide +kernel
theorem rawFrame00Block4862_boundary_checked : decide (rawFrame00Block4861[rawFrame00Block4861.size-1]!.singletonWord < rawFrame00Block4862[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block4862_checked

theorem rawFrame00Block4863_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block4863=true := by decide +kernel
theorem rawFrame00Block4863_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block4863=true := adjacent_block_sound 0 (by decide) rawFrame00Block4863 rawFrame00Block4863_adjacent_checked
theorem rawFrame00Block4863_size_checked : (rawFrame00Block4863.size==256)=true := by decide +kernel
theorem rawFrame00Block4863_boundary_checked : decide (rawFrame00Block4862[rawFrame00Block4862.size-1]!.singletonWord < rawFrame00Block4863[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block4863_checked

end TanukiP62.RawSyndromeCover.CertificateData
