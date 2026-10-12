import P_6_2.heavy_syndrome_shape_cover.Frame02Part000

set_option maxHeartbeats 0
set_option maxRecDepth 100000

namespace TanukiP62.HeavyShapeCover.CertificateData

def heavyFrame02Block (b : Nat) : Array RawHeavyShapeRecord :=
  if b < 2 then (if b < 1 then heavyFrame02Block0000 else heavyFrame02Block0001) else #[]


end TanukiP62.HeavyShapeCover.CertificateData
