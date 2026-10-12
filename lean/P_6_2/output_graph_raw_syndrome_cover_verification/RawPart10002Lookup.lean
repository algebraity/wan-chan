import P_6_2.output_graph_raw_syndrome_cover_verification.Frame10Part002
import P_6_2.output_graph_raw_syndrome_cover_verification.Frame10Part001
import P_6_2.output_graph_raw_syndrome_cover_verification.HierarchicalStreams

namespace TanukiP62.RawSyndromeCover.CertificateData
open Hierarchical FiniteCertificateBlocks
set_option maxHeartbeats 0
set_option maxRecDepth 100000

def rawPart10002Lookup (b : Nat) : Array RawChoiceRecord :=
  if b<32 then (if b < 16 then (if b < 8 then (if b < 4 then (if b < 2 then (if b < 1 then rawFrame10Block0064 else rawFrame10Block0065) else (if b < 3 then rawFrame10Block0066 else rawFrame10Block0067)) else (if b < 6 then (if b < 5 then rawFrame10Block0068 else rawFrame10Block0069) else (if b < 7 then rawFrame10Block0070 else rawFrame10Block0071))) else (if b < 12 then (if b < 10 then (if b < 9 then rawFrame10Block0072 else rawFrame10Block0073) else (if b < 11 then rawFrame10Block0074 else rawFrame10Block0075)) else (if b < 14 then (if b < 13 then rawFrame10Block0076 else rawFrame10Block0077) else (if b < 15 then rawFrame10Block0078 else rawFrame10Block0079)))) else (if b < 24 then (if b < 20 then (if b < 18 then (if b < 17 then rawFrame10Block0080 else rawFrame10Block0081) else (if b < 19 then rawFrame10Block0082 else rawFrame10Block0083)) else (if b < 22 then (if b < 21 then rawFrame10Block0084 else rawFrame10Block0085) else (if b < 23 then rawFrame10Block0086 else rawFrame10Block0087))) else (if b < 28 then (if b < 26 then (if b < 25 then rawFrame10Block0088 else rawFrame10Block0089) else (if b < 27 then rawFrame10Block0090 else rawFrame10Block0091)) else (if b < 30 then (if b < 29 then rawFrame10Block0092 else rawFrame10Block0093) else (if b < 31 then rawFrame10Block0094 else rawFrame10Block0095))))) else #[]
def rawPart10002Previous : Array RawChoiceRecord := rawFrame10Block0063

end TanukiP62.RawSyndromeCover.CertificateData
