import P_6_2.output_graph_raw_syndrome_cover_verification.Frame00Part175
import P_6_2.output_graph_raw_syndrome_cover_verification.Frame00Part174
import P_6_2.output_graph_raw_syndrome_cover_verification.HierarchicalStreams

namespace TanukiP62.RawSyndromeCover.CertificateData
open Hierarchical FiniteCertificateBlocks
set_option maxHeartbeats 0
set_option maxRecDepth 100000

def rawPart00175Lookup (b : Nat) : Array RawChoiceRecord :=
  if b<32 then (if b < 16 then (if b < 8 then (if b < 4 then (if b < 2 then (if b < 1 then rawFrame00Block5600 else rawFrame00Block5601) else (if b < 3 then rawFrame00Block5602 else rawFrame00Block5603)) else (if b < 6 then (if b < 5 then rawFrame00Block5604 else rawFrame00Block5605) else (if b < 7 then rawFrame00Block5606 else rawFrame00Block5607))) else (if b < 12 then (if b < 10 then (if b < 9 then rawFrame00Block5608 else rawFrame00Block5609) else (if b < 11 then rawFrame00Block5610 else rawFrame00Block5611)) else (if b < 14 then (if b < 13 then rawFrame00Block5612 else rawFrame00Block5613) else (if b < 15 then rawFrame00Block5614 else rawFrame00Block5615)))) else (if b < 24 then (if b < 20 then (if b < 18 then (if b < 17 then rawFrame00Block5616 else rawFrame00Block5617) else (if b < 19 then rawFrame00Block5618 else rawFrame00Block5619)) else (if b < 22 then (if b < 21 then rawFrame00Block5620 else rawFrame00Block5621) else (if b < 23 then rawFrame00Block5622 else rawFrame00Block5623))) else (if b < 28 then (if b < 26 then (if b < 25 then rawFrame00Block5624 else rawFrame00Block5625) else (if b < 27 then rawFrame00Block5626 else rawFrame00Block5627)) else (if b < 30 then (if b < 29 then rawFrame00Block5628 else rawFrame00Block5629) else (if b < 31 then rawFrame00Block5630 else rawFrame00Block5631))))) else #[]
def rawPart00175Previous : Array RawChoiceRecord := rawFrame00Block5599

end TanukiP62.RawSyndromeCover.CertificateData
