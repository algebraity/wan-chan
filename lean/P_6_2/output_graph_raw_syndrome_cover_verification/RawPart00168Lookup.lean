import P_6_2.output_graph_raw_syndrome_cover_verification.Frame00Part168
import P_6_2.output_graph_raw_syndrome_cover_verification.Frame00Part167
import P_6_2.output_graph_raw_syndrome_cover_verification.HierarchicalStreams

namespace TanukiP62.RawSyndromeCover.CertificateData
open Hierarchical FiniteCertificateBlocks
set_option maxHeartbeats 0
set_option maxRecDepth 100000

def rawPart00168Lookup (b : Nat) : Array RawChoiceRecord :=
  if b<32 then (if b < 16 then (if b < 8 then (if b < 4 then (if b < 2 then (if b < 1 then rawFrame00Block5376 else rawFrame00Block5377) else (if b < 3 then rawFrame00Block5378 else rawFrame00Block5379)) else (if b < 6 then (if b < 5 then rawFrame00Block5380 else rawFrame00Block5381) else (if b < 7 then rawFrame00Block5382 else rawFrame00Block5383))) else (if b < 12 then (if b < 10 then (if b < 9 then rawFrame00Block5384 else rawFrame00Block5385) else (if b < 11 then rawFrame00Block5386 else rawFrame00Block5387)) else (if b < 14 then (if b < 13 then rawFrame00Block5388 else rawFrame00Block5389) else (if b < 15 then rawFrame00Block5390 else rawFrame00Block5391)))) else (if b < 24 then (if b < 20 then (if b < 18 then (if b < 17 then rawFrame00Block5392 else rawFrame00Block5393) else (if b < 19 then rawFrame00Block5394 else rawFrame00Block5395)) else (if b < 22 then (if b < 21 then rawFrame00Block5396 else rawFrame00Block5397) else (if b < 23 then rawFrame00Block5398 else rawFrame00Block5399))) else (if b < 28 then (if b < 26 then (if b < 25 then rawFrame00Block5400 else rawFrame00Block5401) else (if b < 27 then rawFrame00Block5402 else rawFrame00Block5403)) else (if b < 30 then (if b < 29 then rawFrame00Block5404 else rawFrame00Block5405) else (if b < 31 then rawFrame00Block5406 else rawFrame00Block5407))))) else #[]
def rawPart00168Previous : Array RawChoiceRecord := rawFrame00Block5375

end TanukiP62.RawSyndromeCover.CertificateData
