import P_6_2.output_graph_raw_syndrome_cover_verification.Frame00Part081
import P_6_2.output_graph_raw_syndrome_cover_verification.Frame00Part080
import P_6_2.output_graph_raw_syndrome_cover_verification.HierarchicalStreams

namespace TanukiP62.RawSyndromeCover.CertificateData
open Hierarchical FiniteCertificateBlocks
set_option maxHeartbeats 0
set_option maxRecDepth 100000

def rawPart00081Lookup (b : Nat) : Array RawChoiceRecord :=
  if b<32 then (if b < 16 then (if b < 8 then (if b < 4 then (if b < 2 then (if b < 1 then rawFrame00Block2592 else rawFrame00Block2593) else (if b < 3 then rawFrame00Block2594 else rawFrame00Block2595)) else (if b < 6 then (if b < 5 then rawFrame00Block2596 else rawFrame00Block2597) else (if b < 7 then rawFrame00Block2598 else rawFrame00Block2599))) else (if b < 12 then (if b < 10 then (if b < 9 then rawFrame00Block2600 else rawFrame00Block2601) else (if b < 11 then rawFrame00Block2602 else rawFrame00Block2603)) else (if b < 14 then (if b < 13 then rawFrame00Block2604 else rawFrame00Block2605) else (if b < 15 then rawFrame00Block2606 else rawFrame00Block2607)))) else (if b < 24 then (if b < 20 then (if b < 18 then (if b < 17 then rawFrame00Block2608 else rawFrame00Block2609) else (if b < 19 then rawFrame00Block2610 else rawFrame00Block2611)) else (if b < 22 then (if b < 21 then rawFrame00Block2612 else rawFrame00Block2613) else (if b < 23 then rawFrame00Block2614 else rawFrame00Block2615))) else (if b < 28 then (if b < 26 then (if b < 25 then rawFrame00Block2616 else rawFrame00Block2617) else (if b < 27 then rawFrame00Block2618 else rawFrame00Block2619)) else (if b < 30 then (if b < 29 then rawFrame00Block2620 else rawFrame00Block2621) else (if b < 31 then rawFrame00Block2622 else rawFrame00Block2623))))) else #[]
def rawPart00081Previous : Array RawChoiceRecord := rawFrame00Block2591

end TanukiP62.RawSyndromeCover.CertificateData
