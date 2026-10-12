import P_6_2.output_graph_raw_syndrome_cover_verification.RawPart05000Lookup

namespace TanukiP62.RawSyndromeCover.CertificateData
open Hierarchical FiniteCertificateBlocks
set_option maxHeartbeats 0
set_option maxRecDepth 100000

def rawFamily05Parts (p b : Nat) : Array RawChoiceRecord :=
  if p<1 then rawPart05000Lookup b else #[]
def rawFamily05Previous (p : Nat) : Array RawChoiceRecord :=
  if p<1 then rawPart05000Previous else #[]

end TanukiP62.RawSyndromeCover.CertificateData
