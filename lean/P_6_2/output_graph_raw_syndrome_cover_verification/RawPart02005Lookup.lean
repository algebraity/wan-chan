import P_6_2.output_graph_raw_syndrome_cover_verification.Frame02Part005
import P_6_2.output_graph_raw_syndrome_cover_verification.Frame02Part004
import P_6_2.output_graph_raw_syndrome_cover_verification.HierarchicalStreams

namespace TanukiP62.RawSyndromeCover.CertificateData
open Hierarchical FiniteCertificateBlocks
set_option maxHeartbeats 0
set_option maxRecDepth 100000

def rawPart02005Lookup (b : Nat) : Array RawChoiceRecord :=
  if b<32 then (if b < 16 then (if b < 8 then (if b < 4 then (if b < 2 then (if b < 1 then rawFrame02Block0160 else rawFrame02Block0161) else (if b < 3 then rawFrame02Block0162 else rawFrame02Block0163)) else (if b < 6 then (if b < 5 then rawFrame02Block0164 else rawFrame02Block0165) else (if b < 7 then rawFrame02Block0166 else rawFrame02Block0167))) else (if b < 12 then (if b < 10 then (if b < 9 then rawFrame02Block0168 else rawFrame02Block0169) else (if b < 11 then rawFrame02Block0170 else rawFrame02Block0171)) else (if b < 14 then (if b < 13 then rawFrame02Block0172 else rawFrame02Block0173) else (if b < 15 then rawFrame02Block0174 else rawFrame02Block0175)))) else (if b < 24 then (if b < 20 then (if b < 18 then (if b < 17 then rawFrame02Block0176 else rawFrame02Block0177) else (if b < 19 then rawFrame02Block0178 else rawFrame02Block0179)) else (if b < 22 then (if b < 21 then rawFrame02Block0180 else rawFrame02Block0181) else (if b < 23 then rawFrame02Block0182 else rawFrame02Block0183))) else (if b < 28 then (if b < 26 then (if b < 25 then rawFrame02Block0184 else rawFrame02Block0185) else (if b < 27 then rawFrame02Block0186 else rawFrame02Block0187)) else (if b < 30 then (if b < 29 then rawFrame02Block0188 else rawFrame02Block0189) else (if b < 31 then rawFrame02Block0190 else rawFrame02Block0191))))) else #[]
def rawPart02005Previous : Array RawChoiceRecord := rawFrame02Block0159

end TanukiP62.RawSyndromeCover.CertificateData
