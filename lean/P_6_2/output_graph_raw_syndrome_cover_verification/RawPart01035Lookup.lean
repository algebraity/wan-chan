import P_6_2.output_graph_raw_syndrome_cover_verification.Frame01Part035
import P_6_2.output_graph_raw_syndrome_cover_verification.Frame01Part034
import P_6_2.output_graph_raw_syndrome_cover_verification.HierarchicalStreams

namespace TanukiP62.RawSyndromeCover.CertificateData
open Hierarchical FiniteCertificateBlocks
set_option maxHeartbeats 0
set_option maxRecDepth 100000

def rawPart01035Lookup (b : Nat) : Array RawChoiceRecord :=
  if b<32 then (if b < 16 then (if b < 8 then (if b < 4 then (if b < 2 then (if b < 1 then rawFrame01Block1120 else rawFrame01Block1121) else (if b < 3 then rawFrame01Block1122 else rawFrame01Block1123)) else (if b < 6 then (if b < 5 then rawFrame01Block1124 else rawFrame01Block1125) else (if b < 7 then rawFrame01Block1126 else rawFrame01Block1127))) else (if b < 12 then (if b < 10 then (if b < 9 then rawFrame01Block1128 else rawFrame01Block1129) else (if b < 11 then rawFrame01Block1130 else rawFrame01Block1131)) else (if b < 14 then (if b < 13 then rawFrame01Block1132 else rawFrame01Block1133) else (if b < 15 then rawFrame01Block1134 else rawFrame01Block1135)))) else (if b < 24 then (if b < 20 then (if b < 18 then (if b < 17 then rawFrame01Block1136 else rawFrame01Block1137) else (if b < 19 then rawFrame01Block1138 else rawFrame01Block1139)) else (if b < 22 then (if b < 21 then rawFrame01Block1140 else rawFrame01Block1141) else (if b < 23 then rawFrame01Block1142 else rawFrame01Block1143))) else (if b < 28 then (if b < 26 then (if b < 25 then rawFrame01Block1144 else rawFrame01Block1145) else (if b < 27 then rawFrame01Block1146 else rawFrame01Block1147)) else (if b < 30 then (if b < 29 then rawFrame01Block1148 else rawFrame01Block1149) else (if b < 31 then rawFrame01Block1150 else rawFrame01Block1151))))) else #[]
def rawPart01035Previous : Array RawChoiceRecord := rawFrame01Block1119

end TanukiP62.RawSyndromeCover.CertificateData
