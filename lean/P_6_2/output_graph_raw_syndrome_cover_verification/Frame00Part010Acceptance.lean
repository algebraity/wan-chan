import P_6_2.output_graph_raw_syndrome_cover_verification.Frame00Part010
import P_6_2.output_graph_raw_syndrome_cover_verification.Frames
import P_6_2.output_graph_raw_syndrome_cover_verification.NormalizedTargets
import P_6_2.output_graph_raw_syndrome_cover_verification.Checks
import P_6_2.output_graph_raw_syndrome_cover_verification.Frame00Part009
namespace TanukiP62.RawSyndromeCover.CertificateData
set_option maxHeartbeats 0
set_option maxRecDepth 100000

theorem rawFrame00Block0320_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block0320=true := by decide +kernel
theorem rawFrame00Block0320_size_checked : (rawFrame00Block0320.size==256)=true := by decide +kernel
theorem rawFrame00Block0320_boundary_checked : decide (rawFrame00Block0319[rawFrame00Block0319.size-1]!.singletonWord < rawFrame00Block0320[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block0320_checked

theorem rawFrame00Block0321_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block0321=true := by decide +kernel
theorem rawFrame00Block0321_size_checked : (rawFrame00Block0321.size==256)=true := by decide +kernel
theorem rawFrame00Block0321_boundary_checked : decide (rawFrame00Block0320[rawFrame00Block0320.size-1]!.singletonWord < rawFrame00Block0321[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block0321_checked

theorem rawFrame00Block0322_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block0322=true := by decide +kernel
theorem rawFrame00Block0322_size_checked : (rawFrame00Block0322.size==256)=true := by decide +kernel
theorem rawFrame00Block0322_boundary_checked : decide (rawFrame00Block0321[rawFrame00Block0321.size-1]!.singletonWord < rawFrame00Block0322[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block0322_checked

theorem rawFrame00Block0323_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block0323=true := by decide +kernel
theorem rawFrame00Block0323_size_checked : (rawFrame00Block0323.size==256)=true := by decide +kernel
theorem rawFrame00Block0323_boundary_checked : decide (rawFrame00Block0322[rawFrame00Block0322.size-1]!.singletonWord < rawFrame00Block0323[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block0323_checked

theorem rawFrame00Block0324_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block0324=true := by decide +kernel
theorem rawFrame00Block0324_size_checked : (rawFrame00Block0324.size==256)=true := by decide +kernel
theorem rawFrame00Block0324_boundary_checked : decide (rawFrame00Block0323[rawFrame00Block0323.size-1]!.singletonWord < rawFrame00Block0324[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block0324_checked

theorem rawFrame00Block0325_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block0325=true := by decide +kernel
theorem rawFrame00Block0325_size_checked : (rawFrame00Block0325.size==256)=true := by decide +kernel
theorem rawFrame00Block0325_boundary_checked : decide (rawFrame00Block0324[rawFrame00Block0324.size-1]!.singletonWord < rawFrame00Block0325[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block0325_checked

theorem rawFrame00Block0326_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block0326=true := by decide +kernel
theorem rawFrame00Block0326_size_checked : (rawFrame00Block0326.size==256)=true := by decide +kernel
theorem rawFrame00Block0326_boundary_checked : decide (rawFrame00Block0325[rawFrame00Block0325.size-1]!.singletonWord < rawFrame00Block0326[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block0326_checked

theorem rawFrame00Block0327_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block0327=true := by decide +kernel
theorem rawFrame00Block0327_size_checked : (rawFrame00Block0327.size==256)=true := by decide +kernel
theorem rawFrame00Block0327_boundary_checked : decide (rawFrame00Block0326[rawFrame00Block0326.size-1]!.singletonWord < rawFrame00Block0327[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block0327_checked

theorem rawFrame00Block0328_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block0328=true := by decide +kernel
theorem rawFrame00Block0328_size_checked : (rawFrame00Block0328.size==256)=true := by decide +kernel
theorem rawFrame00Block0328_boundary_checked : decide (rawFrame00Block0327[rawFrame00Block0327.size-1]!.singletonWord < rawFrame00Block0328[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block0328_checked

theorem rawFrame00Block0329_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block0329=true := by decide +kernel
theorem rawFrame00Block0329_size_checked : (rawFrame00Block0329.size==256)=true := by decide +kernel
theorem rawFrame00Block0329_boundary_checked : decide (rawFrame00Block0328[rawFrame00Block0328.size-1]!.singletonWord < rawFrame00Block0329[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block0329_checked

theorem rawFrame00Block0330_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block0330=true := by decide +kernel
theorem rawFrame00Block0330_size_checked : (rawFrame00Block0330.size==256)=true := by decide +kernel
theorem rawFrame00Block0330_boundary_checked : decide (rawFrame00Block0329[rawFrame00Block0329.size-1]!.singletonWord < rawFrame00Block0330[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block0330_checked

theorem rawFrame00Block0331_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block0331=true := by decide +kernel
theorem rawFrame00Block0331_size_checked : (rawFrame00Block0331.size==256)=true := by decide +kernel
theorem rawFrame00Block0331_boundary_checked : decide (rawFrame00Block0330[rawFrame00Block0330.size-1]!.singletonWord < rawFrame00Block0331[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block0331_checked

theorem rawFrame00Block0332_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block0332=true := by decide +kernel
theorem rawFrame00Block0332_size_checked : (rawFrame00Block0332.size==256)=true := by decide +kernel
theorem rawFrame00Block0332_boundary_checked : decide (rawFrame00Block0331[rawFrame00Block0331.size-1]!.singletonWord < rawFrame00Block0332[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block0332_checked

theorem rawFrame00Block0333_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block0333=true := by decide +kernel
theorem rawFrame00Block0333_size_checked : (rawFrame00Block0333.size==256)=true := by decide +kernel
theorem rawFrame00Block0333_boundary_checked : decide (rawFrame00Block0332[rawFrame00Block0332.size-1]!.singletonWord < rawFrame00Block0333[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block0333_checked

theorem rawFrame00Block0334_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block0334=true := by decide +kernel
theorem rawFrame00Block0334_size_checked : (rawFrame00Block0334.size==256)=true := by decide +kernel
theorem rawFrame00Block0334_boundary_checked : decide (rawFrame00Block0333[rawFrame00Block0333.size-1]!.singletonWord < rawFrame00Block0334[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block0334_checked

theorem rawFrame00Block0335_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block0335=true := by decide +kernel
theorem rawFrame00Block0335_size_checked : (rawFrame00Block0335.size==256)=true := by decide +kernel
theorem rawFrame00Block0335_boundary_checked : decide (rawFrame00Block0334[rawFrame00Block0334.size-1]!.singletonWord < rawFrame00Block0335[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block0335_checked

theorem rawFrame00Block0336_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block0336=true := by decide +kernel
theorem rawFrame00Block0336_size_checked : (rawFrame00Block0336.size==256)=true := by decide +kernel
theorem rawFrame00Block0336_boundary_checked : decide (rawFrame00Block0335[rawFrame00Block0335.size-1]!.singletonWord < rawFrame00Block0336[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block0336_checked

theorem rawFrame00Block0337_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block0337=true := by decide +kernel
theorem rawFrame00Block0337_size_checked : (rawFrame00Block0337.size==256)=true := by decide +kernel
theorem rawFrame00Block0337_boundary_checked : decide (rawFrame00Block0336[rawFrame00Block0336.size-1]!.singletonWord < rawFrame00Block0337[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block0337_checked

theorem rawFrame00Block0338_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block0338=true := by decide +kernel
theorem rawFrame00Block0338_size_checked : (rawFrame00Block0338.size==256)=true := by decide +kernel
theorem rawFrame00Block0338_boundary_checked : decide (rawFrame00Block0337[rawFrame00Block0337.size-1]!.singletonWord < rawFrame00Block0338[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block0338_checked

theorem rawFrame00Block0339_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block0339=true := by decide +kernel
theorem rawFrame00Block0339_size_checked : (rawFrame00Block0339.size==256)=true := by decide +kernel
theorem rawFrame00Block0339_boundary_checked : decide (rawFrame00Block0338[rawFrame00Block0338.size-1]!.singletonWord < rawFrame00Block0339[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block0339_checked

theorem rawFrame00Block0340_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block0340=true := by decide +kernel
theorem rawFrame00Block0340_size_checked : (rawFrame00Block0340.size==256)=true := by decide +kernel
theorem rawFrame00Block0340_boundary_checked : decide (rawFrame00Block0339[rawFrame00Block0339.size-1]!.singletonWord < rawFrame00Block0340[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block0340_checked

theorem rawFrame00Block0341_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block0341=true := by decide +kernel
theorem rawFrame00Block0341_size_checked : (rawFrame00Block0341.size==256)=true := by decide +kernel
theorem rawFrame00Block0341_boundary_checked : decide (rawFrame00Block0340[rawFrame00Block0340.size-1]!.singletonWord < rawFrame00Block0341[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block0341_checked

theorem rawFrame00Block0342_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block0342=true := by decide +kernel
theorem rawFrame00Block0342_size_checked : (rawFrame00Block0342.size==256)=true := by decide +kernel
theorem rawFrame00Block0342_boundary_checked : decide (rawFrame00Block0341[rawFrame00Block0341.size-1]!.singletonWord < rawFrame00Block0342[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block0342_checked

theorem rawFrame00Block0343_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block0343=true := by decide +kernel
theorem rawFrame00Block0343_size_checked : (rawFrame00Block0343.size==256)=true := by decide +kernel
theorem rawFrame00Block0343_boundary_checked : decide (rawFrame00Block0342[rawFrame00Block0342.size-1]!.singletonWord < rawFrame00Block0343[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block0343_checked

theorem rawFrame00Block0344_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block0344=true := by decide +kernel
theorem rawFrame00Block0344_size_checked : (rawFrame00Block0344.size==256)=true := by decide +kernel
theorem rawFrame00Block0344_boundary_checked : decide (rawFrame00Block0343[rawFrame00Block0343.size-1]!.singletonWord < rawFrame00Block0344[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block0344_checked

theorem rawFrame00Block0345_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block0345=true := by decide +kernel
theorem rawFrame00Block0345_size_checked : (rawFrame00Block0345.size==256)=true := by decide +kernel
theorem rawFrame00Block0345_boundary_checked : decide (rawFrame00Block0344[rawFrame00Block0344.size-1]!.singletonWord < rawFrame00Block0345[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block0345_checked

theorem rawFrame00Block0346_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block0346=true := by decide +kernel
theorem rawFrame00Block0346_size_checked : (rawFrame00Block0346.size==256)=true := by decide +kernel
theorem rawFrame00Block0346_boundary_checked : decide (rawFrame00Block0345[rawFrame00Block0345.size-1]!.singletonWord < rawFrame00Block0346[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block0346_checked

theorem rawFrame00Block0347_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block0347=true := by decide +kernel
theorem rawFrame00Block0347_size_checked : (rawFrame00Block0347.size==256)=true := by decide +kernel
theorem rawFrame00Block0347_boundary_checked : decide (rawFrame00Block0346[rawFrame00Block0346.size-1]!.singletonWord < rawFrame00Block0347[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block0347_checked

theorem rawFrame00Block0348_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block0348=true := by decide +kernel
theorem rawFrame00Block0348_size_checked : (rawFrame00Block0348.size==256)=true := by decide +kernel
theorem rawFrame00Block0348_boundary_checked : decide (rawFrame00Block0347[rawFrame00Block0347.size-1]!.singletonWord < rawFrame00Block0348[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block0348_checked

theorem rawFrame00Block0349_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block0349=true := by decide +kernel
theorem rawFrame00Block0349_size_checked : (rawFrame00Block0349.size==256)=true := by decide +kernel
theorem rawFrame00Block0349_boundary_checked : decide (rawFrame00Block0348[rawFrame00Block0348.size-1]!.singletonWord < rawFrame00Block0349[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block0349_checked

theorem rawFrame00Block0350_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block0350=true := by decide +kernel
theorem rawFrame00Block0350_size_checked : (rawFrame00Block0350.size==256)=true := by decide +kernel
theorem rawFrame00Block0350_boundary_checked : decide (rawFrame00Block0349[rawFrame00Block0349.size-1]!.singletonWord < rawFrame00Block0350[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block0350_checked

theorem rawFrame00Block0351_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block0351=true := by decide +kernel
theorem rawFrame00Block0351_size_checked : (rawFrame00Block0351.size==256)=true := by decide +kernel
theorem rawFrame00Block0351_boundary_checked : decide (rawFrame00Block0350[rawFrame00Block0350.size-1]!.singletonWord < rawFrame00Block0351[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block0351_checked

end TanukiP62.RawSyndromeCover.CertificateData
