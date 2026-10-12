import P_6_2.output_graph_raw_syndrome_cover_verification.Frame00Part182
import P_6_2.output_graph_raw_syndrome_cover_verification.Frame00Part181
import P_6_2.output_graph_raw_syndrome_cover_verification.HierarchicalStreams

namespace TanukiP62.RawSyndromeCover.CertificateData
open Hierarchical FiniteCertificateBlocks
set_option maxHeartbeats 0
set_option maxRecDepth 100000

def rawPart00182Lookup (b : Nat) : Array RawChoiceRecord :=
  if b<32 then (if b < 16 then (if b < 8 then (if b < 4 then (if b < 2 then (if b < 1 then rawFrame00Block5824 else rawFrame00Block5825) else (if b < 3 then rawFrame00Block5826 else rawFrame00Block5827)) else (if b < 6 then (if b < 5 then rawFrame00Block5828 else rawFrame00Block5829) else (if b < 7 then rawFrame00Block5830 else rawFrame00Block5831))) else (if b < 12 then (if b < 10 then (if b < 9 then rawFrame00Block5832 else rawFrame00Block5833) else (if b < 11 then rawFrame00Block5834 else rawFrame00Block5835)) else (if b < 14 then (if b < 13 then rawFrame00Block5836 else rawFrame00Block5837) else (if b < 15 then rawFrame00Block5838 else rawFrame00Block5839)))) else (if b < 24 then (if b < 20 then (if b < 18 then (if b < 17 then rawFrame00Block5840 else rawFrame00Block5841) else (if b < 19 then rawFrame00Block5842 else rawFrame00Block5843)) else (if b < 22 then (if b < 21 then rawFrame00Block5844 else rawFrame00Block5845) else (if b < 23 then rawFrame00Block5846 else rawFrame00Block5847))) else (if b < 28 then (if b < 26 then (if b < 25 then rawFrame00Block5848 else rawFrame00Block5849) else (if b < 27 then rawFrame00Block5850 else rawFrame00Block5851)) else (if b < 30 then (if b < 29 then rawFrame00Block5852 else rawFrame00Block5853) else (if b < 31 then rawFrame00Block5854 else rawFrame00Block5855))))) else #[]
def rawPart00182Previous : Array RawChoiceRecord := rawFrame00Block5823

end TanukiP62.RawSyndromeCover.CertificateData
