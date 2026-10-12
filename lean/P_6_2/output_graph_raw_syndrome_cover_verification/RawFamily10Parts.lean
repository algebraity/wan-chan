import P_6_2.output_graph_raw_syndrome_cover_verification.RawPart10000Lookup
import P_6_2.output_graph_raw_syndrome_cover_verification.RawPart10001Lookup
import P_6_2.output_graph_raw_syndrome_cover_verification.RawPart10002Lookup
import P_6_2.output_graph_raw_syndrome_cover_verification.RawPart10003Lookup
import P_6_2.output_graph_raw_syndrome_cover_verification.RawPart10004Lookup
import P_6_2.output_graph_raw_syndrome_cover_verification.RawPart10005Lookup
import P_6_2.output_graph_raw_syndrome_cover_verification.RawPart10006Lookup

namespace TanukiP62.RawSyndromeCover.CertificateData
open Hierarchical FiniteCertificateBlocks
set_option maxHeartbeats 0
set_option maxRecDepth 100000

def rawFamily10Parts (p b : Nat) : Array RawChoiceRecord :=
  if p<7 then (if p < 3 then (if p < 1 then rawPart10000Lookup b else (if p < 2 then rawPart10001Lookup b else rawPart10002Lookup b)) else (if p < 5 then (if p < 4 then rawPart10003Lookup b else rawPart10004Lookup b) else (if p < 6 then rawPart10005Lookup b else rawPart10006Lookup b))) else #[]
def rawFamily10Previous (p : Nat) : Array RawChoiceRecord :=
  if p<7 then (if p < 3 then (if p < 1 then rawPart10000Previous else (if p < 2 then rawPart10001Previous else rawPart10002Previous)) else (if p < 5 then (if p < 4 then rawPart10003Previous else rawPart10004Previous) else (if p < 6 then rawPart10005Previous else rawPart10006Previous))) else #[]

end TanukiP62.RawSyndromeCover.CertificateData
