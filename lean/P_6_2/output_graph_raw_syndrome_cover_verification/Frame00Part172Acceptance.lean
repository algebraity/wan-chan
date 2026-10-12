import P_6_2.output_graph_raw_syndrome_cover_verification.Frame00Part172
import P_6_2.output_graph_raw_syndrome_cover_verification.Frames
import P_6_2.output_graph_raw_syndrome_cover_verification.NormalizedTargets
import P_6_2.output_graph_raw_syndrome_cover_verification.Checks
import P_6_2.output_graph_raw_syndrome_cover_verification.AdjacentListEvaluation
import P_6_2.output_graph_raw_syndrome_cover_verification.Frame00Part171
namespace TanukiP62.RawSyndromeCover.CertificateData
open CoordinateSwapEvaluation
set_option maxHeartbeats 0
set_option maxRecDepth 100000

theorem rawFrame00Block5504_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block5504=true := by decide +kernel
theorem rawFrame00Block5504_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block5504=true := adjacent_block_sound 0 (by decide) rawFrame00Block5504 rawFrame00Block5504_adjacent_checked
theorem rawFrame00Block5504_size_checked : (rawFrame00Block5504.size==256)=true := by decide +kernel
theorem rawFrame00Block5504_boundary_checked : decide (rawFrame00Block5503[rawFrame00Block5503.size-1]!.singletonWord < rawFrame00Block5504[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block5504_checked

theorem rawFrame00Block5505_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block5505=true := by decide +kernel
theorem rawFrame00Block5505_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block5505=true := adjacent_block_sound 0 (by decide) rawFrame00Block5505 rawFrame00Block5505_adjacent_checked
theorem rawFrame00Block5505_size_checked : (rawFrame00Block5505.size==256)=true := by decide +kernel
theorem rawFrame00Block5505_boundary_checked : decide (rawFrame00Block5504[rawFrame00Block5504.size-1]!.singletonWord < rawFrame00Block5505[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block5505_checked

theorem rawFrame00Block5506_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block5506=true := by decide +kernel
theorem rawFrame00Block5506_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block5506=true := adjacent_block_sound 0 (by decide) rawFrame00Block5506 rawFrame00Block5506_adjacent_checked
theorem rawFrame00Block5506_size_checked : (rawFrame00Block5506.size==256)=true := by decide +kernel
theorem rawFrame00Block5506_boundary_checked : decide (rawFrame00Block5505[rawFrame00Block5505.size-1]!.singletonWord < rawFrame00Block5506[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block5506_checked

theorem rawFrame00Block5507_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block5507=true := by decide +kernel
theorem rawFrame00Block5507_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block5507=true := adjacent_block_sound 0 (by decide) rawFrame00Block5507 rawFrame00Block5507_adjacent_checked
theorem rawFrame00Block5507_size_checked : (rawFrame00Block5507.size==256)=true := by decide +kernel
theorem rawFrame00Block5507_boundary_checked : decide (rawFrame00Block5506[rawFrame00Block5506.size-1]!.singletonWord < rawFrame00Block5507[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block5507_checked

theorem rawFrame00Block5508_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block5508=true := by decide +kernel
theorem rawFrame00Block5508_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block5508=true := adjacent_block_sound 0 (by decide) rawFrame00Block5508 rawFrame00Block5508_adjacent_checked
theorem rawFrame00Block5508_size_checked : (rawFrame00Block5508.size==256)=true := by decide +kernel
theorem rawFrame00Block5508_boundary_checked : decide (rawFrame00Block5507[rawFrame00Block5507.size-1]!.singletonWord < rawFrame00Block5508[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block5508_checked

theorem rawFrame00Block5509_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block5509=true := by decide +kernel
theorem rawFrame00Block5509_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block5509=true := adjacent_block_sound 0 (by decide) rawFrame00Block5509 rawFrame00Block5509_adjacent_checked
theorem rawFrame00Block5509_size_checked : (rawFrame00Block5509.size==256)=true := by decide +kernel
theorem rawFrame00Block5509_boundary_checked : decide (rawFrame00Block5508[rawFrame00Block5508.size-1]!.singletonWord < rawFrame00Block5509[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block5509_checked

theorem rawFrame00Block5510_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block5510=true := by decide +kernel
theorem rawFrame00Block5510_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block5510=true := adjacent_block_sound 0 (by decide) rawFrame00Block5510 rawFrame00Block5510_adjacent_checked
theorem rawFrame00Block5510_size_checked : (rawFrame00Block5510.size==256)=true := by decide +kernel
theorem rawFrame00Block5510_boundary_checked : decide (rawFrame00Block5509[rawFrame00Block5509.size-1]!.singletonWord < rawFrame00Block5510[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block5510_checked

theorem rawFrame00Block5511_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block5511=true := by decide +kernel
theorem rawFrame00Block5511_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block5511=true := adjacent_block_sound 0 (by decide) rawFrame00Block5511 rawFrame00Block5511_adjacent_checked
theorem rawFrame00Block5511_size_checked : (rawFrame00Block5511.size==256)=true := by decide +kernel
theorem rawFrame00Block5511_boundary_checked : decide (rawFrame00Block5510[rawFrame00Block5510.size-1]!.singletonWord < rawFrame00Block5511[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block5511_checked

theorem rawFrame00Block5512_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block5512=true := by decide +kernel
theorem rawFrame00Block5512_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block5512=true := adjacent_block_sound 0 (by decide) rawFrame00Block5512 rawFrame00Block5512_adjacent_checked
theorem rawFrame00Block5512_size_checked : (rawFrame00Block5512.size==256)=true := by decide +kernel
theorem rawFrame00Block5512_boundary_checked : decide (rawFrame00Block5511[rawFrame00Block5511.size-1]!.singletonWord < rawFrame00Block5512[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block5512_checked

theorem rawFrame00Block5513_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block5513=true := by decide +kernel
theorem rawFrame00Block5513_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block5513=true := adjacent_block_sound 0 (by decide) rawFrame00Block5513 rawFrame00Block5513_adjacent_checked
theorem rawFrame00Block5513_size_checked : (rawFrame00Block5513.size==256)=true := by decide +kernel
theorem rawFrame00Block5513_boundary_checked : decide (rawFrame00Block5512[rawFrame00Block5512.size-1]!.singletonWord < rawFrame00Block5513[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block5513_checked

theorem rawFrame00Block5514_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block5514=true := by decide +kernel
theorem rawFrame00Block5514_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block5514=true := adjacent_block_sound 0 (by decide) rawFrame00Block5514 rawFrame00Block5514_adjacent_checked
theorem rawFrame00Block5514_size_checked : (rawFrame00Block5514.size==256)=true := by decide +kernel
theorem rawFrame00Block5514_boundary_checked : decide (rawFrame00Block5513[rawFrame00Block5513.size-1]!.singletonWord < rawFrame00Block5514[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block5514_checked

theorem rawFrame00Block5515_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block5515=true := by decide +kernel
theorem rawFrame00Block5515_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block5515=true := adjacent_block_sound 0 (by decide) rawFrame00Block5515 rawFrame00Block5515_adjacent_checked
theorem rawFrame00Block5515_size_checked : (rawFrame00Block5515.size==256)=true := by decide +kernel
theorem rawFrame00Block5515_boundary_checked : decide (rawFrame00Block5514[rawFrame00Block5514.size-1]!.singletonWord < rawFrame00Block5515[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block5515_checked

theorem rawFrame00Block5516_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block5516=true := by decide +kernel
theorem rawFrame00Block5516_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block5516=true := adjacent_block_sound 0 (by decide) rawFrame00Block5516 rawFrame00Block5516_adjacent_checked
theorem rawFrame00Block5516_size_checked : (rawFrame00Block5516.size==256)=true := by decide +kernel
theorem rawFrame00Block5516_boundary_checked : decide (rawFrame00Block5515[rawFrame00Block5515.size-1]!.singletonWord < rawFrame00Block5516[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block5516_checked

theorem rawFrame00Block5517_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block5517=true := by decide +kernel
theorem rawFrame00Block5517_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block5517=true := adjacent_block_sound 0 (by decide) rawFrame00Block5517 rawFrame00Block5517_adjacent_checked
theorem rawFrame00Block5517_size_checked : (rawFrame00Block5517.size==256)=true := by decide +kernel
theorem rawFrame00Block5517_boundary_checked : decide (rawFrame00Block5516[rawFrame00Block5516.size-1]!.singletonWord < rawFrame00Block5517[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block5517_checked

theorem rawFrame00Block5518_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block5518=true := by decide +kernel
theorem rawFrame00Block5518_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block5518=true := adjacent_block_sound 0 (by decide) rawFrame00Block5518 rawFrame00Block5518_adjacent_checked
theorem rawFrame00Block5518_size_checked : (rawFrame00Block5518.size==256)=true := by decide +kernel
theorem rawFrame00Block5518_boundary_checked : decide (rawFrame00Block5517[rawFrame00Block5517.size-1]!.singletonWord < rawFrame00Block5518[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block5518_checked

theorem rawFrame00Block5519_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block5519=true := by decide +kernel
theorem rawFrame00Block5519_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block5519=true := adjacent_block_sound 0 (by decide) rawFrame00Block5519 rawFrame00Block5519_adjacent_checked
theorem rawFrame00Block5519_size_checked : (rawFrame00Block5519.size==256)=true := by decide +kernel
theorem rawFrame00Block5519_boundary_checked : decide (rawFrame00Block5518[rawFrame00Block5518.size-1]!.singletonWord < rawFrame00Block5519[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block5519_checked

theorem rawFrame00Block5520_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block5520=true := by decide +kernel
theorem rawFrame00Block5520_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block5520=true := adjacent_block_sound 0 (by decide) rawFrame00Block5520 rawFrame00Block5520_adjacent_checked
theorem rawFrame00Block5520_size_checked : (rawFrame00Block5520.size==256)=true := by decide +kernel
theorem rawFrame00Block5520_boundary_checked : decide (rawFrame00Block5519[rawFrame00Block5519.size-1]!.singletonWord < rawFrame00Block5520[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block5520_checked

theorem rawFrame00Block5521_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block5521=true := by decide +kernel
theorem rawFrame00Block5521_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block5521=true := adjacent_block_sound 0 (by decide) rawFrame00Block5521 rawFrame00Block5521_adjacent_checked
theorem rawFrame00Block5521_size_checked : (rawFrame00Block5521.size==256)=true := by decide +kernel
theorem rawFrame00Block5521_boundary_checked : decide (rawFrame00Block5520[rawFrame00Block5520.size-1]!.singletonWord < rawFrame00Block5521[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block5521_checked

theorem rawFrame00Block5522_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block5522=true := by decide +kernel
theorem rawFrame00Block5522_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block5522=true := adjacent_block_sound 0 (by decide) rawFrame00Block5522 rawFrame00Block5522_adjacent_checked
theorem rawFrame00Block5522_size_checked : (rawFrame00Block5522.size==256)=true := by decide +kernel
theorem rawFrame00Block5522_boundary_checked : decide (rawFrame00Block5521[rawFrame00Block5521.size-1]!.singletonWord < rawFrame00Block5522[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block5522_checked

theorem rawFrame00Block5523_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block5523=true := by decide +kernel
theorem rawFrame00Block5523_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block5523=true := adjacent_block_sound 0 (by decide) rawFrame00Block5523 rawFrame00Block5523_adjacent_checked
theorem rawFrame00Block5523_size_checked : (rawFrame00Block5523.size==256)=true := by decide +kernel
theorem rawFrame00Block5523_boundary_checked : decide (rawFrame00Block5522[rawFrame00Block5522.size-1]!.singletonWord < rawFrame00Block5523[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block5523_checked

theorem rawFrame00Block5524_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block5524=true := by decide +kernel
theorem rawFrame00Block5524_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block5524=true := adjacent_block_sound 0 (by decide) rawFrame00Block5524 rawFrame00Block5524_adjacent_checked
theorem rawFrame00Block5524_size_checked : (rawFrame00Block5524.size==256)=true := by decide +kernel
theorem rawFrame00Block5524_boundary_checked : decide (rawFrame00Block5523[rawFrame00Block5523.size-1]!.singletonWord < rawFrame00Block5524[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block5524_checked

theorem rawFrame00Block5525_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block5525=true := by decide +kernel
theorem rawFrame00Block5525_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block5525=true := adjacent_block_sound 0 (by decide) rawFrame00Block5525 rawFrame00Block5525_adjacent_checked
theorem rawFrame00Block5525_size_checked : (rawFrame00Block5525.size==256)=true := by decide +kernel
theorem rawFrame00Block5525_boundary_checked : decide (rawFrame00Block5524[rawFrame00Block5524.size-1]!.singletonWord < rawFrame00Block5525[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block5525_checked

theorem rawFrame00Block5526_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block5526=true := by decide +kernel
theorem rawFrame00Block5526_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block5526=true := adjacent_block_sound 0 (by decide) rawFrame00Block5526 rawFrame00Block5526_adjacent_checked
theorem rawFrame00Block5526_size_checked : (rawFrame00Block5526.size==256)=true := by decide +kernel
theorem rawFrame00Block5526_boundary_checked : decide (rawFrame00Block5525[rawFrame00Block5525.size-1]!.singletonWord < rawFrame00Block5526[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block5526_checked

theorem rawFrame00Block5527_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block5527=true := by decide +kernel
theorem rawFrame00Block5527_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block5527=true := adjacent_block_sound 0 (by decide) rawFrame00Block5527 rawFrame00Block5527_adjacent_checked
theorem rawFrame00Block5527_size_checked : (rawFrame00Block5527.size==256)=true := by decide +kernel
theorem rawFrame00Block5527_boundary_checked : decide (rawFrame00Block5526[rawFrame00Block5526.size-1]!.singletonWord < rawFrame00Block5527[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block5527_checked

theorem rawFrame00Block5528_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block5528=true := by decide +kernel
theorem rawFrame00Block5528_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block5528=true := adjacent_block_sound 0 (by decide) rawFrame00Block5528 rawFrame00Block5528_adjacent_checked
theorem rawFrame00Block5528_size_checked : (rawFrame00Block5528.size==256)=true := by decide +kernel
theorem rawFrame00Block5528_boundary_checked : decide (rawFrame00Block5527[rawFrame00Block5527.size-1]!.singletonWord < rawFrame00Block5528[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block5528_checked

theorem rawFrame00Block5529_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block5529=true := by decide +kernel
theorem rawFrame00Block5529_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block5529=true := adjacent_block_sound 0 (by decide) rawFrame00Block5529 rawFrame00Block5529_adjacent_checked
theorem rawFrame00Block5529_size_checked : (rawFrame00Block5529.size==256)=true := by decide +kernel
theorem rawFrame00Block5529_boundary_checked : decide (rawFrame00Block5528[rawFrame00Block5528.size-1]!.singletonWord < rawFrame00Block5529[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block5529_checked

theorem rawFrame00Block5530_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block5530=true := by decide +kernel
theorem rawFrame00Block5530_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block5530=true := adjacent_block_sound 0 (by decide) rawFrame00Block5530 rawFrame00Block5530_adjacent_checked
theorem rawFrame00Block5530_size_checked : (rawFrame00Block5530.size==256)=true := by decide +kernel
theorem rawFrame00Block5530_boundary_checked : decide (rawFrame00Block5529[rawFrame00Block5529.size-1]!.singletonWord < rawFrame00Block5530[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block5530_checked

theorem rawFrame00Block5531_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block5531=true := by decide +kernel
theorem rawFrame00Block5531_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block5531=true := adjacent_block_sound 0 (by decide) rawFrame00Block5531 rawFrame00Block5531_adjacent_checked
theorem rawFrame00Block5531_size_checked : (rawFrame00Block5531.size==256)=true := by decide +kernel
theorem rawFrame00Block5531_boundary_checked : decide (rawFrame00Block5530[rawFrame00Block5530.size-1]!.singletonWord < rawFrame00Block5531[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block5531_checked

theorem rawFrame00Block5532_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block5532=true := by decide +kernel
theorem rawFrame00Block5532_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block5532=true := adjacent_block_sound 0 (by decide) rawFrame00Block5532 rawFrame00Block5532_adjacent_checked
theorem rawFrame00Block5532_size_checked : (rawFrame00Block5532.size==256)=true := by decide +kernel
theorem rawFrame00Block5532_boundary_checked : decide (rawFrame00Block5531[rawFrame00Block5531.size-1]!.singletonWord < rawFrame00Block5532[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block5532_checked

theorem rawFrame00Block5533_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block5533=true := by decide +kernel
theorem rawFrame00Block5533_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block5533=true := adjacent_block_sound 0 (by decide) rawFrame00Block5533 rawFrame00Block5533_adjacent_checked
theorem rawFrame00Block5533_size_checked : (rawFrame00Block5533.size==256)=true := by decide +kernel
theorem rawFrame00Block5533_boundary_checked : decide (rawFrame00Block5532[rawFrame00Block5532.size-1]!.singletonWord < rawFrame00Block5533[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block5533_checked

theorem rawFrame00Block5534_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block5534=true := by decide +kernel
theorem rawFrame00Block5534_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block5534=true := adjacent_block_sound 0 (by decide) rawFrame00Block5534 rawFrame00Block5534_adjacent_checked
theorem rawFrame00Block5534_size_checked : (rawFrame00Block5534.size==256)=true := by decide +kernel
theorem rawFrame00Block5534_boundary_checked : decide (rawFrame00Block5533[rawFrame00Block5533.size-1]!.singletonWord < rawFrame00Block5534[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block5534_checked

theorem rawFrame00Block5535_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block5535=true := by decide +kernel
theorem rawFrame00Block5535_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block5535=true := adjacent_block_sound 0 (by decide) rawFrame00Block5535 rawFrame00Block5535_adjacent_checked
theorem rawFrame00Block5535_size_checked : (rawFrame00Block5535.size==256)=true := by decide +kernel
theorem rawFrame00Block5535_boundary_checked : decide (rawFrame00Block5534[rawFrame00Block5534.size-1]!.singletonWord < rawFrame00Block5535[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block5535_checked

end TanukiP62.RawSyndromeCover.CertificateData
