import P_6_2.output_graph_raw_syndrome_cover_verification.RawPart09000Lookup
import P_6_2.output_graph_raw_syndrome_cover_verification.RawPart09001Lookup
import P_6_2.output_graph_raw_syndrome_cover_verification.RawPart09002Lookup
import P_6_2.output_graph_raw_syndrome_cover_verification.RawPart09003Lookup
import P_6_2.output_graph_raw_syndrome_cover_verification.RawPart09004Lookup
import P_6_2.output_graph_raw_syndrome_cover_verification.RawPart09005Lookup
import P_6_2.output_graph_raw_syndrome_cover_verification.RawPart09006Lookup
import P_6_2.output_graph_raw_syndrome_cover_verification.RawPart09007Lookup
import P_6_2.output_graph_raw_syndrome_cover_verification.RawPart09008Lookup
import P_6_2.output_graph_raw_syndrome_cover_verification.RawPart09009Lookup
import P_6_2.output_graph_raw_syndrome_cover_verification.RawPart09010Lookup
import P_6_2.output_graph_raw_syndrome_cover_verification.RawPart09011Lookup
import P_6_2.output_graph_raw_syndrome_cover_verification.RawPart09012Lookup
import P_6_2.output_graph_raw_syndrome_cover_verification.RawPart09013Lookup
import P_6_2.output_graph_raw_syndrome_cover_verification.RawPart09014Lookup
import P_6_2.output_graph_raw_syndrome_cover_verification.RawPart09015Lookup
import P_6_2.output_graph_raw_syndrome_cover_verification.RawPart09016Lookup
import P_6_2.output_graph_raw_syndrome_cover_verification.RawPart09017Lookup
import P_6_2.output_graph_raw_syndrome_cover_verification.RawPart09018Lookup
import P_6_2.output_graph_raw_syndrome_cover_verification.RawPart09019Lookup
import P_6_2.output_graph_raw_syndrome_cover_verification.RawPart09020Lookup
import P_6_2.output_graph_raw_syndrome_cover_verification.RawPart09021Lookup
import P_6_2.output_graph_raw_syndrome_cover_verification.RawPart09022Lookup
import P_6_2.output_graph_raw_syndrome_cover_verification.RawPart09023Lookup
import P_6_2.output_graph_raw_syndrome_cover_verification.RawPart09024Lookup
import P_6_2.output_graph_raw_syndrome_cover_verification.RawPart09025Lookup
import P_6_2.output_graph_raw_syndrome_cover_verification.RawPart09026Lookup
import P_6_2.output_graph_raw_syndrome_cover_verification.RawPart09027Lookup
import P_6_2.output_graph_raw_syndrome_cover_verification.RawPart09028Lookup

namespace TanukiP62.RawSyndromeCover.CertificateData
open Hierarchical FiniteCertificateBlocks
set_option maxHeartbeats 0
set_option maxRecDepth 100000

def rawFamily09Parts (p b : Nat) : Array RawChoiceRecord :=
  if p<29 then (if p < 14 then (if p < 7 then (if p < 3 then (if p < 1 then rawPart09000Lookup b else (if p < 2 then rawPart09001Lookup b else rawPart09002Lookup b)) else (if p < 5 then (if p < 4 then rawPart09003Lookup b else rawPart09004Lookup b) else (if p < 6 then rawPart09005Lookup b else rawPart09006Lookup b))) else (if p < 10 then (if p < 8 then rawPart09007Lookup b else (if p < 9 then rawPart09008Lookup b else rawPart09009Lookup b)) else (if p < 12 then (if p < 11 then rawPart09010Lookup b else rawPart09011Lookup b) else (if p < 13 then rawPart09012Lookup b else rawPart09013Lookup b)))) else (if p < 21 then (if p < 17 then (if p < 15 then rawPart09014Lookup b else (if p < 16 then rawPart09015Lookup b else rawPart09016Lookup b)) else (if p < 19 then (if p < 18 then rawPart09017Lookup b else rawPart09018Lookup b) else (if p < 20 then rawPart09019Lookup b else rawPart09020Lookup b))) else (if p < 25 then (if p < 23 then (if p < 22 then rawPart09021Lookup b else rawPart09022Lookup b) else (if p < 24 then rawPart09023Lookup b else rawPart09024Lookup b)) else (if p < 27 then (if p < 26 then rawPart09025Lookup b else rawPart09026Lookup b) else (if p < 28 then rawPart09027Lookup b else rawPart09028Lookup b))))) else #[]
def rawFamily09Previous (p : Nat) : Array RawChoiceRecord :=
  if p<29 then (if p < 14 then (if p < 7 then (if p < 3 then (if p < 1 then rawPart09000Previous else (if p < 2 then rawPart09001Previous else rawPart09002Previous)) else (if p < 5 then (if p < 4 then rawPart09003Previous else rawPart09004Previous) else (if p < 6 then rawPart09005Previous else rawPart09006Previous))) else (if p < 10 then (if p < 8 then rawPart09007Previous else (if p < 9 then rawPart09008Previous else rawPart09009Previous)) else (if p < 12 then (if p < 11 then rawPart09010Previous else rawPart09011Previous) else (if p < 13 then rawPart09012Previous else rawPart09013Previous)))) else (if p < 21 then (if p < 17 then (if p < 15 then rawPart09014Previous else (if p < 16 then rawPart09015Previous else rawPart09016Previous)) else (if p < 19 then (if p < 18 then rawPart09017Previous else rawPart09018Previous) else (if p < 20 then rawPart09019Previous else rawPart09020Previous))) else (if p < 25 then (if p < 23 then (if p < 22 then rawPart09021Previous else rawPart09022Previous) else (if p < 24 then rawPart09023Previous else rawPart09024Previous)) else (if p < 27 then (if p < 26 then rawPart09025Previous else rawPart09026Previous) else (if p < 28 then rawPart09027Previous else rawPart09028Previous))))) else #[]

end TanukiP62.RawSyndromeCover.CertificateData
