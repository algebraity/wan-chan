import P_6_2.output_graph_raw_syndrome_cover_verification.Frame00Part040
import P_6_2.output_graph_raw_syndrome_cover_verification.Frame00Part039
import P_6_2.output_graph_raw_syndrome_cover_verification.HierarchicalStreams

namespace TanukiP62.RawSyndromeCover.CertificateData
open Hierarchical FiniteCertificateBlocks
set_option maxHeartbeats 0
set_option maxRecDepth 100000

def rawPart00040Lookup (b : Nat) : Array RawChoiceRecord :=
  if b<32 then (if b < 16 then (if b < 8 then (if b < 4 then (if b < 2 then (if b < 1 then rawFrame00Block1280 else rawFrame00Block1281) else (if b < 3 then rawFrame00Block1282 else rawFrame00Block1283)) else (if b < 6 then (if b < 5 then rawFrame00Block1284 else rawFrame00Block1285) else (if b < 7 then rawFrame00Block1286 else rawFrame00Block1287))) else (if b < 12 then (if b < 10 then (if b < 9 then rawFrame00Block1288 else rawFrame00Block1289) else (if b < 11 then rawFrame00Block1290 else rawFrame00Block1291)) else (if b < 14 then (if b < 13 then rawFrame00Block1292 else rawFrame00Block1293) else (if b < 15 then rawFrame00Block1294 else rawFrame00Block1295)))) else (if b < 24 then (if b < 20 then (if b < 18 then (if b < 17 then rawFrame00Block1296 else rawFrame00Block1297) else (if b < 19 then rawFrame00Block1298 else rawFrame00Block1299)) else (if b < 22 then (if b < 21 then rawFrame00Block1300 else rawFrame00Block1301) else (if b < 23 then rawFrame00Block1302 else rawFrame00Block1303))) else (if b < 28 then (if b < 26 then (if b < 25 then rawFrame00Block1304 else rawFrame00Block1305) else (if b < 27 then rawFrame00Block1306 else rawFrame00Block1307)) else (if b < 30 then (if b < 29 then rawFrame00Block1308 else rawFrame00Block1309) else (if b < 31 then rawFrame00Block1310 else rawFrame00Block1311))))) else #[]
def rawPart00040Previous : Array RawChoiceRecord := rawFrame00Block1279

end TanukiP62.RawSyndromeCover.CertificateData
