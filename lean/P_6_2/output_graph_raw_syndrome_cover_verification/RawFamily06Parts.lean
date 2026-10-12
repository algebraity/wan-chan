import P_6_2.output_graph_raw_syndrome_cover_verification.RawPart06000Lookup

namespace TanukiP62.RawSyndromeCover.CertificateData
open Hierarchical FiniteCertificateBlocks
set_option maxHeartbeats 0
set_option maxRecDepth 100000

def rawFamily06Parts (p b : Nat) : Array RawChoiceRecord :=
  if p<1 then rawPart06000Lookup b else #[]
def rawFamily06Previous (p : Nat) : Array RawChoiceRecord :=
  if p<1 then rawPart06000Previous else #[]

end TanukiP62.RawSyndromeCover.CertificateData
