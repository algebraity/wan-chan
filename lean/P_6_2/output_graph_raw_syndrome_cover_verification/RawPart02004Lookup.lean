import P_6_2.output_graph_raw_syndrome_cover_verification.Frame02Part004
import P_6_2.output_graph_raw_syndrome_cover_verification.Frame02Part003
import P_6_2.output_graph_raw_syndrome_cover_verification.HierarchicalStreams

namespace TanukiP62.RawSyndromeCover.CertificateData
open Hierarchical FiniteCertificateBlocks
set_option maxHeartbeats 0
set_option maxRecDepth 100000

def rawPart02004Lookup (b : Nat) : Array RawChoiceRecord :=
  if b<32 then (if b < 16 then (if b < 8 then (if b < 4 then (if b < 2 then (if b < 1 then rawFrame02Block0128 else rawFrame02Block0129) else (if b < 3 then rawFrame02Block0130 else rawFrame02Block0131)) else (if b < 6 then (if b < 5 then rawFrame02Block0132 else rawFrame02Block0133) else (if b < 7 then rawFrame02Block0134 else rawFrame02Block0135))) else (if b < 12 then (if b < 10 then (if b < 9 then rawFrame02Block0136 else rawFrame02Block0137) else (if b < 11 then rawFrame02Block0138 else rawFrame02Block0139)) else (if b < 14 then (if b < 13 then rawFrame02Block0140 else rawFrame02Block0141) else (if b < 15 then rawFrame02Block0142 else rawFrame02Block0143)))) else (if b < 24 then (if b < 20 then (if b < 18 then (if b < 17 then rawFrame02Block0144 else rawFrame02Block0145) else (if b < 19 then rawFrame02Block0146 else rawFrame02Block0147)) else (if b < 22 then (if b < 21 then rawFrame02Block0148 else rawFrame02Block0149) else (if b < 23 then rawFrame02Block0150 else rawFrame02Block0151))) else (if b < 28 then (if b < 26 then (if b < 25 then rawFrame02Block0152 else rawFrame02Block0153) else (if b < 27 then rawFrame02Block0154 else rawFrame02Block0155)) else (if b < 30 then (if b < 29 then rawFrame02Block0156 else rawFrame02Block0157) else (if b < 31 then rawFrame02Block0158 else rawFrame02Block0159))))) else #[]
def rawPart02004Previous : Array RawChoiceRecord := rawFrame02Block0127

end TanukiP62.RawSyndromeCover.CertificateData
