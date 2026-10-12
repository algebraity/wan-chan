import P_6_2.output_graph_raw_syndrome_cover_verification.Frame00Part109
import P_6_2.output_graph_raw_syndrome_cover_verification.Frame00Part108
import P_6_2.output_graph_raw_syndrome_cover_verification.HierarchicalStreams

namespace TanukiP62.RawSyndromeCover.CertificateData
open Hierarchical FiniteCertificateBlocks
set_option maxHeartbeats 0
set_option maxRecDepth 100000

def rawPart00109Lookup (b : Nat) : Array RawChoiceRecord :=
  if b<32 then (if b < 16 then (if b < 8 then (if b < 4 then (if b < 2 then (if b < 1 then rawFrame00Block3488 else rawFrame00Block3489) else (if b < 3 then rawFrame00Block3490 else rawFrame00Block3491)) else (if b < 6 then (if b < 5 then rawFrame00Block3492 else rawFrame00Block3493) else (if b < 7 then rawFrame00Block3494 else rawFrame00Block3495))) else (if b < 12 then (if b < 10 then (if b < 9 then rawFrame00Block3496 else rawFrame00Block3497) else (if b < 11 then rawFrame00Block3498 else rawFrame00Block3499)) else (if b < 14 then (if b < 13 then rawFrame00Block3500 else rawFrame00Block3501) else (if b < 15 then rawFrame00Block3502 else rawFrame00Block3503)))) else (if b < 24 then (if b < 20 then (if b < 18 then (if b < 17 then rawFrame00Block3504 else rawFrame00Block3505) else (if b < 19 then rawFrame00Block3506 else rawFrame00Block3507)) else (if b < 22 then (if b < 21 then rawFrame00Block3508 else rawFrame00Block3509) else (if b < 23 then rawFrame00Block3510 else rawFrame00Block3511))) else (if b < 28 then (if b < 26 then (if b < 25 then rawFrame00Block3512 else rawFrame00Block3513) else (if b < 27 then rawFrame00Block3514 else rawFrame00Block3515)) else (if b < 30 then (if b < 29 then rawFrame00Block3516 else rawFrame00Block3517) else (if b < 31 then rawFrame00Block3518 else rawFrame00Block3519))))) else #[]
def rawPart00109Previous : Array RawChoiceRecord := rawFrame00Block3487

end TanukiP62.RawSyndromeCover.CertificateData
