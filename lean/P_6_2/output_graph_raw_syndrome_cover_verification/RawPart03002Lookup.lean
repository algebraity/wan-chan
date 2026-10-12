import P_6_2.output_graph_raw_syndrome_cover_verification.Frame03Part002
import P_6_2.output_graph_raw_syndrome_cover_verification.Frame03Part001
import P_6_2.output_graph_raw_syndrome_cover_verification.HierarchicalStreams

namespace TanukiP62.RawSyndromeCover.CertificateData
open Hierarchical FiniteCertificateBlocks
set_option maxHeartbeats 0
set_option maxRecDepth 100000

def rawPart03002Lookup (b : Nat) : Array RawChoiceRecord :=
  if b<32 then (if b < 16 then (if b < 8 then (if b < 4 then (if b < 2 then (if b < 1 then rawFrame03Block0064 else rawFrame03Block0065) else (if b < 3 then rawFrame03Block0066 else rawFrame03Block0067)) else (if b < 6 then (if b < 5 then rawFrame03Block0068 else rawFrame03Block0069) else (if b < 7 then rawFrame03Block0070 else rawFrame03Block0071))) else (if b < 12 then (if b < 10 then (if b < 9 then rawFrame03Block0072 else rawFrame03Block0073) else (if b < 11 then rawFrame03Block0074 else rawFrame03Block0075)) else (if b < 14 then (if b < 13 then rawFrame03Block0076 else rawFrame03Block0077) else (if b < 15 then rawFrame03Block0078 else rawFrame03Block0079)))) else (if b < 24 then (if b < 20 then (if b < 18 then (if b < 17 then rawFrame03Block0080 else rawFrame03Block0081) else (if b < 19 then rawFrame03Block0082 else rawFrame03Block0083)) else (if b < 22 then (if b < 21 then rawFrame03Block0084 else rawFrame03Block0085) else (if b < 23 then rawFrame03Block0086 else rawFrame03Block0087))) else (if b < 28 then (if b < 26 then (if b < 25 then rawFrame03Block0088 else rawFrame03Block0089) else (if b < 27 then rawFrame03Block0090 else rawFrame03Block0091)) else (if b < 30 then (if b < 29 then rawFrame03Block0092 else rawFrame03Block0093) else (if b < 31 then rawFrame03Block0094 else rawFrame03Block0095))))) else #[]
def rawPart03002Previous : Array RawChoiceRecord := rawFrame03Block0063

end TanukiP62.RawSyndromeCover.CertificateData
