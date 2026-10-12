import P_6_2.output_graph_raw_syndrome_cover_verification.Frame00Part127
import P_6_2.output_graph_raw_syndrome_cover_verification.Frame00Part126
import P_6_2.output_graph_raw_syndrome_cover_verification.HierarchicalStreams

namespace TanukiP62.RawSyndromeCover.CertificateData
open Hierarchical FiniteCertificateBlocks
set_option maxHeartbeats 0
set_option maxRecDepth 100000

def rawPart00127Lookup (b : Nat) : Array RawChoiceRecord :=
  if b<32 then (if b < 16 then (if b < 8 then (if b < 4 then (if b < 2 then (if b < 1 then rawFrame00Block4064 else rawFrame00Block4065) else (if b < 3 then rawFrame00Block4066 else rawFrame00Block4067)) else (if b < 6 then (if b < 5 then rawFrame00Block4068 else rawFrame00Block4069) else (if b < 7 then rawFrame00Block4070 else rawFrame00Block4071))) else (if b < 12 then (if b < 10 then (if b < 9 then rawFrame00Block4072 else rawFrame00Block4073) else (if b < 11 then rawFrame00Block4074 else rawFrame00Block4075)) else (if b < 14 then (if b < 13 then rawFrame00Block4076 else rawFrame00Block4077) else (if b < 15 then rawFrame00Block4078 else rawFrame00Block4079)))) else (if b < 24 then (if b < 20 then (if b < 18 then (if b < 17 then rawFrame00Block4080 else rawFrame00Block4081) else (if b < 19 then rawFrame00Block4082 else rawFrame00Block4083)) else (if b < 22 then (if b < 21 then rawFrame00Block4084 else rawFrame00Block4085) else (if b < 23 then rawFrame00Block4086 else rawFrame00Block4087))) else (if b < 28 then (if b < 26 then (if b < 25 then rawFrame00Block4088 else rawFrame00Block4089) else (if b < 27 then rawFrame00Block4090 else rawFrame00Block4091)) else (if b < 30 then (if b < 29 then rawFrame00Block4092 else rawFrame00Block4093) else (if b < 31 then rawFrame00Block4094 else rawFrame00Block4095))))) else #[]
def rawPart00127Previous : Array RawChoiceRecord := rawFrame00Block4063

end TanukiP62.RawSyndromeCover.CertificateData
