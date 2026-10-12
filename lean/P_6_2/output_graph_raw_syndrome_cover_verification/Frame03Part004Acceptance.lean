import P_6_2.output_graph_raw_syndrome_cover_verification.Frame03Part004
import P_6_2.output_graph_raw_syndrome_cover_verification.Frames
import P_6_2.output_graph_raw_syndrome_cover_verification.NormalizedTargets
import P_6_2.output_graph_raw_syndrome_cover_verification.Checks
import P_6_2.output_graph_raw_syndrome_cover_verification.AdjacentListEvaluation
import P_6_2.output_graph_raw_syndrome_cover_verification.Frame03Part003
namespace TanukiP62.RawSyndromeCover.CertificateData
open CoordinateSwapEvaluation
set_option maxHeartbeats 0
set_option maxRecDepth 100000

theorem rawFrame03Block0128_adjacent_checked : adjacentBlockCheck (getRawFrame 3) targetLengths[3]! (getNormalizedTarget 3) (familyProgram 3) rawFrame03Block0128=true := by decide +kernel
theorem rawFrame03Block0128_checked : blockCheck (getRawFrame 3) targetLengths[3]! (getNormalizedTarget 3) rawFrame03Block0128=true := adjacent_block_sound 3 (by decide) rawFrame03Block0128 rawFrame03Block0128_adjacent_checked
theorem rawFrame03Block0128_size_checked : (rawFrame03Block0128.size==256)=true := by decide +kernel
theorem rawFrame03Block0128_boundary_checked : decide (rawFrame03Block0127[rawFrame03Block0127.size-1]!.singletonWord < rawFrame03Block0128[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame03Block0128_checked

theorem rawFrame03Block0129_adjacent_checked : adjacentBlockCheck (getRawFrame 3) targetLengths[3]! (getNormalizedTarget 3) (familyProgram 3) rawFrame03Block0129=true := by decide +kernel
theorem rawFrame03Block0129_checked : blockCheck (getRawFrame 3) targetLengths[3]! (getNormalizedTarget 3) rawFrame03Block0129=true := adjacent_block_sound 3 (by decide) rawFrame03Block0129 rawFrame03Block0129_adjacent_checked
theorem rawFrame03Block0129_size_checked : (rawFrame03Block0129.size==256)=true := by decide +kernel
theorem rawFrame03Block0129_boundary_checked : decide (rawFrame03Block0128[rawFrame03Block0128.size-1]!.singletonWord < rawFrame03Block0129[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame03Block0129_checked

theorem rawFrame03Block0130_adjacent_checked : adjacentBlockCheck (getRawFrame 3) targetLengths[3]! (getNormalizedTarget 3) (familyProgram 3) rawFrame03Block0130=true := by decide +kernel
theorem rawFrame03Block0130_checked : blockCheck (getRawFrame 3) targetLengths[3]! (getNormalizedTarget 3) rawFrame03Block0130=true := adjacent_block_sound 3 (by decide) rawFrame03Block0130 rawFrame03Block0130_adjacent_checked
theorem rawFrame03Block0130_size_checked : (rawFrame03Block0130.size==256)=true := by decide +kernel
theorem rawFrame03Block0130_boundary_checked : decide (rawFrame03Block0129[rawFrame03Block0129.size-1]!.singletonWord < rawFrame03Block0130[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame03Block0130_checked

theorem rawFrame03Block0131_adjacent_checked : adjacentBlockCheck (getRawFrame 3) targetLengths[3]! (getNormalizedTarget 3) (familyProgram 3) rawFrame03Block0131=true := by decide +kernel
theorem rawFrame03Block0131_checked : blockCheck (getRawFrame 3) targetLengths[3]! (getNormalizedTarget 3) rawFrame03Block0131=true := adjacent_block_sound 3 (by decide) rawFrame03Block0131 rawFrame03Block0131_adjacent_checked
theorem rawFrame03Block0131_size_checked : (rawFrame03Block0131.size==113)=true := by decide +kernel
theorem rawFrame03Block0131_boundary_checked : decide (rawFrame03Block0130[rawFrame03Block0130.size-1]!.singletonWord < rawFrame03Block0131[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame03Block0131_checked

end TanukiP62.RawSyndromeCover.CertificateData
