import P_6_2.output_graph_raw_syndrome_cover_verification.Frame01Part049
import P_6_2.output_graph_raw_syndrome_cover_verification.Frame01Part048
import P_6_2.output_graph_raw_syndrome_cover_verification.HierarchicalStreams

namespace TanukiP62.RawSyndromeCover.CertificateData
open Hierarchical FiniteCertificateBlocks
set_option maxHeartbeats 0
set_option maxRecDepth 100000

def rawPart01049Lookup (b : Nat) : Array RawChoiceRecord :=
  if b<32 then (if b < 16 then (if b < 8 then (if b < 4 then (if b < 2 then (if b < 1 then rawFrame01Block1568 else rawFrame01Block1569) else (if b < 3 then rawFrame01Block1570 else rawFrame01Block1571)) else (if b < 6 then (if b < 5 then rawFrame01Block1572 else rawFrame01Block1573) else (if b < 7 then rawFrame01Block1574 else rawFrame01Block1575))) else (if b < 12 then (if b < 10 then (if b < 9 then rawFrame01Block1576 else rawFrame01Block1577) else (if b < 11 then rawFrame01Block1578 else rawFrame01Block1579)) else (if b < 14 then (if b < 13 then rawFrame01Block1580 else rawFrame01Block1581) else (if b < 15 then rawFrame01Block1582 else rawFrame01Block1583)))) else (if b < 24 then (if b < 20 then (if b < 18 then (if b < 17 then rawFrame01Block1584 else rawFrame01Block1585) else (if b < 19 then rawFrame01Block1586 else rawFrame01Block1587)) else (if b < 22 then (if b < 21 then rawFrame01Block1588 else rawFrame01Block1589) else (if b < 23 then rawFrame01Block1590 else rawFrame01Block1591))) else (if b < 28 then (if b < 26 then (if b < 25 then rawFrame01Block1592 else rawFrame01Block1593) else (if b < 27 then rawFrame01Block1594 else rawFrame01Block1595)) else (if b < 30 then (if b < 29 then rawFrame01Block1596 else rawFrame01Block1597) else (if b < 31 then rawFrame01Block1598 else rawFrame01Block1599))))) else #[]
def rawPart01049Previous : Array RawChoiceRecord := rawFrame01Block1567

end TanukiP62.RawSyndromeCover.CertificateData
