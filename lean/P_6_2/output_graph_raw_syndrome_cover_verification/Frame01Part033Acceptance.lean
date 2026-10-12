import P_6_2.output_graph_raw_syndrome_cover_verification.Frame01Part033
import P_6_2.output_graph_raw_syndrome_cover_verification.Frames
import P_6_2.output_graph_raw_syndrome_cover_verification.NormalizedTargets
import P_6_2.output_graph_raw_syndrome_cover_verification.Checks
import P_6_2.output_graph_raw_syndrome_cover_verification.AdjacentListEvaluation
import P_6_2.output_graph_raw_syndrome_cover_verification.Frame01Part032
namespace TanukiP62.RawSyndromeCover.CertificateData
open CoordinateSwapEvaluation
set_option maxHeartbeats 0
set_option maxRecDepth 100000

theorem rawFrame01Block1056_adjacent_checked : adjacentBlockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) (familyProgram 1) rawFrame01Block1056=true := by decide +kernel
theorem rawFrame01Block1056_checked : blockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) rawFrame01Block1056=true := adjacent_block_sound 1 (by decide) rawFrame01Block1056 rawFrame01Block1056_adjacent_checked
theorem rawFrame01Block1056_size_checked : (rawFrame01Block1056.size==256)=true := by decide +kernel
theorem rawFrame01Block1056_boundary_checked : decide (rawFrame01Block1055[rawFrame01Block1055.size-1]!.singletonWord < rawFrame01Block1056[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame01Block1056_checked

theorem rawFrame01Block1057_adjacent_checked : adjacentBlockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) (familyProgram 1) rawFrame01Block1057=true := by decide +kernel
theorem rawFrame01Block1057_checked : blockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) rawFrame01Block1057=true := adjacent_block_sound 1 (by decide) rawFrame01Block1057 rawFrame01Block1057_adjacent_checked
theorem rawFrame01Block1057_size_checked : (rawFrame01Block1057.size==256)=true := by decide +kernel
theorem rawFrame01Block1057_boundary_checked : decide (rawFrame01Block1056[rawFrame01Block1056.size-1]!.singletonWord < rawFrame01Block1057[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame01Block1057_checked

theorem rawFrame01Block1058_adjacent_checked : adjacentBlockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) (familyProgram 1) rawFrame01Block1058=true := by decide +kernel
theorem rawFrame01Block1058_checked : blockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) rawFrame01Block1058=true := adjacent_block_sound 1 (by decide) rawFrame01Block1058 rawFrame01Block1058_adjacent_checked
theorem rawFrame01Block1058_size_checked : (rawFrame01Block1058.size==256)=true := by decide +kernel
theorem rawFrame01Block1058_boundary_checked : decide (rawFrame01Block1057[rawFrame01Block1057.size-1]!.singletonWord < rawFrame01Block1058[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame01Block1058_checked

theorem rawFrame01Block1059_adjacent_checked : adjacentBlockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) (familyProgram 1) rawFrame01Block1059=true := by decide +kernel
theorem rawFrame01Block1059_checked : blockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) rawFrame01Block1059=true := adjacent_block_sound 1 (by decide) rawFrame01Block1059 rawFrame01Block1059_adjacent_checked
theorem rawFrame01Block1059_size_checked : (rawFrame01Block1059.size==256)=true := by decide +kernel
theorem rawFrame01Block1059_boundary_checked : decide (rawFrame01Block1058[rawFrame01Block1058.size-1]!.singletonWord < rawFrame01Block1059[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame01Block1059_checked

theorem rawFrame01Block1060_adjacent_checked : adjacentBlockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) (familyProgram 1) rawFrame01Block1060=true := by decide +kernel
theorem rawFrame01Block1060_checked : blockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) rawFrame01Block1060=true := adjacent_block_sound 1 (by decide) rawFrame01Block1060 rawFrame01Block1060_adjacent_checked
theorem rawFrame01Block1060_size_checked : (rawFrame01Block1060.size==256)=true := by decide +kernel
theorem rawFrame01Block1060_boundary_checked : decide (rawFrame01Block1059[rawFrame01Block1059.size-1]!.singletonWord < rawFrame01Block1060[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame01Block1060_checked

theorem rawFrame01Block1061_adjacent_checked : adjacentBlockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) (familyProgram 1) rawFrame01Block1061=true := by decide +kernel
theorem rawFrame01Block1061_checked : blockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) rawFrame01Block1061=true := adjacent_block_sound 1 (by decide) rawFrame01Block1061 rawFrame01Block1061_adjacent_checked
theorem rawFrame01Block1061_size_checked : (rawFrame01Block1061.size==256)=true := by decide +kernel
theorem rawFrame01Block1061_boundary_checked : decide (rawFrame01Block1060[rawFrame01Block1060.size-1]!.singletonWord < rawFrame01Block1061[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame01Block1061_checked

theorem rawFrame01Block1062_adjacent_checked : adjacentBlockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) (familyProgram 1) rawFrame01Block1062=true := by decide +kernel
theorem rawFrame01Block1062_checked : blockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) rawFrame01Block1062=true := adjacent_block_sound 1 (by decide) rawFrame01Block1062 rawFrame01Block1062_adjacent_checked
theorem rawFrame01Block1062_size_checked : (rawFrame01Block1062.size==256)=true := by decide +kernel
theorem rawFrame01Block1062_boundary_checked : decide (rawFrame01Block1061[rawFrame01Block1061.size-1]!.singletonWord < rawFrame01Block1062[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame01Block1062_checked

theorem rawFrame01Block1063_adjacent_checked : adjacentBlockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) (familyProgram 1) rawFrame01Block1063=true := by decide +kernel
theorem rawFrame01Block1063_checked : blockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) rawFrame01Block1063=true := adjacent_block_sound 1 (by decide) rawFrame01Block1063 rawFrame01Block1063_adjacent_checked
theorem rawFrame01Block1063_size_checked : (rawFrame01Block1063.size==256)=true := by decide +kernel
theorem rawFrame01Block1063_boundary_checked : decide (rawFrame01Block1062[rawFrame01Block1062.size-1]!.singletonWord < rawFrame01Block1063[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame01Block1063_checked

theorem rawFrame01Block1064_adjacent_checked : adjacentBlockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) (familyProgram 1) rawFrame01Block1064=true := by decide +kernel
theorem rawFrame01Block1064_checked : blockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) rawFrame01Block1064=true := adjacent_block_sound 1 (by decide) rawFrame01Block1064 rawFrame01Block1064_adjacent_checked
theorem rawFrame01Block1064_size_checked : (rawFrame01Block1064.size==256)=true := by decide +kernel
theorem rawFrame01Block1064_boundary_checked : decide (rawFrame01Block1063[rawFrame01Block1063.size-1]!.singletonWord < rawFrame01Block1064[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame01Block1064_checked

theorem rawFrame01Block1065_adjacent_checked : adjacentBlockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) (familyProgram 1) rawFrame01Block1065=true := by decide +kernel
theorem rawFrame01Block1065_checked : blockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) rawFrame01Block1065=true := adjacent_block_sound 1 (by decide) rawFrame01Block1065 rawFrame01Block1065_adjacent_checked
theorem rawFrame01Block1065_size_checked : (rawFrame01Block1065.size==256)=true := by decide +kernel
theorem rawFrame01Block1065_boundary_checked : decide (rawFrame01Block1064[rawFrame01Block1064.size-1]!.singletonWord < rawFrame01Block1065[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame01Block1065_checked

theorem rawFrame01Block1066_adjacent_checked : adjacentBlockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) (familyProgram 1) rawFrame01Block1066=true := by decide +kernel
theorem rawFrame01Block1066_checked : blockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) rawFrame01Block1066=true := adjacent_block_sound 1 (by decide) rawFrame01Block1066 rawFrame01Block1066_adjacent_checked
theorem rawFrame01Block1066_size_checked : (rawFrame01Block1066.size==256)=true := by decide +kernel
theorem rawFrame01Block1066_boundary_checked : decide (rawFrame01Block1065[rawFrame01Block1065.size-1]!.singletonWord < rawFrame01Block1066[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame01Block1066_checked

theorem rawFrame01Block1067_adjacent_checked : adjacentBlockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) (familyProgram 1) rawFrame01Block1067=true := by decide +kernel
theorem rawFrame01Block1067_checked : blockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) rawFrame01Block1067=true := adjacent_block_sound 1 (by decide) rawFrame01Block1067 rawFrame01Block1067_adjacent_checked
theorem rawFrame01Block1067_size_checked : (rawFrame01Block1067.size==256)=true := by decide +kernel
theorem rawFrame01Block1067_boundary_checked : decide (rawFrame01Block1066[rawFrame01Block1066.size-1]!.singletonWord < rawFrame01Block1067[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame01Block1067_checked

theorem rawFrame01Block1068_adjacent_checked : adjacentBlockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) (familyProgram 1) rawFrame01Block1068=true := by decide +kernel
theorem rawFrame01Block1068_checked : blockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) rawFrame01Block1068=true := adjacent_block_sound 1 (by decide) rawFrame01Block1068 rawFrame01Block1068_adjacent_checked
theorem rawFrame01Block1068_size_checked : (rawFrame01Block1068.size==256)=true := by decide +kernel
theorem rawFrame01Block1068_boundary_checked : decide (rawFrame01Block1067[rawFrame01Block1067.size-1]!.singletonWord < rawFrame01Block1068[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame01Block1068_checked

theorem rawFrame01Block1069_adjacent_checked : adjacentBlockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) (familyProgram 1) rawFrame01Block1069=true := by decide +kernel
theorem rawFrame01Block1069_checked : blockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) rawFrame01Block1069=true := adjacent_block_sound 1 (by decide) rawFrame01Block1069 rawFrame01Block1069_adjacent_checked
theorem rawFrame01Block1069_size_checked : (rawFrame01Block1069.size==256)=true := by decide +kernel
theorem rawFrame01Block1069_boundary_checked : decide (rawFrame01Block1068[rawFrame01Block1068.size-1]!.singletonWord < rawFrame01Block1069[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame01Block1069_checked

theorem rawFrame01Block1070_adjacent_checked : adjacentBlockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) (familyProgram 1) rawFrame01Block1070=true := by decide +kernel
theorem rawFrame01Block1070_checked : blockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) rawFrame01Block1070=true := adjacent_block_sound 1 (by decide) rawFrame01Block1070 rawFrame01Block1070_adjacent_checked
theorem rawFrame01Block1070_size_checked : (rawFrame01Block1070.size==256)=true := by decide +kernel
theorem rawFrame01Block1070_boundary_checked : decide (rawFrame01Block1069[rawFrame01Block1069.size-1]!.singletonWord < rawFrame01Block1070[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame01Block1070_checked

theorem rawFrame01Block1071_adjacent_checked : adjacentBlockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) (familyProgram 1) rawFrame01Block1071=true := by decide +kernel
theorem rawFrame01Block1071_checked : blockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) rawFrame01Block1071=true := adjacent_block_sound 1 (by decide) rawFrame01Block1071 rawFrame01Block1071_adjacent_checked
theorem rawFrame01Block1071_size_checked : (rawFrame01Block1071.size==256)=true := by decide +kernel
theorem rawFrame01Block1071_boundary_checked : decide (rawFrame01Block1070[rawFrame01Block1070.size-1]!.singletonWord < rawFrame01Block1071[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame01Block1071_checked

theorem rawFrame01Block1072_adjacent_checked : adjacentBlockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) (familyProgram 1) rawFrame01Block1072=true := by decide +kernel
theorem rawFrame01Block1072_checked : blockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) rawFrame01Block1072=true := adjacent_block_sound 1 (by decide) rawFrame01Block1072 rawFrame01Block1072_adjacent_checked
theorem rawFrame01Block1072_size_checked : (rawFrame01Block1072.size==256)=true := by decide +kernel
theorem rawFrame01Block1072_boundary_checked : decide (rawFrame01Block1071[rawFrame01Block1071.size-1]!.singletonWord < rawFrame01Block1072[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame01Block1072_checked

theorem rawFrame01Block1073_adjacent_checked : adjacentBlockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) (familyProgram 1) rawFrame01Block1073=true := by decide +kernel
theorem rawFrame01Block1073_checked : blockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) rawFrame01Block1073=true := adjacent_block_sound 1 (by decide) rawFrame01Block1073 rawFrame01Block1073_adjacent_checked
theorem rawFrame01Block1073_size_checked : (rawFrame01Block1073.size==256)=true := by decide +kernel
theorem rawFrame01Block1073_boundary_checked : decide (rawFrame01Block1072[rawFrame01Block1072.size-1]!.singletonWord < rawFrame01Block1073[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame01Block1073_checked

theorem rawFrame01Block1074_adjacent_checked : adjacentBlockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) (familyProgram 1) rawFrame01Block1074=true := by decide +kernel
theorem rawFrame01Block1074_checked : blockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) rawFrame01Block1074=true := adjacent_block_sound 1 (by decide) rawFrame01Block1074 rawFrame01Block1074_adjacent_checked
theorem rawFrame01Block1074_size_checked : (rawFrame01Block1074.size==256)=true := by decide +kernel
theorem rawFrame01Block1074_boundary_checked : decide (rawFrame01Block1073[rawFrame01Block1073.size-1]!.singletonWord < rawFrame01Block1074[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame01Block1074_checked

theorem rawFrame01Block1075_adjacent_checked : adjacentBlockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) (familyProgram 1) rawFrame01Block1075=true := by decide +kernel
theorem rawFrame01Block1075_checked : blockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) rawFrame01Block1075=true := adjacent_block_sound 1 (by decide) rawFrame01Block1075 rawFrame01Block1075_adjacent_checked
theorem rawFrame01Block1075_size_checked : (rawFrame01Block1075.size==256)=true := by decide +kernel
theorem rawFrame01Block1075_boundary_checked : decide (rawFrame01Block1074[rawFrame01Block1074.size-1]!.singletonWord < rawFrame01Block1075[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame01Block1075_checked

theorem rawFrame01Block1076_adjacent_checked : adjacentBlockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) (familyProgram 1) rawFrame01Block1076=true := by decide +kernel
theorem rawFrame01Block1076_checked : blockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) rawFrame01Block1076=true := adjacent_block_sound 1 (by decide) rawFrame01Block1076 rawFrame01Block1076_adjacent_checked
theorem rawFrame01Block1076_size_checked : (rawFrame01Block1076.size==256)=true := by decide +kernel
theorem rawFrame01Block1076_boundary_checked : decide (rawFrame01Block1075[rawFrame01Block1075.size-1]!.singletonWord < rawFrame01Block1076[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame01Block1076_checked

theorem rawFrame01Block1077_adjacent_checked : adjacentBlockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) (familyProgram 1) rawFrame01Block1077=true := by decide +kernel
theorem rawFrame01Block1077_checked : blockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) rawFrame01Block1077=true := adjacent_block_sound 1 (by decide) rawFrame01Block1077 rawFrame01Block1077_adjacent_checked
theorem rawFrame01Block1077_size_checked : (rawFrame01Block1077.size==256)=true := by decide +kernel
theorem rawFrame01Block1077_boundary_checked : decide (rawFrame01Block1076[rawFrame01Block1076.size-1]!.singletonWord < rawFrame01Block1077[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame01Block1077_checked

theorem rawFrame01Block1078_adjacent_checked : adjacentBlockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) (familyProgram 1) rawFrame01Block1078=true := by decide +kernel
theorem rawFrame01Block1078_checked : blockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) rawFrame01Block1078=true := adjacent_block_sound 1 (by decide) rawFrame01Block1078 rawFrame01Block1078_adjacent_checked
theorem rawFrame01Block1078_size_checked : (rawFrame01Block1078.size==256)=true := by decide +kernel
theorem rawFrame01Block1078_boundary_checked : decide (rawFrame01Block1077[rawFrame01Block1077.size-1]!.singletonWord < rawFrame01Block1078[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame01Block1078_checked

theorem rawFrame01Block1079_adjacent_checked : adjacentBlockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) (familyProgram 1) rawFrame01Block1079=true := by decide +kernel
theorem rawFrame01Block1079_checked : blockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) rawFrame01Block1079=true := adjacent_block_sound 1 (by decide) rawFrame01Block1079 rawFrame01Block1079_adjacent_checked
theorem rawFrame01Block1079_size_checked : (rawFrame01Block1079.size==256)=true := by decide +kernel
theorem rawFrame01Block1079_boundary_checked : decide (rawFrame01Block1078[rawFrame01Block1078.size-1]!.singletonWord < rawFrame01Block1079[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame01Block1079_checked

theorem rawFrame01Block1080_adjacent_checked : adjacentBlockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) (familyProgram 1) rawFrame01Block1080=true := by decide +kernel
theorem rawFrame01Block1080_checked : blockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) rawFrame01Block1080=true := adjacent_block_sound 1 (by decide) rawFrame01Block1080 rawFrame01Block1080_adjacent_checked
theorem rawFrame01Block1080_size_checked : (rawFrame01Block1080.size==256)=true := by decide +kernel
theorem rawFrame01Block1080_boundary_checked : decide (rawFrame01Block1079[rawFrame01Block1079.size-1]!.singletonWord < rawFrame01Block1080[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame01Block1080_checked

theorem rawFrame01Block1081_adjacent_checked : adjacentBlockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) (familyProgram 1) rawFrame01Block1081=true := by decide +kernel
theorem rawFrame01Block1081_checked : blockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) rawFrame01Block1081=true := adjacent_block_sound 1 (by decide) rawFrame01Block1081 rawFrame01Block1081_adjacent_checked
theorem rawFrame01Block1081_size_checked : (rawFrame01Block1081.size==256)=true := by decide +kernel
theorem rawFrame01Block1081_boundary_checked : decide (rawFrame01Block1080[rawFrame01Block1080.size-1]!.singletonWord < rawFrame01Block1081[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame01Block1081_checked

theorem rawFrame01Block1082_adjacent_checked : adjacentBlockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) (familyProgram 1) rawFrame01Block1082=true := by decide +kernel
theorem rawFrame01Block1082_checked : blockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) rawFrame01Block1082=true := adjacent_block_sound 1 (by decide) rawFrame01Block1082 rawFrame01Block1082_adjacent_checked
theorem rawFrame01Block1082_size_checked : (rawFrame01Block1082.size==256)=true := by decide +kernel
theorem rawFrame01Block1082_boundary_checked : decide (rawFrame01Block1081[rawFrame01Block1081.size-1]!.singletonWord < rawFrame01Block1082[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame01Block1082_checked

theorem rawFrame01Block1083_adjacent_checked : adjacentBlockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) (familyProgram 1) rawFrame01Block1083=true := by decide +kernel
theorem rawFrame01Block1083_checked : blockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) rawFrame01Block1083=true := adjacent_block_sound 1 (by decide) rawFrame01Block1083 rawFrame01Block1083_adjacent_checked
theorem rawFrame01Block1083_size_checked : (rawFrame01Block1083.size==256)=true := by decide +kernel
theorem rawFrame01Block1083_boundary_checked : decide (rawFrame01Block1082[rawFrame01Block1082.size-1]!.singletonWord < rawFrame01Block1083[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame01Block1083_checked

theorem rawFrame01Block1084_adjacent_checked : adjacentBlockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) (familyProgram 1) rawFrame01Block1084=true := by decide +kernel
theorem rawFrame01Block1084_checked : blockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) rawFrame01Block1084=true := adjacent_block_sound 1 (by decide) rawFrame01Block1084 rawFrame01Block1084_adjacent_checked
theorem rawFrame01Block1084_size_checked : (rawFrame01Block1084.size==256)=true := by decide +kernel
theorem rawFrame01Block1084_boundary_checked : decide (rawFrame01Block1083[rawFrame01Block1083.size-1]!.singletonWord < rawFrame01Block1084[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame01Block1084_checked

theorem rawFrame01Block1085_adjacent_checked : adjacentBlockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) (familyProgram 1) rawFrame01Block1085=true := by decide +kernel
theorem rawFrame01Block1085_checked : blockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) rawFrame01Block1085=true := adjacent_block_sound 1 (by decide) rawFrame01Block1085 rawFrame01Block1085_adjacent_checked
theorem rawFrame01Block1085_size_checked : (rawFrame01Block1085.size==256)=true := by decide +kernel
theorem rawFrame01Block1085_boundary_checked : decide (rawFrame01Block1084[rawFrame01Block1084.size-1]!.singletonWord < rawFrame01Block1085[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame01Block1085_checked

theorem rawFrame01Block1086_adjacent_checked : adjacentBlockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) (familyProgram 1) rawFrame01Block1086=true := by decide +kernel
theorem rawFrame01Block1086_checked : blockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) rawFrame01Block1086=true := adjacent_block_sound 1 (by decide) rawFrame01Block1086 rawFrame01Block1086_adjacent_checked
theorem rawFrame01Block1086_size_checked : (rawFrame01Block1086.size==256)=true := by decide +kernel
theorem rawFrame01Block1086_boundary_checked : decide (rawFrame01Block1085[rawFrame01Block1085.size-1]!.singletonWord < rawFrame01Block1086[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame01Block1086_checked

theorem rawFrame01Block1087_adjacent_checked : adjacentBlockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) (familyProgram 1) rawFrame01Block1087=true := by decide +kernel
theorem rawFrame01Block1087_checked : blockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) rawFrame01Block1087=true := adjacent_block_sound 1 (by decide) rawFrame01Block1087 rawFrame01Block1087_adjacent_checked
theorem rawFrame01Block1087_size_checked : (rawFrame01Block1087.size==256)=true := by decide +kernel
theorem rawFrame01Block1087_boundary_checked : decide (rawFrame01Block1086[rawFrame01Block1086.size-1]!.singletonWord < rawFrame01Block1087[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame01Block1087_checked

end TanukiP62.RawSyndromeCover.CertificateData
