import P_6_2.output_graph_raw_syndrome_cover_verification.Frame00Part038
import P_6_2.output_graph_raw_syndrome_cover_verification.Frame00Part037
import P_6_2.output_graph_raw_syndrome_cover_verification.HierarchicalStreams

namespace TanukiP62.RawSyndromeCover.CertificateData
open Hierarchical FiniteCertificateBlocks
set_option maxHeartbeats 0
set_option maxRecDepth 100000

def rawPart00038Lookup (b : Nat) : Array RawChoiceRecord :=
  if b<32 then (if b < 16 then (if b < 8 then (if b < 4 then (if b < 2 then (if b < 1 then rawFrame00Block1216 else rawFrame00Block1217) else (if b < 3 then rawFrame00Block1218 else rawFrame00Block1219)) else (if b < 6 then (if b < 5 then rawFrame00Block1220 else rawFrame00Block1221) else (if b < 7 then rawFrame00Block1222 else rawFrame00Block1223))) else (if b < 12 then (if b < 10 then (if b < 9 then rawFrame00Block1224 else rawFrame00Block1225) else (if b < 11 then rawFrame00Block1226 else rawFrame00Block1227)) else (if b < 14 then (if b < 13 then rawFrame00Block1228 else rawFrame00Block1229) else (if b < 15 then rawFrame00Block1230 else rawFrame00Block1231)))) else (if b < 24 then (if b < 20 then (if b < 18 then (if b < 17 then rawFrame00Block1232 else rawFrame00Block1233) else (if b < 19 then rawFrame00Block1234 else rawFrame00Block1235)) else (if b < 22 then (if b < 21 then rawFrame00Block1236 else rawFrame00Block1237) else (if b < 23 then rawFrame00Block1238 else rawFrame00Block1239))) else (if b < 28 then (if b < 26 then (if b < 25 then rawFrame00Block1240 else rawFrame00Block1241) else (if b < 27 then rawFrame00Block1242 else rawFrame00Block1243)) else (if b < 30 then (if b < 29 then rawFrame00Block1244 else rawFrame00Block1245) else (if b < 31 then rawFrame00Block1246 else rawFrame00Block1247))))) else #[]
def rawPart00038Previous : Array RawChoiceRecord := rawFrame00Block1215

end TanukiP62.RawSyndromeCover.CertificateData
