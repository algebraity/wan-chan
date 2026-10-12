import P_6_2.prefix_refined_output_code_obstruction.RepresentativeSmallPart006
import P_6_2.prefix_refined_output_code_obstruction.DomainInverseSmallPart006
import P_6_2.prefix_refined_output_code_obstruction.RepresentativeAddressChecks
import P_6_2.output_graph_raw_syndrome_cover_verification.Frames
import P_6_2.output_graph_raw_syndrome_cover_verification.NormalizedTargets
namespace TanukiP62.OutputGraphObstruction.CertificateData
open OutputCodeObstruction DomainInverseData
set_option maxHeartbeats 0
set_option maxRecDepth 100000

theorem representativeBlock0024_payload_checked :
  ((representativeBlock0024.toList.zip domainInverseBlock0024.toList).zipIdx).all (fun t =>
    representativePayloadCheck t.1.1 t.1.2 &&
    representativeAddressCheck (384+t.2) (RawSyndromeCover.CertificateData.getRawFrame t.1.1.familyIndex)
      RawSyndromeCover.CertificateData.targetLengths[t.1.1.familyIndex]!
      (RawSyndromeCover.CertificateData.getNormalizedTarget t.1.1.familyIndex) t.1.1)=true := by decide +kernel
theorem representativeBlock0024_size_checked : (representativeBlock0024.size==16)=true := by decide +kernel
theorem domainInverseBlock0024_size_checked : (domainInverseBlock0024.size==16)=true := by decide +kernel
#print axioms representativeBlock0024_payload_checked

theorem representativeBlock0025_payload_checked :
  ((representativeBlock0025.toList.zip domainInverseBlock0025.toList).zipIdx).all (fun t =>
    representativePayloadCheck t.1.1 t.1.2 &&
    representativeAddressCheck (400+t.2) (RawSyndromeCover.CertificateData.getRawFrame t.1.1.familyIndex)
      RawSyndromeCover.CertificateData.targetLengths[t.1.1.familyIndex]!
      (RawSyndromeCover.CertificateData.getNormalizedTarget t.1.1.familyIndex) t.1.1)=true := by decide +kernel
theorem representativeBlock0025_size_checked : (representativeBlock0025.size==16)=true := by decide +kernel
theorem domainInverseBlock0025_size_checked : (domainInverseBlock0025.size==16)=true := by decide +kernel
#print axioms representativeBlock0025_payload_checked

theorem representativeBlock0026_payload_checked :
  ((representativeBlock0026.toList.zip domainInverseBlock0026.toList).zipIdx).all (fun t =>
    representativePayloadCheck t.1.1 t.1.2 &&
    representativeAddressCheck (416+t.2) (RawSyndromeCover.CertificateData.getRawFrame t.1.1.familyIndex)
      RawSyndromeCover.CertificateData.targetLengths[t.1.1.familyIndex]!
      (RawSyndromeCover.CertificateData.getNormalizedTarget t.1.1.familyIndex) t.1.1)=true := by decide +kernel
theorem representativeBlock0026_size_checked : (representativeBlock0026.size==16)=true := by decide +kernel
theorem domainInverseBlock0026_size_checked : (domainInverseBlock0026.size==16)=true := by decide +kernel
#print axioms representativeBlock0026_payload_checked

theorem representativeBlock0027_payload_checked :
  ((representativeBlock0027.toList.zip domainInverseBlock0027.toList).zipIdx).all (fun t =>
    representativePayloadCheck t.1.1 t.1.2 &&
    representativeAddressCheck (432+t.2) (RawSyndromeCover.CertificateData.getRawFrame t.1.1.familyIndex)
      RawSyndromeCover.CertificateData.targetLengths[t.1.1.familyIndex]!
      (RawSyndromeCover.CertificateData.getNormalizedTarget t.1.1.familyIndex) t.1.1)=true := by decide +kernel
theorem representativeBlock0027_size_checked : (representativeBlock0027.size==16)=true := by decide +kernel
theorem domainInverseBlock0027_size_checked : (domainInverseBlock0027.size==16)=true := by decide +kernel
#print axioms representativeBlock0027_payload_checked

end TanukiP62.OutputGraphObstruction.CertificateData
