import P_6_2.output_graph_raw_syndrome_cover_verification.Frame00Part036
import P_6_2.output_graph_raw_syndrome_cover_verification.Frame00Part035
import P_6_2.output_graph_raw_syndrome_cover_verification.HierarchicalStreams

namespace TanukiP62.RawSyndromeCover.CertificateData
open Hierarchical FiniteCertificateBlocks
set_option maxHeartbeats 0
set_option maxRecDepth 100000

def rawPart00036Lookup (b : Nat) : Array RawChoiceRecord :=
  if b<32 then (if b < 16 then (if b < 8 then (if b < 4 then (if b < 2 then (if b < 1 then rawFrame00Block1152 else rawFrame00Block1153) else (if b < 3 then rawFrame00Block1154 else rawFrame00Block1155)) else (if b < 6 then (if b < 5 then rawFrame00Block1156 else rawFrame00Block1157) else (if b < 7 then rawFrame00Block1158 else rawFrame00Block1159))) else (if b < 12 then (if b < 10 then (if b < 9 then rawFrame00Block1160 else rawFrame00Block1161) else (if b < 11 then rawFrame00Block1162 else rawFrame00Block1163)) else (if b < 14 then (if b < 13 then rawFrame00Block1164 else rawFrame00Block1165) else (if b < 15 then rawFrame00Block1166 else rawFrame00Block1167)))) else (if b < 24 then (if b < 20 then (if b < 18 then (if b < 17 then rawFrame00Block1168 else rawFrame00Block1169) else (if b < 19 then rawFrame00Block1170 else rawFrame00Block1171)) else (if b < 22 then (if b < 21 then rawFrame00Block1172 else rawFrame00Block1173) else (if b < 23 then rawFrame00Block1174 else rawFrame00Block1175))) else (if b < 28 then (if b < 26 then (if b < 25 then rawFrame00Block1176 else rawFrame00Block1177) else (if b < 27 then rawFrame00Block1178 else rawFrame00Block1179)) else (if b < 30 then (if b < 29 then rawFrame00Block1180 else rawFrame00Block1181) else (if b < 31 then rawFrame00Block1182 else rawFrame00Block1183))))) else #[]
def rawPart00036Previous : Array RawChoiceRecord := rawFrame00Block1151

end TanukiP62.RawSyndromeCover.CertificateData
