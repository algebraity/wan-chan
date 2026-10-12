import P_6_2.output_graph_raw_syndrome_cover_verification.Frame00Part051
import P_6_2.output_graph_raw_syndrome_cover_verification.Frame00Part050
import P_6_2.output_graph_raw_syndrome_cover_verification.HierarchicalStreams

namespace TanukiP62.RawSyndromeCover.CertificateData
open Hierarchical FiniteCertificateBlocks
set_option maxHeartbeats 0
set_option maxRecDepth 100000

def rawPart00051Lookup (b : Nat) : Array RawChoiceRecord :=
  if b<32 then (if b < 16 then (if b < 8 then (if b < 4 then (if b < 2 then (if b < 1 then rawFrame00Block1632 else rawFrame00Block1633) else (if b < 3 then rawFrame00Block1634 else rawFrame00Block1635)) else (if b < 6 then (if b < 5 then rawFrame00Block1636 else rawFrame00Block1637) else (if b < 7 then rawFrame00Block1638 else rawFrame00Block1639))) else (if b < 12 then (if b < 10 then (if b < 9 then rawFrame00Block1640 else rawFrame00Block1641) else (if b < 11 then rawFrame00Block1642 else rawFrame00Block1643)) else (if b < 14 then (if b < 13 then rawFrame00Block1644 else rawFrame00Block1645) else (if b < 15 then rawFrame00Block1646 else rawFrame00Block1647)))) else (if b < 24 then (if b < 20 then (if b < 18 then (if b < 17 then rawFrame00Block1648 else rawFrame00Block1649) else (if b < 19 then rawFrame00Block1650 else rawFrame00Block1651)) else (if b < 22 then (if b < 21 then rawFrame00Block1652 else rawFrame00Block1653) else (if b < 23 then rawFrame00Block1654 else rawFrame00Block1655))) else (if b < 28 then (if b < 26 then (if b < 25 then rawFrame00Block1656 else rawFrame00Block1657) else (if b < 27 then rawFrame00Block1658 else rawFrame00Block1659)) else (if b < 30 then (if b < 29 then rawFrame00Block1660 else rawFrame00Block1661) else (if b < 31 then rawFrame00Block1662 else rawFrame00Block1663))))) else #[]
def rawPart00051Previous : Array RawChoiceRecord := rawFrame00Block1631

end TanukiP62.RawSyndromeCover.CertificateData
