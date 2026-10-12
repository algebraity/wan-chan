import P_6_2.output_graph_raw_syndrome_cover_verification.Frame00Part110
import P_6_2.output_graph_raw_syndrome_cover_verification.Frames
import P_6_2.output_graph_raw_syndrome_cover_verification.NormalizedTargets
import P_6_2.output_graph_raw_syndrome_cover_verification.Checks
import P_6_2.output_graph_raw_syndrome_cover_verification.AdjacentListEvaluation
import P_6_2.output_graph_raw_syndrome_cover_verification.Frame00Part109
namespace TanukiP62.RawSyndromeCover.CertificateData
open CoordinateSwapEvaluation
set_option maxHeartbeats 0
set_option maxRecDepth 100000

theorem rawFrame00Block3520_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block3520=true := by decide +kernel
theorem rawFrame00Block3520_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block3520=true := adjacent_block_sound 0 (by decide) rawFrame00Block3520 rawFrame00Block3520_adjacent_checked
theorem rawFrame00Block3520_size_checked : (rawFrame00Block3520.size==256)=true := by decide +kernel
theorem rawFrame00Block3520_boundary_checked : decide (rawFrame00Block3519[rawFrame00Block3519.size-1]!.singletonWord < rawFrame00Block3520[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block3520_checked

theorem rawFrame00Block3521_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block3521=true := by decide +kernel
theorem rawFrame00Block3521_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block3521=true := adjacent_block_sound 0 (by decide) rawFrame00Block3521 rawFrame00Block3521_adjacent_checked
theorem rawFrame00Block3521_size_checked : (rawFrame00Block3521.size==256)=true := by decide +kernel
theorem rawFrame00Block3521_boundary_checked : decide (rawFrame00Block3520[rawFrame00Block3520.size-1]!.singletonWord < rawFrame00Block3521[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block3521_checked

theorem rawFrame00Block3522_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block3522=true := by decide +kernel
theorem rawFrame00Block3522_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block3522=true := adjacent_block_sound 0 (by decide) rawFrame00Block3522 rawFrame00Block3522_adjacent_checked
theorem rawFrame00Block3522_size_checked : (rawFrame00Block3522.size==256)=true := by decide +kernel
theorem rawFrame00Block3522_boundary_checked : decide (rawFrame00Block3521[rawFrame00Block3521.size-1]!.singletonWord < rawFrame00Block3522[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block3522_checked

theorem rawFrame00Block3523_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block3523=true := by decide +kernel
theorem rawFrame00Block3523_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block3523=true := adjacent_block_sound 0 (by decide) rawFrame00Block3523 rawFrame00Block3523_adjacent_checked
theorem rawFrame00Block3523_size_checked : (rawFrame00Block3523.size==256)=true := by decide +kernel
theorem rawFrame00Block3523_boundary_checked : decide (rawFrame00Block3522[rawFrame00Block3522.size-1]!.singletonWord < rawFrame00Block3523[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block3523_checked

theorem rawFrame00Block3524_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block3524=true := by decide +kernel
theorem rawFrame00Block3524_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block3524=true := adjacent_block_sound 0 (by decide) rawFrame00Block3524 rawFrame00Block3524_adjacent_checked
theorem rawFrame00Block3524_size_checked : (rawFrame00Block3524.size==256)=true := by decide +kernel
theorem rawFrame00Block3524_boundary_checked : decide (rawFrame00Block3523[rawFrame00Block3523.size-1]!.singletonWord < rawFrame00Block3524[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block3524_checked

theorem rawFrame00Block3525_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block3525=true := by decide +kernel
theorem rawFrame00Block3525_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block3525=true := adjacent_block_sound 0 (by decide) rawFrame00Block3525 rawFrame00Block3525_adjacent_checked
theorem rawFrame00Block3525_size_checked : (rawFrame00Block3525.size==256)=true := by decide +kernel
theorem rawFrame00Block3525_boundary_checked : decide (rawFrame00Block3524[rawFrame00Block3524.size-1]!.singletonWord < rawFrame00Block3525[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block3525_checked

theorem rawFrame00Block3526_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block3526=true := by decide +kernel
theorem rawFrame00Block3526_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block3526=true := adjacent_block_sound 0 (by decide) rawFrame00Block3526 rawFrame00Block3526_adjacent_checked
theorem rawFrame00Block3526_size_checked : (rawFrame00Block3526.size==256)=true := by decide +kernel
theorem rawFrame00Block3526_boundary_checked : decide (rawFrame00Block3525[rawFrame00Block3525.size-1]!.singletonWord < rawFrame00Block3526[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block3526_checked

theorem rawFrame00Block3527_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block3527=true := by decide +kernel
theorem rawFrame00Block3527_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block3527=true := adjacent_block_sound 0 (by decide) rawFrame00Block3527 rawFrame00Block3527_adjacent_checked
theorem rawFrame00Block3527_size_checked : (rawFrame00Block3527.size==256)=true := by decide +kernel
theorem rawFrame00Block3527_boundary_checked : decide (rawFrame00Block3526[rawFrame00Block3526.size-1]!.singletonWord < rawFrame00Block3527[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block3527_checked

theorem rawFrame00Block3528_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block3528=true := by decide +kernel
theorem rawFrame00Block3528_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block3528=true := adjacent_block_sound 0 (by decide) rawFrame00Block3528 rawFrame00Block3528_adjacent_checked
theorem rawFrame00Block3528_size_checked : (rawFrame00Block3528.size==256)=true := by decide +kernel
theorem rawFrame00Block3528_boundary_checked : decide (rawFrame00Block3527[rawFrame00Block3527.size-1]!.singletonWord < rawFrame00Block3528[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block3528_checked

theorem rawFrame00Block3529_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block3529=true := by decide +kernel
theorem rawFrame00Block3529_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block3529=true := adjacent_block_sound 0 (by decide) rawFrame00Block3529 rawFrame00Block3529_adjacent_checked
theorem rawFrame00Block3529_size_checked : (rawFrame00Block3529.size==256)=true := by decide +kernel
theorem rawFrame00Block3529_boundary_checked : decide (rawFrame00Block3528[rawFrame00Block3528.size-1]!.singletonWord < rawFrame00Block3529[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block3529_checked

theorem rawFrame00Block3530_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block3530=true := by decide +kernel
theorem rawFrame00Block3530_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block3530=true := adjacent_block_sound 0 (by decide) rawFrame00Block3530 rawFrame00Block3530_adjacent_checked
theorem rawFrame00Block3530_size_checked : (rawFrame00Block3530.size==256)=true := by decide +kernel
theorem rawFrame00Block3530_boundary_checked : decide (rawFrame00Block3529[rawFrame00Block3529.size-1]!.singletonWord < rawFrame00Block3530[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block3530_checked

theorem rawFrame00Block3531_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block3531=true := by decide +kernel
theorem rawFrame00Block3531_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block3531=true := adjacent_block_sound 0 (by decide) rawFrame00Block3531 rawFrame00Block3531_adjacent_checked
theorem rawFrame00Block3531_size_checked : (rawFrame00Block3531.size==256)=true := by decide +kernel
theorem rawFrame00Block3531_boundary_checked : decide (rawFrame00Block3530[rawFrame00Block3530.size-1]!.singletonWord < rawFrame00Block3531[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block3531_checked

theorem rawFrame00Block3532_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block3532=true := by decide +kernel
theorem rawFrame00Block3532_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block3532=true := adjacent_block_sound 0 (by decide) rawFrame00Block3532 rawFrame00Block3532_adjacent_checked
theorem rawFrame00Block3532_size_checked : (rawFrame00Block3532.size==256)=true := by decide +kernel
theorem rawFrame00Block3532_boundary_checked : decide (rawFrame00Block3531[rawFrame00Block3531.size-1]!.singletonWord < rawFrame00Block3532[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block3532_checked

theorem rawFrame00Block3533_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block3533=true := by decide +kernel
theorem rawFrame00Block3533_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block3533=true := adjacent_block_sound 0 (by decide) rawFrame00Block3533 rawFrame00Block3533_adjacent_checked
theorem rawFrame00Block3533_size_checked : (rawFrame00Block3533.size==256)=true := by decide +kernel
theorem rawFrame00Block3533_boundary_checked : decide (rawFrame00Block3532[rawFrame00Block3532.size-1]!.singletonWord < rawFrame00Block3533[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block3533_checked

theorem rawFrame00Block3534_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block3534=true := by decide +kernel
theorem rawFrame00Block3534_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block3534=true := adjacent_block_sound 0 (by decide) rawFrame00Block3534 rawFrame00Block3534_adjacent_checked
theorem rawFrame00Block3534_size_checked : (rawFrame00Block3534.size==256)=true := by decide +kernel
theorem rawFrame00Block3534_boundary_checked : decide (rawFrame00Block3533[rawFrame00Block3533.size-1]!.singletonWord < rawFrame00Block3534[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block3534_checked

theorem rawFrame00Block3535_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block3535=true := by decide +kernel
theorem rawFrame00Block3535_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block3535=true := adjacent_block_sound 0 (by decide) rawFrame00Block3535 rawFrame00Block3535_adjacent_checked
theorem rawFrame00Block3535_size_checked : (rawFrame00Block3535.size==256)=true := by decide +kernel
theorem rawFrame00Block3535_boundary_checked : decide (rawFrame00Block3534[rawFrame00Block3534.size-1]!.singletonWord < rawFrame00Block3535[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block3535_checked

theorem rawFrame00Block3536_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block3536=true := by decide +kernel
theorem rawFrame00Block3536_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block3536=true := adjacent_block_sound 0 (by decide) rawFrame00Block3536 rawFrame00Block3536_adjacent_checked
theorem rawFrame00Block3536_size_checked : (rawFrame00Block3536.size==256)=true := by decide +kernel
theorem rawFrame00Block3536_boundary_checked : decide (rawFrame00Block3535[rawFrame00Block3535.size-1]!.singletonWord < rawFrame00Block3536[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block3536_checked

theorem rawFrame00Block3537_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block3537=true := by decide +kernel
theorem rawFrame00Block3537_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block3537=true := adjacent_block_sound 0 (by decide) rawFrame00Block3537 rawFrame00Block3537_adjacent_checked
theorem rawFrame00Block3537_size_checked : (rawFrame00Block3537.size==256)=true := by decide +kernel
theorem rawFrame00Block3537_boundary_checked : decide (rawFrame00Block3536[rawFrame00Block3536.size-1]!.singletonWord < rawFrame00Block3537[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block3537_checked

theorem rawFrame00Block3538_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block3538=true := by decide +kernel
theorem rawFrame00Block3538_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block3538=true := adjacent_block_sound 0 (by decide) rawFrame00Block3538 rawFrame00Block3538_adjacent_checked
theorem rawFrame00Block3538_size_checked : (rawFrame00Block3538.size==256)=true := by decide +kernel
theorem rawFrame00Block3538_boundary_checked : decide (rawFrame00Block3537[rawFrame00Block3537.size-1]!.singletonWord < rawFrame00Block3538[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block3538_checked

theorem rawFrame00Block3539_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block3539=true := by decide +kernel
theorem rawFrame00Block3539_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block3539=true := adjacent_block_sound 0 (by decide) rawFrame00Block3539 rawFrame00Block3539_adjacent_checked
theorem rawFrame00Block3539_size_checked : (rawFrame00Block3539.size==256)=true := by decide +kernel
theorem rawFrame00Block3539_boundary_checked : decide (rawFrame00Block3538[rawFrame00Block3538.size-1]!.singletonWord < rawFrame00Block3539[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block3539_checked

theorem rawFrame00Block3540_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block3540=true := by decide +kernel
theorem rawFrame00Block3540_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block3540=true := adjacent_block_sound 0 (by decide) rawFrame00Block3540 rawFrame00Block3540_adjacent_checked
theorem rawFrame00Block3540_size_checked : (rawFrame00Block3540.size==256)=true := by decide +kernel
theorem rawFrame00Block3540_boundary_checked : decide (rawFrame00Block3539[rawFrame00Block3539.size-1]!.singletonWord < rawFrame00Block3540[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block3540_checked

theorem rawFrame00Block3541_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block3541=true := by decide +kernel
theorem rawFrame00Block3541_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block3541=true := adjacent_block_sound 0 (by decide) rawFrame00Block3541 rawFrame00Block3541_adjacent_checked
theorem rawFrame00Block3541_size_checked : (rawFrame00Block3541.size==256)=true := by decide +kernel
theorem rawFrame00Block3541_boundary_checked : decide (rawFrame00Block3540[rawFrame00Block3540.size-1]!.singletonWord < rawFrame00Block3541[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block3541_checked

theorem rawFrame00Block3542_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block3542=true := by decide +kernel
theorem rawFrame00Block3542_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block3542=true := adjacent_block_sound 0 (by decide) rawFrame00Block3542 rawFrame00Block3542_adjacent_checked
theorem rawFrame00Block3542_size_checked : (rawFrame00Block3542.size==256)=true := by decide +kernel
theorem rawFrame00Block3542_boundary_checked : decide (rawFrame00Block3541[rawFrame00Block3541.size-1]!.singletonWord < rawFrame00Block3542[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block3542_checked

theorem rawFrame00Block3543_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block3543=true := by decide +kernel
theorem rawFrame00Block3543_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block3543=true := adjacent_block_sound 0 (by decide) rawFrame00Block3543 rawFrame00Block3543_adjacent_checked
theorem rawFrame00Block3543_size_checked : (rawFrame00Block3543.size==256)=true := by decide +kernel
theorem rawFrame00Block3543_boundary_checked : decide (rawFrame00Block3542[rawFrame00Block3542.size-1]!.singletonWord < rawFrame00Block3543[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block3543_checked

theorem rawFrame00Block3544_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block3544=true := by decide +kernel
theorem rawFrame00Block3544_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block3544=true := adjacent_block_sound 0 (by decide) rawFrame00Block3544 rawFrame00Block3544_adjacent_checked
theorem rawFrame00Block3544_size_checked : (rawFrame00Block3544.size==256)=true := by decide +kernel
theorem rawFrame00Block3544_boundary_checked : decide (rawFrame00Block3543[rawFrame00Block3543.size-1]!.singletonWord < rawFrame00Block3544[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block3544_checked

theorem rawFrame00Block3545_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block3545=true := by decide +kernel
theorem rawFrame00Block3545_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block3545=true := adjacent_block_sound 0 (by decide) rawFrame00Block3545 rawFrame00Block3545_adjacent_checked
theorem rawFrame00Block3545_size_checked : (rawFrame00Block3545.size==256)=true := by decide +kernel
theorem rawFrame00Block3545_boundary_checked : decide (rawFrame00Block3544[rawFrame00Block3544.size-1]!.singletonWord < rawFrame00Block3545[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block3545_checked

theorem rawFrame00Block3546_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block3546=true := by decide +kernel
theorem rawFrame00Block3546_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block3546=true := adjacent_block_sound 0 (by decide) rawFrame00Block3546 rawFrame00Block3546_adjacent_checked
theorem rawFrame00Block3546_size_checked : (rawFrame00Block3546.size==256)=true := by decide +kernel
theorem rawFrame00Block3546_boundary_checked : decide (rawFrame00Block3545[rawFrame00Block3545.size-1]!.singletonWord < rawFrame00Block3546[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block3546_checked

theorem rawFrame00Block3547_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block3547=true := by decide +kernel
theorem rawFrame00Block3547_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block3547=true := adjacent_block_sound 0 (by decide) rawFrame00Block3547 rawFrame00Block3547_adjacent_checked
theorem rawFrame00Block3547_size_checked : (rawFrame00Block3547.size==256)=true := by decide +kernel
theorem rawFrame00Block3547_boundary_checked : decide (rawFrame00Block3546[rawFrame00Block3546.size-1]!.singletonWord < rawFrame00Block3547[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block3547_checked

theorem rawFrame00Block3548_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block3548=true := by decide +kernel
theorem rawFrame00Block3548_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block3548=true := adjacent_block_sound 0 (by decide) rawFrame00Block3548 rawFrame00Block3548_adjacent_checked
theorem rawFrame00Block3548_size_checked : (rawFrame00Block3548.size==256)=true := by decide +kernel
theorem rawFrame00Block3548_boundary_checked : decide (rawFrame00Block3547[rawFrame00Block3547.size-1]!.singletonWord < rawFrame00Block3548[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block3548_checked

theorem rawFrame00Block3549_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block3549=true := by decide +kernel
theorem rawFrame00Block3549_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block3549=true := adjacent_block_sound 0 (by decide) rawFrame00Block3549 rawFrame00Block3549_adjacent_checked
theorem rawFrame00Block3549_size_checked : (rawFrame00Block3549.size==256)=true := by decide +kernel
theorem rawFrame00Block3549_boundary_checked : decide (rawFrame00Block3548[rawFrame00Block3548.size-1]!.singletonWord < rawFrame00Block3549[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block3549_checked

theorem rawFrame00Block3550_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block3550=true := by decide +kernel
theorem rawFrame00Block3550_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block3550=true := adjacent_block_sound 0 (by decide) rawFrame00Block3550 rawFrame00Block3550_adjacent_checked
theorem rawFrame00Block3550_size_checked : (rawFrame00Block3550.size==256)=true := by decide +kernel
theorem rawFrame00Block3550_boundary_checked : decide (rawFrame00Block3549[rawFrame00Block3549.size-1]!.singletonWord < rawFrame00Block3550[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block3550_checked

theorem rawFrame00Block3551_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block3551=true := by decide +kernel
theorem rawFrame00Block3551_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block3551=true := adjacent_block_sound 0 (by decide) rawFrame00Block3551 rawFrame00Block3551_adjacent_checked
theorem rawFrame00Block3551_size_checked : (rawFrame00Block3551.size==256)=true := by decide +kernel
theorem rawFrame00Block3551_boundary_checked : decide (rawFrame00Block3550[rawFrame00Block3550.size-1]!.singletonWord < rawFrame00Block3551[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block3551_checked

end TanukiP62.RawSyndromeCover.CertificateData
