import P_6_2.output_graph_raw_syndrome_cover_verification.Frame00Part061
import P_6_2.output_graph_raw_syndrome_cover_verification.Frame00Part060
import P_6_2.output_graph_raw_syndrome_cover_verification.HierarchicalStreams

namespace TanukiP62.RawSyndromeCover.CertificateData
open Hierarchical FiniteCertificateBlocks
set_option maxHeartbeats 0
set_option maxRecDepth 100000

def rawPart00061Lookup (b : Nat) : Array RawChoiceRecord :=
  if b<32 then (if b < 16 then (if b < 8 then (if b < 4 then (if b < 2 then (if b < 1 then rawFrame00Block1952 else rawFrame00Block1953) else (if b < 3 then rawFrame00Block1954 else rawFrame00Block1955)) else (if b < 6 then (if b < 5 then rawFrame00Block1956 else rawFrame00Block1957) else (if b < 7 then rawFrame00Block1958 else rawFrame00Block1959))) else (if b < 12 then (if b < 10 then (if b < 9 then rawFrame00Block1960 else rawFrame00Block1961) else (if b < 11 then rawFrame00Block1962 else rawFrame00Block1963)) else (if b < 14 then (if b < 13 then rawFrame00Block1964 else rawFrame00Block1965) else (if b < 15 then rawFrame00Block1966 else rawFrame00Block1967)))) else (if b < 24 then (if b < 20 then (if b < 18 then (if b < 17 then rawFrame00Block1968 else rawFrame00Block1969) else (if b < 19 then rawFrame00Block1970 else rawFrame00Block1971)) else (if b < 22 then (if b < 21 then rawFrame00Block1972 else rawFrame00Block1973) else (if b < 23 then rawFrame00Block1974 else rawFrame00Block1975))) else (if b < 28 then (if b < 26 then (if b < 25 then rawFrame00Block1976 else rawFrame00Block1977) else (if b < 27 then rawFrame00Block1978 else rawFrame00Block1979)) else (if b < 30 then (if b < 29 then rawFrame00Block1980 else rawFrame00Block1981) else (if b < 31 then rawFrame00Block1982 else rawFrame00Block1983))))) else #[]
def rawPart00061Previous : Array RawChoiceRecord := rawFrame00Block1951

end TanukiP62.RawSyndromeCover.CertificateData
