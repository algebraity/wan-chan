import P_6_2.output_graph_raw_syndrome_cover_verification.Frame01Part057
import P_6_2.output_graph_raw_syndrome_cover_verification.Frame01Part056
import P_6_2.output_graph_raw_syndrome_cover_verification.HierarchicalStreams

namespace TanukiP62.RawSyndromeCover.CertificateData
open Hierarchical FiniteCertificateBlocks
set_option maxHeartbeats 0
set_option maxRecDepth 100000

def rawPart01057Lookup (b : Nat) : Array RawChoiceRecord :=
  if b<32 then (if b < 16 then (if b < 8 then (if b < 4 then (if b < 2 then (if b < 1 then rawFrame01Block1824 else rawFrame01Block1825) else (if b < 3 then rawFrame01Block1826 else rawFrame01Block1827)) else (if b < 6 then (if b < 5 then rawFrame01Block1828 else rawFrame01Block1829) else (if b < 7 then rawFrame01Block1830 else rawFrame01Block1831))) else (if b < 12 then (if b < 10 then (if b < 9 then rawFrame01Block1832 else rawFrame01Block1833) else (if b < 11 then rawFrame01Block1834 else rawFrame01Block1835)) else (if b < 14 then (if b < 13 then rawFrame01Block1836 else rawFrame01Block1837) else (if b < 15 then rawFrame01Block1838 else rawFrame01Block1839)))) else (if b < 24 then (if b < 20 then (if b < 18 then (if b < 17 then rawFrame01Block1840 else rawFrame01Block1841) else (if b < 19 then rawFrame01Block1842 else rawFrame01Block1843)) else (if b < 22 then (if b < 21 then rawFrame01Block1844 else rawFrame01Block1845) else (if b < 23 then rawFrame01Block1846 else rawFrame01Block1847))) else (if b < 28 then (if b < 26 then (if b < 25 then rawFrame01Block1848 else rawFrame01Block1849) else (if b < 27 then rawFrame01Block1850 else rawFrame01Block1851)) else (if b < 30 then (if b < 29 then rawFrame01Block1852 else rawFrame01Block1853) else (if b < 31 then rawFrame01Block1854 else rawFrame01Block1855))))) else #[]
def rawPart01057Previous : Array RawChoiceRecord := rawFrame01Block1823

end TanukiP62.RawSyndromeCover.CertificateData
