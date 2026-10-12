import P_6_2.output_graph_raw_syndrome_cover_verification.Frame00Part161
import P_6_2.output_graph_raw_syndrome_cover_verification.Frame00Part160
import P_6_2.output_graph_raw_syndrome_cover_verification.HierarchicalStreams

namespace TanukiP62.RawSyndromeCover.CertificateData
open Hierarchical FiniteCertificateBlocks
set_option maxHeartbeats 0
set_option maxRecDepth 100000

def rawPart00161Lookup (b : Nat) : Array RawChoiceRecord :=
  if b<32 then (if b < 16 then (if b < 8 then (if b < 4 then (if b < 2 then (if b < 1 then rawFrame00Block5152 else rawFrame00Block5153) else (if b < 3 then rawFrame00Block5154 else rawFrame00Block5155)) else (if b < 6 then (if b < 5 then rawFrame00Block5156 else rawFrame00Block5157) else (if b < 7 then rawFrame00Block5158 else rawFrame00Block5159))) else (if b < 12 then (if b < 10 then (if b < 9 then rawFrame00Block5160 else rawFrame00Block5161) else (if b < 11 then rawFrame00Block5162 else rawFrame00Block5163)) else (if b < 14 then (if b < 13 then rawFrame00Block5164 else rawFrame00Block5165) else (if b < 15 then rawFrame00Block5166 else rawFrame00Block5167)))) else (if b < 24 then (if b < 20 then (if b < 18 then (if b < 17 then rawFrame00Block5168 else rawFrame00Block5169) else (if b < 19 then rawFrame00Block5170 else rawFrame00Block5171)) else (if b < 22 then (if b < 21 then rawFrame00Block5172 else rawFrame00Block5173) else (if b < 23 then rawFrame00Block5174 else rawFrame00Block5175))) else (if b < 28 then (if b < 26 then (if b < 25 then rawFrame00Block5176 else rawFrame00Block5177) else (if b < 27 then rawFrame00Block5178 else rawFrame00Block5179)) else (if b < 30 then (if b < 29 then rawFrame00Block5180 else rawFrame00Block5181) else (if b < 31 then rawFrame00Block5182 else rawFrame00Block5183))))) else #[]
def rawPart00161Previous : Array RawChoiceRecord := rawFrame00Block5151

end TanukiP62.RawSyndromeCover.CertificateData
