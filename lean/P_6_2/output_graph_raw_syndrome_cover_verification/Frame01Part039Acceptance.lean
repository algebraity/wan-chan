import P_6_2.output_graph_raw_syndrome_cover_verification.Frame01Part039
import P_6_2.output_graph_raw_syndrome_cover_verification.Frames
import P_6_2.output_graph_raw_syndrome_cover_verification.NormalizedTargets
import P_6_2.output_graph_raw_syndrome_cover_verification.Checks
import P_6_2.output_graph_raw_syndrome_cover_verification.AdjacentListEvaluation
import P_6_2.output_graph_raw_syndrome_cover_verification.Frame01Part038
namespace TanukiP62.RawSyndromeCover.CertificateData
open CoordinateSwapEvaluation
set_option maxHeartbeats 0
set_option maxRecDepth 100000

theorem rawFrame01Block1248_adjacent_checked : adjacentBlockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) (familyProgram 1) rawFrame01Block1248=true := by decide +kernel
theorem rawFrame01Block1248_checked : blockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) rawFrame01Block1248=true := adjacent_block_sound 1 (by decide) rawFrame01Block1248 rawFrame01Block1248_adjacent_checked
theorem rawFrame01Block1248_size_checked : (rawFrame01Block1248.size==256)=true := by decide +kernel
theorem rawFrame01Block1248_boundary_checked : decide (rawFrame01Block1247[rawFrame01Block1247.size-1]!.singletonWord < rawFrame01Block1248[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame01Block1248_checked

theorem rawFrame01Block1249_adjacent_checked : adjacentBlockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) (familyProgram 1) rawFrame01Block1249=true := by decide +kernel
theorem rawFrame01Block1249_checked : blockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) rawFrame01Block1249=true := adjacent_block_sound 1 (by decide) rawFrame01Block1249 rawFrame01Block1249_adjacent_checked
theorem rawFrame01Block1249_size_checked : (rawFrame01Block1249.size==256)=true := by decide +kernel
theorem rawFrame01Block1249_boundary_checked : decide (rawFrame01Block1248[rawFrame01Block1248.size-1]!.singletonWord < rawFrame01Block1249[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame01Block1249_checked

theorem rawFrame01Block1250_adjacent_checked : adjacentBlockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) (familyProgram 1) rawFrame01Block1250=true := by decide +kernel
theorem rawFrame01Block1250_checked : blockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) rawFrame01Block1250=true := adjacent_block_sound 1 (by decide) rawFrame01Block1250 rawFrame01Block1250_adjacent_checked
theorem rawFrame01Block1250_size_checked : (rawFrame01Block1250.size==256)=true := by decide +kernel
theorem rawFrame01Block1250_boundary_checked : decide (rawFrame01Block1249[rawFrame01Block1249.size-1]!.singletonWord < rawFrame01Block1250[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame01Block1250_checked

theorem rawFrame01Block1251_adjacent_checked : adjacentBlockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) (familyProgram 1) rawFrame01Block1251=true := by decide +kernel
theorem rawFrame01Block1251_checked : blockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) rawFrame01Block1251=true := adjacent_block_sound 1 (by decide) rawFrame01Block1251 rawFrame01Block1251_adjacent_checked
theorem rawFrame01Block1251_size_checked : (rawFrame01Block1251.size==256)=true := by decide +kernel
theorem rawFrame01Block1251_boundary_checked : decide (rawFrame01Block1250[rawFrame01Block1250.size-1]!.singletonWord < rawFrame01Block1251[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame01Block1251_checked

theorem rawFrame01Block1252_adjacent_checked : adjacentBlockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) (familyProgram 1) rawFrame01Block1252=true := by decide +kernel
theorem rawFrame01Block1252_checked : blockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) rawFrame01Block1252=true := adjacent_block_sound 1 (by decide) rawFrame01Block1252 rawFrame01Block1252_adjacent_checked
theorem rawFrame01Block1252_size_checked : (rawFrame01Block1252.size==256)=true := by decide +kernel
theorem rawFrame01Block1252_boundary_checked : decide (rawFrame01Block1251[rawFrame01Block1251.size-1]!.singletonWord < rawFrame01Block1252[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame01Block1252_checked

theorem rawFrame01Block1253_adjacent_checked : adjacentBlockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) (familyProgram 1) rawFrame01Block1253=true := by decide +kernel
theorem rawFrame01Block1253_checked : blockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) rawFrame01Block1253=true := adjacent_block_sound 1 (by decide) rawFrame01Block1253 rawFrame01Block1253_adjacent_checked
theorem rawFrame01Block1253_size_checked : (rawFrame01Block1253.size==256)=true := by decide +kernel
theorem rawFrame01Block1253_boundary_checked : decide (rawFrame01Block1252[rawFrame01Block1252.size-1]!.singletonWord < rawFrame01Block1253[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame01Block1253_checked

theorem rawFrame01Block1254_adjacent_checked : adjacentBlockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) (familyProgram 1) rawFrame01Block1254=true := by decide +kernel
theorem rawFrame01Block1254_checked : blockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) rawFrame01Block1254=true := adjacent_block_sound 1 (by decide) rawFrame01Block1254 rawFrame01Block1254_adjacent_checked
theorem rawFrame01Block1254_size_checked : (rawFrame01Block1254.size==256)=true := by decide +kernel
theorem rawFrame01Block1254_boundary_checked : decide (rawFrame01Block1253[rawFrame01Block1253.size-1]!.singletonWord < rawFrame01Block1254[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame01Block1254_checked

theorem rawFrame01Block1255_adjacent_checked : adjacentBlockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) (familyProgram 1) rawFrame01Block1255=true := by decide +kernel
theorem rawFrame01Block1255_checked : blockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) rawFrame01Block1255=true := adjacent_block_sound 1 (by decide) rawFrame01Block1255 rawFrame01Block1255_adjacent_checked
theorem rawFrame01Block1255_size_checked : (rawFrame01Block1255.size==256)=true := by decide +kernel
theorem rawFrame01Block1255_boundary_checked : decide (rawFrame01Block1254[rawFrame01Block1254.size-1]!.singletonWord < rawFrame01Block1255[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame01Block1255_checked

theorem rawFrame01Block1256_adjacent_checked : adjacentBlockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) (familyProgram 1) rawFrame01Block1256=true := by decide +kernel
theorem rawFrame01Block1256_checked : blockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) rawFrame01Block1256=true := adjacent_block_sound 1 (by decide) rawFrame01Block1256 rawFrame01Block1256_adjacent_checked
theorem rawFrame01Block1256_size_checked : (rawFrame01Block1256.size==256)=true := by decide +kernel
theorem rawFrame01Block1256_boundary_checked : decide (rawFrame01Block1255[rawFrame01Block1255.size-1]!.singletonWord < rawFrame01Block1256[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame01Block1256_checked

theorem rawFrame01Block1257_adjacent_checked : adjacentBlockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) (familyProgram 1) rawFrame01Block1257=true := by decide +kernel
theorem rawFrame01Block1257_checked : blockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) rawFrame01Block1257=true := adjacent_block_sound 1 (by decide) rawFrame01Block1257 rawFrame01Block1257_adjacent_checked
theorem rawFrame01Block1257_size_checked : (rawFrame01Block1257.size==256)=true := by decide +kernel
theorem rawFrame01Block1257_boundary_checked : decide (rawFrame01Block1256[rawFrame01Block1256.size-1]!.singletonWord < rawFrame01Block1257[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame01Block1257_checked

theorem rawFrame01Block1258_adjacent_checked : adjacentBlockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) (familyProgram 1) rawFrame01Block1258=true := by decide +kernel
theorem rawFrame01Block1258_checked : blockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) rawFrame01Block1258=true := adjacent_block_sound 1 (by decide) rawFrame01Block1258 rawFrame01Block1258_adjacent_checked
theorem rawFrame01Block1258_size_checked : (rawFrame01Block1258.size==256)=true := by decide +kernel
theorem rawFrame01Block1258_boundary_checked : decide (rawFrame01Block1257[rawFrame01Block1257.size-1]!.singletonWord < rawFrame01Block1258[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame01Block1258_checked

theorem rawFrame01Block1259_adjacent_checked : adjacentBlockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) (familyProgram 1) rawFrame01Block1259=true := by decide +kernel
theorem rawFrame01Block1259_checked : blockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) rawFrame01Block1259=true := adjacent_block_sound 1 (by decide) rawFrame01Block1259 rawFrame01Block1259_adjacent_checked
theorem rawFrame01Block1259_size_checked : (rawFrame01Block1259.size==256)=true := by decide +kernel
theorem rawFrame01Block1259_boundary_checked : decide (rawFrame01Block1258[rawFrame01Block1258.size-1]!.singletonWord < rawFrame01Block1259[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame01Block1259_checked

theorem rawFrame01Block1260_adjacent_checked : adjacentBlockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) (familyProgram 1) rawFrame01Block1260=true := by decide +kernel
theorem rawFrame01Block1260_checked : blockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) rawFrame01Block1260=true := adjacent_block_sound 1 (by decide) rawFrame01Block1260 rawFrame01Block1260_adjacent_checked
theorem rawFrame01Block1260_size_checked : (rawFrame01Block1260.size==256)=true := by decide +kernel
theorem rawFrame01Block1260_boundary_checked : decide (rawFrame01Block1259[rawFrame01Block1259.size-1]!.singletonWord < rawFrame01Block1260[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame01Block1260_checked

theorem rawFrame01Block1261_adjacent_checked : adjacentBlockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) (familyProgram 1) rawFrame01Block1261=true := by decide +kernel
theorem rawFrame01Block1261_checked : blockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) rawFrame01Block1261=true := adjacent_block_sound 1 (by decide) rawFrame01Block1261 rawFrame01Block1261_adjacent_checked
theorem rawFrame01Block1261_size_checked : (rawFrame01Block1261.size==256)=true := by decide +kernel
theorem rawFrame01Block1261_boundary_checked : decide (rawFrame01Block1260[rawFrame01Block1260.size-1]!.singletonWord < rawFrame01Block1261[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame01Block1261_checked

theorem rawFrame01Block1262_adjacent_checked : adjacentBlockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) (familyProgram 1) rawFrame01Block1262=true := by decide +kernel
theorem rawFrame01Block1262_checked : blockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) rawFrame01Block1262=true := adjacent_block_sound 1 (by decide) rawFrame01Block1262 rawFrame01Block1262_adjacent_checked
theorem rawFrame01Block1262_size_checked : (rawFrame01Block1262.size==256)=true := by decide +kernel
theorem rawFrame01Block1262_boundary_checked : decide (rawFrame01Block1261[rawFrame01Block1261.size-1]!.singletonWord < rawFrame01Block1262[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame01Block1262_checked

theorem rawFrame01Block1263_adjacent_checked : adjacentBlockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) (familyProgram 1) rawFrame01Block1263=true := by decide +kernel
theorem rawFrame01Block1263_checked : blockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) rawFrame01Block1263=true := adjacent_block_sound 1 (by decide) rawFrame01Block1263 rawFrame01Block1263_adjacent_checked
theorem rawFrame01Block1263_size_checked : (rawFrame01Block1263.size==256)=true := by decide +kernel
theorem rawFrame01Block1263_boundary_checked : decide (rawFrame01Block1262[rawFrame01Block1262.size-1]!.singletonWord < rawFrame01Block1263[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame01Block1263_checked

theorem rawFrame01Block1264_adjacent_checked : adjacentBlockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) (familyProgram 1) rawFrame01Block1264=true := by decide +kernel
theorem rawFrame01Block1264_checked : blockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) rawFrame01Block1264=true := adjacent_block_sound 1 (by decide) rawFrame01Block1264 rawFrame01Block1264_adjacent_checked
theorem rawFrame01Block1264_size_checked : (rawFrame01Block1264.size==256)=true := by decide +kernel
theorem rawFrame01Block1264_boundary_checked : decide (rawFrame01Block1263[rawFrame01Block1263.size-1]!.singletonWord < rawFrame01Block1264[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame01Block1264_checked

theorem rawFrame01Block1265_adjacent_checked : adjacentBlockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) (familyProgram 1) rawFrame01Block1265=true := by decide +kernel
theorem rawFrame01Block1265_checked : blockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) rawFrame01Block1265=true := adjacent_block_sound 1 (by decide) rawFrame01Block1265 rawFrame01Block1265_adjacent_checked
theorem rawFrame01Block1265_size_checked : (rawFrame01Block1265.size==256)=true := by decide +kernel
theorem rawFrame01Block1265_boundary_checked : decide (rawFrame01Block1264[rawFrame01Block1264.size-1]!.singletonWord < rawFrame01Block1265[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame01Block1265_checked

theorem rawFrame01Block1266_adjacent_checked : adjacentBlockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) (familyProgram 1) rawFrame01Block1266=true := by decide +kernel
theorem rawFrame01Block1266_checked : blockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) rawFrame01Block1266=true := adjacent_block_sound 1 (by decide) rawFrame01Block1266 rawFrame01Block1266_adjacent_checked
theorem rawFrame01Block1266_size_checked : (rawFrame01Block1266.size==256)=true := by decide +kernel
theorem rawFrame01Block1266_boundary_checked : decide (rawFrame01Block1265[rawFrame01Block1265.size-1]!.singletonWord < rawFrame01Block1266[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame01Block1266_checked

theorem rawFrame01Block1267_adjacent_checked : adjacentBlockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) (familyProgram 1) rawFrame01Block1267=true := by decide +kernel
theorem rawFrame01Block1267_checked : blockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) rawFrame01Block1267=true := adjacent_block_sound 1 (by decide) rawFrame01Block1267 rawFrame01Block1267_adjacent_checked
theorem rawFrame01Block1267_size_checked : (rawFrame01Block1267.size==256)=true := by decide +kernel
theorem rawFrame01Block1267_boundary_checked : decide (rawFrame01Block1266[rawFrame01Block1266.size-1]!.singletonWord < rawFrame01Block1267[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame01Block1267_checked

theorem rawFrame01Block1268_adjacent_checked : adjacentBlockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) (familyProgram 1) rawFrame01Block1268=true := by decide +kernel
theorem rawFrame01Block1268_checked : blockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) rawFrame01Block1268=true := adjacent_block_sound 1 (by decide) rawFrame01Block1268 rawFrame01Block1268_adjacent_checked
theorem rawFrame01Block1268_size_checked : (rawFrame01Block1268.size==256)=true := by decide +kernel
theorem rawFrame01Block1268_boundary_checked : decide (rawFrame01Block1267[rawFrame01Block1267.size-1]!.singletonWord < rawFrame01Block1268[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame01Block1268_checked

theorem rawFrame01Block1269_adjacent_checked : adjacentBlockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) (familyProgram 1) rawFrame01Block1269=true := by decide +kernel
theorem rawFrame01Block1269_checked : blockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) rawFrame01Block1269=true := adjacent_block_sound 1 (by decide) rawFrame01Block1269 rawFrame01Block1269_adjacent_checked
theorem rawFrame01Block1269_size_checked : (rawFrame01Block1269.size==256)=true := by decide +kernel
theorem rawFrame01Block1269_boundary_checked : decide (rawFrame01Block1268[rawFrame01Block1268.size-1]!.singletonWord < rawFrame01Block1269[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame01Block1269_checked

theorem rawFrame01Block1270_adjacent_checked : adjacentBlockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) (familyProgram 1) rawFrame01Block1270=true := by decide +kernel
theorem rawFrame01Block1270_checked : blockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) rawFrame01Block1270=true := adjacent_block_sound 1 (by decide) rawFrame01Block1270 rawFrame01Block1270_adjacent_checked
theorem rawFrame01Block1270_size_checked : (rawFrame01Block1270.size==256)=true := by decide +kernel
theorem rawFrame01Block1270_boundary_checked : decide (rawFrame01Block1269[rawFrame01Block1269.size-1]!.singletonWord < rawFrame01Block1270[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame01Block1270_checked

theorem rawFrame01Block1271_adjacent_checked : adjacentBlockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) (familyProgram 1) rawFrame01Block1271=true := by decide +kernel
theorem rawFrame01Block1271_checked : blockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) rawFrame01Block1271=true := adjacent_block_sound 1 (by decide) rawFrame01Block1271 rawFrame01Block1271_adjacent_checked
theorem rawFrame01Block1271_size_checked : (rawFrame01Block1271.size==256)=true := by decide +kernel
theorem rawFrame01Block1271_boundary_checked : decide (rawFrame01Block1270[rawFrame01Block1270.size-1]!.singletonWord < rawFrame01Block1271[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame01Block1271_checked

theorem rawFrame01Block1272_adjacent_checked : adjacentBlockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) (familyProgram 1) rawFrame01Block1272=true := by decide +kernel
theorem rawFrame01Block1272_checked : blockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) rawFrame01Block1272=true := adjacent_block_sound 1 (by decide) rawFrame01Block1272 rawFrame01Block1272_adjacent_checked
theorem rawFrame01Block1272_size_checked : (rawFrame01Block1272.size==256)=true := by decide +kernel
theorem rawFrame01Block1272_boundary_checked : decide (rawFrame01Block1271[rawFrame01Block1271.size-1]!.singletonWord < rawFrame01Block1272[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame01Block1272_checked

theorem rawFrame01Block1273_adjacent_checked : adjacentBlockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) (familyProgram 1) rawFrame01Block1273=true := by decide +kernel
theorem rawFrame01Block1273_checked : blockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) rawFrame01Block1273=true := adjacent_block_sound 1 (by decide) rawFrame01Block1273 rawFrame01Block1273_adjacent_checked
theorem rawFrame01Block1273_size_checked : (rawFrame01Block1273.size==256)=true := by decide +kernel
theorem rawFrame01Block1273_boundary_checked : decide (rawFrame01Block1272[rawFrame01Block1272.size-1]!.singletonWord < rawFrame01Block1273[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame01Block1273_checked

theorem rawFrame01Block1274_adjacent_checked : adjacentBlockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) (familyProgram 1) rawFrame01Block1274=true := by decide +kernel
theorem rawFrame01Block1274_checked : blockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) rawFrame01Block1274=true := adjacent_block_sound 1 (by decide) rawFrame01Block1274 rawFrame01Block1274_adjacent_checked
theorem rawFrame01Block1274_size_checked : (rawFrame01Block1274.size==256)=true := by decide +kernel
theorem rawFrame01Block1274_boundary_checked : decide (rawFrame01Block1273[rawFrame01Block1273.size-1]!.singletonWord < rawFrame01Block1274[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame01Block1274_checked

theorem rawFrame01Block1275_adjacent_checked : adjacentBlockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) (familyProgram 1) rawFrame01Block1275=true := by decide +kernel
theorem rawFrame01Block1275_checked : blockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) rawFrame01Block1275=true := adjacent_block_sound 1 (by decide) rawFrame01Block1275 rawFrame01Block1275_adjacent_checked
theorem rawFrame01Block1275_size_checked : (rawFrame01Block1275.size==256)=true := by decide +kernel
theorem rawFrame01Block1275_boundary_checked : decide (rawFrame01Block1274[rawFrame01Block1274.size-1]!.singletonWord < rawFrame01Block1275[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame01Block1275_checked

theorem rawFrame01Block1276_adjacent_checked : adjacentBlockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) (familyProgram 1) rawFrame01Block1276=true := by decide +kernel
theorem rawFrame01Block1276_checked : blockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) rawFrame01Block1276=true := adjacent_block_sound 1 (by decide) rawFrame01Block1276 rawFrame01Block1276_adjacent_checked
theorem rawFrame01Block1276_size_checked : (rawFrame01Block1276.size==256)=true := by decide +kernel
theorem rawFrame01Block1276_boundary_checked : decide (rawFrame01Block1275[rawFrame01Block1275.size-1]!.singletonWord < rawFrame01Block1276[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame01Block1276_checked

theorem rawFrame01Block1277_adjacent_checked : adjacentBlockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) (familyProgram 1) rawFrame01Block1277=true := by decide +kernel
theorem rawFrame01Block1277_checked : blockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) rawFrame01Block1277=true := adjacent_block_sound 1 (by decide) rawFrame01Block1277 rawFrame01Block1277_adjacent_checked
theorem rawFrame01Block1277_size_checked : (rawFrame01Block1277.size==256)=true := by decide +kernel
theorem rawFrame01Block1277_boundary_checked : decide (rawFrame01Block1276[rawFrame01Block1276.size-1]!.singletonWord < rawFrame01Block1277[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame01Block1277_checked

theorem rawFrame01Block1278_adjacent_checked : adjacentBlockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) (familyProgram 1) rawFrame01Block1278=true := by decide +kernel
theorem rawFrame01Block1278_checked : blockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) rawFrame01Block1278=true := adjacent_block_sound 1 (by decide) rawFrame01Block1278 rawFrame01Block1278_adjacent_checked
theorem rawFrame01Block1278_size_checked : (rawFrame01Block1278.size==256)=true := by decide +kernel
theorem rawFrame01Block1278_boundary_checked : decide (rawFrame01Block1277[rawFrame01Block1277.size-1]!.singletonWord < rawFrame01Block1278[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame01Block1278_checked

theorem rawFrame01Block1279_adjacent_checked : adjacentBlockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) (familyProgram 1) rawFrame01Block1279=true := by decide +kernel
theorem rawFrame01Block1279_checked : blockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) rawFrame01Block1279=true := adjacent_block_sound 1 (by decide) rawFrame01Block1279 rawFrame01Block1279_adjacent_checked
theorem rawFrame01Block1279_size_checked : (rawFrame01Block1279.size==256)=true := by decide +kernel
theorem rawFrame01Block1279_boundary_checked : decide (rawFrame01Block1278[rawFrame01Block1278.size-1]!.singletonWord < rawFrame01Block1279[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame01Block1279_checked

end TanukiP62.RawSyndromeCover.CertificateData
