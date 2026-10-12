import P_6_2.output_graph_raw_syndrome_cover_verification.Frame09Part019
import P_6_2.output_graph_raw_syndrome_cover_verification.Frame09Part018
import P_6_2.output_graph_raw_syndrome_cover_verification.HierarchicalStreams

namespace TanukiP62.RawSyndromeCover.CertificateData
open Hierarchical FiniteCertificateBlocks
set_option maxHeartbeats 0
set_option maxRecDepth 100000

def rawPart09019Lookup (b : Nat) : Array RawChoiceRecord :=
  if b<32 then (if b < 16 then (if b < 8 then (if b < 4 then (if b < 2 then (if b < 1 then rawFrame09Block0608 else rawFrame09Block0609) else (if b < 3 then rawFrame09Block0610 else rawFrame09Block0611)) else (if b < 6 then (if b < 5 then rawFrame09Block0612 else rawFrame09Block0613) else (if b < 7 then rawFrame09Block0614 else rawFrame09Block0615))) else (if b < 12 then (if b < 10 then (if b < 9 then rawFrame09Block0616 else rawFrame09Block0617) else (if b < 11 then rawFrame09Block0618 else rawFrame09Block0619)) else (if b < 14 then (if b < 13 then rawFrame09Block0620 else rawFrame09Block0621) else (if b < 15 then rawFrame09Block0622 else rawFrame09Block0623)))) else (if b < 24 then (if b < 20 then (if b < 18 then (if b < 17 then rawFrame09Block0624 else rawFrame09Block0625) else (if b < 19 then rawFrame09Block0626 else rawFrame09Block0627)) else (if b < 22 then (if b < 21 then rawFrame09Block0628 else rawFrame09Block0629) else (if b < 23 then rawFrame09Block0630 else rawFrame09Block0631))) else (if b < 28 then (if b < 26 then (if b < 25 then rawFrame09Block0632 else rawFrame09Block0633) else (if b < 27 then rawFrame09Block0634 else rawFrame09Block0635)) else (if b < 30 then (if b < 29 then rawFrame09Block0636 else rawFrame09Block0637) else (if b < 31 then rawFrame09Block0638 else rawFrame09Block0639))))) else #[]
def rawPart09019Previous : Array RawChoiceRecord := rawFrame09Block0607

end TanukiP62.RawSyndromeCover.CertificateData
