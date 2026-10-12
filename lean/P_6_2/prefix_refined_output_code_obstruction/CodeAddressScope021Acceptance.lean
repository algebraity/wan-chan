import P_6_2.prefix_refined_output_code_obstruction.CodeAddressData
import P_6_2.prefix_refined_output_code_obstruction.RepresentativeDataSmall
import P_6_2.prefix_refined_output_code_obstruction.CodeAddressChecks
namespace TanukiP62.OutputGraphObstruction.CertificateData
set_option maxHeartbeats 0
set_option maxRecDepth 100000
theorem codeAddressScope021_checked : (List.range 64).all (fun i => codeAddressCheck (getCodeAddress (1344+i)) (getRepresentative (1344+i)))=true := by decide +kernel
#print axioms codeAddressScope021_checked
end TanukiP62.OutputGraphObstruction.CertificateData
