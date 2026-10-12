import P_6_2.output_graph_raw_syndrome_cover_verification.Frame00Part002
import P_6_2.output_graph_raw_syndrome_cover_verification.Frame00Part001
import P_6_2.output_graph_raw_syndrome_cover_verification.HierarchicalStreams

namespace TanukiP62.RawSyndromeCover.CertificateData
open Hierarchical FiniteCertificateBlocks
set_option maxHeartbeats 0
set_option maxRecDepth 100000

def rawPart00002Lookup (b : Nat) : Array RawChoiceRecord :=
  if b<32 then (if b < 16 then (if b < 8 then (if b < 4 then (if b < 2 then (if b < 1 then rawFrame00Block0064 else rawFrame00Block0065) else (if b < 3 then rawFrame00Block0066 else rawFrame00Block0067)) else (if b < 6 then (if b < 5 then rawFrame00Block0068 else rawFrame00Block0069) else (if b < 7 then rawFrame00Block0070 else rawFrame00Block0071))) else (if b < 12 then (if b < 10 then (if b < 9 then rawFrame00Block0072 else rawFrame00Block0073) else (if b < 11 then rawFrame00Block0074 else rawFrame00Block0075)) else (if b < 14 then (if b < 13 then rawFrame00Block0076 else rawFrame00Block0077) else (if b < 15 then rawFrame00Block0078 else rawFrame00Block0079)))) else (if b < 24 then (if b < 20 then (if b < 18 then (if b < 17 then rawFrame00Block0080 else rawFrame00Block0081) else (if b < 19 then rawFrame00Block0082 else rawFrame00Block0083)) else (if b < 22 then (if b < 21 then rawFrame00Block0084 else rawFrame00Block0085) else (if b < 23 then rawFrame00Block0086 else rawFrame00Block0087))) else (if b < 28 then (if b < 26 then (if b < 25 then rawFrame00Block0088 else rawFrame00Block0089) else (if b < 27 then rawFrame00Block0090 else rawFrame00Block0091)) else (if b < 30 then (if b < 29 then rawFrame00Block0092 else rawFrame00Block0093) else (if b < 31 then rawFrame00Block0094 else rawFrame00Block0095))))) else #[]
def rawPart00002Previous : Array RawChoiceRecord := rawFrame00Block0063

end TanukiP62.RawSyndromeCover.CertificateData
