import P_6_2.output_graph_raw_syndrome_cover_verification.Frame00Part059
import P_6_2.output_graph_raw_syndrome_cover_verification.Frame00Part058
import P_6_2.output_graph_raw_syndrome_cover_verification.HierarchicalStreams

namespace TanukiP62.RawSyndromeCover.CertificateData
open Hierarchical FiniteCertificateBlocks
set_option maxHeartbeats 0
set_option maxRecDepth 100000

def rawPart00059Lookup (b : Nat) : Array RawChoiceRecord :=
  if b<32 then (if b < 16 then (if b < 8 then (if b < 4 then (if b < 2 then (if b < 1 then rawFrame00Block1888 else rawFrame00Block1889) else (if b < 3 then rawFrame00Block1890 else rawFrame00Block1891)) else (if b < 6 then (if b < 5 then rawFrame00Block1892 else rawFrame00Block1893) else (if b < 7 then rawFrame00Block1894 else rawFrame00Block1895))) else (if b < 12 then (if b < 10 then (if b < 9 then rawFrame00Block1896 else rawFrame00Block1897) else (if b < 11 then rawFrame00Block1898 else rawFrame00Block1899)) else (if b < 14 then (if b < 13 then rawFrame00Block1900 else rawFrame00Block1901) else (if b < 15 then rawFrame00Block1902 else rawFrame00Block1903)))) else (if b < 24 then (if b < 20 then (if b < 18 then (if b < 17 then rawFrame00Block1904 else rawFrame00Block1905) else (if b < 19 then rawFrame00Block1906 else rawFrame00Block1907)) else (if b < 22 then (if b < 21 then rawFrame00Block1908 else rawFrame00Block1909) else (if b < 23 then rawFrame00Block1910 else rawFrame00Block1911))) else (if b < 28 then (if b < 26 then (if b < 25 then rawFrame00Block1912 else rawFrame00Block1913) else (if b < 27 then rawFrame00Block1914 else rawFrame00Block1915)) else (if b < 30 then (if b < 29 then rawFrame00Block1916 else rawFrame00Block1917) else (if b < 31 then rawFrame00Block1918 else rawFrame00Block1919))))) else #[]
def rawPart00059Previous : Array RawChoiceRecord := rawFrame00Block1887

end TanukiP62.RawSyndromeCover.CertificateData
