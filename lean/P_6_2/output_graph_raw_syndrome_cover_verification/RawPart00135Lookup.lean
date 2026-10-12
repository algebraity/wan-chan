import P_6_2.output_graph_raw_syndrome_cover_verification.Frame00Part135
import P_6_2.output_graph_raw_syndrome_cover_verification.Frame00Part134
import P_6_2.output_graph_raw_syndrome_cover_verification.HierarchicalStreams

namespace TanukiP62.RawSyndromeCover.CertificateData
open Hierarchical FiniteCertificateBlocks
set_option maxHeartbeats 0
set_option maxRecDepth 100000

def rawPart00135Lookup (b : Nat) : Array RawChoiceRecord :=
  if b<32 then (if b < 16 then (if b < 8 then (if b < 4 then (if b < 2 then (if b < 1 then rawFrame00Block4320 else rawFrame00Block4321) else (if b < 3 then rawFrame00Block4322 else rawFrame00Block4323)) else (if b < 6 then (if b < 5 then rawFrame00Block4324 else rawFrame00Block4325) else (if b < 7 then rawFrame00Block4326 else rawFrame00Block4327))) else (if b < 12 then (if b < 10 then (if b < 9 then rawFrame00Block4328 else rawFrame00Block4329) else (if b < 11 then rawFrame00Block4330 else rawFrame00Block4331)) else (if b < 14 then (if b < 13 then rawFrame00Block4332 else rawFrame00Block4333) else (if b < 15 then rawFrame00Block4334 else rawFrame00Block4335)))) else (if b < 24 then (if b < 20 then (if b < 18 then (if b < 17 then rawFrame00Block4336 else rawFrame00Block4337) else (if b < 19 then rawFrame00Block4338 else rawFrame00Block4339)) else (if b < 22 then (if b < 21 then rawFrame00Block4340 else rawFrame00Block4341) else (if b < 23 then rawFrame00Block4342 else rawFrame00Block4343))) else (if b < 28 then (if b < 26 then (if b < 25 then rawFrame00Block4344 else rawFrame00Block4345) else (if b < 27 then rawFrame00Block4346 else rawFrame00Block4347)) else (if b < 30 then (if b < 29 then rawFrame00Block4348 else rawFrame00Block4349) else (if b < 31 then rawFrame00Block4350 else rawFrame00Block4351))))) else #[]
def rawPart00135Previous : Array RawChoiceRecord := rawFrame00Block4319

end TanukiP62.RawSyndromeCover.CertificateData
