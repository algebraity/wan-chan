import P_6_2.output_graph_raw_syndrome_cover_verification.Frame00Part005
import P_6_2.output_graph_raw_syndrome_cover_verification.Frame00Part004
import P_6_2.output_graph_raw_syndrome_cover_verification.HierarchicalStreams

namespace TanukiP62.RawSyndromeCover.CertificateData
open Hierarchical FiniteCertificateBlocks
set_option maxHeartbeats 0
set_option maxRecDepth 100000

def rawPart00005Lookup (b : Nat) : Array RawChoiceRecord :=
  if b<32 then (if b < 16 then (if b < 8 then (if b < 4 then (if b < 2 then (if b < 1 then rawFrame00Block0160 else rawFrame00Block0161) else (if b < 3 then rawFrame00Block0162 else rawFrame00Block0163)) else (if b < 6 then (if b < 5 then rawFrame00Block0164 else rawFrame00Block0165) else (if b < 7 then rawFrame00Block0166 else rawFrame00Block0167))) else (if b < 12 then (if b < 10 then (if b < 9 then rawFrame00Block0168 else rawFrame00Block0169) else (if b < 11 then rawFrame00Block0170 else rawFrame00Block0171)) else (if b < 14 then (if b < 13 then rawFrame00Block0172 else rawFrame00Block0173) else (if b < 15 then rawFrame00Block0174 else rawFrame00Block0175)))) else (if b < 24 then (if b < 20 then (if b < 18 then (if b < 17 then rawFrame00Block0176 else rawFrame00Block0177) else (if b < 19 then rawFrame00Block0178 else rawFrame00Block0179)) else (if b < 22 then (if b < 21 then rawFrame00Block0180 else rawFrame00Block0181) else (if b < 23 then rawFrame00Block0182 else rawFrame00Block0183))) else (if b < 28 then (if b < 26 then (if b < 25 then rawFrame00Block0184 else rawFrame00Block0185) else (if b < 27 then rawFrame00Block0186 else rawFrame00Block0187)) else (if b < 30 then (if b < 29 then rawFrame00Block0188 else rawFrame00Block0189) else (if b < 31 then rawFrame00Block0190 else rawFrame00Block0191))))) else #[]
def rawPart00005Previous : Array RawChoiceRecord := rawFrame00Block0159

end TanukiP62.RawSyndromeCover.CertificateData
