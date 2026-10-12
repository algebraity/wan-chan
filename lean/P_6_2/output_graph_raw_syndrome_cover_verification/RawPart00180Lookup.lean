import P_6_2.output_graph_raw_syndrome_cover_verification.Frame00Part180
import P_6_2.output_graph_raw_syndrome_cover_verification.Frame00Part179
import P_6_2.output_graph_raw_syndrome_cover_verification.HierarchicalStreams

namespace TanukiP62.RawSyndromeCover.CertificateData
open Hierarchical FiniteCertificateBlocks
set_option maxHeartbeats 0
set_option maxRecDepth 100000

def rawPart00180Lookup (b : Nat) : Array RawChoiceRecord :=
  if b<32 then (if b < 16 then (if b < 8 then (if b < 4 then (if b < 2 then (if b < 1 then rawFrame00Block5760 else rawFrame00Block5761) else (if b < 3 then rawFrame00Block5762 else rawFrame00Block5763)) else (if b < 6 then (if b < 5 then rawFrame00Block5764 else rawFrame00Block5765) else (if b < 7 then rawFrame00Block5766 else rawFrame00Block5767))) else (if b < 12 then (if b < 10 then (if b < 9 then rawFrame00Block5768 else rawFrame00Block5769) else (if b < 11 then rawFrame00Block5770 else rawFrame00Block5771)) else (if b < 14 then (if b < 13 then rawFrame00Block5772 else rawFrame00Block5773) else (if b < 15 then rawFrame00Block5774 else rawFrame00Block5775)))) else (if b < 24 then (if b < 20 then (if b < 18 then (if b < 17 then rawFrame00Block5776 else rawFrame00Block5777) else (if b < 19 then rawFrame00Block5778 else rawFrame00Block5779)) else (if b < 22 then (if b < 21 then rawFrame00Block5780 else rawFrame00Block5781) else (if b < 23 then rawFrame00Block5782 else rawFrame00Block5783))) else (if b < 28 then (if b < 26 then (if b < 25 then rawFrame00Block5784 else rawFrame00Block5785) else (if b < 27 then rawFrame00Block5786 else rawFrame00Block5787)) else (if b < 30 then (if b < 29 then rawFrame00Block5788 else rawFrame00Block5789) else (if b < 31 then rawFrame00Block5790 else rawFrame00Block5791))))) else #[]
def rawPart00180Previous : Array RawChoiceRecord := rawFrame00Block5759

end TanukiP62.RawSyndromeCover.CertificateData
