import P_6_2.heavy_syndrome_shape_cover.Frame07Part000

set_option maxHeartbeats 0
set_option maxRecDepth 100000

namespace TanukiP62.HeavyShapeCover.CertificateData

def heavyFrame07Block (b : Nat) : Array RawHeavyShapeRecord :=
  if b < 4 then (if b < 2 then (if b < 1 then heavyFrame07Block0000 else heavyFrame07Block0001) else (if b < 3 then heavyFrame07Block0002 else heavyFrame07Block0003)) else #[]


end TanukiP62.HeavyShapeCover.CertificateData
