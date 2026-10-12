import P_6_2.output_graph_raw_syndrome_cover_verification.Frame00Part024
import P_6_2.output_graph_raw_syndrome_cover_verification.Frame00Part023
import P_6_2.output_graph_raw_syndrome_cover_verification.HierarchicalStreams

namespace TanukiP62.RawSyndromeCover.CertificateData
open Hierarchical FiniteCertificateBlocks
set_option maxHeartbeats 0
set_option maxRecDepth 100000

def rawPart00024Lookup (b : Nat) : Array RawChoiceRecord :=
  if b<32 then (if b < 16 then (if b < 8 then (if b < 4 then (if b < 2 then (if b < 1 then rawFrame00Block0768 else rawFrame00Block0769) else (if b < 3 then rawFrame00Block0770 else rawFrame00Block0771)) else (if b < 6 then (if b < 5 then rawFrame00Block0772 else rawFrame00Block0773) else (if b < 7 then rawFrame00Block0774 else rawFrame00Block0775))) else (if b < 12 then (if b < 10 then (if b < 9 then rawFrame00Block0776 else rawFrame00Block0777) else (if b < 11 then rawFrame00Block0778 else rawFrame00Block0779)) else (if b < 14 then (if b < 13 then rawFrame00Block0780 else rawFrame00Block0781) else (if b < 15 then rawFrame00Block0782 else rawFrame00Block0783)))) else (if b < 24 then (if b < 20 then (if b < 18 then (if b < 17 then rawFrame00Block0784 else rawFrame00Block0785) else (if b < 19 then rawFrame00Block0786 else rawFrame00Block0787)) else (if b < 22 then (if b < 21 then rawFrame00Block0788 else rawFrame00Block0789) else (if b < 23 then rawFrame00Block0790 else rawFrame00Block0791))) else (if b < 28 then (if b < 26 then (if b < 25 then rawFrame00Block0792 else rawFrame00Block0793) else (if b < 27 then rawFrame00Block0794 else rawFrame00Block0795)) else (if b < 30 then (if b < 29 then rawFrame00Block0796 else rawFrame00Block0797) else (if b < 31 then rawFrame00Block0798 else rawFrame00Block0799))))) else #[]
def rawPart00024Previous : Array RawChoiceRecord := rawFrame00Block0767

end TanukiP62.RawSyndromeCover.CertificateData
