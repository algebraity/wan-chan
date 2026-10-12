import P_6_2.output_graph_raw_syndrome_cover_verification.Frame00Part155
import P_6_2.output_graph_raw_syndrome_cover_verification.Frame00Part154
import P_6_2.output_graph_raw_syndrome_cover_verification.HierarchicalStreams

namespace TanukiP62.RawSyndromeCover.CertificateData
open Hierarchical FiniteCertificateBlocks
set_option maxHeartbeats 0
set_option maxRecDepth 100000

def rawPart00155Lookup (b : Nat) : Array RawChoiceRecord :=
  if b<32 then (if b < 16 then (if b < 8 then (if b < 4 then (if b < 2 then (if b < 1 then rawFrame00Block4960 else rawFrame00Block4961) else (if b < 3 then rawFrame00Block4962 else rawFrame00Block4963)) else (if b < 6 then (if b < 5 then rawFrame00Block4964 else rawFrame00Block4965) else (if b < 7 then rawFrame00Block4966 else rawFrame00Block4967))) else (if b < 12 then (if b < 10 then (if b < 9 then rawFrame00Block4968 else rawFrame00Block4969) else (if b < 11 then rawFrame00Block4970 else rawFrame00Block4971)) else (if b < 14 then (if b < 13 then rawFrame00Block4972 else rawFrame00Block4973) else (if b < 15 then rawFrame00Block4974 else rawFrame00Block4975)))) else (if b < 24 then (if b < 20 then (if b < 18 then (if b < 17 then rawFrame00Block4976 else rawFrame00Block4977) else (if b < 19 then rawFrame00Block4978 else rawFrame00Block4979)) else (if b < 22 then (if b < 21 then rawFrame00Block4980 else rawFrame00Block4981) else (if b < 23 then rawFrame00Block4982 else rawFrame00Block4983))) else (if b < 28 then (if b < 26 then (if b < 25 then rawFrame00Block4984 else rawFrame00Block4985) else (if b < 27 then rawFrame00Block4986 else rawFrame00Block4987)) else (if b < 30 then (if b < 29 then rawFrame00Block4988 else rawFrame00Block4989) else (if b < 31 then rawFrame00Block4990 else rawFrame00Block4991))))) else #[]
def rawPart00155Previous : Array RawChoiceRecord := rawFrame00Block4959

end TanukiP62.RawSyndromeCover.CertificateData
