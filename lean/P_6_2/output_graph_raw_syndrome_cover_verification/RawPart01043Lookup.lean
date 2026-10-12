import P_6_2.output_graph_raw_syndrome_cover_verification.Frame01Part043
import P_6_2.output_graph_raw_syndrome_cover_verification.Frame01Part042
import P_6_2.output_graph_raw_syndrome_cover_verification.HierarchicalStreams

namespace TanukiP62.RawSyndromeCover.CertificateData
open Hierarchical FiniteCertificateBlocks
set_option maxHeartbeats 0
set_option maxRecDepth 100000

def rawPart01043Lookup (b : Nat) : Array RawChoiceRecord :=
  if b<32 then (if b < 16 then (if b < 8 then (if b < 4 then (if b < 2 then (if b < 1 then rawFrame01Block1376 else rawFrame01Block1377) else (if b < 3 then rawFrame01Block1378 else rawFrame01Block1379)) else (if b < 6 then (if b < 5 then rawFrame01Block1380 else rawFrame01Block1381) else (if b < 7 then rawFrame01Block1382 else rawFrame01Block1383))) else (if b < 12 then (if b < 10 then (if b < 9 then rawFrame01Block1384 else rawFrame01Block1385) else (if b < 11 then rawFrame01Block1386 else rawFrame01Block1387)) else (if b < 14 then (if b < 13 then rawFrame01Block1388 else rawFrame01Block1389) else (if b < 15 then rawFrame01Block1390 else rawFrame01Block1391)))) else (if b < 24 then (if b < 20 then (if b < 18 then (if b < 17 then rawFrame01Block1392 else rawFrame01Block1393) else (if b < 19 then rawFrame01Block1394 else rawFrame01Block1395)) else (if b < 22 then (if b < 21 then rawFrame01Block1396 else rawFrame01Block1397) else (if b < 23 then rawFrame01Block1398 else rawFrame01Block1399))) else (if b < 28 then (if b < 26 then (if b < 25 then rawFrame01Block1400 else rawFrame01Block1401) else (if b < 27 then rawFrame01Block1402 else rawFrame01Block1403)) else (if b < 30 then (if b < 29 then rawFrame01Block1404 else rawFrame01Block1405) else (if b < 31 then rawFrame01Block1406 else rawFrame01Block1407))))) else #[]
def rawPart01043Previous : Array RawChoiceRecord := rawFrame01Block1375

end TanukiP62.RawSyndromeCover.CertificateData
