import P_6_2.output_graph_raw_syndrome_cover_verification.Frame09Part005
import P_6_2.output_graph_raw_syndrome_cover_verification.Frame09Part004
import P_6_2.output_graph_raw_syndrome_cover_verification.HierarchicalStreams

namespace TanukiP62.RawSyndromeCover.CertificateData
open Hierarchical FiniteCertificateBlocks
set_option maxHeartbeats 0
set_option maxRecDepth 100000

def rawPart09005Lookup (b : Nat) : Array RawChoiceRecord :=
  if b<32 then (if b < 16 then (if b < 8 then (if b < 4 then (if b < 2 then (if b < 1 then rawFrame09Block0160 else rawFrame09Block0161) else (if b < 3 then rawFrame09Block0162 else rawFrame09Block0163)) else (if b < 6 then (if b < 5 then rawFrame09Block0164 else rawFrame09Block0165) else (if b < 7 then rawFrame09Block0166 else rawFrame09Block0167))) else (if b < 12 then (if b < 10 then (if b < 9 then rawFrame09Block0168 else rawFrame09Block0169) else (if b < 11 then rawFrame09Block0170 else rawFrame09Block0171)) else (if b < 14 then (if b < 13 then rawFrame09Block0172 else rawFrame09Block0173) else (if b < 15 then rawFrame09Block0174 else rawFrame09Block0175)))) else (if b < 24 then (if b < 20 then (if b < 18 then (if b < 17 then rawFrame09Block0176 else rawFrame09Block0177) else (if b < 19 then rawFrame09Block0178 else rawFrame09Block0179)) else (if b < 22 then (if b < 21 then rawFrame09Block0180 else rawFrame09Block0181) else (if b < 23 then rawFrame09Block0182 else rawFrame09Block0183))) else (if b < 28 then (if b < 26 then (if b < 25 then rawFrame09Block0184 else rawFrame09Block0185) else (if b < 27 then rawFrame09Block0186 else rawFrame09Block0187)) else (if b < 30 then (if b < 29 then rawFrame09Block0188 else rawFrame09Block0189) else (if b < 31 then rawFrame09Block0190 else rawFrame09Block0191))))) else #[]
def rawPart09005Previous : Array RawChoiceRecord := rawFrame09Block0159

end TanukiP62.RawSyndromeCover.CertificateData
