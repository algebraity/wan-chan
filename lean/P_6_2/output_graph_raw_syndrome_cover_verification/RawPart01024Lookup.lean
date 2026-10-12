import P_6_2.output_graph_raw_syndrome_cover_verification.Frame01Part024
import P_6_2.output_graph_raw_syndrome_cover_verification.Frame01Part023
import P_6_2.output_graph_raw_syndrome_cover_verification.HierarchicalStreams

namespace TanukiP62.RawSyndromeCover.CertificateData
open Hierarchical FiniteCertificateBlocks
set_option maxHeartbeats 0
set_option maxRecDepth 100000

def rawPart01024Lookup (b : Nat) : Array RawChoiceRecord :=
  if b<32 then (if b < 16 then (if b < 8 then (if b < 4 then (if b < 2 then (if b < 1 then rawFrame01Block0768 else rawFrame01Block0769) else (if b < 3 then rawFrame01Block0770 else rawFrame01Block0771)) else (if b < 6 then (if b < 5 then rawFrame01Block0772 else rawFrame01Block0773) else (if b < 7 then rawFrame01Block0774 else rawFrame01Block0775))) else (if b < 12 then (if b < 10 then (if b < 9 then rawFrame01Block0776 else rawFrame01Block0777) else (if b < 11 then rawFrame01Block0778 else rawFrame01Block0779)) else (if b < 14 then (if b < 13 then rawFrame01Block0780 else rawFrame01Block0781) else (if b < 15 then rawFrame01Block0782 else rawFrame01Block0783)))) else (if b < 24 then (if b < 20 then (if b < 18 then (if b < 17 then rawFrame01Block0784 else rawFrame01Block0785) else (if b < 19 then rawFrame01Block0786 else rawFrame01Block0787)) else (if b < 22 then (if b < 21 then rawFrame01Block0788 else rawFrame01Block0789) else (if b < 23 then rawFrame01Block0790 else rawFrame01Block0791))) else (if b < 28 then (if b < 26 then (if b < 25 then rawFrame01Block0792 else rawFrame01Block0793) else (if b < 27 then rawFrame01Block0794 else rawFrame01Block0795)) else (if b < 30 then (if b < 29 then rawFrame01Block0796 else rawFrame01Block0797) else (if b < 31 then rawFrame01Block0798 else rawFrame01Block0799))))) else #[]
def rawPart01024Previous : Array RawChoiceRecord := rawFrame01Block0767

end TanukiP62.RawSyndromeCover.CertificateData
