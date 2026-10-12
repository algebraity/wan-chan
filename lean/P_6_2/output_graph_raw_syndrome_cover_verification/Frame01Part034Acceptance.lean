import P_6_2.output_graph_raw_syndrome_cover_verification.Frame01Part034
import P_6_2.output_graph_raw_syndrome_cover_verification.Frames
import P_6_2.output_graph_raw_syndrome_cover_verification.NormalizedTargets
import P_6_2.output_graph_raw_syndrome_cover_verification.Checks
import P_6_2.output_graph_raw_syndrome_cover_verification.AdjacentListEvaluation
import P_6_2.output_graph_raw_syndrome_cover_verification.Frame01Part033
namespace TanukiP62.RawSyndromeCover.CertificateData
open CoordinateSwapEvaluation
set_option maxHeartbeats 0
set_option maxRecDepth 100000

theorem rawFrame01Block1088_adjacent_checked : adjacentBlockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) (familyProgram 1) rawFrame01Block1088=true := by decide +kernel
theorem rawFrame01Block1088_checked : blockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) rawFrame01Block1088=true := adjacent_block_sound 1 (by decide) rawFrame01Block1088 rawFrame01Block1088_adjacent_checked
theorem rawFrame01Block1088_size_checked : (rawFrame01Block1088.size==256)=true := by decide +kernel
theorem rawFrame01Block1088_boundary_checked : decide (rawFrame01Block1087[rawFrame01Block1087.size-1]!.singletonWord < rawFrame01Block1088[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame01Block1088_checked

theorem rawFrame01Block1089_adjacent_checked : adjacentBlockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) (familyProgram 1) rawFrame01Block1089=true := by decide +kernel
theorem rawFrame01Block1089_checked : blockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) rawFrame01Block1089=true := adjacent_block_sound 1 (by decide) rawFrame01Block1089 rawFrame01Block1089_adjacent_checked
theorem rawFrame01Block1089_size_checked : (rawFrame01Block1089.size==256)=true := by decide +kernel
theorem rawFrame01Block1089_boundary_checked : decide (rawFrame01Block1088[rawFrame01Block1088.size-1]!.singletonWord < rawFrame01Block1089[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame01Block1089_checked

theorem rawFrame01Block1090_adjacent_checked : adjacentBlockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) (familyProgram 1) rawFrame01Block1090=true := by decide +kernel
theorem rawFrame01Block1090_checked : blockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) rawFrame01Block1090=true := adjacent_block_sound 1 (by decide) rawFrame01Block1090 rawFrame01Block1090_adjacent_checked
theorem rawFrame01Block1090_size_checked : (rawFrame01Block1090.size==256)=true := by decide +kernel
theorem rawFrame01Block1090_boundary_checked : decide (rawFrame01Block1089[rawFrame01Block1089.size-1]!.singletonWord < rawFrame01Block1090[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame01Block1090_checked

theorem rawFrame01Block1091_adjacent_checked : adjacentBlockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) (familyProgram 1) rawFrame01Block1091=true := by decide +kernel
theorem rawFrame01Block1091_checked : blockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) rawFrame01Block1091=true := adjacent_block_sound 1 (by decide) rawFrame01Block1091 rawFrame01Block1091_adjacent_checked
theorem rawFrame01Block1091_size_checked : (rawFrame01Block1091.size==256)=true := by decide +kernel
theorem rawFrame01Block1091_boundary_checked : decide (rawFrame01Block1090[rawFrame01Block1090.size-1]!.singletonWord < rawFrame01Block1091[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame01Block1091_checked

theorem rawFrame01Block1092_adjacent_checked : adjacentBlockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) (familyProgram 1) rawFrame01Block1092=true := by decide +kernel
theorem rawFrame01Block1092_checked : blockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) rawFrame01Block1092=true := adjacent_block_sound 1 (by decide) rawFrame01Block1092 rawFrame01Block1092_adjacent_checked
theorem rawFrame01Block1092_size_checked : (rawFrame01Block1092.size==256)=true := by decide +kernel
theorem rawFrame01Block1092_boundary_checked : decide (rawFrame01Block1091[rawFrame01Block1091.size-1]!.singletonWord < rawFrame01Block1092[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame01Block1092_checked

theorem rawFrame01Block1093_adjacent_checked : adjacentBlockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) (familyProgram 1) rawFrame01Block1093=true := by decide +kernel
theorem rawFrame01Block1093_checked : blockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) rawFrame01Block1093=true := adjacent_block_sound 1 (by decide) rawFrame01Block1093 rawFrame01Block1093_adjacent_checked
theorem rawFrame01Block1093_size_checked : (rawFrame01Block1093.size==256)=true := by decide +kernel
theorem rawFrame01Block1093_boundary_checked : decide (rawFrame01Block1092[rawFrame01Block1092.size-1]!.singletonWord < rawFrame01Block1093[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame01Block1093_checked

theorem rawFrame01Block1094_adjacent_checked : adjacentBlockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) (familyProgram 1) rawFrame01Block1094=true := by decide +kernel
theorem rawFrame01Block1094_checked : blockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) rawFrame01Block1094=true := adjacent_block_sound 1 (by decide) rawFrame01Block1094 rawFrame01Block1094_adjacent_checked
theorem rawFrame01Block1094_size_checked : (rawFrame01Block1094.size==256)=true := by decide +kernel
theorem rawFrame01Block1094_boundary_checked : decide (rawFrame01Block1093[rawFrame01Block1093.size-1]!.singletonWord < rawFrame01Block1094[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame01Block1094_checked

theorem rawFrame01Block1095_adjacent_checked : adjacentBlockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) (familyProgram 1) rawFrame01Block1095=true := by decide +kernel
theorem rawFrame01Block1095_checked : blockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) rawFrame01Block1095=true := adjacent_block_sound 1 (by decide) rawFrame01Block1095 rawFrame01Block1095_adjacent_checked
theorem rawFrame01Block1095_size_checked : (rawFrame01Block1095.size==256)=true := by decide +kernel
theorem rawFrame01Block1095_boundary_checked : decide (rawFrame01Block1094[rawFrame01Block1094.size-1]!.singletonWord < rawFrame01Block1095[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame01Block1095_checked

theorem rawFrame01Block1096_adjacent_checked : adjacentBlockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) (familyProgram 1) rawFrame01Block1096=true := by decide +kernel
theorem rawFrame01Block1096_checked : blockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) rawFrame01Block1096=true := adjacent_block_sound 1 (by decide) rawFrame01Block1096 rawFrame01Block1096_adjacent_checked
theorem rawFrame01Block1096_size_checked : (rawFrame01Block1096.size==256)=true := by decide +kernel
theorem rawFrame01Block1096_boundary_checked : decide (rawFrame01Block1095[rawFrame01Block1095.size-1]!.singletonWord < rawFrame01Block1096[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame01Block1096_checked

theorem rawFrame01Block1097_adjacent_checked : adjacentBlockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) (familyProgram 1) rawFrame01Block1097=true := by decide +kernel
theorem rawFrame01Block1097_checked : blockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) rawFrame01Block1097=true := adjacent_block_sound 1 (by decide) rawFrame01Block1097 rawFrame01Block1097_adjacent_checked
theorem rawFrame01Block1097_size_checked : (rawFrame01Block1097.size==256)=true := by decide +kernel
theorem rawFrame01Block1097_boundary_checked : decide (rawFrame01Block1096[rawFrame01Block1096.size-1]!.singletonWord < rawFrame01Block1097[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame01Block1097_checked

theorem rawFrame01Block1098_adjacent_checked : adjacentBlockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) (familyProgram 1) rawFrame01Block1098=true := by decide +kernel
theorem rawFrame01Block1098_checked : blockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) rawFrame01Block1098=true := adjacent_block_sound 1 (by decide) rawFrame01Block1098 rawFrame01Block1098_adjacent_checked
theorem rawFrame01Block1098_size_checked : (rawFrame01Block1098.size==256)=true := by decide +kernel
theorem rawFrame01Block1098_boundary_checked : decide (rawFrame01Block1097[rawFrame01Block1097.size-1]!.singletonWord < rawFrame01Block1098[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame01Block1098_checked

theorem rawFrame01Block1099_adjacent_checked : adjacentBlockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) (familyProgram 1) rawFrame01Block1099=true := by decide +kernel
theorem rawFrame01Block1099_checked : blockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) rawFrame01Block1099=true := adjacent_block_sound 1 (by decide) rawFrame01Block1099 rawFrame01Block1099_adjacent_checked
theorem rawFrame01Block1099_size_checked : (rawFrame01Block1099.size==256)=true := by decide +kernel
theorem rawFrame01Block1099_boundary_checked : decide (rawFrame01Block1098[rawFrame01Block1098.size-1]!.singletonWord < rawFrame01Block1099[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame01Block1099_checked

theorem rawFrame01Block1100_adjacent_checked : adjacentBlockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) (familyProgram 1) rawFrame01Block1100=true := by decide +kernel
theorem rawFrame01Block1100_checked : blockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) rawFrame01Block1100=true := adjacent_block_sound 1 (by decide) rawFrame01Block1100 rawFrame01Block1100_adjacent_checked
theorem rawFrame01Block1100_size_checked : (rawFrame01Block1100.size==256)=true := by decide +kernel
theorem rawFrame01Block1100_boundary_checked : decide (rawFrame01Block1099[rawFrame01Block1099.size-1]!.singletonWord < rawFrame01Block1100[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame01Block1100_checked

theorem rawFrame01Block1101_adjacent_checked : adjacentBlockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) (familyProgram 1) rawFrame01Block1101=true := by decide +kernel
theorem rawFrame01Block1101_checked : blockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) rawFrame01Block1101=true := adjacent_block_sound 1 (by decide) rawFrame01Block1101 rawFrame01Block1101_adjacent_checked
theorem rawFrame01Block1101_size_checked : (rawFrame01Block1101.size==256)=true := by decide +kernel
theorem rawFrame01Block1101_boundary_checked : decide (rawFrame01Block1100[rawFrame01Block1100.size-1]!.singletonWord < rawFrame01Block1101[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame01Block1101_checked

theorem rawFrame01Block1102_adjacent_checked : adjacentBlockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) (familyProgram 1) rawFrame01Block1102=true := by decide +kernel
theorem rawFrame01Block1102_checked : blockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) rawFrame01Block1102=true := adjacent_block_sound 1 (by decide) rawFrame01Block1102 rawFrame01Block1102_adjacent_checked
theorem rawFrame01Block1102_size_checked : (rawFrame01Block1102.size==256)=true := by decide +kernel
theorem rawFrame01Block1102_boundary_checked : decide (rawFrame01Block1101[rawFrame01Block1101.size-1]!.singletonWord < rawFrame01Block1102[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame01Block1102_checked

theorem rawFrame01Block1103_adjacent_checked : adjacentBlockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) (familyProgram 1) rawFrame01Block1103=true := by decide +kernel
theorem rawFrame01Block1103_checked : blockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) rawFrame01Block1103=true := adjacent_block_sound 1 (by decide) rawFrame01Block1103 rawFrame01Block1103_adjacent_checked
theorem rawFrame01Block1103_size_checked : (rawFrame01Block1103.size==256)=true := by decide +kernel
theorem rawFrame01Block1103_boundary_checked : decide (rawFrame01Block1102[rawFrame01Block1102.size-1]!.singletonWord < rawFrame01Block1103[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame01Block1103_checked

theorem rawFrame01Block1104_adjacent_checked : adjacentBlockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) (familyProgram 1) rawFrame01Block1104=true := by decide +kernel
theorem rawFrame01Block1104_checked : blockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) rawFrame01Block1104=true := adjacent_block_sound 1 (by decide) rawFrame01Block1104 rawFrame01Block1104_adjacent_checked
theorem rawFrame01Block1104_size_checked : (rawFrame01Block1104.size==256)=true := by decide +kernel
theorem rawFrame01Block1104_boundary_checked : decide (rawFrame01Block1103[rawFrame01Block1103.size-1]!.singletonWord < rawFrame01Block1104[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame01Block1104_checked

theorem rawFrame01Block1105_adjacent_checked : adjacentBlockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) (familyProgram 1) rawFrame01Block1105=true := by decide +kernel
theorem rawFrame01Block1105_checked : blockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) rawFrame01Block1105=true := adjacent_block_sound 1 (by decide) rawFrame01Block1105 rawFrame01Block1105_adjacent_checked
theorem rawFrame01Block1105_size_checked : (rawFrame01Block1105.size==256)=true := by decide +kernel
theorem rawFrame01Block1105_boundary_checked : decide (rawFrame01Block1104[rawFrame01Block1104.size-1]!.singletonWord < rawFrame01Block1105[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame01Block1105_checked

theorem rawFrame01Block1106_adjacent_checked : adjacentBlockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) (familyProgram 1) rawFrame01Block1106=true := by decide +kernel
theorem rawFrame01Block1106_checked : blockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) rawFrame01Block1106=true := adjacent_block_sound 1 (by decide) rawFrame01Block1106 rawFrame01Block1106_adjacent_checked
theorem rawFrame01Block1106_size_checked : (rawFrame01Block1106.size==256)=true := by decide +kernel
theorem rawFrame01Block1106_boundary_checked : decide (rawFrame01Block1105[rawFrame01Block1105.size-1]!.singletonWord < rawFrame01Block1106[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame01Block1106_checked

theorem rawFrame01Block1107_adjacent_checked : adjacentBlockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) (familyProgram 1) rawFrame01Block1107=true := by decide +kernel
theorem rawFrame01Block1107_checked : blockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) rawFrame01Block1107=true := adjacent_block_sound 1 (by decide) rawFrame01Block1107 rawFrame01Block1107_adjacent_checked
theorem rawFrame01Block1107_size_checked : (rawFrame01Block1107.size==256)=true := by decide +kernel
theorem rawFrame01Block1107_boundary_checked : decide (rawFrame01Block1106[rawFrame01Block1106.size-1]!.singletonWord < rawFrame01Block1107[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame01Block1107_checked

theorem rawFrame01Block1108_adjacent_checked : adjacentBlockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) (familyProgram 1) rawFrame01Block1108=true := by decide +kernel
theorem rawFrame01Block1108_checked : blockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) rawFrame01Block1108=true := adjacent_block_sound 1 (by decide) rawFrame01Block1108 rawFrame01Block1108_adjacent_checked
theorem rawFrame01Block1108_size_checked : (rawFrame01Block1108.size==256)=true := by decide +kernel
theorem rawFrame01Block1108_boundary_checked : decide (rawFrame01Block1107[rawFrame01Block1107.size-1]!.singletonWord < rawFrame01Block1108[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame01Block1108_checked

theorem rawFrame01Block1109_adjacent_checked : adjacentBlockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) (familyProgram 1) rawFrame01Block1109=true := by decide +kernel
theorem rawFrame01Block1109_checked : blockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) rawFrame01Block1109=true := adjacent_block_sound 1 (by decide) rawFrame01Block1109 rawFrame01Block1109_adjacent_checked
theorem rawFrame01Block1109_size_checked : (rawFrame01Block1109.size==256)=true := by decide +kernel
theorem rawFrame01Block1109_boundary_checked : decide (rawFrame01Block1108[rawFrame01Block1108.size-1]!.singletonWord < rawFrame01Block1109[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame01Block1109_checked

theorem rawFrame01Block1110_adjacent_checked : adjacentBlockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) (familyProgram 1) rawFrame01Block1110=true := by decide +kernel
theorem rawFrame01Block1110_checked : blockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) rawFrame01Block1110=true := adjacent_block_sound 1 (by decide) rawFrame01Block1110 rawFrame01Block1110_adjacent_checked
theorem rawFrame01Block1110_size_checked : (rawFrame01Block1110.size==256)=true := by decide +kernel
theorem rawFrame01Block1110_boundary_checked : decide (rawFrame01Block1109[rawFrame01Block1109.size-1]!.singletonWord < rawFrame01Block1110[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame01Block1110_checked

theorem rawFrame01Block1111_adjacent_checked : adjacentBlockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) (familyProgram 1) rawFrame01Block1111=true := by decide +kernel
theorem rawFrame01Block1111_checked : blockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) rawFrame01Block1111=true := adjacent_block_sound 1 (by decide) rawFrame01Block1111 rawFrame01Block1111_adjacent_checked
theorem rawFrame01Block1111_size_checked : (rawFrame01Block1111.size==256)=true := by decide +kernel
theorem rawFrame01Block1111_boundary_checked : decide (rawFrame01Block1110[rawFrame01Block1110.size-1]!.singletonWord < rawFrame01Block1111[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame01Block1111_checked

theorem rawFrame01Block1112_adjacent_checked : adjacentBlockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) (familyProgram 1) rawFrame01Block1112=true := by decide +kernel
theorem rawFrame01Block1112_checked : blockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) rawFrame01Block1112=true := adjacent_block_sound 1 (by decide) rawFrame01Block1112 rawFrame01Block1112_adjacent_checked
theorem rawFrame01Block1112_size_checked : (rawFrame01Block1112.size==256)=true := by decide +kernel
theorem rawFrame01Block1112_boundary_checked : decide (rawFrame01Block1111[rawFrame01Block1111.size-1]!.singletonWord < rawFrame01Block1112[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame01Block1112_checked

theorem rawFrame01Block1113_adjacent_checked : adjacentBlockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) (familyProgram 1) rawFrame01Block1113=true := by decide +kernel
theorem rawFrame01Block1113_checked : blockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) rawFrame01Block1113=true := adjacent_block_sound 1 (by decide) rawFrame01Block1113 rawFrame01Block1113_adjacent_checked
theorem rawFrame01Block1113_size_checked : (rawFrame01Block1113.size==256)=true := by decide +kernel
theorem rawFrame01Block1113_boundary_checked : decide (rawFrame01Block1112[rawFrame01Block1112.size-1]!.singletonWord < rawFrame01Block1113[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame01Block1113_checked

theorem rawFrame01Block1114_adjacent_checked : adjacentBlockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) (familyProgram 1) rawFrame01Block1114=true := by decide +kernel
theorem rawFrame01Block1114_checked : blockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) rawFrame01Block1114=true := adjacent_block_sound 1 (by decide) rawFrame01Block1114 rawFrame01Block1114_adjacent_checked
theorem rawFrame01Block1114_size_checked : (rawFrame01Block1114.size==256)=true := by decide +kernel
theorem rawFrame01Block1114_boundary_checked : decide (rawFrame01Block1113[rawFrame01Block1113.size-1]!.singletonWord < rawFrame01Block1114[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame01Block1114_checked

theorem rawFrame01Block1115_adjacent_checked : adjacentBlockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) (familyProgram 1) rawFrame01Block1115=true := by decide +kernel
theorem rawFrame01Block1115_checked : blockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) rawFrame01Block1115=true := adjacent_block_sound 1 (by decide) rawFrame01Block1115 rawFrame01Block1115_adjacent_checked
theorem rawFrame01Block1115_size_checked : (rawFrame01Block1115.size==256)=true := by decide +kernel
theorem rawFrame01Block1115_boundary_checked : decide (rawFrame01Block1114[rawFrame01Block1114.size-1]!.singletonWord < rawFrame01Block1115[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame01Block1115_checked

theorem rawFrame01Block1116_adjacent_checked : adjacentBlockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) (familyProgram 1) rawFrame01Block1116=true := by decide +kernel
theorem rawFrame01Block1116_checked : blockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) rawFrame01Block1116=true := adjacent_block_sound 1 (by decide) rawFrame01Block1116 rawFrame01Block1116_adjacent_checked
theorem rawFrame01Block1116_size_checked : (rawFrame01Block1116.size==256)=true := by decide +kernel
theorem rawFrame01Block1116_boundary_checked : decide (rawFrame01Block1115[rawFrame01Block1115.size-1]!.singletonWord < rawFrame01Block1116[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame01Block1116_checked

theorem rawFrame01Block1117_adjacent_checked : adjacentBlockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) (familyProgram 1) rawFrame01Block1117=true := by decide +kernel
theorem rawFrame01Block1117_checked : blockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) rawFrame01Block1117=true := adjacent_block_sound 1 (by decide) rawFrame01Block1117 rawFrame01Block1117_adjacent_checked
theorem rawFrame01Block1117_size_checked : (rawFrame01Block1117.size==256)=true := by decide +kernel
theorem rawFrame01Block1117_boundary_checked : decide (rawFrame01Block1116[rawFrame01Block1116.size-1]!.singletonWord < rawFrame01Block1117[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame01Block1117_checked

theorem rawFrame01Block1118_adjacent_checked : adjacentBlockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) (familyProgram 1) rawFrame01Block1118=true := by decide +kernel
theorem rawFrame01Block1118_checked : blockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) rawFrame01Block1118=true := adjacent_block_sound 1 (by decide) rawFrame01Block1118 rawFrame01Block1118_adjacent_checked
theorem rawFrame01Block1118_size_checked : (rawFrame01Block1118.size==256)=true := by decide +kernel
theorem rawFrame01Block1118_boundary_checked : decide (rawFrame01Block1117[rawFrame01Block1117.size-1]!.singletonWord < rawFrame01Block1118[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame01Block1118_checked

theorem rawFrame01Block1119_adjacent_checked : adjacentBlockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) (familyProgram 1) rawFrame01Block1119=true := by decide +kernel
theorem rawFrame01Block1119_checked : blockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) rawFrame01Block1119=true := adjacent_block_sound 1 (by decide) rawFrame01Block1119 rawFrame01Block1119_adjacent_checked
theorem rawFrame01Block1119_size_checked : (rawFrame01Block1119.size==256)=true := by decide +kernel
theorem rawFrame01Block1119_boundary_checked : decide (rawFrame01Block1118[rawFrame01Block1118.size-1]!.singletonWord < rawFrame01Block1119[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame01Block1119_checked

end TanukiP62.RawSyndromeCover.CertificateData
