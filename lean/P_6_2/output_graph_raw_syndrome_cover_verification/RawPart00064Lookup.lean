import P_6_2.output_graph_raw_syndrome_cover_verification.Frame00Part064
import P_6_2.output_graph_raw_syndrome_cover_verification.Frame00Part063
import P_6_2.output_graph_raw_syndrome_cover_verification.HierarchicalStreams

namespace TanukiP62.RawSyndromeCover.CertificateData
open Hierarchical FiniteCertificateBlocks
set_option maxHeartbeats 0
set_option maxRecDepth 100000

def rawPart00064Lookup (b : Nat) : Array RawChoiceRecord :=
  if b<32 then (if b < 16 then (if b < 8 then (if b < 4 then (if b < 2 then (if b < 1 then rawFrame00Block2048 else rawFrame00Block2049) else (if b < 3 then rawFrame00Block2050 else rawFrame00Block2051)) else (if b < 6 then (if b < 5 then rawFrame00Block2052 else rawFrame00Block2053) else (if b < 7 then rawFrame00Block2054 else rawFrame00Block2055))) else (if b < 12 then (if b < 10 then (if b < 9 then rawFrame00Block2056 else rawFrame00Block2057) else (if b < 11 then rawFrame00Block2058 else rawFrame00Block2059)) else (if b < 14 then (if b < 13 then rawFrame00Block2060 else rawFrame00Block2061) else (if b < 15 then rawFrame00Block2062 else rawFrame00Block2063)))) else (if b < 24 then (if b < 20 then (if b < 18 then (if b < 17 then rawFrame00Block2064 else rawFrame00Block2065) else (if b < 19 then rawFrame00Block2066 else rawFrame00Block2067)) else (if b < 22 then (if b < 21 then rawFrame00Block2068 else rawFrame00Block2069) else (if b < 23 then rawFrame00Block2070 else rawFrame00Block2071))) else (if b < 28 then (if b < 26 then (if b < 25 then rawFrame00Block2072 else rawFrame00Block2073) else (if b < 27 then rawFrame00Block2074 else rawFrame00Block2075)) else (if b < 30 then (if b < 29 then rawFrame00Block2076 else rawFrame00Block2077) else (if b < 31 then rawFrame00Block2078 else rawFrame00Block2079))))) else #[]
def rawPart00064Previous : Array RawChoiceRecord := rawFrame00Block2047

end TanukiP62.RawSyndromeCover.CertificateData
