import P_6_2.output_graph_raw_syndrome_cover_verification.Frame00Part005
import P_6_2.output_graph_raw_syndrome_cover_verification.Frames
import P_6_2.output_graph_raw_syndrome_cover_verification.NormalizedTargets
import P_6_2.output_graph_raw_syndrome_cover_verification.Checks
import P_6_2.output_graph_raw_syndrome_cover_verification.Frame00Part004
namespace TanukiP62.RawSyndromeCover.CertificateData
set_option maxHeartbeats 0
set_option maxRecDepth 100000

theorem rawFrame00Block0160_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block0160=true := by decide +kernel
theorem rawFrame00Block0160_size_checked : (rawFrame00Block0160.size==256)=true := by decide +kernel
theorem rawFrame00Block0160_boundary_checked : decide (rawFrame00Block0159[rawFrame00Block0159.size-1]!.singletonWord < rawFrame00Block0160[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block0160_checked

theorem rawFrame00Block0161_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block0161=true := by decide +kernel
theorem rawFrame00Block0161_size_checked : (rawFrame00Block0161.size==256)=true := by decide +kernel
theorem rawFrame00Block0161_boundary_checked : decide (rawFrame00Block0160[rawFrame00Block0160.size-1]!.singletonWord < rawFrame00Block0161[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block0161_checked

theorem rawFrame00Block0162_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block0162=true := by decide +kernel
theorem rawFrame00Block0162_size_checked : (rawFrame00Block0162.size==256)=true := by decide +kernel
theorem rawFrame00Block0162_boundary_checked : decide (rawFrame00Block0161[rawFrame00Block0161.size-1]!.singletonWord < rawFrame00Block0162[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block0162_checked

theorem rawFrame00Block0163_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block0163=true := by decide +kernel
theorem rawFrame00Block0163_size_checked : (rawFrame00Block0163.size==256)=true := by decide +kernel
theorem rawFrame00Block0163_boundary_checked : decide (rawFrame00Block0162[rawFrame00Block0162.size-1]!.singletonWord < rawFrame00Block0163[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block0163_checked

theorem rawFrame00Block0164_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block0164=true := by decide +kernel
theorem rawFrame00Block0164_size_checked : (rawFrame00Block0164.size==256)=true := by decide +kernel
theorem rawFrame00Block0164_boundary_checked : decide (rawFrame00Block0163[rawFrame00Block0163.size-1]!.singletonWord < rawFrame00Block0164[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block0164_checked

theorem rawFrame00Block0165_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block0165=true := by decide +kernel
theorem rawFrame00Block0165_size_checked : (rawFrame00Block0165.size==256)=true := by decide +kernel
theorem rawFrame00Block0165_boundary_checked : decide (rawFrame00Block0164[rawFrame00Block0164.size-1]!.singletonWord < rawFrame00Block0165[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block0165_checked

theorem rawFrame00Block0166_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block0166=true := by decide +kernel
theorem rawFrame00Block0166_size_checked : (rawFrame00Block0166.size==256)=true := by decide +kernel
theorem rawFrame00Block0166_boundary_checked : decide (rawFrame00Block0165[rawFrame00Block0165.size-1]!.singletonWord < rawFrame00Block0166[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block0166_checked

theorem rawFrame00Block0167_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block0167=true := by decide +kernel
theorem rawFrame00Block0167_size_checked : (rawFrame00Block0167.size==256)=true := by decide +kernel
theorem rawFrame00Block0167_boundary_checked : decide (rawFrame00Block0166[rawFrame00Block0166.size-1]!.singletonWord < rawFrame00Block0167[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block0167_checked

theorem rawFrame00Block0168_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block0168=true := by decide +kernel
theorem rawFrame00Block0168_size_checked : (rawFrame00Block0168.size==256)=true := by decide +kernel
theorem rawFrame00Block0168_boundary_checked : decide (rawFrame00Block0167[rawFrame00Block0167.size-1]!.singletonWord < rawFrame00Block0168[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block0168_checked

theorem rawFrame00Block0169_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block0169=true := by decide +kernel
theorem rawFrame00Block0169_size_checked : (rawFrame00Block0169.size==256)=true := by decide +kernel
theorem rawFrame00Block0169_boundary_checked : decide (rawFrame00Block0168[rawFrame00Block0168.size-1]!.singletonWord < rawFrame00Block0169[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block0169_checked

theorem rawFrame00Block0170_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block0170=true := by decide +kernel
theorem rawFrame00Block0170_size_checked : (rawFrame00Block0170.size==256)=true := by decide +kernel
theorem rawFrame00Block0170_boundary_checked : decide (rawFrame00Block0169[rawFrame00Block0169.size-1]!.singletonWord < rawFrame00Block0170[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block0170_checked

theorem rawFrame00Block0171_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block0171=true := by decide +kernel
theorem rawFrame00Block0171_size_checked : (rawFrame00Block0171.size==256)=true := by decide +kernel
theorem rawFrame00Block0171_boundary_checked : decide (rawFrame00Block0170[rawFrame00Block0170.size-1]!.singletonWord < rawFrame00Block0171[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block0171_checked

theorem rawFrame00Block0172_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block0172=true := by decide +kernel
theorem rawFrame00Block0172_size_checked : (rawFrame00Block0172.size==256)=true := by decide +kernel
theorem rawFrame00Block0172_boundary_checked : decide (rawFrame00Block0171[rawFrame00Block0171.size-1]!.singletonWord < rawFrame00Block0172[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block0172_checked

theorem rawFrame00Block0173_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block0173=true := by decide +kernel
theorem rawFrame00Block0173_size_checked : (rawFrame00Block0173.size==256)=true := by decide +kernel
theorem rawFrame00Block0173_boundary_checked : decide (rawFrame00Block0172[rawFrame00Block0172.size-1]!.singletonWord < rawFrame00Block0173[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block0173_checked

theorem rawFrame00Block0174_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block0174=true := by decide +kernel
theorem rawFrame00Block0174_size_checked : (rawFrame00Block0174.size==256)=true := by decide +kernel
theorem rawFrame00Block0174_boundary_checked : decide (rawFrame00Block0173[rawFrame00Block0173.size-1]!.singletonWord < rawFrame00Block0174[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block0174_checked

theorem rawFrame00Block0175_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block0175=true := by decide +kernel
theorem rawFrame00Block0175_size_checked : (rawFrame00Block0175.size==256)=true := by decide +kernel
theorem rawFrame00Block0175_boundary_checked : decide (rawFrame00Block0174[rawFrame00Block0174.size-1]!.singletonWord < rawFrame00Block0175[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block0175_checked

theorem rawFrame00Block0176_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block0176=true := by decide +kernel
theorem rawFrame00Block0176_size_checked : (rawFrame00Block0176.size==256)=true := by decide +kernel
theorem rawFrame00Block0176_boundary_checked : decide (rawFrame00Block0175[rawFrame00Block0175.size-1]!.singletonWord < rawFrame00Block0176[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block0176_checked

theorem rawFrame00Block0177_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block0177=true := by decide +kernel
theorem rawFrame00Block0177_size_checked : (rawFrame00Block0177.size==256)=true := by decide +kernel
theorem rawFrame00Block0177_boundary_checked : decide (rawFrame00Block0176[rawFrame00Block0176.size-1]!.singletonWord < rawFrame00Block0177[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block0177_checked

theorem rawFrame00Block0178_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block0178=true := by decide +kernel
theorem rawFrame00Block0178_size_checked : (rawFrame00Block0178.size==256)=true := by decide +kernel
theorem rawFrame00Block0178_boundary_checked : decide (rawFrame00Block0177[rawFrame00Block0177.size-1]!.singletonWord < rawFrame00Block0178[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block0178_checked

theorem rawFrame00Block0179_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block0179=true := by decide +kernel
theorem rawFrame00Block0179_size_checked : (rawFrame00Block0179.size==256)=true := by decide +kernel
theorem rawFrame00Block0179_boundary_checked : decide (rawFrame00Block0178[rawFrame00Block0178.size-1]!.singletonWord < rawFrame00Block0179[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block0179_checked

theorem rawFrame00Block0180_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block0180=true := by decide +kernel
theorem rawFrame00Block0180_size_checked : (rawFrame00Block0180.size==256)=true := by decide +kernel
theorem rawFrame00Block0180_boundary_checked : decide (rawFrame00Block0179[rawFrame00Block0179.size-1]!.singletonWord < rawFrame00Block0180[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block0180_checked

theorem rawFrame00Block0181_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block0181=true := by decide +kernel
theorem rawFrame00Block0181_size_checked : (rawFrame00Block0181.size==256)=true := by decide +kernel
theorem rawFrame00Block0181_boundary_checked : decide (rawFrame00Block0180[rawFrame00Block0180.size-1]!.singletonWord < rawFrame00Block0181[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block0181_checked

theorem rawFrame00Block0182_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block0182=true := by decide +kernel
theorem rawFrame00Block0182_size_checked : (rawFrame00Block0182.size==256)=true := by decide +kernel
theorem rawFrame00Block0182_boundary_checked : decide (rawFrame00Block0181[rawFrame00Block0181.size-1]!.singletonWord < rawFrame00Block0182[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block0182_checked

theorem rawFrame00Block0183_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block0183=true := by decide +kernel
theorem rawFrame00Block0183_size_checked : (rawFrame00Block0183.size==256)=true := by decide +kernel
theorem rawFrame00Block0183_boundary_checked : decide (rawFrame00Block0182[rawFrame00Block0182.size-1]!.singletonWord < rawFrame00Block0183[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block0183_checked

theorem rawFrame00Block0184_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block0184=true := by decide +kernel
theorem rawFrame00Block0184_size_checked : (rawFrame00Block0184.size==256)=true := by decide +kernel
theorem rawFrame00Block0184_boundary_checked : decide (rawFrame00Block0183[rawFrame00Block0183.size-1]!.singletonWord < rawFrame00Block0184[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block0184_checked

theorem rawFrame00Block0185_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block0185=true := by decide +kernel
theorem rawFrame00Block0185_size_checked : (rawFrame00Block0185.size==256)=true := by decide +kernel
theorem rawFrame00Block0185_boundary_checked : decide (rawFrame00Block0184[rawFrame00Block0184.size-1]!.singletonWord < rawFrame00Block0185[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block0185_checked

theorem rawFrame00Block0186_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block0186=true := by decide +kernel
theorem rawFrame00Block0186_size_checked : (rawFrame00Block0186.size==256)=true := by decide +kernel
theorem rawFrame00Block0186_boundary_checked : decide (rawFrame00Block0185[rawFrame00Block0185.size-1]!.singletonWord < rawFrame00Block0186[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block0186_checked

theorem rawFrame00Block0187_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block0187=true := by decide +kernel
theorem rawFrame00Block0187_size_checked : (rawFrame00Block0187.size==256)=true := by decide +kernel
theorem rawFrame00Block0187_boundary_checked : decide (rawFrame00Block0186[rawFrame00Block0186.size-1]!.singletonWord < rawFrame00Block0187[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block0187_checked

theorem rawFrame00Block0188_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block0188=true := by decide +kernel
theorem rawFrame00Block0188_size_checked : (rawFrame00Block0188.size==256)=true := by decide +kernel
theorem rawFrame00Block0188_boundary_checked : decide (rawFrame00Block0187[rawFrame00Block0187.size-1]!.singletonWord < rawFrame00Block0188[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block0188_checked

theorem rawFrame00Block0189_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block0189=true := by decide +kernel
theorem rawFrame00Block0189_size_checked : (rawFrame00Block0189.size==256)=true := by decide +kernel
theorem rawFrame00Block0189_boundary_checked : decide (rawFrame00Block0188[rawFrame00Block0188.size-1]!.singletonWord < rawFrame00Block0189[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block0189_checked

theorem rawFrame00Block0190_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block0190=true := by decide +kernel
theorem rawFrame00Block0190_size_checked : (rawFrame00Block0190.size==256)=true := by decide +kernel
theorem rawFrame00Block0190_boundary_checked : decide (rawFrame00Block0189[rawFrame00Block0189.size-1]!.singletonWord < rawFrame00Block0190[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block0190_checked

theorem rawFrame00Block0191_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block0191=true := by decide +kernel
theorem rawFrame00Block0191_size_checked : (rawFrame00Block0191.size==256)=true := by decide +kernel
theorem rawFrame00Block0191_boundary_checked : decide (rawFrame00Block0190[rawFrame00Block0190.size-1]!.singletonWord < rawFrame00Block0191[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block0191_checked

end TanukiP62.RawSyndromeCover.CertificateData
