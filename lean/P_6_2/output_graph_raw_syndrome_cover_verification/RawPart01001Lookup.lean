import P_6_2.output_graph_raw_syndrome_cover_verification.Frame01Part001
import P_6_2.output_graph_raw_syndrome_cover_verification.Frame01Part000
import P_6_2.output_graph_raw_syndrome_cover_verification.HierarchicalStreams

namespace TanukiP62.RawSyndromeCover.CertificateData
open Hierarchical FiniteCertificateBlocks
set_option maxHeartbeats 0
set_option maxRecDepth 100000

def rawPart01001Lookup (b : Nat) : Array RawChoiceRecord :=
  if b<32 then (if b < 16 then (if b < 8 then (if b < 4 then (if b < 2 then (if b < 1 then rawFrame01Block0032 else rawFrame01Block0033) else (if b < 3 then rawFrame01Block0034 else rawFrame01Block0035)) else (if b < 6 then (if b < 5 then rawFrame01Block0036 else rawFrame01Block0037) else (if b < 7 then rawFrame01Block0038 else rawFrame01Block0039))) else (if b < 12 then (if b < 10 then (if b < 9 then rawFrame01Block0040 else rawFrame01Block0041) else (if b < 11 then rawFrame01Block0042 else rawFrame01Block0043)) else (if b < 14 then (if b < 13 then rawFrame01Block0044 else rawFrame01Block0045) else (if b < 15 then rawFrame01Block0046 else rawFrame01Block0047)))) else (if b < 24 then (if b < 20 then (if b < 18 then (if b < 17 then rawFrame01Block0048 else rawFrame01Block0049) else (if b < 19 then rawFrame01Block0050 else rawFrame01Block0051)) else (if b < 22 then (if b < 21 then rawFrame01Block0052 else rawFrame01Block0053) else (if b < 23 then rawFrame01Block0054 else rawFrame01Block0055))) else (if b < 28 then (if b < 26 then (if b < 25 then rawFrame01Block0056 else rawFrame01Block0057) else (if b < 27 then rawFrame01Block0058 else rawFrame01Block0059)) else (if b < 30 then (if b < 29 then rawFrame01Block0060 else rawFrame01Block0061) else (if b < 31 then rawFrame01Block0062 else rawFrame01Block0063))))) else #[]
def rawPart01001Previous : Array RawChoiceRecord := rawFrame01Block0031

end TanukiP62.RawSyndromeCover.CertificateData
