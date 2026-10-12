import P_6_2.output_graph_raw_syndrome_cover_verification.Frame09Part004
import P_6_2.output_graph_raw_syndrome_cover_verification.Frame09Part003
import P_6_2.output_graph_raw_syndrome_cover_verification.HierarchicalStreams

namespace TanukiP62.RawSyndromeCover.CertificateData
open Hierarchical FiniteCertificateBlocks
set_option maxHeartbeats 0
set_option maxRecDepth 100000

def rawPart09004Lookup (b : Nat) : Array RawChoiceRecord :=
  if b<32 then (if b < 16 then (if b < 8 then (if b < 4 then (if b < 2 then (if b < 1 then rawFrame09Block0128 else rawFrame09Block0129) else (if b < 3 then rawFrame09Block0130 else rawFrame09Block0131)) else (if b < 6 then (if b < 5 then rawFrame09Block0132 else rawFrame09Block0133) else (if b < 7 then rawFrame09Block0134 else rawFrame09Block0135))) else (if b < 12 then (if b < 10 then (if b < 9 then rawFrame09Block0136 else rawFrame09Block0137) else (if b < 11 then rawFrame09Block0138 else rawFrame09Block0139)) else (if b < 14 then (if b < 13 then rawFrame09Block0140 else rawFrame09Block0141) else (if b < 15 then rawFrame09Block0142 else rawFrame09Block0143)))) else (if b < 24 then (if b < 20 then (if b < 18 then (if b < 17 then rawFrame09Block0144 else rawFrame09Block0145) else (if b < 19 then rawFrame09Block0146 else rawFrame09Block0147)) else (if b < 22 then (if b < 21 then rawFrame09Block0148 else rawFrame09Block0149) else (if b < 23 then rawFrame09Block0150 else rawFrame09Block0151))) else (if b < 28 then (if b < 26 then (if b < 25 then rawFrame09Block0152 else rawFrame09Block0153) else (if b < 27 then rawFrame09Block0154 else rawFrame09Block0155)) else (if b < 30 then (if b < 29 then rawFrame09Block0156 else rawFrame09Block0157) else (if b < 31 then rawFrame09Block0158 else rawFrame09Block0159))))) else #[]
def rawPart09004Previous : Array RawChoiceRecord := rawFrame09Block0127

end TanukiP62.RawSyndromeCover.CertificateData
