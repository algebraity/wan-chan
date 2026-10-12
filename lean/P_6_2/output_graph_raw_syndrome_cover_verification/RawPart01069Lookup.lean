import P_6_2.output_graph_raw_syndrome_cover_verification.Frame01Part069
import P_6_2.output_graph_raw_syndrome_cover_verification.Frame01Part068
import P_6_2.output_graph_raw_syndrome_cover_verification.HierarchicalStreams

namespace TanukiP62.RawSyndromeCover.CertificateData
open Hierarchical FiniteCertificateBlocks
set_option maxHeartbeats 0
set_option maxRecDepth 100000

def rawPart01069Lookup (b : Nat) : Array RawChoiceRecord :=
  if b<32 then (if b < 16 then (if b < 8 then (if b < 4 then (if b < 2 then (if b < 1 then rawFrame01Block2208 else rawFrame01Block2209) else (if b < 3 then rawFrame01Block2210 else rawFrame01Block2211)) else (if b < 6 then (if b < 5 then rawFrame01Block2212 else rawFrame01Block2213) else (if b < 7 then rawFrame01Block2214 else rawFrame01Block2215))) else (if b < 12 then (if b < 10 then (if b < 9 then rawFrame01Block2216 else rawFrame01Block2217) else (if b < 11 then rawFrame01Block2218 else rawFrame01Block2219)) else (if b < 14 then (if b < 13 then rawFrame01Block2220 else rawFrame01Block2221) else (if b < 15 then rawFrame01Block2222 else rawFrame01Block2223)))) else (if b < 24 then (if b < 20 then (if b < 18 then (if b < 17 then rawFrame01Block2224 else rawFrame01Block2225) else (if b < 19 then rawFrame01Block2226 else rawFrame01Block2227)) else (if b < 22 then (if b < 21 then rawFrame01Block2228 else rawFrame01Block2229) else (if b < 23 then rawFrame01Block2230 else rawFrame01Block2231))) else (if b < 28 then (if b < 26 then (if b < 25 then rawFrame01Block2232 else rawFrame01Block2233) else (if b < 27 then rawFrame01Block2234 else rawFrame01Block2235)) else (if b < 30 then (if b < 29 then rawFrame01Block2236 else rawFrame01Block2237) else (if b < 31 then rawFrame01Block2238 else rawFrame01Block2239))))) else #[]
def rawPart01069Previous : Array RawChoiceRecord := rawFrame01Block2207

end TanukiP62.RawSyndromeCover.CertificateData
