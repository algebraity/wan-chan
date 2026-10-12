import P_6_2.output_graph_raw_syndrome_cover_verification.Frame00Part173
import P_6_2.output_graph_raw_syndrome_cover_verification.Frames
import P_6_2.output_graph_raw_syndrome_cover_verification.NormalizedTargets
import P_6_2.output_graph_raw_syndrome_cover_verification.Checks
import P_6_2.output_graph_raw_syndrome_cover_verification.AdjacentListEvaluation
import P_6_2.output_graph_raw_syndrome_cover_verification.Frame00Part172
namespace TanukiP62.RawSyndromeCover.CertificateData
open CoordinateSwapEvaluation
set_option maxHeartbeats 0
set_option maxRecDepth 100000

theorem rawFrame00Block5536_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block5536=true := by decide +kernel
theorem rawFrame00Block5536_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block5536=true := adjacent_block_sound 0 (by decide) rawFrame00Block5536 rawFrame00Block5536_adjacent_checked
theorem rawFrame00Block5536_size_checked : (rawFrame00Block5536.size==256)=true := by decide +kernel
theorem rawFrame00Block5536_boundary_checked : decide (rawFrame00Block5535[rawFrame00Block5535.size-1]!.singletonWord < rawFrame00Block5536[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block5536_checked

theorem rawFrame00Block5537_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block5537=true := by decide +kernel
theorem rawFrame00Block5537_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block5537=true := adjacent_block_sound 0 (by decide) rawFrame00Block5537 rawFrame00Block5537_adjacent_checked
theorem rawFrame00Block5537_size_checked : (rawFrame00Block5537.size==256)=true := by decide +kernel
theorem rawFrame00Block5537_boundary_checked : decide (rawFrame00Block5536[rawFrame00Block5536.size-1]!.singletonWord < rawFrame00Block5537[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block5537_checked

theorem rawFrame00Block5538_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block5538=true := by decide +kernel
theorem rawFrame00Block5538_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block5538=true := adjacent_block_sound 0 (by decide) rawFrame00Block5538 rawFrame00Block5538_adjacent_checked
theorem rawFrame00Block5538_size_checked : (rawFrame00Block5538.size==256)=true := by decide +kernel
theorem rawFrame00Block5538_boundary_checked : decide (rawFrame00Block5537[rawFrame00Block5537.size-1]!.singletonWord < rawFrame00Block5538[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block5538_checked

theorem rawFrame00Block5539_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block5539=true := by decide +kernel
theorem rawFrame00Block5539_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block5539=true := adjacent_block_sound 0 (by decide) rawFrame00Block5539 rawFrame00Block5539_adjacent_checked
theorem rawFrame00Block5539_size_checked : (rawFrame00Block5539.size==256)=true := by decide +kernel
theorem rawFrame00Block5539_boundary_checked : decide (rawFrame00Block5538[rawFrame00Block5538.size-1]!.singletonWord < rawFrame00Block5539[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block5539_checked

theorem rawFrame00Block5540_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block5540=true := by decide +kernel
theorem rawFrame00Block5540_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block5540=true := adjacent_block_sound 0 (by decide) rawFrame00Block5540 rawFrame00Block5540_adjacent_checked
theorem rawFrame00Block5540_size_checked : (rawFrame00Block5540.size==256)=true := by decide +kernel
theorem rawFrame00Block5540_boundary_checked : decide (rawFrame00Block5539[rawFrame00Block5539.size-1]!.singletonWord < rawFrame00Block5540[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block5540_checked

theorem rawFrame00Block5541_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block5541=true := by decide +kernel
theorem rawFrame00Block5541_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block5541=true := adjacent_block_sound 0 (by decide) rawFrame00Block5541 rawFrame00Block5541_adjacent_checked
theorem rawFrame00Block5541_size_checked : (rawFrame00Block5541.size==256)=true := by decide +kernel
theorem rawFrame00Block5541_boundary_checked : decide (rawFrame00Block5540[rawFrame00Block5540.size-1]!.singletonWord < rawFrame00Block5541[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block5541_checked

theorem rawFrame00Block5542_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block5542=true := by decide +kernel
theorem rawFrame00Block5542_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block5542=true := adjacent_block_sound 0 (by decide) rawFrame00Block5542 rawFrame00Block5542_adjacent_checked
theorem rawFrame00Block5542_size_checked : (rawFrame00Block5542.size==256)=true := by decide +kernel
theorem rawFrame00Block5542_boundary_checked : decide (rawFrame00Block5541[rawFrame00Block5541.size-1]!.singletonWord < rawFrame00Block5542[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block5542_checked

theorem rawFrame00Block5543_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block5543=true := by decide +kernel
theorem rawFrame00Block5543_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block5543=true := adjacent_block_sound 0 (by decide) rawFrame00Block5543 rawFrame00Block5543_adjacent_checked
theorem rawFrame00Block5543_size_checked : (rawFrame00Block5543.size==256)=true := by decide +kernel
theorem rawFrame00Block5543_boundary_checked : decide (rawFrame00Block5542[rawFrame00Block5542.size-1]!.singletonWord < rawFrame00Block5543[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block5543_checked

theorem rawFrame00Block5544_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block5544=true := by decide +kernel
theorem rawFrame00Block5544_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block5544=true := adjacent_block_sound 0 (by decide) rawFrame00Block5544 rawFrame00Block5544_adjacent_checked
theorem rawFrame00Block5544_size_checked : (rawFrame00Block5544.size==256)=true := by decide +kernel
theorem rawFrame00Block5544_boundary_checked : decide (rawFrame00Block5543[rawFrame00Block5543.size-1]!.singletonWord < rawFrame00Block5544[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block5544_checked

theorem rawFrame00Block5545_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block5545=true := by decide +kernel
theorem rawFrame00Block5545_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block5545=true := adjacent_block_sound 0 (by decide) rawFrame00Block5545 rawFrame00Block5545_adjacent_checked
theorem rawFrame00Block5545_size_checked : (rawFrame00Block5545.size==256)=true := by decide +kernel
theorem rawFrame00Block5545_boundary_checked : decide (rawFrame00Block5544[rawFrame00Block5544.size-1]!.singletonWord < rawFrame00Block5545[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block5545_checked

theorem rawFrame00Block5546_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block5546=true := by decide +kernel
theorem rawFrame00Block5546_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block5546=true := adjacent_block_sound 0 (by decide) rawFrame00Block5546 rawFrame00Block5546_adjacent_checked
theorem rawFrame00Block5546_size_checked : (rawFrame00Block5546.size==256)=true := by decide +kernel
theorem rawFrame00Block5546_boundary_checked : decide (rawFrame00Block5545[rawFrame00Block5545.size-1]!.singletonWord < rawFrame00Block5546[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block5546_checked

theorem rawFrame00Block5547_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block5547=true := by decide +kernel
theorem rawFrame00Block5547_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block5547=true := adjacent_block_sound 0 (by decide) rawFrame00Block5547 rawFrame00Block5547_adjacent_checked
theorem rawFrame00Block5547_size_checked : (rawFrame00Block5547.size==256)=true := by decide +kernel
theorem rawFrame00Block5547_boundary_checked : decide (rawFrame00Block5546[rawFrame00Block5546.size-1]!.singletonWord < rawFrame00Block5547[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block5547_checked

theorem rawFrame00Block5548_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block5548=true := by decide +kernel
theorem rawFrame00Block5548_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block5548=true := adjacent_block_sound 0 (by decide) rawFrame00Block5548 rawFrame00Block5548_adjacent_checked
theorem rawFrame00Block5548_size_checked : (rawFrame00Block5548.size==256)=true := by decide +kernel
theorem rawFrame00Block5548_boundary_checked : decide (rawFrame00Block5547[rawFrame00Block5547.size-1]!.singletonWord < rawFrame00Block5548[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block5548_checked

theorem rawFrame00Block5549_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block5549=true := by decide +kernel
theorem rawFrame00Block5549_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block5549=true := adjacent_block_sound 0 (by decide) rawFrame00Block5549 rawFrame00Block5549_adjacent_checked
theorem rawFrame00Block5549_size_checked : (rawFrame00Block5549.size==256)=true := by decide +kernel
theorem rawFrame00Block5549_boundary_checked : decide (rawFrame00Block5548[rawFrame00Block5548.size-1]!.singletonWord < rawFrame00Block5549[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block5549_checked

theorem rawFrame00Block5550_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block5550=true := by decide +kernel
theorem rawFrame00Block5550_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block5550=true := adjacent_block_sound 0 (by decide) rawFrame00Block5550 rawFrame00Block5550_adjacent_checked
theorem rawFrame00Block5550_size_checked : (rawFrame00Block5550.size==256)=true := by decide +kernel
theorem rawFrame00Block5550_boundary_checked : decide (rawFrame00Block5549[rawFrame00Block5549.size-1]!.singletonWord < rawFrame00Block5550[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block5550_checked

theorem rawFrame00Block5551_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block5551=true := by decide +kernel
theorem rawFrame00Block5551_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block5551=true := adjacent_block_sound 0 (by decide) rawFrame00Block5551 rawFrame00Block5551_adjacent_checked
theorem rawFrame00Block5551_size_checked : (rawFrame00Block5551.size==256)=true := by decide +kernel
theorem rawFrame00Block5551_boundary_checked : decide (rawFrame00Block5550[rawFrame00Block5550.size-1]!.singletonWord < rawFrame00Block5551[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block5551_checked

theorem rawFrame00Block5552_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block5552=true := by decide +kernel
theorem rawFrame00Block5552_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block5552=true := adjacent_block_sound 0 (by decide) rawFrame00Block5552 rawFrame00Block5552_adjacent_checked
theorem rawFrame00Block5552_size_checked : (rawFrame00Block5552.size==256)=true := by decide +kernel
theorem rawFrame00Block5552_boundary_checked : decide (rawFrame00Block5551[rawFrame00Block5551.size-1]!.singletonWord < rawFrame00Block5552[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block5552_checked

theorem rawFrame00Block5553_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block5553=true := by decide +kernel
theorem rawFrame00Block5553_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block5553=true := adjacent_block_sound 0 (by decide) rawFrame00Block5553 rawFrame00Block5553_adjacent_checked
theorem rawFrame00Block5553_size_checked : (rawFrame00Block5553.size==256)=true := by decide +kernel
theorem rawFrame00Block5553_boundary_checked : decide (rawFrame00Block5552[rawFrame00Block5552.size-1]!.singletonWord < rawFrame00Block5553[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block5553_checked

theorem rawFrame00Block5554_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block5554=true := by decide +kernel
theorem rawFrame00Block5554_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block5554=true := adjacent_block_sound 0 (by decide) rawFrame00Block5554 rawFrame00Block5554_adjacent_checked
theorem rawFrame00Block5554_size_checked : (rawFrame00Block5554.size==256)=true := by decide +kernel
theorem rawFrame00Block5554_boundary_checked : decide (rawFrame00Block5553[rawFrame00Block5553.size-1]!.singletonWord < rawFrame00Block5554[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block5554_checked

theorem rawFrame00Block5555_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block5555=true := by decide +kernel
theorem rawFrame00Block5555_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block5555=true := adjacent_block_sound 0 (by decide) rawFrame00Block5555 rawFrame00Block5555_adjacent_checked
theorem rawFrame00Block5555_size_checked : (rawFrame00Block5555.size==256)=true := by decide +kernel
theorem rawFrame00Block5555_boundary_checked : decide (rawFrame00Block5554[rawFrame00Block5554.size-1]!.singletonWord < rawFrame00Block5555[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block5555_checked

theorem rawFrame00Block5556_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block5556=true := by decide +kernel
theorem rawFrame00Block5556_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block5556=true := adjacent_block_sound 0 (by decide) rawFrame00Block5556 rawFrame00Block5556_adjacent_checked
theorem rawFrame00Block5556_size_checked : (rawFrame00Block5556.size==256)=true := by decide +kernel
theorem rawFrame00Block5556_boundary_checked : decide (rawFrame00Block5555[rawFrame00Block5555.size-1]!.singletonWord < rawFrame00Block5556[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block5556_checked

theorem rawFrame00Block5557_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block5557=true := by decide +kernel
theorem rawFrame00Block5557_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block5557=true := adjacent_block_sound 0 (by decide) rawFrame00Block5557 rawFrame00Block5557_adjacent_checked
theorem rawFrame00Block5557_size_checked : (rawFrame00Block5557.size==256)=true := by decide +kernel
theorem rawFrame00Block5557_boundary_checked : decide (rawFrame00Block5556[rawFrame00Block5556.size-1]!.singletonWord < rawFrame00Block5557[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block5557_checked

theorem rawFrame00Block5558_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block5558=true := by decide +kernel
theorem rawFrame00Block5558_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block5558=true := adjacent_block_sound 0 (by decide) rawFrame00Block5558 rawFrame00Block5558_adjacent_checked
theorem rawFrame00Block5558_size_checked : (rawFrame00Block5558.size==256)=true := by decide +kernel
theorem rawFrame00Block5558_boundary_checked : decide (rawFrame00Block5557[rawFrame00Block5557.size-1]!.singletonWord < rawFrame00Block5558[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block5558_checked

theorem rawFrame00Block5559_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block5559=true := by decide +kernel
theorem rawFrame00Block5559_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block5559=true := adjacent_block_sound 0 (by decide) rawFrame00Block5559 rawFrame00Block5559_adjacent_checked
theorem rawFrame00Block5559_size_checked : (rawFrame00Block5559.size==256)=true := by decide +kernel
theorem rawFrame00Block5559_boundary_checked : decide (rawFrame00Block5558[rawFrame00Block5558.size-1]!.singletonWord < rawFrame00Block5559[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block5559_checked

theorem rawFrame00Block5560_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block5560=true := by decide +kernel
theorem rawFrame00Block5560_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block5560=true := adjacent_block_sound 0 (by decide) rawFrame00Block5560 rawFrame00Block5560_adjacent_checked
theorem rawFrame00Block5560_size_checked : (rawFrame00Block5560.size==256)=true := by decide +kernel
theorem rawFrame00Block5560_boundary_checked : decide (rawFrame00Block5559[rawFrame00Block5559.size-1]!.singletonWord < rawFrame00Block5560[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block5560_checked

theorem rawFrame00Block5561_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block5561=true := by decide +kernel
theorem rawFrame00Block5561_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block5561=true := adjacent_block_sound 0 (by decide) rawFrame00Block5561 rawFrame00Block5561_adjacent_checked
theorem rawFrame00Block5561_size_checked : (rawFrame00Block5561.size==256)=true := by decide +kernel
theorem rawFrame00Block5561_boundary_checked : decide (rawFrame00Block5560[rawFrame00Block5560.size-1]!.singletonWord < rawFrame00Block5561[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block5561_checked

theorem rawFrame00Block5562_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block5562=true := by decide +kernel
theorem rawFrame00Block5562_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block5562=true := adjacent_block_sound 0 (by decide) rawFrame00Block5562 rawFrame00Block5562_adjacent_checked
theorem rawFrame00Block5562_size_checked : (rawFrame00Block5562.size==256)=true := by decide +kernel
theorem rawFrame00Block5562_boundary_checked : decide (rawFrame00Block5561[rawFrame00Block5561.size-1]!.singletonWord < rawFrame00Block5562[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block5562_checked

theorem rawFrame00Block5563_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block5563=true := by decide +kernel
theorem rawFrame00Block5563_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block5563=true := adjacent_block_sound 0 (by decide) rawFrame00Block5563 rawFrame00Block5563_adjacent_checked
theorem rawFrame00Block5563_size_checked : (rawFrame00Block5563.size==256)=true := by decide +kernel
theorem rawFrame00Block5563_boundary_checked : decide (rawFrame00Block5562[rawFrame00Block5562.size-1]!.singletonWord < rawFrame00Block5563[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block5563_checked

theorem rawFrame00Block5564_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block5564=true := by decide +kernel
theorem rawFrame00Block5564_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block5564=true := adjacent_block_sound 0 (by decide) rawFrame00Block5564 rawFrame00Block5564_adjacent_checked
theorem rawFrame00Block5564_size_checked : (rawFrame00Block5564.size==256)=true := by decide +kernel
theorem rawFrame00Block5564_boundary_checked : decide (rawFrame00Block5563[rawFrame00Block5563.size-1]!.singletonWord < rawFrame00Block5564[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block5564_checked

theorem rawFrame00Block5565_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block5565=true := by decide +kernel
theorem rawFrame00Block5565_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block5565=true := adjacent_block_sound 0 (by decide) rawFrame00Block5565 rawFrame00Block5565_adjacent_checked
theorem rawFrame00Block5565_size_checked : (rawFrame00Block5565.size==256)=true := by decide +kernel
theorem rawFrame00Block5565_boundary_checked : decide (rawFrame00Block5564[rawFrame00Block5564.size-1]!.singletonWord < rawFrame00Block5565[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block5565_checked

theorem rawFrame00Block5566_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block5566=true := by decide +kernel
theorem rawFrame00Block5566_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block5566=true := adjacent_block_sound 0 (by decide) rawFrame00Block5566 rawFrame00Block5566_adjacent_checked
theorem rawFrame00Block5566_size_checked : (rawFrame00Block5566.size==256)=true := by decide +kernel
theorem rawFrame00Block5566_boundary_checked : decide (rawFrame00Block5565[rawFrame00Block5565.size-1]!.singletonWord < rawFrame00Block5566[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block5566_checked

theorem rawFrame00Block5567_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block5567=true := by decide +kernel
theorem rawFrame00Block5567_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block5567=true := adjacent_block_sound 0 (by decide) rawFrame00Block5567 rawFrame00Block5567_adjacent_checked
theorem rawFrame00Block5567_size_checked : (rawFrame00Block5567.size==256)=true := by decide +kernel
theorem rawFrame00Block5567_boundary_checked : decide (rawFrame00Block5566[rawFrame00Block5566.size-1]!.singletonWord < rawFrame00Block5567[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block5567_checked

end TanukiP62.RawSyndromeCover.CertificateData
