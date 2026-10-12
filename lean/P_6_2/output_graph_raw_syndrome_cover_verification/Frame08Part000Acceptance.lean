import P_6_2.output_graph_raw_syndrome_cover_verification.Frame08Part000
import P_6_2.output_graph_raw_syndrome_cover_verification.Frames
import P_6_2.output_graph_raw_syndrome_cover_verification.NormalizedTargets
import P_6_2.output_graph_raw_syndrome_cover_verification.Checks
import P_6_2.output_graph_raw_syndrome_cover_verification.AdjacentListEvaluation
namespace TanukiP62.RawSyndromeCover.CertificateData
open CoordinateSwapEvaluation
set_option maxHeartbeats 0
set_option maxRecDepth 100000

theorem rawFrame08Block0000_adjacent_checked : adjacentBlockCheck (getRawFrame 8) targetLengths[8]! (getNormalizedTarget 8) (familyProgram 8) rawFrame08Block0000=true := by decide +kernel
theorem rawFrame08Block0000_checked : blockCheck (getRawFrame 8) targetLengths[8]! (getNormalizedTarget 8) rawFrame08Block0000=true := adjacent_block_sound 8 (by decide) rawFrame08Block0000 rawFrame08Block0000_adjacent_checked
theorem rawFrame08Block0000_size_checked : (rawFrame08Block0000.size==153)=true := by decide +kernel
#print axioms rawFrame08Block0000_checked

end TanukiP62.RawSyndromeCover.CertificateData
