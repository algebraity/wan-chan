import P_6_2.output_graph_raw_syndrome_cover_verification.Frame01Part065
import P_6_2.output_graph_raw_syndrome_cover_verification.Frame01Part064
import P_6_2.output_graph_raw_syndrome_cover_verification.HierarchicalStreams

namespace TanukiP62.RawSyndromeCover.CertificateData
open Hierarchical FiniteCertificateBlocks
set_option maxHeartbeats 0
set_option maxRecDepth 100000

def rawPart01065Lookup (b : Nat) : Array RawChoiceRecord :=
  if b<32 then (if b < 16 then (if b < 8 then (if b < 4 then (if b < 2 then (if b < 1 then rawFrame01Block2080 else rawFrame01Block2081) else (if b < 3 then rawFrame01Block2082 else rawFrame01Block2083)) else (if b < 6 then (if b < 5 then rawFrame01Block2084 else rawFrame01Block2085) else (if b < 7 then rawFrame01Block2086 else rawFrame01Block2087))) else (if b < 12 then (if b < 10 then (if b < 9 then rawFrame01Block2088 else rawFrame01Block2089) else (if b < 11 then rawFrame01Block2090 else rawFrame01Block2091)) else (if b < 14 then (if b < 13 then rawFrame01Block2092 else rawFrame01Block2093) else (if b < 15 then rawFrame01Block2094 else rawFrame01Block2095)))) else (if b < 24 then (if b < 20 then (if b < 18 then (if b < 17 then rawFrame01Block2096 else rawFrame01Block2097) else (if b < 19 then rawFrame01Block2098 else rawFrame01Block2099)) else (if b < 22 then (if b < 21 then rawFrame01Block2100 else rawFrame01Block2101) else (if b < 23 then rawFrame01Block2102 else rawFrame01Block2103))) else (if b < 28 then (if b < 26 then (if b < 25 then rawFrame01Block2104 else rawFrame01Block2105) else (if b < 27 then rawFrame01Block2106 else rawFrame01Block2107)) else (if b < 30 then (if b < 29 then rawFrame01Block2108 else rawFrame01Block2109) else (if b < 31 then rawFrame01Block2110 else rawFrame01Block2111))))) else #[]
def rawPart01065Previous : Array RawChoiceRecord := rawFrame01Block2079

end TanukiP62.RawSyndromeCover.CertificateData
