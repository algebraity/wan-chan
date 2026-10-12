import P_6_2.output_graph_raw_syndrome_cover_verification.Frame00Part068
import P_6_2.output_graph_raw_syndrome_cover_verification.Frame00Part067
import P_6_2.output_graph_raw_syndrome_cover_verification.HierarchicalStreams

namespace TanukiP62.RawSyndromeCover.CertificateData
open Hierarchical FiniteCertificateBlocks
set_option maxHeartbeats 0
set_option maxRecDepth 100000

def rawPart00068Lookup (b : Nat) : Array RawChoiceRecord :=
  if b<32 then (if b < 16 then (if b < 8 then (if b < 4 then (if b < 2 then (if b < 1 then rawFrame00Block2176 else rawFrame00Block2177) else (if b < 3 then rawFrame00Block2178 else rawFrame00Block2179)) else (if b < 6 then (if b < 5 then rawFrame00Block2180 else rawFrame00Block2181) else (if b < 7 then rawFrame00Block2182 else rawFrame00Block2183))) else (if b < 12 then (if b < 10 then (if b < 9 then rawFrame00Block2184 else rawFrame00Block2185) else (if b < 11 then rawFrame00Block2186 else rawFrame00Block2187)) else (if b < 14 then (if b < 13 then rawFrame00Block2188 else rawFrame00Block2189) else (if b < 15 then rawFrame00Block2190 else rawFrame00Block2191)))) else (if b < 24 then (if b < 20 then (if b < 18 then (if b < 17 then rawFrame00Block2192 else rawFrame00Block2193) else (if b < 19 then rawFrame00Block2194 else rawFrame00Block2195)) else (if b < 22 then (if b < 21 then rawFrame00Block2196 else rawFrame00Block2197) else (if b < 23 then rawFrame00Block2198 else rawFrame00Block2199))) else (if b < 28 then (if b < 26 then (if b < 25 then rawFrame00Block2200 else rawFrame00Block2201) else (if b < 27 then rawFrame00Block2202 else rawFrame00Block2203)) else (if b < 30 then (if b < 29 then rawFrame00Block2204 else rawFrame00Block2205) else (if b < 31 then rawFrame00Block2206 else rawFrame00Block2207))))) else #[]
def rawPart00068Previous : Array RawChoiceRecord := rawFrame00Block2175

end TanukiP62.RawSyndromeCover.CertificateData
