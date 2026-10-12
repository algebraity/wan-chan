import P_6_2.output_graph_raw_syndrome_cover_verification.Frame00Part049
import P_6_2.output_graph_raw_syndrome_cover_verification.Frame00Part048
import P_6_2.output_graph_raw_syndrome_cover_verification.HierarchicalStreams

namespace TanukiP62.RawSyndromeCover.CertificateData
open Hierarchical FiniteCertificateBlocks
set_option maxHeartbeats 0
set_option maxRecDepth 100000

def rawPart00049Lookup (b : Nat) : Array RawChoiceRecord :=
  if b<32 then (if b < 16 then (if b < 8 then (if b < 4 then (if b < 2 then (if b < 1 then rawFrame00Block1568 else rawFrame00Block1569) else (if b < 3 then rawFrame00Block1570 else rawFrame00Block1571)) else (if b < 6 then (if b < 5 then rawFrame00Block1572 else rawFrame00Block1573) else (if b < 7 then rawFrame00Block1574 else rawFrame00Block1575))) else (if b < 12 then (if b < 10 then (if b < 9 then rawFrame00Block1576 else rawFrame00Block1577) else (if b < 11 then rawFrame00Block1578 else rawFrame00Block1579)) else (if b < 14 then (if b < 13 then rawFrame00Block1580 else rawFrame00Block1581) else (if b < 15 then rawFrame00Block1582 else rawFrame00Block1583)))) else (if b < 24 then (if b < 20 then (if b < 18 then (if b < 17 then rawFrame00Block1584 else rawFrame00Block1585) else (if b < 19 then rawFrame00Block1586 else rawFrame00Block1587)) else (if b < 22 then (if b < 21 then rawFrame00Block1588 else rawFrame00Block1589) else (if b < 23 then rawFrame00Block1590 else rawFrame00Block1591))) else (if b < 28 then (if b < 26 then (if b < 25 then rawFrame00Block1592 else rawFrame00Block1593) else (if b < 27 then rawFrame00Block1594 else rawFrame00Block1595)) else (if b < 30 then (if b < 29 then rawFrame00Block1596 else rawFrame00Block1597) else (if b < 31 then rawFrame00Block1598 else rawFrame00Block1599))))) else #[]
def rawPart00049Previous : Array RawChoiceRecord := rawFrame00Block1567

end TanukiP62.RawSyndromeCover.CertificateData
