import P_6_2.heavy_syndrome_shape_cover.Frame02Part000
import P_6_2.heavy_syndrome_shape_cover.Checks
namespace TanukiP62.HeavyShapeCover.Agent4Pilot
set_option maxHeartbeats 0
set_option maxRecDepth 100000
theorem frame02_block0000 : blockCheck false 2 CertificateData.heavyFrame02Block0000 = true := by decide +kernel
#print axioms frame02_block0000
end TanukiP62.HeavyShapeCover.Agent4Pilot
