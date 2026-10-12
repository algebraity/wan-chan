import P_6_2.output_graph_raw_syndrome_cover_verification.Frame00Part136
import P_6_2.output_graph_raw_syndrome_cover_verification.Frame00Part135
import P_6_2.output_graph_raw_syndrome_cover_verification.HierarchicalStreams

namespace TanukiP62.RawSyndromeCover.CertificateData
open Hierarchical FiniteCertificateBlocks
set_option maxHeartbeats 0
set_option maxRecDepth 100000

def rawPart00136Lookup (b : Nat) : Array RawChoiceRecord :=
  if b<32 then (if b < 16 then (if b < 8 then (if b < 4 then (if b < 2 then (if b < 1 then rawFrame00Block4352 else rawFrame00Block4353) else (if b < 3 then rawFrame00Block4354 else rawFrame00Block4355)) else (if b < 6 then (if b < 5 then rawFrame00Block4356 else rawFrame00Block4357) else (if b < 7 then rawFrame00Block4358 else rawFrame00Block4359))) else (if b < 12 then (if b < 10 then (if b < 9 then rawFrame00Block4360 else rawFrame00Block4361) else (if b < 11 then rawFrame00Block4362 else rawFrame00Block4363)) else (if b < 14 then (if b < 13 then rawFrame00Block4364 else rawFrame00Block4365) else (if b < 15 then rawFrame00Block4366 else rawFrame00Block4367)))) else (if b < 24 then (if b < 20 then (if b < 18 then (if b < 17 then rawFrame00Block4368 else rawFrame00Block4369) else (if b < 19 then rawFrame00Block4370 else rawFrame00Block4371)) else (if b < 22 then (if b < 21 then rawFrame00Block4372 else rawFrame00Block4373) else (if b < 23 then rawFrame00Block4374 else rawFrame00Block4375))) else (if b < 28 then (if b < 26 then (if b < 25 then rawFrame00Block4376 else rawFrame00Block4377) else (if b < 27 then rawFrame00Block4378 else rawFrame00Block4379)) else (if b < 30 then (if b < 29 then rawFrame00Block4380 else rawFrame00Block4381) else (if b < 31 then rawFrame00Block4382 else rawFrame00Block4383))))) else #[]
def rawPart00136Previous : Array RawChoiceRecord := rawFrame00Block4351

end TanukiP62.RawSyndromeCover.CertificateData
