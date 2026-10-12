import P_6_2.output_graph_raw_syndrome_cover_verification.Frame03Part003
import P_6_2.output_graph_raw_syndrome_cover_verification.Frame03Part002
import P_6_2.output_graph_raw_syndrome_cover_verification.HierarchicalStreams

namespace TanukiP62.RawSyndromeCover.CertificateData
open Hierarchical FiniteCertificateBlocks
set_option maxHeartbeats 0
set_option maxRecDepth 100000

def rawPart03003Lookup (b : Nat) : Array RawChoiceRecord :=
  if b<32 then (if b < 16 then (if b < 8 then (if b < 4 then (if b < 2 then (if b < 1 then rawFrame03Block0096 else rawFrame03Block0097) else (if b < 3 then rawFrame03Block0098 else rawFrame03Block0099)) else (if b < 6 then (if b < 5 then rawFrame03Block0100 else rawFrame03Block0101) else (if b < 7 then rawFrame03Block0102 else rawFrame03Block0103))) else (if b < 12 then (if b < 10 then (if b < 9 then rawFrame03Block0104 else rawFrame03Block0105) else (if b < 11 then rawFrame03Block0106 else rawFrame03Block0107)) else (if b < 14 then (if b < 13 then rawFrame03Block0108 else rawFrame03Block0109) else (if b < 15 then rawFrame03Block0110 else rawFrame03Block0111)))) else (if b < 24 then (if b < 20 then (if b < 18 then (if b < 17 then rawFrame03Block0112 else rawFrame03Block0113) else (if b < 19 then rawFrame03Block0114 else rawFrame03Block0115)) else (if b < 22 then (if b < 21 then rawFrame03Block0116 else rawFrame03Block0117) else (if b < 23 then rawFrame03Block0118 else rawFrame03Block0119))) else (if b < 28 then (if b < 26 then (if b < 25 then rawFrame03Block0120 else rawFrame03Block0121) else (if b < 27 then rawFrame03Block0122 else rawFrame03Block0123)) else (if b < 30 then (if b < 29 then rawFrame03Block0124 else rawFrame03Block0125) else (if b < 31 then rawFrame03Block0126 else rawFrame03Block0127))))) else #[]
def rawPart03003Previous : Array RawChoiceRecord := rawFrame03Block0095

end TanukiP62.RawSyndromeCover.CertificateData
