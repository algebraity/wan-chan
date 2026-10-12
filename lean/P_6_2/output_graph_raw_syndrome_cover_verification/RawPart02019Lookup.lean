import P_6_2.output_graph_raw_syndrome_cover_verification.Frame02Part019
import P_6_2.output_graph_raw_syndrome_cover_verification.Frame02Part018
import P_6_2.output_graph_raw_syndrome_cover_verification.HierarchicalStreams

namespace TanukiP62.RawSyndromeCover.CertificateData
open Hierarchical FiniteCertificateBlocks
set_option maxHeartbeats 0
set_option maxRecDepth 100000

def rawPart02019Lookup (b : Nat) : Array RawChoiceRecord :=
  if b<32 then (if b < 16 then (if b < 8 then (if b < 4 then (if b < 2 then (if b < 1 then rawFrame02Block0608 else rawFrame02Block0609) else (if b < 3 then rawFrame02Block0610 else rawFrame02Block0611)) else (if b < 6 then (if b < 5 then rawFrame02Block0612 else rawFrame02Block0613) else (if b < 7 then rawFrame02Block0614 else rawFrame02Block0615))) else (if b < 12 then (if b < 10 then (if b < 9 then rawFrame02Block0616 else rawFrame02Block0617) else (if b < 11 then rawFrame02Block0618 else rawFrame02Block0619)) else (if b < 14 then (if b < 13 then rawFrame02Block0620 else rawFrame02Block0621) else (if b < 15 then rawFrame02Block0622 else rawFrame02Block0623)))) else (if b < 24 then (if b < 20 then (if b < 18 then (if b < 17 then rawFrame02Block0624 else rawFrame02Block0625) else (if b < 19 then rawFrame02Block0626 else rawFrame02Block0627)) else (if b < 22 then (if b < 21 then rawFrame02Block0628 else rawFrame02Block0629) else (if b < 23 then rawFrame02Block0630 else rawFrame02Block0631))) else (if b < 28 then (if b < 26 then (if b < 25 then rawFrame02Block0632 else rawFrame02Block0633) else (if b < 27 then rawFrame02Block0634 else rawFrame02Block0635)) else (if b < 30 then (if b < 29 then rawFrame02Block0636 else rawFrame02Block0637) else (if b < 31 then rawFrame02Block0638 else rawFrame02Block0639))))) else #[]
def rawPart02019Previous : Array RawChoiceRecord := rawFrame02Block0607

end TanukiP62.RawSyndromeCover.CertificateData
