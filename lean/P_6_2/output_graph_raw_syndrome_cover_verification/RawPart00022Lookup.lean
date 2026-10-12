import P_6_2.output_graph_raw_syndrome_cover_verification.Frame00Part022
import P_6_2.output_graph_raw_syndrome_cover_verification.Frame00Part021
import P_6_2.output_graph_raw_syndrome_cover_verification.HierarchicalStreams

namespace TanukiP62.RawSyndromeCover.CertificateData
open Hierarchical FiniteCertificateBlocks
set_option maxHeartbeats 0
set_option maxRecDepth 100000

def rawPart00022Lookup (b : Nat) : Array RawChoiceRecord :=
  if b<32 then (if b < 16 then (if b < 8 then (if b < 4 then (if b < 2 then (if b < 1 then rawFrame00Block0704 else rawFrame00Block0705) else (if b < 3 then rawFrame00Block0706 else rawFrame00Block0707)) else (if b < 6 then (if b < 5 then rawFrame00Block0708 else rawFrame00Block0709) else (if b < 7 then rawFrame00Block0710 else rawFrame00Block0711))) else (if b < 12 then (if b < 10 then (if b < 9 then rawFrame00Block0712 else rawFrame00Block0713) else (if b < 11 then rawFrame00Block0714 else rawFrame00Block0715)) else (if b < 14 then (if b < 13 then rawFrame00Block0716 else rawFrame00Block0717) else (if b < 15 then rawFrame00Block0718 else rawFrame00Block0719)))) else (if b < 24 then (if b < 20 then (if b < 18 then (if b < 17 then rawFrame00Block0720 else rawFrame00Block0721) else (if b < 19 then rawFrame00Block0722 else rawFrame00Block0723)) else (if b < 22 then (if b < 21 then rawFrame00Block0724 else rawFrame00Block0725) else (if b < 23 then rawFrame00Block0726 else rawFrame00Block0727))) else (if b < 28 then (if b < 26 then (if b < 25 then rawFrame00Block0728 else rawFrame00Block0729) else (if b < 27 then rawFrame00Block0730 else rawFrame00Block0731)) else (if b < 30 then (if b < 29 then rawFrame00Block0732 else rawFrame00Block0733) else (if b < 31 then rawFrame00Block0734 else rawFrame00Block0735))))) else #[]
def rawPart00022Previous : Array RawChoiceRecord := rawFrame00Block0703

end TanukiP62.RawSyndromeCover.CertificateData
