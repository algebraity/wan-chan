import P_6_2.output_graph_raw_syndrome_cover_verification.Frame01Part055
import P_6_2.output_graph_raw_syndrome_cover_verification.Frame01Part054
import P_6_2.output_graph_raw_syndrome_cover_verification.HierarchicalStreams

namespace TanukiP62.RawSyndromeCover.CertificateData
open Hierarchical FiniteCertificateBlocks
set_option maxHeartbeats 0
set_option maxRecDepth 100000

def rawPart01055Lookup (b : Nat) : Array RawChoiceRecord :=
  if b<32 then (if b < 16 then (if b < 8 then (if b < 4 then (if b < 2 then (if b < 1 then rawFrame01Block1760 else rawFrame01Block1761) else (if b < 3 then rawFrame01Block1762 else rawFrame01Block1763)) else (if b < 6 then (if b < 5 then rawFrame01Block1764 else rawFrame01Block1765) else (if b < 7 then rawFrame01Block1766 else rawFrame01Block1767))) else (if b < 12 then (if b < 10 then (if b < 9 then rawFrame01Block1768 else rawFrame01Block1769) else (if b < 11 then rawFrame01Block1770 else rawFrame01Block1771)) else (if b < 14 then (if b < 13 then rawFrame01Block1772 else rawFrame01Block1773) else (if b < 15 then rawFrame01Block1774 else rawFrame01Block1775)))) else (if b < 24 then (if b < 20 then (if b < 18 then (if b < 17 then rawFrame01Block1776 else rawFrame01Block1777) else (if b < 19 then rawFrame01Block1778 else rawFrame01Block1779)) else (if b < 22 then (if b < 21 then rawFrame01Block1780 else rawFrame01Block1781) else (if b < 23 then rawFrame01Block1782 else rawFrame01Block1783))) else (if b < 28 then (if b < 26 then (if b < 25 then rawFrame01Block1784 else rawFrame01Block1785) else (if b < 27 then rawFrame01Block1786 else rawFrame01Block1787)) else (if b < 30 then (if b < 29 then rawFrame01Block1788 else rawFrame01Block1789) else (if b < 31 then rawFrame01Block1790 else rawFrame01Block1791))))) else #[]
def rawPart01055Previous : Array RawChoiceRecord := rawFrame01Block1759

end TanukiP62.RawSyndromeCover.CertificateData
