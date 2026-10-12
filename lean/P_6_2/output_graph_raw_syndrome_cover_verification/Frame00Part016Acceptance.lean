import P_6_2.output_graph_raw_syndrome_cover_verification.Frame00Part016
import P_6_2.output_graph_raw_syndrome_cover_verification.Frames
import P_6_2.output_graph_raw_syndrome_cover_verification.NormalizedTargets
import P_6_2.output_graph_raw_syndrome_cover_verification.Checks
import P_6_2.output_graph_raw_syndrome_cover_verification.Frame00Part015
namespace TanukiP62.RawSyndromeCover.CertificateData
set_option maxHeartbeats 0
set_option maxRecDepth 100000

theorem rawFrame00Block0512_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block0512=true := by decide +kernel
theorem rawFrame00Block0512_size_checked : (rawFrame00Block0512.size==256)=true := by decide +kernel
theorem rawFrame00Block0512_boundary_checked : decide (rawFrame00Block0511[rawFrame00Block0511.size-1]!.singletonWord < rawFrame00Block0512[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block0512_checked

theorem rawFrame00Block0513_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block0513=true := by decide +kernel
theorem rawFrame00Block0513_size_checked : (rawFrame00Block0513.size==256)=true := by decide +kernel
theorem rawFrame00Block0513_boundary_checked : decide (rawFrame00Block0512[rawFrame00Block0512.size-1]!.singletonWord < rawFrame00Block0513[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block0513_checked

theorem rawFrame00Block0514_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block0514=true := by decide +kernel
theorem rawFrame00Block0514_size_checked : (rawFrame00Block0514.size==256)=true := by decide +kernel
theorem rawFrame00Block0514_boundary_checked : decide (rawFrame00Block0513[rawFrame00Block0513.size-1]!.singletonWord < rawFrame00Block0514[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block0514_checked

theorem rawFrame00Block0515_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block0515=true := by decide +kernel
theorem rawFrame00Block0515_size_checked : (rawFrame00Block0515.size==256)=true := by decide +kernel
theorem rawFrame00Block0515_boundary_checked : decide (rawFrame00Block0514[rawFrame00Block0514.size-1]!.singletonWord < rawFrame00Block0515[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block0515_checked

theorem rawFrame00Block0516_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block0516=true := by decide +kernel
theorem rawFrame00Block0516_size_checked : (rawFrame00Block0516.size==256)=true := by decide +kernel
theorem rawFrame00Block0516_boundary_checked : decide (rawFrame00Block0515[rawFrame00Block0515.size-1]!.singletonWord < rawFrame00Block0516[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block0516_checked

theorem rawFrame00Block0517_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block0517=true := by decide +kernel
theorem rawFrame00Block0517_size_checked : (rawFrame00Block0517.size==256)=true := by decide +kernel
theorem rawFrame00Block0517_boundary_checked : decide (rawFrame00Block0516[rawFrame00Block0516.size-1]!.singletonWord < rawFrame00Block0517[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block0517_checked

theorem rawFrame00Block0518_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block0518=true := by decide +kernel
theorem rawFrame00Block0518_size_checked : (rawFrame00Block0518.size==256)=true := by decide +kernel
theorem rawFrame00Block0518_boundary_checked : decide (rawFrame00Block0517[rawFrame00Block0517.size-1]!.singletonWord < rawFrame00Block0518[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block0518_checked

theorem rawFrame00Block0519_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block0519=true := by decide +kernel
theorem rawFrame00Block0519_size_checked : (rawFrame00Block0519.size==256)=true := by decide +kernel
theorem rawFrame00Block0519_boundary_checked : decide (rawFrame00Block0518[rawFrame00Block0518.size-1]!.singletonWord < rawFrame00Block0519[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block0519_checked

theorem rawFrame00Block0520_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block0520=true := by decide +kernel
theorem rawFrame00Block0520_size_checked : (rawFrame00Block0520.size==256)=true := by decide +kernel
theorem rawFrame00Block0520_boundary_checked : decide (rawFrame00Block0519[rawFrame00Block0519.size-1]!.singletonWord < rawFrame00Block0520[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block0520_checked

theorem rawFrame00Block0521_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block0521=true := by decide +kernel
theorem rawFrame00Block0521_size_checked : (rawFrame00Block0521.size==256)=true := by decide +kernel
theorem rawFrame00Block0521_boundary_checked : decide (rawFrame00Block0520[rawFrame00Block0520.size-1]!.singletonWord < rawFrame00Block0521[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block0521_checked

theorem rawFrame00Block0522_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block0522=true := by decide +kernel
theorem rawFrame00Block0522_size_checked : (rawFrame00Block0522.size==256)=true := by decide +kernel
theorem rawFrame00Block0522_boundary_checked : decide (rawFrame00Block0521[rawFrame00Block0521.size-1]!.singletonWord < rawFrame00Block0522[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block0522_checked

theorem rawFrame00Block0523_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block0523=true := by decide +kernel
theorem rawFrame00Block0523_size_checked : (rawFrame00Block0523.size==256)=true := by decide +kernel
theorem rawFrame00Block0523_boundary_checked : decide (rawFrame00Block0522[rawFrame00Block0522.size-1]!.singletonWord < rawFrame00Block0523[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block0523_checked

theorem rawFrame00Block0524_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block0524=true := by decide +kernel
theorem rawFrame00Block0524_size_checked : (rawFrame00Block0524.size==256)=true := by decide +kernel
theorem rawFrame00Block0524_boundary_checked : decide (rawFrame00Block0523[rawFrame00Block0523.size-1]!.singletonWord < rawFrame00Block0524[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block0524_checked

theorem rawFrame00Block0525_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block0525=true := by decide +kernel
theorem rawFrame00Block0525_size_checked : (rawFrame00Block0525.size==256)=true := by decide +kernel
theorem rawFrame00Block0525_boundary_checked : decide (rawFrame00Block0524[rawFrame00Block0524.size-1]!.singletonWord < rawFrame00Block0525[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block0525_checked

theorem rawFrame00Block0526_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block0526=true := by decide +kernel
theorem rawFrame00Block0526_size_checked : (rawFrame00Block0526.size==256)=true := by decide +kernel
theorem rawFrame00Block0526_boundary_checked : decide (rawFrame00Block0525[rawFrame00Block0525.size-1]!.singletonWord < rawFrame00Block0526[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block0526_checked

theorem rawFrame00Block0527_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block0527=true := by decide +kernel
theorem rawFrame00Block0527_size_checked : (rawFrame00Block0527.size==256)=true := by decide +kernel
theorem rawFrame00Block0527_boundary_checked : decide (rawFrame00Block0526[rawFrame00Block0526.size-1]!.singletonWord < rawFrame00Block0527[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block0527_checked

theorem rawFrame00Block0528_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block0528=true := by decide +kernel
theorem rawFrame00Block0528_size_checked : (rawFrame00Block0528.size==256)=true := by decide +kernel
theorem rawFrame00Block0528_boundary_checked : decide (rawFrame00Block0527[rawFrame00Block0527.size-1]!.singletonWord < rawFrame00Block0528[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block0528_checked

theorem rawFrame00Block0529_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block0529=true := by decide +kernel
theorem rawFrame00Block0529_size_checked : (rawFrame00Block0529.size==256)=true := by decide +kernel
theorem rawFrame00Block0529_boundary_checked : decide (rawFrame00Block0528[rawFrame00Block0528.size-1]!.singletonWord < rawFrame00Block0529[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block0529_checked

theorem rawFrame00Block0530_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block0530=true := by decide +kernel
theorem rawFrame00Block0530_size_checked : (rawFrame00Block0530.size==256)=true := by decide +kernel
theorem rawFrame00Block0530_boundary_checked : decide (rawFrame00Block0529[rawFrame00Block0529.size-1]!.singletonWord < rawFrame00Block0530[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block0530_checked

theorem rawFrame00Block0531_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block0531=true := by decide +kernel
theorem rawFrame00Block0531_size_checked : (rawFrame00Block0531.size==256)=true := by decide +kernel
theorem rawFrame00Block0531_boundary_checked : decide (rawFrame00Block0530[rawFrame00Block0530.size-1]!.singletonWord < rawFrame00Block0531[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block0531_checked

theorem rawFrame00Block0532_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block0532=true := by decide +kernel
theorem rawFrame00Block0532_size_checked : (rawFrame00Block0532.size==256)=true := by decide +kernel
theorem rawFrame00Block0532_boundary_checked : decide (rawFrame00Block0531[rawFrame00Block0531.size-1]!.singletonWord < rawFrame00Block0532[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block0532_checked

theorem rawFrame00Block0533_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block0533=true := by decide +kernel
theorem rawFrame00Block0533_size_checked : (rawFrame00Block0533.size==256)=true := by decide +kernel
theorem rawFrame00Block0533_boundary_checked : decide (rawFrame00Block0532[rawFrame00Block0532.size-1]!.singletonWord < rawFrame00Block0533[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block0533_checked

theorem rawFrame00Block0534_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block0534=true := by decide +kernel
theorem rawFrame00Block0534_size_checked : (rawFrame00Block0534.size==256)=true := by decide +kernel
theorem rawFrame00Block0534_boundary_checked : decide (rawFrame00Block0533[rawFrame00Block0533.size-1]!.singletonWord < rawFrame00Block0534[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block0534_checked

theorem rawFrame00Block0535_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block0535=true := by decide +kernel
theorem rawFrame00Block0535_size_checked : (rawFrame00Block0535.size==256)=true := by decide +kernel
theorem rawFrame00Block0535_boundary_checked : decide (rawFrame00Block0534[rawFrame00Block0534.size-1]!.singletonWord < rawFrame00Block0535[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block0535_checked

theorem rawFrame00Block0536_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block0536=true := by decide +kernel
theorem rawFrame00Block0536_size_checked : (rawFrame00Block0536.size==256)=true := by decide +kernel
theorem rawFrame00Block0536_boundary_checked : decide (rawFrame00Block0535[rawFrame00Block0535.size-1]!.singletonWord < rawFrame00Block0536[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block0536_checked

theorem rawFrame00Block0537_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block0537=true := by decide +kernel
theorem rawFrame00Block0537_size_checked : (rawFrame00Block0537.size==256)=true := by decide +kernel
theorem rawFrame00Block0537_boundary_checked : decide (rawFrame00Block0536[rawFrame00Block0536.size-1]!.singletonWord < rawFrame00Block0537[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block0537_checked

theorem rawFrame00Block0538_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block0538=true := by decide +kernel
theorem rawFrame00Block0538_size_checked : (rawFrame00Block0538.size==256)=true := by decide +kernel
theorem rawFrame00Block0538_boundary_checked : decide (rawFrame00Block0537[rawFrame00Block0537.size-1]!.singletonWord < rawFrame00Block0538[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block0538_checked

theorem rawFrame00Block0539_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block0539=true := by decide +kernel
theorem rawFrame00Block0539_size_checked : (rawFrame00Block0539.size==256)=true := by decide +kernel
theorem rawFrame00Block0539_boundary_checked : decide (rawFrame00Block0538[rawFrame00Block0538.size-1]!.singletonWord < rawFrame00Block0539[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block0539_checked

theorem rawFrame00Block0540_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block0540=true := by decide +kernel
theorem rawFrame00Block0540_size_checked : (rawFrame00Block0540.size==256)=true := by decide +kernel
theorem rawFrame00Block0540_boundary_checked : decide (rawFrame00Block0539[rawFrame00Block0539.size-1]!.singletonWord < rawFrame00Block0540[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block0540_checked

theorem rawFrame00Block0541_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block0541=true := by decide +kernel
theorem rawFrame00Block0541_size_checked : (rawFrame00Block0541.size==256)=true := by decide +kernel
theorem rawFrame00Block0541_boundary_checked : decide (rawFrame00Block0540[rawFrame00Block0540.size-1]!.singletonWord < rawFrame00Block0541[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block0541_checked

theorem rawFrame00Block0542_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block0542=true := by decide +kernel
theorem rawFrame00Block0542_size_checked : (rawFrame00Block0542.size==256)=true := by decide +kernel
theorem rawFrame00Block0542_boundary_checked : decide (rawFrame00Block0541[rawFrame00Block0541.size-1]!.singletonWord < rawFrame00Block0542[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block0542_checked

theorem rawFrame00Block0543_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block0543=true := by decide +kernel
theorem rawFrame00Block0543_size_checked : (rawFrame00Block0543.size==256)=true := by decide +kernel
theorem rawFrame00Block0543_boundary_checked : decide (rawFrame00Block0542[rawFrame00Block0542.size-1]!.singletonWord < rawFrame00Block0543[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block0543_checked

end TanukiP62.RawSyndromeCover.CertificateData
