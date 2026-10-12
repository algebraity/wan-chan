import P_6_2.output_graph_raw_syndrome_cover_verification.Frame00Part167
import P_6_2.output_graph_raw_syndrome_cover_verification.Frame00Part166
import P_6_2.output_graph_raw_syndrome_cover_verification.HierarchicalStreams

namespace TanukiP62.RawSyndromeCover.CertificateData
open Hierarchical FiniteCertificateBlocks
set_option maxHeartbeats 0
set_option maxRecDepth 100000

def rawPart00167Lookup (b : Nat) : Array RawChoiceRecord :=
  if b<32 then (if b < 16 then (if b < 8 then (if b < 4 then (if b < 2 then (if b < 1 then rawFrame00Block5344 else rawFrame00Block5345) else (if b < 3 then rawFrame00Block5346 else rawFrame00Block5347)) else (if b < 6 then (if b < 5 then rawFrame00Block5348 else rawFrame00Block5349) else (if b < 7 then rawFrame00Block5350 else rawFrame00Block5351))) else (if b < 12 then (if b < 10 then (if b < 9 then rawFrame00Block5352 else rawFrame00Block5353) else (if b < 11 then rawFrame00Block5354 else rawFrame00Block5355)) else (if b < 14 then (if b < 13 then rawFrame00Block5356 else rawFrame00Block5357) else (if b < 15 then rawFrame00Block5358 else rawFrame00Block5359)))) else (if b < 24 then (if b < 20 then (if b < 18 then (if b < 17 then rawFrame00Block5360 else rawFrame00Block5361) else (if b < 19 then rawFrame00Block5362 else rawFrame00Block5363)) else (if b < 22 then (if b < 21 then rawFrame00Block5364 else rawFrame00Block5365) else (if b < 23 then rawFrame00Block5366 else rawFrame00Block5367))) else (if b < 28 then (if b < 26 then (if b < 25 then rawFrame00Block5368 else rawFrame00Block5369) else (if b < 27 then rawFrame00Block5370 else rawFrame00Block5371)) else (if b < 30 then (if b < 29 then rawFrame00Block5372 else rawFrame00Block5373) else (if b < 31 then rawFrame00Block5374 else rawFrame00Block5375))))) else #[]
def rawPart00167Previous : Array RawChoiceRecord := rawFrame00Block5343

end TanukiP62.RawSyndromeCover.CertificateData
