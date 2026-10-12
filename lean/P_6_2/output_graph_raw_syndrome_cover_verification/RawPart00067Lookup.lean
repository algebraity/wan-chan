import P_6_2.output_graph_raw_syndrome_cover_verification.Frame00Part067
import P_6_2.output_graph_raw_syndrome_cover_verification.Frame00Part066
import P_6_2.output_graph_raw_syndrome_cover_verification.HierarchicalStreams

namespace TanukiP62.RawSyndromeCover.CertificateData
open Hierarchical FiniteCertificateBlocks
set_option maxHeartbeats 0
set_option maxRecDepth 100000

def rawPart00067Lookup (b : Nat) : Array RawChoiceRecord :=
  if b<32 then (if b < 16 then (if b < 8 then (if b < 4 then (if b < 2 then (if b < 1 then rawFrame00Block2144 else rawFrame00Block2145) else (if b < 3 then rawFrame00Block2146 else rawFrame00Block2147)) else (if b < 6 then (if b < 5 then rawFrame00Block2148 else rawFrame00Block2149) else (if b < 7 then rawFrame00Block2150 else rawFrame00Block2151))) else (if b < 12 then (if b < 10 then (if b < 9 then rawFrame00Block2152 else rawFrame00Block2153) else (if b < 11 then rawFrame00Block2154 else rawFrame00Block2155)) else (if b < 14 then (if b < 13 then rawFrame00Block2156 else rawFrame00Block2157) else (if b < 15 then rawFrame00Block2158 else rawFrame00Block2159)))) else (if b < 24 then (if b < 20 then (if b < 18 then (if b < 17 then rawFrame00Block2160 else rawFrame00Block2161) else (if b < 19 then rawFrame00Block2162 else rawFrame00Block2163)) else (if b < 22 then (if b < 21 then rawFrame00Block2164 else rawFrame00Block2165) else (if b < 23 then rawFrame00Block2166 else rawFrame00Block2167))) else (if b < 28 then (if b < 26 then (if b < 25 then rawFrame00Block2168 else rawFrame00Block2169) else (if b < 27 then rawFrame00Block2170 else rawFrame00Block2171)) else (if b < 30 then (if b < 29 then rawFrame00Block2172 else rawFrame00Block2173) else (if b < 31 then rawFrame00Block2174 else rawFrame00Block2175))))) else #[]
def rawPart00067Previous : Array RawChoiceRecord := rawFrame00Block2143

end TanukiP62.RawSyndromeCover.CertificateData
