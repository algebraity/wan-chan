import P_6_2.output_graph_raw_syndrome_cover_verification.Frame00Part004
import P_6_2.output_graph_raw_syndrome_cover_verification.Frame00Part003
import P_6_2.output_graph_raw_syndrome_cover_verification.HierarchicalStreams

namespace TanukiP62.RawSyndromeCover.CertificateData
open Hierarchical FiniteCertificateBlocks
set_option maxHeartbeats 0
set_option maxRecDepth 100000

def rawPart00004Lookup (b : Nat) : Array RawChoiceRecord :=
  if b<32 then (if b < 16 then (if b < 8 then (if b < 4 then (if b < 2 then (if b < 1 then rawFrame00Block0128 else rawFrame00Block0129) else (if b < 3 then rawFrame00Block0130 else rawFrame00Block0131)) else (if b < 6 then (if b < 5 then rawFrame00Block0132 else rawFrame00Block0133) else (if b < 7 then rawFrame00Block0134 else rawFrame00Block0135))) else (if b < 12 then (if b < 10 then (if b < 9 then rawFrame00Block0136 else rawFrame00Block0137) else (if b < 11 then rawFrame00Block0138 else rawFrame00Block0139)) else (if b < 14 then (if b < 13 then rawFrame00Block0140 else rawFrame00Block0141) else (if b < 15 then rawFrame00Block0142 else rawFrame00Block0143)))) else (if b < 24 then (if b < 20 then (if b < 18 then (if b < 17 then rawFrame00Block0144 else rawFrame00Block0145) else (if b < 19 then rawFrame00Block0146 else rawFrame00Block0147)) else (if b < 22 then (if b < 21 then rawFrame00Block0148 else rawFrame00Block0149) else (if b < 23 then rawFrame00Block0150 else rawFrame00Block0151))) else (if b < 28 then (if b < 26 then (if b < 25 then rawFrame00Block0152 else rawFrame00Block0153) else (if b < 27 then rawFrame00Block0154 else rawFrame00Block0155)) else (if b < 30 then (if b < 29 then rawFrame00Block0156 else rawFrame00Block0157) else (if b < 31 then rawFrame00Block0158 else rawFrame00Block0159))))) else #[]
def rawPart00004Previous : Array RawChoiceRecord := rawFrame00Block0127

end TanukiP62.RawSyndromeCover.CertificateData
