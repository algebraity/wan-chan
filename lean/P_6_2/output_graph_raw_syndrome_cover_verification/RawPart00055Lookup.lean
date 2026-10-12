import P_6_2.output_graph_raw_syndrome_cover_verification.Frame00Part055
import P_6_2.output_graph_raw_syndrome_cover_verification.Frame00Part054
import P_6_2.output_graph_raw_syndrome_cover_verification.HierarchicalStreams

namespace TanukiP62.RawSyndromeCover.CertificateData
open Hierarchical FiniteCertificateBlocks
set_option maxHeartbeats 0
set_option maxRecDepth 100000

def rawPart00055Lookup (b : Nat) : Array RawChoiceRecord :=
  if b<32 then (if b < 16 then (if b < 8 then (if b < 4 then (if b < 2 then (if b < 1 then rawFrame00Block1760 else rawFrame00Block1761) else (if b < 3 then rawFrame00Block1762 else rawFrame00Block1763)) else (if b < 6 then (if b < 5 then rawFrame00Block1764 else rawFrame00Block1765) else (if b < 7 then rawFrame00Block1766 else rawFrame00Block1767))) else (if b < 12 then (if b < 10 then (if b < 9 then rawFrame00Block1768 else rawFrame00Block1769) else (if b < 11 then rawFrame00Block1770 else rawFrame00Block1771)) else (if b < 14 then (if b < 13 then rawFrame00Block1772 else rawFrame00Block1773) else (if b < 15 then rawFrame00Block1774 else rawFrame00Block1775)))) else (if b < 24 then (if b < 20 then (if b < 18 then (if b < 17 then rawFrame00Block1776 else rawFrame00Block1777) else (if b < 19 then rawFrame00Block1778 else rawFrame00Block1779)) else (if b < 22 then (if b < 21 then rawFrame00Block1780 else rawFrame00Block1781) else (if b < 23 then rawFrame00Block1782 else rawFrame00Block1783))) else (if b < 28 then (if b < 26 then (if b < 25 then rawFrame00Block1784 else rawFrame00Block1785) else (if b < 27 then rawFrame00Block1786 else rawFrame00Block1787)) else (if b < 30 then (if b < 29 then rawFrame00Block1788 else rawFrame00Block1789) else (if b < 31 then rawFrame00Block1790 else rawFrame00Block1791))))) else #[]
def rawPart00055Previous : Array RawChoiceRecord := rawFrame00Block1759

end TanukiP62.RawSyndromeCover.CertificateData
