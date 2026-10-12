import P_6_2.output_graph_raw_syndrome_cover_verification.Frame00Part072
import P_6_2.output_graph_raw_syndrome_cover_verification.Frames
import P_6_2.output_graph_raw_syndrome_cover_verification.NormalizedTargets
import P_6_2.output_graph_raw_syndrome_cover_verification.Checks
import P_6_2.output_graph_raw_syndrome_cover_verification.AdjacentListEvaluation
import P_6_2.output_graph_raw_syndrome_cover_verification.Frame00Part071
namespace TanukiP62.RawSyndromeCover.CertificateData
open CoordinateSwapEvaluation
set_option maxHeartbeats 0
set_option maxRecDepth 100000

theorem rawFrame00Block2304_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block2304=true := by decide +kernel
theorem rawFrame00Block2304_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block2304=true := adjacent_block_sound 0 (by decide) rawFrame00Block2304 rawFrame00Block2304_adjacent_checked
theorem rawFrame00Block2304_size_checked : (rawFrame00Block2304.size==256)=true := by decide +kernel
theorem rawFrame00Block2304_boundary_checked : decide (rawFrame00Block2303[rawFrame00Block2303.size-1]!.singletonWord < rawFrame00Block2304[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block2304_checked

theorem rawFrame00Block2305_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block2305=true := by decide +kernel
theorem rawFrame00Block2305_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block2305=true := adjacent_block_sound 0 (by decide) rawFrame00Block2305 rawFrame00Block2305_adjacent_checked
theorem rawFrame00Block2305_size_checked : (rawFrame00Block2305.size==256)=true := by decide +kernel
theorem rawFrame00Block2305_boundary_checked : decide (rawFrame00Block2304[rawFrame00Block2304.size-1]!.singletonWord < rawFrame00Block2305[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block2305_checked

theorem rawFrame00Block2306_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block2306=true := by decide +kernel
theorem rawFrame00Block2306_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block2306=true := adjacent_block_sound 0 (by decide) rawFrame00Block2306 rawFrame00Block2306_adjacent_checked
theorem rawFrame00Block2306_size_checked : (rawFrame00Block2306.size==256)=true := by decide +kernel
theorem rawFrame00Block2306_boundary_checked : decide (rawFrame00Block2305[rawFrame00Block2305.size-1]!.singletonWord < rawFrame00Block2306[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block2306_checked

theorem rawFrame00Block2307_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block2307=true := by decide +kernel
theorem rawFrame00Block2307_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block2307=true := adjacent_block_sound 0 (by decide) rawFrame00Block2307 rawFrame00Block2307_adjacent_checked
theorem rawFrame00Block2307_size_checked : (rawFrame00Block2307.size==256)=true := by decide +kernel
theorem rawFrame00Block2307_boundary_checked : decide (rawFrame00Block2306[rawFrame00Block2306.size-1]!.singletonWord < rawFrame00Block2307[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block2307_checked

theorem rawFrame00Block2308_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block2308=true := by decide +kernel
theorem rawFrame00Block2308_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block2308=true := adjacent_block_sound 0 (by decide) rawFrame00Block2308 rawFrame00Block2308_adjacent_checked
theorem rawFrame00Block2308_size_checked : (rawFrame00Block2308.size==256)=true := by decide +kernel
theorem rawFrame00Block2308_boundary_checked : decide (rawFrame00Block2307[rawFrame00Block2307.size-1]!.singletonWord < rawFrame00Block2308[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block2308_checked

theorem rawFrame00Block2309_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block2309=true := by decide +kernel
theorem rawFrame00Block2309_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block2309=true := adjacent_block_sound 0 (by decide) rawFrame00Block2309 rawFrame00Block2309_adjacent_checked
theorem rawFrame00Block2309_size_checked : (rawFrame00Block2309.size==256)=true := by decide +kernel
theorem rawFrame00Block2309_boundary_checked : decide (rawFrame00Block2308[rawFrame00Block2308.size-1]!.singletonWord < rawFrame00Block2309[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block2309_checked

theorem rawFrame00Block2310_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block2310=true := by decide +kernel
theorem rawFrame00Block2310_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block2310=true := adjacent_block_sound 0 (by decide) rawFrame00Block2310 rawFrame00Block2310_adjacent_checked
theorem rawFrame00Block2310_size_checked : (rawFrame00Block2310.size==256)=true := by decide +kernel
theorem rawFrame00Block2310_boundary_checked : decide (rawFrame00Block2309[rawFrame00Block2309.size-1]!.singletonWord < rawFrame00Block2310[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block2310_checked

theorem rawFrame00Block2311_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block2311=true := by decide +kernel
theorem rawFrame00Block2311_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block2311=true := adjacent_block_sound 0 (by decide) rawFrame00Block2311 rawFrame00Block2311_adjacent_checked
theorem rawFrame00Block2311_size_checked : (rawFrame00Block2311.size==256)=true := by decide +kernel
theorem rawFrame00Block2311_boundary_checked : decide (rawFrame00Block2310[rawFrame00Block2310.size-1]!.singletonWord < rawFrame00Block2311[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block2311_checked

theorem rawFrame00Block2312_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block2312=true := by decide +kernel
theorem rawFrame00Block2312_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block2312=true := adjacent_block_sound 0 (by decide) rawFrame00Block2312 rawFrame00Block2312_adjacent_checked
theorem rawFrame00Block2312_size_checked : (rawFrame00Block2312.size==256)=true := by decide +kernel
theorem rawFrame00Block2312_boundary_checked : decide (rawFrame00Block2311[rawFrame00Block2311.size-1]!.singletonWord < rawFrame00Block2312[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block2312_checked

theorem rawFrame00Block2313_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block2313=true := by decide +kernel
theorem rawFrame00Block2313_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block2313=true := adjacent_block_sound 0 (by decide) rawFrame00Block2313 rawFrame00Block2313_adjacent_checked
theorem rawFrame00Block2313_size_checked : (rawFrame00Block2313.size==256)=true := by decide +kernel
theorem rawFrame00Block2313_boundary_checked : decide (rawFrame00Block2312[rawFrame00Block2312.size-1]!.singletonWord < rawFrame00Block2313[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block2313_checked

theorem rawFrame00Block2314_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block2314=true := by decide +kernel
theorem rawFrame00Block2314_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block2314=true := adjacent_block_sound 0 (by decide) rawFrame00Block2314 rawFrame00Block2314_adjacent_checked
theorem rawFrame00Block2314_size_checked : (rawFrame00Block2314.size==256)=true := by decide +kernel
theorem rawFrame00Block2314_boundary_checked : decide (rawFrame00Block2313[rawFrame00Block2313.size-1]!.singletonWord < rawFrame00Block2314[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block2314_checked

theorem rawFrame00Block2315_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block2315=true := by decide +kernel
theorem rawFrame00Block2315_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block2315=true := adjacent_block_sound 0 (by decide) rawFrame00Block2315 rawFrame00Block2315_adjacent_checked
theorem rawFrame00Block2315_size_checked : (rawFrame00Block2315.size==256)=true := by decide +kernel
theorem rawFrame00Block2315_boundary_checked : decide (rawFrame00Block2314[rawFrame00Block2314.size-1]!.singletonWord < rawFrame00Block2315[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block2315_checked

theorem rawFrame00Block2316_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block2316=true := by decide +kernel
theorem rawFrame00Block2316_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block2316=true := adjacent_block_sound 0 (by decide) rawFrame00Block2316 rawFrame00Block2316_adjacent_checked
theorem rawFrame00Block2316_size_checked : (rawFrame00Block2316.size==256)=true := by decide +kernel
theorem rawFrame00Block2316_boundary_checked : decide (rawFrame00Block2315[rawFrame00Block2315.size-1]!.singletonWord < rawFrame00Block2316[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block2316_checked

theorem rawFrame00Block2317_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block2317=true := by decide +kernel
theorem rawFrame00Block2317_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block2317=true := adjacent_block_sound 0 (by decide) rawFrame00Block2317 rawFrame00Block2317_adjacent_checked
theorem rawFrame00Block2317_size_checked : (rawFrame00Block2317.size==256)=true := by decide +kernel
theorem rawFrame00Block2317_boundary_checked : decide (rawFrame00Block2316[rawFrame00Block2316.size-1]!.singletonWord < rawFrame00Block2317[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block2317_checked

theorem rawFrame00Block2318_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block2318=true := by decide +kernel
theorem rawFrame00Block2318_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block2318=true := adjacent_block_sound 0 (by decide) rawFrame00Block2318 rawFrame00Block2318_adjacent_checked
theorem rawFrame00Block2318_size_checked : (rawFrame00Block2318.size==256)=true := by decide +kernel
theorem rawFrame00Block2318_boundary_checked : decide (rawFrame00Block2317[rawFrame00Block2317.size-1]!.singletonWord < rawFrame00Block2318[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block2318_checked

theorem rawFrame00Block2319_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block2319=true := by decide +kernel
theorem rawFrame00Block2319_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block2319=true := adjacent_block_sound 0 (by decide) rawFrame00Block2319 rawFrame00Block2319_adjacent_checked
theorem rawFrame00Block2319_size_checked : (rawFrame00Block2319.size==256)=true := by decide +kernel
theorem rawFrame00Block2319_boundary_checked : decide (rawFrame00Block2318[rawFrame00Block2318.size-1]!.singletonWord < rawFrame00Block2319[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block2319_checked

theorem rawFrame00Block2320_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block2320=true := by decide +kernel
theorem rawFrame00Block2320_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block2320=true := adjacent_block_sound 0 (by decide) rawFrame00Block2320 rawFrame00Block2320_adjacent_checked
theorem rawFrame00Block2320_size_checked : (rawFrame00Block2320.size==256)=true := by decide +kernel
theorem rawFrame00Block2320_boundary_checked : decide (rawFrame00Block2319[rawFrame00Block2319.size-1]!.singletonWord < rawFrame00Block2320[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block2320_checked

theorem rawFrame00Block2321_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block2321=true := by decide +kernel
theorem rawFrame00Block2321_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block2321=true := adjacent_block_sound 0 (by decide) rawFrame00Block2321 rawFrame00Block2321_adjacent_checked
theorem rawFrame00Block2321_size_checked : (rawFrame00Block2321.size==256)=true := by decide +kernel
theorem rawFrame00Block2321_boundary_checked : decide (rawFrame00Block2320[rawFrame00Block2320.size-1]!.singletonWord < rawFrame00Block2321[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block2321_checked

theorem rawFrame00Block2322_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block2322=true := by decide +kernel
theorem rawFrame00Block2322_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block2322=true := adjacent_block_sound 0 (by decide) rawFrame00Block2322 rawFrame00Block2322_adjacent_checked
theorem rawFrame00Block2322_size_checked : (rawFrame00Block2322.size==256)=true := by decide +kernel
theorem rawFrame00Block2322_boundary_checked : decide (rawFrame00Block2321[rawFrame00Block2321.size-1]!.singletonWord < rawFrame00Block2322[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block2322_checked

theorem rawFrame00Block2323_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block2323=true := by decide +kernel
theorem rawFrame00Block2323_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block2323=true := adjacent_block_sound 0 (by decide) rawFrame00Block2323 rawFrame00Block2323_adjacent_checked
theorem rawFrame00Block2323_size_checked : (rawFrame00Block2323.size==256)=true := by decide +kernel
theorem rawFrame00Block2323_boundary_checked : decide (rawFrame00Block2322[rawFrame00Block2322.size-1]!.singletonWord < rawFrame00Block2323[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block2323_checked

theorem rawFrame00Block2324_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block2324=true := by decide +kernel
theorem rawFrame00Block2324_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block2324=true := adjacent_block_sound 0 (by decide) rawFrame00Block2324 rawFrame00Block2324_adjacent_checked
theorem rawFrame00Block2324_size_checked : (rawFrame00Block2324.size==256)=true := by decide +kernel
theorem rawFrame00Block2324_boundary_checked : decide (rawFrame00Block2323[rawFrame00Block2323.size-1]!.singletonWord < rawFrame00Block2324[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block2324_checked

theorem rawFrame00Block2325_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block2325=true := by decide +kernel
theorem rawFrame00Block2325_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block2325=true := adjacent_block_sound 0 (by decide) rawFrame00Block2325 rawFrame00Block2325_adjacent_checked
theorem rawFrame00Block2325_size_checked : (rawFrame00Block2325.size==256)=true := by decide +kernel
theorem rawFrame00Block2325_boundary_checked : decide (rawFrame00Block2324[rawFrame00Block2324.size-1]!.singletonWord < rawFrame00Block2325[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block2325_checked

theorem rawFrame00Block2326_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block2326=true := by decide +kernel
theorem rawFrame00Block2326_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block2326=true := adjacent_block_sound 0 (by decide) rawFrame00Block2326 rawFrame00Block2326_adjacent_checked
theorem rawFrame00Block2326_size_checked : (rawFrame00Block2326.size==256)=true := by decide +kernel
theorem rawFrame00Block2326_boundary_checked : decide (rawFrame00Block2325[rawFrame00Block2325.size-1]!.singletonWord < rawFrame00Block2326[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block2326_checked

theorem rawFrame00Block2327_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block2327=true := by decide +kernel
theorem rawFrame00Block2327_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block2327=true := adjacent_block_sound 0 (by decide) rawFrame00Block2327 rawFrame00Block2327_adjacent_checked
theorem rawFrame00Block2327_size_checked : (rawFrame00Block2327.size==256)=true := by decide +kernel
theorem rawFrame00Block2327_boundary_checked : decide (rawFrame00Block2326[rawFrame00Block2326.size-1]!.singletonWord < rawFrame00Block2327[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block2327_checked

theorem rawFrame00Block2328_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block2328=true := by decide +kernel
theorem rawFrame00Block2328_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block2328=true := adjacent_block_sound 0 (by decide) rawFrame00Block2328 rawFrame00Block2328_adjacent_checked
theorem rawFrame00Block2328_size_checked : (rawFrame00Block2328.size==256)=true := by decide +kernel
theorem rawFrame00Block2328_boundary_checked : decide (rawFrame00Block2327[rawFrame00Block2327.size-1]!.singletonWord < rawFrame00Block2328[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block2328_checked

theorem rawFrame00Block2329_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block2329=true := by decide +kernel
theorem rawFrame00Block2329_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block2329=true := adjacent_block_sound 0 (by decide) rawFrame00Block2329 rawFrame00Block2329_adjacent_checked
theorem rawFrame00Block2329_size_checked : (rawFrame00Block2329.size==256)=true := by decide +kernel
theorem rawFrame00Block2329_boundary_checked : decide (rawFrame00Block2328[rawFrame00Block2328.size-1]!.singletonWord < rawFrame00Block2329[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block2329_checked

theorem rawFrame00Block2330_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block2330=true := by decide +kernel
theorem rawFrame00Block2330_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block2330=true := adjacent_block_sound 0 (by decide) rawFrame00Block2330 rawFrame00Block2330_adjacent_checked
theorem rawFrame00Block2330_size_checked : (rawFrame00Block2330.size==256)=true := by decide +kernel
theorem rawFrame00Block2330_boundary_checked : decide (rawFrame00Block2329[rawFrame00Block2329.size-1]!.singletonWord < rawFrame00Block2330[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block2330_checked

theorem rawFrame00Block2331_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block2331=true := by decide +kernel
theorem rawFrame00Block2331_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block2331=true := adjacent_block_sound 0 (by decide) rawFrame00Block2331 rawFrame00Block2331_adjacent_checked
theorem rawFrame00Block2331_size_checked : (rawFrame00Block2331.size==256)=true := by decide +kernel
theorem rawFrame00Block2331_boundary_checked : decide (rawFrame00Block2330[rawFrame00Block2330.size-1]!.singletonWord < rawFrame00Block2331[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block2331_checked

theorem rawFrame00Block2332_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block2332=true := by decide +kernel
theorem rawFrame00Block2332_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block2332=true := adjacent_block_sound 0 (by decide) rawFrame00Block2332 rawFrame00Block2332_adjacent_checked
theorem rawFrame00Block2332_size_checked : (rawFrame00Block2332.size==256)=true := by decide +kernel
theorem rawFrame00Block2332_boundary_checked : decide (rawFrame00Block2331[rawFrame00Block2331.size-1]!.singletonWord < rawFrame00Block2332[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block2332_checked

theorem rawFrame00Block2333_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block2333=true := by decide +kernel
theorem rawFrame00Block2333_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block2333=true := adjacent_block_sound 0 (by decide) rawFrame00Block2333 rawFrame00Block2333_adjacent_checked
theorem rawFrame00Block2333_size_checked : (rawFrame00Block2333.size==256)=true := by decide +kernel
theorem rawFrame00Block2333_boundary_checked : decide (rawFrame00Block2332[rawFrame00Block2332.size-1]!.singletonWord < rawFrame00Block2333[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block2333_checked

theorem rawFrame00Block2334_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block2334=true := by decide +kernel
theorem rawFrame00Block2334_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block2334=true := adjacent_block_sound 0 (by decide) rawFrame00Block2334 rawFrame00Block2334_adjacent_checked
theorem rawFrame00Block2334_size_checked : (rawFrame00Block2334.size==256)=true := by decide +kernel
theorem rawFrame00Block2334_boundary_checked : decide (rawFrame00Block2333[rawFrame00Block2333.size-1]!.singletonWord < rawFrame00Block2334[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block2334_checked

theorem rawFrame00Block2335_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block2335=true := by decide +kernel
theorem rawFrame00Block2335_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block2335=true := adjacent_block_sound 0 (by decide) rawFrame00Block2335 rawFrame00Block2335_adjacent_checked
theorem rawFrame00Block2335_size_checked : (rawFrame00Block2335.size==256)=true := by decide +kernel
theorem rawFrame00Block2335_boundary_checked : decide (rawFrame00Block2334[rawFrame00Block2334.size-1]!.singletonWord < rawFrame00Block2335[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block2335_checked

end TanukiP62.RawSyndromeCover.CertificateData
