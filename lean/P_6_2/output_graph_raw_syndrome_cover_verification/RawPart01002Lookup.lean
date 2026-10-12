import P_6_2.output_graph_raw_syndrome_cover_verification.Frame01Part002
import P_6_2.output_graph_raw_syndrome_cover_verification.Frame01Part001
import P_6_2.output_graph_raw_syndrome_cover_verification.HierarchicalStreams

namespace TanukiP62.RawSyndromeCover.CertificateData
open Hierarchical FiniteCertificateBlocks
set_option maxHeartbeats 0
set_option maxRecDepth 100000

def rawPart01002Lookup (b : Nat) : Array RawChoiceRecord :=
  if b<32 then (if b < 16 then (if b < 8 then (if b < 4 then (if b < 2 then (if b < 1 then rawFrame01Block0064 else rawFrame01Block0065) else (if b < 3 then rawFrame01Block0066 else rawFrame01Block0067)) else (if b < 6 then (if b < 5 then rawFrame01Block0068 else rawFrame01Block0069) else (if b < 7 then rawFrame01Block0070 else rawFrame01Block0071))) else (if b < 12 then (if b < 10 then (if b < 9 then rawFrame01Block0072 else rawFrame01Block0073) else (if b < 11 then rawFrame01Block0074 else rawFrame01Block0075)) else (if b < 14 then (if b < 13 then rawFrame01Block0076 else rawFrame01Block0077) else (if b < 15 then rawFrame01Block0078 else rawFrame01Block0079)))) else (if b < 24 then (if b < 20 then (if b < 18 then (if b < 17 then rawFrame01Block0080 else rawFrame01Block0081) else (if b < 19 then rawFrame01Block0082 else rawFrame01Block0083)) else (if b < 22 then (if b < 21 then rawFrame01Block0084 else rawFrame01Block0085) else (if b < 23 then rawFrame01Block0086 else rawFrame01Block0087))) else (if b < 28 then (if b < 26 then (if b < 25 then rawFrame01Block0088 else rawFrame01Block0089) else (if b < 27 then rawFrame01Block0090 else rawFrame01Block0091)) else (if b < 30 then (if b < 29 then rawFrame01Block0092 else rawFrame01Block0093) else (if b < 31 then rawFrame01Block0094 else rawFrame01Block0095))))) else #[]
def rawPart01002Previous : Array RawChoiceRecord := rawFrame01Block0063

end TanukiP62.RawSyndromeCover.CertificateData
