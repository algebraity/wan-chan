import P_6_2.output_graph_raw_syndrome_cover_verification.Frame00Part033
import P_6_2.output_graph_raw_syndrome_cover_verification.Frame00Part032
import P_6_2.output_graph_raw_syndrome_cover_verification.HierarchicalStreams

namespace TanukiP62.RawSyndromeCover.CertificateData
open Hierarchical FiniteCertificateBlocks
set_option maxHeartbeats 0
set_option maxRecDepth 100000

def rawPart00033Lookup (b : Nat) : Array RawChoiceRecord :=
  if b<32 then (if b < 16 then (if b < 8 then (if b < 4 then (if b < 2 then (if b < 1 then rawFrame00Block1056 else rawFrame00Block1057) else (if b < 3 then rawFrame00Block1058 else rawFrame00Block1059)) else (if b < 6 then (if b < 5 then rawFrame00Block1060 else rawFrame00Block1061) else (if b < 7 then rawFrame00Block1062 else rawFrame00Block1063))) else (if b < 12 then (if b < 10 then (if b < 9 then rawFrame00Block1064 else rawFrame00Block1065) else (if b < 11 then rawFrame00Block1066 else rawFrame00Block1067)) else (if b < 14 then (if b < 13 then rawFrame00Block1068 else rawFrame00Block1069) else (if b < 15 then rawFrame00Block1070 else rawFrame00Block1071)))) else (if b < 24 then (if b < 20 then (if b < 18 then (if b < 17 then rawFrame00Block1072 else rawFrame00Block1073) else (if b < 19 then rawFrame00Block1074 else rawFrame00Block1075)) else (if b < 22 then (if b < 21 then rawFrame00Block1076 else rawFrame00Block1077) else (if b < 23 then rawFrame00Block1078 else rawFrame00Block1079))) else (if b < 28 then (if b < 26 then (if b < 25 then rawFrame00Block1080 else rawFrame00Block1081) else (if b < 27 then rawFrame00Block1082 else rawFrame00Block1083)) else (if b < 30 then (if b < 29 then rawFrame00Block1084 else rawFrame00Block1085) else (if b < 31 then rawFrame00Block1086 else rawFrame00Block1087))))) else #[]
def rawPart00033Previous : Array RawChoiceRecord := rawFrame00Block1055

end TanukiP62.RawSyndromeCover.CertificateData
