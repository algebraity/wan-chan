import P_6_2.output_graph_raw_syndrome_cover_verification.Frame00Part031
import P_6_2.output_graph_raw_syndrome_cover_verification.Frame00Part030
import P_6_2.output_graph_raw_syndrome_cover_verification.HierarchicalStreams

namespace TanukiP62.RawSyndromeCover.CertificateData
open Hierarchical FiniteCertificateBlocks
set_option maxHeartbeats 0
set_option maxRecDepth 100000

def rawPart00031Lookup (b : Nat) : Array RawChoiceRecord :=
  if b<32 then (if b < 16 then (if b < 8 then (if b < 4 then (if b < 2 then (if b < 1 then rawFrame00Block0992 else rawFrame00Block0993) else (if b < 3 then rawFrame00Block0994 else rawFrame00Block0995)) else (if b < 6 then (if b < 5 then rawFrame00Block0996 else rawFrame00Block0997) else (if b < 7 then rawFrame00Block0998 else rawFrame00Block0999))) else (if b < 12 then (if b < 10 then (if b < 9 then rawFrame00Block1000 else rawFrame00Block1001) else (if b < 11 then rawFrame00Block1002 else rawFrame00Block1003)) else (if b < 14 then (if b < 13 then rawFrame00Block1004 else rawFrame00Block1005) else (if b < 15 then rawFrame00Block1006 else rawFrame00Block1007)))) else (if b < 24 then (if b < 20 then (if b < 18 then (if b < 17 then rawFrame00Block1008 else rawFrame00Block1009) else (if b < 19 then rawFrame00Block1010 else rawFrame00Block1011)) else (if b < 22 then (if b < 21 then rawFrame00Block1012 else rawFrame00Block1013) else (if b < 23 then rawFrame00Block1014 else rawFrame00Block1015))) else (if b < 28 then (if b < 26 then (if b < 25 then rawFrame00Block1016 else rawFrame00Block1017) else (if b < 27 then rawFrame00Block1018 else rawFrame00Block1019)) else (if b < 30 then (if b < 29 then rawFrame00Block1020 else rawFrame00Block1021) else (if b < 31 then rawFrame00Block1022 else rawFrame00Block1023))))) else #[]
def rawPart00031Previous : Array RawChoiceRecord := rawFrame00Block0991

end TanukiP62.RawSyndromeCover.CertificateData
