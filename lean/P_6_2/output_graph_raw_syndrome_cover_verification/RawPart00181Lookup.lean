import P_6_2.output_graph_raw_syndrome_cover_verification.Frame00Part181
import P_6_2.output_graph_raw_syndrome_cover_verification.Frame00Part180
import P_6_2.output_graph_raw_syndrome_cover_verification.HierarchicalStreams

namespace TanukiP62.RawSyndromeCover.CertificateData
open Hierarchical FiniteCertificateBlocks
set_option maxHeartbeats 0
set_option maxRecDepth 100000

def rawPart00181Lookup (b : Nat) : Array RawChoiceRecord :=
  if b<32 then (if b < 16 then (if b < 8 then (if b < 4 then (if b < 2 then (if b < 1 then rawFrame00Block5792 else rawFrame00Block5793) else (if b < 3 then rawFrame00Block5794 else rawFrame00Block5795)) else (if b < 6 then (if b < 5 then rawFrame00Block5796 else rawFrame00Block5797) else (if b < 7 then rawFrame00Block5798 else rawFrame00Block5799))) else (if b < 12 then (if b < 10 then (if b < 9 then rawFrame00Block5800 else rawFrame00Block5801) else (if b < 11 then rawFrame00Block5802 else rawFrame00Block5803)) else (if b < 14 then (if b < 13 then rawFrame00Block5804 else rawFrame00Block5805) else (if b < 15 then rawFrame00Block5806 else rawFrame00Block5807)))) else (if b < 24 then (if b < 20 then (if b < 18 then (if b < 17 then rawFrame00Block5808 else rawFrame00Block5809) else (if b < 19 then rawFrame00Block5810 else rawFrame00Block5811)) else (if b < 22 then (if b < 21 then rawFrame00Block5812 else rawFrame00Block5813) else (if b < 23 then rawFrame00Block5814 else rawFrame00Block5815))) else (if b < 28 then (if b < 26 then (if b < 25 then rawFrame00Block5816 else rawFrame00Block5817) else (if b < 27 then rawFrame00Block5818 else rawFrame00Block5819)) else (if b < 30 then (if b < 29 then rawFrame00Block5820 else rawFrame00Block5821) else (if b < 31 then rawFrame00Block5822 else rawFrame00Block5823))))) else #[]
def rawPart00181Previous : Array RawChoiceRecord := rawFrame00Block5791

end TanukiP62.RawSyndromeCover.CertificateData
