import P_6_2.output_graph_raw_syndrome_cover_verification.Frame00Part184
import P_6_2.output_graph_raw_syndrome_cover_verification.Frames
import P_6_2.output_graph_raw_syndrome_cover_verification.NormalizedTargets
import P_6_2.output_graph_raw_syndrome_cover_verification.Checks
import P_6_2.output_graph_raw_syndrome_cover_verification.AdjacentListEvaluation
import P_6_2.output_graph_raw_syndrome_cover_verification.Frame00Part183
namespace TanukiP62.RawSyndromeCover.CertificateData
open CoordinateSwapEvaluation
set_option maxHeartbeats 0
set_option maxRecDepth 100000

theorem rawFrame00Block5888_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block5888=true := by decide +kernel
theorem rawFrame00Block5888_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block5888=true := adjacent_block_sound 0 (by decide) rawFrame00Block5888 rawFrame00Block5888_adjacent_checked
theorem rawFrame00Block5888_size_checked : (rawFrame00Block5888.size==256)=true := by decide +kernel
theorem rawFrame00Block5888_boundary_checked : decide (rawFrame00Block5887[rawFrame00Block5887.size-1]!.singletonWord < rawFrame00Block5888[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block5888_checked

theorem rawFrame00Block5889_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block5889=true := by decide +kernel
theorem rawFrame00Block5889_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block5889=true := adjacent_block_sound 0 (by decide) rawFrame00Block5889 rawFrame00Block5889_adjacent_checked
theorem rawFrame00Block5889_size_checked : (rawFrame00Block5889.size==256)=true := by decide +kernel
theorem rawFrame00Block5889_boundary_checked : decide (rawFrame00Block5888[rawFrame00Block5888.size-1]!.singletonWord < rawFrame00Block5889[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block5889_checked

theorem rawFrame00Block5890_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block5890=true := by decide +kernel
theorem rawFrame00Block5890_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block5890=true := adjacent_block_sound 0 (by decide) rawFrame00Block5890 rawFrame00Block5890_adjacent_checked
theorem rawFrame00Block5890_size_checked : (rawFrame00Block5890.size==256)=true := by decide +kernel
theorem rawFrame00Block5890_boundary_checked : decide (rawFrame00Block5889[rawFrame00Block5889.size-1]!.singletonWord < rawFrame00Block5890[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block5890_checked

theorem rawFrame00Block5891_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block5891=true := by decide +kernel
theorem rawFrame00Block5891_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block5891=true := adjacent_block_sound 0 (by decide) rawFrame00Block5891 rawFrame00Block5891_adjacent_checked
theorem rawFrame00Block5891_size_checked : (rawFrame00Block5891.size==256)=true := by decide +kernel
theorem rawFrame00Block5891_boundary_checked : decide (rawFrame00Block5890[rawFrame00Block5890.size-1]!.singletonWord < rawFrame00Block5891[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block5891_checked

theorem rawFrame00Block5892_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block5892=true := by decide +kernel
theorem rawFrame00Block5892_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block5892=true := adjacent_block_sound 0 (by decide) rawFrame00Block5892 rawFrame00Block5892_adjacent_checked
theorem rawFrame00Block5892_size_checked : (rawFrame00Block5892.size==256)=true := by decide +kernel
theorem rawFrame00Block5892_boundary_checked : decide (rawFrame00Block5891[rawFrame00Block5891.size-1]!.singletonWord < rawFrame00Block5892[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block5892_checked

theorem rawFrame00Block5893_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block5893=true := by decide +kernel
theorem rawFrame00Block5893_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block5893=true := adjacent_block_sound 0 (by decide) rawFrame00Block5893 rawFrame00Block5893_adjacent_checked
theorem rawFrame00Block5893_size_checked : (rawFrame00Block5893.size==256)=true := by decide +kernel
theorem rawFrame00Block5893_boundary_checked : decide (rawFrame00Block5892[rawFrame00Block5892.size-1]!.singletonWord < rawFrame00Block5893[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block5893_checked

theorem rawFrame00Block5894_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block5894=true := by decide +kernel
theorem rawFrame00Block5894_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block5894=true := adjacent_block_sound 0 (by decide) rawFrame00Block5894 rawFrame00Block5894_adjacent_checked
theorem rawFrame00Block5894_size_checked : (rawFrame00Block5894.size==256)=true := by decide +kernel
theorem rawFrame00Block5894_boundary_checked : decide (rawFrame00Block5893[rawFrame00Block5893.size-1]!.singletonWord < rawFrame00Block5894[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block5894_checked

theorem rawFrame00Block5895_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block5895=true := by decide +kernel
theorem rawFrame00Block5895_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block5895=true := adjacent_block_sound 0 (by decide) rawFrame00Block5895 rawFrame00Block5895_adjacent_checked
theorem rawFrame00Block5895_size_checked : (rawFrame00Block5895.size==256)=true := by decide +kernel
theorem rawFrame00Block5895_boundary_checked : decide (rawFrame00Block5894[rawFrame00Block5894.size-1]!.singletonWord < rawFrame00Block5895[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block5895_checked

theorem rawFrame00Block5896_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block5896=true := by decide +kernel
theorem rawFrame00Block5896_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block5896=true := adjacent_block_sound 0 (by decide) rawFrame00Block5896 rawFrame00Block5896_adjacent_checked
theorem rawFrame00Block5896_size_checked : (rawFrame00Block5896.size==256)=true := by decide +kernel
theorem rawFrame00Block5896_boundary_checked : decide (rawFrame00Block5895[rawFrame00Block5895.size-1]!.singletonWord < rawFrame00Block5896[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block5896_checked

theorem rawFrame00Block5897_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block5897=true := by decide +kernel
theorem rawFrame00Block5897_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block5897=true := adjacent_block_sound 0 (by decide) rawFrame00Block5897 rawFrame00Block5897_adjacent_checked
theorem rawFrame00Block5897_size_checked : (rawFrame00Block5897.size==256)=true := by decide +kernel
theorem rawFrame00Block5897_boundary_checked : decide (rawFrame00Block5896[rawFrame00Block5896.size-1]!.singletonWord < rawFrame00Block5897[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block5897_checked

theorem rawFrame00Block5898_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block5898=true := by decide +kernel
theorem rawFrame00Block5898_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block5898=true := adjacent_block_sound 0 (by decide) rawFrame00Block5898 rawFrame00Block5898_adjacent_checked
theorem rawFrame00Block5898_size_checked : (rawFrame00Block5898.size==256)=true := by decide +kernel
theorem rawFrame00Block5898_boundary_checked : decide (rawFrame00Block5897[rawFrame00Block5897.size-1]!.singletonWord < rawFrame00Block5898[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block5898_checked

theorem rawFrame00Block5899_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block5899=true := by decide +kernel
theorem rawFrame00Block5899_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block5899=true := adjacent_block_sound 0 (by decide) rawFrame00Block5899 rawFrame00Block5899_adjacent_checked
theorem rawFrame00Block5899_size_checked : (rawFrame00Block5899.size==256)=true := by decide +kernel
theorem rawFrame00Block5899_boundary_checked : decide (rawFrame00Block5898[rawFrame00Block5898.size-1]!.singletonWord < rawFrame00Block5899[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block5899_checked

theorem rawFrame00Block5900_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block5900=true := by decide +kernel
theorem rawFrame00Block5900_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block5900=true := adjacent_block_sound 0 (by decide) rawFrame00Block5900 rawFrame00Block5900_adjacent_checked
theorem rawFrame00Block5900_size_checked : (rawFrame00Block5900.size==256)=true := by decide +kernel
theorem rawFrame00Block5900_boundary_checked : decide (rawFrame00Block5899[rawFrame00Block5899.size-1]!.singletonWord < rawFrame00Block5900[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block5900_checked

theorem rawFrame00Block5901_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block5901=true := by decide +kernel
theorem rawFrame00Block5901_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block5901=true := adjacent_block_sound 0 (by decide) rawFrame00Block5901 rawFrame00Block5901_adjacent_checked
theorem rawFrame00Block5901_size_checked : (rawFrame00Block5901.size==256)=true := by decide +kernel
theorem rawFrame00Block5901_boundary_checked : decide (rawFrame00Block5900[rawFrame00Block5900.size-1]!.singletonWord < rawFrame00Block5901[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block5901_checked

theorem rawFrame00Block5902_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block5902=true := by decide +kernel
theorem rawFrame00Block5902_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block5902=true := adjacent_block_sound 0 (by decide) rawFrame00Block5902 rawFrame00Block5902_adjacent_checked
theorem rawFrame00Block5902_size_checked : (rawFrame00Block5902.size==256)=true := by decide +kernel
theorem rawFrame00Block5902_boundary_checked : decide (rawFrame00Block5901[rawFrame00Block5901.size-1]!.singletonWord < rawFrame00Block5902[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block5902_checked

theorem rawFrame00Block5903_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block5903=true := by decide +kernel
theorem rawFrame00Block5903_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block5903=true := adjacent_block_sound 0 (by decide) rawFrame00Block5903 rawFrame00Block5903_adjacent_checked
theorem rawFrame00Block5903_size_checked : (rawFrame00Block5903.size==256)=true := by decide +kernel
theorem rawFrame00Block5903_boundary_checked : decide (rawFrame00Block5902[rawFrame00Block5902.size-1]!.singletonWord < rawFrame00Block5903[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block5903_checked

theorem rawFrame00Block5904_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block5904=true := by decide +kernel
theorem rawFrame00Block5904_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block5904=true := adjacent_block_sound 0 (by decide) rawFrame00Block5904 rawFrame00Block5904_adjacent_checked
theorem rawFrame00Block5904_size_checked : (rawFrame00Block5904.size==256)=true := by decide +kernel
theorem rawFrame00Block5904_boundary_checked : decide (rawFrame00Block5903[rawFrame00Block5903.size-1]!.singletonWord < rawFrame00Block5904[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block5904_checked

theorem rawFrame00Block5905_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block5905=true := by decide +kernel
theorem rawFrame00Block5905_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block5905=true := adjacent_block_sound 0 (by decide) rawFrame00Block5905 rawFrame00Block5905_adjacent_checked
theorem rawFrame00Block5905_size_checked : (rawFrame00Block5905.size==256)=true := by decide +kernel
theorem rawFrame00Block5905_boundary_checked : decide (rawFrame00Block5904[rawFrame00Block5904.size-1]!.singletonWord < rawFrame00Block5905[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block5905_checked

theorem rawFrame00Block5906_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block5906=true := by decide +kernel
theorem rawFrame00Block5906_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block5906=true := adjacent_block_sound 0 (by decide) rawFrame00Block5906 rawFrame00Block5906_adjacent_checked
theorem rawFrame00Block5906_size_checked : (rawFrame00Block5906.size==256)=true := by decide +kernel
theorem rawFrame00Block5906_boundary_checked : decide (rawFrame00Block5905[rawFrame00Block5905.size-1]!.singletonWord < rawFrame00Block5906[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block5906_checked

theorem rawFrame00Block5907_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block5907=true := by decide +kernel
theorem rawFrame00Block5907_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block5907=true := adjacent_block_sound 0 (by decide) rawFrame00Block5907 rawFrame00Block5907_adjacent_checked
theorem rawFrame00Block5907_size_checked : (rawFrame00Block5907.size==256)=true := by decide +kernel
theorem rawFrame00Block5907_boundary_checked : decide (rawFrame00Block5906[rawFrame00Block5906.size-1]!.singletonWord < rawFrame00Block5907[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block5907_checked

theorem rawFrame00Block5908_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block5908=true := by decide +kernel
theorem rawFrame00Block5908_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block5908=true := adjacent_block_sound 0 (by decide) rawFrame00Block5908 rawFrame00Block5908_adjacent_checked
theorem rawFrame00Block5908_size_checked : (rawFrame00Block5908.size==256)=true := by decide +kernel
theorem rawFrame00Block5908_boundary_checked : decide (rawFrame00Block5907[rawFrame00Block5907.size-1]!.singletonWord < rawFrame00Block5908[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block5908_checked

theorem rawFrame00Block5909_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block5909=true := by decide +kernel
theorem rawFrame00Block5909_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block5909=true := adjacent_block_sound 0 (by decide) rawFrame00Block5909 rawFrame00Block5909_adjacent_checked
theorem rawFrame00Block5909_size_checked : (rawFrame00Block5909.size==256)=true := by decide +kernel
theorem rawFrame00Block5909_boundary_checked : decide (rawFrame00Block5908[rawFrame00Block5908.size-1]!.singletonWord < rawFrame00Block5909[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block5909_checked

theorem rawFrame00Block5910_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block5910=true := by decide +kernel
theorem rawFrame00Block5910_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block5910=true := adjacent_block_sound 0 (by decide) rawFrame00Block5910 rawFrame00Block5910_adjacent_checked
theorem rawFrame00Block5910_size_checked : (rawFrame00Block5910.size==256)=true := by decide +kernel
theorem rawFrame00Block5910_boundary_checked : decide (rawFrame00Block5909[rawFrame00Block5909.size-1]!.singletonWord < rawFrame00Block5910[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block5910_checked

theorem rawFrame00Block5911_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block5911=true := by decide +kernel
theorem rawFrame00Block5911_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block5911=true := adjacent_block_sound 0 (by decide) rawFrame00Block5911 rawFrame00Block5911_adjacent_checked
theorem rawFrame00Block5911_size_checked : (rawFrame00Block5911.size==256)=true := by decide +kernel
theorem rawFrame00Block5911_boundary_checked : decide (rawFrame00Block5910[rawFrame00Block5910.size-1]!.singletonWord < rawFrame00Block5911[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block5911_checked

theorem rawFrame00Block5912_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block5912=true := by decide +kernel
theorem rawFrame00Block5912_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block5912=true := adjacent_block_sound 0 (by decide) rawFrame00Block5912 rawFrame00Block5912_adjacent_checked
theorem rawFrame00Block5912_size_checked : (rawFrame00Block5912.size==256)=true := by decide +kernel
theorem rawFrame00Block5912_boundary_checked : decide (rawFrame00Block5911[rawFrame00Block5911.size-1]!.singletonWord < rawFrame00Block5912[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block5912_checked

theorem rawFrame00Block5913_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block5913=true := by decide +kernel
theorem rawFrame00Block5913_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block5913=true := adjacent_block_sound 0 (by decide) rawFrame00Block5913 rawFrame00Block5913_adjacent_checked
theorem rawFrame00Block5913_size_checked : (rawFrame00Block5913.size==256)=true := by decide +kernel
theorem rawFrame00Block5913_boundary_checked : decide (rawFrame00Block5912[rawFrame00Block5912.size-1]!.singletonWord < rawFrame00Block5913[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block5913_checked

theorem rawFrame00Block5914_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block5914=true := by decide +kernel
theorem rawFrame00Block5914_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block5914=true := adjacent_block_sound 0 (by decide) rawFrame00Block5914 rawFrame00Block5914_adjacent_checked
theorem rawFrame00Block5914_size_checked : (rawFrame00Block5914.size==256)=true := by decide +kernel
theorem rawFrame00Block5914_boundary_checked : decide (rawFrame00Block5913[rawFrame00Block5913.size-1]!.singletonWord < rawFrame00Block5914[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block5914_checked

theorem rawFrame00Block5915_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block5915=true := by decide +kernel
theorem rawFrame00Block5915_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block5915=true := adjacent_block_sound 0 (by decide) rawFrame00Block5915 rawFrame00Block5915_adjacent_checked
theorem rawFrame00Block5915_size_checked : (rawFrame00Block5915.size==256)=true := by decide +kernel
theorem rawFrame00Block5915_boundary_checked : decide (rawFrame00Block5914[rawFrame00Block5914.size-1]!.singletonWord < rawFrame00Block5915[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block5915_checked

theorem rawFrame00Block5916_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block5916=true := by decide +kernel
theorem rawFrame00Block5916_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block5916=true := adjacent_block_sound 0 (by decide) rawFrame00Block5916 rawFrame00Block5916_adjacent_checked
theorem rawFrame00Block5916_size_checked : (rawFrame00Block5916.size==256)=true := by decide +kernel
theorem rawFrame00Block5916_boundary_checked : decide (rawFrame00Block5915[rawFrame00Block5915.size-1]!.singletonWord < rawFrame00Block5916[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block5916_checked

theorem rawFrame00Block5917_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block5917=true := by decide +kernel
theorem rawFrame00Block5917_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block5917=true := adjacent_block_sound 0 (by decide) rawFrame00Block5917 rawFrame00Block5917_adjacent_checked
theorem rawFrame00Block5917_size_checked : (rawFrame00Block5917.size==256)=true := by decide +kernel
theorem rawFrame00Block5917_boundary_checked : decide (rawFrame00Block5916[rawFrame00Block5916.size-1]!.singletonWord < rawFrame00Block5917[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block5917_checked

theorem rawFrame00Block5918_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block5918=true := by decide +kernel
theorem rawFrame00Block5918_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block5918=true := adjacent_block_sound 0 (by decide) rawFrame00Block5918 rawFrame00Block5918_adjacent_checked
theorem rawFrame00Block5918_size_checked : (rawFrame00Block5918.size==256)=true := by decide +kernel
theorem rawFrame00Block5918_boundary_checked : decide (rawFrame00Block5917[rawFrame00Block5917.size-1]!.singletonWord < rawFrame00Block5918[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block5918_checked

theorem rawFrame00Block5919_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block5919=true := by decide +kernel
theorem rawFrame00Block5919_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block5919=true := adjacent_block_sound 0 (by decide) rawFrame00Block5919 rawFrame00Block5919_adjacent_checked
theorem rawFrame00Block5919_size_checked : (rawFrame00Block5919.size==256)=true := by decide +kernel
theorem rawFrame00Block5919_boundary_checked : decide (rawFrame00Block5918[rawFrame00Block5918.size-1]!.singletonWord < rawFrame00Block5919[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block5919_checked

end TanukiP62.RawSyndromeCover.CertificateData
