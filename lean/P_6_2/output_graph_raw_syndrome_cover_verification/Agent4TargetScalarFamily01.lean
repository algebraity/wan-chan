import P_6_2.output_graph_raw_syndrome_cover_verification.Agent4TargetScalarPart01_000
import P_6_2.output_graph_raw_syndrome_cover_verification.Agent4TargetScalarPart01_001
import P_6_2.output_graph_raw_syndrome_cover_verification.Agent4TargetScalarPart01_002
import P_6_2.output_graph_raw_syndrome_cover_verification.Agent4TargetScalarPart01_003
import P_6_2.output_graph_raw_syndrome_cover_verification.Agent4TargetScalarPart01_004
import P_6_2.output_graph_raw_syndrome_cover_verification.Agent4TargetScalarPart01_005
import P_6_2.output_graph_raw_syndrome_cover_verification.Agent4TargetScalarPart01_006
import P_6_2.output_graph_raw_syndrome_cover_verification.Agent4TargetScalarPart01_007
import P_6_2.output_graph_raw_syndrome_cover_verification.Agent4TargetScalarPart01_008
import P_6_2.output_graph_raw_syndrome_cover_verification.Agent4TargetScalarPart01_009
import P_6_2.output_graph_raw_syndrome_cover_verification.Agent4TargetScalarPart01_010
import P_6_2.output_graph_raw_syndrome_cover_verification.Agent4TargetScalarPart01_011
import P_6_2.output_graph_raw_syndrome_cover_verification.Agent4TargetScalarPart01_012
import P_6_2.output_graph_raw_syndrome_cover_verification.Agent4TargetScalarPart01_013
import P_6_2.output_graph_raw_syndrome_cover_verification.Agent4TargetScalarPart01_014
import P_6_2.output_graph_raw_syndrome_cover_verification.Agent4TargetScalarPart01_015
import P_6_2.output_graph_raw_syndrome_cover_verification.Agent4TargetScalarPart01_016
import P_6_2.output_graph_raw_syndrome_cover_verification.Agent4TargetScalarPart01_017
import P_6_2.output_graph_raw_syndrome_cover_verification.Agent4TargetScalarPart01_018
import P_6_2.output_graph_raw_syndrome_cover_verification.Agent4TargetScalarPart01_019
import P_6_2.output_graph_raw_syndrome_cover_verification.Agent4TargetScalarPart01_020
import P_6_2.output_graph_raw_syndrome_cover_verification.Agent4TargetScalarPart01_021
import P_6_2.output_graph_raw_syndrome_cover_verification.Agent4TargetScalarPart01_022
import P_6_2.output_graph_raw_syndrome_cover_verification.Agent4TargetScalarPart01_023
import P_6_2.output_graph_raw_syndrome_cover_verification.Agent4TargetScalarPart01_024
import P_6_2.output_graph_raw_syndrome_cover_verification.Agent4TargetScalarPart01_025
import P_6_2.output_graph_raw_syndrome_cover_verification.Agent4TargetScalarPart01_026
import P_6_2.output_graph_raw_syndrome_cover_verification.Agent4TargetScalarPart01_027
import P_6_2.output_graph_raw_syndrome_cover_verification.Agent4TargetScalarPart01_028
import P_6_2.output_graph_raw_syndrome_cover_verification.Agent4TargetScalarPart01_029
import P_6_2.output_graph_raw_syndrome_cover_verification.Agent4TargetScalarPart01_030
import P_6_2.output_graph_raw_syndrome_cover_verification.Agent4TargetScalarPart01_031
import P_6_2.output_graph_raw_syndrome_cover_verification.Agent4TargetScalarPart01_032
import P_6_2.output_graph_raw_syndrome_cover_verification.Agent4TargetScalarPart01_033
import P_6_2.output_graph_raw_syndrome_cover_verification.Agent4TargetScalarPart01_034
import P_6_2.output_graph_raw_syndrome_cover_verification.Agent4TargetScalarPart01_035
import P_6_2.output_graph_raw_syndrome_cover_verification.Agent4TargetScalarPart01_036
import P_6_2.output_graph_raw_syndrome_cover_verification.Agent4TargetScalarPart01_037
import P_6_2.output_graph_raw_syndrome_cover_verification.Agent4TargetScalarPart01_038
import P_6_2.output_graph_raw_syndrome_cover_verification.Agent4TargetScalarPart01_039
import P_6_2.output_graph_raw_syndrome_cover_verification.Agent4TargetScalarPart01_040
import P_6_2.output_graph_raw_syndrome_cover_verification.Agent4TargetScalarPart01_041
import P_6_2.output_graph_raw_syndrome_cover_verification.Agent4TargetScalarPart01_042
import P_6_2.output_graph_raw_syndrome_cover_verification.Agent4TargetScalarPart01_043
import P_6_2.output_graph_raw_syndrome_cover_verification.Agent4TargetScalarPart01_044
import P_6_2.output_graph_raw_syndrome_cover_verification.Agent4TargetScalarPart01_045
import P_6_2.output_graph_raw_syndrome_cover_verification.Agent4TargetScalarPart01_046
import P_6_2.output_graph_raw_syndrome_cover_verification.Agent4TargetScalarPart01_047
import P_6_2.output_graph_raw_syndrome_cover_verification.Agent4TargetScalarPart01_048
import P_6_2.output_graph_raw_syndrome_cover_verification.Agent4TargetScalarPart01_049
import P_6_2.output_graph_raw_syndrome_cover_verification.Agent4TargetScalarPart01_050
import P_6_2.output_graph_raw_syndrome_cover_verification.Agent4TargetScalarPart01_051
import P_6_2.output_graph_raw_syndrome_cover_verification.Agent4TargetScalarPart01_052
import P_6_2.output_graph_raw_syndrome_cover_verification.Agent4TargetScalarPart01_053
import P_6_2.output_graph_raw_syndrome_cover_verification.Agent4TargetScalarPart01_054
import P_6_2.output_graph_raw_syndrome_cover_verification.Agent4TargetScalarPart01_055
import P_6_2.output_graph_raw_syndrome_cover_verification.Agent4TargetScalarPart01_056
import P_6_2.output_graph_raw_syndrome_cover_verification.Agent4TargetScalarPart01_057
import P_6_2.output_graph_raw_syndrome_cover_verification.Agent4TargetScalarPart01_058
import P_6_2.output_graph_raw_syndrome_cover_verification.Agent4TargetScalarPart01_059

