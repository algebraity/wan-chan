import P_6_2.output_graph_raw_syndrome_cover_verification.RawPart11000Lookup
import P_6_2.output_graph_raw_syndrome_cover_verification.RawPart11001Lookup

namespace TanukiP62.RawSyndromeCover.CertificateData
open Hierarchical FiniteCertificateBlocks
set_option maxHeartbeats 0
set_option maxRecDepth 100000

def rawFamily11Parts (p b : Nat) : Array RawChoiceRecord :=
  if p<2 then (if p < 1 then rawPart11000Lookup b else rawPart11001Lookup b) else #[]
def rawFamily11Previous (p : Nat) : Array RawChoiceRecord :=
  if p<2 then (if p < 1 then rawPart11000Previous else rawPart11001Previous) else #[]

end TanukiP62.RawSyndromeCover.CertificateData
