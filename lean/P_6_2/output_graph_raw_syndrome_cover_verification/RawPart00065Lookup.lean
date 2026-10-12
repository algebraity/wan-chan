import P_6_2.output_graph_raw_syndrome_cover_verification.Frame00Part065
import P_6_2.output_graph_raw_syndrome_cover_verification.Frame00Part064
import P_6_2.output_graph_raw_syndrome_cover_verification.HierarchicalStreams

namespace TanukiP62.RawSyndromeCover.CertificateData
open Hierarchical FiniteCertificateBlocks
set_option maxHeartbeats 0
set_option maxRecDepth 100000

def rawPart00065Lookup (b : Nat) : Array RawChoiceRecord :=
  if b<32 then (if b < 16 then (if b < 8 then (if b < 4 then (if b < 2 then (if b < 1 then rawFrame00Block2080 else rawFrame00Block2081) else (if b < 3 then rawFrame00Block2082 else rawFrame00Block2083)) else (if b < 6 then (if b < 5 then rawFrame00Block2084 else rawFrame00Block2085) else (if b < 7 then rawFrame00Block2086 else rawFrame00Block2087))) else (if b < 12 then (if b < 10 then (if b < 9 then rawFrame00Block2088 else rawFrame00Block2089) else (if b < 11 then rawFrame00Block2090 else rawFrame00Block2091)) else (if b < 14 then (if b < 13 then rawFrame00Block2092 else rawFrame00Block2093) else (if b < 15 then rawFrame00Block2094 else rawFrame00Block2095)))) else (if b < 24 then (if b < 20 then (if b < 18 then (if b < 17 then rawFrame00Block2096 else rawFrame00Block2097) else (if b < 19 then rawFrame00Block2098 else rawFrame00Block2099)) else (if b < 22 then (if b < 21 then rawFrame00Block2100 else rawFrame00Block2101) else (if b < 23 then rawFrame00Block2102 else rawFrame00Block2103))) else (if b < 28 then (if b < 26 then (if b < 25 then rawFrame00Block2104 else rawFrame00Block2105) else (if b < 27 then rawFrame00Block2106 else rawFrame00Block2107)) else (if b < 30 then (if b < 29 then rawFrame00Block2108 else rawFrame00Block2109) else (if b < 31 then rawFrame00Block2110 else rawFrame00Block2111))))) else #[]
def rawPart00065Previous : Array RawChoiceRecord := rawFrame00Block2079

end TanukiP62.RawSyndromeCover.CertificateData
