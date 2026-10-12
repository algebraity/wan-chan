import P_6_2.output_graph_raw_syndrome_cover_verification.Frame00Part092
import P_6_2.output_graph_raw_syndrome_cover_verification.Frame00Part091
import P_6_2.output_graph_raw_syndrome_cover_verification.HierarchicalStreams

namespace TanukiP62.RawSyndromeCover.CertificateData
open Hierarchical FiniteCertificateBlocks
set_option maxHeartbeats 0
set_option maxRecDepth 100000

def rawPart00092Lookup (b : Nat) : Array RawChoiceRecord :=
  if b<32 then (if b < 16 then (if b < 8 then (if b < 4 then (if b < 2 then (if b < 1 then rawFrame00Block2944 else rawFrame00Block2945) else (if b < 3 then rawFrame00Block2946 else rawFrame00Block2947)) else (if b < 6 then (if b < 5 then rawFrame00Block2948 else rawFrame00Block2949) else (if b < 7 then rawFrame00Block2950 else rawFrame00Block2951))) else (if b < 12 then (if b < 10 then (if b < 9 then rawFrame00Block2952 else rawFrame00Block2953) else (if b < 11 then rawFrame00Block2954 else rawFrame00Block2955)) else (if b < 14 then (if b < 13 then rawFrame00Block2956 else rawFrame00Block2957) else (if b < 15 then rawFrame00Block2958 else rawFrame00Block2959)))) else (if b < 24 then (if b < 20 then (if b < 18 then (if b < 17 then rawFrame00Block2960 else rawFrame00Block2961) else (if b < 19 then rawFrame00Block2962 else rawFrame00Block2963)) else (if b < 22 then (if b < 21 then rawFrame00Block2964 else rawFrame00Block2965) else (if b < 23 then rawFrame00Block2966 else rawFrame00Block2967))) else (if b < 28 then (if b < 26 then (if b < 25 then rawFrame00Block2968 else rawFrame00Block2969) else (if b < 27 then rawFrame00Block2970 else rawFrame00Block2971)) else (if b < 30 then (if b < 29 then rawFrame00Block2972 else rawFrame00Block2973) else (if b < 31 then rawFrame00Block2974 else rawFrame00Block2975))))) else #[]
def rawPart00092Previous : Array RawChoiceRecord := rawFrame00Block2943

end TanukiP62.RawSyndromeCover.CertificateData
