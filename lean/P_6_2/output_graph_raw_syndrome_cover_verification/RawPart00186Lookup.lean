import P_6_2.output_graph_raw_syndrome_cover_verification.Frame00Part186
import P_6_2.output_graph_raw_syndrome_cover_verification.Frame00Part185
import P_6_2.output_graph_raw_syndrome_cover_verification.HierarchicalStreams

namespace TanukiP62.RawSyndromeCover.CertificateData
open Hierarchical FiniteCertificateBlocks
set_option maxHeartbeats 0
set_option maxRecDepth 100000

def rawPart00186Lookup (b : Nat) : Array RawChoiceRecord :=
  if b<32 then (if b < 16 then (if b < 8 then (if b < 4 then (if b < 2 then (if b < 1 then rawFrame00Block5952 else rawFrame00Block5953) else (if b < 3 then rawFrame00Block5954 else rawFrame00Block5955)) else (if b < 6 then (if b < 5 then rawFrame00Block5956 else rawFrame00Block5957) else (if b < 7 then rawFrame00Block5958 else rawFrame00Block5959))) else (if b < 12 then (if b < 10 then (if b < 9 then rawFrame00Block5960 else rawFrame00Block5961) else (if b < 11 then rawFrame00Block5962 else rawFrame00Block5963)) else (if b < 14 then (if b < 13 then rawFrame00Block5964 else rawFrame00Block5965) else (if b < 15 then rawFrame00Block5966 else rawFrame00Block5967)))) else (if b < 24 then (if b < 20 then (if b < 18 then (if b < 17 then rawFrame00Block5968 else rawFrame00Block5969) else (if b < 19 then rawFrame00Block5970 else rawFrame00Block5971)) else (if b < 22 then (if b < 21 then rawFrame00Block5972 else rawFrame00Block5973) else (if b < 23 then rawFrame00Block5974 else rawFrame00Block5975))) else (if b < 28 then (if b < 26 then (if b < 25 then rawFrame00Block5976 else rawFrame00Block5977) else (if b < 27 then rawFrame00Block5978 else rawFrame00Block5979)) else (if b < 30 then (if b < 29 then rawFrame00Block5980 else rawFrame00Block5981) else (if b < 31 then rawFrame00Block5982 else rawFrame00Block5983))))) else #[]
def rawPart00186Previous : Array RawChoiceRecord := rawFrame00Block5951

end TanukiP62.RawSyndromeCover.CertificateData
