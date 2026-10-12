import P_6_2.output_graph_raw_syndrome_cover_verification.Frame00Part107
import P_6_2.output_graph_raw_syndrome_cover_verification.Frame00Part106
import P_6_2.output_graph_raw_syndrome_cover_verification.HierarchicalStreams

namespace TanukiP62.RawSyndromeCover.CertificateData
open Hierarchical FiniteCertificateBlocks
set_option maxHeartbeats 0
set_option maxRecDepth 100000

def rawPart00107Lookup (b : Nat) : Array RawChoiceRecord :=
  if b<32 then (if b < 16 then (if b < 8 then (if b < 4 then (if b < 2 then (if b < 1 then rawFrame00Block3424 else rawFrame00Block3425) else (if b < 3 then rawFrame00Block3426 else rawFrame00Block3427)) else (if b < 6 then (if b < 5 then rawFrame00Block3428 else rawFrame00Block3429) else (if b < 7 then rawFrame00Block3430 else rawFrame00Block3431))) else (if b < 12 then (if b < 10 then (if b < 9 then rawFrame00Block3432 else rawFrame00Block3433) else (if b < 11 then rawFrame00Block3434 else rawFrame00Block3435)) else (if b < 14 then (if b < 13 then rawFrame00Block3436 else rawFrame00Block3437) else (if b < 15 then rawFrame00Block3438 else rawFrame00Block3439)))) else (if b < 24 then (if b < 20 then (if b < 18 then (if b < 17 then rawFrame00Block3440 else rawFrame00Block3441) else (if b < 19 then rawFrame00Block3442 else rawFrame00Block3443)) else (if b < 22 then (if b < 21 then rawFrame00Block3444 else rawFrame00Block3445) else (if b < 23 then rawFrame00Block3446 else rawFrame00Block3447))) else (if b < 28 then (if b < 26 then (if b < 25 then rawFrame00Block3448 else rawFrame00Block3449) else (if b < 27 then rawFrame00Block3450 else rawFrame00Block3451)) else (if b < 30 then (if b < 29 then rawFrame00Block3452 else rawFrame00Block3453) else (if b < 31 then rawFrame00Block3454 else rawFrame00Block3455))))) else #[]
def rawPart00107Previous : Array RawChoiceRecord := rawFrame00Block3423

end TanukiP62.RawSyndromeCover.CertificateData
