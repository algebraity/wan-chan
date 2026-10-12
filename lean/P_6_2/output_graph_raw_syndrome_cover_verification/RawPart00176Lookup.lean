import P_6_2.output_graph_raw_syndrome_cover_verification.Frame00Part176
import P_6_2.output_graph_raw_syndrome_cover_verification.Frame00Part175
import P_6_2.output_graph_raw_syndrome_cover_verification.HierarchicalStreams

namespace TanukiP62.RawSyndromeCover.CertificateData
open Hierarchical FiniteCertificateBlocks
set_option maxHeartbeats 0
set_option maxRecDepth 100000

def rawPart00176Lookup (b : Nat) : Array RawChoiceRecord :=
  if b<32 then (if b < 16 then (if b < 8 then (if b < 4 then (if b < 2 then (if b < 1 then rawFrame00Block5632 else rawFrame00Block5633) else (if b < 3 then rawFrame00Block5634 else rawFrame00Block5635)) else (if b < 6 then (if b < 5 then rawFrame00Block5636 else rawFrame00Block5637) else (if b < 7 then rawFrame00Block5638 else rawFrame00Block5639))) else (if b < 12 then (if b < 10 then (if b < 9 then rawFrame00Block5640 else rawFrame00Block5641) else (if b < 11 then rawFrame00Block5642 else rawFrame00Block5643)) else (if b < 14 then (if b < 13 then rawFrame00Block5644 else rawFrame00Block5645) else (if b < 15 then rawFrame00Block5646 else rawFrame00Block5647)))) else (if b < 24 then (if b < 20 then (if b < 18 then (if b < 17 then rawFrame00Block5648 else rawFrame00Block5649) else (if b < 19 then rawFrame00Block5650 else rawFrame00Block5651)) else (if b < 22 then (if b < 21 then rawFrame00Block5652 else rawFrame00Block5653) else (if b < 23 then rawFrame00Block5654 else rawFrame00Block5655))) else (if b < 28 then (if b < 26 then (if b < 25 then rawFrame00Block5656 else rawFrame00Block5657) else (if b < 27 then rawFrame00Block5658 else rawFrame00Block5659)) else (if b < 30 then (if b < 29 then rawFrame00Block5660 else rawFrame00Block5661) else (if b < 31 then rawFrame00Block5662 else rawFrame00Block5663))))) else #[]
def rawPart00176Previous : Array RawChoiceRecord := rawFrame00Block5631

end TanukiP62.RawSyndromeCover.CertificateData
