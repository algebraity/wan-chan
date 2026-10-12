import P_6_2.output_graph_raw_syndrome_cover_verification.Frame01Part074
import P_6_2.output_graph_raw_syndrome_cover_verification.Frame01Part073
import P_6_2.output_graph_raw_syndrome_cover_verification.HierarchicalStreams

namespace TanukiP62.RawSyndromeCover.CertificateData
open Hierarchical FiniteCertificateBlocks
set_option maxHeartbeats 0
set_option maxRecDepth 100000

def rawPart01074Lookup (b : Nat) : Array RawChoiceRecord :=
  if b<32 then (if b < 16 then (if b < 8 then (if b < 4 then (if b < 2 then (if b < 1 then rawFrame01Block2368 else rawFrame01Block2369) else (if b < 3 then rawFrame01Block2370 else rawFrame01Block2371)) else (if b < 6 then (if b < 5 then rawFrame01Block2372 else rawFrame01Block2373) else (if b < 7 then rawFrame01Block2374 else rawFrame01Block2375))) else (if b < 12 then (if b < 10 then (if b < 9 then rawFrame01Block2376 else rawFrame01Block2377) else (if b < 11 then rawFrame01Block2378 else rawFrame01Block2379)) else (if b < 14 then (if b < 13 then rawFrame01Block2380 else rawFrame01Block2381) else (if b < 15 then rawFrame01Block2382 else rawFrame01Block2383)))) else (if b < 24 then (if b < 20 then (if b < 18 then (if b < 17 then rawFrame01Block2384 else rawFrame01Block2385) else (if b < 19 then rawFrame01Block2386 else rawFrame01Block2387)) else (if b < 22 then (if b < 21 then rawFrame01Block2388 else rawFrame01Block2389) else (if b < 23 then rawFrame01Block2390 else rawFrame01Block2391))) else (if b < 28 then (if b < 26 then (if b < 25 then rawFrame01Block2392 else rawFrame01Block2393) else (if b < 27 then rawFrame01Block2394 else rawFrame01Block2395)) else (if b < 30 then (if b < 29 then rawFrame01Block2396 else rawFrame01Block2397) else (if b < 31 then rawFrame01Block2398 else rawFrame01Block2399))))) else #[]
def rawPart01074Previous : Array RawChoiceRecord := rawFrame01Block2367

end TanukiP62.RawSyndromeCover.CertificateData
