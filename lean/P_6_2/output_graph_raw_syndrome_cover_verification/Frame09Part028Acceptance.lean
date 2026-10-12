import P_6_2.output_graph_raw_syndrome_cover_verification.Frame09Part028
import P_6_2.output_graph_raw_syndrome_cover_verification.Frames
import P_6_2.output_graph_raw_syndrome_cover_verification.NormalizedTargets
import P_6_2.output_graph_raw_syndrome_cover_verification.Checks
import P_6_2.output_graph_raw_syndrome_cover_verification.AdjacentListEvaluation
import P_6_2.output_graph_raw_syndrome_cover_verification.Frame09Part027
namespace TanukiP62.RawSyndromeCover.CertificateData
open CoordinateSwapEvaluation
set_option maxHeartbeats 0
set_option maxRecDepth 100000

theorem rawFrame09Block0896_adjacent_checked : adjacentBlockCheck (getRawFrame 9) targetLengths[9]! (getNormalizedTarget 9) (familyProgram 9) rawFrame09Block0896=true := by decide +kernel
theorem rawFrame09Block0896_checked : blockCheck (getRawFrame 9) targetLengths[9]! (getNormalizedTarget 9) rawFrame09Block0896=true := adjacent_block_sound 9 (by decide) rawFrame09Block0896 rawFrame09Block0896_adjacent_checked
theorem rawFrame09Block0896_size_checked : (rawFrame09Block0896.size==256)=true := by decide +kernel
theorem rawFrame09Block0896_boundary_checked : decide (rawFrame09Block0895[rawFrame09Block0895.size-1]!.singletonWord < rawFrame09Block0896[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame09Block0896_checked

theorem rawFrame09Block0897_adjacent_checked : adjacentBlockCheck (getRawFrame 9) targetLengths[9]! (getNormalizedTarget 9) (familyProgram 9) rawFrame09Block0897=true := by decide +kernel
theorem rawFrame09Block0897_checked : blockCheck (getRawFrame 9) targetLengths[9]! (getNormalizedTarget 9) rawFrame09Block0897=true := adjacent_block_sound 9 (by decide) rawFrame09Block0897 rawFrame09Block0897_adjacent_checked
theorem rawFrame09Block0897_size_checked : (rawFrame09Block0897.size==256)=true := by decide +kernel
theorem rawFrame09Block0897_boundary_checked : decide (rawFrame09Block0896[rawFrame09Block0896.size-1]!.singletonWord < rawFrame09Block0897[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame09Block0897_checked

theorem rawFrame09Block0898_adjacent_checked : adjacentBlockCheck (getRawFrame 9) targetLengths[9]! (getNormalizedTarget 9) (familyProgram 9) rawFrame09Block0898=true := by decide +kernel
theorem rawFrame09Block0898_checked : blockCheck (getRawFrame 9) targetLengths[9]! (getNormalizedTarget 9) rawFrame09Block0898=true := adjacent_block_sound 9 (by decide) rawFrame09Block0898 rawFrame09Block0898_adjacent_checked
theorem rawFrame09Block0898_size_checked : (rawFrame09Block0898.size==256)=true := by decide +kernel
theorem rawFrame09Block0898_boundary_checked : decide (rawFrame09Block0897[rawFrame09Block0897.size-1]!.singletonWord < rawFrame09Block0898[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame09Block0898_checked

theorem rawFrame09Block0899_adjacent_checked : adjacentBlockCheck (getRawFrame 9) targetLengths[9]! (getNormalizedTarget 9) (familyProgram 9) rawFrame09Block0899=true := by decide +kernel
theorem rawFrame09Block0899_checked : blockCheck (getRawFrame 9) targetLengths[9]! (getNormalizedTarget 9) rawFrame09Block0899=true := adjacent_block_sound 9 (by decide) rawFrame09Block0899 rawFrame09Block0899_adjacent_checked
theorem rawFrame09Block0899_size_checked : (rawFrame09Block0899.size==86)=true := by decide +kernel
theorem rawFrame09Block0899_boundary_checked : decide (rawFrame09Block0898[rawFrame09Block0898.size-1]!.singletonWord < rawFrame09Block0899[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame09Block0899_checked

end TanukiP62.RawSyndromeCover.CertificateData
