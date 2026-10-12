import P_6_2.output_graph_raw_syndrome_cover_verification.Frame00Part112
import P_6_2.output_graph_raw_syndrome_cover_verification.Frame00Part111
import P_6_2.output_graph_raw_syndrome_cover_verification.HierarchicalStreams

namespace TanukiP62.RawSyndromeCover.CertificateData
open Hierarchical FiniteCertificateBlocks
set_option maxHeartbeats 0
set_option maxRecDepth 100000

def rawPart00112Lookup (b : Nat) : Array RawChoiceRecord :=
  if b<32 then (if b < 16 then (if b < 8 then (if b < 4 then (if b < 2 then (if b < 1 then rawFrame00Block3584 else rawFrame00Block3585) else (if b < 3 then rawFrame00Block3586 else rawFrame00Block3587)) else (if b < 6 then (if b < 5 then rawFrame00Block3588 else rawFrame00Block3589) else (if b < 7 then rawFrame00Block3590 else rawFrame00Block3591))) else (if b < 12 then (if b < 10 then (if b < 9 then rawFrame00Block3592 else rawFrame00Block3593) else (if b < 11 then rawFrame00Block3594 else rawFrame00Block3595)) else (if b < 14 then (if b < 13 then rawFrame00Block3596 else rawFrame00Block3597) else (if b < 15 then rawFrame00Block3598 else rawFrame00Block3599)))) else (if b < 24 then (if b < 20 then (if b < 18 then (if b < 17 then rawFrame00Block3600 else rawFrame00Block3601) else (if b < 19 then rawFrame00Block3602 else rawFrame00Block3603)) else (if b < 22 then (if b < 21 then rawFrame00Block3604 else rawFrame00Block3605) else (if b < 23 then rawFrame00Block3606 else rawFrame00Block3607))) else (if b < 28 then (if b < 26 then (if b < 25 then rawFrame00Block3608 else rawFrame00Block3609) else (if b < 27 then rawFrame00Block3610 else rawFrame00Block3611)) else (if b < 30 then (if b < 29 then rawFrame00Block3612 else rawFrame00Block3613) else (if b < 31 then rawFrame00Block3614 else rawFrame00Block3615))))) else #[]
def rawPart00112Previous : Array RawChoiceRecord := rawFrame00Block3583

end TanukiP62.RawSyndromeCover.CertificateData
