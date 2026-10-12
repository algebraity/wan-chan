import P_6_2.output_graph_raw_syndrome_cover_verification.Frame01Part052
import P_6_2.output_graph_raw_syndrome_cover_verification.Frame01Part051
import P_6_2.output_graph_raw_syndrome_cover_verification.HierarchicalStreams

namespace TanukiP62.RawSyndromeCover.CertificateData
open Hierarchical FiniteCertificateBlocks
set_option maxHeartbeats 0
set_option maxRecDepth 100000

def rawPart01052Lookup (b : Nat) : Array RawChoiceRecord :=
  if b<32 then (if b < 16 then (if b < 8 then (if b < 4 then (if b < 2 then (if b < 1 then rawFrame01Block1664 else rawFrame01Block1665) else (if b < 3 then rawFrame01Block1666 else rawFrame01Block1667)) else (if b < 6 then (if b < 5 then rawFrame01Block1668 else rawFrame01Block1669) else (if b < 7 then rawFrame01Block1670 else rawFrame01Block1671))) else (if b < 12 then (if b < 10 then (if b < 9 then rawFrame01Block1672 else rawFrame01Block1673) else (if b < 11 then rawFrame01Block1674 else rawFrame01Block1675)) else (if b < 14 then (if b < 13 then rawFrame01Block1676 else rawFrame01Block1677) else (if b < 15 then rawFrame01Block1678 else rawFrame01Block1679)))) else (if b < 24 then (if b < 20 then (if b < 18 then (if b < 17 then rawFrame01Block1680 else rawFrame01Block1681) else (if b < 19 then rawFrame01Block1682 else rawFrame01Block1683)) else (if b < 22 then (if b < 21 then rawFrame01Block1684 else rawFrame01Block1685) else (if b < 23 then rawFrame01Block1686 else rawFrame01Block1687))) else (if b < 28 then (if b < 26 then (if b < 25 then rawFrame01Block1688 else rawFrame01Block1689) else (if b < 27 then rawFrame01Block1690 else rawFrame01Block1691)) else (if b < 30 then (if b < 29 then rawFrame01Block1692 else rawFrame01Block1693) else (if b < 31 then rawFrame01Block1694 else rawFrame01Block1695))))) else #[]
def rawPart01052Previous : Array RawChoiceRecord := rawFrame01Block1663

end TanukiP62.RawSyndromeCover.CertificateData