set_option maxHeartbeats 0
set_option maxRecDepth 100000
namespace TanukiP62.RawSyndromeCover.TargetLookup

def fastFamily01 (i : Nat) : Nat :=
  let p := i / 512
  if p < 60 then (if p < 30 then (if p < 15 then (if p < 7 then (if p < 3 then (if p < 1 then targetPart01_000 (i % 512) else (if p < 2 then targetPart01_001 (i % 512) else targetPart01_002 (i % 512))) else (if p < 5 then (if p < 4 then targetPart01_003 (i % 512) else targetPart01_004 (i % 512)) else (if p < 6 then targetPart01_005 (i % 512) else targetPart01_006 (i % 512)))) else (if p < 11 then (if p < 9 then (if p < 8 then targetPart01_007 (i % 512) else targetPart01_008 (i % 512)) else (if p < 10 then targetPart01_009 (i % 512) else targetPart01_010 (i % 512))) else (if p < 13 then (if p < 12 then targetPart01_011 (i % 512) else targetPart01_012 (i % 512)) else (if p < 14 then targetPart01_013 (i % 512) else targetPart01_014 (i % 512))))) else (if p < 22 then (if p < 18 then (if p < 16 then targetPart01_015 (i % 512) else (if p < 17 then targetPart01_016 (i % 512) else targetPart01_017 (i % 512))) else (if p < 20 then (if p < 19 then targetPart01_018 (i % 512) else targetPart01_019 (i % 512)) else (if p < 21 then targetPart01_020 (i % 512) else targetPart01_021 (i % 512)))) else (if p < 26 then (if p < 24 then (if p < 23 then targetPart01_022 (i % 512) else targetPart01_023 (i % 512)) else (if p < 25 then targetPart01_024 (i % 512) else targetPart01_025 (i % 512))) else (if p < 28 then (if p < 27 then targetPart01_026 (i % 512) else targetPart01_027 (i % 512)) else (if p < 29 then targetPart01_028 (i % 512) else targetPart01_029 (i % 512)))))) else (if p < 45 then (if p < 37 then (if p < 33 then (if p < 31 then targetPart01_030 (i % 512) else (if p < 32 then targetPart01_031 (i % 512) else targetPart01_032 (i % 512))) else (if p < 35 then (if p < 34 then targetPart01_033 (i % 512) else targetPart01_034 (i % 512)) else (if p < 36 then targetPart01_035 (i % 512) else targetPart01_036 (i % 512)))) else (if p < 41 then (if p < 39 then (if p < 38 then targetPart01_037 (i % 512) else targetPart01_038 (i % 512)) else (if p < 40 then targetPart01_039 (i % 512) else targetPart01_040 (i % 512))) else (if p < 43 then (if p < 42 then targetPart01_041 (i % 512) else targetPart01_042 (i % 512)) else (if p < 44 then targetPart01_043 (i % 512) else targetPart01_044 (i % 512))))) else (if p < 52 then (if p < 48 then (if p < 46 then targetPart01_045 (i % 512) else (if p < 47 then targetPart01_046 (i % 512) else targetPart01_047 (i % 512))) else (if p < 50 then (if p < 49 then targetPart01_048 (i % 512) else targetPart01_049 (i % 512)) else (if p < 51 then targetPart01_050 (i % 512) else targetPart01_051 (i % 512)))) else (if p < 56 then (if p < 54 then (if p < 53 then targetPart01_052 (i % 512) else targetPart01_053 (i % 512)) else (if p < 55 then targetPart01_054 (i % 512) else targetPart01_055 (i % 512))) else (if p < 58 then (if p < 57 then targetPart01_056 (i % 512) else targetPart01_057 (i % 512)) else (if p < 59 then targetPart01_058 (i % 512) else targetPart01_059 (i % 512))))))) else 0

end TanukiP62.RawSyndromeCover.TargetLookup
