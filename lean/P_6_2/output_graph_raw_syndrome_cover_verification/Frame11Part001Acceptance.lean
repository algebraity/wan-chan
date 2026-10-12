import P_6_2.output_graph_raw_syndrome_cover_verification.Frame11Part001
import P_6_2.output_graph_raw_syndrome_cover_verification.Frames
import P_6_2.output_graph_raw_syndrome_cover_verification.NormalizedTargets
import P_6_2.output_graph_raw_syndrome_cover_verification.Checks
import P_6_2.output_graph_raw_syndrome_cover_verification.AdjacentListEvaluation
import P_6_2.output_graph_raw_syndrome_cover_verification.Frame11Part000
namespace TanukiP62.RawSyndromeCover.CertificateData
open CoordinateSwapEvaluation
set_option maxHeartbeats 0
set_option maxRecDepth 100000

theorem rawFrame11Block0032_adjacent_checked : adjacentBlockCheck (getRawFrame 11) targetLengths[11]! (getNormalizedTarget 11) (familyProgram 11) rawFrame11Block0032=true := by decide +kernel
theorem rawFrame11Block0032_checked : blockCheck (getRawFrame 11) targetLengths[11]! (getNormalizedTarget 11) rawFrame11Block0032=true := adjacent_block_sound 11 (by decide) rawFrame11Block0032 rawFrame11Block0032_adjacent_checked
theorem rawFrame11Block0032_size_checked : (rawFrame11Block0032.size==256)=true := by decide +kernel
theorem rawFrame11Block0032_boundary_checked : decide (rawFrame11Block0031[rawFrame11Block0031.size-1]!.singletonWord < rawFrame11Block0032[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame11Block0032_checked

theorem rawFrame11Block0033_adjacent_checked : adjacentBlockCheck (getRawFrame 11) targetLengths[11]! (getNormalizedTarget 11) (familyProgram 11) rawFrame11Block0033=true := by decide +kernel
theorem rawFrame11Block0033_checked : blockCheck (getRawFrame 11) targetLengths[11]! (getNormalizedTarget 11) rawFrame11Block0033=true := adjacent_block_sound 11 (by decide) rawFrame11Block0033 rawFrame11Block0033_adjacent_checked
theorem rawFrame11Block0033_size_checked : (rawFrame11Block0033.size==256)=true := by decide +kernel
theorem rawFrame11Block0033_boundary_checked : decide (rawFrame11Block0032[rawFrame11Block0032.size-1]!.singletonWord < rawFrame11Block0033[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame11Block0033_checked

theorem rawFrame11Block0034_adjacent_checked : adjacentBlockCheck (getRawFrame 11) targetLengths[11]! (getNormalizedTarget 11) (familyProgram 11) rawFrame11Block0034=true := by decide +kernel
theorem rawFrame11Block0034_checked : blockCheck (getRawFrame 11) targetLengths[11]! (getNormalizedTarget 11) rawFrame11Block0034=true := adjacent_block_sound 11 (by decide) rawFrame11Block0034 rawFrame11Block0034_adjacent_checked
theorem rawFrame11Block0034_size_checked : (rawFrame11Block0034.size==151)=true := by decide +kernel
theorem rawFrame11Block0034_boundary_checked : decide (rawFrame11Block0033[rawFrame11Block0033.size-1]!.singletonWord < rawFrame11Block0034[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame11Block0034_checked

end TanukiP62.RawSyndromeCover.CertificateData
