import P_6_2.output_graph_raw_syndrome_cover_verification.Frame01Part054
import P_6_2.output_graph_raw_syndrome_cover_verification.Frame01Part053
import P_6_2.output_graph_raw_syndrome_cover_verification.HierarchicalStreams

namespace TanukiP62.RawSyndromeCover.CertificateData
open Hierarchical FiniteCertificateBlocks
set_option maxHeartbeats 0
set_option maxRecDepth 100000

def rawPart01054Lookup (b : Nat) : Array RawChoiceRecord :=
  if b<32 then (if b < 16 then (if b < 8 then (if b < 4 then (if b < 2 then (if b < 1 then rawFrame01Block1728 else rawFrame01Block1729) else (if b < 3 then rawFrame01Block1730 else rawFrame01Block1731)) else (if b < 6 then (if b < 5 then rawFrame01Block1732 else rawFrame01Block1733) else (if b < 7 then rawFrame01Block1734 else rawFrame01Block1735))) else (if b < 12 then (if b < 10 then (if b < 9 then rawFrame01Block1736 else rawFrame01Block1737) else (if b < 11 then rawFrame01Block1738 else rawFrame01Block1739)) else (if b < 14 then (if b < 13 then rawFrame01Block1740 else rawFrame01Block1741) else (if b < 15 then rawFrame01Block1742 else rawFrame01Block1743)))) else (if b < 24 then (if b < 20 then (if b < 18 then (if b < 17 then rawFrame01Block1744 else rawFrame01Block1745) else (if b < 19 then rawFrame01Block1746 else rawFrame01Block1747)) else (if b < 22 then (if b < 21 then rawFrame01Block1748 else rawFrame01Block1749) else (if b < 23 then rawFrame01Block1750 else rawFrame01Block1751))) else (if b < 28 then (if b < 26 then (if b < 25 then rawFrame01Block1752 else rawFrame01Block1753) else (if b < 27 then rawFrame01Block1754 else rawFrame01Block1755)) else (if b < 30 then (if b < 29 then rawFrame01Block1756 else rawFrame01Block1757) else (if b < 31 then rawFrame01Block1758 else rawFrame01Block1759))))) else #[]
def rawPart01054Previous : Array RawChoiceRecord := rawFrame01Block1727

end TanukiP62.RawSyndromeCover.CertificateData
