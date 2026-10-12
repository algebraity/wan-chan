import P_6_2.output_graph_raw_syndrome_cover_verification.Frame00Part047
import P_6_2.output_graph_raw_syndrome_cover_verification.Frame00Part046
import P_6_2.output_graph_raw_syndrome_cover_verification.HierarchicalStreams

namespace TanukiP62.RawSyndromeCover.CertificateData
open Hierarchical FiniteCertificateBlocks
set_option maxHeartbeats 0
set_option maxRecDepth 100000

def rawPart00047Lookup (b : Nat) : Array RawChoiceRecord :=
  if b<32 then (if b < 16 then (if b < 8 then (if b < 4 then (if b < 2 then (if b < 1 then rawFrame00Block1504 else rawFrame00Block1505) else (if b < 3 then rawFrame00Block1506 else rawFrame00Block1507)) else (if b < 6 then (if b < 5 then rawFrame00Block1508 else rawFrame00Block1509) else (if b < 7 then rawFrame00Block1510 else rawFrame00Block1511))) else (if b < 12 then (if b < 10 then (if b < 9 then rawFrame00Block1512 else rawFrame00Block1513) else (if b < 11 then rawFrame00Block1514 else rawFrame00Block1515)) else (if b < 14 then (if b < 13 then rawFrame00Block1516 else rawFrame00Block1517) else (if b < 15 then rawFrame00Block1518 else rawFrame00Block1519)))) else (if b < 24 then (if b < 20 then (if b < 18 then (if b < 17 then rawFrame00Block1520 else rawFrame00Block1521) else (if b < 19 then rawFrame00Block1522 else rawFrame00Block1523)) else (if b < 22 then (if b < 21 then rawFrame00Block1524 else rawFrame00Block1525) else (if b < 23 then rawFrame00Block1526 else rawFrame00Block1527))) else (if b < 28 then (if b < 26 then (if b < 25 then rawFrame00Block1528 else rawFrame00Block1529) else (if b < 27 then rawFrame00Block1530 else rawFrame00Block1531)) else (if b < 30 then (if b < 29 then rawFrame00Block1532 else rawFrame00Block1533) else (if b < 31 then rawFrame00Block1534 else rawFrame00Block1535))))) else #[]
def rawPart00047Previous : Array RawChoiceRecord := rawFrame00Block1503

end TanukiP62.RawSyndromeCover.CertificateData
