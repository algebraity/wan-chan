import P_6_2.output_graph_raw_syndrome_cover_verification.Frame07Part000
import P_6_2.output_graph_raw_syndrome_cover_verification.Frames
import P_6_2.output_graph_raw_syndrome_cover_verification.NormalizedTargets
import P_6_2.output_graph_raw_syndrome_cover_verification.Checks
import P_6_2.output_graph_raw_syndrome_cover_verification.AdjacentListEvaluation
namespace TanukiP62.RawSyndromeCover.CertificateData
open CoordinateSwapEvaluation
set_option maxHeartbeats 0
set_option maxRecDepth 100000

theorem rawFrame07Block0000_adjacent_checked : adjacentBlockCheck (getRawFrame 7) targetLengths[7]! (getNormalizedTarget 7) (familyProgram 7) rawFrame07Block0000=true := by decide +kernel
theorem rawFrame07Block0000_checked : blockCheck (getRawFrame 7) targetLengths[7]! (getNormalizedTarget 7) rawFrame07Block0000=true := adjacent_block_sound 7 (by decide) rawFrame07Block0000 rawFrame07Block0000_adjacent_checked
theorem rawFrame07Block0000_size_checked : (rawFrame07Block0000.size==105)=true := by decide +kernel
#print axioms rawFrame07Block0000_checked

end TanukiP62.RawSyndromeCover.CertificateData
