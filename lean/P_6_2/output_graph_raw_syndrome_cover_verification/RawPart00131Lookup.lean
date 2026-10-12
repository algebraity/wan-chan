import P_6_2.output_graph_raw_syndrome_cover_verification.Frame00Part131
import P_6_2.output_graph_raw_syndrome_cover_verification.Frame00Part130
import P_6_2.output_graph_raw_syndrome_cover_verification.HierarchicalStreams

namespace TanukiP62.RawSyndromeCover.CertificateData
open Hierarchical FiniteCertificateBlocks
set_option maxHeartbeats 0
set_option maxRecDepth 100000

def rawPart00131Lookup (b : Nat) : Array RawChoiceRecord :=
  if b<32 then (if b < 16 then (if b < 8 then (if b < 4 then (if b < 2 then (if b < 1 then rawFrame00Block4192 else rawFrame00Block4193) else (if b < 3 then rawFrame00Block4194 else rawFrame00Block4195)) else (if b < 6 then (if b < 5 then rawFrame00Block4196 else rawFrame00Block4197) else (if b < 7 then rawFrame00Block4198 else rawFrame00Block4199))) else (if b < 12 then (if b < 10 then (if b < 9 then rawFrame00Block4200 else rawFrame00Block4201) else (if b < 11 then rawFrame00Block4202 else rawFrame00Block4203)) else (if b < 14 then (if b < 13 then rawFrame00Block4204 else rawFrame00Block4205) else (if b < 15 then rawFrame00Block4206 else rawFrame00Block4207)))) else (if b < 24 then (if b < 20 then (if b < 18 then (if b < 17 then rawFrame00Block4208 else rawFrame00Block4209) else (if b < 19 then rawFrame00Block4210 else rawFrame00Block4211)) else (if b < 22 then (if b < 21 then rawFrame00Block4212 else rawFrame00Block4213) else (if b < 23 then rawFrame00Block4214 else rawFrame00Block4215))) else (if b < 28 then (if b < 26 then (if b < 25 then rawFrame00Block4216 else rawFrame00Block4217) else (if b < 27 then rawFrame00Block4218 else rawFrame00Block4219)) else (if b < 30 then (if b < 29 then rawFrame00Block4220 else rawFrame00Block4221) else (if b < 31 then rawFrame00Block4222 else rawFrame00Block4223))))) else #[]
def rawPart00131Previous : Array RawChoiceRecord := rawFrame00Block4191

end TanukiP62.RawSyndromeCover.CertificateData
