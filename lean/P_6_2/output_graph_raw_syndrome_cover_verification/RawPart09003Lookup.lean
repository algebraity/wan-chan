import P_6_2.output_graph_raw_syndrome_cover_verification.Frame09Part003
import P_6_2.output_graph_raw_syndrome_cover_verification.Frame09Part002
import P_6_2.output_graph_raw_syndrome_cover_verification.HierarchicalStreams

namespace TanukiP62.RawSyndromeCover.CertificateData
open Hierarchical FiniteCertificateBlocks
set_option maxHeartbeats 0
set_option maxRecDepth 100000

def rawPart09003Lookup (b : Nat) : Array RawChoiceRecord :=
  if b<32 then (if b < 16 then (if b < 8 then (if b < 4 then (if b < 2 then (if b < 1 then rawFrame09Block0096 else rawFrame09Block0097) else (if b < 3 then rawFrame09Block0098 else rawFrame09Block0099)) else (if b < 6 then (if b < 5 then rawFrame09Block0100 else rawFrame09Block0101) else (if b < 7 then rawFrame09Block0102 else rawFrame09Block0103))) else (if b < 12 then (if b < 10 then (if b < 9 then rawFrame09Block0104 else rawFrame09Block0105) else (if b < 11 then rawFrame09Block0106 else rawFrame09Block0107)) else (if b < 14 then (if b < 13 then rawFrame09Block0108 else rawFrame09Block0109) else (if b < 15 then rawFrame09Block0110 else rawFrame09Block0111)))) else (if b < 24 then (if b < 20 then (if b < 18 then (if b < 17 then rawFrame09Block0112 else rawFrame09Block0113) else (if b < 19 then rawFrame09Block0114 else rawFrame09Block0115)) else (if b < 22 then (if b < 21 then rawFrame09Block0116 else rawFrame09Block0117) else (if b < 23 then rawFrame09Block0118 else rawFrame09Block0119))) else (if b < 28 then (if b < 26 then (if b < 25 then rawFrame09Block0120 else rawFrame09Block0121) else (if b < 27 then rawFrame09Block0122 else rawFrame09Block0123)) else (if b < 30 then (if b < 29 then rawFrame09Block0124 else rawFrame09Block0125) else (if b < 31 then rawFrame09Block0126 else rawFrame09Block0127))))) else #[]
def rawPart09003Previous : Array RawChoiceRecord := rawFrame09Block0095

end TanukiP62.RawSyndromeCover.CertificateData
