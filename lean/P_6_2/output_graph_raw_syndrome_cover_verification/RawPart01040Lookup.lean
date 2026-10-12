import P_6_2.output_graph_raw_syndrome_cover_verification.Frame01Part040
import P_6_2.output_graph_raw_syndrome_cover_verification.Frame01Part039
import P_6_2.output_graph_raw_syndrome_cover_verification.HierarchicalStreams

namespace TanukiP62.RawSyndromeCover.CertificateData
open Hierarchical FiniteCertificateBlocks
set_option maxHeartbeats 0
set_option maxRecDepth 100000

def rawPart01040Lookup (b : Nat) : Array RawChoiceRecord :=
  if b<32 then (if b < 16 then (if b < 8 then (if b < 4 then (if b < 2 then (if b < 1 then rawFrame01Block1280 else rawFrame01Block1281) else (if b < 3 then rawFrame01Block1282 else rawFrame01Block1283)) else (if b < 6 then (if b < 5 then rawFrame01Block1284 else rawFrame01Block1285) else (if b < 7 then rawFrame01Block1286 else rawFrame01Block1287))) else (if b < 12 then (if b < 10 then (if b < 9 then rawFrame01Block1288 else rawFrame01Block1289) else (if b < 11 then rawFrame01Block1290 else rawFrame01Block1291)) else (if b < 14 then (if b < 13 then rawFrame01Block1292 else rawFrame01Block1293) else (if b < 15 then rawFrame01Block1294 else rawFrame01Block1295)))) else (if b < 24 then (if b < 20 then (if b < 18 then (if b < 17 then rawFrame01Block1296 else rawFrame01Block1297) else (if b < 19 then rawFrame01Block1298 else rawFrame01Block1299)) else (if b < 22 then (if b < 21 then rawFrame01Block1300 else rawFrame01Block1301) else (if b < 23 then rawFrame01Block1302 else rawFrame01Block1303))) else (if b < 28 then (if b < 26 then (if b < 25 then rawFrame01Block1304 else rawFrame01Block1305) else (if b < 27 then rawFrame01Block1306 else rawFrame01Block1307)) else (if b < 30 then (if b < 29 then rawFrame01Block1308 else rawFrame01Block1309) else (if b < 31 then rawFrame01Block1310 else rawFrame01Block1311))))) else #[]
def rawPart01040Previous : Array RawChoiceRecord := rawFrame01Block1279

end TanukiP62.RawSyndromeCover.CertificateData
