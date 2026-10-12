import P_6_2.prefix_refined_output_code_obstruction.RepresentativeSmallPart028
import P_6_2.prefix_refined_output_code_obstruction.DomainInverseSmallPart028
import P_6_2.prefix_refined_output_code_obstruction.RepresentativeAddressChecks
import P_6_2.output_graph_raw_syndrome_cover_verification.Frames
import P_6_2.output_graph_raw_syndrome_cover_verification.NormalizedTargets
namespace TanukiP62.OutputGraphObstruction.CertificateData
open OutputCodeObstruction DomainInverseData
set_option maxHeartbeats 0
set_option maxRecDepth 100000

theorem representativeBlock0112_payload_checked :
  ((representativeBlock0112.toList.zip domainInverseBlock0112.toList).zipIdx).all (fun t =>
    representativePayloadCheck t.1.1 t.1.2 &&
    representativeAddressCheck (1792+t.2) (RawSyndromeCover.CertificateData.getRawFrame t.1.1.familyIndex)
      RawSyndromeCover.CertificateData.targetLengths[t.1.1.familyIndex]!
      (RawSyndromeCover.CertificateData.getNormalizedTarget t.1.1.familyIndex) t.1.1)=true := by decide +kernel
theorem representativeBlock0112_size_checked : (representativeBlock0112.size==16)=true := by decide +kernel
theorem domainInverseBlock0112_size_checked : (domainInverseBlock0112.size==16)=true := by decide +kernel
#print axioms representativeBlock0112_payload_checked

theorem representativeBlock0113_payload_checked :
  ((representativeBlock0113.toList.zip domainInverseBlock0113.toList).zipIdx).all (fun t =>
    representativePayloadCheck t.1.1 t.1.2 &&
    representativeAddressCheck (1808+t.2) (RawSyndromeCover.CertificateData.getRawFrame t.1.1.familyIndex)
      RawSyndromeCover.CertificateData.targetLengths[t.1.1.familyIndex]!
      (RawSyndromeCover.CertificateData.getNormalizedTarget t.1.1.familyIndex) t.1.1)=true := by decide +kernel
theorem representativeBlock0113_size_checked : (representativeBlock0113.size==16)=true := by decide +kernel
theorem domainInverseBlock0113_size_checked : (domainInverseBlock0113.size==16)=true := by decide +kernel
#print axioms representativeBlock0113_payload_checked

theorem representativeBlock0114_payload_checked :
  ((representativeBlock0114.toList.zip domainInverseBlock0114.toList).zipIdx).all (fun t =>
    representativePayloadCheck t.1.1 t.1.2 &&
    representativeAddressCheck (1824+t.2) (RawSyndromeCover.CertificateData.getRawFrame t.1.1.familyIndex)
      RawSyndromeCover.CertificateData.targetLengths[t.1.1.familyIndex]!
      (RawSyndromeCover.CertificateData.getNormalizedTarget t.1.1.familyIndex) t.1.1)=true := by decide +kernel
theorem representativeBlock0114_size_checked : (representativeBlock0114.size==16)=true := by decide +kernel
theorem domainInverseBlock0114_size_checked : (domainInverseBlock0114.size==16)=true := by decide +kernel
#print axioms representativeBlock0114_payload_checked

theorem representativeBlock0115_payload_checked :
  ((representativeBlock0115.toList.zip domainInverseBlock0115.toList).zipIdx).all (fun t =>
    representativePayloadCheck t.1.1 t.1.2 &&
    representativeAddressCheck (1840+t.2) (RawSyndromeCover.CertificateData.getRawFrame t.1.1.familyIndex)
      RawSyndromeCover.CertificateData.targetLengths[t.1.1.familyIndex]!
      (RawSyndromeCover.CertificateData.getNormalizedTarget t.1.1.familyIndex) t.1.1)=true := by decide +kernel
theorem representativeBlock0115_size_checked : (representativeBlock0115.size==16)=true := by decide +kernel
theorem domainInverseBlock0115_size_checked : (domainInverseBlock0115.size==16)=true := by decide +kernel
#print axioms representativeBlock0115_payload_checked

end TanukiP62.OutputGraphObstruction.CertificateData
