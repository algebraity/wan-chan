import P_6_2.output_graph_raw_syndrome_cover_verification.Frame00Part073
import P_6_2.output_graph_raw_syndrome_cover_verification.Frames
import P_6_2.output_graph_raw_syndrome_cover_verification.NormalizedTargets
import P_6_2.output_graph_raw_syndrome_cover_verification.Checks
import P_6_2.output_graph_raw_syndrome_cover_verification.AdjacentListEvaluation
import P_6_2.output_graph_raw_syndrome_cover_verification.Frame00Part072
namespace TanukiP62.RawSyndromeCover.CertificateData
open CoordinateSwapEvaluation
set_option maxHeartbeats 0
set_option maxRecDepth 100000

theorem rawFrame00Block2336_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block2336=true := by decide +kernel
theorem rawFrame00Block2336_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block2336=true := adjacent_block_sound 0 (by decide) rawFrame00Block2336 rawFrame00Block2336_adjacent_checked
theorem rawFrame00Block2336_size_checked : (rawFrame00Block2336.size==256)=true := by decide +kernel
theorem rawFrame00Block2336_boundary_checked : decide (rawFrame00Block2335[rawFrame00Block2335.size-1]!.singletonWord < rawFrame00Block2336[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block2336_checked

theorem rawFrame00Block2337_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block2337=true := by decide +kernel
theorem rawFrame00Block2337_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block2337=true := adjacent_block_sound 0 (by decide) rawFrame00Block2337 rawFrame00Block2337_adjacent_checked
theorem rawFrame00Block2337_size_checked : (rawFrame00Block2337.size==256)=true := by decide +kernel
theorem rawFrame00Block2337_boundary_checked : decide (rawFrame00Block2336[rawFrame00Block2336.size-1]!.singletonWord < rawFrame00Block2337[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block2337_checked

theorem rawFrame00Block2338_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block2338=true := by decide +kernel
theorem rawFrame00Block2338_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block2338=true := adjacent_block_sound 0 (by decide) rawFrame00Block2338 rawFrame00Block2338_adjacent_checked
theorem rawFrame00Block2338_size_checked : (rawFrame00Block2338.size==256)=true := by decide +kernel
theorem rawFrame00Block2338_boundary_checked : decide (rawFrame00Block2337[rawFrame00Block2337.size-1]!.singletonWord < rawFrame00Block2338[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block2338_checked

theorem rawFrame00Block2339_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block2339=true := by decide +kernel
theorem rawFrame00Block2339_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block2339=true := adjacent_block_sound 0 (by decide) rawFrame00Block2339 rawFrame00Block2339_adjacent_checked
theorem rawFrame00Block2339_size_checked : (rawFrame00Block2339.size==256)=true := by decide +kernel
theorem rawFrame00Block2339_boundary_checked : decide (rawFrame00Block2338[rawFrame00Block2338.size-1]!.singletonWord < rawFrame00Block2339[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block2339_checked

theorem rawFrame00Block2340_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block2340=true := by decide +kernel
theorem rawFrame00Block2340_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block2340=true := adjacent_block_sound 0 (by decide) rawFrame00Block2340 rawFrame00Block2340_adjacent_checked
theorem rawFrame00Block2340_size_checked : (rawFrame00Block2340.size==256)=true := by decide +kernel
theorem rawFrame00Block2340_boundary_checked : decide (rawFrame00Block2339[rawFrame00Block2339.size-1]!.singletonWord < rawFrame00Block2340[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block2340_checked

theorem rawFrame00Block2341_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block2341=true := by decide +kernel
theorem rawFrame00Block2341_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block2341=true := adjacent_block_sound 0 (by decide) rawFrame00Block2341 rawFrame00Block2341_adjacent_checked
theorem rawFrame00Block2341_size_checked : (rawFrame00Block2341.size==256)=true := by decide +kernel
theorem rawFrame00Block2341_boundary_checked : decide (rawFrame00Block2340[rawFrame00Block2340.size-1]!.singletonWord < rawFrame00Block2341[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block2341_checked

theorem rawFrame00Block2342_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block2342=true := by decide +kernel
theorem rawFrame00Block2342_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block2342=true := adjacent_block_sound 0 (by decide) rawFrame00Block2342 rawFrame00Block2342_adjacent_checked
theorem rawFrame00Block2342_size_checked : (rawFrame00Block2342.size==256)=true := by decide +kernel
theorem rawFrame00Block2342_boundary_checked : decide (rawFrame00Block2341[rawFrame00Block2341.size-1]!.singletonWord < rawFrame00Block2342[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block2342_checked

theorem rawFrame00Block2343_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block2343=true := by decide +kernel
theorem rawFrame00Block2343_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block2343=true := adjacent_block_sound 0 (by decide) rawFrame00Block2343 rawFrame00Block2343_adjacent_checked
theorem rawFrame00Block2343_size_checked : (rawFrame00Block2343.size==256)=true := by decide +kernel
theorem rawFrame00Block2343_boundary_checked : decide (rawFrame00Block2342[rawFrame00Block2342.size-1]!.singletonWord < rawFrame00Block2343[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block2343_checked

theorem rawFrame00Block2344_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block2344=true := by decide +kernel
theorem rawFrame00Block2344_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block2344=true := adjacent_block_sound 0 (by decide) rawFrame00Block2344 rawFrame00Block2344_adjacent_checked
theorem rawFrame00Block2344_size_checked : (rawFrame00Block2344.size==256)=true := by decide +kernel
theorem rawFrame00Block2344_boundary_checked : decide (rawFrame00Block2343[rawFrame00Block2343.size-1]!.singletonWord < rawFrame00Block2344[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block2344_checked

theorem rawFrame00Block2345_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block2345=true := by decide +kernel
theorem rawFrame00Block2345_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block2345=true := adjacent_block_sound 0 (by decide) rawFrame00Block2345 rawFrame00Block2345_adjacent_checked
theorem rawFrame00Block2345_size_checked : (rawFrame00Block2345.size==256)=true := by decide +kernel
theorem rawFrame00Block2345_boundary_checked : decide (rawFrame00Block2344[rawFrame00Block2344.size-1]!.singletonWord < rawFrame00Block2345[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block2345_checked

theorem rawFrame00Block2346_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block2346=true := by decide +kernel
theorem rawFrame00Block2346_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block2346=true := adjacent_block_sound 0 (by decide) rawFrame00Block2346 rawFrame00Block2346_adjacent_checked
theorem rawFrame00Block2346_size_checked : (rawFrame00Block2346.size==256)=true := by decide +kernel
theorem rawFrame00Block2346_boundary_checked : decide (rawFrame00Block2345[rawFrame00Block2345.size-1]!.singletonWord < rawFrame00Block2346[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block2346_checked

theorem rawFrame00Block2347_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block2347=true := by decide +kernel
theorem rawFrame00Block2347_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block2347=true := adjacent_block_sound 0 (by decide) rawFrame00Block2347 rawFrame00Block2347_adjacent_checked
theorem rawFrame00Block2347_size_checked : (rawFrame00Block2347.size==256)=true := by decide +kernel
theorem rawFrame00Block2347_boundary_checked : decide (rawFrame00Block2346[rawFrame00Block2346.size-1]!.singletonWord < rawFrame00Block2347[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block2347_checked

theorem rawFrame00Block2348_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block2348=true := by decide +kernel
theorem rawFrame00Block2348_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block2348=true := adjacent_block_sound 0 (by decide) rawFrame00Block2348 rawFrame00Block2348_adjacent_checked
theorem rawFrame00Block2348_size_checked : (rawFrame00Block2348.size==256)=true := by decide +kernel
theorem rawFrame00Block2348_boundary_checked : decide (rawFrame00Block2347[rawFrame00Block2347.size-1]!.singletonWord < rawFrame00Block2348[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block2348_checked

theorem rawFrame00Block2349_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block2349=true := by decide +kernel
theorem rawFrame00Block2349_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block2349=true := adjacent_block_sound 0 (by decide) rawFrame00Block2349 rawFrame00Block2349_adjacent_checked
theorem rawFrame00Block2349_size_checked : (rawFrame00Block2349.size==256)=true := by decide +kernel
theorem rawFrame00Block2349_boundary_checked : decide (rawFrame00Block2348[rawFrame00Block2348.size-1]!.singletonWord < rawFrame00Block2349[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block2349_checked

theorem rawFrame00Block2350_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block2350=true := by decide +kernel
theorem rawFrame00Block2350_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block2350=true := adjacent_block_sound 0 (by decide) rawFrame00Block2350 rawFrame00Block2350_adjacent_checked
theorem rawFrame00Block2350_size_checked : (rawFrame00Block2350.size==256)=true := by decide +kernel
theorem rawFrame00Block2350_boundary_checked : decide (rawFrame00Block2349[rawFrame00Block2349.size-1]!.singletonWord < rawFrame00Block2350[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block2350_checked

theorem rawFrame00Block2351_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block2351=true := by decide +kernel
theorem rawFrame00Block2351_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block2351=true := adjacent_block_sound 0 (by decide) rawFrame00Block2351 rawFrame00Block2351_adjacent_checked
theorem rawFrame00Block2351_size_checked : (rawFrame00Block2351.size==256)=true := by decide +kernel
theorem rawFrame00Block2351_boundary_checked : decide (rawFrame00Block2350[rawFrame00Block2350.size-1]!.singletonWord < rawFrame00Block2351[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block2351_checked

theorem rawFrame00Block2352_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block2352=true := by decide +kernel
theorem rawFrame00Block2352_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block2352=true := adjacent_block_sound 0 (by decide) rawFrame00Block2352 rawFrame00Block2352_adjacent_checked
theorem rawFrame00Block2352_size_checked : (rawFrame00Block2352.size==256)=true := by decide +kernel
theorem rawFrame00Block2352_boundary_checked : decide (rawFrame00Block2351[rawFrame00Block2351.size-1]!.singletonWord < rawFrame00Block2352[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block2352_checked

theorem rawFrame00Block2353_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block2353=true := by decide +kernel
theorem rawFrame00Block2353_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block2353=true := adjacent_block_sound 0 (by decide) rawFrame00Block2353 rawFrame00Block2353_adjacent_checked
theorem rawFrame00Block2353_size_checked : (rawFrame00Block2353.size==256)=true := by decide +kernel
theorem rawFrame00Block2353_boundary_checked : decide (rawFrame00Block2352[rawFrame00Block2352.size-1]!.singletonWord < rawFrame00Block2353[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block2353_checked

theorem rawFrame00Block2354_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block2354=true := by decide +kernel
theorem rawFrame00Block2354_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block2354=true := adjacent_block_sound 0 (by decide) rawFrame00Block2354 rawFrame00Block2354_adjacent_checked
theorem rawFrame00Block2354_size_checked : (rawFrame00Block2354.size==256)=true := by decide +kernel
theorem rawFrame00Block2354_boundary_checked : decide (rawFrame00Block2353[rawFrame00Block2353.size-1]!.singletonWord < rawFrame00Block2354[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block2354_checked

theorem rawFrame00Block2355_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block2355=true := by decide +kernel
theorem rawFrame00Block2355_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block2355=true := adjacent_block_sound 0 (by decide) rawFrame00Block2355 rawFrame00Block2355_adjacent_checked
theorem rawFrame00Block2355_size_checked : (rawFrame00Block2355.size==256)=true := by decide +kernel
theorem rawFrame00Block2355_boundary_checked : decide (rawFrame00Block2354[rawFrame00Block2354.size-1]!.singletonWord < rawFrame00Block2355[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block2355_checked

theorem rawFrame00Block2356_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block2356=true := by decide +kernel
theorem rawFrame00Block2356_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block2356=true := adjacent_block_sound 0 (by decide) rawFrame00Block2356 rawFrame00Block2356_adjacent_checked
theorem rawFrame00Block2356_size_checked : (rawFrame00Block2356.size==256)=true := by decide +kernel
theorem rawFrame00Block2356_boundary_checked : decide (rawFrame00Block2355[rawFrame00Block2355.size-1]!.singletonWord < rawFrame00Block2356[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block2356_checked

theorem rawFrame00Block2357_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block2357=true := by decide +kernel
theorem rawFrame00Block2357_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block2357=true := adjacent_block_sound 0 (by decide) rawFrame00Block2357 rawFrame00Block2357_adjacent_checked
theorem rawFrame00Block2357_size_checked : (rawFrame00Block2357.size==256)=true := by decide +kernel
theorem rawFrame00Block2357_boundary_checked : decide (rawFrame00Block2356[rawFrame00Block2356.size-1]!.singletonWord < rawFrame00Block2357[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block2357_checked

theorem rawFrame00Block2358_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block2358=true := by decide +kernel
theorem rawFrame00Block2358_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block2358=true := adjacent_block_sound 0 (by decide) rawFrame00Block2358 rawFrame00Block2358_adjacent_checked
theorem rawFrame00Block2358_size_checked : (rawFrame00Block2358.size==256)=true := by decide +kernel
theorem rawFrame00Block2358_boundary_checked : decide (rawFrame00Block2357[rawFrame00Block2357.size-1]!.singletonWord < rawFrame00Block2358[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block2358_checked

theorem rawFrame00Block2359_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block2359=true := by decide +kernel
theorem rawFrame00Block2359_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block2359=true := adjacent_block_sound 0 (by decide) rawFrame00Block2359 rawFrame00Block2359_adjacent_checked
theorem rawFrame00Block2359_size_checked : (rawFrame00Block2359.size==256)=true := by decide +kernel
theorem rawFrame00Block2359_boundary_checked : decide (rawFrame00Block2358[rawFrame00Block2358.size-1]!.singletonWord < rawFrame00Block2359[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block2359_checked

theorem rawFrame00Block2360_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block2360=true := by decide +kernel
theorem rawFrame00Block2360_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block2360=true := adjacent_block_sound 0 (by decide) rawFrame00Block2360 rawFrame00Block2360_adjacent_checked
theorem rawFrame00Block2360_size_checked : (rawFrame00Block2360.size==256)=true := by decide +kernel
theorem rawFrame00Block2360_boundary_checked : decide (rawFrame00Block2359[rawFrame00Block2359.size-1]!.singletonWord < rawFrame00Block2360[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block2360_checked

theorem rawFrame00Block2361_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block2361=true := by decide +kernel
theorem rawFrame00Block2361_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block2361=true := adjacent_block_sound 0 (by decide) rawFrame00Block2361 rawFrame00Block2361_adjacent_checked
theorem rawFrame00Block2361_size_checked : (rawFrame00Block2361.size==256)=true := by decide +kernel
theorem rawFrame00Block2361_boundary_checked : decide (rawFrame00Block2360[rawFrame00Block2360.size-1]!.singletonWord < rawFrame00Block2361[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block2361_checked

theorem rawFrame00Block2362_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block2362=true := by decide +kernel
theorem rawFrame00Block2362_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block2362=true := adjacent_block_sound 0 (by decide) rawFrame00Block2362 rawFrame00Block2362_adjacent_checked
theorem rawFrame00Block2362_size_checked : (rawFrame00Block2362.size==256)=true := by decide +kernel
theorem rawFrame00Block2362_boundary_checked : decide (rawFrame00Block2361[rawFrame00Block2361.size-1]!.singletonWord < rawFrame00Block2362[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block2362_checked

theorem rawFrame00Block2363_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block2363=true := by decide +kernel
theorem rawFrame00Block2363_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block2363=true := adjacent_block_sound 0 (by decide) rawFrame00Block2363 rawFrame00Block2363_adjacent_checked
theorem rawFrame00Block2363_size_checked : (rawFrame00Block2363.size==256)=true := by decide +kernel
theorem rawFrame00Block2363_boundary_checked : decide (rawFrame00Block2362[rawFrame00Block2362.size-1]!.singletonWord < rawFrame00Block2363[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block2363_checked

theorem rawFrame00Block2364_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block2364=true := by decide +kernel
theorem rawFrame00Block2364_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block2364=true := adjacent_block_sound 0 (by decide) rawFrame00Block2364 rawFrame00Block2364_adjacent_checked
theorem rawFrame00Block2364_size_checked : (rawFrame00Block2364.size==256)=true := by decide +kernel
theorem rawFrame00Block2364_boundary_checked : decide (rawFrame00Block2363[rawFrame00Block2363.size-1]!.singletonWord < rawFrame00Block2364[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block2364_checked

theorem rawFrame00Block2365_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block2365=true := by decide +kernel
theorem rawFrame00Block2365_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block2365=true := adjacent_block_sound 0 (by decide) rawFrame00Block2365 rawFrame00Block2365_adjacent_checked
theorem rawFrame00Block2365_size_checked : (rawFrame00Block2365.size==256)=true := by decide +kernel
theorem rawFrame00Block2365_boundary_checked : decide (rawFrame00Block2364[rawFrame00Block2364.size-1]!.singletonWord < rawFrame00Block2365[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block2365_checked

theorem rawFrame00Block2366_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block2366=true := by decide +kernel
theorem rawFrame00Block2366_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block2366=true := adjacent_block_sound 0 (by decide) rawFrame00Block2366 rawFrame00Block2366_adjacent_checked
theorem rawFrame00Block2366_size_checked : (rawFrame00Block2366.size==256)=true := by decide +kernel
theorem rawFrame00Block2366_boundary_checked : decide (rawFrame00Block2365[rawFrame00Block2365.size-1]!.singletonWord < rawFrame00Block2366[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block2366_checked

theorem rawFrame00Block2367_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block2367=true := by decide +kernel
theorem rawFrame00Block2367_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block2367=true := adjacent_block_sound 0 (by decide) rawFrame00Block2367 rawFrame00Block2367_adjacent_checked
theorem rawFrame00Block2367_size_checked : (rawFrame00Block2367.size==256)=true := by decide +kernel
theorem rawFrame00Block2367_boundary_checked : decide (rawFrame00Block2366[rawFrame00Block2366.size-1]!.singletonWord < rawFrame00Block2367[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block2367_checked

end TanukiP62.RawSyndromeCover.CertificateData
