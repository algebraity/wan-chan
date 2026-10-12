import P_6_2.output_graph_raw_syndrome_cover_verification.Frame00Part141
import P_6_2.output_graph_raw_syndrome_cover_verification.Frames
import P_6_2.output_graph_raw_syndrome_cover_verification.NormalizedTargets
import P_6_2.output_graph_raw_syndrome_cover_verification.Checks
import P_6_2.output_graph_raw_syndrome_cover_verification.AdjacentListEvaluation
import P_6_2.output_graph_raw_syndrome_cover_verification.Frame00Part140
namespace TanukiP62.RawSyndromeCover.CertificateData
open CoordinateSwapEvaluation
set_option maxHeartbeats 0
set_option maxRecDepth 100000

theorem rawFrame00Block4512_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block4512=true := by decide +kernel
theorem rawFrame00Block4512_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block4512=true := adjacent_block_sound 0 (by decide) rawFrame00Block4512 rawFrame00Block4512_adjacent_checked
theorem rawFrame00Block4512_size_checked : (rawFrame00Block4512.size==256)=true := by decide +kernel
theorem rawFrame00Block4512_boundary_checked : decide (rawFrame00Block4511[rawFrame00Block4511.size-1]!.singletonWord < rawFrame00Block4512[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block4512_checked

theorem rawFrame00Block4513_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block4513=true := by decide +kernel
theorem rawFrame00Block4513_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block4513=true := adjacent_block_sound 0 (by decide) rawFrame00Block4513 rawFrame00Block4513_adjacent_checked
theorem rawFrame00Block4513_size_checked : (rawFrame00Block4513.size==256)=true := by decide +kernel
theorem rawFrame00Block4513_boundary_checked : decide (rawFrame00Block4512[rawFrame00Block4512.size-1]!.singletonWord < rawFrame00Block4513[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block4513_checked

theorem rawFrame00Block4514_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block4514=true := by decide +kernel
theorem rawFrame00Block4514_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block4514=true := adjacent_block_sound 0 (by decide) rawFrame00Block4514 rawFrame00Block4514_adjacent_checked
theorem rawFrame00Block4514_size_checked : (rawFrame00Block4514.size==256)=true := by decide +kernel
theorem rawFrame00Block4514_boundary_checked : decide (rawFrame00Block4513[rawFrame00Block4513.size-1]!.singletonWord < rawFrame00Block4514[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block4514_checked

theorem rawFrame00Block4515_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block4515=true := by decide +kernel
theorem rawFrame00Block4515_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block4515=true := adjacent_block_sound 0 (by decide) rawFrame00Block4515 rawFrame00Block4515_adjacent_checked
theorem rawFrame00Block4515_size_checked : (rawFrame00Block4515.size==256)=true := by decide +kernel
theorem rawFrame00Block4515_boundary_checked : decide (rawFrame00Block4514[rawFrame00Block4514.size-1]!.singletonWord < rawFrame00Block4515[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block4515_checked

theorem rawFrame00Block4516_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block4516=true := by decide +kernel
theorem rawFrame00Block4516_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block4516=true := adjacent_block_sound 0 (by decide) rawFrame00Block4516 rawFrame00Block4516_adjacent_checked
theorem rawFrame00Block4516_size_checked : (rawFrame00Block4516.size==256)=true := by decide +kernel
theorem rawFrame00Block4516_boundary_checked : decide (rawFrame00Block4515[rawFrame00Block4515.size-1]!.singletonWord < rawFrame00Block4516[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block4516_checked

theorem rawFrame00Block4517_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block4517=true := by decide +kernel
theorem rawFrame00Block4517_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block4517=true := adjacent_block_sound 0 (by decide) rawFrame00Block4517 rawFrame00Block4517_adjacent_checked
theorem rawFrame00Block4517_size_checked : (rawFrame00Block4517.size==256)=true := by decide +kernel
theorem rawFrame00Block4517_boundary_checked : decide (rawFrame00Block4516[rawFrame00Block4516.size-1]!.singletonWord < rawFrame00Block4517[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block4517_checked

theorem rawFrame00Block4518_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block4518=true := by decide +kernel
theorem rawFrame00Block4518_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block4518=true := adjacent_block_sound 0 (by decide) rawFrame00Block4518 rawFrame00Block4518_adjacent_checked
theorem rawFrame00Block4518_size_checked : (rawFrame00Block4518.size==256)=true := by decide +kernel
theorem rawFrame00Block4518_boundary_checked : decide (rawFrame00Block4517[rawFrame00Block4517.size-1]!.singletonWord < rawFrame00Block4518[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block4518_checked

theorem rawFrame00Block4519_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block4519=true := by decide +kernel
theorem rawFrame00Block4519_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block4519=true := adjacent_block_sound 0 (by decide) rawFrame00Block4519 rawFrame00Block4519_adjacent_checked
theorem rawFrame00Block4519_size_checked : (rawFrame00Block4519.size==256)=true := by decide +kernel
theorem rawFrame00Block4519_boundary_checked : decide (rawFrame00Block4518[rawFrame00Block4518.size-1]!.singletonWord < rawFrame00Block4519[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block4519_checked

theorem rawFrame00Block4520_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block4520=true := by decide +kernel
theorem rawFrame00Block4520_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block4520=true := adjacent_block_sound 0 (by decide) rawFrame00Block4520 rawFrame00Block4520_adjacent_checked
theorem rawFrame00Block4520_size_checked : (rawFrame00Block4520.size==256)=true := by decide +kernel
theorem rawFrame00Block4520_boundary_checked : decide (rawFrame00Block4519[rawFrame00Block4519.size-1]!.singletonWord < rawFrame00Block4520[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block4520_checked

theorem rawFrame00Block4521_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block4521=true := by decide +kernel
theorem rawFrame00Block4521_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block4521=true := adjacent_block_sound 0 (by decide) rawFrame00Block4521 rawFrame00Block4521_adjacent_checked
theorem rawFrame00Block4521_size_checked : (rawFrame00Block4521.size==256)=true := by decide +kernel
theorem rawFrame00Block4521_boundary_checked : decide (rawFrame00Block4520[rawFrame00Block4520.size-1]!.singletonWord < rawFrame00Block4521[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block4521_checked

theorem rawFrame00Block4522_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block4522=true := by decide +kernel
theorem rawFrame00Block4522_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block4522=true := adjacent_block_sound 0 (by decide) rawFrame00Block4522 rawFrame00Block4522_adjacent_checked
theorem rawFrame00Block4522_size_checked : (rawFrame00Block4522.size==256)=true := by decide +kernel
theorem rawFrame00Block4522_boundary_checked : decide (rawFrame00Block4521[rawFrame00Block4521.size-1]!.singletonWord < rawFrame00Block4522[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block4522_checked

theorem rawFrame00Block4523_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block4523=true := by decide +kernel
theorem rawFrame00Block4523_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block4523=true := adjacent_block_sound 0 (by decide) rawFrame00Block4523 rawFrame00Block4523_adjacent_checked
theorem rawFrame00Block4523_size_checked : (rawFrame00Block4523.size==256)=true := by decide +kernel
theorem rawFrame00Block4523_boundary_checked : decide (rawFrame00Block4522[rawFrame00Block4522.size-1]!.singletonWord < rawFrame00Block4523[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block4523_checked

theorem rawFrame00Block4524_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block4524=true := by decide +kernel
theorem rawFrame00Block4524_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block4524=true := adjacent_block_sound 0 (by decide) rawFrame00Block4524 rawFrame00Block4524_adjacent_checked
theorem rawFrame00Block4524_size_checked : (rawFrame00Block4524.size==256)=true := by decide +kernel
theorem rawFrame00Block4524_boundary_checked : decide (rawFrame00Block4523[rawFrame00Block4523.size-1]!.singletonWord < rawFrame00Block4524[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block4524_checked

theorem rawFrame00Block4525_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block4525=true := by decide +kernel
theorem rawFrame00Block4525_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block4525=true := adjacent_block_sound 0 (by decide) rawFrame00Block4525 rawFrame00Block4525_adjacent_checked
theorem rawFrame00Block4525_size_checked : (rawFrame00Block4525.size==256)=true := by decide +kernel
theorem rawFrame00Block4525_boundary_checked : decide (rawFrame00Block4524[rawFrame00Block4524.size-1]!.singletonWord < rawFrame00Block4525[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block4525_checked

theorem rawFrame00Block4526_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block4526=true := by decide +kernel
theorem rawFrame00Block4526_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block4526=true := adjacent_block_sound 0 (by decide) rawFrame00Block4526 rawFrame00Block4526_adjacent_checked
theorem rawFrame00Block4526_size_checked : (rawFrame00Block4526.size==256)=true := by decide +kernel
theorem rawFrame00Block4526_boundary_checked : decide (rawFrame00Block4525[rawFrame00Block4525.size-1]!.singletonWord < rawFrame00Block4526[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block4526_checked

theorem rawFrame00Block4527_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block4527=true := by decide +kernel
theorem rawFrame00Block4527_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block4527=true := adjacent_block_sound 0 (by decide) rawFrame00Block4527 rawFrame00Block4527_adjacent_checked
theorem rawFrame00Block4527_size_checked : (rawFrame00Block4527.size==256)=true := by decide +kernel
theorem rawFrame00Block4527_boundary_checked : decide (rawFrame00Block4526[rawFrame00Block4526.size-1]!.singletonWord < rawFrame00Block4527[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block4527_checked

theorem rawFrame00Block4528_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block4528=true := by decide +kernel
theorem rawFrame00Block4528_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block4528=true := adjacent_block_sound 0 (by decide) rawFrame00Block4528 rawFrame00Block4528_adjacent_checked
theorem rawFrame00Block4528_size_checked : (rawFrame00Block4528.size==256)=true := by decide +kernel
theorem rawFrame00Block4528_boundary_checked : decide (rawFrame00Block4527[rawFrame00Block4527.size-1]!.singletonWord < rawFrame00Block4528[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block4528_checked

theorem rawFrame00Block4529_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block4529=true := by decide +kernel
theorem rawFrame00Block4529_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block4529=true := adjacent_block_sound 0 (by decide) rawFrame00Block4529 rawFrame00Block4529_adjacent_checked
theorem rawFrame00Block4529_size_checked : (rawFrame00Block4529.size==256)=true := by decide +kernel
theorem rawFrame00Block4529_boundary_checked : decide (rawFrame00Block4528[rawFrame00Block4528.size-1]!.singletonWord < rawFrame00Block4529[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block4529_checked

theorem rawFrame00Block4530_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block4530=true := by decide +kernel
theorem rawFrame00Block4530_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block4530=true := adjacent_block_sound 0 (by decide) rawFrame00Block4530 rawFrame00Block4530_adjacent_checked
theorem rawFrame00Block4530_size_checked : (rawFrame00Block4530.size==256)=true := by decide +kernel
theorem rawFrame00Block4530_boundary_checked : decide (rawFrame00Block4529[rawFrame00Block4529.size-1]!.singletonWord < rawFrame00Block4530[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block4530_checked

theorem rawFrame00Block4531_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block4531=true := by decide +kernel
theorem rawFrame00Block4531_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block4531=true := adjacent_block_sound 0 (by decide) rawFrame00Block4531 rawFrame00Block4531_adjacent_checked
theorem rawFrame00Block4531_size_checked : (rawFrame00Block4531.size==256)=true := by decide +kernel
theorem rawFrame00Block4531_boundary_checked : decide (rawFrame00Block4530[rawFrame00Block4530.size-1]!.singletonWord < rawFrame00Block4531[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block4531_checked

theorem rawFrame00Block4532_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block4532=true := by decide +kernel
theorem rawFrame00Block4532_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block4532=true := adjacent_block_sound 0 (by decide) rawFrame00Block4532 rawFrame00Block4532_adjacent_checked
theorem rawFrame00Block4532_size_checked : (rawFrame00Block4532.size==256)=true := by decide +kernel
theorem rawFrame00Block4532_boundary_checked : decide (rawFrame00Block4531[rawFrame00Block4531.size-1]!.singletonWord < rawFrame00Block4532[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block4532_checked

theorem rawFrame00Block4533_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block4533=true := by decide +kernel
theorem rawFrame00Block4533_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block4533=true := adjacent_block_sound 0 (by decide) rawFrame00Block4533 rawFrame00Block4533_adjacent_checked
theorem rawFrame00Block4533_size_checked : (rawFrame00Block4533.size==256)=true := by decide +kernel
theorem rawFrame00Block4533_boundary_checked : decide (rawFrame00Block4532[rawFrame00Block4532.size-1]!.singletonWord < rawFrame00Block4533[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block4533_checked

theorem rawFrame00Block4534_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block4534=true := by decide +kernel
theorem rawFrame00Block4534_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block4534=true := adjacent_block_sound 0 (by decide) rawFrame00Block4534 rawFrame00Block4534_adjacent_checked
theorem rawFrame00Block4534_size_checked : (rawFrame00Block4534.size==256)=true := by decide +kernel
theorem rawFrame00Block4534_boundary_checked : decide (rawFrame00Block4533[rawFrame00Block4533.size-1]!.singletonWord < rawFrame00Block4534[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block4534_checked

theorem rawFrame00Block4535_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block4535=true := by decide +kernel
theorem rawFrame00Block4535_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block4535=true := adjacent_block_sound 0 (by decide) rawFrame00Block4535 rawFrame00Block4535_adjacent_checked
theorem rawFrame00Block4535_size_checked : (rawFrame00Block4535.size==256)=true := by decide +kernel
theorem rawFrame00Block4535_boundary_checked : decide (rawFrame00Block4534[rawFrame00Block4534.size-1]!.singletonWord < rawFrame00Block4535[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block4535_checked

theorem rawFrame00Block4536_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block4536=true := by decide +kernel
theorem rawFrame00Block4536_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block4536=true := adjacent_block_sound 0 (by decide) rawFrame00Block4536 rawFrame00Block4536_adjacent_checked
theorem rawFrame00Block4536_size_checked : (rawFrame00Block4536.size==256)=true := by decide +kernel
theorem rawFrame00Block4536_boundary_checked : decide (rawFrame00Block4535[rawFrame00Block4535.size-1]!.singletonWord < rawFrame00Block4536[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block4536_checked

theorem rawFrame00Block4537_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block4537=true := by decide +kernel
theorem rawFrame00Block4537_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block4537=true := adjacent_block_sound 0 (by decide) rawFrame00Block4537 rawFrame00Block4537_adjacent_checked
theorem rawFrame00Block4537_size_checked : (rawFrame00Block4537.size==256)=true := by decide +kernel
theorem rawFrame00Block4537_boundary_checked : decide (rawFrame00Block4536[rawFrame00Block4536.size-1]!.singletonWord < rawFrame00Block4537[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block4537_checked

theorem rawFrame00Block4538_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block4538=true := by decide +kernel
theorem rawFrame00Block4538_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block4538=true := adjacent_block_sound 0 (by decide) rawFrame00Block4538 rawFrame00Block4538_adjacent_checked
theorem rawFrame00Block4538_size_checked : (rawFrame00Block4538.size==256)=true := by decide +kernel
theorem rawFrame00Block4538_boundary_checked : decide (rawFrame00Block4537[rawFrame00Block4537.size-1]!.singletonWord < rawFrame00Block4538[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block4538_checked

theorem rawFrame00Block4539_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block4539=true := by decide +kernel
theorem rawFrame00Block4539_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block4539=true := adjacent_block_sound 0 (by decide) rawFrame00Block4539 rawFrame00Block4539_adjacent_checked
theorem rawFrame00Block4539_size_checked : (rawFrame00Block4539.size==256)=true := by decide +kernel
theorem rawFrame00Block4539_boundary_checked : decide (rawFrame00Block4538[rawFrame00Block4538.size-1]!.singletonWord < rawFrame00Block4539[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block4539_checked

theorem rawFrame00Block4540_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block4540=true := by decide +kernel
theorem rawFrame00Block4540_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block4540=true := adjacent_block_sound 0 (by decide) rawFrame00Block4540 rawFrame00Block4540_adjacent_checked
theorem rawFrame00Block4540_size_checked : (rawFrame00Block4540.size==256)=true := by decide +kernel
theorem rawFrame00Block4540_boundary_checked : decide (rawFrame00Block4539[rawFrame00Block4539.size-1]!.singletonWord < rawFrame00Block4540[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block4540_checked

theorem rawFrame00Block4541_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block4541=true := by decide +kernel
theorem rawFrame00Block4541_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block4541=true := adjacent_block_sound 0 (by decide) rawFrame00Block4541 rawFrame00Block4541_adjacent_checked
theorem rawFrame00Block4541_size_checked : (rawFrame00Block4541.size==256)=true := by decide +kernel
theorem rawFrame00Block4541_boundary_checked : decide (rawFrame00Block4540[rawFrame00Block4540.size-1]!.singletonWord < rawFrame00Block4541[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block4541_checked

theorem rawFrame00Block4542_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block4542=true := by decide +kernel
theorem rawFrame00Block4542_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block4542=true := adjacent_block_sound 0 (by decide) rawFrame00Block4542 rawFrame00Block4542_adjacent_checked
theorem rawFrame00Block4542_size_checked : (rawFrame00Block4542.size==256)=true := by decide +kernel
theorem rawFrame00Block4542_boundary_checked : decide (rawFrame00Block4541[rawFrame00Block4541.size-1]!.singletonWord < rawFrame00Block4542[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block4542_checked

theorem rawFrame00Block4543_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block4543=true := by decide +kernel
theorem rawFrame00Block4543_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block4543=true := adjacent_block_sound 0 (by decide) rawFrame00Block4543 rawFrame00Block4543_adjacent_checked
theorem rawFrame00Block4543_size_checked : (rawFrame00Block4543.size==256)=true := by decide +kernel
theorem rawFrame00Block4543_boundary_checked : decide (rawFrame00Block4542[rawFrame00Block4542.size-1]!.singletonWord < rawFrame00Block4543[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block4543_checked

end TanukiP62.RawSyndromeCover.CertificateData
