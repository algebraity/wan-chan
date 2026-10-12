import P_6_2.output_graph_raw_syndrome_cover_verification.Frame00Part075
import P_6_2.output_graph_raw_syndrome_cover_verification.Frame00Part074
import P_6_2.output_graph_raw_syndrome_cover_verification.HierarchicalStreams

namespace TanukiP62.RawSyndromeCover.CertificateData
open Hierarchical FiniteCertificateBlocks
set_option maxHeartbeats 0
set_option maxRecDepth 100000

def rawPart00075Lookup (b : Nat) : Array RawChoiceRecord :=
  if b<32 then (if b < 16 then (if b < 8 then (if b < 4 then (if b < 2 then (if b < 1 then rawFrame00Block2400 else rawFrame00Block2401) else (if b < 3 then rawFrame00Block2402 else rawFrame00Block2403)) else (if b < 6 then (if b < 5 then rawFrame00Block2404 else rawFrame00Block2405) else (if b < 7 then rawFrame00Block2406 else rawFrame00Block2407))) else (if b < 12 then (if b < 10 then (if b < 9 then rawFrame00Block2408 else rawFrame00Block2409) else (if b < 11 then rawFrame00Block2410 else rawFrame00Block2411)) else (if b < 14 then (if b < 13 then rawFrame00Block2412 else rawFrame00Block2413) else (if b < 15 then rawFrame00Block2414 else rawFrame00Block2415)))) else (if b < 24 then (if b < 20 then (if b < 18 then (if b < 17 then rawFrame00Block2416 else rawFrame00Block2417) else (if b < 19 then rawFrame00Block2418 else rawFrame00Block2419)) else (if b < 22 then (if b < 21 then rawFrame00Block2420 else rawFrame00Block2421) else (if b < 23 then rawFrame00Block2422 else rawFrame00Block2423))) else (if b < 28 then (if b < 26 then (if b < 25 then rawFrame00Block2424 else rawFrame00Block2425) else (if b < 27 then rawFrame00Block2426 else rawFrame00Block2427)) else (if b < 30 then (if b < 29 then rawFrame00Block2428 else rawFrame00Block2429) else (if b < 31 then rawFrame00Block2430 else rawFrame00Block2431))))) else #[]
def rawPart00075Previous : Array RawChoiceRecord := rawFrame00Block2399

end TanukiP62.RawSyndromeCover.CertificateData
