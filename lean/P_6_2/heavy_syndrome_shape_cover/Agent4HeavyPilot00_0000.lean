import P_6_2.heavy_syndrome_shape_cover.Frame00Part000
import P_6_2.heavy_syndrome_shape_cover.Checks
namespace TanukiP62.HeavyShapeCover.Agent4Pilot
set_option maxHeartbeats 0
set_option maxRecDepth 100000
theorem frame00_block0000 : blockCheck false 0 CertificateData.heavyFrame00Block0000 = true := by decide +kernel
#print axioms frame00_block0000
end TanukiP62.HeavyShapeCover.Agent4Pilot
