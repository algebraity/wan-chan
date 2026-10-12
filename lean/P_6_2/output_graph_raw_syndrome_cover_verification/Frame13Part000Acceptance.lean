import P_6_2.output_graph_raw_syndrome_cover_verification.Frame13Part000
import P_6_2.output_graph_raw_syndrome_cover_verification.Frames
import P_6_2.output_graph_raw_syndrome_cover_verification.NormalizedTargets
import P_6_2.output_graph_raw_syndrome_cover_verification.Checks
import P_6_2.output_graph_raw_syndrome_cover_verification.AdjacentListEvaluation
namespace TanukiP62.RawSyndromeCover.CertificateData
open CoordinateSwapEvaluation
set_option maxHeartbeats 0
set_option maxRecDepth 100000

theorem rawFrame13Block0000_adjacent_checked : adjacentBlockCheck (getRawFrame 13) targetLengths[13]! (getNormalizedTarget 13) (familyProgram 13) rawFrame13Block0000=true := by decide +kernel
theorem rawFrame13Block0000_checked : blockCheck (getRawFrame 13) targetLengths[13]! (getNormalizedTarget 13) rawFrame13Block0000=true := adjacent_block_sound 13 (by decide) rawFrame13Block0000 rawFrame13Block0000_adjacent_checked
theorem rawFrame13Block0000_size_checked : (rawFrame13Block0000.size==231)=true := by decide +kernel
#print axioms rawFrame13Block0000_checked

end TanukiP62.RawSyndromeCover.CertificateData
