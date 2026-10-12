import P_6_2.prefix_refined_output_code_obstruction.RepresentativeSmallPart013
import P_6_2.prefix_refined_output_code_obstruction.DomainInverseSmallPart013
import P_6_2.prefix_refined_output_code_obstruction.RepresentativeAddressChecks
import P_6_2.output_graph_raw_syndrome_cover_verification.Frames
import P_6_2.output_graph_raw_syndrome_cover_verification.NormalizedTargets
namespace TanukiP62.OutputGraphObstruction.CertificateData
open OutputCodeObstruction DomainInverseData
set_option maxHeartbeats 0
set_option maxRecDepth 100000

theorem representativeBlock0052_payload_checked :
  ((representativeBlock0052.toList.zip domainInverseBlock0052.toList).zipIdx).all (fun t =>
    representativePayloadCheck t.1.1 t.1.2 &&
    representativeAddressCheck (832+t.2) (RawSyndromeCover.CertificateData.getRawFrame t.1.1.familyIndex)
      RawSyndromeCover.CertificateData.targetLengths[t.1.1.familyIndex]!
      (RawSyndromeCover.CertificateData.getNormalizedTarget t.1.1.familyIndex) t.1.1)=true := by decide +kernel
theorem representativeBlock0052_size_checked : (representativeBlock0052.size==16)=true := by decide +kernel
theorem domainInverseBlock0052_size_checked : (domainInverseBlock0052.size==16)=true := by decide +kernel
#print axioms representativeBlock0052_payload_checked

theorem representativeBlock0053_payload_checked :
  ((representativeBlock0053.toList.zip domainInverseBlock0053.toList).zipIdx).all (fun t =>
    representativePayloadCheck t.1.1 t.1.2 &&
    representativeAddressCheck (848+t.2) (RawSyndromeCover.CertificateData.getRawFrame t.1.1.familyIndex)
      RawSyndromeCover.CertificateData.targetLengths[t.1.1.familyIndex]!
      (RawSyndromeCover.CertificateData.getNormalizedTarget t.1.1.familyIndex) t.1.1)=true := by decide +kernel
theorem representativeBlock0053_size_checked : (representativeBlock0053.size==16)=true := by decide +kernel
theorem domainInverseBlock0053_size_checked : (domainInverseBlock0053.size==16)=true := by decide +kernel
#print axioms representativeBlock0053_payload_checked

theorem representativeBlock0054_payload_checked :
  ((representativeBlock0054.toList.zip domainInverseBlock0054.toList).zipIdx).all (fun t =>
    representativePayloadCheck t.1.1 t.1.2 &&
    representativeAddressCheck (864+t.2) (RawSyndromeCover.CertificateData.getRawFrame t.1.1.familyIndex)
      RawSyndromeCover.CertificateData.targetLengths[t.1.1.familyIndex]!
      (RawSyndromeCover.CertificateData.getNormalizedTarget t.1.1.familyIndex) t.1.1)=true := by decide +kernel
theorem representativeBlock0054_size_checked : (representativeBlock0054.size==16)=true := by decide +kernel
theorem domainInverseBlock0054_size_checked : (domainInverseBlock0054.size==16)=true := by decide +kernel
#print axioms representativeBlock0054_payload_checked

theorem representativeBlock0055_payload_checked :
  ((representativeBlock0055.toList.zip domainInverseBlock0055.toList).zipIdx).all (fun t =>
    representativePayloadCheck t.1.1 t.1.2 &&
    representativeAddressCheck (880+t.2) (RawSyndromeCover.CertificateData.getRawFrame t.1.1.familyIndex)
      RawSyndromeCover.CertificateData.targetLengths[t.1.1.familyIndex]!
      (RawSyndromeCover.CertificateData.getNormalizedTarget t.1.1.familyIndex) t.1.1)=true := by decide +kernel
theorem representativeBlock0055_size_checked : (representativeBlock0055.size==16)=true := by decide +kernel
theorem domainInverseBlock0055_size_checked : (domainInverseBlock0055.size==16)=true := by decide +kernel
#print axioms representativeBlock0055_payload_checked

end TanukiP62.OutputGraphObstruction.CertificateData
