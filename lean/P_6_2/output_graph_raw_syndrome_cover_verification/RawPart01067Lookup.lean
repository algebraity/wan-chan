import P_6_2.output_graph_raw_syndrome_cover_verification.Frame01Part067
import P_6_2.output_graph_raw_syndrome_cover_verification.Frame01Part066
import P_6_2.output_graph_raw_syndrome_cover_verification.HierarchicalStreams

namespace TanukiP62.RawSyndromeCover.CertificateData
open Hierarchical FiniteCertificateBlocks
set_option maxHeartbeats 0
set_option maxRecDepth 100000

def rawPart01067Lookup (b : Nat) : Array RawChoiceRecord :=
  if b<32 then (if b < 16 then (if b < 8 then (if b < 4 then (if b < 2 then (if b < 1 then rawFrame01Block2144 else rawFrame01Block2145) else (if b < 3 then rawFrame01Block2146 else rawFrame01Block2147)) else (if b < 6 then (if b < 5 then rawFrame01Block2148 else rawFrame01Block2149) else (if b < 7 then rawFrame01Block2150 else rawFrame01Block2151))) else (if b < 12 then (if b < 10 then (if b < 9 then rawFrame01Block2152 else rawFrame01Block2153) else (if b < 11 then rawFrame01Block2154 else rawFrame01Block2155)) else (if b < 14 then (if b < 13 then rawFrame01Block2156 else rawFrame01Block2157) else (if b < 15 then rawFrame01Block2158 else rawFrame01Block2159)))) else (if b < 24 then (if b < 20 then (if b < 18 then (if b < 17 then rawFrame01Block2160 else rawFrame01Block2161) else (if b < 19 then rawFrame01Block2162 else rawFrame01Block2163)) else (if b < 22 then (if b < 21 then rawFrame01Block2164 else rawFrame01Block2165) else (if b < 23 then rawFrame01Block2166 else rawFrame01Block2167))) else (if b < 28 then (if b < 26 then (if b < 25 then rawFrame01Block2168 else rawFrame01Block2169) else (if b < 27 then rawFrame01Block2170 else rawFrame01Block2171)) else (if b < 30 then (if b < 29 then rawFrame01Block2172 else rawFrame01Block2173) else (if b < 31 then rawFrame01Block2174 else rawFrame01Block2175))))) else #[]
def rawPart01067Previous : Array RawChoiceRecord := rawFrame01Block2143

end TanukiP62.RawSyndromeCover.CertificateData
