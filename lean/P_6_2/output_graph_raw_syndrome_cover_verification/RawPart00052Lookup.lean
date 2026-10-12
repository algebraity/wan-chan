import P_6_2.output_graph_raw_syndrome_cover_verification.Frame00Part052
import P_6_2.output_graph_raw_syndrome_cover_verification.Frame00Part051
import P_6_2.output_graph_raw_syndrome_cover_verification.HierarchicalStreams

namespace TanukiP62.RawSyndromeCover.CertificateData
open Hierarchical FiniteCertificateBlocks
set_option maxHeartbeats 0
set_option maxRecDepth 100000

def rawPart00052Lookup (b : Nat) : Array RawChoiceRecord :=
  if b<32 then (if b < 16 then (if b < 8 then (if b < 4 then (if b < 2 then (if b < 1 then rawFrame00Block1664 else rawFrame00Block1665) else (if b < 3 then rawFrame00Block1666 else rawFrame00Block1667)) else (if b < 6 then (if b < 5 then rawFrame00Block1668 else rawFrame00Block1669) else (if b < 7 then rawFrame00Block1670 else rawFrame00Block1671))) else (if b < 12 then (if b < 10 then (if b < 9 then rawFrame00Block1672 else rawFrame00Block1673) else (if b < 11 then rawFrame00Block1674 else rawFrame00Block1675)) else (if b < 14 then (if b < 13 then rawFrame00Block1676 else rawFrame00Block1677) else (if b < 15 then rawFrame00Block1678 else rawFrame00Block1679)))) else (if b < 24 then (if b < 20 then (if b < 18 then (if b < 17 then rawFrame00Block1680 else rawFrame00Block1681) else (if b < 19 then rawFrame00Block1682 else rawFrame00Block1683)) else (if b < 22 then (if b < 21 then rawFrame00Block1684 else rawFrame00Block1685) else (if b < 23 then rawFrame00Block1686 else rawFrame00Block1687))) else (if b < 28 then (if b < 26 then (if b < 25 then rawFrame00Block1688 else rawFrame00Block1689) else (if b < 27 then rawFrame00Block1690 else rawFrame00Block1691)) else (if b < 30 then (if b < 29 then rawFrame00Block1692 else rawFrame00Block1693) else (if b < 31 then rawFrame00Block1694 else rawFrame00Block1695))))) else #[]
def rawPart00052Previous : Array RawChoiceRecord := rawFrame00Block1663

end TanukiP62.RawSyndromeCover.CertificateData
