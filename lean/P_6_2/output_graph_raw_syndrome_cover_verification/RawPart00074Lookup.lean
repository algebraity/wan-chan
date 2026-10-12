import P_6_2.output_graph_raw_syndrome_cover_verification.Frame00Part074
import P_6_2.output_graph_raw_syndrome_cover_verification.Frame00Part073
import P_6_2.output_graph_raw_syndrome_cover_verification.HierarchicalStreams

namespace TanukiP62.RawSyndromeCover.CertificateData
open Hierarchical FiniteCertificateBlocks
set_option maxHeartbeats 0
set_option maxRecDepth 100000

def rawPart00074Lookup (b : Nat) : Array RawChoiceRecord :=
  if b<32 then (if b < 16 then (if b < 8 then (if b < 4 then (if b < 2 then (if b < 1 then rawFrame00Block2368 else rawFrame00Block2369) else (if b < 3 then rawFrame00Block2370 else rawFrame00Block2371)) else (if b < 6 then (if b < 5 then rawFrame00Block2372 else rawFrame00Block2373) else (if b < 7 then rawFrame00Block2374 else rawFrame00Block2375))) else (if b < 12 then (if b < 10 then (if b < 9 then rawFrame00Block2376 else rawFrame00Block2377) else (if b < 11 then rawFrame00Block2378 else rawFrame00Block2379)) else (if b < 14 then (if b < 13 then rawFrame00Block2380 else rawFrame00Block2381) else (if b < 15 then rawFrame00Block2382 else rawFrame00Block2383)))) else (if b < 24 then (if b < 20 then (if b < 18 then (if b < 17 then rawFrame00Block2384 else rawFrame00Block2385) else (if b < 19 then rawFrame00Block2386 else rawFrame00Block2387)) else (if b < 22 then (if b < 21 then rawFrame00Block2388 else rawFrame00Block2389) else (if b < 23 then rawFrame00Block2390 else rawFrame00Block2391))) else (if b < 28 then (if b < 26 then (if b < 25 then rawFrame00Block2392 else rawFrame00Block2393) else (if b < 27 then rawFrame00Block2394 else rawFrame00Block2395)) else (if b < 30 then (if b < 29 then rawFrame00Block2396 else rawFrame00Block2397) else (if b < 31 then rawFrame00Block2398 else rawFrame00Block2399))))) else #[]
def rawPart00074Previous : Array RawChoiceRecord := rawFrame00Block2367

end TanukiP62.RawSyndromeCover.CertificateData
