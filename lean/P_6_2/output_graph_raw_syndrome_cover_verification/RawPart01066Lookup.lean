import P_6_2.output_graph_raw_syndrome_cover_verification.Frame01Part066
import P_6_2.output_graph_raw_syndrome_cover_verification.Frame01Part065
import P_6_2.output_graph_raw_syndrome_cover_verification.HierarchicalStreams

namespace TanukiP62.RawSyndromeCover.CertificateData
open Hierarchical FiniteCertificateBlocks
set_option maxHeartbeats 0
set_option maxRecDepth 100000

def rawPart01066Lookup (b : Nat) : Array RawChoiceRecord :=
  if b<32 then (if b < 16 then (if b < 8 then (if b < 4 then (if b < 2 then (if b < 1 then rawFrame01Block2112 else rawFrame01Block2113) else (if b < 3 then rawFrame01Block2114 else rawFrame01Block2115)) else (if b < 6 then (if b < 5 then rawFrame01Block2116 else rawFrame01Block2117) else (if b < 7 then rawFrame01Block2118 else rawFrame01Block2119))) else (if b < 12 then (if b < 10 then (if b < 9 then rawFrame01Block2120 else rawFrame01Block2121) else (if b < 11 then rawFrame01Block2122 else rawFrame01Block2123)) else (if b < 14 then (if b < 13 then rawFrame01Block2124 else rawFrame01Block2125) else (if b < 15 then rawFrame01Block2126 else rawFrame01Block2127)))) else (if b < 24 then (if b < 20 then (if b < 18 then (if b < 17 then rawFrame01Block2128 else rawFrame01Block2129) else (if b < 19 then rawFrame01Block2130 else rawFrame01Block2131)) else (if b < 22 then (if b < 21 then rawFrame01Block2132 else rawFrame01Block2133) else (if b < 23 then rawFrame01Block2134 else rawFrame01Block2135))) else (if b < 28 then (if b < 26 then (if b < 25 then rawFrame01Block2136 else rawFrame01Block2137) else (if b < 27 then rawFrame01Block2138 else rawFrame01Block2139)) else (if b < 30 then (if b < 29 then rawFrame01Block2140 else rawFrame01Block2141) else (if b < 31 then rawFrame01Block2142 else rawFrame01Block2143))))) else #[]
def rawPart01066Previous : Array RawChoiceRecord := rawFrame01Block2111

end TanukiP62.RawSyndromeCover.CertificateData
