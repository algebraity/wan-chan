import P_6_2.output_graph_raw_syndrome_cover_verification.Frame00Part158
import P_6_2.output_graph_raw_syndrome_cover_verification.Frame00Part157
import P_6_2.output_graph_raw_syndrome_cover_verification.HierarchicalStreams

namespace TanukiP62.RawSyndromeCover.CertificateData
open Hierarchical FiniteCertificateBlocks
set_option maxHeartbeats 0
set_option maxRecDepth 100000

def rawPart00158Lookup (b : Nat) : Array RawChoiceRecord :=
  if b<32 then (if b < 16 then (if b < 8 then (if b < 4 then (if b < 2 then (if b < 1 then rawFrame00Block5056 else rawFrame00Block5057) else (if b < 3 then rawFrame00Block5058 else rawFrame00Block5059)) else (if b < 6 then (if b < 5 then rawFrame00Block5060 else rawFrame00Block5061) else (if b < 7 then rawFrame00Block5062 else rawFrame00Block5063))) else (if b < 12 then (if b < 10 then (if b < 9 then rawFrame00Block5064 else rawFrame00Block5065) else (if b < 11 then rawFrame00Block5066 else rawFrame00Block5067)) else (if b < 14 then (if b < 13 then rawFrame00Block5068 else rawFrame00Block5069) else (if b < 15 then rawFrame00Block5070 else rawFrame00Block5071)))) else (if b < 24 then (if b < 20 then (if b < 18 then (if b < 17 then rawFrame00Block5072 else rawFrame00Block5073) else (if b < 19 then rawFrame00Block5074 else rawFrame00Block5075)) else (if b < 22 then (if b < 21 then rawFrame00Block5076 else rawFrame00Block5077) else (if b < 23 then rawFrame00Block5078 else rawFrame00Block5079))) else (if b < 28 then (if b < 26 then (if b < 25 then rawFrame00Block5080 else rawFrame00Block5081) else (if b < 27 then rawFrame00Block5082 else rawFrame00Block5083)) else (if b < 30 then (if b < 29 then rawFrame00Block5084 else rawFrame00Block5085) else (if b < 31 then rawFrame00Block5086 else rawFrame00Block5087))))) else #[]
def rawPart00158Previous : Array RawChoiceRecord := rawFrame00Block5055

end TanukiP62.RawSyndromeCover.CertificateData
