import P_6_2.output_graph_raw_syndrome_cover_verification.Frame01Part061
import P_6_2.output_graph_raw_syndrome_cover_verification.Frame01Part060
import P_6_2.output_graph_raw_syndrome_cover_verification.HierarchicalStreams

namespace TanukiP62.RawSyndromeCover.CertificateData
open Hierarchical FiniteCertificateBlocks
set_option maxHeartbeats 0
set_option maxRecDepth 100000

def rawPart01061Lookup (b : Nat) : Array RawChoiceRecord :=
  if b<32 then (if b < 16 then (if b < 8 then (if b < 4 then (if b < 2 then (if b < 1 then rawFrame01Block1952 else rawFrame01Block1953) else (if b < 3 then rawFrame01Block1954 else rawFrame01Block1955)) else (if b < 6 then (if b < 5 then rawFrame01Block1956 else rawFrame01Block1957) else (if b < 7 then rawFrame01Block1958 else rawFrame01Block1959))) else (if b < 12 then (if b < 10 then (if b < 9 then rawFrame01Block1960 else rawFrame01Block1961) else (if b < 11 then rawFrame01Block1962 else rawFrame01Block1963)) else (if b < 14 then (if b < 13 then rawFrame01Block1964 else rawFrame01Block1965) else (if b < 15 then rawFrame01Block1966 else rawFrame01Block1967)))) else (if b < 24 then (if b < 20 then (if b < 18 then (if b < 17 then rawFrame01Block1968 else rawFrame01Block1969) else (if b < 19 then rawFrame01Block1970 else rawFrame01Block1971)) else (if b < 22 then (if b < 21 then rawFrame01Block1972 else rawFrame01Block1973) else (if b < 23 then rawFrame01Block1974 else rawFrame01Block1975))) else (if b < 28 then (if b < 26 then (if b < 25 then rawFrame01Block1976 else rawFrame01Block1977) else (if b < 27 then rawFrame01Block1978 else rawFrame01Block1979)) else (if b < 30 then (if b < 29 then rawFrame01Block1980 else rawFrame01Block1981) else (if b < 31 then rawFrame01Block1982 else rawFrame01Block1983))))) else #[]
def rawPart01061Previous : Array RawChoiceRecord := rawFrame01Block1951

end TanukiP62.RawSyndromeCover.CertificateData
