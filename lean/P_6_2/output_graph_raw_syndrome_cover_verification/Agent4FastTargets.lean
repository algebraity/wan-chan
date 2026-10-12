import P_6_2.output_graph_raw_syndrome_cover_verification.Agent4TargetScalarFamily00
import P_6_2.output_graph_raw_syndrome_cover_verification.Agent4TargetScalarFamily01
import P_6_2.output_graph_raw_syndrome_cover_verification.Agent4TargetScalarFamily02
import P_6_2.output_graph_raw_syndrome_cover_verification.Agent4TargetScalarFamily03
import P_6_2.output_graph_raw_syndrome_cover_verification.Agent4TargetScalarFamily04
import P_6_2.output_graph_raw_syndrome_cover_verification.Agent4TargetScalarFamily05
import P_6_2.output_graph_raw_syndrome_cover_verification.Agent4TargetScalarFamily06
import P_6_2.output_graph_raw_syndrome_cover_verification.Agent4TargetScalarFamily07
import P_6_2.output_graph_raw_syndrome_cover_verification.Agent4TargetScalarFamily08
import P_6_2.output_graph_raw_syndrome_cover_verification.Agent4TargetScalarFamily09
import P_6_2.output_graph_raw_syndrome_cover_verification.Agent4TargetScalarFamily10
import P_6_2.output_graph_raw_syndrome_cover_verification.Agent4TargetScalarFamily11
import P_6_2.output_graph_raw_syndrome_cover_verification.Agent4TargetScalarFamily12
import P_6_2.output_graph_raw_syndrome_cover_verification.Agent4TargetScalarFamily13

set_option maxHeartbeats 0
set_option maxRecDepth 100000
namespace TanukiP62.RawSyndromeCover.TargetLookup

def fastTarget (f i : Nat) : Nat :=
  if f < 14 then (if f < 7 then (if f < 3 then (if f < 1 then fastFamily00 i else (if f < 2 then fastFamily01 i else fastFamily02 i)) else (if f < 5 then (if f < 4 then fastFamily03 i else fastFamily04 i) else (if f < 6 then fastFamily05 i else fastFamily06 i))) else (if f < 10 then (if f < 8 then fastFamily07 i else (if f < 9 then fastFamily08 i else fastFamily09 i)) else (if f < 12 then (if f < 11 then fastFamily10 i else fastFamily11 i) else (if f < 13 then fastFamily12 i else fastFamily13 i)))) else 0

end TanukiP62.RawSyndromeCover.TargetLookup
