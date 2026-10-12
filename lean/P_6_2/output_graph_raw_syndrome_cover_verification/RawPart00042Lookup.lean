import P_6_2.output_graph_raw_syndrome_cover_verification.Frame00Part042
import P_6_2.output_graph_raw_syndrome_cover_verification.Frame00Part041
import P_6_2.output_graph_raw_syndrome_cover_verification.HierarchicalStreams

namespace TanukiP62.RawSyndromeCover.CertificateData
open Hierarchical FiniteCertificateBlocks
set_option maxHeartbeats 0
set_option maxRecDepth 100000

def rawPart00042Lookup (b : Nat) : Array RawChoiceRecord :=
  if b<32 then (if b < 16 then (if b < 8 then (if b < 4 then (if b < 2 then (if b < 1 then rawFrame00Block1344 else rawFrame00Block1345) else (if b < 3 then rawFrame00Block1346 else rawFrame00Block1347)) else (if b < 6 then (if b < 5 then rawFrame00Block1348 else rawFrame00Block1349) else (if b < 7 then rawFrame00Block1350 else rawFrame00Block1351))) else (if b < 12 then (if b < 10 then (if b < 9 then rawFrame00Block1352 else rawFrame00Block1353) else (if b < 11 then rawFrame00Block1354 else rawFrame00Block1355)) else (if b < 14 then (if b < 13 then rawFrame00Block1356 else rawFrame00Block1357) else (if b < 15 then rawFrame00Block1358 else rawFrame00Block1359)))) else (if b < 24 then (if b < 20 then (if b < 18 then (if b < 17 then rawFrame00Block1360 else rawFrame00Block1361) else (if b < 19 then rawFrame00Block1362 else rawFrame00Block1363)) else (if b < 22 then (if b < 21 then rawFrame00Block1364 else rawFrame00Block1365) else (if b < 23 then rawFrame00Block1366 else rawFrame00Block1367))) else (if b < 28 then (if b < 26 then (if b < 25 then rawFrame00Block1368 else rawFrame00Block1369) else (if b < 27 then rawFrame00Block1370 else rawFrame00Block1371)) else (if b < 30 then (if b < 29 then rawFrame00Block1372 else rawFrame00Block1373) else (if b < 31 then rawFrame00Block1374 else rawFrame00Block1375))))) else #[]
def rawPart00042Previous : Array RawChoiceRecord := rawFrame00Block1343

end TanukiP62.RawSyndromeCover.CertificateData
