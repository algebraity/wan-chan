import P_6_2.output_graph_raw_syndrome_cover_verification.Frame00Part008
import P_6_2.output_graph_raw_syndrome_cover_verification.Frames
import P_6_2.output_graph_raw_syndrome_cover_verification.NormalizedTargets
import P_6_2.output_graph_raw_syndrome_cover_verification.Checks
import P_6_2.output_graph_raw_syndrome_cover_verification.Frame00Part007
namespace TanukiP62.RawSyndromeCover.CertificateData
set_option maxHeartbeats 0
set_option maxRecDepth 100000

theorem rawFrame00Block0256_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block0256=true := by decide +kernel
theorem rawFrame00Block0256_size_checked : (rawFrame00Block0256.size==256)=true := by decide +kernel
theorem rawFrame00Block0256_boundary_checked : decide (rawFrame00Block0255[rawFrame00Block0255.size-1]!.singletonWord < rawFrame00Block0256[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block0256_checked

theorem rawFrame00Block0257_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block0257=true := by decide +kernel
theorem rawFrame00Block0257_size_checked : (rawFrame00Block0257.size==256)=true := by decide +kernel
theorem rawFrame00Block0257_boundary_checked : decide (rawFrame00Block0256[rawFrame00Block0256.size-1]!.singletonWord < rawFrame00Block0257[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block0257_checked

theorem rawFrame00Block0258_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block0258=true := by decide +kernel
theorem rawFrame00Block0258_size_checked : (rawFrame00Block0258.size==256)=true := by decide +kernel
theorem rawFrame00Block0258_boundary_checked : decide (rawFrame00Block0257[rawFrame00Block0257.size-1]!.singletonWord < rawFrame00Block0258[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block0258_checked

theorem rawFrame00Block0259_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block0259=true := by decide +kernel
theorem rawFrame00Block0259_size_checked : (rawFrame00Block0259.size==256)=true := by decide +kernel
theorem rawFrame00Block0259_boundary_checked : decide (rawFrame00Block0258[rawFrame00Block0258.size-1]!.singletonWord < rawFrame00Block0259[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block0259_checked

theorem rawFrame00Block0260_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block0260=true := by decide +kernel
theorem rawFrame00Block0260_size_checked : (rawFrame00Block0260.size==256)=true := by decide +kernel
theorem rawFrame00Block0260_boundary_checked : decide (rawFrame00Block0259[rawFrame00Block0259.size-1]!.singletonWord < rawFrame00Block0260[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block0260_checked

theorem rawFrame00Block0261_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block0261=true := by decide +kernel
theorem rawFrame00Block0261_size_checked : (rawFrame00Block0261.size==256)=true := by decide +kernel
theorem rawFrame00Block0261_boundary_checked : decide (rawFrame00Block0260[rawFrame00Block0260.size-1]!.singletonWord < rawFrame00Block0261[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block0261_checked

theorem rawFrame00Block0262_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block0262=true := by decide +kernel
theorem rawFrame00Block0262_size_checked : (rawFrame00Block0262.size==256)=true := by decide +kernel
theorem rawFrame00Block0262_boundary_checked : decide (rawFrame00Block0261[rawFrame00Block0261.size-1]!.singletonWord < rawFrame00Block0262[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block0262_checked

theorem rawFrame00Block0263_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block0263=true := by decide +kernel
theorem rawFrame00Block0263_size_checked : (rawFrame00Block0263.size==256)=true := by decide +kernel
theorem rawFrame00Block0263_boundary_checked : decide (rawFrame00Block0262[rawFrame00Block0262.size-1]!.singletonWord < rawFrame00Block0263[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block0263_checked

theorem rawFrame00Block0264_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block0264=true := by decide +kernel
theorem rawFrame00Block0264_size_checked : (rawFrame00Block0264.size==256)=true := by decide +kernel
theorem rawFrame00Block0264_boundary_checked : decide (rawFrame00Block0263[rawFrame00Block0263.size-1]!.singletonWord < rawFrame00Block0264[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block0264_checked

theorem rawFrame00Block0265_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block0265=true := by decide +kernel
theorem rawFrame00Block0265_size_checked : (rawFrame00Block0265.size==256)=true := by decide +kernel
theorem rawFrame00Block0265_boundary_checked : decide (rawFrame00Block0264[rawFrame00Block0264.size-1]!.singletonWord < rawFrame00Block0265[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block0265_checked

theorem rawFrame00Block0266_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block0266=true := by decide +kernel
theorem rawFrame00Block0266_size_checked : (rawFrame00Block0266.size==256)=true := by decide +kernel
theorem rawFrame00Block0266_boundary_checked : decide (rawFrame00Block0265[rawFrame00Block0265.size-1]!.singletonWord < rawFrame00Block0266[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block0266_checked

theorem rawFrame00Block0267_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block0267=true := by decide +kernel
theorem rawFrame00Block0267_size_checked : (rawFrame00Block0267.size==256)=true := by decide +kernel
theorem rawFrame00Block0267_boundary_checked : decide (rawFrame00Block0266[rawFrame00Block0266.size-1]!.singletonWord < rawFrame00Block0267[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block0267_checked

theorem rawFrame00Block0268_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block0268=true := by decide +kernel
theorem rawFrame00Block0268_size_checked : (rawFrame00Block0268.size==256)=true := by decide +kernel
theorem rawFrame00Block0268_boundary_checked : decide (rawFrame00Block0267[rawFrame00Block0267.size-1]!.singletonWord < rawFrame00Block0268[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block0268_checked

theorem rawFrame00Block0269_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block0269=true := by decide +kernel
theorem rawFrame00Block0269_size_checked : (rawFrame00Block0269.size==256)=true := by decide +kernel
theorem rawFrame00Block0269_boundary_checked : decide (rawFrame00Block0268[rawFrame00Block0268.size-1]!.singletonWord < rawFrame00Block0269[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block0269_checked

theorem rawFrame00Block0270_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block0270=true := by decide +kernel
theorem rawFrame00Block0270_size_checked : (rawFrame00Block0270.size==256)=true := by decide +kernel
theorem rawFrame00Block0270_boundary_checked : decide (rawFrame00Block0269[rawFrame00Block0269.size-1]!.singletonWord < rawFrame00Block0270[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block0270_checked

theorem rawFrame00Block0271_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block0271=true := by decide +kernel
theorem rawFrame00Block0271_size_checked : (rawFrame00Block0271.size==256)=true := by decide +kernel
theorem rawFrame00Block0271_boundary_checked : decide (rawFrame00Block0270[rawFrame00Block0270.size-1]!.singletonWord < rawFrame00Block0271[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block0271_checked

theorem rawFrame00Block0272_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block0272=true := by decide +kernel
theorem rawFrame00Block0272_size_checked : (rawFrame00Block0272.size==256)=true := by decide +kernel
theorem rawFrame00Block0272_boundary_checked : decide (rawFrame00Block0271[rawFrame00Block0271.size-1]!.singletonWord < rawFrame00Block0272[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block0272_checked

theorem rawFrame00Block0273_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block0273=true := by decide +kernel
theorem rawFrame00Block0273_size_checked : (rawFrame00Block0273.size==256)=true := by decide +kernel
theorem rawFrame00Block0273_boundary_checked : decide (rawFrame00Block0272[rawFrame00Block0272.size-1]!.singletonWord < rawFrame00Block0273[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block0273_checked

theorem rawFrame00Block0274_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block0274=true := by decide +kernel
theorem rawFrame00Block0274_size_checked : (rawFrame00Block0274.size==256)=true := by decide +kernel
theorem rawFrame00Block0274_boundary_checked : decide (rawFrame00Block0273[rawFrame00Block0273.size-1]!.singletonWord < rawFrame00Block0274[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block0274_checked

theorem rawFrame00Block0275_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block0275=true := by decide +kernel
theorem rawFrame00Block0275_size_checked : (rawFrame00Block0275.size==256)=true := by decide +kernel
theorem rawFrame00Block0275_boundary_checked : decide (rawFrame00Block0274[rawFrame00Block0274.size-1]!.singletonWord < rawFrame00Block0275[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block0275_checked

theorem rawFrame00Block0276_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block0276=true := by decide +kernel
theorem rawFrame00Block0276_size_checked : (rawFrame00Block0276.size==256)=true := by decide +kernel
theorem rawFrame00Block0276_boundary_checked : decide (rawFrame00Block0275[rawFrame00Block0275.size-1]!.singletonWord < rawFrame00Block0276[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block0276_checked

theorem rawFrame00Block0277_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block0277=true := by decide +kernel
theorem rawFrame00Block0277_size_checked : (rawFrame00Block0277.size==256)=true := by decide +kernel
theorem rawFrame00Block0277_boundary_checked : decide (rawFrame00Block0276[rawFrame00Block0276.size-1]!.singletonWord < rawFrame00Block0277[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block0277_checked

theorem rawFrame00Block0278_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block0278=true := by decide +kernel
theorem rawFrame00Block0278_size_checked : (rawFrame00Block0278.size==256)=true := by decide +kernel
theorem rawFrame00Block0278_boundary_checked : decide (rawFrame00Block0277[rawFrame00Block0277.size-1]!.singletonWord < rawFrame00Block0278[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block0278_checked

theorem rawFrame00Block0279_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block0279=true := by decide +kernel
theorem rawFrame00Block0279_size_checked : (rawFrame00Block0279.size==256)=true := by decide +kernel
theorem rawFrame00Block0279_boundary_checked : decide (rawFrame00Block0278[rawFrame00Block0278.size-1]!.singletonWord < rawFrame00Block0279[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block0279_checked

theorem rawFrame00Block0280_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block0280=true := by decide +kernel
theorem rawFrame00Block0280_size_checked : (rawFrame00Block0280.size==256)=true := by decide +kernel
theorem rawFrame00Block0280_boundary_checked : decide (rawFrame00Block0279[rawFrame00Block0279.size-1]!.singletonWord < rawFrame00Block0280[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block0280_checked

theorem rawFrame00Block0281_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block0281=true := by decide +kernel
theorem rawFrame00Block0281_size_checked : (rawFrame00Block0281.size==256)=true := by decide +kernel
theorem rawFrame00Block0281_boundary_checked : decide (rawFrame00Block0280[rawFrame00Block0280.size-1]!.singletonWord < rawFrame00Block0281[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block0281_checked

theorem rawFrame00Block0282_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block0282=true := by decide +kernel
theorem rawFrame00Block0282_size_checked : (rawFrame00Block0282.size==256)=true := by decide +kernel
theorem rawFrame00Block0282_boundary_checked : decide (rawFrame00Block0281[rawFrame00Block0281.size-1]!.singletonWord < rawFrame00Block0282[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block0282_checked

theorem rawFrame00Block0283_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block0283=true := by decide +kernel
theorem rawFrame00Block0283_size_checked : (rawFrame00Block0283.size==256)=true := by decide +kernel
theorem rawFrame00Block0283_boundary_checked : decide (rawFrame00Block0282[rawFrame00Block0282.size-1]!.singletonWord < rawFrame00Block0283[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block0283_checked

theorem rawFrame00Block0284_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block0284=true := by decide +kernel
theorem rawFrame00Block0284_size_checked : (rawFrame00Block0284.size==256)=true := by decide +kernel
theorem rawFrame00Block0284_boundary_checked : decide (rawFrame00Block0283[rawFrame00Block0283.size-1]!.singletonWord < rawFrame00Block0284[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block0284_checked

theorem rawFrame00Block0285_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block0285=true := by decide +kernel
theorem rawFrame00Block0285_size_checked : (rawFrame00Block0285.size==256)=true := by decide +kernel
theorem rawFrame00Block0285_boundary_checked : decide (rawFrame00Block0284[rawFrame00Block0284.size-1]!.singletonWord < rawFrame00Block0285[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block0285_checked

theorem rawFrame00Block0286_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block0286=true := by decide +kernel
theorem rawFrame00Block0286_size_checked : (rawFrame00Block0286.size==256)=true := by decide +kernel
theorem rawFrame00Block0286_boundary_checked : decide (rawFrame00Block0285[rawFrame00Block0285.size-1]!.singletonWord < rawFrame00Block0286[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block0286_checked

theorem rawFrame00Block0287_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block0287=true := by decide +kernel
theorem rawFrame00Block0287_size_checked : (rawFrame00Block0287.size==256)=true := by decide +kernel
theorem rawFrame00Block0287_boundary_checked : decide (rawFrame00Block0286[rawFrame00Block0286.size-1]!.singletonWord < rawFrame00Block0287[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block0287_checked

end TanukiP62.RawSyndromeCover.CertificateData
