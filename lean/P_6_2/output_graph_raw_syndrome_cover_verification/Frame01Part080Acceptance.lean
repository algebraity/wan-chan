import P_6_2.output_graph_raw_syndrome_cover_verification.Frame01Part080
import P_6_2.output_graph_raw_syndrome_cover_verification.Frames
import P_6_2.output_graph_raw_syndrome_cover_verification.NormalizedTargets
import P_6_2.output_graph_raw_syndrome_cover_verification.Checks
import P_6_2.output_graph_raw_syndrome_cover_verification.AdjacentListEvaluation
import P_6_2.output_graph_raw_syndrome_cover_verification.Frame01Part079
namespace TanukiP62.RawSyndromeCover.CertificateData
open CoordinateSwapEvaluation
set_option maxHeartbeats 0
set_option maxRecDepth 100000

theorem rawFrame01Block2560_adjacent_checked : adjacentBlockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) (familyProgram 1) rawFrame01Block2560=true := by decide +kernel
theorem rawFrame01Block2560_checked : blockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) rawFrame01Block2560=true := adjacent_block_sound 1 (by decide) rawFrame01Block2560 rawFrame01Block2560_adjacent_checked
theorem rawFrame01Block2560_size_checked : (rawFrame01Block2560.size==256)=true := by decide +kernel
theorem rawFrame01Block2560_boundary_checked : decide (rawFrame01Block2559[rawFrame01Block2559.size-1]!.singletonWord < rawFrame01Block2560[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame01Block2560_checked

theorem rawFrame01Block2561_adjacent_checked : adjacentBlockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) (familyProgram 1) rawFrame01Block2561=true := by decide +kernel
theorem rawFrame01Block2561_checked : blockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) rawFrame01Block2561=true := adjacent_block_sound 1 (by decide) rawFrame01Block2561 rawFrame01Block2561_adjacent_checked
theorem rawFrame01Block2561_size_checked : (rawFrame01Block2561.size==256)=true := by decide +kernel
theorem rawFrame01Block2561_boundary_checked : decide (rawFrame01Block2560[rawFrame01Block2560.size-1]!.singletonWord < rawFrame01Block2561[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame01Block2561_checked

theorem rawFrame01Block2562_adjacent_checked : adjacentBlockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) (familyProgram 1) rawFrame01Block2562=true := by decide +kernel
theorem rawFrame01Block2562_checked : blockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) rawFrame01Block2562=true := adjacent_block_sound 1 (by decide) rawFrame01Block2562 rawFrame01Block2562_adjacent_checked
theorem rawFrame01Block2562_size_checked : (rawFrame01Block2562.size==256)=true := by decide +kernel
theorem rawFrame01Block2562_boundary_checked : decide (rawFrame01Block2561[rawFrame01Block2561.size-1]!.singletonWord < rawFrame01Block2562[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame01Block2562_checked

theorem rawFrame01Block2563_adjacent_checked : adjacentBlockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) (familyProgram 1) rawFrame01Block2563=true := by decide +kernel
theorem rawFrame01Block2563_checked : blockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) rawFrame01Block2563=true := adjacent_block_sound 1 (by decide) rawFrame01Block2563 rawFrame01Block2563_adjacent_checked
theorem rawFrame01Block2563_size_checked : (rawFrame01Block2563.size==256)=true := by decide +kernel
theorem rawFrame01Block2563_boundary_checked : decide (rawFrame01Block2562[rawFrame01Block2562.size-1]!.singletonWord < rawFrame01Block2563[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame01Block2563_checked

theorem rawFrame01Block2564_adjacent_checked : adjacentBlockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) (familyProgram 1) rawFrame01Block2564=true := by decide +kernel
theorem rawFrame01Block2564_checked : blockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) rawFrame01Block2564=true := adjacent_block_sound 1 (by decide) rawFrame01Block2564 rawFrame01Block2564_adjacent_checked
theorem rawFrame01Block2564_size_checked : (rawFrame01Block2564.size==256)=true := by decide +kernel
theorem rawFrame01Block2564_boundary_checked : decide (rawFrame01Block2563[rawFrame01Block2563.size-1]!.singletonWord < rawFrame01Block2564[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame01Block2564_checked

theorem rawFrame01Block2565_adjacent_checked : adjacentBlockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) (familyProgram 1) rawFrame01Block2565=true := by decide +kernel
theorem rawFrame01Block2565_checked : blockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) rawFrame01Block2565=true := adjacent_block_sound 1 (by decide) rawFrame01Block2565 rawFrame01Block2565_adjacent_checked
theorem rawFrame01Block2565_size_checked : (rawFrame01Block2565.size==256)=true := by decide +kernel
theorem rawFrame01Block2565_boundary_checked : decide (rawFrame01Block2564[rawFrame01Block2564.size-1]!.singletonWord < rawFrame01Block2565[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame01Block2565_checked

theorem rawFrame01Block2566_adjacent_checked : adjacentBlockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) (familyProgram 1) rawFrame01Block2566=true := by decide +kernel
theorem rawFrame01Block2566_checked : blockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) rawFrame01Block2566=true := adjacent_block_sound 1 (by decide) rawFrame01Block2566 rawFrame01Block2566_adjacent_checked
theorem rawFrame01Block2566_size_checked : (rawFrame01Block2566.size==256)=true := by decide +kernel
theorem rawFrame01Block2566_boundary_checked : decide (rawFrame01Block2565[rawFrame01Block2565.size-1]!.singletonWord < rawFrame01Block2566[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame01Block2566_checked

theorem rawFrame01Block2567_adjacent_checked : adjacentBlockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) (familyProgram 1) rawFrame01Block2567=true := by decide +kernel
theorem rawFrame01Block2567_checked : blockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) rawFrame01Block2567=true := adjacent_block_sound 1 (by decide) rawFrame01Block2567 rawFrame01Block2567_adjacent_checked
theorem rawFrame01Block2567_size_checked : (rawFrame01Block2567.size==256)=true := by decide +kernel
theorem rawFrame01Block2567_boundary_checked : decide (rawFrame01Block2566[rawFrame01Block2566.size-1]!.singletonWord < rawFrame01Block2567[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame01Block2567_checked

theorem rawFrame01Block2568_adjacent_checked : adjacentBlockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) (familyProgram 1) rawFrame01Block2568=true := by decide +kernel
theorem rawFrame01Block2568_checked : blockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) rawFrame01Block2568=true := adjacent_block_sound 1 (by decide) rawFrame01Block2568 rawFrame01Block2568_adjacent_checked
theorem rawFrame01Block2568_size_checked : (rawFrame01Block2568.size==256)=true := by decide +kernel
theorem rawFrame01Block2568_boundary_checked : decide (rawFrame01Block2567[rawFrame01Block2567.size-1]!.singletonWord < rawFrame01Block2568[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame01Block2568_checked

theorem rawFrame01Block2569_adjacent_checked : adjacentBlockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) (familyProgram 1) rawFrame01Block2569=true := by decide +kernel
theorem rawFrame01Block2569_checked : blockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) rawFrame01Block2569=true := adjacent_block_sound 1 (by decide) rawFrame01Block2569 rawFrame01Block2569_adjacent_checked
theorem rawFrame01Block2569_size_checked : (rawFrame01Block2569.size==136)=true := by decide +kernel
theorem rawFrame01Block2569_boundary_checked : decide (rawFrame01Block2568[rawFrame01Block2568.size-1]!.singletonWord < rawFrame01Block2569[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame01Block2569_checked

end TanukiP62.RawSyndromeCover.CertificateData
