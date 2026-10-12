import P_6_2.heavy_syndrome_shape_cover.Frame03Part000
import P_6_2.heavy_syndrome_shape_cover.Checks
namespace TanukiP62.HeavyShapeCover.Agent4Pilot
set_option maxHeartbeats 0
set_option maxRecDepth 100000
theorem frame03_block0009 : blockCheck false 3 CertificateData.heavyFrame03Block0009 = true := by decide +kernel
#print axioms frame03_block0009
end TanukiP62.HeavyShapeCover.Agent4Pilot
