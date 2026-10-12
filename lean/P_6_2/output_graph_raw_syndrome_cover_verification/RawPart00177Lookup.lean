import P_6_2.output_graph_raw_syndrome_cover_verification.Frame00Part177
import P_6_2.output_graph_raw_syndrome_cover_verification.Frame00Part176
import P_6_2.output_graph_raw_syndrome_cover_verification.HierarchicalStreams

namespace TanukiP62.RawSyndromeCover.CertificateData
open Hierarchical FiniteCertificateBlocks
set_option maxHeartbeats 0
set_option maxRecDepth 100000

def rawPart00177Lookup (b : Nat) : Array RawChoiceRecord :=
  if b<32 then (if b < 16 then (if b < 8 then (if b < 4 then (if b < 2 then (if b < 1 then rawFrame00Block5664 else rawFrame00Block5665) else (if b < 3 then rawFrame00Block5666 else rawFrame00Block5667)) else (if b < 6 then (if b < 5 then rawFrame00Block5668 else rawFrame00Block5669) else (if b < 7 then rawFrame00Block5670 else rawFrame00Block5671))) else (if b < 12 then (if b < 10 then (if b < 9 then rawFrame00Block5672 else rawFrame00Block5673) else (if b < 11 then rawFrame00Block5674 else rawFrame00Block5675)) else (if b < 14 then (if b < 13 then rawFrame00Block5676 else rawFrame00Block5677) else (if b < 15 then rawFrame00Block5678 else rawFrame00Block5679)))) else (if b < 24 then (if b < 20 then (if b < 18 then (if b < 17 then rawFrame00Block5680 else rawFrame00Block5681) else (if b < 19 then rawFrame00Block5682 else rawFrame00Block5683)) else (if b < 22 then (if b < 21 then rawFrame00Block5684 else rawFrame00Block5685) else (if b < 23 then rawFrame00Block5686 else rawFrame00Block5687))) else (if b < 28 then (if b < 26 then (if b < 25 then rawFrame00Block5688 else rawFrame00Block5689) else (if b < 27 then rawFrame00Block5690 else rawFrame00Block5691)) else (if b < 30 then (if b < 29 then rawFrame00Block5692 else rawFrame00Block5693) else (if b < 31 then rawFrame00Block5694 else rawFrame00Block5695))))) else #[]
def rawPart00177Previous : Array RawChoiceRecord := rawFrame00Block5663

end TanukiP62.RawSyndromeCover.CertificateData
