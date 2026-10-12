import P_6_2.output_graph_raw_syndrome_cover_verification.Frame00Part030
import P_6_2.output_graph_raw_syndrome_cover_verification.Frame00Part029
import P_6_2.output_graph_raw_syndrome_cover_verification.HierarchicalStreams

namespace TanukiP62.RawSyndromeCover.CertificateData
open Hierarchical FiniteCertificateBlocks
set_option maxHeartbeats 0
set_option maxRecDepth 100000

def rawPart00030Lookup (b : Nat) : Array RawChoiceRecord :=
  if b<32 then (if b < 16 then (if b < 8 then (if b < 4 then (if b < 2 then (if b < 1 then rawFrame00Block0960 else rawFrame00Block0961) else (if b < 3 then rawFrame00Block0962 else rawFrame00Block0963)) else (if b < 6 then (if b < 5 then rawFrame00Block0964 else rawFrame00Block0965) else (if b < 7 then rawFrame00Block0966 else rawFrame00Block0967))) else (if b < 12 then (if b < 10 then (if b < 9 then rawFrame00Block0968 else rawFrame00Block0969) else (if b < 11 then rawFrame00Block0970 else rawFrame00Block0971)) else (if b < 14 then (if b < 13 then rawFrame00Block0972 else rawFrame00Block0973) else (if b < 15 then rawFrame00Block0974 else rawFrame00Block0975)))) else (if b < 24 then (if b < 20 then (if b < 18 then (if b < 17 then rawFrame00Block0976 else rawFrame00Block0977) else (if b < 19 then rawFrame00Block0978 else rawFrame00Block0979)) else (if b < 22 then (if b < 21 then rawFrame00Block0980 else rawFrame00Block0981) else (if b < 23 then rawFrame00Block0982 else rawFrame00Block0983))) else (if b < 28 then (if b < 26 then (if b < 25 then rawFrame00Block0984 else rawFrame00Block0985) else (if b < 27 then rawFrame00Block0986 else rawFrame00Block0987)) else (if b < 30 then (if b < 29 then rawFrame00Block0988 else rawFrame00Block0989) else (if b < 31 then rawFrame00Block0990 else rawFrame00Block0991))))) else #[]
def rawPart00030Previous : Array RawChoiceRecord := rawFrame00Block0959

end TanukiP62.RawSyndromeCover.CertificateData
