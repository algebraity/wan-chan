import P_6_2.output_graph_raw_syndrome_cover_verification.Frame00Part086
import P_6_2.output_graph_raw_syndrome_cover_verification.Frame00Part085
import P_6_2.output_graph_raw_syndrome_cover_verification.HierarchicalStreams

namespace TanukiP62.RawSyndromeCover.CertificateData
open Hierarchical FiniteCertificateBlocks
set_option maxHeartbeats 0
set_option maxRecDepth 100000

def rawPart00086Lookup (b : Nat) : Array RawChoiceRecord :=
  if b<32 then (if b < 16 then (if b < 8 then (if b < 4 then (if b < 2 then (if b < 1 then rawFrame00Block2752 else rawFrame00Block2753) else (if b < 3 then rawFrame00Block2754 else rawFrame00Block2755)) else (if b < 6 then (if b < 5 then rawFrame00Block2756 else rawFrame00Block2757) else (if b < 7 then rawFrame00Block2758 else rawFrame00Block2759))) else (if b < 12 then (if b < 10 then (if b < 9 then rawFrame00Block2760 else rawFrame00Block2761) else (if b < 11 then rawFrame00Block2762 else rawFrame00Block2763)) else (if b < 14 then (if b < 13 then rawFrame00Block2764 else rawFrame00Block2765) else (if b < 15 then rawFrame00Block2766 else rawFrame00Block2767)))) else (if b < 24 then (if b < 20 then (if b < 18 then (if b < 17 then rawFrame00Block2768 else rawFrame00Block2769) else (if b < 19 then rawFrame00Block2770 else rawFrame00Block2771)) else (if b < 22 then (if b < 21 then rawFrame00Block2772 else rawFrame00Block2773) else (if b < 23 then rawFrame00Block2774 else rawFrame00Block2775))) else (if b < 28 then (if b < 26 then (if b < 25 then rawFrame00Block2776 else rawFrame00Block2777) else (if b < 27 then rawFrame00Block2778 else rawFrame00Block2779)) else (if b < 30 then (if b < 29 then rawFrame00Block2780 else rawFrame00Block2781) else (if b < 31 then rawFrame00Block2782 else rawFrame00Block2783))))) else #[]
def rawPart00086Previous : Array RawChoiceRecord := rawFrame00Block2751

end TanukiP62.RawSyndromeCover.CertificateData
