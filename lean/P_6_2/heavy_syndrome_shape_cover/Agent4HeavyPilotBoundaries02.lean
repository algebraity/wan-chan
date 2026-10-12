import P_6_2.heavy_syndrome_shape_cover.Frame02Part000
import P_6_2.heavy_syndrome_shape_cover.Checks
namespace TanukiP62.HeavyShapeCover.Agent4Pilot
set_option maxHeartbeats 0
set_option maxRecDepth 100000
theorem frame02_size0000 : CertificateData.heavyFrame02Block0000.size = 256 := by decide +kernel
#print axioms frame02_size0000
theorem frame02_size0001 : CertificateData.heavyFrame02Block0001.size = 209 := by decide +kernel
#print axioms frame02_size0001
theorem frame02_boundary0000 : decide (recordKey false CertificateData.heavyFrame02Block0000[CertificateData.heavyFrame02Block0000.size-1]! < recordKey false CertificateData.heavyFrame02Block0001[0]!) = true := by decide +kernel
#print axioms frame02_boundary0000
end TanukiP62.HeavyShapeCover.Agent4Pilot
