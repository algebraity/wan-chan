import P_6_2.output_graph_raw_syndrome_cover_verification.Frame09Part002
import P_6_2.output_graph_raw_syndrome_cover_verification.Frame09Part001
import P_6_2.output_graph_raw_syndrome_cover_verification.HierarchicalStreams

namespace TanukiP62.RawSyndromeCover.CertificateData
open Hierarchical FiniteCertificateBlocks
set_option maxHeartbeats 0
set_option maxRecDepth 100000

def rawPart09002Lookup (b : Nat) : Array RawChoiceRecord :=
  if b<32 then (if b < 16 then (if b < 8 then (if b < 4 then (if b < 2 then (if b < 1 then rawFrame09Block0064 else rawFrame09Block0065) else (if b < 3 then rawFrame09Block0066 else rawFrame09Block0067)) else (if b < 6 then (if b < 5 then rawFrame09Block0068 else rawFrame09Block0069) else (if b < 7 then rawFrame09Block0070 else rawFrame09Block0071))) else (if b < 12 then (if b < 10 then (if b < 9 then rawFrame09Block0072 else rawFrame09Block0073) else (if b < 11 then rawFrame09Block0074 else rawFrame09Block0075)) else (if b < 14 then (if b < 13 then rawFrame09Block0076 else rawFrame09Block0077) else (if b < 15 then rawFrame09Block0078 else rawFrame09Block0079)))) else (if b < 24 then (if b < 20 then (if b < 18 then (if b < 17 then rawFrame09Block0080 else rawFrame09Block0081) else (if b < 19 then rawFrame09Block0082 else rawFrame09Block0083)) else (if b < 22 then (if b < 21 then rawFrame09Block0084 else rawFrame09Block0085) else (if b < 23 then rawFrame09Block0086 else rawFrame09Block0087))) else (if b < 28 then (if b < 26 then (if b < 25 then rawFrame09Block0088 else rawFrame09Block0089) else (if b < 27 then rawFrame09Block0090 else rawFrame09Block0091)) else (if b < 30 then (if b < 29 then rawFrame09Block0092 else rawFrame09Block0093) else (if b < 31 then rawFrame09Block0094 else rawFrame09Block0095))))) else #[]
def rawPart09002Previous : Array RawChoiceRecord := rawFrame09Block0063

end TanukiP62.RawSyndromeCover.CertificateData
