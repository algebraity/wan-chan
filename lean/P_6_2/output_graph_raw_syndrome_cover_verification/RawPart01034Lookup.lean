import P_6_2.output_graph_raw_syndrome_cover_verification.Frame01Part034
import P_6_2.output_graph_raw_syndrome_cover_verification.Frame01Part033
import P_6_2.output_graph_raw_syndrome_cover_verification.HierarchicalStreams

namespace TanukiP62.RawSyndromeCover.CertificateData
open Hierarchical FiniteCertificateBlocks
set_option maxHeartbeats 0
set_option maxRecDepth 100000

def rawPart01034Lookup (b : Nat) : Array RawChoiceRecord :=
  if b<32 then (if b < 16 then (if b < 8 then (if b < 4 then (if b < 2 then (if b < 1 then rawFrame01Block1088 else rawFrame01Block1089) else (if b < 3 then rawFrame01Block1090 else rawFrame01Block1091)) else (if b < 6 then (if b < 5 then rawFrame01Block1092 else rawFrame01Block1093) else (if b < 7 then rawFrame01Block1094 else rawFrame01Block1095))) else (if b < 12 then (if b < 10 then (if b < 9 then rawFrame01Block1096 else rawFrame01Block1097) else (if b < 11 then rawFrame01Block1098 else rawFrame01Block1099)) else (if b < 14 then (if b < 13 then rawFrame01Block1100 else rawFrame01Block1101) else (if b < 15 then rawFrame01Block1102 else rawFrame01Block1103)))) else (if b < 24 then (if b < 20 then (if b < 18 then (if b < 17 then rawFrame01Block1104 else rawFrame01Block1105) else (if b < 19 then rawFrame01Block1106 else rawFrame01Block1107)) else (if b < 22 then (if b < 21 then rawFrame01Block1108 else rawFrame01Block1109) else (if b < 23 then rawFrame01Block1110 else rawFrame01Block1111))) else (if b < 28 then (if b < 26 then (if b < 25 then rawFrame01Block1112 else rawFrame01Block1113) else (if b < 27 then rawFrame01Block1114 else rawFrame01Block1115)) else (if b < 30 then (if b < 29 then rawFrame01Block1116 else rawFrame01Block1117) else (if b < 31 then rawFrame01Block1118 else rawFrame01Block1119))))) else #[]
def rawPart01034Previous : Array RawChoiceRecord := rawFrame01Block1087

end TanukiP62.RawSyndromeCover.CertificateData
