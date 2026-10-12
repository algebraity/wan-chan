import P_6_2.output_graph_raw_syndrome_cover_verification.Frame01Part028
import P_6_2.output_graph_raw_syndrome_cover_verification.Frame01Part027
import P_6_2.output_graph_raw_syndrome_cover_verification.HierarchicalStreams

namespace TanukiP62.RawSyndromeCover.CertificateData
open Hierarchical FiniteCertificateBlocks
set_option maxHeartbeats 0
set_option maxRecDepth 100000

def rawPart01028Lookup (b : Nat) : Array RawChoiceRecord :=
  if b<32 then (if b < 16 then (if b < 8 then (if b < 4 then (if b < 2 then (if b < 1 then rawFrame01Block0896 else rawFrame01Block0897) else (if b < 3 then rawFrame01Block0898 else rawFrame01Block0899)) else (if b < 6 then (if b < 5 then rawFrame01Block0900 else rawFrame01Block0901) else (if b < 7 then rawFrame01Block0902 else rawFrame01Block0903))) else (if b < 12 then (if b < 10 then (if b < 9 then rawFrame01Block0904 else rawFrame01Block0905) else (if b < 11 then rawFrame01Block0906 else rawFrame01Block0907)) else (if b < 14 then (if b < 13 then rawFrame01Block0908 else rawFrame01Block0909) else (if b < 15 then rawFrame01Block0910 else rawFrame01Block0911)))) else (if b < 24 then (if b < 20 then (if b < 18 then (if b < 17 then rawFrame01Block0912 else rawFrame01Block0913) else (if b < 19 then rawFrame01Block0914 else rawFrame01Block0915)) else (if b < 22 then (if b < 21 then rawFrame01Block0916 else rawFrame01Block0917) else (if b < 23 then rawFrame01Block0918 else rawFrame01Block0919))) else (if b < 28 then (if b < 26 then (if b < 25 then rawFrame01Block0920 else rawFrame01Block0921) else (if b < 27 then rawFrame01Block0922 else rawFrame01Block0923)) else (if b < 30 then (if b < 29 then rawFrame01Block0924 else rawFrame01Block0925) else (if b < 31 then rawFrame01Block0926 else rawFrame01Block0927))))) else #[]
def rawPart01028Previous : Array RawChoiceRecord := rawFrame01Block0895

end TanukiP62.RawSyndromeCover.CertificateData
