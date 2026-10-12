import P_6_2.heavy_syndrome_shape_cover.Frame00Part000

set_option maxHeartbeats 0
set_option maxRecDepth 100000

namespace TanukiP62.HeavyShapeCover.CertificateData

def heavyFrame00Block (b : Nat) : Array RawHeavyShapeRecord :=
  if b < 1 then heavyFrame00Block0000 else #[]


end TanukiP62.HeavyShapeCover.CertificateData
