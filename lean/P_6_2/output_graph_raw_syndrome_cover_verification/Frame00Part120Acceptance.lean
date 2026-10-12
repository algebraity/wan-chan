import P_6_2.output_graph_raw_syndrome_cover_verification.Frame00Part120
import P_6_2.output_graph_raw_syndrome_cover_verification.Frames
import P_6_2.output_graph_raw_syndrome_cover_verification.NormalizedTargets
import P_6_2.output_graph_raw_syndrome_cover_verification.Checks
import P_6_2.output_graph_raw_syndrome_cover_verification.AdjacentListEvaluation
import P_6_2.output_graph_raw_syndrome_cover_verification.Frame00Part119
namespace TanukiP62.RawSyndromeCover.CertificateData
open CoordinateSwapEvaluation
set_option maxHeartbeats 0
set_option maxRecDepth 100000

theorem rawFrame00Block3840_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block3840=true := by decide +kernel
theorem rawFrame00Block3840_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block3840=true := adjacent_block_sound 0 (by decide) rawFrame00Block3840 rawFrame00Block3840_adjacent_checked
theorem rawFrame00Block3840_size_checked : (rawFrame00Block3840.size==256)=true := by decide +kernel
theorem rawFrame00Block3840_boundary_checked : decide (rawFrame00Block3839[rawFrame00Block3839.size-1]!.singletonWord < rawFrame00Block3840[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block3840_checked

theorem rawFrame00Block3841_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block3841=true := by decide +kernel
theorem rawFrame00Block3841_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block3841=true := adjacent_block_sound 0 (by decide) rawFrame00Block3841 rawFrame00Block3841_adjacent_checked
theorem rawFrame00Block3841_size_checked : (rawFrame00Block3841.size==256)=true := by decide +kernel
theorem rawFrame00Block3841_boundary_checked : decide (rawFrame00Block3840[rawFrame00Block3840.size-1]!.singletonWord < rawFrame00Block3841[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block3841_checked

theorem rawFrame00Block3842_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block3842=true := by decide +kernel
theorem rawFrame00Block3842_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block3842=true := adjacent_block_sound 0 (by decide) rawFrame00Block3842 rawFrame00Block3842_adjacent_checked
theorem rawFrame00Block3842_size_checked : (rawFrame00Block3842.size==256)=true := by decide +kernel
theorem rawFrame00Block3842_boundary_checked : decide (rawFrame00Block3841[rawFrame00Block3841.size-1]!.singletonWord < rawFrame00Block3842[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block3842_checked

theorem rawFrame00Block3843_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block3843=true := by decide +kernel
theorem rawFrame00Block3843_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block3843=true := adjacent_block_sound 0 (by decide) rawFrame00Block3843 rawFrame00Block3843_adjacent_checked
theorem rawFrame00Block3843_size_checked : (rawFrame00Block3843.size==256)=true := by decide +kernel
theorem rawFrame00Block3843_boundary_checked : decide (rawFrame00Block3842[rawFrame00Block3842.size-1]!.singletonWord < rawFrame00Block3843[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block3843_checked

theorem rawFrame00Block3844_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block3844=true := by decide +kernel
theorem rawFrame00Block3844_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block3844=true := adjacent_block_sound 0 (by decide) rawFrame00Block3844 rawFrame00Block3844_adjacent_checked
theorem rawFrame00Block3844_size_checked : (rawFrame00Block3844.size==256)=true := by decide +kernel
theorem rawFrame00Block3844_boundary_checked : decide (rawFrame00Block3843[rawFrame00Block3843.size-1]!.singletonWord < rawFrame00Block3844[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block3844_checked

theorem rawFrame00Block3845_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block3845=true := by decide +kernel
theorem rawFrame00Block3845_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block3845=true := adjacent_block_sound 0 (by decide) rawFrame00Block3845 rawFrame00Block3845_adjacent_checked
theorem rawFrame00Block3845_size_checked : (rawFrame00Block3845.size==256)=true := by decide +kernel
theorem rawFrame00Block3845_boundary_checked : decide (rawFrame00Block3844[rawFrame00Block3844.size-1]!.singletonWord < rawFrame00Block3845[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block3845_checked

theorem rawFrame00Block3846_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block3846=true := by decide +kernel
theorem rawFrame00Block3846_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block3846=true := adjacent_block_sound 0 (by decide) rawFrame00Block3846 rawFrame00Block3846_adjacent_checked
theorem rawFrame00Block3846_size_checked : (rawFrame00Block3846.size==256)=true := by decide +kernel
theorem rawFrame00Block3846_boundary_checked : decide (rawFrame00Block3845[rawFrame00Block3845.size-1]!.singletonWord < rawFrame00Block3846[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block3846_checked

theorem rawFrame00Block3847_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block3847=true := by decide +kernel
theorem rawFrame00Block3847_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block3847=true := adjacent_block_sound 0 (by decide) rawFrame00Block3847 rawFrame00Block3847_adjacent_checked
theorem rawFrame00Block3847_size_checked : (rawFrame00Block3847.size==256)=true := by decide +kernel
theorem rawFrame00Block3847_boundary_checked : decide (rawFrame00Block3846[rawFrame00Block3846.size-1]!.singletonWord < rawFrame00Block3847[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block3847_checked

theorem rawFrame00Block3848_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block3848=true := by decide +kernel
theorem rawFrame00Block3848_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block3848=true := adjacent_block_sound 0 (by decide) rawFrame00Block3848 rawFrame00Block3848_adjacent_checked
theorem rawFrame00Block3848_size_checked : (rawFrame00Block3848.size==256)=true := by decide +kernel
theorem rawFrame00Block3848_boundary_checked : decide (rawFrame00Block3847[rawFrame00Block3847.size-1]!.singletonWord < rawFrame00Block3848[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block3848_checked

theorem rawFrame00Block3849_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block3849=true := by decide +kernel
theorem rawFrame00Block3849_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block3849=true := adjacent_block_sound 0 (by decide) rawFrame00Block3849 rawFrame00Block3849_adjacent_checked
theorem rawFrame00Block3849_size_checked : (rawFrame00Block3849.size==256)=true := by decide +kernel
theorem rawFrame00Block3849_boundary_checked : decide (rawFrame00Block3848[rawFrame00Block3848.size-1]!.singletonWord < rawFrame00Block3849[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block3849_checked

theorem rawFrame00Block3850_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block3850=true := by decide +kernel
theorem rawFrame00Block3850_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block3850=true := adjacent_block_sound 0 (by decide) rawFrame00Block3850 rawFrame00Block3850_adjacent_checked
theorem rawFrame00Block3850_size_checked : (rawFrame00Block3850.size==256)=true := by decide +kernel
theorem rawFrame00Block3850_boundary_checked : decide (rawFrame00Block3849[rawFrame00Block3849.size-1]!.singletonWord < rawFrame00Block3850[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block3850_checked

theorem rawFrame00Block3851_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block3851=true := by decide +kernel
theorem rawFrame00Block3851_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block3851=true := adjacent_block_sound 0 (by decide) rawFrame00Block3851 rawFrame00Block3851_adjacent_checked
theorem rawFrame00Block3851_size_checked : (rawFrame00Block3851.size==256)=true := by decide +kernel
theorem rawFrame00Block3851_boundary_checked : decide (rawFrame00Block3850[rawFrame00Block3850.size-1]!.singletonWord < rawFrame00Block3851[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block3851_checked

theorem rawFrame00Block3852_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block3852=true := by decide +kernel
theorem rawFrame00Block3852_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block3852=true := adjacent_block_sound 0 (by decide) rawFrame00Block3852 rawFrame00Block3852_adjacent_checked
theorem rawFrame00Block3852_size_checked : (rawFrame00Block3852.size==256)=true := by decide +kernel
theorem rawFrame00Block3852_boundary_checked : decide (rawFrame00Block3851[rawFrame00Block3851.size-1]!.singletonWord < rawFrame00Block3852[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block3852_checked

theorem rawFrame00Block3853_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block3853=true := by decide +kernel
theorem rawFrame00Block3853_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block3853=true := adjacent_block_sound 0 (by decide) rawFrame00Block3853 rawFrame00Block3853_adjacent_checked
theorem rawFrame00Block3853_size_checked : (rawFrame00Block3853.size==256)=true := by decide +kernel
theorem rawFrame00Block3853_boundary_checked : decide (rawFrame00Block3852[rawFrame00Block3852.size-1]!.singletonWord < rawFrame00Block3853[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block3853_checked

theorem rawFrame00Block3854_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block3854=true := by decide +kernel
theorem rawFrame00Block3854_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block3854=true := adjacent_block_sound 0 (by decide) rawFrame00Block3854 rawFrame00Block3854_adjacent_checked
theorem rawFrame00Block3854_size_checked : (rawFrame00Block3854.size==256)=true := by decide +kernel
theorem rawFrame00Block3854_boundary_checked : decide (rawFrame00Block3853[rawFrame00Block3853.size-1]!.singletonWord < rawFrame00Block3854[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block3854_checked

theorem rawFrame00Block3855_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block3855=true := by decide +kernel
theorem rawFrame00Block3855_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block3855=true := adjacent_block_sound 0 (by decide) rawFrame00Block3855 rawFrame00Block3855_adjacent_checked
theorem rawFrame00Block3855_size_checked : (rawFrame00Block3855.size==256)=true := by decide +kernel
theorem rawFrame00Block3855_boundary_checked : decide (rawFrame00Block3854[rawFrame00Block3854.size-1]!.singletonWord < rawFrame00Block3855[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block3855_checked

theorem rawFrame00Block3856_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block3856=true := by decide +kernel
theorem rawFrame00Block3856_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block3856=true := adjacent_block_sound 0 (by decide) rawFrame00Block3856 rawFrame00Block3856_adjacent_checked
theorem rawFrame00Block3856_size_checked : (rawFrame00Block3856.size==256)=true := by decide +kernel
theorem rawFrame00Block3856_boundary_checked : decide (rawFrame00Block3855[rawFrame00Block3855.size-1]!.singletonWord < rawFrame00Block3856[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block3856_checked

theorem rawFrame00Block3857_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block3857=true := by decide +kernel
theorem rawFrame00Block3857_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block3857=true := adjacent_block_sound 0 (by decide) rawFrame00Block3857 rawFrame00Block3857_adjacent_checked
theorem rawFrame00Block3857_size_checked : (rawFrame00Block3857.size==256)=true := by decide +kernel
theorem rawFrame00Block3857_boundary_checked : decide (rawFrame00Block3856[rawFrame00Block3856.size-1]!.singletonWord < rawFrame00Block3857[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block3857_checked

theorem rawFrame00Block3858_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block3858=true := by decide +kernel
theorem rawFrame00Block3858_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block3858=true := adjacent_block_sound 0 (by decide) rawFrame00Block3858 rawFrame00Block3858_adjacent_checked
theorem rawFrame00Block3858_size_checked : (rawFrame00Block3858.size==256)=true := by decide +kernel
theorem rawFrame00Block3858_boundary_checked : decide (rawFrame00Block3857[rawFrame00Block3857.size-1]!.singletonWord < rawFrame00Block3858[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block3858_checked

theorem rawFrame00Block3859_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block3859=true := by decide +kernel
theorem rawFrame00Block3859_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block3859=true := adjacent_block_sound 0 (by decide) rawFrame00Block3859 rawFrame00Block3859_adjacent_checked
theorem rawFrame00Block3859_size_checked : (rawFrame00Block3859.size==256)=true := by decide +kernel
theorem rawFrame00Block3859_boundary_checked : decide (rawFrame00Block3858[rawFrame00Block3858.size-1]!.singletonWord < rawFrame00Block3859[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block3859_checked

theorem rawFrame00Block3860_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block3860=true := by decide +kernel
theorem rawFrame00Block3860_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block3860=true := adjacent_block_sound 0 (by decide) rawFrame00Block3860 rawFrame00Block3860_adjacent_checked
theorem rawFrame00Block3860_size_checked : (rawFrame00Block3860.size==256)=true := by decide +kernel
theorem rawFrame00Block3860_boundary_checked : decide (rawFrame00Block3859[rawFrame00Block3859.size-1]!.singletonWord < rawFrame00Block3860[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block3860_checked

theorem rawFrame00Block3861_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block3861=true := by decide +kernel
theorem rawFrame00Block3861_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block3861=true := adjacent_block_sound 0 (by decide) rawFrame00Block3861 rawFrame00Block3861_adjacent_checked
theorem rawFrame00Block3861_size_checked : (rawFrame00Block3861.size==256)=true := by decide +kernel
theorem rawFrame00Block3861_boundary_checked : decide (rawFrame00Block3860[rawFrame00Block3860.size-1]!.singletonWord < rawFrame00Block3861[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block3861_checked

theorem rawFrame00Block3862_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block3862=true := by decide +kernel
theorem rawFrame00Block3862_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block3862=true := adjacent_block_sound 0 (by decide) rawFrame00Block3862 rawFrame00Block3862_adjacent_checked
theorem rawFrame00Block3862_size_checked : (rawFrame00Block3862.size==256)=true := by decide +kernel
theorem rawFrame00Block3862_boundary_checked : decide (rawFrame00Block3861[rawFrame00Block3861.size-1]!.singletonWord < rawFrame00Block3862[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block3862_checked

theorem rawFrame00Block3863_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block3863=true := by decide +kernel
theorem rawFrame00Block3863_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block3863=true := adjacent_block_sound 0 (by decide) rawFrame00Block3863 rawFrame00Block3863_adjacent_checked
theorem rawFrame00Block3863_size_checked : (rawFrame00Block3863.size==256)=true := by decide +kernel
theorem rawFrame00Block3863_boundary_checked : decide (rawFrame00Block3862[rawFrame00Block3862.size-1]!.singletonWord < rawFrame00Block3863[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block3863_checked

theorem rawFrame00Block3864_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block3864=true := by decide +kernel
theorem rawFrame00Block3864_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block3864=true := adjacent_block_sound 0 (by decide) rawFrame00Block3864 rawFrame00Block3864_adjacent_checked
theorem rawFrame00Block3864_size_checked : (rawFrame00Block3864.size==256)=true := by decide +kernel
theorem rawFrame00Block3864_boundary_checked : decide (rawFrame00Block3863[rawFrame00Block3863.size-1]!.singletonWord < rawFrame00Block3864[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block3864_checked

theorem rawFrame00Block3865_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block3865=true := by decide +kernel
theorem rawFrame00Block3865_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block3865=true := adjacent_block_sound 0 (by decide) rawFrame00Block3865 rawFrame00Block3865_adjacent_checked
theorem rawFrame00Block3865_size_checked : (rawFrame00Block3865.size==256)=true := by decide +kernel
theorem rawFrame00Block3865_boundary_checked : decide (rawFrame00Block3864[rawFrame00Block3864.size-1]!.singletonWord < rawFrame00Block3865[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block3865_checked

theorem rawFrame00Block3866_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block3866=true := by decide +kernel
theorem rawFrame00Block3866_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block3866=true := adjacent_block_sound 0 (by decide) rawFrame00Block3866 rawFrame00Block3866_adjacent_checked
theorem rawFrame00Block3866_size_checked : (rawFrame00Block3866.size==256)=true := by decide +kernel
theorem rawFrame00Block3866_boundary_checked : decide (rawFrame00Block3865[rawFrame00Block3865.size-1]!.singletonWord < rawFrame00Block3866[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block3866_checked

theorem rawFrame00Block3867_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block3867=true := by decide +kernel
theorem rawFrame00Block3867_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block3867=true := adjacent_block_sound 0 (by decide) rawFrame00Block3867 rawFrame00Block3867_adjacent_checked
theorem rawFrame00Block3867_size_checked : (rawFrame00Block3867.size==256)=true := by decide +kernel
theorem rawFrame00Block3867_boundary_checked : decide (rawFrame00Block3866[rawFrame00Block3866.size-1]!.singletonWord < rawFrame00Block3867[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block3867_checked

theorem rawFrame00Block3868_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block3868=true := by decide +kernel
theorem rawFrame00Block3868_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block3868=true := adjacent_block_sound 0 (by decide) rawFrame00Block3868 rawFrame00Block3868_adjacent_checked
theorem rawFrame00Block3868_size_checked : (rawFrame00Block3868.size==256)=true := by decide +kernel
theorem rawFrame00Block3868_boundary_checked : decide (rawFrame00Block3867[rawFrame00Block3867.size-1]!.singletonWord < rawFrame00Block3868[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block3868_checked

theorem rawFrame00Block3869_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block3869=true := by decide +kernel
theorem rawFrame00Block3869_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block3869=true := adjacent_block_sound 0 (by decide) rawFrame00Block3869 rawFrame00Block3869_adjacent_checked
theorem rawFrame00Block3869_size_checked : (rawFrame00Block3869.size==256)=true := by decide +kernel
theorem rawFrame00Block3869_boundary_checked : decide (rawFrame00Block3868[rawFrame00Block3868.size-1]!.singletonWord < rawFrame00Block3869[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block3869_checked

theorem rawFrame00Block3870_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block3870=true := by decide +kernel
theorem rawFrame00Block3870_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block3870=true := adjacent_block_sound 0 (by decide) rawFrame00Block3870 rawFrame00Block3870_adjacent_checked
theorem rawFrame00Block3870_size_checked : (rawFrame00Block3870.size==256)=true := by decide +kernel
theorem rawFrame00Block3870_boundary_checked : decide (rawFrame00Block3869[rawFrame00Block3869.size-1]!.singletonWord < rawFrame00Block3870[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block3870_checked

theorem rawFrame00Block3871_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block3871=true := by decide +kernel
theorem rawFrame00Block3871_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block3871=true := adjacent_block_sound 0 (by decide) rawFrame00Block3871 rawFrame00Block3871_adjacent_checked
theorem rawFrame00Block3871_size_checked : (rawFrame00Block3871.size==256)=true := by decide +kernel
theorem rawFrame00Block3871_boundary_checked : decide (rawFrame00Block3870[rawFrame00Block3870.size-1]!.singletonWord < rawFrame00Block3871[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block3871_checked

end TanukiP62.RawSyndromeCover.CertificateData
