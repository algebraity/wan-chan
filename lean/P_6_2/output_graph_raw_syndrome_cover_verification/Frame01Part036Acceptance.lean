import P_6_2.output_graph_raw_syndrome_cover_verification.Frame01Part036
import P_6_2.output_graph_raw_syndrome_cover_verification.Frames
import P_6_2.output_graph_raw_syndrome_cover_verification.NormalizedTargets
import P_6_2.output_graph_raw_syndrome_cover_verification.Checks
import P_6_2.output_graph_raw_syndrome_cover_verification.AdjacentListEvaluation
import P_6_2.output_graph_raw_syndrome_cover_verification.Frame01Part035
namespace TanukiP62.RawSyndromeCover.CertificateData
open CoordinateSwapEvaluation
set_option maxHeartbeats 0
set_option maxRecDepth 100000

theorem rawFrame01Block1152_adjacent_checked : adjacentBlockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) (familyProgram 1) rawFrame01Block1152=true := by decide +kernel
theorem rawFrame01Block1152_checked : blockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) rawFrame01Block1152=true := adjacent_block_sound 1 (by decide) rawFrame01Block1152 rawFrame01Block1152_adjacent_checked
theorem rawFrame01Block1152_size_checked : (rawFrame01Block1152.size==256)=true := by decide +kernel
theorem rawFrame01Block1152_boundary_checked : decide (rawFrame01Block1151[rawFrame01Block1151.size-1]!.singletonWord < rawFrame01Block1152[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame01Block1152_checked

theorem rawFrame01Block1153_adjacent_checked : adjacentBlockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) (familyProgram 1) rawFrame01Block1153=true := by decide +kernel
theorem rawFrame01Block1153_checked : blockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) rawFrame01Block1153=true := adjacent_block_sound 1 (by decide) rawFrame01Block1153 rawFrame01Block1153_adjacent_checked
theorem rawFrame01Block1153_size_checked : (rawFrame01Block1153.size==256)=true := by decide +kernel
theorem rawFrame01Block1153_boundary_checked : decide (rawFrame01Block1152[rawFrame01Block1152.size-1]!.singletonWord < rawFrame01Block1153[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame01Block1153_checked

theorem rawFrame01Block1154_adjacent_checked : adjacentBlockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) (familyProgram 1) rawFrame01Block1154=true := by decide +kernel
theorem rawFrame01Block1154_checked : blockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) rawFrame01Block1154=true := adjacent_block_sound 1 (by decide) rawFrame01Block1154 rawFrame01Block1154_adjacent_checked
theorem rawFrame01Block1154_size_checked : (rawFrame01Block1154.size==256)=true := by decide +kernel
theorem rawFrame01Block1154_boundary_checked : decide (rawFrame01Block1153[rawFrame01Block1153.size-1]!.singletonWord < rawFrame01Block1154[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame01Block1154_checked

theorem rawFrame01Block1155_adjacent_checked : adjacentBlockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) (familyProgram 1) rawFrame01Block1155=true := by decide +kernel
theorem rawFrame01Block1155_checked : blockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) rawFrame01Block1155=true := adjacent_block_sound 1 (by decide) rawFrame01Block1155 rawFrame01Block1155_adjacent_checked
theorem rawFrame01Block1155_size_checked : (rawFrame01Block1155.size==256)=true := by decide +kernel
theorem rawFrame01Block1155_boundary_checked : decide (rawFrame01Block1154[rawFrame01Block1154.size-1]!.singletonWord < rawFrame01Block1155[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame01Block1155_checked

theorem rawFrame01Block1156_adjacent_checked : adjacentBlockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) (familyProgram 1) rawFrame01Block1156=true := by decide +kernel
theorem rawFrame01Block1156_checked : blockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) rawFrame01Block1156=true := adjacent_block_sound 1 (by decide) rawFrame01Block1156 rawFrame01Block1156_adjacent_checked
theorem rawFrame01Block1156_size_checked : (rawFrame01Block1156.size==256)=true := by decide +kernel
theorem rawFrame01Block1156_boundary_checked : decide (rawFrame01Block1155[rawFrame01Block1155.size-1]!.singletonWord < rawFrame01Block1156[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame01Block1156_checked

theorem rawFrame01Block1157_adjacent_checked : adjacentBlockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) (familyProgram 1) rawFrame01Block1157=true := by decide +kernel
theorem rawFrame01Block1157_checked : blockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) rawFrame01Block1157=true := adjacent_block_sound 1 (by decide) rawFrame01Block1157 rawFrame01Block1157_adjacent_checked
theorem rawFrame01Block1157_size_checked : (rawFrame01Block1157.size==256)=true := by decide +kernel
theorem rawFrame01Block1157_boundary_checked : decide (rawFrame01Block1156[rawFrame01Block1156.size-1]!.singletonWord < rawFrame01Block1157[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame01Block1157_checked

theorem rawFrame01Block1158_adjacent_checked : adjacentBlockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) (familyProgram 1) rawFrame01Block1158=true := by decide +kernel
theorem rawFrame01Block1158_checked : blockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) rawFrame01Block1158=true := adjacent_block_sound 1 (by decide) rawFrame01Block1158 rawFrame01Block1158_adjacent_checked
theorem rawFrame01Block1158_size_checked : (rawFrame01Block1158.size==256)=true := by decide +kernel
theorem rawFrame01Block1158_boundary_checked : decide (rawFrame01Block1157[rawFrame01Block1157.size-1]!.singletonWord < rawFrame01Block1158[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame01Block1158_checked

theorem rawFrame01Block1159_adjacent_checked : adjacentBlockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) (familyProgram 1) rawFrame01Block1159=true := by decide +kernel
theorem rawFrame01Block1159_checked : blockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) rawFrame01Block1159=true := adjacent_block_sound 1 (by decide) rawFrame01Block1159 rawFrame01Block1159_adjacent_checked
theorem rawFrame01Block1159_size_checked : (rawFrame01Block1159.size==256)=true := by decide +kernel
theorem rawFrame01Block1159_boundary_checked : decide (rawFrame01Block1158[rawFrame01Block1158.size-1]!.singletonWord < rawFrame01Block1159[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame01Block1159_checked

theorem rawFrame01Block1160_adjacent_checked : adjacentBlockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) (familyProgram 1) rawFrame01Block1160=true := by decide +kernel
theorem rawFrame01Block1160_checked : blockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) rawFrame01Block1160=true := adjacent_block_sound 1 (by decide) rawFrame01Block1160 rawFrame01Block1160_adjacent_checked
theorem rawFrame01Block1160_size_checked : (rawFrame01Block1160.size==256)=true := by decide +kernel
theorem rawFrame01Block1160_boundary_checked : decide (rawFrame01Block1159[rawFrame01Block1159.size-1]!.singletonWord < rawFrame01Block1160[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame01Block1160_checked

theorem rawFrame01Block1161_adjacent_checked : adjacentBlockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) (familyProgram 1) rawFrame01Block1161=true := by decide +kernel
theorem rawFrame01Block1161_checked : blockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) rawFrame01Block1161=true := adjacent_block_sound 1 (by decide) rawFrame01Block1161 rawFrame01Block1161_adjacent_checked
theorem rawFrame01Block1161_size_checked : (rawFrame01Block1161.size==256)=true := by decide +kernel
theorem rawFrame01Block1161_boundary_checked : decide (rawFrame01Block1160[rawFrame01Block1160.size-1]!.singletonWord < rawFrame01Block1161[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame01Block1161_checked

theorem rawFrame01Block1162_adjacent_checked : adjacentBlockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) (familyProgram 1) rawFrame01Block1162=true := by decide +kernel
theorem rawFrame01Block1162_checked : blockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) rawFrame01Block1162=true := adjacent_block_sound 1 (by decide) rawFrame01Block1162 rawFrame01Block1162_adjacent_checked
theorem rawFrame01Block1162_size_checked : (rawFrame01Block1162.size==256)=true := by decide +kernel
theorem rawFrame01Block1162_boundary_checked : decide (rawFrame01Block1161[rawFrame01Block1161.size-1]!.singletonWord < rawFrame01Block1162[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame01Block1162_checked

theorem rawFrame01Block1163_adjacent_checked : adjacentBlockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) (familyProgram 1) rawFrame01Block1163=true := by decide +kernel
theorem rawFrame01Block1163_checked : blockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) rawFrame01Block1163=true := adjacent_block_sound 1 (by decide) rawFrame01Block1163 rawFrame01Block1163_adjacent_checked
theorem rawFrame01Block1163_size_checked : (rawFrame01Block1163.size==256)=true := by decide +kernel
theorem rawFrame01Block1163_boundary_checked : decide (rawFrame01Block1162[rawFrame01Block1162.size-1]!.singletonWord < rawFrame01Block1163[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame01Block1163_checked

theorem rawFrame01Block1164_adjacent_checked : adjacentBlockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) (familyProgram 1) rawFrame01Block1164=true := by decide +kernel
theorem rawFrame01Block1164_checked : blockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) rawFrame01Block1164=true := adjacent_block_sound 1 (by decide) rawFrame01Block1164 rawFrame01Block1164_adjacent_checked
theorem rawFrame01Block1164_size_checked : (rawFrame01Block1164.size==256)=true := by decide +kernel
theorem rawFrame01Block1164_boundary_checked : decide (rawFrame01Block1163[rawFrame01Block1163.size-1]!.singletonWord < rawFrame01Block1164[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame01Block1164_checked

theorem rawFrame01Block1165_adjacent_checked : adjacentBlockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) (familyProgram 1) rawFrame01Block1165=true := by decide +kernel
theorem rawFrame01Block1165_checked : blockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) rawFrame01Block1165=true := adjacent_block_sound 1 (by decide) rawFrame01Block1165 rawFrame01Block1165_adjacent_checked
theorem rawFrame01Block1165_size_checked : (rawFrame01Block1165.size==256)=true := by decide +kernel
theorem rawFrame01Block1165_boundary_checked : decide (rawFrame01Block1164[rawFrame01Block1164.size-1]!.singletonWord < rawFrame01Block1165[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame01Block1165_checked

theorem rawFrame01Block1166_adjacent_checked : adjacentBlockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) (familyProgram 1) rawFrame01Block1166=true := by decide +kernel
theorem rawFrame01Block1166_checked : blockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) rawFrame01Block1166=true := adjacent_block_sound 1 (by decide) rawFrame01Block1166 rawFrame01Block1166_adjacent_checked
theorem rawFrame01Block1166_size_checked : (rawFrame01Block1166.size==256)=true := by decide +kernel
theorem rawFrame01Block1166_boundary_checked : decide (rawFrame01Block1165[rawFrame01Block1165.size-1]!.singletonWord < rawFrame01Block1166[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame01Block1166_checked

theorem rawFrame01Block1167_adjacent_checked : adjacentBlockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) (familyProgram 1) rawFrame01Block1167=true := by decide +kernel
theorem rawFrame01Block1167_checked : blockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) rawFrame01Block1167=true := adjacent_block_sound 1 (by decide) rawFrame01Block1167 rawFrame01Block1167_adjacent_checked
theorem rawFrame01Block1167_size_checked : (rawFrame01Block1167.size==256)=true := by decide +kernel
theorem rawFrame01Block1167_boundary_checked : decide (rawFrame01Block1166[rawFrame01Block1166.size-1]!.singletonWord < rawFrame01Block1167[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame01Block1167_checked

theorem rawFrame01Block1168_adjacent_checked : adjacentBlockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) (familyProgram 1) rawFrame01Block1168=true := by decide +kernel
theorem rawFrame01Block1168_checked : blockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) rawFrame01Block1168=true := adjacent_block_sound 1 (by decide) rawFrame01Block1168 rawFrame01Block1168_adjacent_checked
theorem rawFrame01Block1168_size_checked : (rawFrame01Block1168.size==256)=true := by decide +kernel
theorem rawFrame01Block1168_boundary_checked : decide (rawFrame01Block1167[rawFrame01Block1167.size-1]!.singletonWord < rawFrame01Block1168[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame01Block1168_checked

theorem rawFrame01Block1169_adjacent_checked : adjacentBlockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) (familyProgram 1) rawFrame01Block1169=true := by decide +kernel
theorem rawFrame01Block1169_checked : blockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) rawFrame01Block1169=true := adjacent_block_sound 1 (by decide) rawFrame01Block1169 rawFrame01Block1169_adjacent_checked
theorem rawFrame01Block1169_size_checked : (rawFrame01Block1169.size==256)=true := by decide +kernel
theorem rawFrame01Block1169_boundary_checked : decide (rawFrame01Block1168[rawFrame01Block1168.size-1]!.singletonWord < rawFrame01Block1169[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame01Block1169_checked

theorem rawFrame01Block1170_adjacent_checked : adjacentBlockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) (familyProgram 1) rawFrame01Block1170=true := by decide +kernel
theorem rawFrame01Block1170_checked : blockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) rawFrame01Block1170=true := adjacent_block_sound 1 (by decide) rawFrame01Block1170 rawFrame01Block1170_adjacent_checked
theorem rawFrame01Block1170_size_checked : (rawFrame01Block1170.size==256)=true := by decide +kernel
theorem rawFrame01Block1170_boundary_checked : decide (rawFrame01Block1169[rawFrame01Block1169.size-1]!.singletonWord < rawFrame01Block1170[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame01Block1170_checked

theorem rawFrame01Block1171_adjacent_checked : adjacentBlockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) (familyProgram 1) rawFrame01Block1171=true := by decide +kernel
theorem rawFrame01Block1171_checked : blockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) rawFrame01Block1171=true := adjacent_block_sound 1 (by decide) rawFrame01Block1171 rawFrame01Block1171_adjacent_checked
theorem rawFrame01Block1171_size_checked : (rawFrame01Block1171.size==256)=true := by decide +kernel
theorem rawFrame01Block1171_boundary_checked : decide (rawFrame01Block1170[rawFrame01Block1170.size-1]!.singletonWord < rawFrame01Block1171[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame01Block1171_checked

theorem rawFrame01Block1172_adjacent_checked : adjacentBlockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) (familyProgram 1) rawFrame01Block1172=true := by decide +kernel
theorem rawFrame01Block1172_checked : blockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) rawFrame01Block1172=true := adjacent_block_sound 1 (by decide) rawFrame01Block1172 rawFrame01Block1172_adjacent_checked
theorem rawFrame01Block1172_size_checked : (rawFrame01Block1172.size==256)=true := by decide +kernel
theorem rawFrame01Block1172_boundary_checked : decide (rawFrame01Block1171[rawFrame01Block1171.size-1]!.singletonWord < rawFrame01Block1172[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame01Block1172_checked

theorem rawFrame01Block1173_adjacent_checked : adjacentBlockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) (familyProgram 1) rawFrame01Block1173=true := by decide +kernel
theorem rawFrame01Block1173_checked : blockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) rawFrame01Block1173=true := adjacent_block_sound 1 (by decide) rawFrame01Block1173 rawFrame01Block1173_adjacent_checked
theorem rawFrame01Block1173_size_checked : (rawFrame01Block1173.size==256)=true := by decide +kernel
theorem rawFrame01Block1173_boundary_checked : decide (rawFrame01Block1172[rawFrame01Block1172.size-1]!.singletonWord < rawFrame01Block1173[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame01Block1173_checked

theorem rawFrame01Block1174_adjacent_checked : adjacentBlockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) (familyProgram 1) rawFrame01Block1174=true := by decide +kernel
theorem rawFrame01Block1174_checked : blockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) rawFrame01Block1174=true := adjacent_block_sound 1 (by decide) rawFrame01Block1174 rawFrame01Block1174_adjacent_checked
theorem rawFrame01Block1174_size_checked : (rawFrame01Block1174.size==256)=true := by decide +kernel
theorem rawFrame01Block1174_boundary_checked : decide (rawFrame01Block1173[rawFrame01Block1173.size-1]!.singletonWord < rawFrame01Block1174[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame01Block1174_checked

theorem rawFrame01Block1175_adjacent_checked : adjacentBlockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) (familyProgram 1) rawFrame01Block1175=true := by decide +kernel
theorem rawFrame01Block1175_checked : blockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) rawFrame01Block1175=true := adjacent_block_sound 1 (by decide) rawFrame01Block1175 rawFrame01Block1175_adjacent_checked
theorem rawFrame01Block1175_size_checked : (rawFrame01Block1175.size==256)=true := by decide +kernel
theorem rawFrame01Block1175_boundary_checked : decide (rawFrame01Block1174[rawFrame01Block1174.size-1]!.singletonWord < rawFrame01Block1175[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame01Block1175_checked

theorem rawFrame01Block1176_adjacent_checked : adjacentBlockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) (familyProgram 1) rawFrame01Block1176=true := by decide +kernel
theorem rawFrame01Block1176_checked : blockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) rawFrame01Block1176=true := adjacent_block_sound 1 (by decide) rawFrame01Block1176 rawFrame01Block1176_adjacent_checked
theorem rawFrame01Block1176_size_checked : (rawFrame01Block1176.size==256)=true := by decide +kernel
theorem rawFrame01Block1176_boundary_checked : decide (rawFrame01Block1175[rawFrame01Block1175.size-1]!.singletonWord < rawFrame01Block1176[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame01Block1176_checked

theorem rawFrame01Block1177_adjacent_checked : adjacentBlockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) (familyProgram 1) rawFrame01Block1177=true := by decide +kernel
theorem rawFrame01Block1177_checked : blockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) rawFrame01Block1177=true := adjacent_block_sound 1 (by decide) rawFrame01Block1177 rawFrame01Block1177_adjacent_checked
theorem rawFrame01Block1177_size_checked : (rawFrame01Block1177.size==256)=true := by decide +kernel
theorem rawFrame01Block1177_boundary_checked : decide (rawFrame01Block1176[rawFrame01Block1176.size-1]!.singletonWord < rawFrame01Block1177[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame01Block1177_checked

theorem rawFrame01Block1178_adjacent_checked : adjacentBlockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) (familyProgram 1) rawFrame01Block1178=true := by decide +kernel
theorem rawFrame01Block1178_checked : blockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) rawFrame01Block1178=true := adjacent_block_sound 1 (by decide) rawFrame01Block1178 rawFrame01Block1178_adjacent_checked
theorem rawFrame01Block1178_size_checked : (rawFrame01Block1178.size==256)=true := by decide +kernel
theorem rawFrame01Block1178_boundary_checked : decide (rawFrame01Block1177[rawFrame01Block1177.size-1]!.singletonWord < rawFrame01Block1178[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame01Block1178_checked

theorem rawFrame01Block1179_adjacent_checked : adjacentBlockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) (familyProgram 1) rawFrame01Block1179=true := by decide +kernel
theorem rawFrame01Block1179_checked : blockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) rawFrame01Block1179=true := adjacent_block_sound 1 (by decide) rawFrame01Block1179 rawFrame01Block1179_adjacent_checked
theorem rawFrame01Block1179_size_checked : (rawFrame01Block1179.size==256)=true := by decide +kernel
theorem rawFrame01Block1179_boundary_checked : decide (rawFrame01Block1178[rawFrame01Block1178.size-1]!.singletonWord < rawFrame01Block1179[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame01Block1179_checked

theorem rawFrame01Block1180_adjacent_checked : adjacentBlockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) (familyProgram 1) rawFrame01Block1180=true := by decide +kernel
theorem rawFrame01Block1180_checked : blockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) rawFrame01Block1180=true := adjacent_block_sound 1 (by decide) rawFrame01Block1180 rawFrame01Block1180_adjacent_checked
theorem rawFrame01Block1180_size_checked : (rawFrame01Block1180.size==256)=true := by decide +kernel
theorem rawFrame01Block1180_boundary_checked : decide (rawFrame01Block1179[rawFrame01Block1179.size-1]!.singletonWord < rawFrame01Block1180[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame01Block1180_checked

theorem rawFrame01Block1181_adjacent_checked : adjacentBlockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) (familyProgram 1) rawFrame01Block1181=true := by decide +kernel
theorem rawFrame01Block1181_checked : blockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) rawFrame01Block1181=true := adjacent_block_sound 1 (by decide) rawFrame01Block1181 rawFrame01Block1181_adjacent_checked
theorem rawFrame01Block1181_size_checked : (rawFrame01Block1181.size==256)=true := by decide +kernel
theorem rawFrame01Block1181_boundary_checked : decide (rawFrame01Block1180[rawFrame01Block1180.size-1]!.singletonWord < rawFrame01Block1181[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame01Block1181_checked

theorem rawFrame01Block1182_adjacent_checked : adjacentBlockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) (familyProgram 1) rawFrame01Block1182=true := by decide +kernel
theorem rawFrame01Block1182_checked : blockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) rawFrame01Block1182=true := adjacent_block_sound 1 (by decide) rawFrame01Block1182 rawFrame01Block1182_adjacent_checked
theorem rawFrame01Block1182_size_checked : (rawFrame01Block1182.size==256)=true := by decide +kernel
theorem rawFrame01Block1182_boundary_checked : decide (rawFrame01Block1181[rawFrame01Block1181.size-1]!.singletonWord < rawFrame01Block1182[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame01Block1182_checked

theorem rawFrame01Block1183_adjacent_checked : adjacentBlockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) (familyProgram 1) rawFrame01Block1183=true := by decide +kernel
theorem rawFrame01Block1183_checked : blockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) rawFrame01Block1183=true := adjacent_block_sound 1 (by decide) rawFrame01Block1183 rawFrame01Block1183_adjacent_checked
theorem rawFrame01Block1183_size_checked : (rawFrame01Block1183.size==256)=true := by decide +kernel
theorem rawFrame01Block1183_boundary_checked : decide (rawFrame01Block1182[rawFrame01Block1182.size-1]!.singletonWord < rawFrame01Block1183[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame01Block1183_checked

end TanukiP62.RawSyndromeCover.CertificateData
