import P_6_2.output_graph_raw_syndrome_cover_verification.Frame00Part046
import P_6_2.output_graph_raw_syndrome_cover_verification.Frame00Part045
import P_6_2.output_graph_raw_syndrome_cover_verification.HierarchicalStreams

namespace TanukiP62.RawSyndromeCover.CertificateData
open Hierarchical FiniteCertificateBlocks
set_option maxHeartbeats 0
set_option maxRecDepth 100000

def rawPart00046Lookup (b : Nat) : Array RawChoiceRecord :=
  if b<32 then (if b < 16 then (if b < 8 then (if b < 4 then (if b < 2 then (if b < 1 then rawFrame00Block1472 else rawFrame00Block1473) else (if b < 3 then rawFrame00Block1474 else rawFrame00Block1475)) else (if b < 6 then (if b < 5 then rawFrame00Block1476 else rawFrame00Block1477) else (if b < 7 then rawFrame00Block1478 else rawFrame00Block1479))) else (if b < 12 then (if b < 10 then (if b < 9 then rawFrame00Block1480 else rawFrame00Block1481) else (if b < 11 then rawFrame00Block1482 else rawFrame00Block1483)) else (if b < 14 then (if b < 13 then rawFrame00Block1484 else rawFrame00Block1485) else (if b < 15 then rawFrame00Block1486 else rawFrame00Block1487)))) else (if b < 24 then (if b < 20 then (if b < 18 then (if b < 17 then rawFrame00Block1488 else rawFrame00Block1489) else (if b < 19 then rawFrame00Block1490 else rawFrame00Block1491)) else (if b < 22 then (if b < 21 then rawFrame00Block1492 else rawFrame00Block1493) else (if b < 23 then rawFrame00Block1494 else rawFrame00Block1495))) else (if b < 28 then (if b < 26 then (if b < 25 then rawFrame00Block1496 else rawFrame00Block1497) else (if b < 27 then rawFrame00Block1498 else rawFrame00Block1499)) else (if b < 30 then (if b < 29 then rawFrame00Block1500 else rawFrame00Block1501) else (if b < 31 then rawFrame00Block1502 else rawFrame00Block1503))))) else #[]
def rawPart00046Previous : Array RawChoiceRecord := rawFrame00Block1471

end TanukiP62.RawSyndromeCover.CertificateData
