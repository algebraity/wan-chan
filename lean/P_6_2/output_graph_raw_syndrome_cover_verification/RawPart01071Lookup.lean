import P_6_2.output_graph_raw_syndrome_cover_verification.Frame01Part071
import P_6_2.output_graph_raw_syndrome_cover_verification.Frame01Part070
import P_6_2.output_graph_raw_syndrome_cover_verification.HierarchicalStreams

namespace TanukiP62.RawSyndromeCover.CertificateData
open Hierarchical FiniteCertificateBlocks
set_option maxHeartbeats 0
set_option maxRecDepth 100000

def rawPart01071Lookup (b : Nat) : Array RawChoiceRecord :=
  if b<32 then (if b < 16 then (if b < 8 then (if b < 4 then (if b < 2 then (if b < 1 then rawFrame01Block2272 else rawFrame01Block2273) else (if b < 3 then rawFrame01Block2274 else rawFrame01Block2275)) else (if b < 6 then (if b < 5 then rawFrame01Block2276 else rawFrame01Block2277) else (if b < 7 then rawFrame01Block2278 else rawFrame01Block2279))) else (if b < 12 then (if b < 10 then (if b < 9 then rawFrame01Block2280 else rawFrame01Block2281) else (if b < 11 then rawFrame01Block2282 else rawFrame01Block2283)) else (if b < 14 then (if b < 13 then rawFrame01Block2284 else rawFrame01Block2285) else (if b < 15 then rawFrame01Block2286 else rawFrame01Block2287)))) else (if b < 24 then (if b < 20 then (if b < 18 then (if b < 17 then rawFrame01Block2288 else rawFrame01Block2289) else (if b < 19 then rawFrame01Block2290 else rawFrame01Block2291)) else (if b < 22 then (if b < 21 then rawFrame01Block2292 else rawFrame01Block2293) else (if b < 23 then rawFrame01Block2294 else rawFrame01Block2295))) else (if b < 28 then (if b < 26 then (if b < 25 then rawFrame01Block2296 else rawFrame01Block2297) else (if b < 27 then rawFrame01Block2298 else rawFrame01Block2299)) else (if b < 30 then (if b < 29 then rawFrame01Block2300 else rawFrame01Block2301) else (if b < 31 then rawFrame01Block2302 else rawFrame01Block2303))))) else #[]
def rawPart01071Previous : Array RawChoiceRecord := rawFrame01Block2271

end TanukiP62.RawSyndromeCover.CertificateData
