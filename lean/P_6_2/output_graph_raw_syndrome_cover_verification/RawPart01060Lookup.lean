import P_6_2.output_graph_raw_syndrome_cover_verification.Frame01Part060
import P_6_2.output_graph_raw_syndrome_cover_verification.Frame01Part059
import P_6_2.output_graph_raw_syndrome_cover_verification.HierarchicalStreams

namespace TanukiP62.RawSyndromeCover.CertificateData
open Hierarchical FiniteCertificateBlocks
set_option maxHeartbeats 0
set_option maxRecDepth 100000

def rawPart01060Lookup (b : Nat) : Array RawChoiceRecord :=
  if b<32 then (if b < 16 then (if b < 8 then (if b < 4 then (if b < 2 then (if b < 1 then rawFrame01Block1920 else rawFrame01Block1921) else (if b < 3 then rawFrame01Block1922 else rawFrame01Block1923)) else (if b < 6 then (if b < 5 then rawFrame01Block1924 else rawFrame01Block1925) else (if b < 7 then rawFrame01Block1926 else rawFrame01Block1927))) else (if b < 12 then (if b < 10 then (if b < 9 then rawFrame01Block1928 else rawFrame01Block1929) else (if b < 11 then rawFrame01Block1930 else rawFrame01Block1931)) else (if b < 14 then (if b < 13 then rawFrame01Block1932 else rawFrame01Block1933) else (if b < 15 then rawFrame01Block1934 else rawFrame01Block1935)))) else (if b < 24 then (if b < 20 then (if b < 18 then (if b < 17 then rawFrame01Block1936 else rawFrame01Block1937) else (if b < 19 then rawFrame01Block1938 else rawFrame01Block1939)) else (if b < 22 then (if b < 21 then rawFrame01Block1940 else rawFrame01Block1941) else (if b < 23 then rawFrame01Block1942 else rawFrame01Block1943))) else (if b < 28 then (if b < 26 then (if b < 25 then rawFrame01Block1944 else rawFrame01Block1945) else (if b < 27 then rawFrame01Block1946 else rawFrame01Block1947)) else (if b < 30 then (if b < 29 then rawFrame01Block1948 else rawFrame01Block1949) else (if b < 31 then rawFrame01Block1950 else rawFrame01Block1951))))) else #[]
def rawPart01060Previous : Array RawChoiceRecord := rawFrame01Block1919

end TanukiP62.RawSyndromeCover.CertificateData
