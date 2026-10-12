import P_6_2.output_graph_raw_syndrome_cover_verification.Frame10Part003
import P_6_2.output_graph_raw_syndrome_cover_verification.Frame10Part002
import P_6_2.output_graph_raw_syndrome_cover_verification.HierarchicalStreams

namespace TanukiP62.RawSyndromeCover.CertificateData
open Hierarchical FiniteCertificateBlocks
set_option maxHeartbeats 0
set_option maxRecDepth 100000

def rawPart10003Lookup (b : Nat) : Array RawChoiceRecord :=
  if b<32 then (if b < 16 then (if b < 8 then (if b < 4 then (if b < 2 then (if b < 1 then rawFrame10Block0096 else rawFrame10Block0097) else (if b < 3 then rawFrame10Block0098 else rawFrame10Block0099)) else (if b < 6 then (if b < 5 then rawFrame10Block0100 else rawFrame10Block0101) else (if b < 7 then rawFrame10Block0102 else rawFrame10Block0103))) else (if b < 12 then (if b < 10 then (if b < 9 then rawFrame10Block0104 else rawFrame10Block0105) else (if b < 11 then rawFrame10Block0106 else rawFrame10Block0107)) else (if b < 14 then (if b < 13 then rawFrame10Block0108 else rawFrame10Block0109) else (if b < 15 then rawFrame10Block0110 else rawFrame10Block0111)))) else (if b < 24 then (if b < 20 then (if b < 18 then (if b < 17 then rawFrame10Block0112 else rawFrame10Block0113) else (if b < 19 then rawFrame10Block0114 else rawFrame10Block0115)) else (if b < 22 then (if b < 21 then rawFrame10Block0116 else rawFrame10Block0117) else (if b < 23 then rawFrame10Block0118 else rawFrame10Block0119))) else (if b < 28 then (if b < 26 then (if b < 25 then rawFrame10Block0120 else rawFrame10Block0121) else (if b < 27 then rawFrame10Block0122 else rawFrame10Block0123)) else (if b < 30 then (if b < 29 then rawFrame10Block0124 else rawFrame10Block0125) else (if b < 31 then rawFrame10Block0126 else rawFrame10Block0127))))) else #[]
def rawPart10003Previous : Array RawChoiceRecord := rawFrame10Block0095

end TanukiP62.RawSyndromeCover.CertificateData
