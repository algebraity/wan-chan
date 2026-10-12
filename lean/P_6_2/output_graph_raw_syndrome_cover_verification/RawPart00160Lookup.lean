import P_6_2.output_graph_raw_syndrome_cover_verification.Frame00Part160
import P_6_2.output_graph_raw_syndrome_cover_verification.Frame00Part159
import P_6_2.output_graph_raw_syndrome_cover_verification.HierarchicalStreams

namespace TanukiP62.RawSyndromeCover.CertificateData
open Hierarchical FiniteCertificateBlocks
set_option maxHeartbeats 0
set_option maxRecDepth 100000

def rawPart00160Lookup (b : Nat) : Array RawChoiceRecord :=
  if b<32 then (if b < 16 then (if b < 8 then (if b < 4 then (if b < 2 then (if b < 1 then rawFrame00Block5120 else rawFrame00Block5121) else (if b < 3 then rawFrame00Block5122 else rawFrame00Block5123)) else (if b < 6 then (if b < 5 then rawFrame00Block5124 else rawFrame00Block5125) else (if b < 7 then rawFrame00Block5126 else rawFrame00Block5127))) else (if b < 12 then (if b < 10 then (if b < 9 then rawFrame00Block5128 else rawFrame00Block5129) else (if b < 11 then rawFrame00Block5130 else rawFrame00Block5131)) else (if b < 14 then (if b < 13 then rawFrame00Block5132 else rawFrame00Block5133) else (if b < 15 then rawFrame00Block5134 else rawFrame00Block5135)))) else (if b < 24 then (if b < 20 then (if b < 18 then (if b < 17 then rawFrame00Block5136 else rawFrame00Block5137) else (if b < 19 then rawFrame00Block5138 else rawFrame00Block5139)) else (if b < 22 then (if b < 21 then rawFrame00Block5140 else rawFrame00Block5141) else (if b < 23 then rawFrame00Block5142 else rawFrame00Block5143))) else (if b < 28 then (if b < 26 then (if b < 25 then rawFrame00Block5144 else rawFrame00Block5145) else (if b < 27 then rawFrame00Block5146 else rawFrame00Block5147)) else (if b < 30 then (if b < 29 then rawFrame00Block5148 else rawFrame00Block5149) else (if b < 31 then rawFrame00Block5150 else rawFrame00Block5151))))) else #[]
def rawPart00160Previous : Array RawChoiceRecord := rawFrame00Block5119

end TanukiP62.RawSyndromeCover.CertificateData
