import P_6_2.output_graph_raw_syndrome_cover_verification.Frame01Part058
import P_6_2.output_graph_raw_syndrome_cover_verification.Frame01Part057
import P_6_2.output_graph_raw_syndrome_cover_verification.HierarchicalStreams

namespace TanukiP62.RawSyndromeCover.CertificateData
open Hierarchical FiniteCertificateBlocks
set_option maxHeartbeats 0
set_option maxRecDepth 100000

def rawPart01058Lookup (b : Nat) : Array RawChoiceRecord :=
  if b<32 then (if b < 16 then (if b < 8 then (if b < 4 then (if b < 2 then (if b < 1 then rawFrame01Block1856 else rawFrame01Block1857) else (if b < 3 then rawFrame01Block1858 else rawFrame01Block1859)) else (if b < 6 then (if b < 5 then rawFrame01Block1860 else rawFrame01Block1861) else (if b < 7 then rawFrame01Block1862 else rawFrame01Block1863))) else (if b < 12 then (if b < 10 then (if b < 9 then rawFrame01Block1864 else rawFrame01Block1865) else (if b < 11 then rawFrame01Block1866 else rawFrame01Block1867)) else (if b < 14 then (if b < 13 then rawFrame01Block1868 else rawFrame01Block1869) else (if b < 15 then rawFrame01Block1870 else rawFrame01Block1871)))) else (if b < 24 then (if b < 20 then (if b < 18 then (if b < 17 then rawFrame01Block1872 else rawFrame01Block1873) else (if b < 19 then rawFrame01Block1874 else rawFrame01Block1875)) else (if b < 22 then (if b < 21 then rawFrame01Block1876 else rawFrame01Block1877) else (if b < 23 then rawFrame01Block1878 else rawFrame01Block1879))) else (if b < 28 then (if b < 26 then (if b < 25 then rawFrame01Block1880 else rawFrame01Block1881) else (if b < 27 then rawFrame01Block1882 else rawFrame01Block1883)) else (if b < 30 then (if b < 29 then rawFrame01Block1884 else rawFrame01Block1885) else (if b < 31 then rawFrame01Block1886 else rawFrame01Block1887))))) else #[]
def rawPart01058Previous : Array RawChoiceRecord := rawFrame01Block1855

end TanukiP62.RawSyndromeCover.CertificateData
