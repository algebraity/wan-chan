import P_6_2.output_graph_raw_syndrome_cover_verification.Frame01Part004
import P_6_2.output_graph_raw_syndrome_cover_verification.Frame01Part003
import P_6_2.output_graph_raw_syndrome_cover_verification.HierarchicalStreams

namespace TanukiP62.RawSyndromeCover.CertificateData
open Hierarchical FiniteCertificateBlocks
set_option maxHeartbeats 0
set_option maxRecDepth 100000

def rawPart01004Lookup (b : Nat) : Array RawChoiceRecord :=
  if b<32 then (if b < 16 then (if b < 8 then (if b < 4 then (if b < 2 then (if b < 1 then rawFrame01Block0128 else rawFrame01Block0129) else (if b < 3 then rawFrame01Block0130 else rawFrame01Block0131)) else (if b < 6 then (if b < 5 then rawFrame01Block0132 else rawFrame01Block0133) else (if b < 7 then rawFrame01Block0134 else rawFrame01Block0135))) else (if b < 12 then (if b < 10 then (if b < 9 then rawFrame01Block0136 else rawFrame01Block0137) else (if b < 11 then rawFrame01Block0138 else rawFrame01Block0139)) else (if b < 14 then (if b < 13 then rawFrame01Block0140 else rawFrame01Block0141) else (if b < 15 then rawFrame01Block0142 else rawFrame01Block0143)))) else (if b < 24 then (if b < 20 then (if b < 18 then (if b < 17 then rawFrame01Block0144 else rawFrame01Block0145) else (if b < 19 then rawFrame01Block0146 else rawFrame01Block0147)) else (if b < 22 then (if b < 21 then rawFrame01Block0148 else rawFrame01Block0149) else (if b < 23 then rawFrame01Block0150 else rawFrame01Block0151))) else (if b < 28 then (if b < 26 then (if b < 25 then rawFrame01Block0152 else rawFrame01Block0153) else (if b < 27 then rawFrame01Block0154 else rawFrame01Block0155)) else (if b < 30 then (if b < 29 then rawFrame01Block0156 else rawFrame01Block0157) else (if b < 31 then rawFrame01Block0158 else rawFrame01Block0159))))) else #[]
def rawPart01004Previous : Array RawChoiceRecord := rawFrame01Block0127

end TanukiP62.RawSyndromeCover.CertificateData
