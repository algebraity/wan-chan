import P_6_2.output_graph_raw_syndrome_cover_verification.Frame01Part023
import P_6_2.output_graph_raw_syndrome_cover_verification.Frame01Part022
import P_6_2.output_graph_raw_syndrome_cover_verification.HierarchicalStreams

namespace TanukiP62.RawSyndromeCover.CertificateData
open Hierarchical FiniteCertificateBlocks
set_option maxHeartbeats 0
set_option maxRecDepth 100000

def rawPart01023Lookup (b : Nat) : Array RawChoiceRecord :=
  if b<32 then (if b < 16 then (if b < 8 then (if b < 4 then (if b < 2 then (if b < 1 then rawFrame01Block0736 else rawFrame01Block0737) else (if b < 3 then rawFrame01Block0738 else rawFrame01Block0739)) else (if b < 6 then (if b < 5 then rawFrame01Block0740 else rawFrame01Block0741) else (if b < 7 then rawFrame01Block0742 else rawFrame01Block0743))) else (if b < 12 then (if b < 10 then (if b < 9 then rawFrame01Block0744 else rawFrame01Block0745) else (if b < 11 then rawFrame01Block0746 else rawFrame01Block0747)) else (if b < 14 then (if b < 13 then rawFrame01Block0748 else rawFrame01Block0749) else (if b < 15 then rawFrame01Block0750 else rawFrame01Block0751)))) else (if b < 24 then (if b < 20 then (if b < 18 then (if b < 17 then rawFrame01Block0752 else rawFrame01Block0753) else (if b < 19 then rawFrame01Block0754 else rawFrame01Block0755)) else (if b < 22 then (if b < 21 then rawFrame01Block0756 else rawFrame01Block0757) else (if b < 23 then rawFrame01Block0758 else rawFrame01Block0759))) else (if b < 28 then (if b < 26 then (if b < 25 then rawFrame01Block0760 else rawFrame01Block0761) else (if b < 27 then rawFrame01Block0762 else rawFrame01Block0763)) else (if b < 30 then (if b < 29 then rawFrame01Block0764 else rawFrame01Block0765) else (if b < 31 then rawFrame01Block0766 else rawFrame01Block0767))))) else #[]
def rawPart01023Previous : Array RawChoiceRecord := rawFrame01Block0735

end TanukiP62.RawSyndromeCover.CertificateData
