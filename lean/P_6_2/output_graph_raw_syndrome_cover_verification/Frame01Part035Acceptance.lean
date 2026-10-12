import P_6_2.output_graph_raw_syndrome_cover_verification.Frame01Part035
import P_6_2.output_graph_raw_syndrome_cover_verification.Frames
import P_6_2.output_graph_raw_syndrome_cover_verification.NormalizedTargets
import P_6_2.output_graph_raw_syndrome_cover_verification.Checks
import P_6_2.output_graph_raw_syndrome_cover_verification.AdjacentListEvaluation
import P_6_2.output_graph_raw_syndrome_cover_verification.Frame01Part034
namespace TanukiP62.RawSyndromeCover.CertificateData
open CoordinateSwapEvaluation
set_option maxHeartbeats 0
set_option maxRecDepth 100000

theorem rawFrame01Block1120_adjacent_checked : adjacentBlockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) (familyProgram 1) rawFrame01Block1120=true := by decide +kernel
theorem rawFrame01Block1120_checked : blockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) rawFrame01Block1120=true := adjacent_block_sound 1 (by decide) rawFrame01Block1120 rawFrame01Block1120_adjacent_checked
theorem rawFrame01Block1120_size_checked : (rawFrame01Block1120.size==256)=true := by decide +kernel
theorem rawFrame01Block1120_boundary_checked : decide (rawFrame01Block1119[rawFrame01Block1119.size-1]!.singletonWord < rawFrame01Block1120[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame01Block1120_checked

theorem rawFrame01Block1121_adjacent_checked : adjacentBlockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) (familyProgram 1) rawFrame01Block1121=true := by decide +kernel
theorem rawFrame01Block1121_checked : blockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) rawFrame01Block1121=true := adjacent_block_sound 1 (by decide) rawFrame01Block1121 rawFrame01Block1121_adjacent_checked
theorem rawFrame01Block1121_size_checked : (rawFrame01Block1121.size==256)=true := by decide +kernel
theorem rawFrame01Block1121_boundary_checked : decide (rawFrame01Block1120[rawFrame01Block1120.size-1]!.singletonWord < rawFrame01Block1121[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame01Block1121_checked

theorem rawFrame01Block1122_adjacent_checked : adjacentBlockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) (familyProgram 1) rawFrame01Block1122=true := by decide +kernel
theorem rawFrame01Block1122_checked : blockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) rawFrame01Block1122=true := adjacent_block_sound 1 (by decide) rawFrame01Block1122 rawFrame01Block1122_adjacent_checked
theorem rawFrame01Block1122_size_checked : (rawFrame01Block1122.size==256)=true := by decide +kernel
theorem rawFrame01Block1122_boundary_checked : decide (rawFrame01Block1121[rawFrame01Block1121.size-1]!.singletonWord < rawFrame01Block1122[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame01Block1122_checked

theorem rawFrame01Block1123_adjacent_checked : adjacentBlockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) (familyProgram 1) rawFrame01Block1123=true := by decide +kernel
theorem rawFrame01Block1123_checked : blockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) rawFrame01Block1123=true := adjacent_block_sound 1 (by decide) rawFrame01Block1123 rawFrame01Block1123_adjacent_checked
theorem rawFrame01Block1123_size_checked : (rawFrame01Block1123.size==256)=true := by decide +kernel
theorem rawFrame01Block1123_boundary_checked : decide (rawFrame01Block1122[rawFrame01Block1122.size-1]!.singletonWord < rawFrame01Block1123[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame01Block1123_checked

theorem rawFrame01Block1124_adjacent_checked : adjacentBlockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) (familyProgram 1) rawFrame01Block1124=true := by decide +kernel
theorem rawFrame01Block1124_checked : blockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) rawFrame01Block1124=true := adjacent_block_sound 1 (by decide) rawFrame01Block1124 rawFrame01Block1124_adjacent_checked
theorem rawFrame01Block1124_size_checked : (rawFrame01Block1124.size==256)=true := by decide +kernel
theorem rawFrame01Block1124_boundary_checked : decide (rawFrame01Block1123[rawFrame01Block1123.size-1]!.singletonWord < rawFrame01Block1124[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame01Block1124_checked

theorem rawFrame01Block1125_adjacent_checked : adjacentBlockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) (familyProgram 1) rawFrame01Block1125=true := by decide +kernel
theorem rawFrame01Block1125_checked : blockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) rawFrame01Block1125=true := adjacent_block_sound 1 (by decide) rawFrame01Block1125 rawFrame01Block1125_adjacent_checked
theorem rawFrame01Block1125_size_checked : (rawFrame01Block1125.size==256)=true := by decide +kernel
theorem rawFrame01Block1125_boundary_checked : decide (rawFrame01Block1124[rawFrame01Block1124.size-1]!.singletonWord < rawFrame01Block1125[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame01Block1125_checked

theorem rawFrame01Block1126_adjacent_checked : adjacentBlockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) (familyProgram 1) rawFrame01Block1126=true := by decide +kernel
theorem rawFrame01Block1126_checked : blockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) rawFrame01Block1126=true := adjacent_block_sound 1 (by decide) rawFrame01Block1126 rawFrame01Block1126_adjacent_checked
theorem rawFrame01Block1126_size_checked : (rawFrame01Block1126.size==256)=true := by decide +kernel
theorem rawFrame01Block1126_boundary_checked : decide (rawFrame01Block1125[rawFrame01Block1125.size-1]!.singletonWord < rawFrame01Block1126[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame01Block1126_checked

theorem rawFrame01Block1127_adjacent_checked : adjacentBlockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) (familyProgram 1) rawFrame01Block1127=true := by decide +kernel
theorem rawFrame01Block1127_checked : blockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) rawFrame01Block1127=true := adjacent_block_sound 1 (by decide) rawFrame01Block1127 rawFrame01Block1127_adjacent_checked
theorem rawFrame01Block1127_size_checked : (rawFrame01Block1127.size==256)=true := by decide +kernel
theorem rawFrame01Block1127_boundary_checked : decide (rawFrame01Block1126[rawFrame01Block1126.size-1]!.singletonWord < rawFrame01Block1127[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame01Block1127_checked

theorem rawFrame01Block1128_adjacent_checked : adjacentBlockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) (familyProgram 1) rawFrame01Block1128=true := by decide +kernel
theorem rawFrame01Block1128_checked : blockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) rawFrame01Block1128=true := adjacent_block_sound 1 (by decide) rawFrame01Block1128 rawFrame01Block1128_adjacent_checked
theorem rawFrame01Block1128_size_checked : (rawFrame01Block1128.size==256)=true := by decide +kernel
theorem rawFrame01Block1128_boundary_checked : decide (rawFrame01Block1127[rawFrame01Block1127.size-1]!.singletonWord < rawFrame01Block1128[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame01Block1128_checked

theorem rawFrame01Block1129_adjacent_checked : adjacentBlockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) (familyProgram 1) rawFrame01Block1129=true := by decide +kernel
theorem rawFrame01Block1129_checked : blockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) rawFrame01Block1129=true := adjacent_block_sound 1 (by decide) rawFrame01Block1129 rawFrame01Block1129_adjacent_checked
theorem rawFrame01Block1129_size_checked : (rawFrame01Block1129.size==256)=true := by decide +kernel
theorem rawFrame01Block1129_boundary_checked : decide (rawFrame01Block1128[rawFrame01Block1128.size-1]!.singletonWord < rawFrame01Block1129[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame01Block1129_checked

theorem rawFrame01Block1130_adjacent_checked : adjacentBlockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) (familyProgram 1) rawFrame01Block1130=true := by decide +kernel
theorem rawFrame01Block1130_checked : blockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) rawFrame01Block1130=true := adjacent_block_sound 1 (by decide) rawFrame01Block1130 rawFrame01Block1130_adjacent_checked
theorem rawFrame01Block1130_size_checked : (rawFrame01Block1130.size==256)=true := by decide +kernel
theorem rawFrame01Block1130_boundary_checked : decide (rawFrame01Block1129[rawFrame01Block1129.size-1]!.singletonWord < rawFrame01Block1130[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame01Block1130_checked

theorem rawFrame01Block1131_adjacent_checked : adjacentBlockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) (familyProgram 1) rawFrame01Block1131=true := by decide +kernel
theorem rawFrame01Block1131_checked : blockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) rawFrame01Block1131=true := adjacent_block_sound 1 (by decide) rawFrame01Block1131 rawFrame01Block1131_adjacent_checked
theorem rawFrame01Block1131_size_checked : (rawFrame01Block1131.size==256)=true := by decide +kernel
theorem rawFrame01Block1131_boundary_checked : decide (rawFrame01Block1130[rawFrame01Block1130.size-1]!.singletonWord < rawFrame01Block1131[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame01Block1131_checked

theorem rawFrame01Block1132_adjacent_checked : adjacentBlockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) (familyProgram 1) rawFrame01Block1132=true := by decide +kernel
theorem rawFrame01Block1132_checked : blockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) rawFrame01Block1132=true := adjacent_block_sound 1 (by decide) rawFrame01Block1132 rawFrame01Block1132_adjacent_checked
theorem rawFrame01Block1132_size_checked : (rawFrame01Block1132.size==256)=true := by decide +kernel
theorem rawFrame01Block1132_boundary_checked : decide (rawFrame01Block1131[rawFrame01Block1131.size-1]!.singletonWord < rawFrame01Block1132[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame01Block1132_checked

theorem rawFrame01Block1133_adjacent_checked : adjacentBlockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) (familyProgram 1) rawFrame01Block1133=true := by decide +kernel
theorem rawFrame01Block1133_checked : blockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) rawFrame01Block1133=true := adjacent_block_sound 1 (by decide) rawFrame01Block1133 rawFrame01Block1133_adjacent_checked
theorem rawFrame01Block1133_size_checked : (rawFrame01Block1133.size==256)=true := by decide +kernel
theorem rawFrame01Block1133_boundary_checked : decide (rawFrame01Block1132[rawFrame01Block1132.size-1]!.singletonWord < rawFrame01Block1133[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame01Block1133_checked

theorem rawFrame01Block1134_adjacent_checked : adjacentBlockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) (familyProgram 1) rawFrame01Block1134=true := by decide +kernel
theorem rawFrame01Block1134_checked : blockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) rawFrame01Block1134=true := adjacent_block_sound 1 (by decide) rawFrame01Block1134 rawFrame01Block1134_adjacent_checked
theorem rawFrame01Block1134_size_checked : (rawFrame01Block1134.size==256)=true := by decide +kernel
theorem rawFrame01Block1134_boundary_checked : decide (rawFrame01Block1133[rawFrame01Block1133.size-1]!.singletonWord < rawFrame01Block1134[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame01Block1134_checked

theorem rawFrame01Block1135_adjacent_checked : adjacentBlockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) (familyProgram 1) rawFrame01Block1135=true := by decide +kernel
theorem rawFrame01Block1135_checked : blockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) rawFrame01Block1135=true := adjacent_block_sound 1 (by decide) rawFrame01Block1135 rawFrame01Block1135_adjacent_checked
theorem rawFrame01Block1135_size_checked : (rawFrame01Block1135.size==256)=true := by decide +kernel
theorem rawFrame01Block1135_boundary_checked : decide (rawFrame01Block1134[rawFrame01Block1134.size-1]!.singletonWord < rawFrame01Block1135[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame01Block1135_checked

theorem rawFrame01Block1136_adjacent_checked : adjacentBlockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) (familyProgram 1) rawFrame01Block1136=true := by decide +kernel
theorem rawFrame01Block1136_checked : blockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) rawFrame01Block1136=true := adjacent_block_sound 1 (by decide) rawFrame01Block1136 rawFrame01Block1136_adjacent_checked
theorem rawFrame01Block1136_size_checked : (rawFrame01Block1136.size==256)=true := by decide +kernel
theorem rawFrame01Block1136_boundary_checked : decide (rawFrame01Block1135[rawFrame01Block1135.size-1]!.singletonWord < rawFrame01Block1136[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame01Block1136_checked

theorem rawFrame01Block1137_adjacent_checked : adjacentBlockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) (familyProgram 1) rawFrame01Block1137=true := by decide +kernel
theorem rawFrame01Block1137_checked : blockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) rawFrame01Block1137=true := adjacent_block_sound 1 (by decide) rawFrame01Block1137 rawFrame01Block1137_adjacent_checked
theorem rawFrame01Block1137_size_checked : (rawFrame01Block1137.size==256)=true := by decide +kernel
theorem rawFrame01Block1137_boundary_checked : decide (rawFrame01Block1136[rawFrame01Block1136.size-1]!.singletonWord < rawFrame01Block1137[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame01Block1137_checked

theorem rawFrame01Block1138_adjacent_checked : adjacentBlockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) (familyProgram 1) rawFrame01Block1138=true := by decide +kernel
theorem rawFrame01Block1138_checked : blockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) rawFrame01Block1138=true := adjacent_block_sound 1 (by decide) rawFrame01Block1138 rawFrame01Block1138_adjacent_checked
theorem rawFrame01Block1138_size_checked : (rawFrame01Block1138.size==256)=true := by decide +kernel
theorem rawFrame01Block1138_boundary_checked : decide (rawFrame01Block1137[rawFrame01Block1137.size-1]!.singletonWord < rawFrame01Block1138[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame01Block1138_checked

theorem rawFrame01Block1139_adjacent_checked : adjacentBlockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) (familyProgram 1) rawFrame01Block1139=true := by decide +kernel
theorem rawFrame01Block1139_checked : blockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) rawFrame01Block1139=true := adjacent_block_sound 1 (by decide) rawFrame01Block1139 rawFrame01Block1139_adjacent_checked
theorem rawFrame01Block1139_size_checked : (rawFrame01Block1139.size==256)=true := by decide +kernel
theorem rawFrame01Block1139_boundary_checked : decide (rawFrame01Block1138[rawFrame01Block1138.size-1]!.singletonWord < rawFrame01Block1139[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame01Block1139_checked

theorem rawFrame01Block1140_adjacent_checked : adjacentBlockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) (familyProgram 1) rawFrame01Block1140=true := by decide +kernel
theorem rawFrame01Block1140_checked : blockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) rawFrame01Block1140=true := adjacent_block_sound 1 (by decide) rawFrame01Block1140 rawFrame01Block1140_adjacent_checked
theorem rawFrame01Block1140_size_checked : (rawFrame01Block1140.size==256)=true := by decide +kernel
theorem rawFrame01Block1140_boundary_checked : decide (rawFrame01Block1139[rawFrame01Block1139.size-1]!.singletonWord < rawFrame01Block1140[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame01Block1140_checked

theorem rawFrame01Block1141_adjacent_checked : adjacentBlockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) (familyProgram 1) rawFrame01Block1141=true := by decide +kernel
theorem rawFrame01Block1141_checked : blockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) rawFrame01Block1141=true := adjacent_block_sound 1 (by decide) rawFrame01Block1141 rawFrame01Block1141_adjacent_checked
theorem rawFrame01Block1141_size_checked : (rawFrame01Block1141.size==256)=true := by decide +kernel
theorem rawFrame01Block1141_boundary_checked : decide (rawFrame01Block1140[rawFrame01Block1140.size-1]!.singletonWord < rawFrame01Block1141[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame01Block1141_checked

theorem rawFrame01Block1142_adjacent_checked : adjacentBlockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) (familyProgram 1) rawFrame01Block1142=true := by decide +kernel
theorem rawFrame01Block1142_checked : blockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) rawFrame01Block1142=true := adjacent_block_sound 1 (by decide) rawFrame01Block1142 rawFrame01Block1142_adjacent_checked
theorem rawFrame01Block1142_size_checked : (rawFrame01Block1142.size==256)=true := by decide +kernel
theorem rawFrame01Block1142_boundary_checked : decide (rawFrame01Block1141[rawFrame01Block1141.size-1]!.singletonWord < rawFrame01Block1142[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame01Block1142_checked

theorem rawFrame01Block1143_adjacent_checked : adjacentBlockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) (familyProgram 1) rawFrame01Block1143=true := by decide +kernel
theorem rawFrame01Block1143_checked : blockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) rawFrame01Block1143=true := adjacent_block_sound 1 (by decide) rawFrame01Block1143 rawFrame01Block1143_adjacent_checked
theorem rawFrame01Block1143_size_checked : (rawFrame01Block1143.size==256)=true := by decide +kernel
theorem rawFrame01Block1143_boundary_checked : decide (rawFrame01Block1142[rawFrame01Block1142.size-1]!.singletonWord < rawFrame01Block1143[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame01Block1143_checked

theorem rawFrame01Block1144_adjacent_checked : adjacentBlockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) (familyProgram 1) rawFrame01Block1144=true := by decide +kernel
theorem rawFrame01Block1144_checked : blockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) rawFrame01Block1144=true := adjacent_block_sound 1 (by decide) rawFrame01Block1144 rawFrame01Block1144_adjacent_checked
theorem rawFrame01Block1144_size_checked : (rawFrame01Block1144.size==256)=true := by decide +kernel
theorem rawFrame01Block1144_boundary_checked : decide (rawFrame01Block1143[rawFrame01Block1143.size-1]!.singletonWord < rawFrame01Block1144[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame01Block1144_checked

theorem rawFrame01Block1145_adjacent_checked : adjacentBlockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) (familyProgram 1) rawFrame01Block1145=true := by decide +kernel
theorem rawFrame01Block1145_checked : blockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) rawFrame01Block1145=true := adjacent_block_sound 1 (by decide) rawFrame01Block1145 rawFrame01Block1145_adjacent_checked
theorem rawFrame01Block1145_size_checked : (rawFrame01Block1145.size==256)=true := by decide +kernel
theorem rawFrame01Block1145_boundary_checked : decide (rawFrame01Block1144[rawFrame01Block1144.size-1]!.singletonWord < rawFrame01Block1145[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame01Block1145_checked

theorem rawFrame01Block1146_adjacent_checked : adjacentBlockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) (familyProgram 1) rawFrame01Block1146=true := by decide +kernel
theorem rawFrame01Block1146_checked : blockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) rawFrame01Block1146=true := adjacent_block_sound 1 (by decide) rawFrame01Block1146 rawFrame01Block1146_adjacent_checked
theorem rawFrame01Block1146_size_checked : (rawFrame01Block1146.size==256)=true := by decide +kernel
theorem rawFrame01Block1146_boundary_checked : decide (rawFrame01Block1145[rawFrame01Block1145.size-1]!.singletonWord < rawFrame01Block1146[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame01Block1146_checked

theorem rawFrame01Block1147_adjacent_checked : adjacentBlockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) (familyProgram 1) rawFrame01Block1147=true := by decide +kernel
theorem rawFrame01Block1147_checked : blockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) rawFrame01Block1147=true := adjacent_block_sound 1 (by decide) rawFrame01Block1147 rawFrame01Block1147_adjacent_checked
theorem rawFrame01Block1147_size_checked : (rawFrame01Block1147.size==256)=true := by decide +kernel
theorem rawFrame01Block1147_boundary_checked : decide (rawFrame01Block1146[rawFrame01Block1146.size-1]!.singletonWord < rawFrame01Block1147[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame01Block1147_checked

theorem rawFrame01Block1148_adjacent_checked : adjacentBlockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) (familyProgram 1) rawFrame01Block1148=true := by decide +kernel
theorem rawFrame01Block1148_checked : blockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) rawFrame01Block1148=true := adjacent_block_sound 1 (by decide) rawFrame01Block1148 rawFrame01Block1148_adjacent_checked
theorem rawFrame01Block1148_size_checked : (rawFrame01Block1148.size==256)=true := by decide +kernel
theorem rawFrame01Block1148_boundary_checked : decide (rawFrame01Block1147[rawFrame01Block1147.size-1]!.singletonWord < rawFrame01Block1148[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame01Block1148_checked

theorem rawFrame01Block1149_adjacent_checked : adjacentBlockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) (familyProgram 1) rawFrame01Block1149=true := by decide +kernel
theorem rawFrame01Block1149_checked : blockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) rawFrame01Block1149=true := adjacent_block_sound 1 (by decide) rawFrame01Block1149 rawFrame01Block1149_adjacent_checked
theorem rawFrame01Block1149_size_checked : (rawFrame01Block1149.size==256)=true := by decide +kernel
theorem rawFrame01Block1149_boundary_checked : decide (rawFrame01Block1148[rawFrame01Block1148.size-1]!.singletonWord < rawFrame01Block1149[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame01Block1149_checked

theorem rawFrame01Block1150_adjacent_checked : adjacentBlockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) (familyProgram 1) rawFrame01Block1150=true := by decide +kernel
theorem rawFrame01Block1150_checked : blockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) rawFrame01Block1150=true := adjacent_block_sound 1 (by decide) rawFrame01Block1150 rawFrame01Block1150_adjacent_checked
theorem rawFrame01Block1150_size_checked : (rawFrame01Block1150.size==256)=true := by decide +kernel
theorem rawFrame01Block1150_boundary_checked : decide (rawFrame01Block1149[rawFrame01Block1149.size-1]!.singletonWord < rawFrame01Block1150[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame01Block1150_checked

theorem rawFrame01Block1151_adjacent_checked : adjacentBlockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) (familyProgram 1) rawFrame01Block1151=true := by decide +kernel
theorem rawFrame01Block1151_checked : blockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) rawFrame01Block1151=true := adjacent_block_sound 1 (by decide) rawFrame01Block1151 rawFrame01Block1151_adjacent_checked
theorem rawFrame01Block1151_size_checked : (rawFrame01Block1151.size==256)=true := by decide +kernel
theorem rawFrame01Block1151_boundary_checked : decide (rawFrame01Block1150[rawFrame01Block1150.size-1]!.singletonWord < rawFrame01Block1151[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame01Block1151_checked

end TanukiP62.RawSyndromeCover.CertificateData
