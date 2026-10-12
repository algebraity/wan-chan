import P_6_2.output_graph_raw_syndrome_cover_verification.Frame00Part159
import P_6_2.output_graph_raw_syndrome_cover_verification.Frame00Part158
import P_6_2.output_graph_raw_syndrome_cover_verification.HierarchicalStreams

namespace TanukiP62.RawSyndromeCover.CertificateData
open Hierarchical FiniteCertificateBlocks
set_option maxHeartbeats 0
set_option maxRecDepth 100000

def rawPart00159Lookup (b : Nat) : Array RawChoiceRecord :=
  if b<32 then (if b < 16 then (if b < 8 then (if b < 4 then (if b < 2 then (if b < 1 then rawFrame00Block5088 else rawFrame00Block5089) else (if b < 3 then rawFrame00Block5090 else rawFrame00Block5091)) else (if b < 6 then (if b < 5 then rawFrame00Block5092 else rawFrame00Block5093) else (if b < 7 then rawFrame00Block5094 else rawFrame00Block5095))) else (if b < 12 then (if b < 10 then (if b < 9 then rawFrame00Block5096 else rawFrame00Block5097) else (if b < 11 then rawFrame00Block5098 else rawFrame00Block5099)) else (if b < 14 then (if b < 13 then rawFrame00Block5100 else rawFrame00Block5101) else (if b < 15 then rawFrame00Block5102 else rawFrame00Block5103)))) else (if b < 24 then (if b < 20 then (if b < 18 then (if b < 17 then rawFrame00Block5104 else rawFrame00Block5105) else (if b < 19 then rawFrame00Block5106 else rawFrame00Block5107)) else (if b < 22 then (if b < 21 then rawFrame00Block5108 else rawFrame00Block5109) else (if b < 23 then rawFrame00Block5110 else rawFrame00Block5111))) else (if b < 28 then (if b < 26 then (if b < 25 then rawFrame00Block5112 else rawFrame00Block5113) else (if b < 27 then rawFrame00Block5114 else rawFrame00Block5115)) else (if b < 30 then (if b < 29 then rawFrame00Block5116 else rawFrame00Block5117) else (if b < 31 then rawFrame00Block5118 else rawFrame00Block5119))))) else #[]
def rawPart00159Previous : Array RawChoiceRecord := rawFrame00Block5087

end TanukiP62.RawSyndromeCover.CertificateData
