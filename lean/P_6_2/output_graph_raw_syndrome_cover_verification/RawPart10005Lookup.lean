import P_6_2.output_graph_raw_syndrome_cover_verification.Frame10Part005
import P_6_2.output_graph_raw_syndrome_cover_verification.Frame10Part004
import P_6_2.output_graph_raw_syndrome_cover_verification.HierarchicalStreams

namespace TanukiP62.RawSyndromeCover.CertificateData
open Hierarchical FiniteCertificateBlocks
set_option maxHeartbeats 0
set_option maxRecDepth 100000

def rawPart10005Lookup (b : Nat) : Array RawChoiceRecord :=
  if b<32 then (if b < 16 then (if b < 8 then (if b < 4 then (if b < 2 then (if b < 1 then rawFrame10Block0160 else rawFrame10Block0161) else (if b < 3 then rawFrame10Block0162 else rawFrame10Block0163)) else (if b < 6 then (if b < 5 then rawFrame10Block0164 else rawFrame10Block0165) else (if b < 7 then rawFrame10Block0166 else rawFrame10Block0167))) else (if b < 12 then (if b < 10 then (if b < 9 then rawFrame10Block0168 else rawFrame10Block0169) else (if b < 11 then rawFrame10Block0170 else rawFrame10Block0171)) else (if b < 14 then (if b < 13 then rawFrame10Block0172 else rawFrame10Block0173) else (if b < 15 then rawFrame10Block0174 else rawFrame10Block0175)))) else (if b < 24 then (if b < 20 then (if b < 18 then (if b < 17 then rawFrame10Block0176 else rawFrame10Block0177) else (if b < 19 then rawFrame10Block0178 else rawFrame10Block0179)) else (if b < 22 then (if b < 21 then rawFrame10Block0180 else rawFrame10Block0181) else (if b < 23 then rawFrame10Block0182 else rawFrame10Block0183))) else (if b < 28 then (if b < 26 then (if b < 25 then rawFrame10Block0184 else rawFrame10Block0185) else (if b < 27 then rawFrame10Block0186 else rawFrame10Block0187)) else (if b < 30 then (if b < 29 then rawFrame10Block0188 else rawFrame10Block0189) else (if b < 31 then rawFrame10Block0190 else rawFrame10Block0191))))) else #[]
def rawPart10005Previous : Array RawChoiceRecord := rawFrame10Block0159

end TanukiP62.RawSyndromeCover.CertificateData
