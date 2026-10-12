import P_6_2.output_graph_raw_syndrome_cover_verification.Frame01Part036
import P_6_2.output_graph_raw_syndrome_cover_verification.Frame01Part035
import P_6_2.output_graph_raw_syndrome_cover_verification.HierarchicalStreams

namespace TanukiP62.RawSyndromeCover.CertificateData
open Hierarchical FiniteCertificateBlocks
set_option maxHeartbeats 0
set_option maxRecDepth 100000

def rawPart01036Lookup (b : Nat) : Array RawChoiceRecord :=
  if b<32 then (if b < 16 then (if b < 8 then (if b < 4 then (if b < 2 then (if b < 1 then rawFrame01Block1152 else rawFrame01Block1153) else (if b < 3 then rawFrame01Block1154 else rawFrame01Block1155)) else (if b < 6 then (if b < 5 then rawFrame01Block1156 else rawFrame01Block1157) else (if b < 7 then rawFrame01Block1158 else rawFrame01Block1159))) else (if b < 12 then (if b < 10 then (if b < 9 then rawFrame01Block1160 else rawFrame01Block1161) else (if b < 11 then rawFrame01Block1162 else rawFrame01Block1163)) else (if b < 14 then (if b < 13 then rawFrame01Block1164 else rawFrame01Block1165) else (if b < 15 then rawFrame01Block1166 else rawFrame01Block1167)))) else (if b < 24 then (if b < 20 then (if b < 18 then (if b < 17 then rawFrame01Block1168 else rawFrame01Block1169) else (if b < 19 then rawFrame01Block1170 else rawFrame01Block1171)) else (if b < 22 then (if b < 21 then rawFrame01Block1172 else rawFrame01Block1173) else (if b < 23 then rawFrame01Block1174 else rawFrame01Block1175))) else (if b < 28 then (if b < 26 then (if b < 25 then rawFrame01Block1176 else rawFrame01Block1177) else (if b < 27 then rawFrame01Block1178 else rawFrame01Block1179)) else (if b < 30 then (if b < 29 then rawFrame01Block1180 else rawFrame01Block1181) else (if b < 31 then rawFrame01Block1182 else rawFrame01Block1183))))) else #[]
def rawPart01036Previous : Array RawChoiceRecord := rawFrame01Block1151

end TanukiP62.RawSyndromeCover.CertificateData
