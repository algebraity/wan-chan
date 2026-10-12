import P_6_2.prefix_refined_output_code_obstruction.RepresentativeSmallPart037
import P_6_2.prefix_refined_output_code_obstruction.DomainInverseSmallPart037
import P_6_2.prefix_refined_output_code_obstruction.RepresentativeAddressChecks
import P_6_2.output_graph_raw_syndrome_cover_verification.Frames
import P_6_2.output_graph_raw_syndrome_cover_verification.NormalizedTargets
namespace TanukiP62.OutputGraphObstruction.CertificateData
open OutputCodeObstruction DomainInverseData
set_option maxHeartbeats 0
set_option maxRecDepth 100000

theorem representativeBlock0148_payload_checked :
  ((representativeBlock0148.toList.zip domainInverseBlock0148.toList).zipIdx).all (fun t =>
    representativePayloadCheck t.1.1 t.1.2 &&
    representativeAddressCheck (2368+t.2) (RawSyndromeCover.CertificateData.getRawFrame t.1.1.familyIndex)
      RawSyndromeCover.CertificateData.targetLengths[t.1.1.familyIndex]!
      (RawSyndromeCover.CertificateData.getNormalizedTarget t.1.1.familyIndex) t.1.1)=true := by decide +kernel
theorem representativeBlock0148_size_checked : (representativeBlock0148.size==16)=true := by decide +kernel
theorem domainInverseBlock0148_size_checked : (domainInverseBlock0148.size==16)=true := by decide +kernel
#print axioms representativeBlock0148_payload_checked

theorem representativeBlock0149_payload_checked :
  ((representativeBlock0149.toList.zip domainInverseBlock0149.toList).zipIdx).all (fun t =>
    representativePayloadCheck t.1.1 t.1.2 &&
    representativeAddressCheck (2384+t.2) (RawSyndromeCover.CertificateData.getRawFrame t.1.1.familyIndex)
      RawSyndromeCover.CertificateData.targetLengths[t.1.1.familyIndex]!
      (RawSyndromeCover.CertificateData.getNormalizedTarget t.1.1.familyIndex) t.1.1)=true := by decide +kernel
theorem representativeBlock0149_size_checked : (representativeBlock0149.size==16)=true := by decide +kernel
theorem domainInverseBlock0149_size_checked : (domainInverseBlock0149.size==16)=true := by decide +kernel
#print axioms representativeBlock0149_payload_checked

theorem representativeBlock0150_payload_checked :
  ((representativeBlock0150.toList.zip domainInverseBlock0150.toList).zipIdx).all (fun t =>
    representativePayloadCheck t.1.1 t.1.2 &&
    representativeAddressCheck (2400+t.2) (RawSyndromeCover.CertificateData.getRawFrame t.1.1.familyIndex)
      RawSyndromeCover.CertificateData.targetLengths[t.1.1.familyIndex]!
      (RawSyndromeCover.CertificateData.getNormalizedTarget t.1.1.familyIndex) t.1.1)=true := by decide +kernel
theorem representativeBlock0150_size_checked : (representativeBlock0150.size==16)=true := by decide +kernel
theorem domainInverseBlock0150_size_checked : (domainInverseBlock0150.size==16)=true := by decide +kernel
#print axioms representativeBlock0150_payload_checked

theorem representativeBlock0151_payload_checked :
  ((representativeBlock0151.toList.zip domainInverseBlock0151.toList).zipIdx).all (fun t =>
    representativePayloadCheck t.1.1 t.1.2 &&
    representativeAddressCheck (2416+t.2) (RawSyndromeCover.CertificateData.getRawFrame t.1.1.familyIndex)
      RawSyndromeCover.CertificateData.targetLengths[t.1.1.familyIndex]!
      (RawSyndromeCover.CertificateData.getNormalizedTarget t.1.1.familyIndex) t.1.1)=true := by decide +kernel
theorem representativeBlock0151_size_checked : (representativeBlock0151.size==15)=true := by decide +kernel
theorem domainInverseBlock0151_size_checked : (domainInverseBlock0151.size==15)=true := by decide +kernel
#print axioms representativeBlock0151_payload_checked

end TanukiP62.OutputGraphObstruction.CertificateData
