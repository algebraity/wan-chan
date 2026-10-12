import P_6_2.output_graph_raw_syndrome_cover_verification.Frame02Part002
import P_6_2.output_graph_raw_syndrome_cover_verification.Frame02Part001
import P_6_2.output_graph_raw_syndrome_cover_verification.HierarchicalStreams

namespace TanukiP62.RawSyndromeCover.CertificateData
open Hierarchical FiniteCertificateBlocks
set_option maxHeartbeats 0
set_option maxRecDepth 100000

def rawPart02002Lookup (b : Nat) : Array RawChoiceRecord :=
  if b<32 then (if b < 16 then (if b < 8 then (if b < 4 then (if b < 2 then (if b < 1 then rawFrame02Block0064 else rawFrame02Block0065) else (if b < 3 then rawFrame02Block0066 else rawFrame02Block0067)) else (if b < 6 then (if b < 5 then rawFrame02Block0068 else rawFrame02Block0069) else (if b < 7 then rawFrame02Block0070 else rawFrame02Block0071))) else (if b < 12 then (if b < 10 then (if b < 9 then rawFrame02Block0072 else rawFrame02Block0073) else (if b < 11 then rawFrame02Block0074 else rawFrame02Block0075)) else (if b < 14 then (if b < 13 then rawFrame02Block0076 else rawFrame02Block0077) else (if b < 15 then rawFrame02Block0078 else rawFrame02Block0079)))) else (if b < 24 then (if b < 20 then (if b < 18 then (if b < 17 then rawFrame02Block0080 else rawFrame02Block0081) else (if b < 19 then rawFrame02Block0082 else rawFrame02Block0083)) else (if b < 22 then (if b < 21 then rawFrame02Block0084 else rawFrame02Block0085) else (if b < 23 then rawFrame02Block0086 else rawFrame02Block0087))) else (if b < 28 then (if b < 26 then (if b < 25 then rawFrame02Block0088 else rawFrame02Block0089) else (if b < 27 then rawFrame02Block0090 else rawFrame02Block0091)) else (if b < 30 then (if b < 29 then rawFrame02Block0092 else rawFrame02Block0093) else (if b < 31 then rawFrame02Block0094 else rawFrame02Block0095))))) else #[]
def rawPart02002Previous : Array RawChoiceRecord := rawFrame02Block0063

end TanukiP62.RawSyndromeCover.CertificateData
