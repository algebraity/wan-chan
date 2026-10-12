import P_6_2.output_graph_raw_syndrome_cover_verification.Frame01Part059
import P_6_2.output_graph_raw_syndrome_cover_verification.Frame01Part058
import P_6_2.output_graph_raw_syndrome_cover_verification.HierarchicalStreams

namespace TanukiP62.RawSyndromeCover.CertificateData
open Hierarchical FiniteCertificateBlocks
set_option maxHeartbeats 0
set_option maxRecDepth 100000

def rawPart01059Lookup (b : Nat) : Array RawChoiceRecord :=
  if b<32 then (if b < 16 then (if b < 8 then (if b < 4 then (if b < 2 then (if b < 1 then rawFrame01Block1888 else rawFrame01Block1889) else (if b < 3 then rawFrame01Block1890 else rawFrame01Block1891)) else (if b < 6 then (if b < 5 then rawFrame01Block1892 else rawFrame01Block1893) else (if b < 7 then rawFrame01Block1894 else rawFrame01Block1895))) else (if b < 12 then (if b < 10 then (if b < 9 then rawFrame01Block1896 else rawFrame01Block1897) else (if b < 11 then rawFrame01Block1898 else rawFrame01Block1899)) else (if b < 14 then (if b < 13 then rawFrame01Block1900 else rawFrame01Block1901) else (if b < 15 then rawFrame01Block1902 else rawFrame01Block1903)))) else (if b < 24 then (if b < 20 then (if b < 18 then (if b < 17 then rawFrame01Block1904 else rawFrame01Block1905) else (if b < 19 then rawFrame01Block1906 else rawFrame01Block1907)) else (if b < 22 then (if b < 21 then rawFrame01Block1908 else rawFrame01Block1909) else (if b < 23 then rawFrame01Block1910 else rawFrame01Block1911))) else (if b < 28 then (if b < 26 then (if b < 25 then rawFrame01Block1912 else rawFrame01Block1913) else (if b < 27 then rawFrame01Block1914 else rawFrame01Block1915)) else (if b < 30 then (if b < 29 then rawFrame01Block1916 else rawFrame01Block1917) else (if b < 31 then rawFrame01Block1918 else rawFrame01Block1919))))) else #[]
def rawPart01059Previous : Array RawChoiceRecord := rawFrame01Block1887

end TanukiP62.RawSyndromeCover.CertificateData
