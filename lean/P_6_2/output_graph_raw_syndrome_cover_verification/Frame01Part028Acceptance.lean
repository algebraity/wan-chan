import P_6_2.output_graph_raw_syndrome_cover_verification.Frame01Part028
import P_6_2.output_graph_raw_syndrome_cover_verification.Frames
import P_6_2.output_graph_raw_syndrome_cover_verification.NormalizedTargets
import P_6_2.output_graph_raw_syndrome_cover_verification.Checks
import P_6_2.output_graph_raw_syndrome_cover_verification.AdjacentListEvaluation
import P_6_2.output_graph_raw_syndrome_cover_verification.Frame01Part027
namespace TanukiP62.RawSyndromeCover.CertificateData
open CoordinateSwapEvaluation
set_option maxHeartbeats 0
set_option maxRecDepth 100000

theorem rawFrame01Block0896_adjacent_checked : adjacentBlockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) (familyProgram 1) rawFrame01Block0896=true := by decide +kernel
theorem rawFrame01Block0896_checked : blockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) rawFrame01Block0896=true := adjacent_block_sound 1 (by decide) rawFrame01Block0896 rawFrame01Block0896_adjacent_checked
theorem rawFrame01Block0896_size_checked : (rawFrame01Block0896.size==256)=true := by decide +kernel
theorem rawFrame01Block0896_boundary_checked : decide (rawFrame01Block0895[rawFrame01Block0895.size-1]!.singletonWord < rawFrame01Block0896[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame01Block0896_checked

theorem rawFrame01Block0897_adjacent_checked : adjacentBlockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) (familyProgram 1) rawFrame01Block0897=true := by decide +kernel
theorem rawFrame01Block0897_checked : blockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) rawFrame01Block0897=true := adjacent_block_sound 1 (by decide) rawFrame01Block0897 rawFrame01Block0897_adjacent_checked
theorem rawFrame01Block0897_size_checked : (rawFrame01Block0897.size==256)=true := by decide +kernel
theorem rawFrame01Block0897_boundary_checked : decide (rawFrame01Block0896[rawFrame01Block0896.size-1]!.singletonWord < rawFrame01Block0897[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame01Block0897_checked

theorem rawFrame01Block0898_adjacent_checked : adjacentBlockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) (familyProgram 1) rawFrame01Block0898=true := by decide +kernel
theorem rawFrame01Block0898_checked : blockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) rawFrame01Block0898=true := adjacent_block_sound 1 (by decide) rawFrame01Block0898 rawFrame01Block0898_adjacent_checked
theorem rawFrame01Block0898_size_checked : (rawFrame01Block0898.size==256)=true := by decide +kernel
theorem rawFrame01Block0898_boundary_checked : decide (rawFrame01Block0897[rawFrame01Block0897.size-1]!.singletonWord < rawFrame01Block0898[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame01Block0898_checked

theorem rawFrame01Block0899_adjacent_checked : adjacentBlockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) (familyProgram 1) rawFrame01Block0899=true := by decide +kernel
theorem rawFrame01Block0899_checked : blockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) rawFrame01Block0899=true := adjacent_block_sound 1 (by decide) rawFrame01Block0899 rawFrame01Block0899_adjacent_checked
theorem rawFrame01Block0899_size_checked : (rawFrame01Block0899.size==256)=true := by decide +kernel
theorem rawFrame01Block0899_boundary_checked : decide (rawFrame01Block0898[rawFrame01Block0898.size-1]!.singletonWord < rawFrame01Block0899[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame01Block0899_checked

theorem rawFrame01Block0900_adjacent_checked : adjacentBlockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) (familyProgram 1) rawFrame01Block0900=true := by decide +kernel
theorem rawFrame01Block0900_checked : blockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) rawFrame01Block0900=true := adjacent_block_sound 1 (by decide) rawFrame01Block0900 rawFrame01Block0900_adjacent_checked
theorem rawFrame01Block0900_size_checked : (rawFrame01Block0900.size==256)=true := by decide +kernel
theorem rawFrame01Block0900_boundary_checked : decide (rawFrame01Block0899[rawFrame01Block0899.size-1]!.singletonWord < rawFrame01Block0900[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame01Block0900_checked

theorem rawFrame01Block0901_adjacent_checked : adjacentBlockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) (familyProgram 1) rawFrame01Block0901=true := by decide +kernel
theorem rawFrame01Block0901_checked : blockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) rawFrame01Block0901=true := adjacent_block_sound 1 (by decide) rawFrame01Block0901 rawFrame01Block0901_adjacent_checked
theorem rawFrame01Block0901_size_checked : (rawFrame01Block0901.size==256)=true := by decide +kernel
theorem rawFrame01Block0901_boundary_checked : decide (rawFrame01Block0900[rawFrame01Block0900.size-1]!.singletonWord < rawFrame01Block0901[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame01Block0901_checked

theorem rawFrame01Block0902_adjacent_checked : adjacentBlockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) (familyProgram 1) rawFrame01Block0902=true := by decide +kernel
theorem rawFrame01Block0902_checked : blockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) rawFrame01Block0902=true := adjacent_block_sound 1 (by decide) rawFrame01Block0902 rawFrame01Block0902_adjacent_checked
theorem rawFrame01Block0902_size_checked : (rawFrame01Block0902.size==256)=true := by decide +kernel
theorem rawFrame01Block0902_boundary_checked : decide (rawFrame01Block0901[rawFrame01Block0901.size-1]!.singletonWord < rawFrame01Block0902[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame01Block0902_checked

theorem rawFrame01Block0903_adjacent_checked : adjacentBlockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) (familyProgram 1) rawFrame01Block0903=true := by decide +kernel
theorem rawFrame01Block0903_checked : blockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) rawFrame01Block0903=true := adjacent_block_sound 1 (by decide) rawFrame01Block0903 rawFrame01Block0903_adjacent_checked
theorem rawFrame01Block0903_size_checked : (rawFrame01Block0903.size==256)=true := by decide +kernel
theorem rawFrame01Block0903_boundary_checked : decide (rawFrame01Block0902[rawFrame01Block0902.size-1]!.singletonWord < rawFrame01Block0903[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame01Block0903_checked

theorem rawFrame01Block0904_adjacent_checked : adjacentBlockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) (familyProgram 1) rawFrame01Block0904=true := by decide +kernel
theorem rawFrame01Block0904_checked : blockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) rawFrame01Block0904=true := adjacent_block_sound 1 (by decide) rawFrame01Block0904 rawFrame01Block0904_adjacent_checked
theorem rawFrame01Block0904_size_checked : (rawFrame01Block0904.size==256)=true := by decide +kernel
theorem rawFrame01Block0904_boundary_checked : decide (rawFrame01Block0903[rawFrame01Block0903.size-1]!.singletonWord < rawFrame01Block0904[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame01Block0904_checked

theorem rawFrame01Block0905_adjacent_checked : adjacentBlockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) (familyProgram 1) rawFrame01Block0905=true := by decide +kernel
theorem rawFrame01Block0905_checked : blockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) rawFrame01Block0905=true := adjacent_block_sound 1 (by decide) rawFrame01Block0905 rawFrame01Block0905_adjacent_checked
theorem rawFrame01Block0905_size_checked : (rawFrame01Block0905.size==256)=true := by decide +kernel
theorem rawFrame01Block0905_boundary_checked : decide (rawFrame01Block0904[rawFrame01Block0904.size-1]!.singletonWord < rawFrame01Block0905[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame01Block0905_checked

theorem rawFrame01Block0906_adjacent_checked : adjacentBlockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) (familyProgram 1) rawFrame01Block0906=true := by decide +kernel
theorem rawFrame01Block0906_checked : blockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) rawFrame01Block0906=true := adjacent_block_sound 1 (by decide) rawFrame01Block0906 rawFrame01Block0906_adjacent_checked
theorem rawFrame01Block0906_size_checked : (rawFrame01Block0906.size==256)=true := by decide +kernel
theorem rawFrame01Block0906_boundary_checked : decide (rawFrame01Block0905[rawFrame01Block0905.size-1]!.singletonWord < rawFrame01Block0906[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame01Block0906_checked

theorem rawFrame01Block0907_adjacent_checked : adjacentBlockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) (familyProgram 1) rawFrame01Block0907=true := by decide +kernel
theorem rawFrame01Block0907_checked : blockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) rawFrame01Block0907=true := adjacent_block_sound 1 (by decide) rawFrame01Block0907 rawFrame01Block0907_adjacent_checked
theorem rawFrame01Block0907_size_checked : (rawFrame01Block0907.size==256)=true := by decide +kernel
theorem rawFrame01Block0907_boundary_checked : decide (rawFrame01Block0906[rawFrame01Block0906.size-1]!.singletonWord < rawFrame01Block0907[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame01Block0907_checked

theorem rawFrame01Block0908_adjacent_checked : adjacentBlockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) (familyProgram 1) rawFrame01Block0908=true := by decide +kernel
theorem rawFrame01Block0908_checked : blockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) rawFrame01Block0908=true := adjacent_block_sound 1 (by decide) rawFrame01Block0908 rawFrame01Block0908_adjacent_checked
theorem rawFrame01Block0908_size_checked : (rawFrame01Block0908.size==256)=true := by decide +kernel
theorem rawFrame01Block0908_boundary_checked : decide (rawFrame01Block0907[rawFrame01Block0907.size-1]!.singletonWord < rawFrame01Block0908[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame01Block0908_checked

theorem rawFrame01Block0909_adjacent_checked : adjacentBlockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) (familyProgram 1) rawFrame01Block0909=true := by decide +kernel
theorem rawFrame01Block0909_checked : blockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) rawFrame01Block0909=true := adjacent_block_sound 1 (by decide) rawFrame01Block0909 rawFrame01Block0909_adjacent_checked
theorem rawFrame01Block0909_size_checked : (rawFrame01Block0909.size==256)=true := by decide +kernel
theorem rawFrame01Block0909_boundary_checked : decide (rawFrame01Block0908[rawFrame01Block0908.size-1]!.singletonWord < rawFrame01Block0909[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame01Block0909_checked

theorem rawFrame01Block0910_adjacent_checked : adjacentBlockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) (familyProgram 1) rawFrame01Block0910=true := by decide +kernel
theorem rawFrame01Block0910_checked : blockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) rawFrame01Block0910=true := adjacent_block_sound 1 (by decide) rawFrame01Block0910 rawFrame01Block0910_adjacent_checked
theorem rawFrame01Block0910_size_checked : (rawFrame01Block0910.size==256)=true := by decide +kernel
theorem rawFrame01Block0910_boundary_checked : decide (rawFrame01Block0909[rawFrame01Block0909.size-1]!.singletonWord < rawFrame01Block0910[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame01Block0910_checked

theorem rawFrame01Block0911_adjacent_checked : adjacentBlockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) (familyProgram 1) rawFrame01Block0911=true := by decide +kernel
theorem rawFrame01Block0911_checked : blockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) rawFrame01Block0911=true := adjacent_block_sound 1 (by decide) rawFrame01Block0911 rawFrame01Block0911_adjacent_checked
theorem rawFrame01Block0911_size_checked : (rawFrame01Block0911.size==256)=true := by decide +kernel
theorem rawFrame01Block0911_boundary_checked : decide (rawFrame01Block0910[rawFrame01Block0910.size-1]!.singletonWord < rawFrame01Block0911[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame01Block0911_checked

theorem rawFrame01Block0912_adjacent_checked : adjacentBlockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) (familyProgram 1) rawFrame01Block0912=true := by decide +kernel
theorem rawFrame01Block0912_checked : blockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) rawFrame01Block0912=true := adjacent_block_sound 1 (by decide) rawFrame01Block0912 rawFrame01Block0912_adjacent_checked
theorem rawFrame01Block0912_size_checked : (rawFrame01Block0912.size==256)=true := by decide +kernel
theorem rawFrame01Block0912_boundary_checked : decide (rawFrame01Block0911[rawFrame01Block0911.size-1]!.singletonWord < rawFrame01Block0912[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame01Block0912_checked

theorem rawFrame01Block0913_adjacent_checked : adjacentBlockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) (familyProgram 1) rawFrame01Block0913=true := by decide +kernel
theorem rawFrame01Block0913_checked : blockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) rawFrame01Block0913=true := adjacent_block_sound 1 (by decide) rawFrame01Block0913 rawFrame01Block0913_adjacent_checked
theorem rawFrame01Block0913_size_checked : (rawFrame01Block0913.size==256)=true := by decide +kernel
theorem rawFrame01Block0913_boundary_checked : decide (rawFrame01Block0912[rawFrame01Block0912.size-1]!.singletonWord < rawFrame01Block0913[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame01Block0913_checked

theorem rawFrame01Block0914_adjacent_checked : adjacentBlockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) (familyProgram 1) rawFrame01Block0914=true := by decide +kernel
theorem rawFrame01Block0914_checked : blockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) rawFrame01Block0914=true := adjacent_block_sound 1 (by decide) rawFrame01Block0914 rawFrame01Block0914_adjacent_checked
theorem rawFrame01Block0914_size_checked : (rawFrame01Block0914.size==256)=true := by decide +kernel
theorem rawFrame01Block0914_boundary_checked : decide (rawFrame01Block0913[rawFrame01Block0913.size-1]!.singletonWord < rawFrame01Block0914[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame01Block0914_checked

theorem rawFrame01Block0915_adjacent_checked : adjacentBlockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) (familyProgram 1) rawFrame01Block0915=true := by decide +kernel
theorem rawFrame01Block0915_checked : blockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) rawFrame01Block0915=true := adjacent_block_sound 1 (by decide) rawFrame01Block0915 rawFrame01Block0915_adjacent_checked
theorem rawFrame01Block0915_size_checked : (rawFrame01Block0915.size==256)=true := by decide +kernel
theorem rawFrame01Block0915_boundary_checked : decide (rawFrame01Block0914[rawFrame01Block0914.size-1]!.singletonWord < rawFrame01Block0915[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame01Block0915_checked

theorem rawFrame01Block0916_adjacent_checked : adjacentBlockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) (familyProgram 1) rawFrame01Block0916=true := by decide +kernel
theorem rawFrame01Block0916_checked : blockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) rawFrame01Block0916=true := adjacent_block_sound 1 (by decide) rawFrame01Block0916 rawFrame01Block0916_adjacent_checked
theorem rawFrame01Block0916_size_checked : (rawFrame01Block0916.size==256)=true := by decide +kernel
theorem rawFrame01Block0916_boundary_checked : decide (rawFrame01Block0915[rawFrame01Block0915.size-1]!.singletonWord < rawFrame01Block0916[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame01Block0916_checked

theorem rawFrame01Block0917_adjacent_checked : adjacentBlockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) (familyProgram 1) rawFrame01Block0917=true := by decide +kernel
theorem rawFrame01Block0917_checked : blockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) rawFrame01Block0917=true := adjacent_block_sound 1 (by decide) rawFrame01Block0917 rawFrame01Block0917_adjacent_checked
theorem rawFrame01Block0917_size_checked : (rawFrame01Block0917.size==256)=true := by decide +kernel
theorem rawFrame01Block0917_boundary_checked : decide (rawFrame01Block0916[rawFrame01Block0916.size-1]!.singletonWord < rawFrame01Block0917[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame01Block0917_checked

theorem rawFrame01Block0918_adjacent_checked : adjacentBlockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) (familyProgram 1) rawFrame01Block0918=true := by decide +kernel
theorem rawFrame01Block0918_checked : blockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) rawFrame01Block0918=true := adjacent_block_sound 1 (by decide) rawFrame01Block0918 rawFrame01Block0918_adjacent_checked
theorem rawFrame01Block0918_size_checked : (rawFrame01Block0918.size==256)=true := by decide +kernel
theorem rawFrame01Block0918_boundary_checked : decide (rawFrame01Block0917[rawFrame01Block0917.size-1]!.singletonWord < rawFrame01Block0918[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame01Block0918_checked

theorem rawFrame01Block0919_adjacent_checked : adjacentBlockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) (familyProgram 1) rawFrame01Block0919=true := by decide +kernel
theorem rawFrame01Block0919_checked : blockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) rawFrame01Block0919=true := adjacent_block_sound 1 (by decide) rawFrame01Block0919 rawFrame01Block0919_adjacent_checked
theorem rawFrame01Block0919_size_checked : (rawFrame01Block0919.size==256)=true := by decide +kernel
theorem rawFrame01Block0919_boundary_checked : decide (rawFrame01Block0918[rawFrame01Block0918.size-1]!.singletonWord < rawFrame01Block0919[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame01Block0919_checked

theorem rawFrame01Block0920_adjacent_checked : adjacentBlockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) (familyProgram 1) rawFrame01Block0920=true := by decide +kernel
theorem rawFrame01Block0920_checked : blockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) rawFrame01Block0920=true := adjacent_block_sound 1 (by decide) rawFrame01Block0920 rawFrame01Block0920_adjacent_checked
theorem rawFrame01Block0920_size_checked : (rawFrame01Block0920.size==256)=true := by decide +kernel
theorem rawFrame01Block0920_boundary_checked : decide (rawFrame01Block0919[rawFrame01Block0919.size-1]!.singletonWord < rawFrame01Block0920[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame01Block0920_checked

theorem rawFrame01Block0921_adjacent_checked : adjacentBlockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) (familyProgram 1) rawFrame01Block0921=true := by decide +kernel
theorem rawFrame01Block0921_checked : blockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) rawFrame01Block0921=true := adjacent_block_sound 1 (by decide) rawFrame01Block0921 rawFrame01Block0921_adjacent_checked
theorem rawFrame01Block0921_size_checked : (rawFrame01Block0921.size==256)=true := by decide +kernel
theorem rawFrame01Block0921_boundary_checked : decide (rawFrame01Block0920[rawFrame01Block0920.size-1]!.singletonWord < rawFrame01Block0921[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame01Block0921_checked

theorem rawFrame01Block0922_adjacent_checked : adjacentBlockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) (familyProgram 1) rawFrame01Block0922=true := by decide +kernel
theorem rawFrame01Block0922_checked : blockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) rawFrame01Block0922=true := adjacent_block_sound 1 (by decide) rawFrame01Block0922 rawFrame01Block0922_adjacent_checked
theorem rawFrame01Block0922_size_checked : (rawFrame01Block0922.size==256)=true := by decide +kernel
theorem rawFrame01Block0922_boundary_checked : decide (rawFrame01Block0921[rawFrame01Block0921.size-1]!.singletonWord < rawFrame01Block0922[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame01Block0922_checked

theorem rawFrame01Block0923_adjacent_checked : adjacentBlockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) (familyProgram 1) rawFrame01Block0923=true := by decide +kernel
theorem rawFrame01Block0923_checked : blockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) rawFrame01Block0923=true := adjacent_block_sound 1 (by decide) rawFrame01Block0923 rawFrame01Block0923_adjacent_checked
theorem rawFrame01Block0923_size_checked : (rawFrame01Block0923.size==256)=true := by decide +kernel
theorem rawFrame01Block0923_boundary_checked : decide (rawFrame01Block0922[rawFrame01Block0922.size-1]!.singletonWord < rawFrame01Block0923[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame01Block0923_checked

theorem rawFrame01Block0924_adjacent_checked : adjacentBlockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) (familyProgram 1) rawFrame01Block0924=true := by decide +kernel
theorem rawFrame01Block0924_checked : blockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) rawFrame01Block0924=true := adjacent_block_sound 1 (by decide) rawFrame01Block0924 rawFrame01Block0924_adjacent_checked
theorem rawFrame01Block0924_size_checked : (rawFrame01Block0924.size==256)=true := by decide +kernel
theorem rawFrame01Block0924_boundary_checked : decide (rawFrame01Block0923[rawFrame01Block0923.size-1]!.singletonWord < rawFrame01Block0924[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame01Block0924_checked

theorem rawFrame01Block0925_adjacent_checked : adjacentBlockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) (familyProgram 1) rawFrame01Block0925=true := by decide +kernel
theorem rawFrame01Block0925_checked : blockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) rawFrame01Block0925=true := adjacent_block_sound 1 (by decide) rawFrame01Block0925 rawFrame01Block0925_adjacent_checked
theorem rawFrame01Block0925_size_checked : (rawFrame01Block0925.size==256)=true := by decide +kernel
theorem rawFrame01Block0925_boundary_checked : decide (rawFrame01Block0924[rawFrame01Block0924.size-1]!.singletonWord < rawFrame01Block0925[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame01Block0925_checked

theorem rawFrame01Block0926_adjacent_checked : adjacentBlockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) (familyProgram 1) rawFrame01Block0926=true := by decide +kernel
theorem rawFrame01Block0926_checked : blockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) rawFrame01Block0926=true := adjacent_block_sound 1 (by decide) rawFrame01Block0926 rawFrame01Block0926_adjacent_checked
theorem rawFrame01Block0926_size_checked : (rawFrame01Block0926.size==256)=true := by decide +kernel
theorem rawFrame01Block0926_boundary_checked : decide (rawFrame01Block0925[rawFrame01Block0925.size-1]!.singletonWord < rawFrame01Block0926[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame01Block0926_checked

theorem rawFrame01Block0927_adjacent_checked : adjacentBlockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) (familyProgram 1) rawFrame01Block0927=true := by decide +kernel
theorem rawFrame01Block0927_checked : blockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) rawFrame01Block0927=true := adjacent_block_sound 1 (by decide) rawFrame01Block0927 rawFrame01Block0927_adjacent_checked
theorem rawFrame01Block0927_size_checked : (rawFrame01Block0927.size==256)=true := by decide +kernel
theorem rawFrame01Block0927_boundary_checked : decide (rawFrame01Block0926[rawFrame01Block0926.size-1]!.singletonWord < rawFrame01Block0927[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame01Block0927_checked

end TanukiP62.RawSyndromeCover.CertificateData
