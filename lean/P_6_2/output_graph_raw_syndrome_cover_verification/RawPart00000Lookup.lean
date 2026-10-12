import P_6_2.output_graph_raw_syndrome_cover_verification.Frame00Part000
import P_6_2.output_graph_raw_syndrome_cover_verification.HierarchicalStreams

namespace TanukiP62.RawSyndromeCover.CertificateData
open Hierarchical FiniteCertificateBlocks
set_option maxHeartbeats 0
set_option maxRecDepth 100000

def rawPart00000Lookup (b : Nat) : Array RawChoiceRecord :=
  if b<32 then (if b < 16 then (if b < 8 then (if b < 4 then (if b < 2 then (if b < 1 then rawFrame00Block0000 else rawFrame00Block0001) else (if b < 3 then rawFrame00Block0002 else rawFrame00Block0003)) else (if b < 6 then (if b < 5 then rawFrame00Block0004 else rawFrame00Block0005) else (if b < 7 then rawFrame00Block0006 else rawFrame00Block0007))) else (if b < 12 then (if b < 10 then (if b < 9 then rawFrame00Block0008 else rawFrame00Block0009) else (if b < 11 then rawFrame00Block0010 else rawFrame00Block0011)) else (if b < 14 then (if b < 13 then rawFrame00Block0012 else rawFrame00Block0013) else (if b < 15 then rawFrame00Block0014 else rawFrame00Block0015)))) else (if b < 24 then (if b < 20 then (if b < 18 then (if b < 17 then rawFrame00Block0016 else rawFrame00Block0017) else (if b < 19 then rawFrame00Block0018 else rawFrame00Block0019)) else (if b < 22 then (if b < 21 then rawFrame00Block0020 else rawFrame00Block0021) else (if b < 23 then rawFrame00Block0022 else rawFrame00Block0023))) else (if b < 28 then (if b < 26 then (if b < 25 then rawFrame00Block0024 else rawFrame00Block0025) else (if b < 27 then rawFrame00Block0026 else rawFrame00Block0027)) else (if b < 30 then (if b < 29 then rawFrame00Block0028 else rawFrame00Block0029) else (if b < 31 then rawFrame00Block0030 else rawFrame00Block0031))))) else #[]
def rawPart00000Previous : Array RawChoiceRecord := #[]

end TanukiP62.RawSyndromeCover.CertificateData
