import P_6_2.output_graph_raw_syndrome_cover_verification.Frame01Part064
import P_6_2.output_graph_raw_syndrome_cover_verification.Frame01Part063
import P_6_2.output_graph_raw_syndrome_cover_verification.HierarchicalStreams

namespace TanukiP62.RawSyndromeCover.CertificateData
open Hierarchical FiniteCertificateBlocks
set_option maxHeartbeats 0
set_option maxRecDepth 100000

def rawPart01064Lookup (b : Nat) : Array RawChoiceRecord :=
  if b<32 then (if b < 16 then (if b < 8 then (if b < 4 then (if b < 2 then (if b < 1 then rawFrame01Block2048 else rawFrame01Block2049) else (if b < 3 then rawFrame01Block2050 else rawFrame01Block2051)) else (if b < 6 then (if b < 5 then rawFrame01Block2052 else rawFrame01Block2053) else (if b < 7 then rawFrame01Block2054 else rawFrame01Block2055))) else (if b < 12 then (if b < 10 then (if b < 9 then rawFrame01Block2056 else rawFrame01Block2057) else (if b < 11 then rawFrame01Block2058 else rawFrame01Block2059)) else (if b < 14 then (if b < 13 then rawFrame01Block2060 else rawFrame01Block2061) else (if b < 15 then rawFrame01Block2062 else rawFrame01Block2063)))) else (if b < 24 then (if b < 20 then (if b < 18 then (if b < 17 then rawFrame01Block2064 else rawFrame01Block2065) else (if b < 19 then rawFrame01Block2066 else rawFrame01Block2067)) else (if b < 22 then (if b < 21 then rawFrame01Block2068 else rawFrame01Block2069) else (if b < 23 then rawFrame01Block2070 else rawFrame01Block2071))) else (if b < 28 then (if b < 26 then (if b < 25 then rawFrame01Block2072 else rawFrame01Block2073) else (if b < 27 then rawFrame01Block2074 else rawFrame01Block2075)) else (if b < 30 then (if b < 29 then rawFrame01Block2076 else rawFrame01Block2077) else (if b < 31 then rawFrame01Block2078 else rawFrame01Block2079))))) else #[]
def rawPart01064Previous : Array RawChoiceRecord := rawFrame01Block2047

end TanukiP62.RawSyndromeCover.CertificateData
