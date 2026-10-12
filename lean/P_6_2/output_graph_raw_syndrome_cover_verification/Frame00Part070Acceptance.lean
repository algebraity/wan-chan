import P_6_2.output_graph_raw_syndrome_cover_verification.Frame00Part070
import P_6_2.output_graph_raw_syndrome_cover_verification.Frames
import P_6_2.output_graph_raw_syndrome_cover_verification.NormalizedTargets
import P_6_2.output_graph_raw_syndrome_cover_verification.Checks
import P_6_2.output_graph_raw_syndrome_cover_verification.AdjacentListEvaluation
import P_6_2.output_graph_raw_syndrome_cover_verification.Frame00Part069
namespace TanukiP62.RawSyndromeCover.CertificateData
open CoordinateSwapEvaluation
set_option maxHeartbeats 0
set_option maxRecDepth 100000

theorem rawFrame00Block2240_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block2240=true := by decide +kernel
theorem rawFrame00Block2240_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block2240=true := adjacent_block_sound 0 (by decide) rawFrame00Block2240 rawFrame00Block2240_adjacent_checked
theorem rawFrame00Block2240_size_checked : (rawFrame00Block2240.size==256)=true := by decide +kernel
theorem rawFrame00Block2240_boundary_checked : decide (rawFrame00Block2239[rawFrame00Block2239.size-1]!.singletonWord < rawFrame00Block2240[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block2240_checked

theorem rawFrame00Block2241_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block2241=true := by decide +kernel
theorem rawFrame00Block2241_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block2241=true := adjacent_block_sound 0 (by decide) rawFrame00Block2241 rawFrame00Block2241_adjacent_checked
theorem rawFrame00Block2241_size_checked : (rawFrame00Block2241.size==256)=true := by decide +kernel
theorem rawFrame00Block2241_boundary_checked : decide (rawFrame00Block2240[rawFrame00Block2240.size-1]!.singletonWord < rawFrame00Block2241[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block2241_checked

theorem rawFrame00Block2242_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block2242=true := by decide +kernel
theorem rawFrame00Block2242_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block2242=true := adjacent_block_sound 0 (by decide) rawFrame00Block2242 rawFrame00Block2242_adjacent_checked
theorem rawFrame00Block2242_size_checked : (rawFrame00Block2242.size==256)=true := by decide +kernel
theorem rawFrame00Block2242_boundary_checked : decide (rawFrame00Block2241[rawFrame00Block2241.size-1]!.singletonWord < rawFrame00Block2242[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block2242_checked

theorem rawFrame00Block2243_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block2243=true := by decide +kernel
theorem rawFrame00Block2243_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block2243=true := adjacent_block_sound 0 (by decide) rawFrame00Block2243 rawFrame00Block2243_adjacent_checked
theorem rawFrame00Block2243_size_checked : (rawFrame00Block2243.size==256)=true := by decide +kernel
theorem rawFrame00Block2243_boundary_checked : decide (rawFrame00Block2242[rawFrame00Block2242.size-1]!.singletonWord < rawFrame00Block2243[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block2243_checked

theorem rawFrame00Block2244_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block2244=true := by decide +kernel
theorem rawFrame00Block2244_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block2244=true := adjacent_block_sound 0 (by decide) rawFrame00Block2244 rawFrame00Block2244_adjacent_checked
theorem rawFrame00Block2244_size_checked : (rawFrame00Block2244.size==256)=true := by decide +kernel
theorem rawFrame00Block2244_boundary_checked : decide (rawFrame00Block2243[rawFrame00Block2243.size-1]!.singletonWord < rawFrame00Block2244[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block2244_checked

theorem rawFrame00Block2245_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block2245=true := by decide +kernel
theorem rawFrame00Block2245_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block2245=true := adjacent_block_sound 0 (by decide) rawFrame00Block2245 rawFrame00Block2245_adjacent_checked
theorem rawFrame00Block2245_size_checked : (rawFrame00Block2245.size==256)=true := by decide +kernel
theorem rawFrame00Block2245_boundary_checked : decide (rawFrame00Block2244[rawFrame00Block2244.size-1]!.singletonWord < rawFrame00Block2245[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block2245_checked

theorem rawFrame00Block2246_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block2246=true := by decide +kernel
theorem rawFrame00Block2246_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block2246=true := adjacent_block_sound 0 (by decide) rawFrame00Block2246 rawFrame00Block2246_adjacent_checked
theorem rawFrame00Block2246_size_checked : (rawFrame00Block2246.size==256)=true := by decide +kernel
theorem rawFrame00Block2246_boundary_checked : decide (rawFrame00Block2245[rawFrame00Block2245.size-1]!.singletonWord < rawFrame00Block2246[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block2246_checked

theorem rawFrame00Block2247_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block2247=true := by decide +kernel
theorem rawFrame00Block2247_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block2247=true := adjacent_block_sound 0 (by decide) rawFrame00Block2247 rawFrame00Block2247_adjacent_checked
theorem rawFrame00Block2247_size_checked : (rawFrame00Block2247.size==256)=true := by decide +kernel
theorem rawFrame00Block2247_boundary_checked : decide (rawFrame00Block2246[rawFrame00Block2246.size-1]!.singletonWord < rawFrame00Block2247[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block2247_checked

theorem rawFrame00Block2248_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block2248=true := by decide +kernel
theorem rawFrame00Block2248_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block2248=true := adjacent_block_sound 0 (by decide) rawFrame00Block2248 rawFrame00Block2248_adjacent_checked
theorem rawFrame00Block2248_size_checked : (rawFrame00Block2248.size==256)=true := by decide +kernel
theorem rawFrame00Block2248_boundary_checked : decide (rawFrame00Block2247[rawFrame00Block2247.size-1]!.singletonWord < rawFrame00Block2248[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block2248_checked

theorem rawFrame00Block2249_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block2249=true := by decide +kernel
theorem rawFrame00Block2249_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block2249=true := adjacent_block_sound 0 (by decide) rawFrame00Block2249 rawFrame00Block2249_adjacent_checked
theorem rawFrame00Block2249_size_checked : (rawFrame00Block2249.size==256)=true := by decide +kernel
theorem rawFrame00Block2249_boundary_checked : decide (rawFrame00Block2248[rawFrame00Block2248.size-1]!.singletonWord < rawFrame00Block2249[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block2249_checked

theorem rawFrame00Block2250_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block2250=true := by decide +kernel
theorem rawFrame00Block2250_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block2250=true := adjacent_block_sound 0 (by decide) rawFrame00Block2250 rawFrame00Block2250_adjacent_checked
theorem rawFrame00Block2250_size_checked : (rawFrame00Block2250.size==256)=true := by decide +kernel
theorem rawFrame00Block2250_boundary_checked : decide (rawFrame00Block2249[rawFrame00Block2249.size-1]!.singletonWord < rawFrame00Block2250[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block2250_checked

theorem rawFrame00Block2251_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block2251=true := by decide +kernel
theorem rawFrame00Block2251_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block2251=true := adjacent_block_sound 0 (by decide) rawFrame00Block2251 rawFrame00Block2251_adjacent_checked
theorem rawFrame00Block2251_size_checked : (rawFrame00Block2251.size==256)=true := by decide +kernel
theorem rawFrame00Block2251_boundary_checked : decide (rawFrame00Block2250[rawFrame00Block2250.size-1]!.singletonWord < rawFrame00Block2251[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block2251_checked

theorem rawFrame00Block2252_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block2252=true := by decide +kernel
theorem rawFrame00Block2252_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block2252=true := adjacent_block_sound 0 (by decide) rawFrame00Block2252 rawFrame00Block2252_adjacent_checked
theorem rawFrame00Block2252_size_checked : (rawFrame00Block2252.size==256)=true := by decide +kernel
theorem rawFrame00Block2252_boundary_checked : decide (rawFrame00Block2251[rawFrame00Block2251.size-1]!.singletonWord < rawFrame00Block2252[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block2252_checked

theorem rawFrame00Block2253_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block2253=true := by decide +kernel
theorem rawFrame00Block2253_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block2253=true := adjacent_block_sound 0 (by decide) rawFrame00Block2253 rawFrame00Block2253_adjacent_checked
theorem rawFrame00Block2253_size_checked : (rawFrame00Block2253.size==256)=true := by decide +kernel
theorem rawFrame00Block2253_boundary_checked : decide (rawFrame00Block2252[rawFrame00Block2252.size-1]!.singletonWord < rawFrame00Block2253[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block2253_checked

theorem rawFrame00Block2254_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block2254=true := by decide +kernel
theorem rawFrame00Block2254_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block2254=true := adjacent_block_sound 0 (by decide) rawFrame00Block2254 rawFrame00Block2254_adjacent_checked
theorem rawFrame00Block2254_size_checked : (rawFrame00Block2254.size==256)=true := by decide +kernel
theorem rawFrame00Block2254_boundary_checked : decide (rawFrame00Block2253[rawFrame00Block2253.size-1]!.singletonWord < rawFrame00Block2254[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block2254_checked

theorem rawFrame00Block2255_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block2255=true := by decide +kernel
theorem rawFrame00Block2255_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block2255=true := adjacent_block_sound 0 (by decide) rawFrame00Block2255 rawFrame00Block2255_adjacent_checked
theorem rawFrame00Block2255_size_checked : (rawFrame00Block2255.size==256)=true := by decide +kernel
theorem rawFrame00Block2255_boundary_checked : decide (rawFrame00Block2254[rawFrame00Block2254.size-1]!.singletonWord < rawFrame00Block2255[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block2255_checked

theorem rawFrame00Block2256_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block2256=true := by decide +kernel
theorem rawFrame00Block2256_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block2256=true := adjacent_block_sound 0 (by decide) rawFrame00Block2256 rawFrame00Block2256_adjacent_checked
theorem rawFrame00Block2256_size_checked : (rawFrame00Block2256.size==256)=true := by decide +kernel
theorem rawFrame00Block2256_boundary_checked : decide (rawFrame00Block2255[rawFrame00Block2255.size-1]!.singletonWord < rawFrame00Block2256[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block2256_checked

theorem rawFrame00Block2257_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block2257=true := by decide +kernel
theorem rawFrame00Block2257_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block2257=true := adjacent_block_sound 0 (by decide) rawFrame00Block2257 rawFrame00Block2257_adjacent_checked
theorem rawFrame00Block2257_size_checked : (rawFrame00Block2257.size==256)=true := by decide +kernel
theorem rawFrame00Block2257_boundary_checked : decide (rawFrame00Block2256[rawFrame00Block2256.size-1]!.singletonWord < rawFrame00Block2257[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block2257_checked

theorem rawFrame00Block2258_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block2258=true := by decide +kernel
theorem rawFrame00Block2258_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block2258=true := adjacent_block_sound 0 (by decide) rawFrame00Block2258 rawFrame00Block2258_adjacent_checked
theorem rawFrame00Block2258_size_checked : (rawFrame00Block2258.size==256)=true := by decide +kernel
theorem rawFrame00Block2258_boundary_checked : decide (rawFrame00Block2257[rawFrame00Block2257.size-1]!.singletonWord < rawFrame00Block2258[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block2258_checked

theorem rawFrame00Block2259_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block2259=true := by decide +kernel
theorem rawFrame00Block2259_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block2259=true := adjacent_block_sound 0 (by decide) rawFrame00Block2259 rawFrame00Block2259_adjacent_checked
theorem rawFrame00Block2259_size_checked : (rawFrame00Block2259.size==256)=true := by decide +kernel
theorem rawFrame00Block2259_boundary_checked : decide (rawFrame00Block2258[rawFrame00Block2258.size-1]!.singletonWord < rawFrame00Block2259[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block2259_checked

theorem rawFrame00Block2260_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block2260=true := by decide +kernel
theorem rawFrame00Block2260_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block2260=true := adjacent_block_sound 0 (by decide) rawFrame00Block2260 rawFrame00Block2260_adjacent_checked
theorem rawFrame00Block2260_size_checked : (rawFrame00Block2260.size==256)=true := by decide +kernel
theorem rawFrame00Block2260_boundary_checked : decide (rawFrame00Block2259[rawFrame00Block2259.size-1]!.singletonWord < rawFrame00Block2260[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block2260_checked

theorem rawFrame00Block2261_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block2261=true := by decide +kernel
theorem rawFrame00Block2261_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block2261=true := adjacent_block_sound 0 (by decide) rawFrame00Block2261 rawFrame00Block2261_adjacent_checked
theorem rawFrame00Block2261_size_checked : (rawFrame00Block2261.size==256)=true := by decide +kernel
theorem rawFrame00Block2261_boundary_checked : decide (rawFrame00Block2260[rawFrame00Block2260.size-1]!.singletonWord < rawFrame00Block2261[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block2261_checked

theorem rawFrame00Block2262_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block2262=true := by decide +kernel
theorem rawFrame00Block2262_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block2262=true := adjacent_block_sound 0 (by decide) rawFrame00Block2262 rawFrame00Block2262_adjacent_checked
theorem rawFrame00Block2262_size_checked : (rawFrame00Block2262.size==256)=true := by decide +kernel
theorem rawFrame00Block2262_boundary_checked : decide (rawFrame00Block2261[rawFrame00Block2261.size-1]!.singletonWord < rawFrame00Block2262[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block2262_checked

theorem rawFrame00Block2263_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block2263=true := by decide +kernel
theorem rawFrame00Block2263_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block2263=true := adjacent_block_sound 0 (by decide) rawFrame00Block2263 rawFrame00Block2263_adjacent_checked
theorem rawFrame00Block2263_size_checked : (rawFrame00Block2263.size==256)=true := by decide +kernel
theorem rawFrame00Block2263_boundary_checked : decide (rawFrame00Block2262[rawFrame00Block2262.size-1]!.singletonWord < rawFrame00Block2263[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block2263_checked

theorem rawFrame00Block2264_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block2264=true := by decide +kernel
theorem rawFrame00Block2264_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block2264=true := adjacent_block_sound 0 (by decide) rawFrame00Block2264 rawFrame00Block2264_adjacent_checked
theorem rawFrame00Block2264_size_checked : (rawFrame00Block2264.size==256)=true := by decide +kernel
theorem rawFrame00Block2264_boundary_checked : decide (rawFrame00Block2263[rawFrame00Block2263.size-1]!.singletonWord < rawFrame00Block2264[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block2264_checked

theorem rawFrame00Block2265_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block2265=true := by decide +kernel
theorem rawFrame00Block2265_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block2265=true := adjacent_block_sound 0 (by decide) rawFrame00Block2265 rawFrame00Block2265_adjacent_checked
theorem rawFrame00Block2265_size_checked : (rawFrame00Block2265.size==256)=true := by decide +kernel
theorem rawFrame00Block2265_boundary_checked : decide (rawFrame00Block2264[rawFrame00Block2264.size-1]!.singletonWord < rawFrame00Block2265[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block2265_checked

theorem rawFrame00Block2266_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block2266=true := by decide +kernel
theorem rawFrame00Block2266_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block2266=true := adjacent_block_sound 0 (by decide) rawFrame00Block2266 rawFrame00Block2266_adjacent_checked
theorem rawFrame00Block2266_size_checked : (rawFrame00Block2266.size==256)=true := by decide +kernel
theorem rawFrame00Block2266_boundary_checked : decide (rawFrame00Block2265[rawFrame00Block2265.size-1]!.singletonWord < rawFrame00Block2266[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block2266_checked

theorem rawFrame00Block2267_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block2267=true := by decide +kernel
theorem rawFrame00Block2267_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block2267=true := adjacent_block_sound 0 (by decide) rawFrame00Block2267 rawFrame00Block2267_adjacent_checked
theorem rawFrame00Block2267_size_checked : (rawFrame00Block2267.size==256)=true := by decide +kernel
theorem rawFrame00Block2267_boundary_checked : decide (rawFrame00Block2266[rawFrame00Block2266.size-1]!.singletonWord < rawFrame00Block2267[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block2267_checked

theorem rawFrame00Block2268_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block2268=true := by decide +kernel
theorem rawFrame00Block2268_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block2268=true := adjacent_block_sound 0 (by decide) rawFrame00Block2268 rawFrame00Block2268_adjacent_checked
theorem rawFrame00Block2268_size_checked : (rawFrame00Block2268.size==256)=true := by decide +kernel
theorem rawFrame00Block2268_boundary_checked : decide (rawFrame00Block2267[rawFrame00Block2267.size-1]!.singletonWord < rawFrame00Block2268[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block2268_checked

theorem rawFrame00Block2269_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block2269=true := by decide +kernel
theorem rawFrame00Block2269_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block2269=true := adjacent_block_sound 0 (by decide) rawFrame00Block2269 rawFrame00Block2269_adjacent_checked
theorem rawFrame00Block2269_size_checked : (rawFrame00Block2269.size==256)=true := by decide +kernel
theorem rawFrame00Block2269_boundary_checked : decide (rawFrame00Block2268[rawFrame00Block2268.size-1]!.singletonWord < rawFrame00Block2269[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block2269_checked

theorem rawFrame00Block2270_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block2270=true := by decide +kernel
theorem rawFrame00Block2270_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block2270=true := adjacent_block_sound 0 (by decide) rawFrame00Block2270 rawFrame00Block2270_adjacent_checked
theorem rawFrame00Block2270_size_checked : (rawFrame00Block2270.size==256)=true := by decide +kernel
theorem rawFrame00Block2270_boundary_checked : decide (rawFrame00Block2269[rawFrame00Block2269.size-1]!.singletonWord < rawFrame00Block2270[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block2270_checked

theorem rawFrame00Block2271_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block2271=true := by decide +kernel
theorem rawFrame00Block2271_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block2271=true := adjacent_block_sound 0 (by decide) rawFrame00Block2271 rawFrame00Block2271_adjacent_checked
theorem rawFrame00Block2271_size_checked : (rawFrame00Block2271.size==256)=true := by decide +kernel
theorem rawFrame00Block2271_boundary_checked : decide (rawFrame00Block2270[rawFrame00Block2270.size-1]!.singletonWord < rawFrame00Block2271[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block2271_checked

end TanukiP62.RawSyndromeCover.CertificateData
