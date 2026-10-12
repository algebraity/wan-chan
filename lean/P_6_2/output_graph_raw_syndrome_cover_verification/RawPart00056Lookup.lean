import P_6_2.output_graph_raw_syndrome_cover_verification.Frame00Part056
import P_6_2.output_graph_raw_syndrome_cover_verification.Frame00Part055
import P_6_2.output_graph_raw_syndrome_cover_verification.HierarchicalStreams

namespace TanukiP62.RawSyndromeCover.CertificateData
open Hierarchical FiniteCertificateBlocks
set_option maxHeartbeats 0
set_option maxRecDepth 100000

def rawPart00056Lookup (b : Nat) : Array RawChoiceRecord :=
  if b<32 then (if b < 16 then (if b < 8 then (if b < 4 then (if b < 2 then (if b < 1 then rawFrame00Block1792 else rawFrame00Block1793) else (if b < 3 then rawFrame00Block1794 else rawFrame00Block1795)) else (if b < 6 then (if b < 5 then rawFrame00Block1796 else rawFrame00Block1797) else (if b < 7 then rawFrame00Block1798 else rawFrame00Block1799))) else (if b < 12 then (if b < 10 then (if b < 9 then rawFrame00Block1800 else rawFrame00Block1801) else (if b < 11 then rawFrame00Block1802 else rawFrame00Block1803)) else (if b < 14 then (if b < 13 then rawFrame00Block1804 else rawFrame00Block1805) else (if b < 15 then rawFrame00Block1806 else rawFrame00Block1807)))) else (if b < 24 then (if b < 20 then (if b < 18 then (if b < 17 then rawFrame00Block1808 else rawFrame00Block1809) else (if b < 19 then rawFrame00Block1810 else rawFrame00Block1811)) else (if b < 22 then (if b < 21 then rawFrame00Block1812 else rawFrame00Block1813) else (if b < 23 then rawFrame00Block1814 else rawFrame00Block1815))) else (if b < 28 then (if b < 26 then (if b < 25 then rawFrame00Block1816 else rawFrame00Block1817) else (if b < 27 then rawFrame00Block1818 else rawFrame00Block1819)) else (if b < 30 then (if b < 29 then rawFrame00Block1820 else rawFrame00Block1821) else (if b < 31 then rawFrame00Block1822 else rawFrame00Block1823))))) else #[]
def rawPart00056Previous : Array RawChoiceRecord := rawFrame00Block1791

end TanukiP62.RawSyndromeCover.CertificateData
