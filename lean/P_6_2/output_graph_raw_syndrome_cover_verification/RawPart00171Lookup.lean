import P_6_2.output_graph_raw_syndrome_cover_verification.Frame00Part171
import P_6_2.output_graph_raw_syndrome_cover_verification.Frame00Part170
import P_6_2.output_graph_raw_syndrome_cover_verification.HierarchicalStreams

namespace TanukiP62.RawSyndromeCover.CertificateData
open Hierarchical FiniteCertificateBlocks
set_option maxHeartbeats 0
set_option maxRecDepth 100000

def rawPart00171Lookup (b : Nat) : Array RawChoiceRecord :=
  if b<32 then (if b < 16 then (if b < 8 then (if b < 4 then (if b < 2 then (if b < 1 then rawFrame00Block5472 else rawFrame00Block5473) else (if b < 3 then rawFrame00Block5474 else rawFrame00Block5475)) else (if b < 6 then (if b < 5 then rawFrame00Block5476 else rawFrame00Block5477) else (if b < 7 then rawFrame00Block5478 else rawFrame00Block5479))) else (if b < 12 then (if b < 10 then (if b < 9 then rawFrame00Block5480 else rawFrame00Block5481) else (if b < 11 then rawFrame00Block5482 else rawFrame00Block5483)) else (if b < 14 then (if b < 13 then rawFrame00Block5484 else rawFrame00Block5485) else (if b < 15 then rawFrame00Block5486 else rawFrame00Block5487)))) else (if b < 24 then (if b < 20 then (if b < 18 then (if b < 17 then rawFrame00Block5488 else rawFrame00Block5489) else (if b < 19 then rawFrame00Block5490 else rawFrame00Block5491)) else (if b < 22 then (if b < 21 then rawFrame00Block5492 else rawFrame00Block5493) else (if b < 23 then rawFrame00Block5494 else rawFrame00Block5495))) else (if b < 28 then (if b < 26 then (if b < 25 then rawFrame00Block5496 else rawFrame00Block5497) else (if b < 27 then rawFrame00Block5498 else rawFrame00Block5499)) else (if b < 30 then (if b < 29 then rawFrame00Block5500 else rawFrame00Block5501) else (if b < 31 then rawFrame00Block5502 else rawFrame00Block5503))))) else #[]
def rawPart00171Previous : Array RawChoiceRecord := rawFrame00Block5471

end TanukiP62.RawSyndromeCover.CertificateData
