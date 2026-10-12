import P_6_2.output_graph_raw_syndrome_cover_verification.Frame06Part000
import P_6_2.output_graph_raw_syndrome_cover_verification.Frames
import P_6_2.output_graph_raw_syndrome_cover_verification.NormalizedTargets
import P_6_2.output_graph_raw_syndrome_cover_verification.Checks
import P_6_2.output_graph_raw_syndrome_cover_verification.AdjacentListEvaluation
namespace TanukiP62.RawSyndromeCover.CertificateData
open CoordinateSwapEvaluation
set_option maxHeartbeats 0
set_option maxRecDepth 100000

theorem rawFrame06Block0000_adjacent_checked : adjacentBlockCheck (getRawFrame 6) targetLengths[6]! (getNormalizedTarget 6) (familyProgram 6) rawFrame06Block0000=true := by decide +kernel
theorem rawFrame06Block0000_checked : blockCheck (getRawFrame 6) targetLengths[6]! (getNormalizedTarget 6) rawFrame06Block0000=true := adjacent_block_sound 6 (by decide) rawFrame06Block0000 rawFrame06Block0000_adjacent_checked
theorem rawFrame06Block0000_size_checked : (rawFrame06Block0000.size==256)=true := by decide +kernel
#print axioms rawFrame06Block0000_checked

theorem rawFrame06Block0001_adjacent_checked : adjacentBlockCheck (getRawFrame 6) targetLengths[6]! (getNormalizedTarget 6) (familyProgram 6) rawFrame06Block0001=true := by decide +kernel
theorem rawFrame06Block0001_checked : blockCheck (getRawFrame 6) targetLengths[6]! (getNormalizedTarget 6) rawFrame06Block0001=true := adjacent_block_sound 6 (by decide) rawFrame06Block0001 rawFrame06Block0001_adjacent_checked
theorem rawFrame06Block0001_size_checked : (rawFrame06Block0001.size==256)=true := by decide +kernel
theorem rawFrame06Block0001_boundary_checked : decide (rawFrame06Block0000[rawFrame06Block0000.size-1]!.singletonWord < rawFrame06Block0001[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame06Block0001_checked

theorem rawFrame06Block0002_adjacent_checked : adjacentBlockCheck (getRawFrame 6) targetLengths[6]! (getNormalizedTarget 6) (familyProgram 6) rawFrame06Block0002=true := by decide +kernel
theorem rawFrame06Block0002_checked : blockCheck (getRawFrame 6) targetLengths[6]! (getNormalizedTarget 6) rawFrame06Block0002=true := adjacent_block_sound 6 (by decide) rawFrame06Block0002 rawFrame06Block0002_adjacent_checked
theorem rawFrame06Block0002_size_checked : (rawFrame06Block0002.size==48)=true := by decide +kernel
theorem rawFrame06Block0002_boundary_checked : decide (rawFrame06Block0001[rawFrame06Block0001.size-1]!.singletonWord < rawFrame06Block0002[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame06Block0002_checked

end TanukiP62.RawSyndromeCover.CertificateData
