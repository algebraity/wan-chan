import P_6_2.output_graph_raw_syndrome_cover_verification.Frame12Part000
import P_6_2.output_graph_raw_syndrome_cover_verification.Frames
import P_6_2.output_graph_raw_syndrome_cover_verification.NormalizedTargets
import P_6_2.output_graph_raw_syndrome_cover_verification.Checks
import P_6_2.output_graph_raw_syndrome_cover_verification.AdjacentListEvaluation
namespace TanukiP62.RawSyndromeCover.CertificateData
open CoordinateSwapEvaluation
set_option maxHeartbeats 0
set_option maxRecDepth 100000

theorem rawFrame12Block0000_adjacent_checked : adjacentBlockCheck (getRawFrame 12) targetLengths[12]! (getNormalizedTarget 12) (familyProgram 12) rawFrame12Block0000=true := by decide +kernel
theorem rawFrame12Block0000_checked : blockCheck (getRawFrame 12) targetLengths[12]! (getNormalizedTarget 12) rawFrame12Block0000=true := adjacent_block_sound 12 (by decide) rawFrame12Block0000 rawFrame12Block0000_adjacent_checked
theorem rawFrame12Block0000_size_checked : (rawFrame12Block0000.size==256)=true := by decide +kernel
#print axioms rawFrame12Block0000_checked

theorem rawFrame12Block0001_adjacent_checked : adjacentBlockCheck (getRawFrame 12) targetLengths[12]! (getNormalizedTarget 12) (familyProgram 12) rawFrame12Block0001=true := by decide +kernel
theorem rawFrame12Block0001_checked : blockCheck (getRawFrame 12) targetLengths[12]! (getNormalizedTarget 12) rawFrame12Block0001=true := adjacent_block_sound 12 (by decide) rawFrame12Block0001 rawFrame12Block0001_adjacent_checked
theorem rawFrame12Block0001_size_checked : (rawFrame12Block0001.size==256)=true := by decide +kernel
theorem rawFrame12Block0001_boundary_checked : decide (rawFrame12Block0000[rawFrame12Block0000.size-1]!.singletonWord < rawFrame12Block0001[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame12Block0001_checked

theorem rawFrame12Block0002_adjacent_checked : adjacentBlockCheck (getRawFrame 12) targetLengths[12]! (getNormalizedTarget 12) (familyProgram 12) rawFrame12Block0002=true := by decide +kernel
theorem rawFrame12Block0002_checked : blockCheck (getRawFrame 12) targetLengths[12]! (getNormalizedTarget 12) rawFrame12Block0002=true := adjacent_block_sound 12 (by decide) rawFrame12Block0002 rawFrame12Block0002_adjacent_checked
theorem rawFrame12Block0002_size_checked : (rawFrame12Block0002.size==256)=true := by decide +kernel
theorem rawFrame12Block0002_boundary_checked : decide (rawFrame12Block0001[rawFrame12Block0001.size-1]!.singletonWord < rawFrame12Block0002[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame12Block0002_checked

theorem rawFrame12Block0003_adjacent_checked : adjacentBlockCheck (getRawFrame 12) targetLengths[12]! (getNormalizedTarget 12) (familyProgram 12) rawFrame12Block0003=true := by decide +kernel
theorem rawFrame12Block0003_checked : blockCheck (getRawFrame 12) targetLengths[12]! (getNormalizedTarget 12) rawFrame12Block0003=true := adjacent_block_sound 12 (by decide) rawFrame12Block0003 rawFrame12Block0003_adjacent_checked
theorem rawFrame12Block0003_size_checked : (rawFrame12Block0003.size==256)=true := by decide +kernel
theorem rawFrame12Block0003_boundary_checked : decide (rawFrame12Block0002[rawFrame12Block0002.size-1]!.singletonWord < rawFrame12Block0003[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame12Block0003_checked

theorem rawFrame12Block0004_adjacent_checked : adjacentBlockCheck (getRawFrame 12) targetLengths[12]! (getNormalizedTarget 12) (familyProgram 12) rawFrame12Block0004=true := by decide +kernel
theorem rawFrame12Block0004_checked : blockCheck (getRawFrame 12) targetLengths[12]! (getNormalizedTarget 12) rawFrame12Block0004=true := adjacent_block_sound 12 (by decide) rawFrame12Block0004 rawFrame12Block0004_adjacent_checked
theorem rawFrame12Block0004_size_checked : (rawFrame12Block0004.size==116)=true := by decide +kernel
theorem rawFrame12Block0004_boundary_checked : decide (rawFrame12Block0003[rawFrame12Block0003.size-1]!.singletonWord < rawFrame12Block0004[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame12Block0004_checked

end TanukiP62.RawSyndromeCover.CertificateData
