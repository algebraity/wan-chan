import P_6_2.output_graph_raw_syndrome_cover_verification.Frame01Part072
import P_6_2.output_graph_raw_syndrome_cover_verification.Frame01Part071
import P_6_2.output_graph_raw_syndrome_cover_verification.HierarchicalStreams

namespace TanukiP62.RawSyndromeCover.CertificateData
open Hierarchical FiniteCertificateBlocks
set_option maxHeartbeats 0
set_option maxRecDepth 100000

def rawPart01072Lookup (b : Nat) : Array RawChoiceRecord :=
  if b<32 then (if b < 16 then (if b < 8 then (if b < 4 then (if b < 2 then (if b < 1 then rawFrame01Block2304 else rawFrame01Block2305) else (if b < 3 then rawFrame01Block2306 else rawFrame01Block2307)) else (if b < 6 then (if b < 5 then rawFrame01Block2308 else rawFrame01Block2309) else (if b < 7 then rawFrame01Block2310 else rawFrame01Block2311))) else (if b < 12 then (if b < 10 then (if b < 9 then rawFrame01Block2312 else rawFrame01Block2313) else (if b < 11 then rawFrame01Block2314 else rawFrame01Block2315)) else (if b < 14 then (if b < 13 then rawFrame01Block2316 else rawFrame01Block2317) else (if b < 15 then rawFrame01Block2318 else rawFrame01Block2319)))) else (if b < 24 then (if b < 20 then (if b < 18 then (if b < 17 then rawFrame01Block2320 else rawFrame01Block2321) else (if b < 19 then rawFrame01Block2322 else rawFrame01Block2323)) else (if b < 22 then (if b < 21 then rawFrame01Block2324 else rawFrame01Block2325) else (if b < 23 then rawFrame01Block2326 else rawFrame01Block2327))) else (if b < 28 then (if b < 26 then (if b < 25 then rawFrame01Block2328 else rawFrame01Block2329) else (if b < 27 then rawFrame01Block2330 else rawFrame01Block2331)) else (if b < 30 then (if b < 29 then rawFrame01Block2332 else rawFrame01Block2333) else (if b < 31 then rawFrame01Block2334 else rawFrame01Block2335))))) else #[]
def rawPart01072Previous : Array RawChoiceRecord := rawFrame01Block2303

end TanukiP62.RawSyndromeCover.CertificateData
