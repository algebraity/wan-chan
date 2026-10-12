import P_6_2.output_graph_raw_syndrome_cover_verification.Frame00Part048
import P_6_2.output_graph_raw_syndrome_cover_verification.Frame00Part047
import P_6_2.output_graph_raw_syndrome_cover_verification.HierarchicalStreams

namespace TanukiP62.RawSyndromeCover.CertificateData
open Hierarchical FiniteCertificateBlocks
set_option maxHeartbeats 0
set_option maxRecDepth 100000

def rawPart00048Lookup (b : Nat) : Array RawChoiceRecord :=
  if b<32 then (if b < 16 then (if b < 8 then (if b < 4 then (if b < 2 then (if b < 1 then rawFrame00Block1536 else rawFrame00Block1537) else (if b < 3 then rawFrame00Block1538 else rawFrame00Block1539)) else (if b < 6 then (if b < 5 then rawFrame00Block1540 else rawFrame00Block1541) else (if b < 7 then rawFrame00Block1542 else rawFrame00Block1543))) else (if b < 12 then (if b < 10 then (if b < 9 then rawFrame00Block1544 else rawFrame00Block1545) else (if b < 11 then rawFrame00Block1546 else rawFrame00Block1547)) else (if b < 14 then (if b < 13 then rawFrame00Block1548 else rawFrame00Block1549) else (if b < 15 then rawFrame00Block1550 else rawFrame00Block1551)))) else (if b < 24 then (if b < 20 then (if b < 18 then (if b < 17 then rawFrame00Block1552 else rawFrame00Block1553) else (if b < 19 then rawFrame00Block1554 else rawFrame00Block1555)) else (if b < 22 then (if b < 21 then rawFrame00Block1556 else rawFrame00Block1557) else (if b < 23 then rawFrame00Block1558 else rawFrame00Block1559))) else (if b < 28 then (if b < 26 then (if b < 25 then rawFrame00Block1560 else rawFrame00Block1561) else (if b < 27 then rawFrame00Block1562 else rawFrame00Block1563)) else (if b < 30 then (if b < 29 then rawFrame00Block1564 else rawFrame00Block1565) else (if b < 31 then rawFrame00Block1566 else rawFrame00Block1567))))) else #[]
def rawPart00048Previous : Array RawChoiceRecord := rawFrame00Block1535

end TanukiP62.RawSyndromeCover.CertificateData
