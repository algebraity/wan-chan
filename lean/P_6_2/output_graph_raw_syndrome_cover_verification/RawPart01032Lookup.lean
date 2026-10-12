import P_6_2.output_graph_raw_syndrome_cover_verification.Frame01Part032
import P_6_2.output_graph_raw_syndrome_cover_verification.Frame01Part031
import P_6_2.output_graph_raw_syndrome_cover_verification.HierarchicalStreams

namespace TanukiP62.RawSyndromeCover.CertificateData
open Hierarchical FiniteCertificateBlocks
set_option maxHeartbeats 0
set_option maxRecDepth 100000

def rawPart01032Lookup (b : Nat) : Array RawChoiceRecord :=
  if b<32 then (if b < 16 then (if b < 8 then (if b < 4 then (if b < 2 then (if b < 1 then rawFrame01Block1024 else rawFrame01Block1025) else (if b < 3 then rawFrame01Block1026 else rawFrame01Block1027)) else (if b < 6 then (if b < 5 then rawFrame01Block1028 else rawFrame01Block1029) else (if b < 7 then rawFrame01Block1030 else rawFrame01Block1031))) else (if b < 12 then (if b < 10 then (if b < 9 then rawFrame01Block1032 else rawFrame01Block1033) else (if b < 11 then rawFrame01Block1034 else rawFrame01Block1035)) else (if b < 14 then (if b < 13 then rawFrame01Block1036 else rawFrame01Block1037) else (if b < 15 then rawFrame01Block1038 else rawFrame01Block1039)))) else (if b < 24 then (if b < 20 then (if b < 18 then (if b < 17 then rawFrame01Block1040 else rawFrame01Block1041) else (if b < 19 then rawFrame01Block1042 else rawFrame01Block1043)) else (if b < 22 then (if b < 21 then rawFrame01Block1044 else rawFrame01Block1045) else (if b < 23 then rawFrame01Block1046 else rawFrame01Block1047))) else (if b < 28 then (if b < 26 then (if b < 25 then rawFrame01Block1048 else rawFrame01Block1049) else (if b < 27 then rawFrame01Block1050 else rawFrame01Block1051)) else (if b < 30 then (if b < 29 then rawFrame01Block1052 else rawFrame01Block1053) else (if b < 31 then rawFrame01Block1054 else rawFrame01Block1055))))) else #[]
def rawPart01032Previous : Array RawChoiceRecord := rawFrame01Block1023

end TanukiP62.RawSyndromeCover.CertificateData
