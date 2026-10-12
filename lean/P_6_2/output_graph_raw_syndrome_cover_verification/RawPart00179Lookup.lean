import P_6_2.output_graph_raw_syndrome_cover_verification.Frame00Part179
import P_6_2.output_graph_raw_syndrome_cover_verification.Frame00Part178
import P_6_2.output_graph_raw_syndrome_cover_verification.HierarchicalStreams

namespace TanukiP62.RawSyndromeCover.CertificateData
open Hierarchical FiniteCertificateBlocks
set_option maxHeartbeats 0
set_option maxRecDepth 100000

def rawPart00179Lookup (b : Nat) : Array RawChoiceRecord :=
  if b<32 then (if b < 16 then (if b < 8 then (if b < 4 then (if b < 2 then (if b < 1 then rawFrame00Block5728 else rawFrame00Block5729) else (if b < 3 then rawFrame00Block5730 else rawFrame00Block5731)) else (if b < 6 then (if b < 5 then rawFrame00Block5732 else rawFrame00Block5733) else (if b < 7 then rawFrame00Block5734 else rawFrame00Block5735))) else (if b < 12 then (if b < 10 then (if b < 9 then rawFrame00Block5736 else rawFrame00Block5737) else (if b < 11 then rawFrame00Block5738 else rawFrame00Block5739)) else (if b < 14 then (if b < 13 then rawFrame00Block5740 else rawFrame00Block5741) else (if b < 15 then rawFrame00Block5742 else rawFrame00Block5743)))) else (if b < 24 then (if b < 20 then (if b < 18 then (if b < 17 then rawFrame00Block5744 else rawFrame00Block5745) else (if b < 19 then rawFrame00Block5746 else rawFrame00Block5747)) else (if b < 22 then (if b < 21 then rawFrame00Block5748 else rawFrame00Block5749) else (if b < 23 then rawFrame00Block5750 else rawFrame00Block5751))) else (if b < 28 then (if b < 26 then (if b < 25 then rawFrame00Block5752 else rawFrame00Block5753) else (if b < 27 then rawFrame00Block5754 else rawFrame00Block5755)) else (if b < 30 then (if b < 29 then rawFrame00Block5756 else rawFrame00Block5757) else (if b < 31 then rawFrame00Block5758 else rawFrame00Block5759))))) else #[]
def rawPart00179Previous : Array RawChoiceRecord := rawFrame00Block5727

end TanukiP62.RawSyndromeCover.CertificateData
