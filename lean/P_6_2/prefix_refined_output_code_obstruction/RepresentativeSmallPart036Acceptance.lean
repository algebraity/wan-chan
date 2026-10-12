import P_6_2.prefix_refined_output_code_obstruction.RepresentativeSmallPart036
import P_6_2.prefix_refined_output_code_obstruction.DomainInverseSmallPart036
import P_6_2.prefix_refined_output_code_obstruction.RepresentativeAddressChecks
import P_6_2.output_graph_raw_syndrome_cover_verification.Frames
import P_6_2.output_graph_raw_syndrome_cover_verification.NormalizedTargets
namespace TanukiP62.OutputGraphObstruction.CertificateData
open OutputCodeObstruction DomainInverseData
set_option maxHeartbeats 0
set_option maxRecDepth 100000

theorem representativeBlock0144_payload_checked :
  ((representativeBlock0144.toList.zip domainInverseBlock0144.toList).zipIdx).all (fun t =>
    representativePayloadCheck t.1.1 t.1.2 &&
    representativeAddressCheck (2304+t.2) (RawSyndromeCover.CertificateData.getRawFrame t.1.1.familyIndex)
      RawSyndromeCover.CertificateData.targetLengths[t.1.1.familyIndex]!
      (RawSyndromeCover.CertificateData.getNormalizedTarget t.1.1.familyIndex) t.1.1)=true := by decide +kernel
theorem representativeBlock0144_size_checked : (representativeBlock0144.size==16)=true := by decide +kernel
theorem domainInverseBlock0144_size_checked : (domainInverseBlock0144.size==16)=true := by decide +kernel
#print axioms representativeBlock0144_payload_checked

theorem representativeBlock0145_payload_checked :
  ((representativeBlock0145.toList.zip domainInverseBlock0145.toList).zipIdx).all (fun t =>
    representativePayloadCheck t.1.1 t.1.2 &&
    representativeAddressCheck (2320+t.2) (RawSyndromeCover.CertificateData.getRawFrame t.1.1.familyIndex)
      RawSyndromeCover.CertificateData.targetLengths[t.1.1.familyIndex]!
      (RawSyndromeCover.CertificateData.getNormalizedTarget t.1.1.familyIndex) t.1.1)=true := by decide +kernel
theorem representativeBlock0145_size_checked : (representativeBlock0145.size==16)=true := by decide +kernel
theorem domainInverseBlock0145_size_checked : (domainInverseBlock0145.size==16)=true := by decide +kernel
#print axioms representativeBlock0145_payload_checked

theorem representativeBlock0146_payload_checked :
  ((representativeBlock0146.toList.zip domainInverseBlock0146.toList).zipIdx).all (fun t =>
    representativePayloadCheck t.1.1 t.1.2 &&
    representativeAddressCheck (2336+t.2) (RawSyndromeCover.CertificateData.getRawFrame t.1.1.familyIndex)
      RawSyndromeCover.CertificateData.targetLengths[t.1.1.familyIndex]!
      (RawSyndromeCover.CertificateData.getNormalizedTarget t.1.1.familyIndex) t.1.1)=true := by decide +kernel
theorem representativeBlock0146_size_checked : (representativeBlock0146.size==16)=true := by decide +kernel
theorem domainInverseBlock0146_size_checked : (domainInverseBlock0146.size==16)=true := by decide +kernel
#print axioms representativeBlock0146_payload_checked

theorem representativeBlock0147_payload_checked :
  ((representativeBlock0147.toList.zip domainInverseBlock0147.toList).zipIdx).all (fun t =>
    representativePayloadCheck t.1.1 t.1.2 &&
    representativeAddressCheck (2352+t.2) (RawSyndromeCover.CertificateData.getRawFrame t.1.1.familyIndex)
      RawSyndromeCover.CertificateData.targetLengths[t.1.1.familyIndex]!
      (RawSyndromeCover.CertificateData.getNormalizedTarget t.1.1.familyIndex) t.1.1)=true := by decide +kernel
theorem representativeBlock0147_size_checked : (representativeBlock0147.size==16)=true := by decide +kernel
theorem domainInverseBlock0147_size_checked : (domainInverseBlock0147.size==16)=true := by decide +kernel
#print axioms representativeBlock0147_payload_checked

end TanukiP62.OutputGraphObstruction.CertificateData
