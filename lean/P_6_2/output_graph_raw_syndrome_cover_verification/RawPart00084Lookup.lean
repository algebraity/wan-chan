import P_6_2.output_graph_raw_syndrome_cover_verification.Frame00Part084
import P_6_2.output_graph_raw_syndrome_cover_verification.Frame00Part083
import P_6_2.output_graph_raw_syndrome_cover_verification.HierarchicalStreams

namespace TanukiP62.RawSyndromeCover.CertificateData
open Hierarchical FiniteCertificateBlocks
set_option maxHeartbeats 0
set_option maxRecDepth 100000

def rawPart00084Lookup (b : Nat) : Array RawChoiceRecord :=
  if b<32 then (if b < 16 then (if b < 8 then (if b < 4 then (if b < 2 then (if b < 1 then rawFrame00Block2688 else rawFrame00Block2689) else (if b < 3 then rawFrame00Block2690 else rawFrame00Block2691)) else (if b < 6 then (if b < 5 then rawFrame00Block2692 else rawFrame00Block2693) else (if b < 7 then rawFrame00Block2694 else rawFrame00Block2695))) else (if b < 12 then (if b < 10 then (if b < 9 then rawFrame00Block2696 else rawFrame00Block2697) else (if b < 11 then rawFrame00Block2698 else rawFrame00Block2699)) else (if b < 14 then (if b < 13 then rawFrame00Block2700 else rawFrame00Block2701) else (if b < 15 then rawFrame00Block2702 else rawFrame00Block2703)))) else (if b < 24 then (if b < 20 then (if b < 18 then (if b < 17 then rawFrame00Block2704 else rawFrame00Block2705) else (if b < 19 then rawFrame00Block2706 else rawFrame00Block2707)) else (if b < 22 then (if b < 21 then rawFrame00Block2708 else rawFrame00Block2709) else (if b < 23 then rawFrame00Block2710 else rawFrame00Block2711))) else (if b < 28 then (if b < 26 then (if b < 25 then rawFrame00Block2712 else rawFrame00Block2713) else (if b < 27 then rawFrame00Block2714 else rawFrame00Block2715)) else (if b < 30 then (if b < 29 then rawFrame00Block2716 else rawFrame00Block2717) else (if b < 31 then rawFrame00Block2718 else rawFrame00Block2719))))) else #[]
def rawPart00084Previous : Array RawChoiceRecord := rawFrame00Block2687

end TanukiP62.RawSyndromeCover.CertificateData
