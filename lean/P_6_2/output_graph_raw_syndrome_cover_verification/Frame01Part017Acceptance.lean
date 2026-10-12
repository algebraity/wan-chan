import P_6_2.output_graph_raw_syndrome_cover_verification.Frame01Part017
import P_6_2.output_graph_raw_syndrome_cover_verification.Frames
import P_6_2.output_graph_raw_syndrome_cover_verification.NormalizedTargets
import P_6_2.output_graph_raw_syndrome_cover_verification.Checks
import P_6_2.output_graph_raw_syndrome_cover_verification.AdjacentListEvaluation
import P_6_2.output_graph_raw_syndrome_cover_verification.Frame01Part016
namespace TanukiP62.RawSyndromeCover.CertificateData
open CoordinateSwapEvaluation
set_option maxHeartbeats 0
set_option maxRecDepth 100000

theorem rawFrame01Block0544_adjacent_checked : adjacentBlockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) (familyProgram 1) rawFrame01Block0544=true := by decide +kernel
theorem rawFrame01Block0544_checked : blockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) rawFrame01Block0544=true := adjacent_block_sound 1 (by decide) rawFrame01Block0544 rawFrame01Block0544_adjacent_checked
theorem rawFrame01Block0544_size_checked : (rawFrame01Block0544.size==256)=true := by decide +kernel
theorem rawFrame01Block0544_boundary_checked : decide (rawFrame01Block0543[rawFrame01Block0543.size-1]!.singletonWord < rawFrame01Block0544[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame01Block0544_checked

theorem rawFrame01Block0545_adjacent_checked : adjacentBlockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) (familyProgram 1) rawFrame01Block0545=true := by decide +kernel
theorem rawFrame01Block0545_checked : blockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) rawFrame01Block0545=true := adjacent_block_sound 1 (by decide) rawFrame01Block0545 rawFrame01Block0545_adjacent_checked
theorem rawFrame01Block0545_size_checked : (rawFrame01Block0545.size==256)=true := by decide +kernel
theorem rawFrame01Block0545_boundary_checked : decide (rawFrame01Block0544[rawFrame01Block0544.size-1]!.singletonWord < rawFrame01Block0545[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame01Block0545_checked

theorem rawFrame01Block0546_adjacent_checked : adjacentBlockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) (familyProgram 1) rawFrame01Block0546=true := by decide +kernel
theorem rawFrame01Block0546_checked : blockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) rawFrame01Block0546=true := adjacent_block_sound 1 (by decide) rawFrame01Block0546 rawFrame01Block0546_adjacent_checked
theorem rawFrame01Block0546_size_checked : (rawFrame01Block0546.size==256)=true := by decide +kernel
theorem rawFrame01Block0546_boundary_checked : decide (rawFrame01Block0545[rawFrame01Block0545.size-1]!.singletonWord < rawFrame01Block0546[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame01Block0546_checked

theorem rawFrame01Block0547_adjacent_checked : adjacentBlockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) (familyProgram 1) rawFrame01Block0547=true := by decide +kernel
theorem rawFrame01Block0547_checked : blockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) rawFrame01Block0547=true := adjacent_block_sound 1 (by decide) rawFrame01Block0547 rawFrame01Block0547_adjacent_checked
theorem rawFrame01Block0547_size_checked : (rawFrame01Block0547.size==256)=true := by decide +kernel
theorem rawFrame01Block0547_boundary_checked : decide (rawFrame01Block0546[rawFrame01Block0546.size-1]!.singletonWord < rawFrame01Block0547[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame01Block0547_checked

theorem rawFrame01Block0548_adjacent_checked : adjacentBlockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) (familyProgram 1) rawFrame01Block0548=true := by decide +kernel
theorem rawFrame01Block0548_checked : blockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) rawFrame01Block0548=true := adjacent_block_sound 1 (by decide) rawFrame01Block0548 rawFrame01Block0548_adjacent_checked
theorem rawFrame01Block0548_size_checked : (rawFrame01Block0548.size==256)=true := by decide +kernel
theorem rawFrame01Block0548_boundary_checked : decide (rawFrame01Block0547[rawFrame01Block0547.size-1]!.singletonWord < rawFrame01Block0548[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame01Block0548_checked

theorem rawFrame01Block0549_adjacent_checked : adjacentBlockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) (familyProgram 1) rawFrame01Block0549=true := by decide +kernel
theorem rawFrame01Block0549_checked : blockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) rawFrame01Block0549=true := adjacent_block_sound 1 (by decide) rawFrame01Block0549 rawFrame01Block0549_adjacent_checked
theorem rawFrame01Block0549_size_checked : (rawFrame01Block0549.size==256)=true := by decide +kernel
theorem rawFrame01Block0549_boundary_checked : decide (rawFrame01Block0548[rawFrame01Block0548.size-1]!.singletonWord < rawFrame01Block0549[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame01Block0549_checked

theorem rawFrame01Block0550_adjacent_checked : adjacentBlockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) (familyProgram 1) rawFrame01Block0550=true := by decide +kernel
theorem rawFrame01Block0550_checked : blockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) rawFrame01Block0550=true := adjacent_block_sound 1 (by decide) rawFrame01Block0550 rawFrame01Block0550_adjacent_checked
theorem rawFrame01Block0550_size_checked : (rawFrame01Block0550.size==256)=true := by decide +kernel
theorem rawFrame01Block0550_boundary_checked : decide (rawFrame01Block0549[rawFrame01Block0549.size-1]!.singletonWord < rawFrame01Block0550[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame01Block0550_checked

theorem rawFrame01Block0551_adjacent_checked : adjacentBlockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) (familyProgram 1) rawFrame01Block0551=true := by decide +kernel
theorem rawFrame01Block0551_checked : blockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) rawFrame01Block0551=true := adjacent_block_sound 1 (by decide) rawFrame01Block0551 rawFrame01Block0551_adjacent_checked
theorem rawFrame01Block0551_size_checked : (rawFrame01Block0551.size==256)=true := by decide +kernel
theorem rawFrame01Block0551_boundary_checked : decide (rawFrame01Block0550[rawFrame01Block0550.size-1]!.singletonWord < rawFrame01Block0551[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame01Block0551_checked

theorem rawFrame01Block0552_adjacent_checked : adjacentBlockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) (familyProgram 1) rawFrame01Block0552=true := by decide +kernel
theorem rawFrame01Block0552_checked : blockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) rawFrame01Block0552=true := adjacent_block_sound 1 (by decide) rawFrame01Block0552 rawFrame01Block0552_adjacent_checked
theorem rawFrame01Block0552_size_checked : (rawFrame01Block0552.size==256)=true := by decide +kernel
theorem rawFrame01Block0552_boundary_checked : decide (rawFrame01Block0551[rawFrame01Block0551.size-1]!.singletonWord < rawFrame01Block0552[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame01Block0552_checked

theorem rawFrame01Block0553_adjacent_checked : adjacentBlockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) (familyProgram 1) rawFrame01Block0553=true := by decide +kernel
theorem rawFrame01Block0553_checked : blockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) rawFrame01Block0553=true := adjacent_block_sound 1 (by decide) rawFrame01Block0553 rawFrame01Block0553_adjacent_checked
theorem rawFrame01Block0553_size_checked : (rawFrame01Block0553.size==256)=true := by decide +kernel
theorem rawFrame01Block0553_boundary_checked : decide (rawFrame01Block0552[rawFrame01Block0552.size-1]!.singletonWord < rawFrame01Block0553[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame01Block0553_checked

theorem rawFrame01Block0554_adjacent_checked : adjacentBlockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) (familyProgram 1) rawFrame01Block0554=true := by decide +kernel
theorem rawFrame01Block0554_checked : blockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) rawFrame01Block0554=true := adjacent_block_sound 1 (by decide) rawFrame01Block0554 rawFrame01Block0554_adjacent_checked
theorem rawFrame01Block0554_size_checked : (rawFrame01Block0554.size==256)=true := by decide +kernel
theorem rawFrame01Block0554_boundary_checked : decide (rawFrame01Block0553[rawFrame01Block0553.size-1]!.singletonWord < rawFrame01Block0554[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame01Block0554_checked

theorem rawFrame01Block0555_adjacent_checked : adjacentBlockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) (familyProgram 1) rawFrame01Block0555=true := by decide +kernel
theorem rawFrame01Block0555_checked : blockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) rawFrame01Block0555=true := adjacent_block_sound 1 (by decide) rawFrame01Block0555 rawFrame01Block0555_adjacent_checked
theorem rawFrame01Block0555_size_checked : (rawFrame01Block0555.size==256)=true := by decide +kernel
theorem rawFrame01Block0555_boundary_checked : decide (rawFrame01Block0554[rawFrame01Block0554.size-1]!.singletonWord < rawFrame01Block0555[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame01Block0555_checked

theorem rawFrame01Block0556_adjacent_checked : adjacentBlockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) (familyProgram 1) rawFrame01Block0556=true := by decide +kernel
theorem rawFrame01Block0556_checked : blockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) rawFrame01Block0556=true := adjacent_block_sound 1 (by decide) rawFrame01Block0556 rawFrame01Block0556_adjacent_checked
theorem rawFrame01Block0556_size_checked : (rawFrame01Block0556.size==256)=true := by decide +kernel
theorem rawFrame01Block0556_boundary_checked : decide (rawFrame01Block0555[rawFrame01Block0555.size-1]!.singletonWord < rawFrame01Block0556[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame01Block0556_checked

theorem rawFrame01Block0557_adjacent_checked : adjacentBlockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) (familyProgram 1) rawFrame01Block0557=true := by decide +kernel
theorem rawFrame01Block0557_checked : blockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) rawFrame01Block0557=true := adjacent_block_sound 1 (by decide) rawFrame01Block0557 rawFrame01Block0557_adjacent_checked
theorem rawFrame01Block0557_size_checked : (rawFrame01Block0557.size==256)=true := by decide +kernel
theorem rawFrame01Block0557_boundary_checked : decide (rawFrame01Block0556[rawFrame01Block0556.size-1]!.singletonWord < rawFrame01Block0557[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame01Block0557_checked

theorem rawFrame01Block0558_adjacent_checked : adjacentBlockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) (familyProgram 1) rawFrame01Block0558=true := by decide +kernel
theorem rawFrame01Block0558_checked : blockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) rawFrame01Block0558=true := adjacent_block_sound 1 (by decide) rawFrame01Block0558 rawFrame01Block0558_adjacent_checked
theorem rawFrame01Block0558_size_checked : (rawFrame01Block0558.size==256)=true := by decide +kernel
theorem rawFrame01Block0558_boundary_checked : decide (rawFrame01Block0557[rawFrame01Block0557.size-1]!.singletonWord < rawFrame01Block0558[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame01Block0558_checked

theorem rawFrame01Block0559_adjacent_checked : adjacentBlockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) (familyProgram 1) rawFrame01Block0559=true := by decide +kernel
theorem rawFrame01Block0559_checked : blockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) rawFrame01Block0559=true := adjacent_block_sound 1 (by decide) rawFrame01Block0559 rawFrame01Block0559_adjacent_checked
theorem rawFrame01Block0559_size_checked : (rawFrame01Block0559.size==256)=true := by decide +kernel
theorem rawFrame01Block0559_boundary_checked : decide (rawFrame01Block0558[rawFrame01Block0558.size-1]!.singletonWord < rawFrame01Block0559[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame01Block0559_checked

theorem rawFrame01Block0560_adjacent_checked : adjacentBlockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) (familyProgram 1) rawFrame01Block0560=true := by decide +kernel
theorem rawFrame01Block0560_checked : blockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) rawFrame01Block0560=true := adjacent_block_sound 1 (by decide) rawFrame01Block0560 rawFrame01Block0560_adjacent_checked
theorem rawFrame01Block0560_size_checked : (rawFrame01Block0560.size==256)=true := by decide +kernel
theorem rawFrame01Block0560_boundary_checked : decide (rawFrame01Block0559[rawFrame01Block0559.size-1]!.singletonWord < rawFrame01Block0560[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame01Block0560_checked

theorem rawFrame01Block0561_adjacent_checked : adjacentBlockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) (familyProgram 1) rawFrame01Block0561=true := by decide +kernel
theorem rawFrame01Block0561_checked : blockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) rawFrame01Block0561=true := adjacent_block_sound 1 (by decide) rawFrame01Block0561 rawFrame01Block0561_adjacent_checked
theorem rawFrame01Block0561_size_checked : (rawFrame01Block0561.size==256)=true := by decide +kernel
theorem rawFrame01Block0561_boundary_checked : decide (rawFrame01Block0560[rawFrame01Block0560.size-1]!.singletonWord < rawFrame01Block0561[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame01Block0561_checked

theorem rawFrame01Block0562_adjacent_checked : adjacentBlockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) (familyProgram 1) rawFrame01Block0562=true := by decide +kernel
theorem rawFrame01Block0562_checked : blockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) rawFrame01Block0562=true := adjacent_block_sound 1 (by decide) rawFrame01Block0562 rawFrame01Block0562_adjacent_checked
theorem rawFrame01Block0562_size_checked : (rawFrame01Block0562.size==256)=true := by decide +kernel
theorem rawFrame01Block0562_boundary_checked : decide (rawFrame01Block0561[rawFrame01Block0561.size-1]!.singletonWord < rawFrame01Block0562[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame01Block0562_checked

theorem rawFrame01Block0563_adjacent_checked : adjacentBlockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) (familyProgram 1) rawFrame01Block0563=true := by decide +kernel
theorem rawFrame01Block0563_checked : blockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) rawFrame01Block0563=true := adjacent_block_sound 1 (by decide) rawFrame01Block0563 rawFrame01Block0563_adjacent_checked
theorem rawFrame01Block0563_size_checked : (rawFrame01Block0563.size==256)=true := by decide +kernel
theorem rawFrame01Block0563_boundary_checked : decide (rawFrame01Block0562[rawFrame01Block0562.size-1]!.singletonWord < rawFrame01Block0563[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame01Block0563_checked

theorem rawFrame01Block0564_adjacent_checked : adjacentBlockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) (familyProgram 1) rawFrame01Block0564=true := by decide +kernel
theorem rawFrame01Block0564_checked : blockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) rawFrame01Block0564=true := adjacent_block_sound 1 (by decide) rawFrame01Block0564 rawFrame01Block0564_adjacent_checked
theorem rawFrame01Block0564_size_checked : (rawFrame01Block0564.size==256)=true := by decide +kernel
theorem rawFrame01Block0564_boundary_checked : decide (rawFrame01Block0563[rawFrame01Block0563.size-1]!.singletonWord < rawFrame01Block0564[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame01Block0564_checked

theorem rawFrame01Block0565_adjacent_checked : adjacentBlockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) (familyProgram 1) rawFrame01Block0565=true := by decide +kernel
theorem rawFrame01Block0565_checked : blockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) rawFrame01Block0565=true := adjacent_block_sound 1 (by decide) rawFrame01Block0565 rawFrame01Block0565_adjacent_checked
theorem rawFrame01Block0565_size_checked : (rawFrame01Block0565.size==256)=true := by decide +kernel
theorem rawFrame01Block0565_boundary_checked : decide (rawFrame01Block0564[rawFrame01Block0564.size-1]!.singletonWord < rawFrame01Block0565[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame01Block0565_checked

theorem rawFrame01Block0566_adjacent_checked : adjacentBlockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) (familyProgram 1) rawFrame01Block0566=true := by decide +kernel
theorem rawFrame01Block0566_checked : blockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) rawFrame01Block0566=true := adjacent_block_sound 1 (by decide) rawFrame01Block0566 rawFrame01Block0566_adjacent_checked
theorem rawFrame01Block0566_size_checked : (rawFrame01Block0566.size==256)=true := by decide +kernel
theorem rawFrame01Block0566_boundary_checked : decide (rawFrame01Block0565[rawFrame01Block0565.size-1]!.singletonWord < rawFrame01Block0566[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame01Block0566_checked

theorem rawFrame01Block0567_adjacent_checked : adjacentBlockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) (familyProgram 1) rawFrame01Block0567=true := by decide +kernel
theorem rawFrame01Block0567_checked : blockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) rawFrame01Block0567=true := adjacent_block_sound 1 (by decide) rawFrame01Block0567 rawFrame01Block0567_adjacent_checked
theorem rawFrame01Block0567_size_checked : (rawFrame01Block0567.size==256)=true := by decide +kernel
theorem rawFrame01Block0567_boundary_checked : decide (rawFrame01Block0566[rawFrame01Block0566.size-1]!.singletonWord < rawFrame01Block0567[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame01Block0567_checked

theorem rawFrame01Block0568_adjacent_checked : adjacentBlockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) (familyProgram 1) rawFrame01Block0568=true := by decide +kernel
theorem rawFrame01Block0568_checked : blockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) rawFrame01Block0568=true := adjacent_block_sound 1 (by decide) rawFrame01Block0568 rawFrame01Block0568_adjacent_checked
theorem rawFrame01Block0568_size_checked : (rawFrame01Block0568.size==256)=true := by decide +kernel
theorem rawFrame01Block0568_boundary_checked : decide (rawFrame01Block0567[rawFrame01Block0567.size-1]!.singletonWord < rawFrame01Block0568[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame01Block0568_checked

theorem rawFrame01Block0569_adjacent_checked : adjacentBlockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) (familyProgram 1) rawFrame01Block0569=true := by decide +kernel
theorem rawFrame01Block0569_checked : blockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) rawFrame01Block0569=true := adjacent_block_sound 1 (by decide) rawFrame01Block0569 rawFrame01Block0569_adjacent_checked
theorem rawFrame01Block0569_size_checked : (rawFrame01Block0569.size==256)=true := by decide +kernel
theorem rawFrame01Block0569_boundary_checked : decide (rawFrame01Block0568[rawFrame01Block0568.size-1]!.singletonWord < rawFrame01Block0569[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame01Block0569_checked

theorem rawFrame01Block0570_adjacent_checked : adjacentBlockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) (familyProgram 1) rawFrame01Block0570=true := by decide +kernel
theorem rawFrame01Block0570_checked : blockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) rawFrame01Block0570=true := adjacent_block_sound 1 (by decide) rawFrame01Block0570 rawFrame01Block0570_adjacent_checked
theorem rawFrame01Block0570_size_checked : (rawFrame01Block0570.size==256)=true := by decide +kernel
theorem rawFrame01Block0570_boundary_checked : decide (rawFrame01Block0569[rawFrame01Block0569.size-1]!.singletonWord < rawFrame01Block0570[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame01Block0570_checked

theorem rawFrame01Block0571_adjacent_checked : adjacentBlockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) (familyProgram 1) rawFrame01Block0571=true := by decide +kernel
theorem rawFrame01Block0571_checked : blockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) rawFrame01Block0571=true := adjacent_block_sound 1 (by decide) rawFrame01Block0571 rawFrame01Block0571_adjacent_checked
theorem rawFrame01Block0571_size_checked : (rawFrame01Block0571.size==256)=true := by decide +kernel
theorem rawFrame01Block0571_boundary_checked : decide (rawFrame01Block0570[rawFrame01Block0570.size-1]!.singletonWord < rawFrame01Block0571[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame01Block0571_checked

theorem rawFrame01Block0572_adjacent_checked : adjacentBlockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) (familyProgram 1) rawFrame01Block0572=true := by decide +kernel
theorem rawFrame01Block0572_checked : blockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) rawFrame01Block0572=true := adjacent_block_sound 1 (by decide) rawFrame01Block0572 rawFrame01Block0572_adjacent_checked
theorem rawFrame01Block0572_size_checked : (rawFrame01Block0572.size==256)=true := by decide +kernel
theorem rawFrame01Block0572_boundary_checked : decide (rawFrame01Block0571[rawFrame01Block0571.size-1]!.singletonWord < rawFrame01Block0572[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame01Block0572_checked

theorem rawFrame01Block0573_adjacent_checked : adjacentBlockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) (familyProgram 1) rawFrame01Block0573=true := by decide +kernel
theorem rawFrame01Block0573_checked : blockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) rawFrame01Block0573=true := adjacent_block_sound 1 (by decide) rawFrame01Block0573 rawFrame01Block0573_adjacent_checked
theorem rawFrame01Block0573_size_checked : (rawFrame01Block0573.size==256)=true := by decide +kernel
theorem rawFrame01Block0573_boundary_checked : decide (rawFrame01Block0572[rawFrame01Block0572.size-1]!.singletonWord < rawFrame01Block0573[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame01Block0573_checked

theorem rawFrame01Block0574_adjacent_checked : adjacentBlockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) (familyProgram 1) rawFrame01Block0574=true := by decide +kernel
theorem rawFrame01Block0574_checked : blockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) rawFrame01Block0574=true := adjacent_block_sound 1 (by decide) rawFrame01Block0574 rawFrame01Block0574_adjacent_checked
theorem rawFrame01Block0574_size_checked : (rawFrame01Block0574.size==256)=true := by decide +kernel
theorem rawFrame01Block0574_boundary_checked : decide (rawFrame01Block0573[rawFrame01Block0573.size-1]!.singletonWord < rawFrame01Block0574[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame01Block0574_checked

theorem rawFrame01Block0575_adjacent_checked : adjacentBlockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) (familyProgram 1) rawFrame01Block0575=true := by decide +kernel
theorem rawFrame01Block0575_checked : blockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) rawFrame01Block0575=true := adjacent_block_sound 1 (by decide) rawFrame01Block0575 rawFrame01Block0575_adjacent_checked
theorem rawFrame01Block0575_size_checked : (rawFrame01Block0575.size==256)=true := by decide +kernel
theorem rawFrame01Block0575_boundary_checked : decide (rawFrame01Block0574[rawFrame01Block0574.size-1]!.singletonWord < rawFrame01Block0575[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame01Block0575_checked

end TanukiP62.RawSyndromeCover.CertificateData
