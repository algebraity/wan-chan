import P_6_2.output_graph_raw_syndrome_cover_verification.Frame00Part045
import P_6_2.output_graph_raw_syndrome_cover_verification.Frame00Part044
import P_6_2.output_graph_raw_syndrome_cover_verification.HierarchicalStreams

namespace TanukiP62.RawSyndromeCover.CertificateData
open Hierarchical FiniteCertificateBlocks
set_option maxHeartbeats 0
set_option maxRecDepth 100000

def rawPart00045Lookup (b : Nat) : Array RawChoiceRecord :=
  if b<32 then (if b < 16 then (if b < 8 then (if b < 4 then (if b < 2 then (if b < 1 then rawFrame00Block1440 else rawFrame00Block1441) else (if b < 3 then rawFrame00Block1442 else rawFrame00Block1443)) else (if b < 6 then (if b < 5 then rawFrame00Block1444 else rawFrame00Block1445) else (if b < 7 then rawFrame00Block1446 else rawFrame00Block1447))) else (if b < 12 then (if b < 10 then (if b < 9 then rawFrame00Block1448 else rawFrame00Block1449) else (if b < 11 then rawFrame00Block1450 else rawFrame00Block1451)) else (if b < 14 then (if b < 13 then rawFrame00Block1452 else rawFrame00Block1453) else (if b < 15 then rawFrame00Block1454 else rawFrame00Block1455)))) else (if b < 24 then (if b < 20 then (if b < 18 then (if b < 17 then rawFrame00Block1456 else rawFrame00Block1457) else (if b < 19 then rawFrame00Block1458 else rawFrame00Block1459)) else (if b < 22 then (if b < 21 then rawFrame00Block1460 else rawFrame00Block1461) else (if b < 23 then rawFrame00Block1462 else rawFrame00Block1463))) else (if b < 28 then (if b < 26 then (if b < 25 then rawFrame00Block1464 else rawFrame00Block1465) else (if b < 27 then rawFrame00Block1466 else rawFrame00Block1467)) else (if b < 30 then (if b < 29 then rawFrame00Block1468 else rawFrame00Block1469) else (if b < 31 then rawFrame00Block1470 else rawFrame00Block1471))))) else #[]
def rawPart00045Previous : Array RawChoiceRecord := rawFrame00Block1439

end TanukiP62.RawSyndromeCover.CertificateData
