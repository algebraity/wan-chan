import P_6_2.output_graph_raw_syndrome_cover_verification.Frame00Part043
import P_6_2.output_graph_raw_syndrome_cover_verification.Frame00Part042
import P_6_2.output_graph_raw_syndrome_cover_verification.HierarchicalStreams

namespace TanukiP62.RawSyndromeCover.CertificateData
open Hierarchical FiniteCertificateBlocks
set_option maxHeartbeats 0
set_option maxRecDepth 100000

def rawPart00043Lookup (b : Nat) : Array RawChoiceRecord :=
  if b<32 then (if b < 16 then (if b < 8 then (if b < 4 then (if b < 2 then (if b < 1 then rawFrame00Block1376 else rawFrame00Block1377) else (if b < 3 then rawFrame00Block1378 else rawFrame00Block1379)) else (if b < 6 then (if b < 5 then rawFrame00Block1380 else rawFrame00Block1381) else (if b < 7 then rawFrame00Block1382 else rawFrame00Block1383))) else (if b < 12 then (if b < 10 then (if b < 9 then rawFrame00Block1384 else rawFrame00Block1385) else (if b < 11 then rawFrame00Block1386 else rawFrame00Block1387)) else (if b < 14 then (if b < 13 then rawFrame00Block1388 else rawFrame00Block1389) else (if b < 15 then rawFrame00Block1390 else rawFrame00Block1391)))) else (if b < 24 then (if b < 20 then (if b < 18 then (if b < 17 then rawFrame00Block1392 else rawFrame00Block1393) else (if b < 19 then rawFrame00Block1394 else rawFrame00Block1395)) else (if b < 22 then (if b < 21 then rawFrame00Block1396 else rawFrame00Block1397) else (if b < 23 then rawFrame00Block1398 else rawFrame00Block1399))) else (if b < 28 then (if b < 26 then (if b < 25 then rawFrame00Block1400 else rawFrame00Block1401) else (if b < 27 then rawFrame00Block1402 else rawFrame00Block1403)) else (if b < 30 then (if b < 29 then rawFrame00Block1404 else rawFrame00Block1405) else (if b < 31 then rawFrame00Block1406 else rawFrame00Block1407))))) else #[]
def rawPart00043Previous : Array RawChoiceRecord := rawFrame00Block1375

end TanukiP62.RawSyndromeCover.CertificateData
