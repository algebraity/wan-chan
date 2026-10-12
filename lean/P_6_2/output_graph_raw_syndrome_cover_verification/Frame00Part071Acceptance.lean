import P_6_2.output_graph_raw_syndrome_cover_verification.Frame00Part071
import P_6_2.output_graph_raw_syndrome_cover_verification.Frames
import P_6_2.output_graph_raw_syndrome_cover_verification.NormalizedTargets
import P_6_2.output_graph_raw_syndrome_cover_verification.Checks
import P_6_2.output_graph_raw_syndrome_cover_verification.AdjacentListEvaluation
import P_6_2.output_graph_raw_syndrome_cover_verification.Frame00Part070
namespace TanukiP62.RawSyndromeCover.CertificateData
open CoordinateSwapEvaluation
set_option maxHeartbeats 0
set_option maxRecDepth 100000

theorem rawFrame00Block2272_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block2272=true := by decide +kernel
theorem rawFrame00Block2272_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block2272=true := adjacent_block_sound 0 (by decide) rawFrame00Block2272 rawFrame00Block2272_adjacent_checked
theorem rawFrame00Block2272_size_checked : (rawFrame00Block2272.size==256)=true := by decide +kernel
theorem rawFrame00Block2272_boundary_checked : decide (rawFrame00Block2271[rawFrame00Block2271.size-1]!.singletonWord < rawFrame00Block2272[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block2272_checked

theorem rawFrame00Block2273_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block2273=true := by decide +kernel
theorem rawFrame00Block2273_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block2273=true := adjacent_block_sound 0 (by decide) rawFrame00Block2273 rawFrame00Block2273_adjacent_checked
theorem rawFrame00Block2273_size_checked : (rawFrame00Block2273.size==256)=true := by decide +kernel
theorem rawFrame00Block2273_boundary_checked : decide (rawFrame00Block2272[rawFrame00Block2272.size-1]!.singletonWord < rawFrame00Block2273[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block2273_checked

theorem rawFrame00Block2274_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block2274=true := by decide +kernel
theorem rawFrame00Block2274_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block2274=true := adjacent_block_sound 0 (by decide) rawFrame00Block2274 rawFrame00Block2274_adjacent_checked
theorem rawFrame00Block2274_size_checked : (rawFrame00Block2274.size==256)=true := by decide +kernel
theorem rawFrame00Block2274_boundary_checked : decide (rawFrame00Block2273[rawFrame00Block2273.size-1]!.singletonWord < rawFrame00Block2274[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block2274_checked

theorem rawFrame00Block2275_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block2275=true := by decide +kernel
theorem rawFrame00Block2275_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block2275=true := adjacent_block_sound 0 (by decide) rawFrame00Block2275 rawFrame00Block2275_adjacent_checked
theorem rawFrame00Block2275_size_checked : (rawFrame00Block2275.size==256)=true := by decide +kernel
theorem rawFrame00Block2275_boundary_checked : decide (rawFrame00Block2274[rawFrame00Block2274.size-1]!.singletonWord < rawFrame00Block2275[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block2275_checked

theorem rawFrame00Block2276_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block2276=true := by decide +kernel
theorem rawFrame00Block2276_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block2276=true := adjacent_block_sound 0 (by decide) rawFrame00Block2276 rawFrame00Block2276_adjacent_checked
theorem rawFrame00Block2276_size_checked : (rawFrame00Block2276.size==256)=true := by decide +kernel
theorem rawFrame00Block2276_boundary_checked : decide (rawFrame00Block2275[rawFrame00Block2275.size-1]!.singletonWord < rawFrame00Block2276[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block2276_checked

theorem rawFrame00Block2277_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block2277=true := by decide +kernel
theorem rawFrame00Block2277_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block2277=true := adjacent_block_sound 0 (by decide) rawFrame00Block2277 rawFrame00Block2277_adjacent_checked
theorem rawFrame00Block2277_size_checked : (rawFrame00Block2277.size==256)=true := by decide +kernel
theorem rawFrame00Block2277_boundary_checked : decide (rawFrame00Block2276[rawFrame00Block2276.size-1]!.singletonWord < rawFrame00Block2277[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block2277_checked

theorem rawFrame00Block2278_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block2278=true := by decide +kernel
theorem rawFrame00Block2278_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block2278=true := adjacent_block_sound 0 (by decide) rawFrame00Block2278 rawFrame00Block2278_adjacent_checked
theorem rawFrame00Block2278_size_checked : (rawFrame00Block2278.size==256)=true := by decide +kernel
theorem rawFrame00Block2278_boundary_checked : decide (rawFrame00Block2277[rawFrame00Block2277.size-1]!.singletonWord < rawFrame00Block2278[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block2278_checked

theorem rawFrame00Block2279_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block2279=true := by decide +kernel
theorem rawFrame00Block2279_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block2279=true := adjacent_block_sound 0 (by decide) rawFrame00Block2279 rawFrame00Block2279_adjacent_checked
theorem rawFrame00Block2279_size_checked : (rawFrame00Block2279.size==256)=true := by decide +kernel
theorem rawFrame00Block2279_boundary_checked : decide (rawFrame00Block2278[rawFrame00Block2278.size-1]!.singletonWord < rawFrame00Block2279[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block2279_checked

theorem rawFrame00Block2280_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block2280=true := by decide +kernel
theorem rawFrame00Block2280_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block2280=true := adjacent_block_sound 0 (by decide) rawFrame00Block2280 rawFrame00Block2280_adjacent_checked
theorem rawFrame00Block2280_size_checked : (rawFrame00Block2280.size==256)=true := by decide +kernel
theorem rawFrame00Block2280_boundary_checked : decide (rawFrame00Block2279[rawFrame00Block2279.size-1]!.singletonWord < rawFrame00Block2280[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block2280_checked

theorem rawFrame00Block2281_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block2281=true := by decide +kernel
theorem rawFrame00Block2281_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block2281=true := adjacent_block_sound 0 (by decide) rawFrame00Block2281 rawFrame00Block2281_adjacent_checked
theorem rawFrame00Block2281_size_checked : (rawFrame00Block2281.size==256)=true := by decide +kernel
theorem rawFrame00Block2281_boundary_checked : decide (rawFrame00Block2280[rawFrame00Block2280.size-1]!.singletonWord < rawFrame00Block2281[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block2281_checked

theorem rawFrame00Block2282_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block2282=true := by decide +kernel
theorem rawFrame00Block2282_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block2282=true := adjacent_block_sound 0 (by decide) rawFrame00Block2282 rawFrame00Block2282_adjacent_checked
theorem rawFrame00Block2282_size_checked : (rawFrame00Block2282.size==256)=true := by decide +kernel
theorem rawFrame00Block2282_boundary_checked : decide (rawFrame00Block2281[rawFrame00Block2281.size-1]!.singletonWord < rawFrame00Block2282[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block2282_checked

theorem rawFrame00Block2283_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block2283=true := by decide +kernel
theorem rawFrame00Block2283_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block2283=true := adjacent_block_sound 0 (by decide) rawFrame00Block2283 rawFrame00Block2283_adjacent_checked
theorem rawFrame00Block2283_size_checked : (rawFrame00Block2283.size==256)=true := by decide +kernel
theorem rawFrame00Block2283_boundary_checked : decide (rawFrame00Block2282[rawFrame00Block2282.size-1]!.singletonWord < rawFrame00Block2283[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block2283_checked

theorem rawFrame00Block2284_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block2284=true := by decide +kernel
theorem rawFrame00Block2284_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block2284=true := adjacent_block_sound 0 (by decide) rawFrame00Block2284 rawFrame00Block2284_adjacent_checked
theorem rawFrame00Block2284_size_checked : (rawFrame00Block2284.size==256)=true := by decide +kernel
theorem rawFrame00Block2284_boundary_checked : decide (rawFrame00Block2283[rawFrame00Block2283.size-1]!.singletonWord < rawFrame00Block2284[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block2284_checked

theorem rawFrame00Block2285_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block2285=true := by decide +kernel
theorem rawFrame00Block2285_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block2285=true := adjacent_block_sound 0 (by decide) rawFrame00Block2285 rawFrame00Block2285_adjacent_checked
theorem rawFrame00Block2285_size_checked : (rawFrame00Block2285.size==256)=true := by decide +kernel
theorem rawFrame00Block2285_boundary_checked : decide (rawFrame00Block2284[rawFrame00Block2284.size-1]!.singletonWord < rawFrame00Block2285[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block2285_checked

theorem rawFrame00Block2286_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block2286=true := by decide +kernel
theorem rawFrame00Block2286_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block2286=true := adjacent_block_sound 0 (by decide) rawFrame00Block2286 rawFrame00Block2286_adjacent_checked
theorem rawFrame00Block2286_size_checked : (rawFrame00Block2286.size==256)=true := by decide +kernel
theorem rawFrame00Block2286_boundary_checked : decide (rawFrame00Block2285[rawFrame00Block2285.size-1]!.singletonWord < rawFrame00Block2286[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block2286_checked

theorem rawFrame00Block2287_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block2287=true := by decide +kernel
theorem rawFrame00Block2287_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block2287=true := adjacent_block_sound 0 (by decide) rawFrame00Block2287 rawFrame00Block2287_adjacent_checked
theorem rawFrame00Block2287_size_checked : (rawFrame00Block2287.size==256)=true := by decide +kernel
theorem rawFrame00Block2287_boundary_checked : decide (rawFrame00Block2286[rawFrame00Block2286.size-1]!.singletonWord < rawFrame00Block2287[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block2287_checked

theorem rawFrame00Block2288_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block2288=true := by decide +kernel
theorem rawFrame00Block2288_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block2288=true := adjacent_block_sound 0 (by decide) rawFrame00Block2288 rawFrame00Block2288_adjacent_checked
theorem rawFrame00Block2288_size_checked : (rawFrame00Block2288.size==256)=true := by decide +kernel
theorem rawFrame00Block2288_boundary_checked : decide (rawFrame00Block2287[rawFrame00Block2287.size-1]!.singletonWord < rawFrame00Block2288[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block2288_checked

theorem rawFrame00Block2289_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block2289=true := by decide +kernel
theorem rawFrame00Block2289_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block2289=true := adjacent_block_sound 0 (by decide) rawFrame00Block2289 rawFrame00Block2289_adjacent_checked
theorem rawFrame00Block2289_size_checked : (rawFrame00Block2289.size==256)=true := by decide +kernel
theorem rawFrame00Block2289_boundary_checked : decide (rawFrame00Block2288[rawFrame00Block2288.size-1]!.singletonWord < rawFrame00Block2289[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block2289_checked

theorem rawFrame00Block2290_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block2290=true := by decide +kernel
theorem rawFrame00Block2290_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block2290=true := adjacent_block_sound 0 (by decide) rawFrame00Block2290 rawFrame00Block2290_adjacent_checked
theorem rawFrame00Block2290_size_checked : (rawFrame00Block2290.size==256)=true := by decide +kernel
theorem rawFrame00Block2290_boundary_checked : decide (rawFrame00Block2289[rawFrame00Block2289.size-1]!.singletonWord < rawFrame00Block2290[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block2290_checked

theorem rawFrame00Block2291_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block2291=true := by decide +kernel
theorem rawFrame00Block2291_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block2291=true := adjacent_block_sound 0 (by decide) rawFrame00Block2291 rawFrame00Block2291_adjacent_checked
theorem rawFrame00Block2291_size_checked : (rawFrame00Block2291.size==256)=true := by decide +kernel
theorem rawFrame00Block2291_boundary_checked : decide (rawFrame00Block2290[rawFrame00Block2290.size-1]!.singletonWord < rawFrame00Block2291[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block2291_checked

theorem rawFrame00Block2292_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block2292=true := by decide +kernel
theorem rawFrame00Block2292_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block2292=true := adjacent_block_sound 0 (by decide) rawFrame00Block2292 rawFrame00Block2292_adjacent_checked
theorem rawFrame00Block2292_size_checked : (rawFrame00Block2292.size==256)=true := by decide +kernel
theorem rawFrame00Block2292_boundary_checked : decide (rawFrame00Block2291[rawFrame00Block2291.size-1]!.singletonWord < rawFrame00Block2292[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block2292_checked

theorem rawFrame00Block2293_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block2293=true := by decide +kernel
theorem rawFrame00Block2293_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block2293=true := adjacent_block_sound 0 (by decide) rawFrame00Block2293 rawFrame00Block2293_adjacent_checked
theorem rawFrame00Block2293_size_checked : (rawFrame00Block2293.size==256)=true := by decide +kernel
theorem rawFrame00Block2293_boundary_checked : decide (rawFrame00Block2292[rawFrame00Block2292.size-1]!.singletonWord < rawFrame00Block2293[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block2293_checked

theorem rawFrame00Block2294_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block2294=true := by decide +kernel
theorem rawFrame00Block2294_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block2294=true := adjacent_block_sound 0 (by decide) rawFrame00Block2294 rawFrame00Block2294_adjacent_checked
theorem rawFrame00Block2294_size_checked : (rawFrame00Block2294.size==256)=true := by decide +kernel
theorem rawFrame00Block2294_boundary_checked : decide (rawFrame00Block2293[rawFrame00Block2293.size-1]!.singletonWord < rawFrame00Block2294[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block2294_checked

theorem rawFrame00Block2295_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block2295=true := by decide +kernel
theorem rawFrame00Block2295_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block2295=true := adjacent_block_sound 0 (by decide) rawFrame00Block2295 rawFrame00Block2295_adjacent_checked
theorem rawFrame00Block2295_size_checked : (rawFrame00Block2295.size==256)=true := by decide +kernel
theorem rawFrame00Block2295_boundary_checked : decide (rawFrame00Block2294[rawFrame00Block2294.size-1]!.singletonWord < rawFrame00Block2295[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block2295_checked

theorem rawFrame00Block2296_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block2296=true := by decide +kernel
theorem rawFrame00Block2296_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block2296=true := adjacent_block_sound 0 (by decide) rawFrame00Block2296 rawFrame00Block2296_adjacent_checked
theorem rawFrame00Block2296_size_checked : (rawFrame00Block2296.size==256)=true := by decide +kernel
theorem rawFrame00Block2296_boundary_checked : decide (rawFrame00Block2295[rawFrame00Block2295.size-1]!.singletonWord < rawFrame00Block2296[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block2296_checked

theorem rawFrame00Block2297_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block2297=true := by decide +kernel
theorem rawFrame00Block2297_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block2297=true := adjacent_block_sound 0 (by decide) rawFrame00Block2297 rawFrame00Block2297_adjacent_checked
theorem rawFrame00Block2297_size_checked : (rawFrame00Block2297.size==256)=true := by decide +kernel
theorem rawFrame00Block2297_boundary_checked : decide (rawFrame00Block2296[rawFrame00Block2296.size-1]!.singletonWord < rawFrame00Block2297[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block2297_checked

theorem rawFrame00Block2298_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block2298=true := by decide +kernel
theorem rawFrame00Block2298_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block2298=true := adjacent_block_sound 0 (by decide) rawFrame00Block2298 rawFrame00Block2298_adjacent_checked
theorem rawFrame00Block2298_size_checked : (rawFrame00Block2298.size==256)=true := by decide +kernel
theorem rawFrame00Block2298_boundary_checked : decide (rawFrame00Block2297[rawFrame00Block2297.size-1]!.singletonWord < rawFrame00Block2298[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block2298_checked

theorem rawFrame00Block2299_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block2299=true := by decide +kernel
theorem rawFrame00Block2299_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block2299=true := adjacent_block_sound 0 (by decide) rawFrame00Block2299 rawFrame00Block2299_adjacent_checked
theorem rawFrame00Block2299_size_checked : (rawFrame00Block2299.size==256)=true := by decide +kernel
theorem rawFrame00Block2299_boundary_checked : decide (rawFrame00Block2298[rawFrame00Block2298.size-1]!.singletonWord < rawFrame00Block2299[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block2299_checked

theorem rawFrame00Block2300_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block2300=true := by decide +kernel
theorem rawFrame00Block2300_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block2300=true := adjacent_block_sound 0 (by decide) rawFrame00Block2300 rawFrame00Block2300_adjacent_checked
theorem rawFrame00Block2300_size_checked : (rawFrame00Block2300.size==256)=true := by decide +kernel
theorem rawFrame00Block2300_boundary_checked : decide (rawFrame00Block2299[rawFrame00Block2299.size-1]!.singletonWord < rawFrame00Block2300[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block2300_checked

theorem rawFrame00Block2301_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block2301=true := by decide +kernel
theorem rawFrame00Block2301_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block2301=true := adjacent_block_sound 0 (by decide) rawFrame00Block2301 rawFrame00Block2301_adjacent_checked
theorem rawFrame00Block2301_size_checked : (rawFrame00Block2301.size==256)=true := by decide +kernel
theorem rawFrame00Block2301_boundary_checked : decide (rawFrame00Block2300[rawFrame00Block2300.size-1]!.singletonWord < rawFrame00Block2301[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block2301_checked

theorem rawFrame00Block2302_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block2302=true := by decide +kernel
theorem rawFrame00Block2302_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block2302=true := adjacent_block_sound 0 (by decide) rawFrame00Block2302 rawFrame00Block2302_adjacent_checked
theorem rawFrame00Block2302_size_checked : (rawFrame00Block2302.size==256)=true := by decide +kernel
theorem rawFrame00Block2302_boundary_checked : decide (rawFrame00Block2301[rawFrame00Block2301.size-1]!.singletonWord < rawFrame00Block2302[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block2302_checked

theorem rawFrame00Block2303_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block2303=true := by decide +kernel
theorem rawFrame00Block2303_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block2303=true := adjacent_block_sound 0 (by decide) rawFrame00Block2303 rawFrame00Block2303_adjacent_checked
theorem rawFrame00Block2303_size_checked : (rawFrame00Block2303.size==256)=true := by decide +kernel
theorem rawFrame00Block2303_boundary_checked : decide (rawFrame00Block2302[rawFrame00Block2302.size-1]!.singletonWord < rawFrame00Block2303[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block2303_checked

end TanukiP62.RawSyndromeCover.CertificateData
