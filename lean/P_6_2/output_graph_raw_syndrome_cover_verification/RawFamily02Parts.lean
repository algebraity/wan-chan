import P_6_2.output_graph_raw_syndrome_cover_verification.RawPart02000Lookup
import P_6_2.output_graph_raw_syndrome_cover_verification.RawPart02001Lookup
import P_6_2.output_graph_raw_syndrome_cover_verification.RawPart02002Lookup
import P_6_2.output_graph_raw_syndrome_cover_verification.RawPart02003Lookup
import P_6_2.output_graph_raw_syndrome_cover_verification.RawPart02004Lookup
import P_6_2.output_graph_raw_syndrome_cover_verification.RawPart02005Lookup
import P_6_2.output_graph_raw_syndrome_cover_verification.RawPart02006Lookup
import P_6_2.output_graph_raw_syndrome_cover_verification.RawPart02007Lookup
import P_6_2.output_graph_raw_syndrome_cover_verification.RawPart02008Lookup
import P_6_2.output_graph_raw_syndrome_cover_verification.RawPart02009Lookup
import P_6_2.output_graph_raw_syndrome_cover_verification.RawPart02010Lookup
import P_6_2.output_graph_raw_syndrome_cover_verification.RawPart02011Lookup
import P_6_2.output_graph_raw_syndrome_cover_verification.RawPart02012Lookup
import P_6_2.output_graph_raw_syndrome_cover_verification.RawPart02013Lookup
import P_6_2.output_graph_raw_syndrome_cover_verification.RawPart02014Lookup
import P_6_2.output_graph_raw_syndrome_cover_verification.RawPart02015Lookup
import P_6_2.output_graph_raw_syndrome_cover_verification.RawPart02016Lookup
import P_6_2.output_graph_raw_syndrome_cover_verification.RawPart02017Lookup
import P_6_2.output_graph_raw_syndrome_cover_verification.RawPart02018Lookup
import P_6_2.output_graph_raw_syndrome_cover_verification.RawPart02019Lookup
import P_6_2.output_graph_raw_syndrome_cover_verification.RawPart02020Lookup
import P_6_2.output_graph_raw_syndrome_cover_verification.RawPart02021Lookup

namespace TanukiP62.RawSyndromeCover.CertificateData
open Hierarchical FiniteCertificateBlocks
set_option maxHeartbeats 0
set_option maxRecDepth 100000

def rawFamily02Parts (p b : Nat) : Array RawChoiceRecord :=
  if p<22 then (if p < 11 then (if p < 5 then (if p < 2 then (if p < 1 then rawPart02000Lookup b else rawPart02001Lookup b) else (if p < 3 then rawPart02002Lookup b else (if p < 4 then rawPart02003Lookup b else rawPart02004Lookup b))) else (if p < 8 then (if p < 6 then rawPart02005Lookup b else (if p < 7 then rawPart02006Lookup b else rawPart02007Lookup b)) else (if p < 9 then rawPart02008Lookup b else (if p < 10 then rawPart02009Lookup b else rawPart02010Lookup b)))) else (if p < 16 then (if p < 13 then (if p < 12 then rawPart02011Lookup b else rawPart02012Lookup b) else (if p < 14 then rawPart02013Lookup b else (if p < 15 then rawPart02014Lookup b else rawPart02015Lookup b))) else (if p < 19 then (if p < 17 then rawPart02016Lookup b else (if p < 18 then rawPart02017Lookup b else rawPart02018Lookup b)) else (if p < 20 then rawPart02019Lookup b else (if p < 21 then rawPart02020Lookup b else rawPart02021Lookup b))))) else #[]
def rawFamily02Previous (p : Nat) : Array RawChoiceRecord :=
  if p<22 then (if p < 11 then (if p < 5 then (if p < 2 then (if p < 1 then rawPart02000Previous else rawPart02001Previous) else (if p < 3 then rawPart02002Previous else (if p < 4 then rawPart02003Previous else rawPart02004Previous))) else (if p < 8 then (if p < 6 then rawPart02005Previous else (if p < 7 then rawPart02006Previous else rawPart02007Previous)) else (if p < 9 then rawPart02008Previous else (if p < 10 then rawPart02009Previous else rawPart02010Previous)))) else (if p < 16 then (if p < 13 then (if p < 12 then rawPart02011Previous else rawPart02012Previous) else (if p < 14 then rawPart02013Previous else (if p < 15 then rawPart02014Previous else rawPart02015Previous))) else (if p < 19 then (if p < 17 then rawPart02016Previous else (if p < 18 then rawPart02017Previous else rawPart02018Previous)) else (if p < 20 then rawPart02019Previous else (if p < 21 then rawPart02020Previous else rawPart02021Previous))))) else #[]

end TanukiP62.RawSyndromeCover.CertificateData
