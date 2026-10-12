import P_6_2.output_graph_raw_syndrome_cover_verification.RawPart03000Lookup
import P_6_2.output_graph_raw_syndrome_cover_verification.RawPart03001Lookup
import P_6_2.output_graph_raw_syndrome_cover_verification.RawPart03002Lookup
import P_6_2.output_graph_raw_syndrome_cover_verification.RawPart03003Lookup
import P_6_2.output_graph_raw_syndrome_cover_verification.RawPart03004Lookup

namespace TanukiP62.RawSyndromeCover.CertificateData
open Hierarchical FiniteCertificateBlocks
set_option maxHeartbeats 0
set_option maxRecDepth 100000

def rawFamily03Parts (p b : Nat) : Array RawChoiceRecord :=
  if p<5 then (if p < 2 then (if p < 1 then rawPart03000Lookup b else rawPart03001Lookup b) else (if p < 3 then rawPart03002Lookup b else (if p < 4 then rawPart03003Lookup b else rawPart03004Lookup b))) else #[]
def rawFamily03Previous (p : Nat) : Array RawChoiceRecord :=
  if p<5 then (if p < 2 then (if p < 1 then rawPart03000Previous else rawPart03001Previous) else (if p < 3 then rawPart03002Previous else (if p < 4 then rawPart03003Previous else rawPart03004Previous))) else #[]

end TanukiP62.RawSyndromeCover.CertificateData
