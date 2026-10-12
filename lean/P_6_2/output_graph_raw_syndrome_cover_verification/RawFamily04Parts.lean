import P_6_2.output_graph_raw_syndrome_cover_verification.RawPart04000Lookup

namespace TanukiP62.RawSyndromeCover.CertificateData
open Hierarchical FiniteCertificateBlocks
set_option maxHeartbeats 0
set_option maxRecDepth 100000

def rawFamily04Parts (p b : Nat) : Array RawChoiceRecord :=
  if p<1 then rawPart04000Lookup b else #[]
def rawFamily04Previous (p : Nat) : Array RawChoiceRecord :=
  if p<1 then rawPart04000Previous else #[]

end TanukiP62.RawSyndromeCover.CertificateData
