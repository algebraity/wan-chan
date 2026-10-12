import P_6_2.output_graph_raw_syndrome_cover_verification.Frame00Part057
import P_6_2.output_graph_raw_syndrome_cover_verification.Frame00Part056
import P_6_2.output_graph_raw_syndrome_cover_verification.HierarchicalStreams

namespace TanukiP62.RawSyndromeCover.CertificateData
open Hierarchical FiniteCertificateBlocks
set_option maxHeartbeats 0
set_option maxRecDepth 100000

def rawPart00057Lookup (b : Nat) : Array RawChoiceRecord :=
  if b<32 then (if b < 16 then (if b < 8 then (if b < 4 then (if b < 2 then (if b < 1 then rawFrame00Block1824 else rawFrame00Block1825) else (if b < 3 then rawFrame00Block1826 else rawFrame00Block1827)) else (if b < 6 then (if b < 5 then rawFrame00Block1828 else rawFrame00Block1829) else (if b < 7 then rawFrame00Block1830 else rawFrame00Block1831))) else (if b < 12 then (if b < 10 then (if b < 9 then rawFrame00Block1832 else rawFrame00Block1833) else (if b < 11 then rawFrame00Block1834 else rawFrame00Block1835)) else (if b < 14 then (if b < 13 then rawFrame00Block1836 else rawFrame00Block1837) else (if b < 15 then rawFrame00Block1838 else rawFrame00Block1839)))) else (if b < 24 then (if b < 20 then (if b < 18 then (if b < 17 then rawFrame00Block1840 else rawFrame00Block1841) else (if b < 19 then rawFrame00Block1842 else rawFrame00Block1843)) else (if b < 22 then (if b < 21 then rawFrame00Block1844 else rawFrame00Block1845) else (if b < 23 then rawFrame00Block1846 else rawFrame00Block1847))) else (if b < 28 then (if b < 26 then (if b < 25 then rawFrame00Block1848 else rawFrame00Block1849) else (if b < 27 then rawFrame00Block1850 else rawFrame00Block1851)) else (if b < 30 then (if b < 29 then rawFrame00Block1852 else rawFrame00Block1853) else (if b < 31 then rawFrame00Block1854 else rawFrame00Block1855))))) else #[]
def rawPart00057Previous : Array RawChoiceRecord := rawFrame00Block1823

end TanukiP62.RawSyndromeCover.CertificateData
