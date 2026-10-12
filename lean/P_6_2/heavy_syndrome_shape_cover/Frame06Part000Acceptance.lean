import P_6_2.heavy_syndrome_shape_cover.Frame06Part000
import P_6_2.heavy_syndrome_shape_cover.Checks

namespace TanukiP62.HeavyShapeCover.CertificateData
set_option maxHeartbeats 0
set_option maxRecDepth 100000

theorem heavyFrame06Block0000_checked : blockCheck true 1 heavyFrame06Block0000=true := by decide +kernel
theorem heavyFrame06Block0000_size_checked : (heavyFrame06Block0000.size == 31)=true := by decide +kernel
#print axioms heavyFrame06Block0000_checked

end TanukiP62.HeavyShapeCover.CertificateData
