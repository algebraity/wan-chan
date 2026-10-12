import P_6_2.output_graph_raw_syndrome_cover_verification.Frame00Part034
import P_6_2.output_graph_raw_syndrome_cover_verification.Frame00Part033
import P_6_2.output_graph_raw_syndrome_cover_verification.HierarchicalStreams

namespace TanukiP62.RawSyndromeCover.CertificateData
open Hierarchical FiniteCertificateBlocks
set_option maxHeartbeats 0
set_option maxRecDepth 100000

def rawPart00034Lookup (b : Nat) : Array RawChoiceRecord :=
  if b<32 then (if b < 16 then (if b < 8 then (if b < 4 then (if b < 2 then (if b < 1 then rawFrame00Block1088 else rawFrame00Block1089) else (if b < 3 then rawFrame00Block1090 else rawFrame00Block1091)) else (if b < 6 then (if b < 5 then rawFrame00Block1092 else rawFrame00Block1093) else (if b < 7 then rawFrame00Block1094 else rawFrame00Block1095))) else (if b < 12 then (if b < 10 then (if b < 9 then rawFrame00Block1096 else rawFrame00Block1097) else (if b < 11 then rawFrame00Block1098 else rawFrame00Block1099)) else (if b < 14 then (if b < 13 then rawFrame00Block1100 else rawFrame00Block1101) else (if b < 15 then rawFrame00Block1102 else rawFrame00Block1103)))) else (if b < 24 then (if b < 20 then (if b < 18 then (if b < 17 then rawFrame00Block1104 else rawFrame00Block1105) else (if b < 19 then rawFrame00Block1106 else rawFrame00Block1107)) else (if b < 22 then (if b < 21 then rawFrame00Block1108 else rawFrame00Block1109) else (if b < 23 then rawFrame00Block1110 else rawFrame00Block1111))) else (if b < 28 then (if b < 26 then (if b < 25 then rawFrame00Block1112 else rawFrame00Block1113) else (if b < 27 then rawFrame00Block1114 else rawFrame00Block1115)) else (if b < 30 then (if b < 29 then rawFrame00Block1116 else rawFrame00Block1117) else (if b < 31 then rawFrame00Block1118 else rawFrame00Block1119))))) else #[]
def rawPart00034Previous : Array RawChoiceRecord := rawFrame00Block1087

end TanukiP62.RawSyndromeCover.CertificateData
