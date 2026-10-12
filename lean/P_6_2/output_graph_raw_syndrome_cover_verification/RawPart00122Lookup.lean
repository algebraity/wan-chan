import P_6_2.output_graph_raw_syndrome_cover_verification.Frame00Part122
import P_6_2.output_graph_raw_syndrome_cover_verification.Frame00Part121
import P_6_2.output_graph_raw_syndrome_cover_verification.HierarchicalStreams

namespace TanukiP62.RawSyndromeCover.CertificateData
open Hierarchical FiniteCertificateBlocks
set_option maxHeartbeats 0
set_option maxRecDepth 100000

def rawPart00122Lookup (b : Nat) : Array RawChoiceRecord :=
  if b<32 then (if b < 16 then (if b < 8 then (if b < 4 then (if b < 2 then (if b < 1 then rawFrame00Block3904 else rawFrame00Block3905) else (if b < 3 then rawFrame00Block3906 else rawFrame00Block3907)) else (if b < 6 then (if b < 5 then rawFrame00Block3908 else rawFrame00Block3909) else (if b < 7 then rawFrame00Block3910 else rawFrame00Block3911))) else (if b < 12 then (if b < 10 then (if b < 9 then rawFrame00Block3912 else rawFrame00Block3913) else (if b < 11 then rawFrame00Block3914 else rawFrame00Block3915)) else (if b < 14 then (if b < 13 then rawFrame00Block3916 else rawFrame00Block3917) else (if b < 15 then rawFrame00Block3918 else rawFrame00Block3919)))) else (if b < 24 then (if b < 20 then (if b < 18 then (if b < 17 then rawFrame00Block3920 else rawFrame00Block3921) else (if b < 19 then rawFrame00Block3922 else rawFrame00Block3923)) else (if b < 22 then (if b < 21 then rawFrame00Block3924 else rawFrame00Block3925) else (if b < 23 then rawFrame00Block3926 else rawFrame00Block3927))) else (if b < 28 then (if b < 26 then (if b < 25 then rawFrame00Block3928 else rawFrame00Block3929) else (if b < 27 then rawFrame00Block3930 else rawFrame00Block3931)) else (if b < 30 then (if b < 29 then rawFrame00Block3932 else rawFrame00Block3933) else (if b < 31 then rawFrame00Block3934 else rawFrame00Block3935))))) else #[]
def rawPart00122Previous : Array RawChoiceRecord := rawFrame00Block3903

end TanukiP62.RawSyndromeCover.CertificateData
