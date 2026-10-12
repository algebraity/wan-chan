import P_6_2.output_graph_raw_syndrome_cover_verification.Frame01Part031
import P_6_2.output_graph_raw_syndrome_cover_verification.Frame01Part030
import P_6_2.output_graph_raw_syndrome_cover_verification.HierarchicalStreams

namespace TanukiP62.RawSyndromeCover.CertificateData
open Hierarchical FiniteCertificateBlocks
set_option maxHeartbeats 0
set_option maxRecDepth 100000

def rawPart01031Lookup (b : Nat) : Array RawChoiceRecord :=
  if b<32 then (if b < 16 then (if b < 8 then (if b < 4 then (if b < 2 then (if b < 1 then rawFrame01Block0992 else rawFrame01Block0993) else (if b < 3 then rawFrame01Block0994 else rawFrame01Block0995)) else (if b < 6 then (if b < 5 then rawFrame01Block0996 else rawFrame01Block0997) else (if b < 7 then rawFrame01Block0998 else rawFrame01Block0999))) else (if b < 12 then (if b < 10 then (if b < 9 then rawFrame01Block1000 else rawFrame01Block1001) else (if b < 11 then rawFrame01Block1002 else rawFrame01Block1003)) else (if b < 14 then (if b < 13 then rawFrame01Block1004 else rawFrame01Block1005) else (if b < 15 then rawFrame01Block1006 else rawFrame01Block1007)))) else (if b < 24 then (if b < 20 then (if b < 18 then (if b < 17 then rawFrame01Block1008 else rawFrame01Block1009) else (if b < 19 then rawFrame01Block1010 else rawFrame01Block1011)) else (if b < 22 then (if b < 21 then rawFrame01Block1012 else rawFrame01Block1013) else (if b < 23 then rawFrame01Block1014 else rawFrame01Block1015))) else (if b < 28 then (if b < 26 then (if b < 25 then rawFrame01Block1016 else rawFrame01Block1017) else (if b < 27 then rawFrame01Block1018 else rawFrame01Block1019)) else (if b < 30 then (if b < 29 then rawFrame01Block1020 else rawFrame01Block1021) else (if b < 31 then rawFrame01Block1022 else rawFrame01Block1023))))) else #[]
def rawPart01031Previous : Array RawChoiceRecord := rawFrame01Block0991

end TanukiP62.RawSyndromeCover.CertificateData
