import P_6_2.output_graph_raw_syndrome_cover_verification.Frame04Part000
import P_6_2.output_graph_raw_syndrome_cover_verification.HierarchicalStreams

namespace TanukiP62.RawSyndromeCover.CertificateData
open Hierarchical FiniteCertificateBlocks
set_option maxHeartbeats 0
set_option maxRecDepth 100000

def rawPart04000Lookup (b : Nat) : Array RawChoiceRecord :=
  if b<19 then (if b < 9 then (if b < 4 then (if b < 2 then (if b < 1 then rawFrame04Block0000 else rawFrame04Block0001) else (if b < 3 then rawFrame04Block0002 else rawFrame04Block0003)) else (if b < 6 then (if b < 5 then rawFrame04Block0004 else rawFrame04Block0005) else (if b < 7 then rawFrame04Block0006 else (if b < 8 then rawFrame04Block0007 else rawFrame04Block0008)))) else (if b < 14 then (if b < 11 then (if b < 10 then rawFrame04Block0009 else rawFrame04Block0010) else (if b < 12 then rawFrame04Block0011 else (if b < 13 then rawFrame04Block0012 else rawFrame04Block0013))) else (if b < 16 then (if b < 15 then rawFrame04Block0014 else rawFrame04Block0015) else (if b < 17 then rawFrame04Block0016 else (if b < 18 then rawFrame04Block0017 else rawFrame04Block0018))))) else #[]
def rawPart04000Previous : Array RawChoiceRecord := #[]

end TanukiP62.RawSyndromeCover.CertificateData
