import P_6_2.output_graph_raw_syndrome_cover_verification.Frame09Part006
import P_6_2.output_graph_raw_syndrome_cover_verification.Frame09Part005
import P_6_2.output_graph_raw_syndrome_cover_verification.HierarchicalStreams

namespace TanukiP62.RawSyndromeCover.CertificateData
open Hierarchical FiniteCertificateBlocks
set_option maxHeartbeats 0
set_option maxRecDepth 100000

def rawPart09006Lookup (b : Nat) : Array RawChoiceRecord :=
  if b<32 then (if b < 16 then (if b < 8 then (if b < 4 then (if b < 2 then (if b < 1 then rawFrame09Block0192 else rawFrame09Block0193) else (if b < 3 then rawFrame09Block0194 else rawFrame09Block0195)) else (if b < 6 then (if b < 5 then rawFrame09Block0196 else rawFrame09Block0197) else (if b < 7 then rawFrame09Block0198 else rawFrame09Block0199))) else (if b < 12 then (if b < 10 then (if b < 9 then rawFrame09Block0200 else rawFrame09Block0201) else (if b < 11 then rawFrame09Block0202 else rawFrame09Block0203)) else (if b < 14 then (if b < 13 then rawFrame09Block0204 else rawFrame09Block0205) else (if b < 15 then rawFrame09Block0206 else rawFrame09Block0207)))) else (if b < 24 then (if b < 20 then (if b < 18 then (if b < 17 then rawFrame09Block0208 else rawFrame09Block0209) else (if b < 19 then rawFrame09Block0210 else rawFrame09Block0211)) else (if b < 22 then (if b < 21 then rawFrame09Block0212 else rawFrame09Block0213) else (if b < 23 then rawFrame09Block0214 else rawFrame09Block0215))) else (if b < 28 then (if b < 26 then (if b < 25 then rawFrame09Block0216 else rawFrame09Block0217) else (if b < 27 then rawFrame09Block0218 else rawFrame09Block0219)) else (if b < 30 then (if b < 29 then rawFrame09Block0220 else rawFrame09Block0221) else (if b < 31 then rawFrame09Block0222 else rawFrame09Block0223))))) else #[]
def rawPart09006Previous : Array RawChoiceRecord := rawFrame09Block0191

end TanukiP62.RawSyndromeCover.CertificateData
