import P_6_2.output_graph_raw_syndrome_cover_verification.Frame00Part039
import P_6_2.output_graph_raw_syndrome_cover_verification.Frame00Part038
import P_6_2.output_graph_raw_syndrome_cover_verification.HierarchicalStreams

namespace TanukiP62.RawSyndromeCover.CertificateData
open Hierarchical FiniteCertificateBlocks
set_option maxHeartbeats 0
set_option maxRecDepth 100000

def rawPart00039Lookup (b : Nat) : Array RawChoiceRecord :=
  if b<32 then (if b < 16 then (if b < 8 then (if b < 4 then (if b < 2 then (if b < 1 then rawFrame00Block1248 else rawFrame00Block1249) else (if b < 3 then rawFrame00Block1250 else rawFrame00Block1251)) else (if b < 6 then (if b < 5 then rawFrame00Block1252 else rawFrame00Block1253) else (if b < 7 then rawFrame00Block1254 else rawFrame00Block1255))) else (if b < 12 then (if b < 10 then (if b < 9 then rawFrame00Block1256 else rawFrame00Block1257) else (if b < 11 then rawFrame00Block1258 else rawFrame00Block1259)) else (if b < 14 then (if b < 13 then rawFrame00Block1260 else rawFrame00Block1261) else (if b < 15 then rawFrame00Block1262 else rawFrame00Block1263)))) else (if b < 24 then (if b < 20 then (if b < 18 then (if b < 17 then rawFrame00Block1264 else rawFrame00Block1265) else (if b < 19 then rawFrame00Block1266 else rawFrame00Block1267)) else (if b < 22 then (if b < 21 then rawFrame00Block1268 else rawFrame00Block1269) else (if b < 23 then rawFrame00Block1270 else rawFrame00Block1271))) else (if b < 28 then (if b < 26 then (if b < 25 then rawFrame00Block1272 else rawFrame00Block1273) else (if b < 27 then rawFrame00Block1274 else rawFrame00Block1275)) else (if b < 30 then (if b < 29 then rawFrame00Block1276 else rawFrame00Block1277) else (if b < 31 then rawFrame00Block1278 else rawFrame00Block1279))))) else #[]
def rawPart00039Previous : Array RawChoiceRecord := rawFrame00Block1247

end TanukiP62.RawSyndromeCover.CertificateData
