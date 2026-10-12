import P_6_2.output_graph_raw_syndrome_cover_verification.Frame03Part000
import P_6_2.output_graph_raw_syndrome_cover_verification.HierarchicalStreams

namespace TanukiP62.RawSyndromeCover.CertificateData
open Hierarchical FiniteCertificateBlocks
set_option maxHeartbeats 0
set_option maxRecDepth 100000

def rawPart03000Lookup (b : Nat) : Array RawChoiceRecord :=
  if b<32 then (if b < 16 then (if b < 8 then (if b < 4 then (if b < 2 then (if b < 1 then rawFrame03Block0000 else rawFrame03Block0001) else (if b < 3 then rawFrame03Block0002 else rawFrame03Block0003)) else (if b < 6 then (if b < 5 then rawFrame03Block0004 else rawFrame03Block0005) else (if b < 7 then rawFrame03Block0006 else rawFrame03Block0007))) else (if b < 12 then (if b < 10 then (if b < 9 then rawFrame03Block0008 else rawFrame03Block0009) else (if b < 11 then rawFrame03Block0010 else rawFrame03Block0011)) else (if b < 14 then (if b < 13 then rawFrame03Block0012 else rawFrame03Block0013) else (if b < 15 then rawFrame03Block0014 else rawFrame03Block0015)))) else (if b < 24 then (if b < 20 then (if b < 18 then (if b < 17 then rawFrame03Block0016 else rawFrame03Block0017) else (if b < 19 then rawFrame03Block0018 else rawFrame03Block0019)) else (if b < 22 then (if b < 21 then rawFrame03Block0020 else rawFrame03Block0021) else (if b < 23 then rawFrame03Block0022 else rawFrame03Block0023))) else (if b < 28 then (if b < 26 then (if b < 25 then rawFrame03Block0024 else rawFrame03Block0025) else (if b < 27 then rawFrame03Block0026 else rawFrame03Block0027)) else (if b < 30 then (if b < 29 then rawFrame03Block0028 else rawFrame03Block0029) else (if b < 31 then rawFrame03Block0030 else rawFrame03Block0031))))) else #[]
def rawPart03000Previous : Array RawChoiceRecord := #[]

end TanukiP62.RawSyndromeCover.CertificateData
