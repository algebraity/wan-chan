import P_6_2.prefix_refined_output_code_obstruction.RepresentativeSmallPart034
import P_6_2.prefix_refined_output_code_obstruction.DomainInverseSmallPart034
import P_6_2.prefix_refined_output_code_obstruction.RepresentativeAddressChecks
import P_6_2.output_graph_raw_syndrome_cover_verification.Frames
import P_6_2.output_graph_raw_syndrome_cover_verification.NormalizedTargets
namespace TanukiP62.OutputGraphObstruction.CertificateData
open OutputCodeObstruction DomainInverseData
set_option maxHeartbeats 0
set_option maxRecDepth 100000

theorem representativeBlock0136_payload_checked :
  ((representativeBlock0136.toList.zip domainInverseBlock0136.toList).zipIdx).all (fun t =>
    representativePayloadCheck t.1.1 t.1.2 &&
    representativeAddressCheck (2176+t.2) (RawSyndromeCover.CertificateData.getRawFrame t.1.1.familyIndex)
      RawSyndromeCover.CertificateData.targetLengths[t.1.1.familyIndex]!
      (RawSyndromeCover.CertificateData.getNormalizedTarget t.1.1.familyIndex) t.1.1)=true := by decide +kernel
theorem representativeBlock0136_size_checked : (representativeBlock0136.size==16)=true := by decide +kernel
theorem domainInverseBlock0136_size_checked : (domainInverseBlock0136.size==16)=true := by decide +kernel
#print axioms representativeBlock0136_payload_checked

theorem representativeBlock0137_payload_checked :
  ((representativeBlock0137.toList.zip domainInverseBlock0137.toList).zipIdx).all (fun t =>
    representativePayloadCheck t.1.1 t.1.2 &&
    representativeAddressCheck (2192+t.2) (RawSyndromeCover.CertificateData.getRawFrame t.1.1.familyIndex)
      RawSyndromeCover.CertificateData.targetLengths[t.1.1.familyIndex]!
      (RawSyndromeCover.CertificateData.getNormalizedTarget t.1.1.familyIndex) t.1.1)=true := by decide +kernel
theorem representativeBlock0137_size_checked : (representativeBlock0137.size==16)=true := by decide +kernel
theorem domainInverseBlock0137_size_checked : (domainInverseBlock0137.size==16)=true := by decide +kernel
#print axioms representativeBlock0137_payload_checked

theorem representativeBlock0138_payload_checked :
  ((representativeBlock0138.toList.zip domainInverseBlock0138.toList).zipIdx).all (fun t =>
    representativePayloadCheck t.1.1 t.1.2 &&
    representativeAddressCheck (2208+t.2) (RawSyndromeCover.CertificateData.getRawFrame t.1.1.familyIndex)
      RawSyndromeCover.CertificateData.targetLengths[t.1.1.familyIndex]!
      (RawSyndromeCover.CertificateData.getNormalizedTarget t.1.1.familyIndex) t.1.1)=true := by decide +kernel
theorem representativeBlock0138_size_checked : (representativeBlock0138.size==16)=true := by decide +kernel
theorem domainInverseBlock0138_size_checked : (domainInverseBlock0138.size==16)=true := by decide +kernel
#print axioms representativeBlock0138_payload_checked

theorem representativeBlock0139_payload_checked :
  ((representativeBlock0139.toList.zip domainInverseBlock0139.toList).zipIdx).all (fun t =>
    representativePayloadCheck t.1.1 t.1.2 &&
    representativeAddressCheck (2224+t.2) (RawSyndromeCover.CertificateData.getRawFrame t.1.1.familyIndex)
      RawSyndromeCover.CertificateData.targetLengths[t.1.1.familyIndex]!
      (RawSyndromeCover.CertificateData.getNormalizedTarget t.1.1.familyIndex) t.1.1)=true := by decide +kernel
theorem representativeBlock0139_size_checked : (representativeBlock0139.size==16)=true := by decide +kernel
theorem domainInverseBlock0139_size_checked : (domainInverseBlock0139.size==16)=true := by decide +kernel
#print axioms representativeBlock0139_payload_checked

end TanukiP62.OutputGraphObstruction.CertificateData
