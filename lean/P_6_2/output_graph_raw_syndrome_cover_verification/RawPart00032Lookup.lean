import P_6_2.output_graph_raw_syndrome_cover_verification.Frame00Part032
import P_6_2.output_graph_raw_syndrome_cover_verification.Frame00Part031
import P_6_2.output_graph_raw_syndrome_cover_verification.HierarchicalStreams

namespace TanukiP62.RawSyndromeCover.CertificateData
open Hierarchical FiniteCertificateBlocks
set_option maxHeartbeats 0
set_option maxRecDepth 100000

def rawPart00032Lookup (b : Nat) : Array RawChoiceRecord :=
  if b<32 then (if b < 16 then (if b < 8 then (if b < 4 then (if b < 2 then (if b < 1 then rawFrame00Block1024 else rawFrame00Block1025) else (if b < 3 then rawFrame00Block1026 else rawFrame00Block1027)) else (if b < 6 then (if b < 5 then rawFrame00Block1028 else rawFrame00Block1029) else (if b < 7 then rawFrame00Block1030 else rawFrame00Block1031))) else (if b < 12 then (if b < 10 then (if b < 9 then rawFrame00Block1032 else rawFrame00Block1033) else (if b < 11 then rawFrame00Block1034 else rawFrame00Block1035)) else (if b < 14 then (if b < 13 then rawFrame00Block1036 else rawFrame00Block1037) else (if b < 15 then rawFrame00Block1038 else rawFrame00Block1039)))) else (if b < 24 then (if b < 20 then (if b < 18 then (if b < 17 then rawFrame00Block1040 else rawFrame00Block1041) else (if b < 19 then rawFrame00Block1042 else rawFrame00Block1043)) else (if b < 22 then (if b < 21 then rawFrame00Block1044 else rawFrame00Block1045) else (if b < 23 then rawFrame00Block1046 else rawFrame00Block1047))) else (if b < 28 then (if b < 26 then (if b < 25 then rawFrame00Block1048 else rawFrame00Block1049) else (if b < 27 then rawFrame00Block1050 else rawFrame00Block1051)) else (if b < 30 then (if b < 29 then rawFrame00Block1052 else rawFrame00Block1053) else (if b < 31 then rawFrame00Block1054 else rawFrame00Block1055))))) else #[]
def rawPart00032Previous : Array RawChoiceRecord := rawFrame00Block1023

end TanukiP62.RawSyndromeCover.CertificateData
