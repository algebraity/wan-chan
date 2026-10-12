import P_6_2.output_graph_raw_syndrome_cover_verification.Frame01Part073
import P_6_2.output_graph_raw_syndrome_cover_verification.Frame01Part072
import P_6_2.output_graph_raw_syndrome_cover_verification.HierarchicalStreams

namespace TanukiP62.RawSyndromeCover.CertificateData
open Hierarchical FiniteCertificateBlocks
set_option maxHeartbeats 0
set_option maxRecDepth 100000

def rawPart01073Lookup (b : Nat) : Array RawChoiceRecord :=
  if b<32 then (if b < 16 then (if b < 8 then (if b < 4 then (if b < 2 then (if b < 1 then rawFrame01Block2336 else rawFrame01Block2337) else (if b < 3 then rawFrame01Block2338 else rawFrame01Block2339)) else (if b < 6 then (if b < 5 then rawFrame01Block2340 else rawFrame01Block2341) else (if b < 7 then rawFrame01Block2342 else rawFrame01Block2343))) else (if b < 12 then (if b < 10 then (if b < 9 then rawFrame01Block2344 else rawFrame01Block2345) else (if b < 11 then rawFrame01Block2346 else rawFrame01Block2347)) else (if b < 14 then (if b < 13 then rawFrame01Block2348 else rawFrame01Block2349) else (if b < 15 then rawFrame01Block2350 else rawFrame01Block2351)))) else (if b < 24 then (if b < 20 then (if b < 18 then (if b < 17 then rawFrame01Block2352 else rawFrame01Block2353) else (if b < 19 then rawFrame01Block2354 else rawFrame01Block2355)) else (if b < 22 then (if b < 21 then rawFrame01Block2356 else rawFrame01Block2357) else (if b < 23 then rawFrame01Block2358 else rawFrame01Block2359))) else (if b < 28 then (if b < 26 then (if b < 25 then rawFrame01Block2360 else rawFrame01Block2361) else (if b < 27 then rawFrame01Block2362 else rawFrame01Block2363)) else (if b < 30 then (if b < 29 then rawFrame01Block2364 else rawFrame01Block2365) else (if b < 31 then rawFrame01Block2366 else rawFrame01Block2367))))) else #[]
def rawPart01073Previous : Array RawChoiceRecord := rawFrame01Block2335

end TanukiP62.RawSyndromeCover.CertificateData
