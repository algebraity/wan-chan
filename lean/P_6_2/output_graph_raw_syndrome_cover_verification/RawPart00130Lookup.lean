import P_6_2.output_graph_raw_syndrome_cover_verification.Frame00Part130
import P_6_2.output_graph_raw_syndrome_cover_verification.Frame00Part129
import P_6_2.output_graph_raw_syndrome_cover_verification.HierarchicalStreams

namespace TanukiP62.RawSyndromeCover.CertificateData
open Hierarchical FiniteCertificateBlocks
set_option maxHeartbeats 0
set_option maxRecDepth 100000

def rawPart00130Lookup (b : Nat) : Array RawChoiceRecord :=
  if b<32 then (if b < 16 then (if b < 8 then (if b < 4 then (if b < 2 then (if b < 1 then rawFrame00Block4160 else rawFrame00Block4161) else (if b < 3 then rawFrame00Block4162 else rawFrame00Block4163)) else (if b < 6 then (if b < 5 then rawFrame00Block4164 else rawFrame00Block4165) else (if b < 7 then rawFrame00Block4166 else rawFrame00Block4167))) else (if b < 12 then (if b < 10 then (if b < 9 then rawFrame00Block4168 else rawFrame00Block4169) else (if b < 11 then rawFrame00Block4170 else rawFrame00Block4171)) else (if b < 14 then (if b < 13 then rawFrame00Block4172 else rawFrame00Block4173) else (if b < 15 then rawFrame00Block4174 else rawFrame00Block4175)))) else (if b < 24 then (if b < 20 then (if b < 18 then (if b < 17 then rawFrame00Block4176 else rawFrame00Block4177) else (if b < 19 then rawFrame00Block4178 else rawFrame00Block4179)) else (if b < 22 then (if b < 21 then rawFrame00Block4180 else rawFrame00Block4181) else (if b < 23 then rawFrame00Block4182 else rawFrame00Block4183))) else (if b < 28 then (if b < 26 then (if b < 25 then rawFrame00Block4184 else rawFrame00Block4185) else (if b < 27 then rawFrame00Block4186 else rawFrame00Block4187)) else (if b < 30 then (if b < 29 then rawFrame00Block4188 else rawFrame00Block4189) else (if b < 31 then rawFrame00Block4190 else rawFrame00Block4191))))) else #[]
def rawPart00130Previous : Array RawChoiceRecord := rawFrame00Block4159

end TanukiP62.RawSyndromeCover.CertificateData
