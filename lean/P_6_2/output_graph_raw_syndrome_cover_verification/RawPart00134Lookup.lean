import P_6_2.output_graph_raw_syndrome_cover_verification.Frame00Part134
import P_6_2.output_graph_raw_syndrome_cover_verification.Frame00Part133
import P_6_2.output_graph_raw_syndrome_cover_verification.HierarchicalStreams

namespace TanukiP62.RawSyndromeCover.CertificateData
open Hierarchical FiniteCertificateBlocks
set_option maxHeartbeats 0
set_option maxRecDepth 100000

def rawPart00134Lookup (b : Nat) : Array RawChoiceRecord :=
  if b<32 then (if b < 16 then (if b < 8 then (if b < 4 then (if b < 2 then (if b < 1 then rawFrame00Block4288 else rawFrame00Block4289) else (if b < 3 then rawFrame00Block4290 else rawFrame00Block4291)) else (if b < 6 then (if b < 5 then rawFrame00Block4292 else rawFrame00Block4293) else (if b < 7 then rawFrame00Block4294 else rawFrame00Block4295))) else (if b < 12 then (if b < 10 then (if b < 9 then rawFrame00Block4296 else rawFrame00Block4297) else (if b < 11 then rawFrame00Block4298 else rawFrame00Block4299)) else (if b < 14 then (if b < 13 then rawFrame00Block4300 else rawFrame00Block4301) else (if b < 15 then rawFrame00Block4302 else rawFrame00Block4303)))) else (if b < 24 then (if b < 20 then (if b < 18 then (if b < 17 then rawFrame00Block4304 else rawFrame00Block4305) else (if b < 19 then rawFrame00Block4306 else rawFrame00Block4307)) else (if b < 22 then (if b < 21 then rawFrame00Block4308 else rawFrame00Block4309) else (if b < 23 then rawFrame00Block4310 else rawFrame00Block4311))) else (if b < 28 then (if b < 26 then (if b < 25 then rawFrame00Block4312 else rawFrame00Block4313) else (if b < 27 then rawFrame00Block4314 else rawFrame00Block4315)) else (if b < 30 then (if b < 29 then rawFrame00Block4316 else rawFrame00Block4317) else (if b < 31 then rawFrame00Block4318 else rawFrame00Block4319))))) else #[]
def rawPart00134Previous : Array RawChoiceRecord := rawFrame00Block4287

end TanukiP62.RawSyndromeCover.CertificateData
