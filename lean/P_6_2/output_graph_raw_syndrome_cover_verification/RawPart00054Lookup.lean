import P_6_2.output_graph_raw_syndrome_cover_verification.Frame00Part054
import P_6_2.output_graph_raw_syndrome_cover_verification.Frame00Part053
import P_6_2.output_graph_raw_syndrome_cover_verification.HierarchicalStreams

namespace TanukiP62.RawSyndromeCover.CertificateData
open Hierarchical FiniteCertificateBlocks
set_option maxHeartbeats 0
set_option maxRecDepth 100000

def rawPart00054Lookup (b : Nat) : Array RawChoiceRecord :=
  if b<32 then (if b < 16 then (if b < 8 then (if b < 4 then (if b < 2 then (if b < 1 then rawFrame00Block1728 else rawFrame00Block1729) else (if b < 3 then rawFrame00Block1730 else rawFrame00Block1731)) else (if b < 6 then (if b < 5 then rawFrame00Block1732 else rawFrame00Block1733) else (if b < 7 then rawFrame00Block1734 else rawFrame00Block1735))) else (if b < 12 then (if b < 10 then (if b < 9 then rawFrame00Block1736 else rawFrame00Block1737) else (if b < 11 then rawFrame00Block1738 else rawFrame00Block1739)) else (if b < 14 then (if b < 13 then rawFrame00Block1740 else rawFrame00Block1741) else (if b < 15 then rawFrame00Block1742 else rawFrame00Block1743)))) else (if b < 24 then (if b < 20 then (if b < 18 then (if b < 17 then rawFrame00Block1744 else rawFrame00Block1745) else (if b < 19 then rawFrame00Block1746 else rawFrame00Block1747)) else (if b < 22 then (if b < 21 then rawFrame00Block1748 else rawFrame00Block1749) else (if b < 23 then rawFrame00Block1750 else rawFrame00Block1751))) else (if b < 28 then (if b < 26 then (if b < 25 then rawFrame00Block1752 else rawFrame00Block1753) else (if b < 27 then rawFrame00Block1754 else rawFrame00Block1755)) else (if b < 30 then (if b < 29 then rawFrame00Block1756 else rawFrame00Block1757) else (if b < 31 then rawFrame00Block1758 else rawFrame00Block1759))))) else #[]
def rawPart00054Previous : Array RawChoiceRecord := rawFrame00Block1727

end TanukiP62.RawSyndromeCover.CertificateData
