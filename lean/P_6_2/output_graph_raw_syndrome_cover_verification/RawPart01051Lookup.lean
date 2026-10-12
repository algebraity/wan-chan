import P_6_2.output_graph_raw_syndrome_cover_verification.Frame01Part051
import P_6_2.output_graph_raw_syndrome_cover_verification.Frame01Part050
import P_6_2.output_graph_raw_syndrome_cover_verification.HierarchicalStreams

namespace TanukiP62.RawSyndromeCover.CertificateData
open Hierarchical FiniteCertificateBlocks
set_option maxHeartbeats 0
set_option maxRecDepth 100000

def rawPart01051Lookup (b : Nat) : Array RawChoiceRecord :=
  if b<32 then (if b < 16 then (if b < 8 then (if b < 4 then (if b < 2 then (if b < 1 then rawFrame01Block1632 else rawFrame01Block1633) else (if b < 3 then rawFrame01Block1634 else rawFrame01Block1635)) else (if b < 6 then (if b < 5 then rawFrame01Block1636 else rawFrame01Block1637) else (if b < 7 then rawFrame01Block1638 else rawFrame01Block1639))) else (if b < 12 then (if b < 10 then (if b < 9 then rawFrame01Block1640 else rawFrame01Block1641) else (if b < 11 then rawFrame01Block1642 else rawFrame01Block1643)) else (if b < 14 then (if b < 13 then rawFrame01Block1644 else rawFrame01Block1645) else (if b < 15 then rawFrame01Block1646 else rawFrame01Block1647)))) else (if b < 24 then (if b < 20 then (if b < 18 then (if b < 17 then rawFrame01Block1648 else rawFrame01Block1649) else (if b < 19 then rawFrame01Block1650 else rawFrame01Block1651)) else (if b < 22 then (if b < 21 then rawFrame01Block1652 else rawFrame01Block1653) else (if b < 23 then rawFrame01Block1654 else rawFrame01Block1655))) else (if b < 28 then (if b < 26 then (if b < 25 then rawFrame01Block1656 else rawFrame01Block1657) else (if b < 27 then rawFrame01Block1658 else rawFrame01Block1659)) else (if b < 30 then (if b < 29 then rawFrame01Block1660 else rawFrame01Block1661) else (if b < 31 then rawFrame01Block1662 else rawFrame01Block1663))))) else #[]
def rawPart01051Previous : Array RawChoiceRecord := rawFrame01Block1631

end TanukiP62.RawSyndromeCover.CertificateData
