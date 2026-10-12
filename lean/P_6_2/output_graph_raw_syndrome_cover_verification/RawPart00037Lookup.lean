import P_6_2.output_graph_raw_syndrome_cover_verification.Frame00Part037
import P_6_2.output_graph_raw_syndrome_cover_verification.Frame00Part036
import P_6_2.output_graph_raw_syndrome_cover_verification.HierarchicalStreams

namespace TanukiP62.RawSyndromeCover.CertificateData
open Hierarchical FiniteCertificateBlocks
set_option maxHeartbeats 0
set_option maxRecDepth 100000

def rawPart00037Lookup (b : Nat) : Array RawChoiceRecord :=
  if b<32 then (if b < 16 then (if b < 8 then (if b < 4 then (if b < 2 then (if b < 1 then rawFrame00Block1184 else rawFrame00Block1185) else (if b < 3 then rawFrame00Block1186 else rawFrame00Block1187)) else (if b < 6 then (if b < 5 then rawFrame00Block1188 else rawFrame00Block1189) else (if b < 7 then rawFrame00Block1190 else rawFrame00Block1191))) else (if b < 12 then (if b < 10 then (if b < 9 then rawFrame00Block1192 else rawFrame00Block1193) else (if b < 11 then rawFrame00Block1194 else rawFrame00Block1195)) else (if b < 14 then (if b < 13 then rawFrame00Block1196 else rawFrame00Block1197) else (if b < 15 then rawFrame00Block1198 else rawFrame00Block1199)))) else (if b < 24 then (if b < 20 then (if b < 18 then (if b < 17 then rawFrame00Block1200 else rawFrame00Block1201) else (if b < 19 then rawFrame00Block1202 else rawFrame00Block1203)) else (if b < 22 then (if b < 21 then rawFrame00Block1204 else rawFrame00Block1205) else (if b < 23 then rawFrame00Block1206 else rawFrame00Block1207))) else (if b < 28 then (if b < 26 then (if b < 25 then rawFrame00Block1208 else rawFrame00Block1209) else (if b < 27 then rawFrame00Block1210 else rawFrame00Block1211)) else (if b < 30 then (if b < 29 then rawFrame00Block1212 else rawFrame00Block1213) else (if b < 31 then rawFrame00Block1214 else rawFrame00Block1215))))) else #[]
def rawPart00037Previous : Array RawChoiceRecord := rawFrame00Block1183

end TanukiP62.RawSyndromeCover.CertificateData
