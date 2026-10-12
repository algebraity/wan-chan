import P_6_2.output_graph_raw_syndrome_cover_verification.Frame00Part004
import P_6_2.output_graph_raw_syndrome_cover_verification.Frames
import P_6_2.output_graph_raw_syndrome_cover_verification.NormalizedTargets
import P_6_2.output_graph_raw_syndrome_cover_verification.Checks
import P_6_2.output_graph_raw_syndrome_cover_verification.Frame00Part003
namespace TanukiP62.RawSyndromeCover.CertificateData
set_option maxHeartbeats 0
set_option maxRecDepth 100000

theorem rawFrame00Block0128_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block0128=true := by decide +kernel
theorem rawFrame00Block0128_size_checked : (rawFrame00Block0128.size==256)=true := by decide +kernel
theorem rawFrame00Block0128_boundary_checked : decide (rawFrame00Block0127[rawFrame00Block0127.size-1]!.singletonWord < rawFrame00Block0128[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block0128_checked

theorem rawFrame00Block0129_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block0129=true := by decide +kernel
theorem rawFrame00Block0129_size_checked : (rawFrame00Block0129.size==256)=true := by decide +kernel
theorem rawFrame00Block0129_boundary_checked : decide (rawFrame00Block0128[rawFrame00Block0128.size-1]!.singletonWord < rawFrame00Block0129[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block0129_checked

theorem rawFrame00Block0130_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block0130=true := by decide +kernel
theorem rawFrame00Block0130_size_checked : (rawFrame00Block0130.size==256)=true := by decide +kernel
theorem rawFrame00Block0130_boundary_checked : decide (rawFrame00Block0129[rawFrame00Block0129.size-1]!.singletonWord < rawFrame00Block0130[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block0130_checked

theorem rawFrame00Block0131_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block0131=true := by decide +kernel
theorem rawFrame00Block0131_size_checked : (rawFrame00Block0131.size==256)=true := by decide +kernel
theorem rawFrame00Block0131_boundary_checked : decide (rawFrame00Block0130[rawFrame00Block0130.size-1]!.singletonWord < rawFrame00Block0131[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block0131_checked

theorem rawFrame00Block0132_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block0132=true := by decide +kernel
theorem rawFrame00Block0132_size_checked : (rawFrame00Block0132.size==256)=true := by decide +kernel
theorem rawFrame00Block0132_boundary_checked : decide (rawFrame00Block0131[rawFrame00Block0131.size-1]!.singletonWord < rawFrame00Block0132[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block0132_checked

theorem rawFrame00Block0133_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block0133=true := by decide +kernel
theorem rawFrame00Block0133_size_checked : (rawFrame00Block0133.size==256)=true := by decide +kernel
theorem rawFrame00Block0133_boundary_checked : decide (rawFrame00Block0132[rawFrame00Block0132.size-1]!.singletonWord < rawFrame00Block0133[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block0133_checked

theorem rawFrame00Block0134_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block0134=true := by decide +kernel
theorem rawFrame00Block0134_size_checked : (rawFrame00Block0134.size==256)=true := by decide +kernel
theorem rawFrame00Block0134_boundary_checked : decide (rawFrame00Block0133[rawFrame00Block0133.size-1]!.singletonWord < rawFrame00Block0134[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block0134_checked

theorem rawFrame00Block0135_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block0135=true := by decide +kernel
theorem rawFrame00Block0135_size_checked : (rawFrame00Block0135.size==256)=true := by decide +kernel
theorem rawFrame00Block0135_boundary_checked : decide (rawFrame00Block0134[rawFrame00Block0134.size-1]!.singletonWord < rawFrame00Block0135[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block0135_checked

theorem rawFrame00Block0136_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block0136=true := by decide +kernel
theorem rawFrame00Block0136_size_checked : (rawFrame00Block0136.size==256)=true := by decide +kernel
theorem rawFrame00Block0136_boundary_checked : decide (rawFrame00Block0135[rawFrame00Block0135.size-1]!.singletonWord < rawFrame00Block0136[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block0136_checked

theorem rawFrame00Block0137_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block0137=true := by decide +kernel
theorem rawFrame00Block0137_size_checked : (rawFrame00Block0137.size==256)=true := by decide +kernel
theorem rawFrame00Block0137_boundary_checked : decide (rawFrame00Block0136[rawFrame00Block0136.size-1]!.singletonWord < rawFrame00Block0137[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block0137_checked

theorem rawFrame00Block0138_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block0138=true := by decide +kernel
theorem rawFrame00Block0138_size_checked : (rawFrame00Block0138.size==256)=true := by decide +kernel
theorem rawFrame00Block0138_boundary_checked : decide (rawFrame00Block0137[rawFrame00Block0137.size-1]!.singletonWord < rawFrame00Block0138[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block0138_checked

theorem rawFrame00Block0139_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block0139=true := by decide +kernel
theorem rawFrame00Block0139_size_checked : (rawFrame00Block0139.size==256)=true := by decide +kernel
theorem rawFrame00Block0139_boundary_checked : decide (rawFrame00Block0138[rawFrame00Block0138.size-1]!.singletonWord < rawFrame00Block0139[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block0139_checked

theorem rawFrame00Block0140_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block0140=true := by decide +kernel
theorem rawFrame00Block0140_size_checked : (rawFrame00Block0140.size==256)=true := by decide +kernel
theorem rawFrame00Block0140_boundary_checked : decide (rawFrame00Block0139[rawFrame00Block0139.size-1]!.singletonWord < rawFrame00Block0140[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block0140_checked

theorem rawFrame00Block0141_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block0141=true := by decide +kernel
theorem rawFrame00Block0141_size_checked : (rawFrame00Block0141.size==256)=true := by decide +kernel
theorem rawFrame00Block0141_boundary_checked : decide (rawFrame00Block0140[rawFrame00Block0140.size-1]!.singletonWord < rawFrame00Block0141[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block0141_checked

theorem rawFrame00Block0142_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block0142=true := by decide +kernel
theorem rawFrame00Block0142_size_checked : (rawFrame00Block0142.size==256)=true := by decide +kernel
theorem rawFrame00Block0142_boundary_checked : decide (rawFrame00Block0141[rawFrame00Block0141.size-1]!.singletonWord < rawFrame00Block0142[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block0142_checked

theorem rawFrame00Block0143_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block0143=true := by decide +kernel
theorem rawFrame00Block0143_size_checked : (rawFrame00Block0143.size==256)=true := by decide +kernel
theorem rawFrame00Block0143_boundary_checked : decide (rawFrame00Block0142[rawFrame00Block0142.size-1]!.singletonWord < rawFrame00Block0143[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block0143_checked

theorem rawFrame00Block0144_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block0144=true := by decide +kernel
theorem rawFrame00Block0144_size_checked : (rawFrame00Block0144.size==256)=true := by decide +kernel
theorem rawFrame00Block0144_boundary_checked : decide (rawFrame00Block0143[rawFrame00Block0143.size-1]!.singletonWord < rawFrame00Block0144[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block0144_checked

theorem rawFrame00Block0145_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block0145=true := by decide +kernel
theorem rawFrame00Block0145_size_checked : (rawFrame00Block0145.size==256)=true := by decide +kernel
theorem rawFrame00Block0145_boundary_checked : decide (rawFrame00Block0144[rawFrame00Block0144.size-1]!.singletonWord < rawFrame00Block0145[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block0145_checked

theorem rawFrame00Block0146_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block0146=true := by decide +kernel
theorem rawFrame00Block0146_size_checked : (rawFrame00Block0146.size==256)=true := by decide +kernel
theorem rawFrame00Block0146_boundary_checked : decide (rawFrame00Block0145[rawFrame00Block0145.size-1]!.singletonWord < rawFrame00Block0146[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block0146_checked

theorem rawFrame00Block0147_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block0147=true := by decide +kernel
theorem rawFrame00Block0147_size_checked : (rawFrame00Block0147.size==256)=true := by decide +kernel
theorem rawFrame00Block0147_boundary_checked : decide (rawFrame00Block0146[rawFrame00Block0146.size-1]!.singletonWord < rawFrame00Block0147[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block0147_checked

theorem rawFrame00Block0148_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block0148=true := by decide +kernel
theorem rawFrame00Block0148_size_checked : (rawFrame00Block0148.size==256)=true := by decide +kernel
theorem rawFrame00Block0148_boundary_checked : decide (rawFrame00Block0147[rawFrame00Block0147.size-1]!.singletonWord < rawFrame00Block0148[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block0148_checked

theorem rawFrame00Block0149_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block0149=true := by decide +kernel
theorem rawFrame00Block0149_size_checked : (rawFrame00Block0149.size==256)=true := by decide +kernel
theorem rawFrame00Block0149_boundary_checked : decide (rawFrame00Block0148[rawFrame00Block0148.size-1]!.singletonWord < rawFrame00Block0149[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block0149_checked

theorem rawFrame00Block0150_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block0150=true := by decide +kernel
theorem rawFrame00Block0150_size_checked : (rawFrame00Block0150.size==256)=true := by decide +kernel
theorem rawFrame00Block0150_boundary_checked : decide (rawFrame00Block0149[rawFrame00Block0149.size-1]!.singletonWord < rawFrame00Block0150[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block0150_checked

theorem rawFrame00Block0151_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block0151=true := by decide +kernel
theorem rawFrame00Block0151_size_checked : (rawFrame00Block0151.size==256)=true := by decide +kernel
theorem rawFrame00Block0151_boundary_checked : decide (rawFrame00Block0150[rawFrame00Block0150.size-1]!.singletonWord < rawFrame00Block0151[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block0151_checked

theorem rawFrame00Block0152_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block0152=true := by decide +kernel
theorem rawFrame00Block0152_size_checked : (rawFrame00Block0152.size==256)=true := by decide +kernel
theorem rawFrame00Block0152_boundary_checked : decide (rawFrame00Block0151[rawFrame00Block0151.size-1]!.singletonWord < rawFrame00Block0152[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block0152_checked

theorem rawFrame00Block0153_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block0153=true := by decide +kernel
theorem rawFrame00Block0153_size_checked : (rawFrame00Block0153.size==256)=true := by decide +kernel
theorem rawFrame00Block0153_boundary_checked : decide (rawFrame00Block0152[rawFrame00Block0152.size-1]!.singletonWord < rawFrame00Block0153[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block0153_checked

theorem rawFrame00Block0154_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block0154=true := by decide +kernel
theorem rawFrame00Block0154_size_checked : (rawFrame00Block0154.size==256)=true := by decide +kernel
theorem rawFrame00Block0154_boundary_checked : decide (rawFrame00Block0153[rawFrame00Block0153.size-1]!.singletonWord < rawFrame00Block0154[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block0154_checked

theorem rawFrame00Block0155_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block0155=true := by decide +kernel
theorem rawFrame00Block0155_size_checked : (rawFrame00Block0155.size==256)=true := by decide +kernel
theorem rawFrame00Block0155_boundary_checked : decide (rawFrame00Block0154[rawFrame00Block0154.size-1]!.singletonWord < rawFrame00Block0155[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block0155_checked

theorem rawFrame00Block0156_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block0156=true := by decide +kernel
theorem rawFrame00Block0156_size_checked : (rawFrame00Block0156.size==256)=true := by decide +kernel
theorem rawFrame00Block0156_boundary_checked : decide (rawFrame00Block0155[rawFrame00Block0155.size-1]!.singletonWord < rawFrame00Block0156[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block0156_checked

theorem rawFrame00Block0157_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block0157=true := by decide +kernel
theorem rawFrame00Block0157_size_checked : (rawFrame00Block0157.size==256)=true := by decide +kernel
theorem rawFrame00Block0157_boundary_checked : decide (rawFrame00Block0156[rawFrame00Block0156.size-1]!.singletonWord < rawFrame00Block0157[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block0157_checked

theorem rawFrame00Block0158_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block0158=true := by decide +kernel
theorem rawFrame00Block0158_size_checked : (rawFrame00Block0158.size==256)=true := by decide +kernel
theorem rawFrame00Block0158_boundary_checked : decide (rawFrame00Block0157[rawFrame00Block0157.size-1]!.singletonWord < rawFrame00Block0158[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block0158_checked

theorem rawFrame00Block0159_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block0159=true := by decide +kernel
theorem rawFrame00Block0159_size_checked : (rawFrame00Block0159.size==256)=true := by decide +kernel
theorem rawFrame00Block0159_boundary_checked : decide (rawFrame00Block0158[rawFrame00Block0158.size-1]!.singletonWord < rawFrame00Block0159[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block0159_checked

end TanukiP62.RawSyndromeCover.CertificateData
