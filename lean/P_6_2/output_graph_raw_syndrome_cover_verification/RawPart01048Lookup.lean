import P_6_2.output_graph_raw_syndrome_cover_verification.Frame01Part048
import P_6_2.output_graph_raw_syndrome_cover_verification.Frame01Part047
import P_6_2.output_graph_raw_syndrome_cover_verification.HierarchicalStreams

namespace TanukiP62.RawSyndromeCover.CertificateData
open Hierarchical FiniteCertificateBlocks
set_option maxHeartbeats 0
set_option maxRecDepth 100000

def rawPart01048Lookup (b : Nat) : Array RawChoiceRecord :=
  if b<32 then (if b < 16 then (if b < 8 then (if b < 4 then (if b < 2 then (if b < 1 then rawFrame01Block1536 else rawFrame01Block1537) else (if b < 3 then rawFrame01Block1538 else rawFrame01Block1539)) else (if b < 6 then (if b < 5 then rawFrame01Block1540 else rawFrame01Block1541) else (if b < 7 then rawFrame01Block1542 else rawFrame01Block1543))) else (if b < 12 then (if b < 10 then (if b < 9 then rawFrame01Block1544 else rawFrame01Block1545) else (if b < 11 then rawFrame01Block1546 else rawFrame01Block1547)) else (if b < 14 then (if b < 13 then rawFrame01Block1548 else rawFrame01Block1549) else (if b < 15 then rawFrame01Block1550 else rawFrame01Block1551)))) else (if b < 24 then (if b < 20 then (if b < 18 then (if b < 17 then rawFrame01Block1552 else rawFrame01Block1553) else (if b < 19 then rawFrame01Block1554 else rawFrame01Block1555)) else (if b < 22 then (if b < 21 then rawFrame01Block1556 else rawFrame01Block1557) else (if b < 23 then rawFrame01Block1558 else rawFrame01Block1559))) else (if b < 28 then (if b < 26 then (if b < 25 then rawFrame01Block1560 else rawFrame01Block1561) else (if b < 27 then rawFrame01Block1562 else rawFrame01Block1563)) else (if b < 30 then (if b < 29 then rawFrame01Block1564 else rawFrame01Block1565) else (if b < 31 then rawFrame01Block1566 else rawFrame01Block1567))))) else #[]
def rawPart01048Previous : Array RawChoiceRecord := rawFrame01Block1535

end TanukiP62.RawSyndromeCover.CertificateData
