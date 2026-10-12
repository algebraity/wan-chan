import P_6_2.output_graph_raw_syndrome_cover_verification.Frame10Part006
import P_6_2.output_graph_raw_syndrome_cover_verification.Frame10Part005
import P_6_2.output_graph_raw_syndrome_cover_verification.HierarchicalStreams

namespace TanukiP62.RawSyndromeCover.CertificateData
open Hierarchical FiniteCertificateBlocks
set_option maxHeartbeats 0
set_option maxRecDepth 100000

def rawPart10006Lookup (b : Nat) : Array RawChoiceRecord :=
  if b<16 then (if b < 8 then (if b < 4 then (if b < 2 then (if b < 1 then rawFrame10Block0192 else rawFrame10Block0193) else (if b < 3 then rawFrame10Block0194 else rawFrame10Block0195)) else (if b < 6 then (if b < 5 then rawFrame10Block0196 else rawFrame10Block0197) else (if b < 7 then rawFrame10Block0198 else rawFrame10Block0199))) else (if b < 12 then (if b < 10 then (if b < 9 then rawFrame10Block0200 else rawFrame10Block0201) else (if b < 11 then rawFrame10Block0202 else rawFrame10Block0203)) else (if b < 14 then (if b < 13 then rawFrame10Block0204 else rawFrame10Block0205) else (if b < 15 then rawFrame10Block0206 else rawFrame10Block0207)))) else #[]
def rawPart10006Previous : Array RawChoiceRecord := rawFrame10Block0191

end TanukiP62.RawSyndromeCover.CertificateData
