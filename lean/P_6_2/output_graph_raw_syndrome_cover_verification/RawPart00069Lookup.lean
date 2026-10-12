import P_6_2.output_graph_raw_syndrome_cover_verification.Frame00Part069
import P_6_2.output_graph_raw_syndrome_cover_verification.Frame00Part068
import P_6_2.output_graph_raw_syndrome_cover_verification.HierarchicalStreams

namespace TanukiP62.RawSyndromeCover.CertificateData
open Hierarchical FiniteCertificateBlocks
set_option maxHeartbeats 0
set_option maxRecDepth 100000

def rawPart00069Lookup (b : Nat) : Array RawChoiceRecord :=
  if b<32 then (if b < 16 then (if b < 8 then (if b < 4 then (if b < 2 then (if b < 1 then rawFrame00Block2208 else rawFrame00Block2209) else (if b < 3 then rawFrame00Block2210 else rawFrame00Block2211)) else (if b < 6 then (if b < 5 then rawFrame00Block2212 else rawFrame00Block2213) else (if b < 7 then rawFrame00Block2214 else rawFrame00Block2215))) else (if b < 12 then (if b < 10 then (if b < 9 then rawFrame00Block2216 else rawFrame00Block2217) else (if b < 11 then rawFrame00Block2218 else rawFrame00Block2219)) else (if b < 14 then (if b < 13 then rawFrame00Block2220 else rawFrame00Block2221) else (if b < 15 then rawFrame00Block2222 else rawFrame00Block2223)))) else (if b < 24 then (if b < 20 then (if b < 18 then (if b < 17 then rawFrame00Block2224 else rawFrame00Block2225) else (if b < 19 then rawFrame00Block2226 else rawFrame00Block2227)) else (if b < 22 then (if b < 21 then rawFrame00Block2228 else rawFrame00Block2229) else (if b < 23 then rawFrame00Block2230 else rawFrame00Block2231))) else (if b < 28 then (if b < 26 then (if b < 25 then rawFrame00Block2232 else rawFrame00Block2233) else (if b < 27 then rawFrame00Block2234 else rawFrame00Block2235)) else (if b < 30 then (if b < 29 then rawFrame00Block2236 else rawFrame00Block2237) else (if b < 31 then rawFrame00Block2238 else rawFrame00Block2239))))) else #[]
def rawPart00069Previous : Array RawChoiceRecord := rawFrame00Block2207

end TanukiP62.RawSyndromeCover.CertificateData
