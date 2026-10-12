import P_6_2.output_graph_raw_syndrome_cover_verification.Frame00Part060
import P_6_2.output_graph_raw_syndrome_cover_verification.Frame00Part059
import P_6_2.output_graph_raw_syndrome_cover_verification.HierarchicalStreams

namespace TanukiP62.RawSyndromeCover.CertificateData
open Hierarchical FiniteCertificateBlocks
set_option maxHeartbeats 0
set_option maxRecDepth 100000

def rawPart00060Lookup (b : Nat) : Array RawChoiceRecord :=
  if b<32 then (if b < 16 then (if b < 8 then (if b < 4 then (if b < 2 then (if b < 1 then rawFrame00Block1920 else rawFrame00Block1921) else (if b < 3 then rawFrame00Block1922 else rawFrame00Block1923)) else (if b < 6 then (if b < 5 then rawFrame00Block1924 else rawFrame00Block1925) else (if b < 7 then rawFrame00Block1926 else rawFrame00Block1927))) else (if b < 12 then (if b < 10 then (if b < 9 then rawFrame00Block1928 else rawFrame00Block1929) else (if b < 11 then rawFrame00Block1930 else rawFrame00Block1931)) else (if b < 14 then (if b < 13 then rawFrame00Block1932 else rawFrame00Block1933) else (if b < 15 then rawFrame00Block1934 else rawFrame00Block1935)))) else (if b < 24 then (if b < 20 then (if b < 18 then (if b < 17 then rawFrame00Block1936 else rawFrame00Block1937) else (if b < 19 then rawFrame00Block1938 else rawFrame00Block1939)) else (if b < 22 then (if b < 21 then rawFrame00Block1940 else rawFrame00Block1941) else (if b < 23 then rawFrame00Block1942 else rawFrame00Block1943))) else (if b < 28 then (if b < 26 then (if b < 25 then rawFrame00Block1944 else rawFrame00Block1945) else (if b < 27 then rawFrame00Block1946 else rawFrame00Block1947)) else (if b < 30 then (if b < 29 then rawFrame00Block1948 else rawFrame00Block1949) else (if b < 31 then rawFrame00Block1950 else rawFrame00Block1951))))) else #[]
def rawPart00060Previous : Array RawChoiceRecord := rawFrame00Block1919

end TanukiP62.RawSyndromeCover.CertificateData
