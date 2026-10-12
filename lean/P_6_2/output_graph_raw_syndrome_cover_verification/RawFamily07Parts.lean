import P_6_2.output_graph_raw_syndrome_cover_verification.RawPart07000Lookup

namespace TanukiP62.RawSyndromeCover.CertificateData
open Hierarchical FiniteCertificateBlocks
set_option maxHeartbeats 0
set_option maxRecDepth 100000

def rawFamily07Parts (p b : Nat) : Array RawChoiceRecord :=
  if p<1 then rawPart07000Lookup b else #[]
def rawFamily07Previous (p : Nat) : Array RawChoiceRecord :=
  if p<1 then rawPart07000Previous else #[]

end TanukiP62.RawSyndromeCover.CertificateData
