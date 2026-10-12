import P_6_2.output_graph_raw_syndrome_cover_verification.Frame01Part038
import P_6_2.output_graph_raw_syndrome_cover_verification.Frames
import P_6_2.output_graph_raw_syndrome_cover_verification.NormalizedTargets
import P_6_2.output_graph_raw_syndrome_cover_verification.Checks
import P_6_2.output_graph_raw_syndrome_cover_verification.AdjacentListEvaluation
import P_6_2.output_graph_raw_syndrome_cover_verification.Frame01Part037
namespace TanukiP62.RawSyndromeCover.CertificateData
open CoordinateSwapEvaluation
set_option maxHeartbeats 0
set_option maxRecDepth 100000

theorem rawFrame01Block1216_adjacent_checked : adjacentBlockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) (familyProgram 1) rawFrame01Block1216=true := by decide +kernel
theorem rawFrame01Block1216_checked : blockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) rawFrame01Block1216=true := adjacent_block_sound 1 (by decide) rawFrame01Block1216 rawFrame01Block1216_adjacent_checked
theorem rawFrame01Block1216_size_checked : (rawFrame01Block1216.size==256)=true := by decide +kernel
theorem rawFrame01Block1216_boundary_checked : decide (rawFrame01Block1215[rawFrame01Block1215.size-1]!.singletonWord < rawFrame01Block1216[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame01Block1216_checked

theorem rawFrame01Block1217_adjacent_checked : adjacentBlockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) (familyProgram 1) rawFrame01Block1217=true := by decide +kernel
theorem rawFrame01Block1217_checked : blockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) rawFrame01Block1217=true := adjacent_block_sound 1 (by decide) rawFrame01Block1217 rawFrame01Block1217_adjacent_checked
theorem rawFrame01Block1217_size_checked : (rawFrame01Block1217.size==256)=true := by decide +kernel
theorem rawFrame01Block1217_boundary_checked : decide (rawFrame01Block1216[rawFrame01Block1216.size-1]!.singletonWord < rawFrame01Block1217[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame01Block1217_checked

theorem rawFrame01Block1218_adjacent_checked : adjacentBlockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) (familyProgram 1) rawFrame01Block1218=true := by decide +kernel
theorem rawFrame01Block1218_checked : blockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) rawFrame01Block1218=true := adjacent_block_sound 1 (by decide) rawFrame01Block1218 rawFrame01Block1218_adjacent_checked
theorem rawFrame01Block1218_size_checked : (rawFrame01Block1218.size==256)=true := by decide +kernel
theorem rawFrame01Block1218_boundary_checked : decide (rawFrame01Block1217[rawFrame01Block1217.size-1]!.singletonWord < rawFrame01Block1218[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame01Block1218_checked

theorem rawFrame01Block1219_adjacent_checked : adjacentBlockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) (familyProgram 1) rawFrame01Block1219=true := by decide +kernel
theorem rawFrame01Block1219_checked : blockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) rawFrame01Block1219=true := adjacent_block_sound 1 (by decide) rawFrame01Block1219 rawFrame01Block1219_adjacent_checked
theorem rawFrame01Block1219_size_checked : (rawFrame01Block1219.size==256)=true := by decide +kernel
theorem rawFrame01Block1219_boundary_checked : decide (rawFrame01Block1218[rawFrame01Block1218.size-1]!.singletonWord < rawFrame01Block1219[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame01Block1219_checked

theorem rawFrame01Block1220_adjacent_checked : adjacentBlockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) (familyProgram 1) rawFrame01Block1220=true := by decide +kernel
theorem rawFrame01Block1220_checked : blockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) rawFrame01Block1220=true := adjacent_block_sound 1 (by decide) rawFrame01Block1220 rawFrame01Block1220_adjacent_checked
theorem rawFrame01Block1220_size_checked : (rawFrame01Block1220.size==256)=true := by decide +kernel
theorem rawFrame01Block1220_boundary_checked : decide (rawFrame01Block1219[rawFrame01Block1219.size-1]!.singletonWord < rawFrame01Block1220[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame01Block1220_checked

theorem rawFrame01Block1221_adjacent_checked : adjacentBlockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) (familyProgram 1) rawFrame01Block1221=true := by decide +kernel
theorem rawFrame01Block1221_checked : blockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) rawFrame01Block1221=true := adjacent_block_sound 1 (by decide) rawFrame01Block1221 rawFrame01Block1221_adjacent_checked
theorem rawFrame01Block1221_size_checked : (rawFrame01Block1221.size==256)=true := by decide +kernel
theorem rawFrame01Block1221_boundary_checked : decide (rawFrame01Block1220[rawFrame01Block1220.size-1]!.singletonWord < rawFrame01Block1221[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame01Block1221_checked

theorem rawFrame01Block1222_adjacent_checked : adjacentBlockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) (familyProgram 1) rawFrame01Block1222=true := by decide +kernel
theorem rawFrame01Block1222_checked : blockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) rawFrame01Block1222=true := adjacent_block_sound 1 (by decide) rawFrame01Block1222 rawFrame01Block1222_adjacent_checked
theorem rawFrame01Block1222_size_checked : (rawFrame01Block1222.size==256)=true := by decide +kernel
theorem rawFrame01Block1222_boundary_checked : decide (rawFrame01Block1221[rawFrame01Block1221.size-1]!.singletonWord < rawFrame01Block1222[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame01Block1222_checked

theorem rawFrame01Block1223_adjacent_checked : adjacentBlockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) (familyProgram 1) rawFrame01Block1223=true := by decide +kernel
theorem rawFrame01Block1223_checked : blockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) rawFrame01Block1223=true := adjacent_block_sound 1 (by decide) rawFrame01Block1223 rawFrame01Block1223_adjacent_checked
theorem rawFrame01Block1223_size_checked : (rawFrame01Block1223.size==256)=true := by decide +kernel
theorem rawFrame01Block1223_boundary_checked : decide (rawFrame01Block1222[rawFrame01Block1222.size-1]!.singletonWord < rawFrame01Block1223[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame01Block1223_checked

theorem rawFrame01Block1224_adjacent_checked : adjacentBlockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) (familyProgram 1) rawFrame01Block1224=true := by decide +kernel
theorem rawFrame01Block1224_checked : blockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) rawFrame01Block1224=true := adjacent_block_sound 1 (by decide) rawFrame01Block1224 rawFrame01Block1224_adjacent_checked
theorem rawFrame01Block1224_size_checked : (rawFrame01Block1224.size==256)=true := by decide +kernel
theorem rawFrame01Block1224_boundary_checked : decide (rawFrame01Block1223[rawFrame01Block1223.size-1]!.singletonWord < rawFrame01Block1224[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame01Block1224_checked

theorem rawFrame01Block1225_adjacent_checked : adjacentBlockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) (familyProgram 1) rawFrame01Block1225=true := by decide +kernel
theorem rawFrame01Block1225_checked : blockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) rawFrame01Block1225=true := adjacent_block_sound 1 (by decide) rawFrame01Block1225 rawFrame01Block1225_adjacent_checked
theorem rawFrame01Block1225_size_checked : (rawFrame01Block1225.size==256)=true := by decide +kernel
theorem rawFrame01Block1225_boundary_checked : decide (rawFrame01Block1224[rawFrame01Block1224.size-1]!.singletonWord < rawFrame01Block1225[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame01Block1225_checked

theorem rawFrame01Block1226_adjacent_checked : adjacentBlockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) (familyProgram 1) rawFrame01Block1226=true := by decide +kernel
theorem rawFrame01Block1226_checked : blockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) rawFrame01Block1226=true := adjacent_block_sound 1 (by decide) rawFrame01Block1226 rawFrame01Block1226_adjacent_checked
theorem rawFrame01Block1226_size_checked : (rawFrame01Block1226.size==256)=true := by decide +kernel
theorem rawFrame01Block1226_boundary_checked : decide (rawFrame01Block1225[rawFrame01Block1225.size-1]!.singletonWord < rawFrame01Block1226[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame01Block1226_checked

theorem rawFrame01Block1227_adjacent_checked : adjacentBlockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) (familyProgram 1) rawFrame01Block1227=true := by decide +kernel
theorem rawFrame01Block1227_checked : blockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) rawFrame01Block1227=true := adjacent_block_sound 1 (by decide) rawFrame01Block1227 rawFrame01Block1227_adjacent_checked
theorem rawFrame01Block1227_size_checked : (rawFrame01Block1227.size==256)=true := by decide +kernel
theorem rawFrame01Block1227_boundary_checked : decide (rawFrame01Block1226[rawFrame01Block1226.size-1]!.singletonWord < rawFrame01Block1227[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame01Block1227_checked

theorem rawFrame01Block1228_adjacent_checked : adjacentBlockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) (familyProgram 1) rawFrame01Block1228=true := by decide +kernel
theorem rawFrame01Block1228_checked : blockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) rawFrame01Block1228=true := adjacent_block_sound 1 (by decide) rawFrame01Block1228 rawFrame01Block1228_adjacent_checked
theorem rawFrame01Block1228_size_checked : (rawFrame01Block1228.size==256)=true := by decide +kernel
theorem rawFrame01Block1228_boundary_checked : decide (rawFrame01Block1227[rawFrame01Block1227.size-1]!.singletonWord < rawFrame01Block1228[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame01Block1228_checked

theorem rawFrame01Block1229_adjacent_checked : adjacentBlockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) (familyProgram 1) rawFrame01Block1229=true := by decide +kernel
theorem rawFrame01Block1229_checked : blockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) rawFrame01Block1229=true := adjacent_block_sound 1 (by decide) rawFrame01Block1229 rawFrame01Block1229_adjacent_checked
theorem rawFrame01Block1229_size_checked : (rawFrame01Block1229.size==256)=true := by decide +kernel
theorem rawFrame01Block1229_boundary_checked : decide (rawFrame01Block1228[rawFrame01Block1228.size-1]!.singletonWord < rawFrame01Block1229[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame01Block1229_checked

theorem rawFrame01Block1230_adjacent_checked : adjacentBlockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) (familyProgram 1) rawFrame01Block1230=true := by decide +kernel
theorem rawFrame01Block1230_checked : blockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) rawFrame01Block1230=true := adjacent_block_sound 1 (by decide) rawFrame01Block1230 rawFrame01Block1230_adjacent_checked
theorem rawFrame01Block1230_size_checked : (rawFrame01Block1230.size==256)=true := by decide +kernel
theorem rawFrame01Block1230_boundary_checked : decide (rawFrame01Block1229[rawFrame01Block1229.size-1]!.singletonWord < rawFrame01Block1230[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame01Block1230_checked

theorem rawFrame01Block1231_adjacent_checked : adjacentBlockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) (familyProgram 1) rawFrame01Block1231=true := by decide +kernel
theorem rawFrame01Block1231_checked : blockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) rawFrame01Block1231=true := adjacent_block_sound 1 (by decide) rawFrame01Block1231 rawFrame01Block1231_adjacent_checked
theorem rawFrame01Block1231_size_checked : (rawFrame01Block1231.size==256)=true := by decide +kernel
theorem rawFrame01Block1231_boundary_checked : decide (rawFrame01Block1230[rawFrame01Block1230.size-1]!.singletonWord < rawFrame01Block1231[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame01Block1231_checked

theorem rawFrame01Block1232_adjacent_checked : adjacentBlockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) (familyProgram 1) rawFrame01Block1232=true := by decide +kernel
theorem rawFrame01Block1232_checked : blockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) rawFrame01Block1232=true := adjacent_block_sound 1 (by decide) rawFrame01Block1232 rawFrame01Block1232_adjacent_checked
theorem rawFrame01Block1232_size_checked : (rawFrame01Block1232.size==256)=true := by decide +kernel
theorem rawFrame01Block1232_boundary_checked : decide (rawFrame01Block1231[rawFrame01Block1231.size-1]!.singletonWord < rawFrame01Block1232[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame01Block1232_checked

theorem rawFrame01Block1233_adjacent_checked : adjacentBlockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) (familyProgram 1) rawFrame01Block1233=true := by decide +kernel
theorem rawFrame01Block1233_checked : blockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) rawFrame01Block1233=true := adjacent_block_sound 1 (by decide) rawFrame01Block1233 rawFrame01Block1233_adjacent_checked
theorem rawFrame01Block1233_size_checked : (rawFrame01Block1233.size==256)=true := by decide +kernel
theorem rawFrame01Block1233_boundary_checked : decide (rawFrame01Block1232[rawFrame01Block1232.size-1]!.singletonWord < rawFrame01Block1233[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame01Block1233_checked

theorem rawFrame01Block1234_adjacent_checked : adjacentBlockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) (familyProgram 1) rawFrame01Block1234=true := by decide +kernel
theorem rawFrame01Block1234_checked : blockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) rawFrame01Block1234=true := adjacent_block_sound 1 (by decide) rawFrame01Block1234 rawFrame01Block1234_adjacent_checked
theorem rawFrame01Block1234_size_checked : (rawFrame01Block1234.size==256)=true := by decide +kernel
theorem rawFrame01Block1234_boundary_checked : decide (rawFrame01Block1233[rawFrame01Block1233.size-1]!.singletonWord < rawFrame01Block1234[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame01Block1234_checked

theorem rawFrame01Block1235_adjacent_checked : adjacentBlockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) (familyProgram 1) rawFrame01Block1235=true := by decide +kernel
theorem rawFrame01Block1235_checked : blockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) rawFrame01Block1235=true := adjacent_block_sound 1 (by decide) rawFrame01Block1235 rawFrame01Block1235_adjacent_checked
theorem rawFrame01Block1235_size_checked : (rawFrame01Block1235.size==256)=true := by decide +kernel
theorem rawFrame01Block1235_boundary_checked : decide (rawFrame01Block1234[rawFrame01Block1234.size-1]!.singletonWord < rawFrame01Block1235[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame01Block1235_checked

theorem rawFrame01Block1236_adjacent_checked : adjacentBlockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) (familyProgram 1) rawFrame01Block1236=true := by decide +kernel
theorem rawFrame01Block1236_checked : blockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) rawFrame01Block1236=true := adjacent_block_sound 1 (by decide) rawFrame01Block1236 rawFrame01Block1236_adjacent_checked
theorem rawFrame01Block1236_size_checked : (rawFrame01Block1236.size==256)=true := by decide +kernel
theorem rawFrame01Block1236_boundary_checked : decide (rawFrame01Block1235[rawFrame01Block1235.size-1]!.singletonWord < rawFrame01Block1236[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame01Block1236_checked

theorem rawFrame01Block1237_adjacent_checked : adjacentBlockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) (familyProgram 1) rawFrame01Block1237=true := by decide +kernel
theorem rawFrame01Block1237_checked : blockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) rawFrame01Block1237=true := adjacent_block_sound 1 (by decide) rawFrame01Block1237 rawFrame01Block1237_adjacent_checked
theorem rawFrame01Block1237_size_checked : (rawFrame01Block1237.size==256)=true := by decide +kernel
theorem rawFrame01Block1237_boundary_checked : decide (rawFrame01Block1236[rawFrame01Block1236.size-1]!.singletonWord < rawFrame01Block1237[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame01Block1237_checked

theorem rawFrame01Block1238_adjacent_checked : adjacentBlockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) (familyProgram 1) rawFrame01Block1238=true := by decide +kernel
theorem rawFrame01Block1238_checked : blockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) rawFrame01Block1238=true := adjacent_block_sound 1 (by decide) rawFrame01Block1238 rawFrame01Block1238_adjacent_checked
theorem rawFrame01Block1238_size_checked : (rawFrame01Block1238.size==256)=true := by decide +kernel
theorem rawFrame01Block1238_boundary_checked : decide (rawFrame01Block1237[rawFrame01Block1237.size-1]!.singletonWord < rawFrame01Block1238[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame01Block1238_checked

theorem rawFrame01Block1239_adjacent_checked : adjacentBlockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) (familyProgram 1) rawFrame01Block1239=true := by decide +kernel
theorem rawFrame01Block1239_checked : blockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) rawFrame01Block1239=true := adjacent_block_sound 1 (by decide) rawFrame01Block1239 rawFrame01Block1239_adjacent_checked
theorem rawFrame01Block1239_size_checked : (rawFrame01Block1239.size==256)=true := by decide +kernel
theorem rawFrame01Block1239_boundary_checked : decide (rawFrame01Block1238[rawFrame01Block1238.size-1]!.singletonWord < rawFrame01Block1239[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame01Block1239_checked

theorem rawFrame01Block1240_adjacent_checked : adjacentBlockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) (familyProgram 1) rawFrame01Block1240=true := by decide +kernel
theorem rawFrame01Block1240_checked : blockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) rawFrame01Block1240=true := adjacent_block_sound 1 (by decide) rawFrame01Block1240 rawFrame01Block1240_adjacent_checked
theorem rawFrame01Block1240_size_checked : (rawFrame01Block1240.size==256)=true := by decide +kernel
theorem rawFrame01Block1240_boundary_checked : decide (rawFrame01Block1239[rawFrame01Block1239.size-1]!.singletonWord < rawFrame01Block1240[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame01Block1240_checked

theorem rawFrame01Block1241_adjacent_checked : adjacentBlockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) (familyProgram 1) rawFrame01Block1241=true := by decide +kernel
theorem rawFrame01Block1241_checked : blockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) rawFrame01Block1241=true := adjacent_block_sound 1 (by decide) rawFrame01Block1241 rawFrame01Block1241_adjacent_checked
theorem rawFrame01Block1241_size_checked : (rawFrame01Block1241.size==256)=true := by decide +kernel
theorem rawFrame01Block1241_boundary_checked : decide (rawFrame01Block1240[rawFrame01Block1240.size-1]!.singletonWord < rawFrame01Block1241[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame01Block1241_checked

theorem rawFrame01Block1242_adjacent_checked : adjacentBlockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) (familyProgram 1) rawFrame01Block1242=true := by decide +kernel
theorem rawFrame01Block1242_checked : blockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) rawFrame01Block1242=true := adjacent_block_sound 1 (by decide) rawFrame01Block1242 rawFrame01Block1242_adjacent_checked
theorem rawFrame01Block1242_size_checked : (rawFrame01Block1242.size==256)=true := by decide +kernel
theorem rawFrame01Block1242_boundary_checked : decide (rawFrame01Block1241[rawFrame01Block1241.size-1]!.singletonWord < rawFrame01Block1242[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame01Block1242_checked

theorem rawFrame01Block1243_adjacent_checked : adjacentBlockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) (familyProgram 1) rawFrame01Block1243=true := by decide +kernel
theorem rawFrame01Block1243_checked : blockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) rawFrame01Block1243=true := adjacent_block_sound 1 (by decide) rawFrame01Block1243 rawFrame01Block1243_adjacent_checked
theorem rawFrame01Block1243_size_checked : (rawFrame01Block1243.size==256)=true := by decide +kernel
theorem rawFrame01Block1243_boundary_checked : decide (rawFrame01Block1242[rawFrame01Block1242.size-1]!.singletonWord < rawFrame01Block1243[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame01Block1243_checked

theorem rawFrame01Block1244_adjacent_checked : adjacentBlockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) (familyProgram 1) rawFrame01Block1244=true := by decide +kernel
theorem rawFrame01Block1244_checked : blockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) rawFrame01Block1244=true := adjacent_block_sound 1 (by decide) rawFrame01Block1244 rawFrame01Block1244_adjacent_checked
theorem rawFrame01Block1244_size_checked : (rawFrame01Block1244.size==256)=true := by decide +kernel
theorem rawFrame01Block1244_boundary_checked : decide (rawFrame01Block1243[rawFrame01Block1243.size-1]!.singletonWord < rawFrame01Block1244[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame01Block1244_checked

theorem rawFrame01Block1245_adjacent_checked : adjacentBlockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) (familyProgram 1) rawFrame01Block1245=true := by decide +kernel
theorem rawFrame01Block1245_checked : blockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) rawFrame01Block1245=true := adjacent_block_sound 1 (by decide) rawFrame01Block1245 rawFrame01Block1245_adjacent_checked
theorem rawFrame01Block1245_size_checked : (rawFrame01Block1245.size==256)=true := by decide +kernel
theorem rawFrame01Block1245_boundary_checked : decide (rawFrame01Block1244[rawFrame01Block1244.size-1]!.singletonWord < rawFrame01Block1245[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame01Block1245_checked

theorem rawFrame01Block1246_adjacent_checked : adjacentBlockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) (familyProgram 1) rawFrame01Block1246=true := by decide +kernel
theorem rawFrame01Block1246_checked : blockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) rawFrame01Block1246=true := adjacent_block_sound 1 (by decide) rawFrame01Block1246 rawFrame01Block1246_adjacent_checked
theorem rawFrame01Block1246_size_checked : (rawFrame01Block1246.size==256)=true := by decide +kernel
theorem rawFrame01Block1246_boundary_checked : decide (rawFrame01Block1245[rawFrame01Block1245.size-1]!.singletonWord < rawFrame01Block1246[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame01Block1246_checked

theorem rawFrame01Block1247_adjacent_checked : adjacentBlockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) (familyProgram 1) rawFrame01Block1247=true := by decide +kernel
theorem rawFrame01Block1247_checked : blockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) rawFrame01Block1247=true := adjacent_block_sound 1 (by decide) rawFrame01Block1247 rawFrame01Block1247_adjacent_checked
theorem rawFrame01Block1247_size_checked : (rawFrame01Block1247.size==256)=true := by decide +kernel
theorem rawFrame01Block1247_boundary_checked : decide (rawFrame01Block1246[rawFrame01Block1246.size-1]!.singletonWord < rawFrame01Block1247[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame01Block1247_checked

end TanukiP62.RawSyndromeCover.CertificateData
