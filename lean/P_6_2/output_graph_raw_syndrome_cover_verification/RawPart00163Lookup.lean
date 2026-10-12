import P_6_2.output_graph_raw_syndrome_cover_verification.Frame00Part163
import P_6_2.output_graph_raw_syndrome_cover_verification.Frame00Part162
import P_6_2.output_graph_raw_syndrome_cover_verification.HierarchicalStreams

namespace TanukiP62.RawSyndromeCover.CertificateData
open Hierarchical FiniteCertificateBlocks
set_option maxHeartbeats 0
set_option maxRecDepth 100000

def rawPart00163Lookup (b : Nat) : Array RawChoiceRecord :=
  if b<32 then (if b < 16 then (if b < 8 then (if b < 4 then (if b < 2 then (if b < 1 then rawFrame00Block5216 else rawFrame00Block5217) else (if b < 3 then rawFrame00Block5218 else rawFrame00Block5219)) else (if b < 6 then (if b < 5 then rawFrame00Block5220 else rawFrame00Block5221) else (if b < 7 then rawFrame00Block5222 else rawFrame00Block5223))) else (if b < 12 then (if b < 10 then (if b < 9 then rawFrame00Block5224 else rawFrame00Block5225) else (if b < 11 then rawFrame00Block5226 else rawFrame00Block5227)) else (if b < 14 then (if b < 13 then rawFrame00Block5228 else rawFrame00Block5229) else (if b < 15 then rawFrame00Block5230 else rawFrame00Block5231)))) else (if b < 24 then (if b < 20 then (if b < 18 then (if b < 17 then rawFrame00Block5232 else rawFrame00Block5233) else (if b < 19 then rawFrame00Block5234 else rawFrame00Block5235)) else (if b < 22 then (if b < 21 then rawFrame00Block5236 else rawFrame00Block5237) else (if b < 23 then rawFrame00Block5238 else rawFrame00Block5239))) else (if b < 28 then (if b < 26 then (if b < 25 then rawFrame00Block5240 else rawFrame00Block5241) else (if b < 27 then rawFrame00Block5242 else rawFrame00Block5243)) else (if b < 30 then (if b < 29 then rawFrame00Block5244 else rawFrame00Block5245) else (if b < 31 then rawFrame00Block5246 else rawFrame00Block5247))))) else #[]
def rawPart00163Previous : Array RawChoiceRecord := rawFrame00Block5215

end TanukiP62.RawSyndromeCover.CertificateData
