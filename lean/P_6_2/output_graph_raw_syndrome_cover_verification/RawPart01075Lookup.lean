import P_6_2.output_graph_raw_syndrome_cover_verification.Frame01Part075
import P_6_2.output_graph_raw_syndrome_cover_verification.Frame01Part074
import P_6_2.output_graph_raw_syndrome_cover_verification.HierarchicalStreams

namespace TanukiP62.RawSyndromeCover.CertificateData
open Hierarchical FiniteCertificateBlocks
set_option maxHeartbeats 0
set_option maxRecDepth 100000

def rawPart01075Lookup (b : Nat) : Array RawChoiceRecord :=
  if b<32 then (if b < 16 then (if b < 8 then (if b < 4 then (if b < 2 then (if b < 1 then rawFrame01Block2400 else rawFrame01Block2401) else (if b < 3 then rawFrame01Block2402 else rawFrame01Block2403)) else (if b < 6 then (if b < 5 then rawFrame01Block2404 else rawFrame01Block2405) else (if b < 7 then rawFrame01Block2406 else rawFrame01Block2407))) else (if b < 12 then (if b < 10 then (if b < 9 then rawFrame01Block2408 else rawFrame01Block2409) else (if b < 11 then rawFrame01Block2410 else rawFrame01Block2411)) else (if b < 14 then (if b < 13 then rawFrame01Block2412 else rawFrame01Block2413) else (if b < 15 then rawFrame01Block2414 else rawFrame01Block2415)))) else (if b < 24 then (if b < 20 then (if b < 18 then (if b < 17 then rawFrame01Block2416 else rawFrame01Block2417) else (if b < 19 then rawFrame01Block2418 else rawFrame01Block2419)) else (if b < 22 then (if b < 21 then rawFrame01Block2420 else rawFrame01Block2421) else (if b < 23 then rawFrame01Block2422 else rawFrame01Block2423))) else (if b < 28 then (if b < 26 then (if b < 25 then rawFrame01Block2424 else rawFrame01Block2425) else (if b < 27 then rawFrame01Block2426 else rawFrame01Block2427)) else (if b < 30 then (if b < 29 then rawFrame01Block2428 else rawFrame01Block2429) else (if b < 31 then rawFrame01Block2430 else rawFrame01Block2431))))) else #[]
def rawPart01075Previous : Array RawChoiceRecord := rawFrame01Block2399

end TanukiP62.RawSyndromeCover.CertificateData
