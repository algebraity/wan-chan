import P_6_2.output_graph_raw_syndrome_cover_verification.Frame00Part050
import P_6_2.output_graph_raw_syndrome_cover_verification.Frame00Part049
import P_6_2.output_graph_raw_syndrome_cover_verification.HierarchicalStreams

namespace TanukiP62.RawSyndromeCover.CertificateData
open Hierarchical FiniteCertificateBlocks
set_option maxHeartbeats 0
set_option maxRecDepth 100000

def rawPart00050Lookup (b : Nat) : Array RawChoiceRecord :=
  if b<32 then (if b < 16 then (if b < 8 then (if b < 4 then (if b < 2 then (if b < 1 then rawFrame00Block1600 else rawFrame00Block1601) else (if b < 3 then rawFrame00Block1602 else rawFrame00Block1603)) else (if b < 6 then (if b < 5 then rawFrame00Block1604 else rawFrame00Block1605) else (if b < 7 then rawFrame00Block1606 else rawFrame00Block1607))) else (if b < 12 then (if b < 10 then (if b < 9 then rawFrame00Block1608 else rawFrame00Block1609) else (if b < 11 then rawFrame00Block1610 else rawFrame00Block1611)) else (if b < 14 then (if b < 13 then rawFrame00Block1612 else rawFrame00Block1613) else (if b < 15 then rawFrame00Block1614 else rawFrame00Block1615)))) else (if b < 24 then (if b < 20 then (if b < 18 then (if b < 17 then rawFrame00Block1616 else rawFrame00Block1617) else (if b < 19 then rawFrame00Block1618 else rawFrame00Block1619)) else (if b < 22 then (if b < 21 then rawFrame00Block1620 else rawFrame00Block1621) else (if b < 23 then rawFrame00Block1622 else rawFrame00Block1623))) else (if b < 28 then (if b < 26 then (if b < 25 then rawFrame00Block1624 else rawFrame00Block1625) else (if b < 27 then rawFrame00Block1626 else rawFrame00Block1627)) else (if b < 30 then (if b < 29 then rawFrame00Block1628 else rawFrame00Block1629) else (if b < 31 then rawFrame00Block1630 else rawFrame00Block1631))))) else #[]
def rawPart00050Previous : Array RawChoiceRecord := rawFrame00Block1599

end TanukiP62.RawSyndromeCover.CertificateData
