import P_6_2.output_graph_raw_syndrome_cover_verification.Frame01Part037
import P_6_2.output_graph_raw_syndrome_cover_verification.Frames
import P_6_2.output_graph_raw_syndrome_cover_verification.NormalizedTargets
import P_6_2.output_graph_raw_syndrome_cover_verification.Checks
import P_6_2.output_graph_raw_syndrome_cover_verification.AdjacentListEvaluation
import P_6_2.output_graph_raw_syndrome_cover_verification.Frame01Part036
namespace TanukiP62.RawSyndromeCover.CertificateData
open CoordinateSwapEvaluation
set_option maxHeartbeats 0
set_option maxRecDepth 100000

theorem rawFrame01Block1184_adjacent_checked : adjacentBlockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) (familyProgram 1) rawFrame01Block1184=true := by decide +kernel
theorem rawFrame01Block1184_checked : blockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) rawFrame01Block1184=true := adjacent_block_sound 1 (by decide) rawFrame01Block1184 rawFrame01Block1184_adjacent_checked
theorem rawFrame01Block1184_size_checked : (rawFrame01Block1184.size==256)=true := by decide +kernel
theorem rawFrame01Block1184_boundary_checked : decide (rawFrame01Block1183[rawFrame01Block1183.size-1]!.singletonWord < rawFrame01Block1184[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame01Block1184_checked

theorem rawFrame01Block1185_adjacent_checked : adjacentBlockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) (familyProgram 1) rawFrame01Block1185=true := by decide +kernel
theorem rawFrame01Block1185_checked : blockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) rawFrame01Block1185=true := adjacent_block_sound 1 (by decide) rawFrame01Block1185 rawFrame01Block1185_adjacent_checked
theorem rawFrame01Block1185_size_checked : (rawFrame01Block1185.size==256)=true := by decide +kernel
theorem rawFrame01Block1185_boundary_checked : decide (rawFrame01Block1184[rawFrame01Block1184.size-1]!.singletonWord < rawFrame01Block1185[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame01Block1185_checked

theorem rawFrame01Block1186_adjacent_checked : adjacentBlockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) (familyProgram 1) rawFrame01Block1186=true := by decide +kernel
theorem rawFrame01Block1186_checked : blockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) rawFrame01Block1186=true := adjacent_block_sound 1 (by decide) rawFrame01Block1186 rawFrame01Block1186_adjacent_checked
theorem rawFrame01Block1186_size_checked : (rawFrame01Block1186.size==256)=true := by decide +kernel
theorem rawFrame01Block1186_boundary_checked : decide (rawFrame01Block1185[rawFrame01Block1185.size-1]!.singletonWord < rawFrame01Block1186[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame01Block1186_checked

theorem rawFrame01Block1187_adjacent_checked : adjacentBlockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) (familyProgram 1) rawFrame01Block1187=true := by decide +kernel
theorem rawFrame01Block1187_checked : blockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) rawFrame01Block1187=true := adjacent_block_sound 1 (by decide) rawFrame01Block1187 rawFrame01Block1187_adjacent_checked
theorem rawFrame01Block1187_size_checked : (rawFrame01Block1187.size==256)=true := by decide +kernel
theorem rawFrame01Block1187_boundary_checked : decide (rawFrame01Block1186[rawFrame01Block1186.size-1]!.singletonWord < rawFrame01Block1187[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame01Block1187_checked

theorem rawFrame01Block1188_adjacent_checked : adjacentBlockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) (familyProgram 1) rawFrame01Block1188=true := by decide +kernel
theorem rawFrame01Block1188_checked : blockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) rawFrame01Block1188=true := adjacent_block_sound 1 (by decide) rawFrame01Block1188 rawFrame01Block1188_adjacent_checked
theorem rawFrame01Block1188_size_checked : (rawFrame01Block1188.size==256)=true := by decide +kernel
theorem rawFrame01Block1188_boundary_checked : decide (rawFrame01Block1187[rawFrame01Block1187.size-1]!.singletonWord < rawFrame01Block1188[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame01Block1188_checked

theorem rawFrame01Block1189_adjacent_checked : adjacentBlockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) (familyProgram 1) rawFrame01Block1189=true := by decide +kernel
theorem rawFrame01Block1189_checked : blockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) rawFrame01Block1189=true := adjacent_block_sound 1 (by decide) rawFrame01Block1189 rawFrame01Block1189_adjacent_checked
theorem rawFrame01Block1189_size_checked : (rawFrame01Block1189.size==256)=true := by decide +kernel
theorem rawFrame01Block1189_boundary_checked : decide (rawFrame01Block1188[rawFrame01Block1188.size-1]!.singletonWord < rawFrame01Block1189[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame01Block1189_checked

theorem rawFrame01Block1190_adjacent_checked : adjacentBlockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) (familyProgram 1) rawFrame01Block1190=true := by decide +kernel
theorem rawFrame01Block1190_checked : blockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) rawFrame01Block1190=true := adjacent_block_sound 1 (by decide) rawFrame01Block1190 rawFrame01Block1190_adjacent_checked
theorem rawFrame01Block1190_size_checked : (rawFrame01Block1190.size==256)=true := by decide +kernel
theorem rawFrame01Block1190_boundary_checked : decide (rawFrame01Block1189[rawFrame01Block1189.size-1]!.singletonWord < rawFrame01Block1190[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame01Block1190_checked

theorem rawFrame01Block1191_adjacent_checked : adjacentBlockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) (familyProgram 1) rawFrame01Block1191=true := by decide +kernel
theorem rawFrame01Block1191_checked : blockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) rawFrame01Block1191=true := adjacent_block_sound 1 (by decide) rawFrame01Block1191 rawFrame01Block1191_adjacent_checked
theorem rawFrame01Block1191_size_checked : (rawFrame01Block1191.size==256)=true := by decide +kernel
theorem rawFrame01Block1191_boundary_checked : decide (rawFrame01Block1190[rawFrame01Block1190.size-1]!.singletonWord < rawFrame01Block1191[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame01Block1191_checked

theorem rawFrame01Block1192_adjacent_checked : adjacentBlockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) (familyProgram 1) rawFrame01Block1192=true := by decide +kernel
theorem rawFrame01Block1192_checked : blockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) rawFrame01Block1192=true := adjacent_block_sound 1 (by decide) rawFrame01Block1192 rawFrame01Block1192_adjacent_checked
theorem rawFrame01Block1192_size_checked : (rawFrame01Block1192.size==256)=true := by decide +kernel
theorem rawFrame01Block1192_boundary_checked : decide (rawFrame01Block1191[rawFrame01Block1191.size-1]!.singletonWord < rawFrame01Block1192[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame01Block1192_checked

theorem rawFrame01Block1193_adjacent_checked : adjacentBlockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) (familyProgram 1) rawFrame01Block1193=true := by decide +kernel
theorem rawFrame01Block1193_checked : blockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) rawFrame01Block1193=true := adjacent_block_sound 1 (by decide) rawFrame01Block1193 rawFrame01Block1193_adjacent_checked
theorem rawFrame01Block1193_size_checked : (rawFrame01Block1193.size==256)=true := by decide +kernel
theorem rawFrame01Block1193_boundary_checked : decide (rawFrame01Block1192[rawFrame01Block1192.size-1]!.singletonWord < rawFrame01Block1193[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame01Block1193_checked

theorem rawFrame01Block1194_adjacent_checked : adjacentBlockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) (familyProgram 1) rawFrame01Block1194=true := by decide +kernel
theorem rawFrame01Block1194_checked : blockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) rawFrame01Block1194=true := adjacent_block_sound 1 (by decide) rawFrame01Block1194 rawFrame01Block1194_adjacent_checked
theorem rawFrame01Block1194_size_checked : (rawFrame01Block1194.size==256)=true := by decide +kernel
theorem rawFrame01Block1194_boundary_checked : decide (rawFrame01Block1193[rawFrame01Block1193.size-1]!.singletonWord < rawFrame01Block1194[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame01Block1194_checked

theorem rawFrame01Block1195_adjacent_checked : adjacentBlockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) (familyProgram 1) rawFrame01Block1195=true := by decide +kernel
theorem rawFrame01Block1195_checked : blockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) rawFrame01Block1195=true := adjacent_block_sound 1 (by decide) rawFrame01Block1195 rawFrame01Block1195_adjacent_checked
theorem rawFrame01Block1195_size_checked : (rawFrame01Block1195.size==256)=true := by decide +kernel
theorem rawFrame01Block1195_boundary_checked : decide (rawFrame01Block1194[rawFrame01Block1194.size-1]!.singletonWord < rawFrame01Block1195[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame01Block1195_checked

theorem rawFrame01Block1196_adjacent_checked : adjacentBlockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) (familyProgram 1) rawFrame01Block1196=true := by decide +kernel
theorem rawFrame01Block1196_checked : blockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) rawFrame01Block1196=true := adjacent_block_sound 1 (by decide) rawFrame01Block1196 rawFrame01Block1196_adjacent_checked
theorem rawFrame01Block1196_size_checked : (rawFrame01Block1196.size==256)=true := by decide +kernel
theorem rawFrame01Block1196_boundary_checked : decide (rawFrame01Block1195[rawFrame01Block1195.size-1]!.singletonWord < rawFrame01Block1196[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame01Block1196_checked

theorem rawFrame01Block1197_adjacent_checked : adjacentBlockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) (familyProgram 1) rawFrame01Block1197=true := by decide +kernel
theorem rawFrame01Block1197_checked : blockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) rawFrame01Block1197=true := adjacent_block_sound 1 (by decide) rawFrame01Block1197 rawFrame01Block1197_adjacent_checked
theorem rawFrame01Block1197_size_checked : (rawFrame01Block1197.size==256)=true := by decide +kernel
theorem rawFrame01Block1197_boundary_checked : decide (rawFrame01Block1196[rawFrame01Block1196.size-1]!.singletonWord < rawFrame01Block1197[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame01Block1197_checked

theorem rawFrame01Block1198_adjacent_checked : adjacentBlockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) (familyProgram 1) rawFrame01Block1198=true := by decide +kernel
theorem rawFrame01Block1198_checked : blockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) rawFrame01Block1198=true := adjacent_block_sound 1 (by decide) rawFrame01Block1198 rawFrame01Block1198_adjacent_checked
theorem rawFrame01Block1198_size_checked : (rawFrame01Block1198.size==256)=true := by decide +kernel
theorem rawFrame01Block1198_boundary_checked : decide (rawFrame01Block1197[rawFrame01Block1197.size-1]!.singletonWord < rawFrame01Block1198[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame01Block1198_checked

theorem rawFrame01Block1199_adjacent_checked : adjacentBlockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) (familyProgram 1) rawFrame01Block1199=true := by decide +kernel
theorem rawFrame01Block1199_checked : blockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) rawFrame01Block1199=true := adjacent_block_sound 1 (by decide) rawFrame01Block1199 rawFrame01Block1199_adjacent_checked
theorem rawFrame01Block1199_size_checked : (rawFrame01Block1199.size==256)=true := by decide +kernel
theorem rawFrame01Block1199_boundary_checked : decide (rawFrame01Block1198[rawFrame01Block1198.size-1]!.singletonWord < rawFrame01Block1199[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame01Block1199_checked

theorem rawFrame01Block1200_adjacent_checked : adjacentBlockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) (familyProgram 1) rawFrame01Block1200=true := by decide +kernel
theorem rawFrame01Block1200_checked : blockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) rawFrame01Block1200=true := adjacent_block_sound 1 (by decide) rawFrame01Block1200 rawFrame01Block1200_adjacent_checked
theorem rawFrame01Block1200_size_checked : (rawFrame01Block1200.size==256)=true := by decide +kernel
theorem rawFrame01Block1200_boundary_checked : decide (rawFrame01Block1199[rawFrame01Block1199.size-1]!.singletonWord < rawFrame01Block1200[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame01Block1200_checked

theorem rawFrame01Block1201_adjacent_checked : adjacentBlockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) (familyProgram 1) rawFrame01Block1201=true := by decide +kernel
theorem rawFrame01Block1201_checked : blockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) rawFrame01Block1201=true := adjacent_block_sound 1 (by decide) rawFrame01Block1201 rawFrame01Block1201_adjacent_checked
theorem rawFrame01Block1201_size_checked : (rawFrame01Block1201.size==256)=true := by decide +kernel
theorem rawFrame01Block1201_boundary_checked : decide (rawFrame01Block1200[rawFrame01Block1200.size-1]!.singletonWord < rawFrame01Block1201[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame01Block1201_checked

theorem rawFrame01Block1202_adjacent_checked : adjacentBlockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) (familyProgram 1) rawFrame01Block1202=true := by decide +kernel
theorem rawFrame01Block1202_checked : blockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) rawFrame01Block1202=true := adjacent_block_sound 1 (by decide) rawFrame01Block1202 rawFrame01Block1202_adjacent_checked
theorem rawFrame01Block1202_size_checked : (rawFrame01Block1202.size==256)=true := by decide +kernel
theorem rawFrame01Block1202_boundary_checked : decide (rawFrame01Block1201[rawFrame01Block1201.size-1]!.singletonWord < rawFrame01Block1202[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame01Block1202_checked

theorem rawFrame01Block1203_adjacent_checked : adjacentBlockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) (familyProgram 1) rawFrame01Block1203=true := by decide +kernel
theorem rawFrame01Block1203_checked : blockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) rawFrame01Block1203=true := adjacent_block_sound 1 (by decide) rawFrame01Block1203 rawFrame01Block1203_adjacent_checked
theorem rawFrame01Block1203_size_checked : (rawFrame01Block1203.size==256)=true := by decide +kernel
theorem rawFrame01Block1203_boundary_checked : decide (rawFrame01Block1202[rawFrame01Block1202.size-1]!.singletonWord < rawFrame01Block1203[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame01Block1203_checked

theorem rawFrame01Block1204_adjacent_checked : adjacentBlockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) (familyProgram 1) rawFrame01Block1204=true := by decide +kernel
theorem rawFrame01Block1204_checked : blockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) rawFrame01Block1204=true := adjacent_block_sound 1 (by decide) rawFrame01Block1204 rawFrame01Block1204_adjacent_checked
theorem rawFrame01Block1204_size_checked : (rawFrame01Block1204.size==256)=true := by decide +kernel
theorem rawFrame01Block1204_boundary_checked : decide (rawFrame01Block1203[rawFrame01Block1203.size-1]!.singletonWord < rawFrame01Block1204[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame01Block1204_checked

theorem rawFrame01Block1205_adjacent_checked : adjacentBlockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) (familyProgram 1) rawFrame01Block1205=true := by decide +kernel
theorem rawFrame01Block1205_checked : blockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) rawFrame01Block1205=true := adjacent_block_sound 1 (by decide) rawFrame01Block1205 rawFrame01Block1205_adjacent_checked
theorem rawFrame01Block1205_size_checked : (rawFrame01Block1205.size==256)=true := by decide +kernel
theorem rawFrame01Block1205_boundary_checked : decide (rawFrame01Block1204[rawFrame01Block1204.size-1]!.singletonWord < rawFrame01Block1205[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame01Block1205_checked

theorem rawFrame01Block1206_adjacent_checked : adjacentBlockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) (familyProgram 1) rawFrame01Block1206=true := by decide +kernel
theorem rawFrame01Block1206_checked : blockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) rawFrame01Block1206=true := adjacent_block_sound 1 (by decide) rawFrame01Block1206 rawFrame01Block1206_adjacent_checked
theorem rawFrame01Block1206_size_checked : (rawFrame01Block1206.size==256)=true := by decide +kernel
theorem rawFrame01Block1206_boundary_checked : decide (rawFrame01Block1205[rawFrame01Block1205.size-1]!.singletonWord < rawFrame01Block1206[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame01Block1206_checked

theorem rawFrame01Block1207_adjacent_checked : adjacentBlockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) (familyProgram 1) rawFrame01Block1207=true := by decide +kernel
theorem rawFrame01Block1207_checked : blockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) rawFrame01Block1207=true := adjacent_block_sound 1 (by decide) rawFrame01Block1207 rawFrame01Block1207_adjacent_checked
theorem rawFrame01Block1207_size_checked : (rawFrame01Block1207.size==256)=true := by decide +kernel
theorem rawFrame01Block1207_boundary_checked : decide (rawFrame01Block1206[rawFrame01Block1206.size-1]!.singletonWord < rawFrame01Block1207[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame01Block1207_checked

theorem rawFrame01Block1208_adjacent_checked : adjacentBlockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) (familyProgram 1) rawFrame01Block1208=true := by decide +kernel
theorem rawFrame01Block1208_checked : blockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) rawFrame01Block1208=true := adjacent_block_sound 1 (by decide) rawFrame01Block1208 rawFrame01Block1208_adjacent_checked
theorem rawFrame01Block1208_size_checked : (rawFrame01Block1208.size==256)=true := by decide +kernel
theorem rawFrame01Block1208_boundary_checked : decide (rawFrame01Block1207[rawFrame01Block1207.size-1]!.singletonWord < rawFrame01Block1208[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame01Block1208_checked

theorem rawFrame01Block1209_adjacent_checked : adjacentBlockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) (familyProgram 1) rawFrame01Block1209=true := by decide +kernel
theorem rawFrame01Block1209_checked : blockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) rawFrame01Block1209=true := adjacent_block_sound 1 (by decide) rawFrame01Block1209 rawFrame01Block1209_adjacent_checked
theorem rawFrame01Block1209_size_checked : (rawFrame01Block1209.size==256)=true := by decide +kernel
theorem rawFrame01Block1209_boundary_checked : decide (rawFrame01Block1208[rawFrame01Block1208.size-1]!.singletonWord < rawFrame01Block1209[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame01Block1209_checked

theorem rawFrame01Block1210_adjacent_checked : adjacentBlockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) (familyProgram 1) rawFrame01Block1210=true := by decide +kernel
theorem rawFrame01Block1210_checked : blockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) rawFrame01Block1210=true := adjacent_block_sound 1 (by decide) rawFrame01Block1210 rawFrame01Block1210_adjacent_checked
theorem rawFrame01Block1210_size_checked : (rawFrame01Block1210.size==256)=true := by decide +kernel
theorem rawFrame01Block1210_boundary_checked : decide (rawFrame01Block1209[rawFrame01Block1209.size-1]!.singletonWord < rawFrame01Block1210[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame01Block1210_checked

theorem rawFrame01Block1211_adjacent_checked : adjacentBlockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) (familyProgram 1) rawFrame01Block1211=true := by decide +kernel
theorem rawFrame01Block1211_checked : blockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) rawFrame01Block1211=true := adjacent_block_sound 1 (by decide) rawFrame01Block1211 rawFrame01Block1211_adjacent_checked
theorem rawFrame01Block1211_size_checked : (rawFrame01Block1211.size==256)=true := by decide +kernel
theorem rawFrame01Block1211_boundary_checked : decide (rawFrame01Block1210[rawFrame01Block1210.size-1]!.singletonWord < rawFrame01Block1211[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame01Block1211_checked

theorem rawFrame01Block1212_adjacent_checked : adjacentBlockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) (familyProgram 1) rawFrame01Block1212=true := by decide +kernel
theorem rawFrame01Block1212_checked : blockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) rawFrame01Block1212=true := adjacent_block_sound 1 (by decide) rawFrame01Block1212 rawFrame01Block1212_adjacent_checked
theorem rawFrame01Block1212_size_checked : (rawFrame01Block1212.size==256)=true := by decide +kernel
theorem rawFrame01Block1212_boundary_checked : decide (rawFrame01Block1211[rawFrame01Block1211.size-1]!.singletonWord < rawFrame01Block1212[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame01Block1212_checked

theorem rawFrame01Block1213_adjacent_checked : adjacentBlockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) (familyProgram 1) rawFrame01Block1213=true := by decide +kernel
theorem rawFrame01Block1213_checked : blockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) rawFrame01Block1213=true := adjacent_block_sound 1 (by decide) rawFrame01Block1213 rawFrame01Block1213_adjacent_checked
theorem rawFrame01Block1213_size_checked : (rawFrame01Block1213.size==256)=true := by decide +kernel
theorem rawFrame01Block1213_boundary_checked : decide (rawFrame01Block1212[rawFrame01Block1212.size-1]!.singletonWord < rawFrame01Block1213[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame01Block1213_checked

theorem rawFrame01Block1214_adjacent_checked : adjacentBlockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) (familyProgram 1) rawFrame01Block1214=true := by decide +kernel
theorem rawFrame01Block1214_checked : blockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) rawFrame01Block1214=true := adjacent_block_sound 1 (by decide) rawFrame01Block1214 rawFrame01Block1214_adjacent_checked
theorem rawFrame01Block1214_size_checked : (rawFrame01Block1214.size==256)=true := by decide +kernel
theorem rawFrame01Block1214_boundary_checked : decide (rawFrame01Block1213[rawFrame01Block1213.size-1]!.singletonWord < rawFrame01Block1214[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame01Block1214_checked

theorem rawFrame01Block1215_adjacent_checked : adjacentBlockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) (familyProgram 1) rawFrame01Block1215=true := by decide +kernel
theorem rawFrame01Block1215_checked : blockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) rawFrame01Block1215=true := adjacent_block_sound 1 (by decide) rawFrame01Block1215 rawFrame01Block1215_adjacent_checked
theorem rawFrame01Block1215_size_checked : (rawFrame01Block1215.size==256)=true := by decide +kernel
theorem rawFrame01Block1215_boundary_checked : decide (rawFrame01Block1214[rawFrame01Block1214.size-1]!.singletonWord < rawFrame01Block1215[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame01Block1215_checked

end TanukiP62.RawSyndromeCover.CertificateData
