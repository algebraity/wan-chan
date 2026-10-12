import P_6_2.output_graph_raw_syndrome_cover_verification.Frame00Part035
import P_6_2.output_graph_raw_syndrome_cover_verification.Frame00Part034
import P_6_2.output_graph_raw_syndrome_cover_verification.HierarchicalStreams

namespace TanukiP62.RawSyndromeCover.CertificateData
open Hierarchical FiniteCertificateBlocks
set_option maxHeartbeats 0
set_option maxRecDepth 100000

def rawPart00035Lookup (b : Nat) : Array RawChoiceRecord :=
  if b<32 then (if b < 16 then (if b < 8 then (if b < 4 then (if b < 2 then (if b < 1 then rawFrame00Block1120 else rawFrame00Block1121) else (if b < 3 then rawFrame00Block1122 else rawFrame00Block1123)) else (if b < 6 then (if b < 5 then rawFrame00Block1124 else rawFrame00Block1125) else (if b < 7 then rawFrame00Block1126 else rawFrame00Block1127))) else (if b < 12 then (if b < 10 then (if b < 9 then rawFrame00Block1128 else rawFrame00Block1129) else (if b < 11 then rawFrame00Block1130 else rawFrame00Block1131)) else (if b < 14 then (if b < 13 then rawFrame00Block1132 else rawFrame00Block1133) else (if b < 15 then rawFrame00Block1134 else rawFrame00Block1135)))) else (if b < 24 then (if b < 20 then (if b < 18 then (if b < 17 then rawFrame00Block1136 else rawFrame00Block1137) else (if b < 19 then rawFrame00Block1138 else rawFrame00Block1139)) else (if b < 22 then (if b < 21 then rawFrame00Block1140 else rawFrame00Block1141) else (if b < 23 then rawFrame00Block1142 else rawFrame00Block1143))) else (if b < 28 then (if b < 26 then (if b < 25 then rawFrame00Block1144 else rawFrame00Block1145) else (if b < 27 then rawFrame00Block1146 else rawFrame00Block1147)) else (if b < 30 then (if b < 29 then rawFrame00Block1148 else rawFrame00Block1149) else (if b < 31 then rawFrame00Block1150 else rawFrame00Block1151))))) else #[]
def rawPart00035Previous : Array RawChoiceRecord := rawFrame00Block1119

end TanukiP62.RawSyndromeCover.CertificateData
