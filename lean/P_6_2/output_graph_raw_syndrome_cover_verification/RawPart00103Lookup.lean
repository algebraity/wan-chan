import P_6_2.output_graph_raw_syndrome_cover_verification.Frame00Part103
import P_6_2.output_graph_raw_syndrome_cover_verification.Frame00Part102
import P_6_2.output_graph_raw_syndrome_cover_verification.HierarchicalStreams

namespace TanukiP62.RawSyndromeCover.CertificateData
open Hierarchical FiniteCertificateBlocks
set_option maxHeartbeats 0
set_option maxRecDepth 100000

def rawPart00103Lookup (b : Nat) : Array RawChoiceRecord :=
  if b<32 then (if b < 16 then (if b < 8 then (if b < 4 then (if b < 2 then (if b < 1 then rawFrame00Block3296 else rawFrame00Block3297) else (if b < 3 then rawFrame00Block3298 else rawFrame00Block3299)) else (if b < 6 then (if b < 5 then rawFrame00Block3300 else rawFrame00Block3301) else (if b < 7 then rawFrame00Block3302 else rawFrame00Block3303))) else (if b < 12 then (if b < 10 then (if b < 9 then rawFrame00Block3304 else rawFrame00Block3305) else (if b < 11 then rawFrame00Block3306 else rawFrame00Block3307)) else (if b < 14 then (if b < 13 then rawFrame00Block3308 else rawFrame00Block3309) else (if b < 15 then rawFrame00Block3310 else rawFrame00Block3311)))) else (if b < 24 then (if b < 20 then (if b < 18 then (if b < 17 then rawFrame00Block3312 else rawFrame00Block3313) else (if b < 19 then rawFrame00Block3314 else rawFrame00Block3315)) else (if b < 22 then (if b < 21 then rawFrame00Block3316 else rawFrame00Block3317) else (if b < 23 then rawFrame00Block3318 else rawFrame00Block3319))) else (if b < 28 then (if b < 26 then (if b < 25 then rawFrame00Block3320 else rawFrame00Block3321) else (if b < 27 then rawFrame00Block3322 else rawFrame00Block3323)) else (if b < 30 then (if b < 29 then rawFrame00Block3324 else rawFrame00Block3325) else (if b < 31 then rawFrame00Block3326 else rawFrame00Block3327))))) else #[]
def rawPart00103Previous : Array RawChoiceRecord := rawFrame00Block3295

end TanukiP62.RawSyndromeCover.CertificateData
