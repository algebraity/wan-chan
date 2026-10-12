import P_6_2.heavy_syndrome_shape_cover.Frame03Part000

set_option maxHeartbeats 0
set_option maxRecDepth 100000

namespace TanukiP62.HeavyShapeCover.CertificateData

def heavyFrame03Block (b : Nat) : Array RawHeavyShapeRecord :=
  if b < 18 then (if b < 9 then (if b < 4 then (if b < 2 then (if b < 1 then heavyFrame03Block0000 else heavyFrame03Block0001) else (if b < 3 then heavyFrame03Block0002 else heavyFrame03Block0003)) else (if b < 6 then (if b < 5 then heavyFrame03Block0004 else heavyFrame03Block0005) else (if b < 7 then heavyFrame03Block0006 else (if b < 8 then heavyFrame03Block0007 else heavyFrame03Block0008)))) else (if b < 13 then (if b < 11 then (if b < 10 then heavyFrame03Block0009 else heavyFrame03Block0010) else (if b < 12 then heavyFrame03Block0011 else heavyFrame03Block0012)) else (if b < 15 then (if b < 14 then heavyFrame03Block0013 else heavyFrame03Block0014) else (if b < 16 then heavyFrame03Block0015 else (if b < 17 then heavyFrame03Block0016 else heavyFrame03Block0017))))) else #[]


end TanukiP62.HeavyShapeCover.CertificateData
