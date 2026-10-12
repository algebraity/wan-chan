import P_6_2.output_graph_raw_syndrome_cover_verification.Frame00Part153
import P_6_2.output_graph_raw_syndrome_cover_verification.Frames
import P_6_2.output_graph_raw_syndrome_cover_verification.NormalizedTargets
import P_6_2.output_graph_raw_syndrome_cover_verification.Checks
import P_6_2.output_graph_raw_syndrome_cover_verification.AdjacentListEvaluation
import P_6_2.output_graph_raw_syndrome_cover_verification.Frame00Part152
namespace TanukiP62.RawSyndromeCover.CertificateData
open CoordinateSwapEvaluation
set_option maxHeartbeats 0
set_option maxRecDepth 100000

theorem rawFrame00Block4896_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block4896=true := by decide +kernel
theorem rawFrame00Block4896_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block4896=true := adjacent_block_sound 0 (by decide) rawFrame00Block4896 rawFrame00Block4896_adjacent_checked
theorem rawFrame00Block4896_size_checked : (rawFrame00Block4896.size==256)=true := by decide +kernel
theorem rawFrame00Block4896_boundary_checked : decide (rawFrame00Block4895[rawFrame00Block4895.size-1]!.singletonWord < rawFrame00Block4896[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block4896_checked

theorem rawFrame00Block4897_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block4897=true := by decide +kernel
theorem rawFrame00Block4897_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block4897=true := adjacent_block_sound 0 (by decide) rawFrame00Block4897 rawFrame00Block4897_adjacent_checked
theorem rawFrame00Block4897_size_checked : (rawFrame00Block4897.size==256)=true := by decide +kernel
theorem rawFrame00Block4897_boundary_checked : decide (rawFrame00Block4896[rawFrame00Block4896.size-1]!.singletonWord < rawFrame00Block4897[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block4897_checked

theorem rawFrame00Block4898_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block4898=true := by decide +kernel
theorem rawFrame00Block4898_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block4898=true := adjacent_block_sound 0 (by decide) rawFrame00Block4898 rawFrame00Block4898_adjacent_checked
theorem rawFrame00Block4898_size_checked : (rawFrame00Block4898.size==256)=true := by decide +kernel
theorem rawFrame00Block4898_boundary_checked : decide (rawFrame00Block4897[rawFrame00Block4897.size-1]!.singletonWord < rawFrame00Block4898[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block4898_checked

theorem rawFrame00Block4899_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block4899=true := by decide +kernel
theorem rawFrame00Block4899_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block4899=true := adjacent_block_sound 0 (by decide) rawFrame00Block4899 rawFrame00Block4899_adjacent_checked
theorem rawFrame00Block4899_size_checked : (rawFrame00Block4899.size==256)=true := by decide +kernel
theorem rawFrame00Block4899_boundary_checked : decide (rawFrame00Block4898[rawFrame00Block4898.size-1]!.singletonWord < rawFrame00Block4899[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block4899_checked

theorem rawFrame00Block4900_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block4900=true := by decide +kernel
theorem rawFrame00Block4900_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block4900=true := adjacent_block_sound 0 (by decide) rawFrame00Block4900 rawFrame00Block4900_adjacent_checked
theorem rawFrame00Block4900_size_checked : (rawFrame00Block4900.size==256)=true := by decide +kernel
theorem rawFrame00Block4900_boundary_checked : decide (rawFrame00Block4899[rawFrame00Block4899.size-1]!.singletonWord < rawFrame00Block4900[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block4900_checked

theorem rawFrame00Block4901_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block4901=true := by decide +kernel
theorem rawFrame00Block4901_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block4901=true := adjacent_block_sound 0 (by decide) rawFrame00Block4901 rawFrame00Block4901_adjacent_checked
theorem rawFrame00Block4901_size_checked : (rawFrame00Block4901.size==256)=true := by decide +kernel
theorem rawFrame00Block4901_boundary_checked : decide (rawFrame00Block4900[rawFrame00Block4900.size-1]!.singletonWord < rawFrame00Block4901[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block4901_checked

theorem rawFrame00Block4902_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block4902=true := by decide +kernel
theorem rawFrame00Block4902_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block4902=true := adjacent_block_sound 0 (by decide) rawFrame00Block4902 rawFrame00Block4902_adjacent_checked
theorem rawFrame00Block4902_size_checked : (rawFrame00Block4902.size==256)=true := by decide +kernel
theorem rawFrame00Block4902_boundary_checked : decide (rawFrame00Block4901[rawFrame00Block4901.size-1]!.singletonWord < rawFrame00Block4902[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block4902_checked

theorem rawFrame00Block4903_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block4903=true := by decide +kernel
theorem rawFrame00Block4903_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block4903=true := adjacent_block_sound 0 (by decide) rawFrame00Block4903 rawFrame00Block4903_adjacent_checked
theorem rawFrame00Block4903_size_checked : (rawFrame00Block4903.size==256)=true := by decide +kernel
theorem rawFrame00Block4903_boundary_checked : decide (rawFrame00Block4902[rawFrame00Block4902.size-1]!.singletonWord < rawFrame00Block4903[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block4903_checked

theorem rawFrame00Block4904_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block4904=true := by decide +kernel
theorem rawFrame00Block4904_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block4904=true := adjacent_block_sound 0 (by decide) rawFrame00Block4904 rawFrame00Block4904_adjacent_checked
theorem rawFrame00Block4904_size_checked : (rawFrame00Block4904.size==256)=true := by decide +kernel
theorem rawFrame00Block4904_boundary_checked : decide (rawFrame00Block4903[rawFrame00Block4903.size-1]!.singletonWord < rawFrame00Block4904[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block4904_checked

theorem rawFrame00Block4905_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block4905=true := by decide +kernel
theorem rawFrame00Block4905_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block4905=true := adjacent_block_sound 0 (by decide) rawFrame00Block4905 rawFrame00Block4905_adjacent_checked
theorem rawFrame00Block4905_size_checked : (rawFrame00Block4905.size==256)=true := by decide +kernel
theorem rawFrame00Block4905_boundary_checked : decide (rawFrame00Block4904[rawFrame00Block4904.size-1]!.singletonWord < rawFrame00Block4905[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block4905_checked

theorem rawFrame00Block4906_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block4906=true := by decide +kernel
theorem rawFrame00Block4906_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block4906=true := adjacent_block_sound 0 (by decide) rawFrame00Block4906 rawFrame00Block4906_adjacent_checked
theorem rawFrame00Block4906_size_checked : (rawFrame00Block4906.size==256)=true := by decide +kernel
theorem rawFrame00Block4906_boundary_checked : decide (rawFrame00Block4905[rawFrame00Block4905.size-1]!.singletonWord < rawFrame00Block4906[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block4906_checked

theorem rawFrame00Block4907_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block4907=true := by decide +kernel
theorem rawFrame00Block4907_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block4907=true := adjacent_block_sound 0 (by decide) rawFrame00Block4907 rawFrame00Block4907_adjacent_checked
theorem rawFrame00Block4907_size_checked : (rawFrame00Block4907.size==256)=true := by decide +kernel
theorem rawFrame00Block4907_boundary_checked : decide (rawFrame00Block4906[rawFrame00Block4906.size-1]!.singletonWord < rawFrame00Block4907[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block4907_checked

theorem rawFrame00Block4908_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block4908=true := by decide +kernel
theorem rawFrame00Block4908_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block4908=true := adjacent_block_sound 0 (by decide) rawFrame00Block4908 rawFrame00Block4908_adjacent_checked
theorem rawFrame00Block4908_size_checked : (rawFrame00Block4908.size==256)=true := by decide +kernel
theorem rawFrame00Block4908_boundary_checked : decide (rawFrame00Block4907[rawFrame00Block4907.size-1]!.singletonWord < rawFrame00Block4908[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block4908_checked

theorem rawFrame00Block4909_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block4909=true := by decide +kernel
theorem rawFrame00Block4909_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block4909=true := adjacent_block_sound 0 (by decide) rawFrame00Block4909 rawFrame00Block4909_adjacent_checked
theorem rawFrame00Block4909_size_checked : (rawFrame00Block4909.size==256)=true := by decide +kernel
theorem rawFrame00Block4909_boundary_checked : decide (rawFrame00Block4908[rawFrame00Block4908.size-1]!.singletonWord < rawFrame00Block4909[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block4909_checked

theorem rawFrame00Block4910_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block4910=true := by decide +kernel
theorem rawFrame00Block4910_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block4910=true := adjacent_block_sound 0 (by decide) rawFrame00Block4910 rawFrame00Block4910_adjacent_checked
theorem rawFrame00Block4910_size_checked : (rawFrame00Block4910.size==256)=true := by decide +kernel
theorem rawFrame00Block4910_boundary_checked : decide (rawFrame00Block4909[rawFrame00Block4909.size-1]!.singletonWord < rawFrame00Block4910[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block4910_checked

theorem rawFrame00Block4911_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block4911=true := by decide +kernel
theorem rawFrame00Block4911_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block4911=true := adjacent_block_sound 0 (by decide) rawFrame00Block4911 rawFrame00Block4911_adjacent_checked
theorem rawFrame00Block4911_size_checked : (rawFrame00Block4911.size==256)=true := by decide +kernel
theorem rawFrame00Block4911_boundary_checked : decide (rawFrame00Block4910[rawFrame00Block4910.size-1]!.singletonWord < rawFrame00Block4911[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block4911_checked

theorem rawFrame00Block4912_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block4912=true := by decide +kernel
theorem rawFrame00Block4912_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block4912=true := adjacent_block_sound 0 (by decide) rawFrame00Block4912 rawFrame00Block4912_adjacent_checked
theorem rawFrame00Block4912_size_checked : (rawFrame00Block4912.size==256)=true := by decide +kernel
theorem rawFrame00Block4912_boundary_checked : decide (rawFrame00Block4911[rawFrame00Block4911.size-1]!.singletonWord < rawFrame00Block4912[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block4912_checked

theorem rawFrame00Block4913_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block4913=true := by decide +kernel
theorem rawFrame00Block4913_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block4913=true := adjacent_block_sound 0 (by decide) rawFrame00Block4913 rawFrame00Block4913_adjacent_checked
theorem rawFrame00Block4913_size_checked : (rawFrame00Block4913.size==256)=true := by decide +kernel
theorem rawFrame00Block4913_boundary_checked : decide (rawFrame00Block4912[rawFrame00Block4912.size-1]!.singletonWord < rawFrame00Block4913[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block4913_checked

theorem rawFrame00Block4914_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block4914=true := by decide +kernel
theorem rawFrame00Block4914_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block4914=true := adjacent_block_sound 0 (by decide) rawFrame00Block4914 rawFrame00Block4914_adjacent_checked
theorem rawFrame00Block4914_size_checked : (rawFrame00Block4914.size==256)=true := by decide +kernel
theorem rawFrame00Block4914_boundary_checked : decide (rawFrame00Block4913[rawFrame00Block4913.size-1]!.singletonWord < rawFrame00Block4914[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block4914_checked

theorem rawFrame00Block4915_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block4915=true := by decide +kernel
theorem rawFrame00Block4915_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block4915=true := adjacent_block_sound 0 (by decide) rawFrame00Block4915 rawFrame00Block4915_adjacent_checked
theorem rawFrame00Block4915_size_checked : (rawFrame00Block4915.size==256)=true := by decide +kernel
theorem rawFrame00Block4915_boundary_checked : decide (rawFrame00Block4914[rawFrame00Block4914.size-1]!.singletonWord < rawFrame00Block4915[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block4915_checked

theorem rawFrame00Block4916_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block4916=true := by decide +kernel
theorem rawFrame00Block4916_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block4916=true := adjacent_block_sound 0 (by decide) rawFrame00Block4916 rawFrame00Block4916_adjacent_checked
theorem rawFrame00Block4916_size_checked : (rawFrame00Block4916.size==256)=true := by decide +kernel
theorem rawFrame00Block4916_boundary_checked : decide (rawFrame00Block4915[rawFrame00Block4915.size-1]!.singletonWord < rawFrame00Block4916[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block4916_checked

theorem rawFrame00Block4917_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block4917=true := by decide +kernel
theorem rawFrame00Block4917_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block4917=true := adjacent_block_sound 0 (by decide) rawFrame00Block4917 rawFrame00Block4917_adjacent_checked
theorem rawFrame00Block4917_size_checked : (rawFrame00Block4917.size==256)=true := by decide +kernel
theorem rawFrame00Block4917_boundary_checked : decide (rawFrame00Block4916[rawFrame00Block4916.size-1]!.singletonWord < rawFrame00Block4917[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block4917_checked

theorem rawFrame00Block4918_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block4918=true := by decide +kernel
theorem rawFrame00Block4918_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block4918=true := adjacent_block_sound 0 (by decide) rawFrame00Block4918 rawFrame00Block4918_adjacent_checked
theorem rawFrame00Block4918_size_checked : (rawFrame00Block4918.size==256)=true := by decide +kernel
theorem rawFrame00Block4918_boundary_checked : decide (rawFrame00Block4917[rawFrame00Block4917.size-1]!.singletonWord < rawFrame00Block4918[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block4918_checked

theorem rawFrame00Block4919_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block4919=true := by decide +kernel
theorem rawFrame00Block4919_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block4919=true := adjacent_block_sound 0 (by decide) rawFrame00Block4919 rawFrame00Block4919_adjacent_checked
theorem rawFrame00Block4919_size_checked : (rawFrame00Block4919.size==256)=true := by decide +kernel
theorem rawFrame00Block4919_boundary_checked : decide (rawFrame00Block4918[rawFrame00Block4918.size-1]!.singletonWord < rawFrame00Block4919[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block4919_checked

theorem rawFrame00Block4920_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block4920=true := by decide +kernel
theorem rawFrame00Block4920_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block4920=true := adjacent_block_sound 0 (by decide) rawFrame00Block4920 rawFrame00Block4920_adjacent_checked
theorem rawFrame00Block4920_size_checked : (rawFrame00Block4920.size==256)=true := by decide +kernel
theorem rawFrame00Block4920_boundary_checked : decide (rawFrame00Block4919[rawFrame00Block4919.size-1]!.singletonWord < rawFrame00Block4920[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block4920_checked

theorem rawFrame00Block4921_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block4921=true := by decide +kernel
theorem rawFrame00Block4921_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block4921=true := adjacent_block_sound 0 (by decide) rawFrame00Block4921 rawFrame00Block4921_adjacent_checked
theorem rawFrame00Block4921_size_checked : (rawFrame00Block4921.size==256)=true := by decide +kernel
theorem rawFrame00Block4921_boundary_checked : decide (rawFrame00Block4920[rawFrame00Block4920.size-1]!.singletonWord < rawFrame00Block4921[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block4921_checked

theorem rawFrame00Block4922_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block4922=true := by decide +kernel
theorem rawFrame00Block4922_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block4922=true := adjacent_block_sound 0 (by decide) rawFrame00Block4922 rawFrame00Block4922_adjacent_checked
theorem rawFrame00Block4922_size_checked : (rawFrame00Block4922.size==256)=true := by decide +kernel
theorem rawFrame00Block4922_boundary_checked : decide (rawFrame00Block4921[rawFrame00Block4921.size-1]!.singletonWord < rawFrame00Block4922[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block4922_checked

theorem rawFrame00Block4923_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block4923=true := by decide +kernel
theorem rawFrame00Block4923_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block4923=true := adjacent_block_sound 0 (by decide) rawFrame00Block4923 rawFrame00Block4923_adjacent_checked
theorem rawFrame00Block4923_size_checked : (rawFrame00Block4923.size==256)=true := by decide +kernel
theorem rawFrame00Block4923_boundary_checked : decide (rawFrame00Block4922[rawFrame00Block4922.size-1]!.singletonWord < rawFrame00Block4923[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block4923_checked

theorem rawFrame00Block4924_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block4924=true := by decide +kernel
theorem rawFrame00Block4924_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block4924=true := adjacent_block_sound 0 (by decide) rawFrame00Block4924 rawFrame00Block4924_adjacent_checked
theorem rawFrame00Block4924_size_checked : (rawFrame00Block4924.size==256)=true := by decide +kernel
theorem rawFrame00Block4924_boundary_checked : decide (rawFrame00Block4923[rawFrame00Block4923.size-1]!.singletonWord < rawFrame00Block4924[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block4924_checked

theorem rawFrame00Block4925_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block4925=true := by decide +kernel
theorem rawFrame00Block4925_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block4925=true := adjacent_block_sound 0 (by decide) rawFrame00Block4925 rawFrame00Block4925_adjacent_checked
theorem rawFrame00Block4925_size_checked : (rawFrame00Block4925.size==256)=true := by decide +kernel
theorem rawFrame00Block4925_boundary_checked : decide (rawFrame00Block4924[rawFrame00Block4924.size-1]!.singletonWord < rawFrame00Block4925[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block4925_checked

theorem rawFrame00Block4926_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block4926=true := by decide +kernel
theorem rawFrame00Block4926_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block4926=true := adjacent_block_sound 0 (by decide) rawFrame00Block4926 rawFrame00Block4926_adjacent_checked
theorem rawFrame00Block4926_size_checked : (rawFrame00Block4926.size==256)=true := by decide +kernel
theorem rawFrame00Block4926_boundary_checked : decide (rawFrame00Block4925[rawFrame00Block4925.size-1]!.singletonWord < rawFrame00Block4926[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block4926_checked

theorem rawFrame00Block4927_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block4927=true := by decide +kernel
theorem rawFrame00Block4927_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block4927=true := adjacent_block_sound 0 (by decide) rawFrame00Block4927 rawFrame00Block4927_adjacent_checked
theorem rawFrame00Block4927_size_checked : (rawFrame00Block4927.size==256)=true := by decide +kernel
theorem rawFrame00Block4927_boundary_checked : decide (rawFrame00Block4926[rawFrame00Block4926.size-1]!.singletonWord < rawFrame00Block4927[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block4927_checked

end TanukiP62.RawSyndromeCover.CertificateData
