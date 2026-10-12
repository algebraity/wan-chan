import P_6_2.heavy_syndrome_shape_cover.Frame01Part000

set_option maxHeartbeats 0
set_option maxRecDepth 100000

namespace TanukiP62.HeavyShapeCover.CertificateData

def heavyFrame01Block (b : Nat) : Array RawHeavyShapeRecord :=
  if b < 1 then heavyFrame01Block0000 else #[]


end TanukiP62.HeavyShapeCover.CertificateData
