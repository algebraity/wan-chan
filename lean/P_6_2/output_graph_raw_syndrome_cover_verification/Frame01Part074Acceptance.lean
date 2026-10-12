import P_6_2.output_graph_raw_syndrome_cover_verification.Frame01Part074
import P_6_2.output_graph_raw_syndrome_cover_verification.Frames
import P_6_2.output_graph_raw_syndrome_cover_verification.NormalizedTargets
import P_6_2.output_graph_raw_syndrome_cover_verification.Checks
import P_6_2.output_graph_raw_syndrome_cover_verification.AdjacentListEvaluation
import P_6_2.output_graph_raw_syndrome_cover_verification.Frame01Part073
namespace TanukiP62.RawSyndromeCover.CertificateData
open CoordinateSwapEvaluation
set_option maxHeartbeats 0
set_option maxRecDepth 100000

theorem rawFrame01Block2368_adjacent_checked : adjacentBlockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) (familyProgram 1) rawFrame01Block2368=true := by decide +kernel
theorem rawFrame01Block2368_checked : blockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) rawFrame01Block2368=true := adjacent_block_sound 1 (by decide) rawFrame01Block2368 rawFrame01Block2368_adjacent_checked
theorem rawFrame01Block2368_size_checked : (rawFrame01Block2368.size==256)=true := by decide +kernel
theorem rawFrame01Block2368_boundary_checked : decide (rawFrame01Block2367[rawFrame01Block2367.size-1]!.singletonWord < rawFrame01Block2368[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame01Block2368_checked

theorem rawFrame01Block2369_adjacent_checked : adjacentBlockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) (familyProgram 1) rawFrame01Block2369=true := by decide +kernel
theorem rawFrame01Block2369_checked : blockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) rawFrame01Block2369=true := adjacent_block_sound 1 (by decide) rawFrame01Block2369 rawFrame01Block2369_adjacent_checked
theorem rawFrame01Block2369_size_checked : (rawFrame01Block2369.size==256)=true := by decide +kernel
theorem rawFrame01Block2369_boundary_checked : decide (rawFrame01Block2368[rawFrame01Block2368.size-1]!.singletonWord < rawFrame01Block2369[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame01Block2369_checked

theorem rawFrame01Block2370_adjacent_checked : adjacentBlockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) (familyProgram 1) rawFrame01Block2370=true := by decide +kernel
theorem rawFrame01Block2370_checked : blockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) rawFrame01Block2370=true := adjacent_block_sound 1 (by decide) rawFrame01Block2370 rawFrame01Block2370_adjacent_checked
theorem rawFrame01Block2370_size_checked : (rawFrame01Block2370.size==256)=true := by decide +kernel
theorem rawFrame01Block2370_boundary_checked : decide (rawFrame01Block2369[rawFrame01Block2369.size-1]!.singletonWord < rawFrame01Block2370[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame01Block2370_checked

theorem rawFrame01Block2371_adjacent_checked : adjacentBlockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) (familyProgram 1) rawFrame01Block2371=true := by decide +kernel
theorem rawFrame01Block2371_checked : blockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) rawFrame01Block2371=true := adjacent_block_sound 1 (by decide) rawFrame01Block2371 rawFrame01Block2371_adjacent_checked
theorem rawFrame01Block2371_size_checked : (rawFrame01Block2371.size==256)=true := by decide +kernel
theorem rawFrame01Block2371_boundary_checked : decide (rawFrame01Block2370[rawFrame01Block2370.size-1]!.singletonWord < rawFrame01Block2371[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame01Block2371_checked

theorem rawFrame01Block2372_adjacent_checked : adjacentBlockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) (familyProgram 1) rawFrame01Block2372=true := by decide +kernel
theorem rawFrame01Block2372_checked : blockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) rawFrame01Block2372=true := adjacent_block_sound 1 (by decide) rawFrame01Block2372 rawFrame01Block2372_adjacent_checked
theorem rawFrame01Block2372_size_checked : (rawFrame01Block2372.size==256)=true := by decide +kernel
theorem rawFrame01Block2372_boundary_checked : decide (rawFrame01Block2371[rawFrame01Block2371.size-1]!.singletonWord < rawFrame01Block2372[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame01Block2372_checked

theorem rawFrame01Block2373_adjacent_checked : adjacentBlockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) (familyProgram 1) rawFrame01Block2373=true := by decide +kernel
theorem rawFrame01Block2373_checked : blockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) rawFrame01Block2373=true := adjacent_block_sound 1 (by decide) rawFrame01Block2373 rawFrame01Block2373_adjacent_checked
theorem rawFrame01Block2373_size_checked : (rawFrame01Block2373.size==256)=true := by decide +kernel
theorem rawFrame01Block2373_boundary_checked : decide (rawFrame01Block2372[rawFrame01Block2372.size-1]!.singletonWord < rawFrame01Block2373[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame01Block2373_checked

theorem rawFrame01Block2374_adjacent_checked : adjacentBlockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) (familyProgram 1) rawFrame01Block2374=true := by decide +kernel
theorem rawFrame01Block2374_checked : blockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) rawFrame01Block2374=true := adjacent_block_sound 1 (by decide) rawFrame01Block2374 rawFrame01Block2374_adjacent_checked
theorem rawFrame01Block2374_size_checked : (rawFrame01Block2374.size==256)=true := by decide +kernel
theorem rawFrame01Block2374_boundary_checked : decide (rawFrame01Block2373[rawFrame01Block2373.size-1]!.singletonWord < rawFrame01Block2374[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame01Block2374_checked

theorem rawFrame01Block2375_adjacent_checked : adjacentBlockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) (familyProgram 1) rawFrame01Block2375=true := by decide +kernel
theorem rawFrame01Block2375_checked : blockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) rawFrame01Block2375=true := adjacent_block_sound 1 (by decide) rawFrame01Block2375 rawFrame01Block2375_adjacent_checked
theorem rawFrame01Block2375_size_checked : (rawFrame01Block2375.size==256)=true := by decide +kernel
theorem rawFrame01Block2375_boundary_checked : decide (rawFrame01Block2374[rawFrame01Block2374.size-1]!.singletonWord < rawFrame01Block2375[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame01Block2375_checked

theorem rawFrame01Block2376_adjacent_checked : adjacentBlockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) (familyProgram 1) rawFrame01Block2376=true := by decide +kernel
theorem rawFrame01Block2376_checked : blockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) rawFrame01Block2376=true := adjacent_block_sound 1 (by decide) rawFrame01Block2376 rawFrame01Block2376_adjacent_checked
theorem rawFrame01Block2376_size_checked : (rawFrame01Block2376.size==256)=true := by decide +kernel
theorem rawFrame01Block2376_boundary_checked : decide (rawFrame01Block2375[rawFrame01Block2375.size-1]!.singletonWord < rawFrame01Block2376[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame01Block2376_checked

theorem rawFrame01Block2377_adjacent_checked : adjacentBlockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) (familyProgram 1) rawFrame01Block2377=true := by decide +kernel
theorem rawFrame01Block2377_checked : blockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) rawFrame01Block2377=true := adjacent_block_sound 1 (by decide) rawFrame01Block2377 rawFrame01Block2377_adjacent_checked
theorem rawFrame01Block2377_size_checked : (rawFrame01Block2377.size==256)=true := by decide +kernel
theorem rawFrame01Block2377_boundary_checked : decide (rawFrame01Block2376[rawFrame01Block2376.size-1]!.singletonWord < rawFrame01Block2377[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame01Block2377_checked

theorem rawFrame01Block2378_adjacent_checked : adjacentBlockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) (familyProgram 1) rawFrame01Block2378=true := by decide +kernel
theorem rawFrame01Block2378_checked : blockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) rawFrame01Block2378=true := adjacent_block_sound 1 (by decide) rawFrame01Block2378 rawFrame01Block2378_adjacent_checked
theorem rawFrame01Block2378_size_checked : (rawFrame01Block2378.size==256)=true := by decide +kernel
theorem rawFrame01Block2378_boundary_checked : decide (rawFrame01Block2377[rawFrame01Block2377.size-1]!.singletonWord < rawFrame01Block2378[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame01Block2378_checked

theorem rawFrame01Block2379_adjacent_checked : adjacentBlockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) (familyProgram 1) rawFrame01Block2379=true := by decide +kernel
theorem rawFrame01Block2379_checked : blockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) rawFrame01Block2379=true := adjacent_block_sound 1 (by decide) rawFrame01Block2379 rawFrame01Block2379_adjacent_checked
theorem rawFrame01Block2379_size_checked : (rawFrame01Block2379.size==256)=true := by decide +kernel
theorem rawFrame01Block2379_boundary_checked : decide (rawFrame01Block2378[rawFrame01Block2378.size-1]!.singletonWord < rawFrame01Block2379[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame01Block2379_checked

theorem rawFrame01Block2380_adjacent_checked : adjacentBlockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) (familyProgram 1) rawFrame01Block2380=true := by decide +kernel
theorem rawFrame01Block2380_checked : blockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) rawFrame01Block2380=true := adjacent_block_sound 1 (by decide) rawFrame01Block2380 rawFrame01Block2380_adjacent_checked
theorem rawFrame01Block2380_size_checked : (rawFrame01Block2380.size==256)=true := by decide +kernel
theorem rawFrame01Block2380_boundary_checked : decide (rawFrame01Block2379[rawFrame01Block2379.size-1]!.singletonWord < rawFrame01Block2380[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame01Block2380_checked

theorem rawFrame01Block2381_adjacent_checked : adjacentBlockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) (familyProgram 1) rawFrame01Block2381=true := by decide +kernel
theorem rawFrame01Block2381_checked : blockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) rawFrame01Block2381=true := adjacent_block_sound 1 (by decide) rawFrame01Block2381 rawFrame01Block2381_adjacent_checked
theorem rawFrame01Block2381_size_checked : (rawFrame01Block2381.size==256)=true := by decide +kernel
theorem rawFrame01Block2381_boundary_checked : decide (rawFrame01Block2380[rawFrame01Block2380.size-1]!.singletonWord < rawFrame01Block2381[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame01Block2381_checked

theorem rawFrame01Block2382_adjacent_checked : adjacentBlockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) (familyProgram 1) rawFrame01Block2382=true := by decide +kernel
theorem rawFrame01Block2382_checked : blockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) rawFrame01Block2382=true := adjacent_block_sound 1 (by decide) rawFrame01Block2382 rawFrame01Block2382_adjacent_checked
theorem rawFrame01Block2382_size_checked : (rawFrame01Block2382.size==256)=true := by decide +kernel
theorem rawFrame01Block2382_boundary_checked : decide (rawFrame01Block2381[rawFrame01Block2381.size-1]!.singletonWord < rawFrame01Block2382[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame01Block2382_checked

theorem rawFrame01Block2383_adjacent_checked : adjacentBlockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) (familyProgram 1) rawFrame01Block2383=true := by decide +kernel
theorem rawFrame01Block2383_checked : blockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) rawFrame01Block2383=true := adjacent_block_sound 1 (by decide) rawFrame01Block2383 rawFrame01Block2383_adjacent_checked
theorem rawFrame01Block2383_size_checked : (rawFrame01Block2383.size==256)=true := by decide +kernel
theorem rawFrame01Block2383_boundary_checked : decide (rawFrame01Block2382[rawFrame01Block2382.size-1]!.singletonWord < rawFrame01Block2383[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame01Block2383_checked

theorem rawFrame01Block2384_adjacent_checked : adjacentBlockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) (familyProgram 1) rawFrame01Block2384=true := by decide +kernel
theorem rawFrame01Block2384_checked : blockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) rawFrame01Block2384=true := adjacent_block_sound 1 (by decide) rawFrame01Block2384 rawFrame01Block2384_adjacent_checked
theorem rawFrame01Block2384_size_checked : (rawFrame01Block2384.size==256)=true := by decide +kernel
theorem rawFrame01Block2384_boundary_checked : decide (rawFrame01Block2383[rawFrame01Block2383.size-1]!.singletonWord < rawFrame01Block2384[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame01Block2384_checked

theorem rawFrame01Block2385_adjacent_checked : adjacentBlockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) (familyProgram 1) rawFrame01Block2385=true := by decide +kernel
theorem rawFrame01Block2385_checked : blockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) rawFrame01Block2385=true := adjacent_block_sound 1 (by decide) rawFrame01Block2385 rawFrame01Block2385_adjacent_checked
theorem rawFrame01Block2385_size_checked : (rawFrame01Block2385.size==256)=true := by decide +kernel
theorem rawFrame01Block2385_boundary_checked : decide (rawFrame01Block2384[rawFrame01Block2384.size-1]!.singletonWord < rawFrame01Block2385[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame01Block2385_checked

theorem rawFrame01Block2386_adjacent_checked : adjacentBlockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) (familyProgram 1) rawFrame01Block2386=true := by decide +kernel
theorem rawFrame01Block2386_checked : blockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) rawFrame01Block2386=true := adjacent_block_sound 1 (by decide) rawFrame01Block2386 rawFrame01Block2386_adjacent_checked
theorem rawFrame01Block2386_size_checked : (rawFrame01Block2386.size==256)=true := by decide +kernel
theorem rawFrame01Block2386_boundary_checked : decide (rawFrame01Block2385[rawFrame01Block2385.size-1]!.singletonWord < rawFrame01Block2386[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame01Block2386_checked

theorem rawFrame01Block2387_adjacent_checked : adjacentBlockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) (familyProgram 1) rawFrame01Block2387=true := by decide +kernel
theorem rawFrame01Block2387_checked : blockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) rawFrame01Block2387=true := adjacent_block_sound 1 (by decide) rawFrame01Block2387 rawFrame01Block2387_adjacent_checked
theorem rawFrame01Block2387_size_checked : (rawFrame01Block2387.size==256)=true := by decide +kernel
theorem rawFrame01Block2387_boundary_checked : decide (rawFrame01Block2386[rawFrame01Block2386.size-1]!.singletonWord < rawFrame01Block2387[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame01Block2387_checked

theorem rawFrame01Block2388_adjacent_checked : adjacentBlockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) (familyProgram 1) rawFrame01Block2388=true := by decide +kernel
theorem rawFrame01Block2388_checked : blockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) rawFrame01Block2388=true := adjacent_block_sound 1 (by decide) rawFrame01Block2388 rawFrame01Block2388_adjacent_checked
theorem rawFrame01Block2388_size_checked : (rawFrame01Block2388.size==256)=true := by decide +kernel
theorem rawFrame01Block2388_boundary_checked : decide (rawFrame01Block2387[rawFrame01Block2387.size-1]!.singletonWord < rawFrame01Block2388[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame01Block2388_checked

theorem rawFrame01Block2389_adjacent_checked : adjacentBlockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) (familyProgram 1) rawFrame01Block2389=true := by decide +kernel
theorem rawFrame01Block2389_checked : blockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) rawFrame01Block2389=true := adjacent_block_sound 1 (by decide) rawFrame01Block2389 rawFrame01Block2389_adjacent_checked
theorem rawFrame01Block2389_size_checked : (rawFrame01Block2389.size==256)=true := by decide +kernel
theorem rawFrame01Block2389_boundary_checked : decide (rawFrame01Block2388[rawFrame01Block2388.size-1]!.singletonWord < rawFrame01Block2389[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame01Block2389_checked

theorem rawFrame01Block2390_adjacent_checked : adjacentBlockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) (familyProgram 1) rawFrame01Block2390=true := by decide +kernel
theorem rawFrame01Block2390_checked : blockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) rawFrame01Block2390=true := adjacent_block_sound 1 (by decide) rawFrame01Block2390 rawFrame01Block2390_adjacent_checked
theorem rawFrame01Block2390_size_checked : (rawFrame01Block2390.size==256)=true := by decide +kernel
theorem rawFrame01Block2390_boundary_checked : decide (rawFrame01Block2389[rawFrame01Block2389.size-1]!.singletonWord < rawFrame01Block2390[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame01Block2390_checked

theorem rawFrame01Block2391_adjacent_checked : adjacentBlockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) (familyProgram 1) rawFrame01Block2391=true := by decide +kernel
theorem rawFrame01Block2391_checked : blockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) rawFrame01Block2391=true := adjacent_block_sound 1 (by decide) rawFrame01Block2391 rawFrame01Block2391_adjacent_checked
theorem rawFrame01Block2391_size_checked : (rawFrame01Block2391.size==256)=true := by decide +kernel
theorem rawFrame01Block2391_boundary_checked : decide (rawFrame01Block2390[rawFrame01Block2390.size-1]!.singletonWord < rawFrame01Block2391[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame01Block2391_checked

theorem rawFrame01Block2392_adjacent_checked : adjacentBlockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) (familyProgram 1) rawFrame01Block2392=true := by decide +kernel
theorem rawFrame01Block2392_checked : blockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) rawFrame01Block2392=true := adjacent_block_sound 1 (by decide) rawFrame01Block2392 rawFrame01Block2392_adjacent_checked
theorem rawFrame01Block2392_size_checked : (rawFrame01Block2392.size==256)=true := by decide +kernel
theorem rawFrame01Block2392_boundary_checked : decide (rawFrame01Block2391[rawFrame01Block2391.size-1]!.singletonWord < rawFrame01Block2392[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame01Block2392_checked

theorem rawFrame01Block2393_adjacent_checked : adjacentBlockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) (familyProgram 1) rawFrame01Block2393=true := by decide +kernel
theorem rawFrame01Block2393_checked : blockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) rawFrame01Block2393=true := adjacent_block_sound 1 (by decide) rawFrame01Block2393 rawFrame01Block2393_adjacent_checked
theorem rawFrame01Block2393_size_checked : (rawFrame01Block2393.size==256)=true := by decide +kernel
theorem rawFrame01Block2393_boundary_checked : decide (rawFrame01Block2392[rawFrame01Block2392.size-1]!.singletonWord < rawFrame01Block2393[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame01Block2393_checked

theorem rawFrame01Block2394_adjacent_checked : adjacentBlockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) (familyProgram 1) rawFrame01Block2394=true := by decide +kernel
theorem rawFrame01Block2394_checked : blockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) rawFrame01Block2394=true := adjacent_block_sound 1 (by decide) rawFrame01Block2394 rawFrame01Block2394_adjacent_checked
theorem rawFrame01Block2394_size_checked : (rawFrame01Block2394.size==256)=true := by decide +kernel
theorem rawFrame01Block2394_boundary_checked : decide (rawFrame01Block2393[rawFrame01Block2393.size-1]!.singletonWord < rawFrame01Block2394[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame01Block2394_checked

theorem rawFrame01Block2395_adjacent_checked : adjacentBlockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) (familyProgram 1) rawFrame01Block2395=true := by decide +kernel
theorem rawFrame01Block2395_checked : blockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) rawFrame01Block2395=true := adjacent_block_sound 1 (by decide) rawFrame01Block2395 rawFrame01Block2395_adjacent_checked
theorem rawFrame01Block2395_size_checked : (rawFrame01Block2395.size==256)=true := by decide +kernel
theorem rawFrame01Block2395_boundary_checked : decide (rawFrame01Block2394[rawFrame01Block2394.size-1]!.singletonWord < rawFrame01Block2395[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame01Block2395_checked

theorem rawFrame01Block2396_adjacent_checked : adjacentBlockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) (familyProgram 1) rawFrame01Block2396=true := by decide +kernel
theorem rawFrame01Block2396_checked : blockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) rawFrame01Block2396=true := adjacent_block_sound 1 (by decide) rawFrame01Block2396 rawFrame01Block2396_adjacent_checked
theorem rawFrame01Block2396_size_checked : (rawFrame01Block2396.size==256)=true := by decide +kernel
theorem rawFrame01Block2396_boundary_checked : decide (rawFrame01Block2395[rawFrame01Block2395.size-1]!.singletonWord < rawFrame01Block2396[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame01Block2396_checked

theorem rawFrame01Block2397_adjacent_checked : adjacentBlockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) (familyProgram 1) rawFrame01Block2397=true := by decide +kernel
theorem rawFrame01Block2397_checked : blockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) rawFrame01Block2397=true := adjacent_block_sound 1 (by decide) rawFrame01Block2397 rawFrame01Block2397_adjacent_checked
theorem rawFrame01Block2397_size_checked : (rawFrame01Block2397.size==256)=true := by decide +kernel
theorem rawFrame01Block2397_boundary_checked : decide (rawFrame01Block2396[rawFrame01Block2396.size-1]!.singletonWord < rawFrame01Block2397[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame01Block2397_checked

theorem rawFrame01Block2398_adjacent_checked : adjacentBlockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) (familyProgram 1) rawFrame01Block2398=true := by decide +kernel
theorem rawFrame01Block2398_checked : blockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) rawFrame01Block2398=true := adjacent_block_sound 1 (by decide) rawFrame01Block2398 rawFrame01Block2398_adjacent_checked
theorem rawFrame01Block2398_size_checked : (rawFrame01Block2398.size==256)=true := by decide +kernel
theorem rawFrame01Block2398_boundary_checked : decide (rawFrame01Block2397[rawFrame01Block2397.size-1]!.singletonWord < rawFrame01Block2398[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame01Block2398_checked

theorem rawFrame01Block2399_adjacent_checked : adjacentBlockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) (familyProgram 1) rawFrame01Block2399=true := by decide +kernel
theorem rawFrame01Block2399_checked : blockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) rawFrame01Block2399=true := adjacent_block_sound 1 (by decide) rawFrame01Block2399 rawFrame01Block2399_adjacent_checked
theorem rawFrame01Block2399_size_checked : (rawFrame01Block2399.size==256)=true := by decide +kernel
theorem rawFrame01Block2399_boundary_checked : decide (rawFrame01Block2398[rawFrame01Block2398.size-1]!.singletonWord < rawFrame01Block2399[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame01Block2399_checked

end TanukiP62.RawSyndromeCover.CertificateData
