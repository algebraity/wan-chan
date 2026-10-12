import P_6_2.output_graph_raw_syndrome_cover_verification.Frame01Part022
import P_6_2.output_graph_raw_syndrome_cover_verification.Frame01Part021
import P_6_2.output_graph_raw_syndrome_cover_verification.HierarchicalStreams

namespace TanukiP62.RawSyndromeCover.CertificateData
open Hierarchical FiniteCertificateBlocks
set_option maxHeartbeats 0
set_option maxRecDepth 100000

def rawPart01022Lookup (b : Nat) : Array RawChoiceRecord :=
  if b<32 then (if b < 16 then (if b < 8 then (if b < 4 then (if b < 2 then (if b < 1 then rawFrame01Block0704 else rawFrame01Block0705) else (if b < 3 then rawFrame01Block0706 else rawFrame01Block0707)) else (if b < 6 then (if b < 5 then rawFrame01Block0708 else rawFrame01Block0709) else (if b < 7 then rawFrame01Block0710 else rawFrame01Block0711))) else (if b < 12 then (if b < 10 then (if b < 9 then rawFrame01Block0712 else rawFrame01Block0713) else (if b < 11 then rawFrame01Block0714 else rawFrame01Block0715)) else (if b < 14 then (if b < 13 then rawFrame01Block0716 else rawFrame01Block0717) else (if b < 15 then rawFrame01Block0718 else rawFrame01Block0719)))) else (if b < 24 then (if b < 20 then (if b < 18 then (if b < 17 then rawFrame01Block0720 else rawFrame01Block0721) else (if b < 19 then rawFrame01Block0722 else rawFrame01Block0723)) else (if b < 22 then (if b < 21 then rawFrame01Block0724 else rawFrame01Block0725) else (if b < 23 then rawFrame01Block0726 else rawFrame01Block0727))) else (if b < 28 then (if b < 26 then (if b < 25 then rawFrame01Block0728 else rawFrame01Block0729) else (if b < 27 then rawFrame01Block0730 else rawFrame01Block0731)) else (if b < 30 then (if b < 29 then rawFrame01Block0732 else rawFrame01Block0733) else (if b < 31 then rawFrame01Block0734 else rawFrame01Block0735))))) else #[]
def rawPart01022Previous : Array RawChoiceRecord := rawFrame01Block0703

end TanukiP62.RawSyndromeCover.CertificateData
