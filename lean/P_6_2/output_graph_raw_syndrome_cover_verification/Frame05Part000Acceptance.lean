import P_6_2.output_graph_raw_syndrome_cover_verification.Frame05Part000
import P_6_2.output_graph_raw_syndrome_cover_verification.Frames
import P_6_2.output_graph_raw_syndrome_cover_verification.NormalizedTargets
import P_6_2.output_graph_raw_syndrome_cover_verification.Checks
import P_6_2.output_graph_raw_syndrome_cover_verification.AdjacentListEvaluation
namespace TanukiP62.RawSyndromeCover.CertificateData
open CoordinateSwapEvaluation
set_option maxHeartbeats 0
set_option maxRecDepth 100000

theorem rawFrame05Block0000_adjacent_checked : adjacentBlockCheck (getRawFrame 5) targetLengths[5]! (getNormalizedTarget 5) (familyProgram 5) rawFrame05Block0000=true := by decide +kernel
theorem rawFrame05Block0000_checked : blockCheck (getRawFrame 5) targetLengths[5]! (getNormalizedTarget 5) rawFrame05Block0000=true := adjacent_block_sound 5 (by decide) rawFrame05Block0000 rawFrame05Block0000_adjacent_checked
theorem rawFrame05Block0000_size_checked : (rawFrame05Block0000.size==256)=true := by decide +kernel
#print axioms rawFrame05Block0000_checked

theorem rawFrame05Block0001_adjacent_checked : adjacentBlockCheck (getRawFrame 5) targetLengths[5]! (getNormalizedTarget 5) (familyProgram 5) rawFrame05Block0001=true := by decide +kernel
theorem rawFrame05Block0001_checked : blockCheck (getRawFrame 5) targetLengths[5]! (getNormalizedTarget 5) rawFrame05Block0001=true := adjacent_block_sound 5 (by decide) rawFrame05Block0001 rawFrame05Block0001_adjacent_checked
theorem rawFrame05Block0001_size_checked : (rawFrame05Block0001.size==256)=true := by decide +kernel
theorem rawFrame05Block0001_boundary_checked : decide (rawFrame05Block0000[rawFrame05Block0000.size-1]!.singletonWord < rawFrame05Block0001[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame05Block0001_checked

theorem rawFrame05Block0002_adjacent_checked : adjacentBlockCheck (getRawFrame 5) targetLengths[5]! (getNormalizedTarget 5) (familyProgram 5) rawFrame05Block0002=true := by decide +kernel
theorem rawFrame05Block0002_checked : blockCheck (getRawFrame 5) targetLengths[5]! (getNormalizedTarget 5) rawFrame05Block0002=true := adjacent_block_sound 5 (by decide) rawFrame05Block0002 rawFrame05Block0002_adjacent_checked
theorem rawFrame05Block0002_size_checked : (rawFrame05Block0002.size==256)=true := by decide +kernel
theorem rawFrame05Block0002_boundary_checked : decide (rawFrame05Block0001[rawFrame05Block0001.size-1]!.singletonWord < rawFrame05Block0002[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame05Block0002_checked

theorem rawFrame05Block0003_adjacent_checked : adjacentBlockCheck (getRawFrame 5) targetLengths[5]! (getNormalizedTarget 5) (familyProgram 5) rawFrame05Block0003=true := by decide +kernel
theorem rawFrame05Block0003_checked : blockCheck (getRawFrame 5) targetLengths[5]! (getNormalizedTarget 5) rawFrame05Block0003=true := adjacent_block_sound 5 (by decide) rawFrame05Block0003 rawFrame05Block0003_adjacent_checked
theorem rawFrame05Block0003_size_checked : (rawFrame05Block0003.size==256)=true := by decide +kernel
theorem rawFrame05Block0003_boundary_checked : decide (rawFrame05Block0002[rawFrame05Block0002.size-1]!.singletonWord < rawFrame05Block0003[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame05Block0003_checked

theorem rawFrame05Block0004_adjacent_checked : adjacentBlockCheck (getRawFrame 5) targetLengths[5]! (getNormalizedTarget 5) (familyProgram 5) rawFrame05Block0004=true := by decide +kernel
theorem rawFrame05Block0004_checked : blockCheck (getRawFrame 5) targetLengths[5]! (getNormalizedTarget 5) rawFrame05Block0004=true := adjacent_block_sound 5 (by decide) rawFrame05Block0004 rawFrame05Block0004_adjacent_checked
theorem rawFrame05Block0004_size_checked : (rawFrame05Block0004.size==256)=true := by decide +kernel
theorem rawFrame05Block0004_boundary_checked : decide (rawFrame05Block0003[rawFrame05Block0003.size-1]!.singletonWord < rawFrame05Block0004[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame05Block0004_checked

theorem rawFrame05Block0005_adjacent_checked : adjacentBlockCheck (getRawFrame 5) targetLengths[5]! (getNormalizedTarget 5) (familyProgram 5) rawFrame05Block0005=true := by decide +kernel
theorem rawFrame05Block0005_checked : blockCheck (getRawFrame 5) targetLengths[5]! (getNormalizedTarget 5) rawFrame05Block0005=true := adjacent_block_sound 5 (by decide) rawFrame05Block0005 rawFrame05Block0005_adjacent_checked
theorem rawFrame05Block0005_size_checked : (rawFrame05Block0005.size==256)=true := by decide +kernel
theorem rawFrame05Block0005_boundary_checked : decide (rawFrame05Block0004[rawFrame05Block0004.size-1]!.singletonWord < rawFrame05Block0005[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame05Block0005_checked

theorem rawFrame05Block0006_adjacent_checked : adjacentBlockCheck (getRawFrame 5) targetLengths[5]! (getNormalizedTarget 5) (familyProgram 5) rawFrame05Block0006=true := by decide +kernel
theorem rawFrame05Block0006_checked : blockCheck (getRawFrame 5) targetLengths[5]! (getNormalizedTarget 5) rawFrame05Block0006=true := adjacent_block_sound 5 (by decide) rawFrame05Block0006 rawFrame05Block0006_adjacent_checked
theorem rawFrame05Block0006_size_checked : (rawFrame05Block0006.size==4)=true := by decide +kernel
theorem rawFrame05Block0006_boundary_checked : decide (rawFrame05Block0005[rawFrame05Block0005.size-1]!.singletonWord < rawFrame05Block0006[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame05Block0006_checked

end TanukiP62.RawSyndromeCover.CertificateData
