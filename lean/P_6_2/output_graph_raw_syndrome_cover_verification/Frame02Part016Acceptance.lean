import P_6_2.output_graph_raw_syndrome_cover_verification.Frame02Part016
import P_6_2.output_graph_raw_syndrome_cover_verification.Frames
import P_6_2.output_graph_raw_syndrome_cover_verification.NormalizedTargets
import P_6_2.output_graph_raw_syndrome_cover_verification.Checks
import P_6_2.output_graph_raw_syndrome_cover_verification.AdjacentListEvaluation
import P_6_2.output_graph_raw_syndrome_cover_verification.Frame02Part015
namespace TanukiP62.RawSyndromeCover.CertificateData
open CoordinateSwapEvaluation
set_option maxHeartbeats 0
set_option maxRecDepth 100000

theorem rawFrame02Block0512_adjacent_checked : adjacentBlockCheck (getRawFrame 2) targetLengths[2]! (getNormalizedTarget 2) (familyProgram 2) rawFrame02Block0512=true := by decide +kernel
theorem rawFrame02Block0512_checked : blockCheck (getRawFrame 2) targetLengths[2]! (getNormalizedTarget 2) rawFrame02Block0512=true := adjacent_block_sound 2 (by decide) rawFrame02Block0512 rawFrame02Block0512_adjacent_checked
theorem rawFrame02Block0512_size_checked : (rawFrame02Block0512.size==256)=true := by decide +kernel
theorem rawFrame02Block0512_boundary_checked : decide (rawFrame02Block0511[rawFrame02Block0511.size-1]!.singletonWord < rawFrame02Block0512[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame02Block0512_checked

theorem rawFrame02Block0513_adjacent_checked : adjacentBlockCheck (getRawFrame 2) targetLengths[2]! (getNormalizedTarget 2) (familyProgram 2) rawFrame02Block0513=true := by decide +kernel
theorem rawFrame02Block0513_checked : blockCheck (getRawFrame 2) targetLengths[2]! (getNormalizedTarget 2) rawFrame02Block0513=true := adjacent_block_sound 2 (by decide) rawFrame02Block0513 rawFrame02Block0513_adjacent_checked
theorem rawFrame02Block0513_size_checked : (rawFrame02Block0513.size==256)=true := by decide +kernel
theorem rawFrame02Block0513_boundary_checked : decide (rawFrame02Block0512[rawFrame02Block0512.size-1]!.singletonWord < rawFrame02Block0513[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame02Block0513_checked

theorem rawFrame02Block0514_adjacent_checked : adjacentBlockCheck (getRawFrame 2) targetLengths[2]! (getNormalizedTarget 2) (familyProgram 2) rawFrame02Block0514=true := by decide +kernel
theorem rawFrame02Block0514_checked : blockCheck (getRawFrame 2) targetLengths[2]! (getNormalizedTarget 2) rawFrame02Block0514=true := adjacent_block_sound 2 (by decide) rawFrame02Block0514 rawFrame02Block0514_adjacent_checked
theorem rawFrame02Block0514_size_checked : (rawFrame02Block0514.size==256)=true := by decide +kernel
theorem rawFrame02Block0514_boundary_checked : decide (rawFrame02Block0513[rawFrame02Block0513.size-1]!.singletonWord < rawFrame02Block0514[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame02Block0514_checked

theorem rawFrame02Block0515_adjacent_checked : adjacentBlockCheck (getRawFrame 2) targetLengths[2]! (getNormalizedTarget 2) (familyProgram 2) rawFrame02Block0515=true := by decide +kernel
theorem rawFrame02Block0515_checked : blockCheck (getRawFrame 2) targetLengths[2]! (getNormalizedTarget 2) rawFrame02Block0515=true := adjacent_block_sound 2 (by decide) rawFrame02Block0515 rawFrame02Block0515_adjacent_checked
theorem rawFrame02Block0515_size_checked : (rawFrame02Block0515.size==256)=true := by decide +kernel
theorem rawFrame02Block0515_boundary_checked : decide (rawFrame02Block0514[rawFrame02Block0514.size-1]!.singletonWord < rawFrame02Block0515[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame02Block0515_checked

theorem rawFrame02Block0516_adjacent_checked : adjacentBlockCheck (getRawFrame 2) targetLengths[2]! (getNormalizedTarget 2) (familyProgram 2) rawFrame02Block0516=true := by decide +kernel
theorem rawFrame02Block0516_checked : blockCheck (getRawFrame 2) targetLengths[2]! (getNormalizedTarget 2) rawFrame02Block0516=true := adjacent_block_sound 2 (by decide) rawFrame02Block0516 rawFrame02Block0516_adjacent_checked
theorem rawFrame02Block0516_size_checked : (rawFrame02Block0516.size==256)=true := by decide +kernel
theorem rawFrame02Block0516_boundary_checked : decide (rawFrame02Block0515[rawFrame02Block0515.size-1]!.singletonWord < rawFrame02Block0516[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame02Block0516_checked

theorem rawFrame02Block0517_adjacent_checked : adjacentBlockCheck (getRawFrame 2) targetLengths[2]! (getNormalizedTarget 2) (familyProgram 2) rawFrame02Block0517=true := by decide +kernel
theorem rawFrame02Block0517_checked : blockCheck (getRawFrame 2) targetLengths[2]! (getNormalizedTarget 2) rawFrame02Block0517=true := adjacent_block_sound 2 (by decide) rawFrame02Block0517 rawFrame02Block0517_adjacent_checked
theorem rawFrame02Block0517_size_checked : (rawFrame02Block0517.size==256)=true := by decide +kernel
theorem rawFrame02Block0517_boundary_checked : decide (rawFrame02Block0516[rawFrame02Block0516.size-1]!.singletonWord < rawFrame02Block0517[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame02Block0517_checked

theorem rawFrame02Block0518_adjacent_checked : adjacentBlockCheck (getRawFrame 2) targetLengths[2]! (getNormalizedTarget 2) (familyProgram 2) rawFrame02Block0518=true := by decide +kernel
theorem rawFrame02Block0518_checked : blockCheck (getRawFrame 2) targetLengths[2]! (getNormalizedTarget 2) rawFrame02Block0518=true := adjacent_block_sound 2 (by decide) rawFrame02Block0518 rawFrame02Block0518_adjacent_checked
theorem rawFrame02Block0518_size_checked : (rawFrame02Block0518.size==256)=true := by decide +kernel
theorem rawFrame02Block0518_boundary_checked : decide (rawFrame02Block0517[rawFrame02Block0517.size-1]!.singletonWord < rawFrame02Block0518[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame02Block0518_checked

theorem rawFrame02Block0519_adjacent_checked : adjacentBlockCheck (getRawFrame 2) targetLengths[2]! (getNormalizedTarget 2) (familyProgram 2) rawFrame02Block0519=true := by decide +kernel
theorem rawFrame02Block0519_checked : blockCheck (getRawFrame 2) targetLengths[2]! (getNormalizedTarget 2) rawFrame02Block0519=true := adjacent_block_sound 2 (by decide) rawFrame02Block0519 rawFrame02Block0519_adjacent_checked
theorem rawFrame02Block0519_size_checked : (rawFrame02Block0519.size==256)=true := by decide +kernel
theorem rawFrame02Block0519_boundary_checked : decide (rawFrame02Block0518[rawFrame02Block0518.size-1]!.singletonWord < rawFrame02Block0519[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame02Block0519_checked

theorem rawFrame02Block0520_adjacent_checked : adjacentBlockCheck (getRawFrame 2) targetLengths[2]! (getNormalizedTarget 2) (familyProgram 2) rawFrame02Block0520=true := by decide +kernel
theorem rawFrame02Block0520_checked : blockCheck (getRawFrame 2) targetLengths[2]! (getNormalizedTarget 2) rawFrame02Block0520=true := adjacent_block_sound 2 (by decide) rawFrame02Block0520 rawFrame02Block0520_adjacent_checked
theorem rawFrame02Block0520_size_checked : (rawFrame02Block0520.size==256)=true := by decide +kernel
theorem rawFrame02Block0520_boundary_checked : decide (rawFrame02Block0519[rawFrame02Block0519.size-1]!.singletonWord < rawFrame02Block0520[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame02Block0520_checked

theorem rawFrame02Block0521_adjacent_checked : adjacentBlockCheck (getRawFrame 2) targetLengths[2]! (getNormalizedTarget 2) (familyProgram 2) rawFrame02Block0521=true := by decide +kernel
theorem rawFrame02Block0521_checked : blockCheck (getRawFrame 2) targetLengths[2]! (getNormalizedTarget 2) rawFrame02Block0521=true := adjacent_block_sound 2 (by decide) rawFrame02Block0521 rawFrame02Block0521_adjacent_checked
theorem rawFrame02Block0521_size_checked : (rawFrame02Block0521.size==256)=true := by decide +kernel
theorem rawFrame02Block0521_boundary_checked : decide (rawFrame02Block0520[rawFrame02Block0520.size-1]!.singletonWord < rawFrame02Block0521[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame02Block0521_checked

theorem rawFrame02Block0522_adjacent_checked : adjacentBlockCheck (getRawFrame 2) targetLengths[2]! (getNormalizedTarget 2) (familyProgram 2) rawFrame02Block0522=true := by decide +kernel
theorem rawFrame02Block0522_checked : blockCheck (getRawFrame 2) targetLengths[2]! (getNormalizedTarget 2) rawFrame02Block0522=true := adjacent_block_sound 2 (by decide) rawFrame02Block0522 rawFrame02Block0522_adjacent_checked
theorem rawFrame02Block0522_size_checked : (rawFrame02Block0522.size==256)=true := by decide +kernel
theorem rawFrame02Block0522_boundary_checked : decide (rawFrame02Block0521[rawFrame02Block0521.size-1]!.singletonWord < rawFrame02Block0522[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame02Block0522_checked

theorem rawFrame02Block0523_adjacent_checked : adjacentBlockCheck (getRawFrame 2) targetLengths[2]! (getNormalizedTarget 2) (familyProgram 2) rawFrame02Block0523=true := by decide +kernel
theorem rawFrame02Block0523_checked : blockCheck (getRawFrame 2) targetLengths[2]! (getNormalizedTarget 2) rawFrame02Block0523=true := adjacent_block_sound 2 (by decide) rawFrame02Block0523 rawFrame02Block0523_adjacent_checked
theorem rawFrame02Block0523_size_checked : (rawFrame02Block0523.size==256)=true := by decide +kernel
theorem rawFrame02Block0523_boundary_checked : decide (rawFrame02Block0522[rawFrame02Block0522.size-1]!.singletonWord < rawFrame02Block0523[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame02Block0523_checked

theorem rawFrame02Block0524_adjacent_checked : adjacentBlockCheck (getRawFrame 2) targetLengths[2]! (getNormalizedTarget 2) (familyProgram 2) rawFrame02Block0524=true := by decide +kernel
theorem rawFrame02Block0524_checked : blockCheck (getRawFrame 2) targetLengths[2]! (getNormalizedTarget 2) rawFrame02Block0524=true := adjacent_block_sound 2 (by decide) rawFrame02Block0524 rawFrame02Block0524_adjacent_checked
theorem rawFrame02Block0524_size_checked : (rawFrame02Block0524.size==256)=true := by decide +kernel
theorem rawFrame02Block0524_boundary_checked : decide (rawFrame02Block0523[rawFrame02Block0523.size-1]!.singletonWord < rawFrame02Block0524[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame02Block0524_checked

theorem rawFrame02Block0525_adjacent_checked : adjacentBlockCheck (getRawFrame 2) targetLengths[2]! (getNormalizedTarget 2) (familyProgram 2) rawFrame02Block0525=true := by decide +kernel
theorem rawFrame02Block0525_checked : blockCheck (getRawFrame 2) targetLengths[2]! (getNormalizedTarget 2) rawFrame02Block0525=true := adjacent_block_sound 2 (by decide) rawFrame02Block0525 rawFrame02Block0525_adjacent_checked
theorem rawFrame02Block0525_size_checked : (rawFrame02Block0525.size==256)=true := by decide +kernel
theorem rawFrame02Block0525_boundary_checked : decide (rawFrame02Block0524[rawFrame02Block0524.size-1]!.singletonWord < rawFrame02Block0525[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame02Block0525_checked

theorem rawFrame02Block0526_adjacent_checked : adjacentBlockCheck (getRawFrame 2) targetLengths[2]! (getNormalizedTarget 2) (familyProgram 2) rawFrame02Block0526=true := by decide +kernel
theorem rawFrame02Block0526_checked : blockCheck (getRawFrame 2) targetLengths[2]! (getNormalizedTarget 2) rawFrame02Block0526=true := adjacent_block_sound 2 (by decide) rawFrame02Block0526 rawFrame02Block0526_adjacent_checked
theorem rawFrame02Block0526_size_checked : (rawFrame02Block0526.size==256)=true := by decide +kernel
theorem rawFrame02Block0526_boundary_checked : decide (rawFrame02Block0525[rawFrame02Block0525.size-1]!.singletonWord < rawFrame02Block0526[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame02Block0526_checked

theorem rawFrame02Block0527_adjacent_checked : adjacentBlockCheck (getRawFrame 2) targetLengths[2]! (getNormalizedTarget 2) (familyProgram 2) rawFrame02Block0527=true := by decide +kernel
theorem rawFrame02Block0527_checked : blockCheck (getRawFrame 2) targetLengths[2]! (getNormalizedTarget 2) rawFrame02Block0527=true := adjacent_block_sound 2 (by decide) rawFrame02Block0527 rawFrame02Block0527_adjacent_checked
theorem rawFrame02Block0527_size_checked : (rawFrame02Block0527.size==256)=true := by decide +kernel
theorem rawFrame02Block0527_boundary_checked : decide (rawFrame02Block0526[rawFrame02Block0526.size-1]!.singletonWord < rawFrame02Block0527[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame02Block0527_checked

theorem rawFrame02Block0528_adjacent_checked : adjacentBlockCheck (getRawFrame 2) targetLengths[2]! (getNormalizedTarget 2) (familyProgram 2) rawFrame02Block0528=true := by decide +kernel
theorem rawFrame02Block0528_checked : blockCheck (getRawFrame 2) targetLengths[2]! (getNormalizedTarget 2) rawFrame02Block0528=true := adjacent_block_sound 2 (by decide) rawFrame02Block0528 rawFrame02Block0528_adjacent_checked
theorem rawFrame02Block0528_size_checked : (rawFrame02Block0528.size==256)=true := by decide +kernel
theorem rawFrame02Block0528_boundary_checked : decide (rawFrame02Block0527[rawFrame02Block0527.size-1]!.singletonWord < rawFrame02Block0528[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame02Block0528_checked

theorem rawFrame02Block0529_adjacent_checked : adjacentBlockCheck (getRawFrame 2) targetLengths[2]! (getNormalizedTarget 2) (familyProgram 2) rawFrame02Block0529=true := by decide +kernel
theorem rawFrame02Block0529_checked : blockCheck (getRawFrame 2) targetLengths[2]! (getNormalizedTarget 2) rawFrame02Block0529=true := adjacent_block_sound 2 (by decide) rawFrame02Block0529 rawFrame02Block0529_adjacent_checked
theorem rawFrame02Block0529_size_checked : (rawFrame02Block0529.size==256)=true := by decide +kernel
theorem rawFrame02Block0529_boundary_checked : decide (rawFrame02Block0528[rawFrame02Block0528.size-1]!.singletonWord < rawFrame02Block0529[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame02Block0529_checked

theorem rawFrame02Block0530_adjacent_checked : adjacentBlockCheck (getRawFrame 2) targetLengths[2]! (getNormalizedTarget 2) (familyProgram 2) rawFrame02Block0530=true := by decide +kernel
theorem rawFrame02Block0530_checked : blockCheck (getRawFrame 2) targetLengths[2]! (getNormalizedTarget 2) rawFrame02Block0530=true := adjacent_block_sound 2 (by decide) rawFrame02Block0530 rawFrame02Block0530_adjacent_checked
theorem rawFrame02Block0530_size_checked : (rawFrame02Block0530.size==256)=true := by decide +kernel
theorem rawFrame02Block0530_boundary_checked : decide (rawFrame02Block0529[rawFrame02Block0529.size-1]!.singletonWord < rawFrame02Block0530[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame02Block0530_checked

theorem rawFrame02Block0531_adjacent_checked : adjacentBlockCheck (getRawFrame 2) targetLengths[2]! (getNormalizedTarget 2) (familyProgram 2) rawFrame02Block0531=true := by decide +kernel
theorem rawFrame02Block0531_checked : blockCheck (getRawFrame 2) targetLengths[2]! (getNormalizedTarget 2) rawFrame02Block0531=true := adjacent_block_sound 2 (by decide) rawFrame02Block0531 rawFrame02Block0531_adjacent_checked
theorem rawFrame02Block0531_size_checked : (rawFrame02Block0531.size==256)=true := by decide +kernel
theorem rawFrame02Block0531_boundary_checked : decide (rawFrame02Block0530[rawFrame02Block0530.size-1]!.singletonWord < rawFrame02Block0531[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame02Block0531_checked

theorem rawFrame02Block0532_adjacent_checked : adjacentBlockCheck (getRawFrame 2) targetLengths[2]! (getNormalizedTarget 2) (familyProgram 2) rawFrame02Block0532=true := by decide +kernel
theorem rawFrame02Block0532_checked : blockCheck (getRawFrame 2) targetLengths[2]! (getNormalizedTarget 2) rawFrame02Block0532=true := adjacent_block_sound 2 (by decide) rawFrame02Block0532 rawFrame02Block0532_adjacent_checked
theorem rawFrame02Block0532_size_checked : (rawFrame02Block0532.size==256)=true := by decide +kernel
theorem rawFrame02Block0532_boundary_checked : decide (rawFrame02Block0531[rawFrame02Block0531.size-1]!.singletonWord < rawFrame02Block0532[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame02Block0532_checked

theorem rawFrame02Block0533_adjacent_checked : adjacentBlockCheck (getRawFrame 2) targetLengths[2]! (getNormalizedTarget 2) (familyProgram 2) rawFrame02Block0533=true := by decide +kernel
theorem rawFrame02Block0533_checked : blockCheck (getRawFrame 2) targetLengths[2]! (getNormalizedTarget 2) rawFrame02Block0533=true := adjacent_block_sound 2 (by decide) rawFrame02Block0533 rawFrame02Block0533_adjacent_checked
theorem rawFrame02Block0533_size_checked : (rawFrame02Block0533.size==256)=true := by decide +kernel
theorem rawFrame02Block0533_boundary_checked : decide (rawFrame02Block0532[rawFrame02Block0532.size-1]!.singletonWord < rawFrame02Block0533[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame02Block0533_checked

theorem rawFrame02Block0534_adjacent_checked : adjacentBlockCheck (getRawFrame 2) targetLengths[2]! (getNormalizedTarget 2) (familyProgram 2) rawFrame02Block0534=true := by decide +kernel
theorem rawFrame02Block0534_checked : blockCheck (getRawFrame 2) targetLengths[2]! (getNormalizedTarget 2) rawFrame02Block0534=true := adjacent_block_sound 2 (by decide) rawFrame02Block0534 rawFrame02Block0534_adjacent_checked
theorem rawFrame02Block0534_size_checked : (rawFrame02Block0534.size==256)=true := by decide +kernel
theorem rawFrame02Block0534_boundary_checked : decide (rawFrame02Block0533[rawFrame02Block0533.size-1]!.singletonWord < rawFrame02Block0534[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame02Block0534_checked

theorem rawFrame02Block0535_adjacent_checked : adjacentBlockCheck (getRawFrame 2) targetLengths[2]! (getNormalizedTarget 2) (familyProgram 2) rawFrame02Block0535=true := by decide +kernel
theorem rawFrame02Block0535_checked : blockCheck (getRawFrame 2) targetLengths[2]! (getNormalizedTarget 2) rawFrame02Block0535=true := adjacent_block_sound 2 (by decide) rawFrame02Block0535 rawFrame02Block0535_adjacent_checked
theorem rawFrame02Block0535_size_checked : (rawFrame02Block0535.size==256)=true := by decide +kernel
theorem rawFrame02Block0535_boundary_checked : decide (rawFrame02Block0534[rawFrame02Block0534.size-1]!.singletonWord < rawFrame02Block0535[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame02Block0535_checked

theorem rawFrame02Block0536_adjacent_checked : adjacentBlockCheck (getRawFrame 2) targetLengths[2]! (getNormalizedTarget 2) (familyProgram 2) rawFrame02Block0536=true := by decide +kernel
theorem rawFrame02Block0536_checked : blockCheck (getRawFrame 2) targetLengths[2]! (getNormalizedTarget 2) rawFrame02Block0536=true := adjacent_block_sound 2 (by decide) rawFrame02Block0536 rawFrame02Block0536_adjacent_checked
theorem rawFrame02Block0536_size_checked : (rawFrame02Block0536.size==256)=true := by decide +kernel
theorem rawFrame02Block0536_boundary_checked : decide (rawFrame02Block0535[rawFrame02Block0535.size-1]!.singletonWord < rawFrame02Block0536[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame02Block0536_checked

theorem rawFrame02Block0537_adjacent_checked : adjacentBlockCheck (getRawFrame 2) targetLengths[2]! (getNormalizedTarget 2) (familyProgram 2) rawFrame02Block0537=true := by decide +kernel
theorem rawFrame02Block0537_checked : blockCheck (getRawFrame 2) targetLengths[2]! (getNormalizedTarget 2) rawFrame02Block0537=true := adjacent_block_sound 2 (by decide) rawFrame02Block0537 rawFrame02Block0537_adjacent_checked
theorem rawFrame02Block0537_size_checked : (rawFrame02Block0537.size==256)=true := by decide +kernel
theorem rawFrame02Block0537_boundary_checked : decide (rawFrame02Block0536[rawFrame02Block0536.size-1]!.singletonWord < rawFrame02Block0537[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame02Block0537_checked

theorem rawFrame02Block0538_adjacent_checked : adjacentBlockCheck (getRawFrame 2) targetLengths[2]! (getNormalizedTarget 2) (familyProgram 2) rawFrame02Block0538=true := by decide +kernel
theorem rawFrame02Block0538_checked : blockCheck (getRawFrame 2) targetLengths[2]! (getNormalizedTarget 2) rawFrame02Block0538=true := adjacent_block_sound 2 (by decide) rawFrame02Block0538 rawFrame02Block0538_adjacent_checked
theorem rawFrame02Block0538_size_checked : (rawFrame02Block0538.size==256)=true := by decide +kernel
theorem rawFrame02Block0538_boundary_checked : decide (rawFrame02Block0537[rawFrame02Block0537.size-1]!.singletonWord < rawFrame02Block0538[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame02Block0538_checked

theorem rawFrame02Block0539_adjacent_checked : adjacentBlockCheck (getRawFrame 2) targetLengths[2]! (getNormalizedTarget 2) (familyProgram 2) rawFrame02Block0539=true := by decide +kernel
theorem rawFrame02Block0539_checked : blockCheck (getRawFrame 2) targetLengths[2]! (getNormalizedTarget 2) rawFrame02Block0539=true := adjacent_block_sound 2 (by decide) rawFrame02Block0539 rawFrame02Block0539_adjacent_checked
theorem rawFrame02Block0539_size_checked : (rawFrame02Block0539.size==256)=true := by decide +kernel
theorem rawFrame02Block0539_boundary_checked : decide (rawFrame02Block0538[rawFrame02Block0538.size-1]!.singletonWord < rawFrame02Block0539[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame02Block0539_checked

theorem rawFrame02Block0540_adjacent_checked : adjacentBlockCheck (getRawFrame 2) targetLengths[2]! (getNormalizedTarget 2) (familyProgram 2) rawFrame02Block0540=true := by decide +kernel
theorem rawFrame02Block0540_checked : blockCheck (getRawFrame 2) targetLengths[2]! (getNormalizedTarget 2) rawFrame02Block0540=true := adjacent_block_sound 2 (by decide) rawFrame02Block0540 rawFrame02Block0540_adjacent_checked
theorem rawFrame02Block0540_size_checked : (rawFrame02Block0540.size==256)=true := by decide +kernel
theorem rawFrame02Block0540_boundary_checked : decide (rawFrame02Block0539[rawFrame02Block0539.size-1]!.singletonWord < rawFrame02Block0540[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame02Block0540_checked

theorem rawFrame02Block0541_adjacent_checked : adjacentBlockCheck (getRawFrame 2) targetLengths[2]! (getNormalizedTarget 2) (familyProgram 2) rawFrame02Block0541=true := by decide +kernel
theorem rawFrame02Block0541_checked : blockCheck (getRawFrame 2) targetLengths[2]! (getNormalizedTarget 2) rawFrame02Block0541=true := adjacent_block_sound 2 (by decide) rawFrame02Block0541 rawFrame02Block0541_adjacent_checked
theorem rawFrame02Block0541_size_checked : (rawFrame02Block0541.size==256)=true := by decide +kernel
theorem rawFrame02Block0541_boundary_checked : decide (rawFrame02Block0540[rawFrame02Block0540.size-1]!.singletonWord < rawFrame02Block0541[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame02Block0541_checked

theorem rawFrame02Block0542_adjacent_checked : adjacentBlockCheck (getRawFrame 2) targetLengths[2]! (getNormalizedTarget 2) (familyProgram 2) rawFrame02Block0542=true := by decide +kernel
theorem rawFrame02Block0542_checked : blockCheck (getRawFrame 2) targetLengths[2]! (getNormalizedTarget 2) rawFrame02Block0542=true := adjacent_block_sound 2 (by decide) rawFrame02Block0542 rawFrame02Block0542_adjacent_checked
theorem rawFrame02Block0542_size_checked : (rawFrame02Block0542.size==256)=true := by decide +kernel
theorem rawFrame02Block0542_boundary_checked : decide (rawFrame02Block0541[rawFrame02Block0541.size-1]!.singletonWord < rawFrame02Block0542[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame02Block0542_checked

theorem rawFrame02Block0543_adjacent_checked : adjacentBlockCheck (getRawFrame 2) targetLengths[2]! (getNormalizedTarget 2) (familyProgram 2) rawFrame02Block0543=true := by decide +kernel
theorem rawFrame02Block0543_checked : blockCheck (getRawFrame 2) targetLengths[2]! (getNormalizedTarget 2) rawFrame02Block0543=true := adjacent_block_sound 2 (by decide) rawFrame02Block0543 rawFrame02Block0543_adjacent_checked
theorem rawFrame02Block0543_size_checked : (rawFrame02Block0543.size==256)=true := by decide +kernel
theorem rawFrame02Block0543_boundary_checked : decide (rawFrame02Block0542[rawFrame02Block0542.size-1]!.singletonWord < rawFrame02Block0543[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame02Block0543_checked

end TanukiP62.RawSyndromeCover.CertificateData
