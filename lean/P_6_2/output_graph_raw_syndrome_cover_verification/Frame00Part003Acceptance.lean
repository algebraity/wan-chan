import P_6_2.output_graph_raw_syndrome_cover_verification.Frame00Part003
import P_6_2.output_graph_raw_syndrome_cover_verification.Frames
import P_6_2.output_graph_raw_syndrome_cover_verification.NormalizedTargets
import P_6_2.output_graph_raw_syndrome_cover_verification.Checks
import P_6_2.output_graph_raw_syndrome_cover_verification.Frame00Part002
namespace TanukiP62.RawSyndromeCover.CertificateData
set_option maxHeartbeats 0
set_option maxRecDepth 100000

theorem rawFrame00Block0096_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block0096=true := by decide +kernel
theorem rawFrame00Block0096_size_checked : (rawFrame00Block0096.size==256)=true := by decide +kernel
theorem rawFrame00Block0096_boundary_checked : decide (rawFrame00Block0095[rawFrame00Block0095.size-1]!.singletonWord < rawFrame00Block0096[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block0096_checked

theorem rawFrame00Block0097_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block0097=true := by decide +kernel
theorem rawFrame00Block0097_size_checked : (rawFrame00Block0097.size==256)=true := by decide +kernel
theorem rawFrame00Block0097_boundary_checked : decide (rawFrame00Block0096[rawFrame00Block0096.size-1]!.singletonWord < rawFrame00Block0097[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block0097_checked

theorem rawFrame00Block0098_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block0098=true := by decide +kernel
theorem rawFrame00Block0098_size_checked : (rawFrame00Block0098.size==256)=true := by decide +kernel
theorem rawFrame00Block0098_boundary_checked : decide (rawFrame00Block0097[rawFrame00Block0097.size-1]!.singletonWord < rawFrame00Block0098[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block0098_checked

theorem rawFrame00Block0099_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block0099=true := by decide +kernel
theorem rawFrame00Block0099_size_checked : (rawFrame00Block0099.size==256)=true := by decide +kernel
theorem rawFrame00Block0099_boundary_checked : decide (rawFrame00Block0098[rawFrame00Block0098.size-1]!.singletonWord < rawFrame00Block0099[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block0099_checked

theorem rawFrame00Block0100_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block0100=true := by decide +kernel
theorem rawFrame00Block0100_size_checked : (rawFrame00Block0100.size==256)=true := by decide +kernel
theorem rawFrame00Block0100_boundary_checked : decide (rawFrame00Block0099[rawFrame00Block0099.size-1]!.singletonWord < rawFrame00Block0100[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block0100_checked

theorem rawFrame00Block0101_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block0101=true := by decide +kernel
theorem rawFrame00Block0101_size_checked : (rawFrame00Block0101.size==256)=true := by decide +kernel
theorem rawFrame00Block0101_boundary_checked : decide (rawFrame00Block0100[rawFrame00Block0100.size-1]!.singletonWord < rawFrame00Block0101[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block0101_checked

theorem rawFrame00Block0102_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block0102=true := by decide +kernel
theorem rawFrame00Block0102_size_checked : (rawFrame00Block0102.size==256)=true := by decide +kernel
theorem rawFrame00Block0102_boundary_checked : decide (rawFrame00Block0101[rawFrame00Block0101.size-1]!.singletonWord < rawFrame00Block0102[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block0102_checked

theorem rawFrame00Block0103_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block0103=true := by decide +kernel
theorem rawFrame00Block0103_size_checked : (rawFrame00Block0103.size==256)=true := by decide +kernel
theorem rawFrame00Block0103_boundary_checked : decide (rawFrame00Block0102[rawFrame00Block0102.size-1]!.singletonWord < rawFrame00Block0103[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block0103_checked

theorem rawFrame00Block0104_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block0104=true := by decide +kernel
theorem rawFrame00Block0104_size_checked : (rawFrame00Block0104.size==256)=true := by decide +kernel
theorem rawFrame00Block0104_boundary_checked : decide (rawFrame00Block0103[rawFrame00Block0103.size-1]!.singletonWord < rawFrame00Block0104[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block0104_checked

theorem rawFrame00Block0105_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block0105=true := by decide +kernel
theorem rawFrame00Block0105_size_checked : (rawFrame00Block0105.size==256)=true := by decide +kernel
theorem rawFrame00Block0105_boundary_checked : decide (rawFrame00Block0104[rawFrame00Block0104.size-1]!.singletonWord < rawFrame00Block0105[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block0105_checked

theorem rawFrame00Block0106_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block0106=true := by decide +kernel
theorem rawFrame00Block0106_size_checked : (rawFrame00Block0106.size==256)=true := by decide +kernel
theorem rawFrame00Block0106_boundary_checked : decide (rawFrame00Block0105[rawFrame00Block0105.size-1]!.singletonWord < rawFrame00Block0106[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block0106_checked

theorem rawFrame00Block0107_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block0107=true := by decide +kernel
theorem rawFrame00Block0107_size_checked : (rawFrame00Block0107.size==256)=true := by decide +kernel
theorem rawFrame00Block0107_boundary_checked : decide (rawFrame00Block0106[rawFrame00Block0106.size-1]!.singletonWord < rawFrame00Block0107[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block0107_checked

theorem rawFrame00Block0108_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block0108=true := by decide +kernel
theorem rawFrame00Block0108_size_checked : (rawFrame00Block0108.size==256)=true := by decide +kernel
theorem rawFrame00Block0108_boundary_checked : decide (rawFrame00Block0107[rawFrame00Block0107.size-1]!.singletonWord < rawFrame00Block0108[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block0108_checked

theorem rawFrame00Block0109_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block0109=true := by decide +kernel
theorem rawFrame00Block0109_size_checked : (rawFrame00Block0109.size==256)=true := by decide +kernel
theorem rawFrame00Block0109_boundary_checked : decide (rawFrame00Block0108[rawFrame00Block0108.size-1]!.singletonWord < rawFrame00Block0109[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block0109_checked

theorem rawFrame00Block0110_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block0110=true := by decide +kernel
theorem rawFrame00Block0110_size_checked : (rawFrame00Block0110.size==256)=true := by decide +kernel
theorem rawFrame00Block0110_boundary_checked : decide (rawFrame00Block0109[rawFrame00Block0109.size-1]!.singletonWord < rawFrame00Block0110[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block0110_checked

theorem rawFrame00Block0111_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block0111=true := by decide +kernel
theorem rawFrame00Block0111_size_checked : (rawFrame00Block0111.size==256)=true := by decide +kernel
theorem rawFrame00Block0111_boundary_checked : decide (rawFrame00Block0110[rawFrame00Block0110.size-1]!.singletonWord < rawFrame00Block0111[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block0111_checked

theorem rawFrame00Block0112_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block0112=true := by decide +kernel
theorem rawFrame00Block0112_size_checked : (rawFrame00Block0112.size==256)=true := by decide +kernel
theorem rawFrame00Block0112_boundary_checked : decide (rawFrame00Block0111[rawFrame00Block0111.size-1]!.singletonWord < rawFrame00Block0112[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block0112_checked

theorem rawFrame00Block0113_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block0113=true := by decide +kernel
theorem rawFrame00Block0113_size_checked : (rawFrame00Block0113.size==256)=true := by decide +kernel
theorem rawFrame00Block0113_boundary_checked : decide (rawFrame00Block0112[rawFrame00Block0112.size-1]!.singletonWord < rawFrame00Block0113[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block0113_checked

theorem rawFrame00Block0114_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block0114=true := by decide +kernel
theorem rawFrame00Block0114_size_checked : (rawFrame00Block0114.size==256)=true := by decide +kernel
theorem rawFrame00Block0114_boundary_checked : decide (rawFrame00Block0113[rawFrame00Block0113.size-1]!.singletonWord < rawFrame00Block0114[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block0114_checked

theorem rawFrame00Block0115_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block0115=true := by decide +kernel
theorem rawFrame00Block0115_size_checked : (rawFrame00Block0115.size==256)=true := by decide +kernel
theorem rawFrame00Block0115_boundary_checked : decide (rawFrame00Block0114[rawFrame00Block0114.size-1]!.singletonWord < rawFrame00Block0115[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block0115_checked

theorem rawFrame00Block0116_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block0116=true := by decide +kernel
theorem rawFrame00Block0116_size_checked : (rawFrame00Block0116.size==256)=true := by decide +kernel
theorem rawFrame00Block0116_boundary_checked : decide (rawFrame00Block0115[rawFrame00Block0115.size-1]!.singletonWord < rawFrame00Block0116[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block0116_checked

theorem rawFrame00Block0117_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block0117=true := by decide +kernel
theorem rawFrame00Block0117_size_checked : (rawFrame00Block0117.size==256)=true := by decide +kernel
theorem rawFrame00Block0117_boundary_checked : decide (rawFrame00Block0116[rawFrame00Block0116.size-1]!.singletonWord < rawFrame00Block0117[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block0117_checked

theorem rawFrame00Block0118_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block0118=true := by decide +kernel
theorem rawFrame00Block0118_size_checked : (rawFrame00Block0118.size==256)=true := by decide +kernel
theorem rawFrame00Block0118_boundary_checked : decide (rawFrame00Block0117[rawFrame00Block0117.size-1]!.singletonWord < rawFrame00Block0118[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block0118_checked

theorem rawFrame00Block0119_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block0119=true := by decide +kernel
theorem rawFrame00Block0119_size_checked : (rawFrame00Block0119.size==256)=true := by decide +kernel
theorem rawFrame00Block0119_boundary_checked : decide (rawFrame00Block0118[rawFrame00Block0118.size-1]!.singletonWord < rawFrame00Block0119[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block0119_checked

theorem rawFrame00Block0120_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block0120=true := by decide +kernel
theorem rawFrame00Block0120_size_checked : (rawFrame00Block0120.size==256)=true := by decide +kernel
theorem rawFrame00Block0120_boundary_checked : decide (rawFrame00Block0119[rawFrame00Block0119.size-1]!.singletonWord < rawFrame00Block0120[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block0120_checked

theorem rawFrame00Block0121_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block0121=true := by decide +kernel
theorem rawFrame00Block0121_size_checked : (rawFrame00Block0121.size==256)=true := by decide +kernel
theorem rawFrame00Block0121_boundary_checked : decide (rawFrame00Block0120[rawFrame00Block0120.size-1]!.singletonWord < rawFrame00Block0121[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block0121_checked

theorem rawFrame00Block0122_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block0122=true := by decide +kernel
theorem rawFrame00Block0122_size_checked : (rawFrame00Block0122.size==256)=true := by decide +kernel
theorem rawFrame00Block0122_boundary_checked : decide (rawFrame00Block0121[rawFrame00Block0121.size-1]!.singletonWord < rawFrame00Block0122[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block0122_checked

theorem rawFrame00Block0123_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block0123=true := by decide +kernel
theorem rawFrame00Block0123_size_checked : (rawFrame00Block0123.size==256)=true := by decide +kernel
theorem rawFrame00Block0123_boundary_checked : decide (rawFrame00Block0122[rawFrame00Block0122.size-1]!.singletonWord < rawFrame00Block0123[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block0123_checked

theorem rawFrame00Block0124_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block0124=true := by decide +kernel
theorem rawFrame00Block0124_size_checked : (rawFrame00Block0124.size==256)=true := by decide +kernel
theorem rawFrame00Block0124_boundary_checked : decide (rawFrame00Block0123[rawFrame00Block0123.size-1]!.singletonWord < rawFrame00Block0124[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block0124_checked

theorem rawFrame00Block0125_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block0125=true := by decide +kernel
theorem rawFrame00Block0125_size_checked : (rawFrame00Block0125.size==256)=true := by decide +kernel
theorem rawFrame00Block0125_boundary_checked : decide (rawFrame00Block0124[rawFrame00Block0124.size-1]!.singletonWord < rawFrame00Block0125[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block0125_checked

theorem rawFrame00Block0126_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block0126=true := by decide +kernel
theorem rawFrame00Block0126_size_checked : (rawFrame00Block0126.size==256)=true := by decide +kernel
theorem rawFrame00Block0126_boundary_checked : decide (rawFrame00Block0125[rawFrame00Block0125.size-1]!.singletonWord < rawFrame00Block0126[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block0126_checked

theorem rawFrame00Block0127_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block0127=true := by decide +kernel
theorem rawFrame00Block0127_size_checked : (rawFrame00Block0127.size==256)=true := by decide +kernel
theorem rawFrame00Block0127_boundary_checked : decide (rawFrame00Block0126[rawFrame00Block0126.size-1]!.singletonWord < rawFrame00Block0127[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block0127_checked

end TanukiP62.RawSyndromeCover.CertificateData
