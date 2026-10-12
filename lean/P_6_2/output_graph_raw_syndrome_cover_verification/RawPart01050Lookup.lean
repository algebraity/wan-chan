import P_6_2.output_graph_raw_syndrome_cover_verification.Frame01Part050
import P_6_2.output_graph_raw_syndrome_cover_verification.Frame01Part049
import P_6_2.output_graph_raw_syndrome_cover_verification.HierarchicalStreams

namespace TanukiP62.RawSyndromeCover.CertificateData
open Hierarchical FiniteCertificateBlocks
set_option maxHeartbeats 0
set_option maxRecDepth 100000

def rawPart01050Lookup (b : Nat) : Array RawChoiceRecord :=
  if b<32 then (if b < 16 then (if b < 8 then (if b < 4 then (if b < 2 then (if b < 1 then rawFrame01Block1600 else rawFrame01Block1601) else (if b < 3 then rawFrame01Block1602 else rawFrame01Block1603)) else (if b < 6 then (if b < 5 then rawFrame01Block1604 else rawFrame01Block1605) else (if b < 7 then rawFrame01Block1606 else rawFrame01Block1607))) else (if b < 12 then (if b < 10 then (if b < 9 then rawFrame01Block1608 else rawFrame01Block1609) else (if b < 11 then rawFrame01Block1610 else rawFrame01Block1611)) else (if b < 14 then (if b < 13 then rawFrame01Block1612 else rawFrame01Block1613) else (if b < 15 then rawFrame01Block1614 else rawFrame01Block1615)))) else (if b < 24 then (if b < 20 then (if b < 18 then (if b < 17 then rawFrame01Block1616 else rawFrame01Block1617) else (if b < 19 then rawFrame01Block1618 else rawFrame01Block1619)) else (if b < 22 then (if b < 21 then rawFrame01Block1620 else rawFrame01Block1621) else (if b < 23 then rawFrame01Block1622 else rawFrame01Block1623))) else (if b < 28 then (if b < 26 then (if b < 25 then rawFrame01Block1624 else rawFrame01Block1625) else (if b < 27 then rawFrame01Block1626 else rawFrame01Block1627)) else (if b < 30 then (if b < 29 then rawFrame01Block1628 else rawFrame01Block1629) else (if b < 31 then rawFrame01Block1630 else rawFrame01Block1631))))) else #[]
def rawPart01050Previous : Array RawChoiceRecord := rawFrame01Block1599

end TanukiP62.RawSyndromeCover.CertificateData
