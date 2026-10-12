import P_6_2.output_graph_raw_syndrome_cover_verification.Frame00Part019
import P_6_2.output_graph_raw_syndrome_cover_verification.Frame00Part018
import P_6_2.output_graph_raw_syndrome_cover_verification.HierarchicalStreams

namespace TanukiP62.RawSyndromeCover.CertificateData
open Hierarchical FiniteCertificateBlocks
set_option maxHeartbeats 0
set_option maxRecDepth 100000

def rawPart00019Lookup (b : Nat) : Array RawChoiceRecord :=
  if b<32 then (if b < 16 then (if b < 8 then (if b < 4 then (if b < 2 then (if b < 1 then rawFrame00Block0608 else rawFrame00Block0609) else (if b < 3 then rawFrame00Block0610 else rawFrame00Block0611)) else (if b < 6 then (if b < 5 then rawFrame00Block0612 else rawFrame00Block0613) else (if b < 7 then rawFrame00Block0614 else rawFrame00Block0615))) else (if b < 12 then (if b < 10 then (if b < 9 then rawFrame00Block0616 else rawFrame00Block0617) else (if b < 11 then rawFrame00Block0618 else rawFrame00Block0619)) else (if b < 14 then (if b < 13 then rawFrame00Block0620 else rawFrame00Block0621) else (if b < 15 then rawFrame00Block0622 else rawFrame00Block0623)))) else (if b < 24 then (if b < 20 then (if b < 18 then (if b < 17 then rawFrame00Block0624 else rawFrame00Block0625) else (if b < 19 then rawFrame00Block0626 else rawFrame00Block0627)) else (if b < 22 then (if b < 21 then rawFrame00Block0628 else rawFrame00Block0629) else (if b < 23 then rawFrame00Block0630 else rawFrame00Block0631))) else (if b < 28 then (if b < 26 then (if b < 25 then rawFrame00Block0632 else rawFrame00Block0633) else (if b < 27 then rawFrame00Block0634 else rawFrame00Block0635)) else (if b < 30 then (if b < 29 then rawFrame00Block0636 else rawFrame00Block0637) else (if b < 31 then rawFrame00Block0638 else rawFrame00Block0639))))) else #[]
def rawPart00019Previous : Array RawChoiceRecord := rawFrame00Block0607

end TanukiP62.RawSyndromeCover.CertificateData
