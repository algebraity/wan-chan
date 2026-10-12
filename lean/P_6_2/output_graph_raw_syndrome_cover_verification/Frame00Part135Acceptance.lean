import P_6_2.output_graph_raw_syndrome_cover_verification.Frame00Part135
import P_6_2.output_graph_raw_syndrome_cover_verification.Frames
import P_6_2.output_graph_raw_syndrome_cover_verification.NormalizedTargets
import P_6_2.output_graph_raw_syndrome_cover_verification.Checks
import P_6_2.output_graph_raw_syndrome_cover_verification.AdjacentListEvaluation
import P_6_2.output_graph_raw_syndrome_cover_verification.Frame00Part134
namespace TanukiP62.RawSyndromeCover.CertificateData
open CoordinateSwapEvaluation
set_option maxHeartbeats 0
set_option maxRecDepth 100000

theorem rawFrame00Block4320_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block4320=true := by decide +kernel
theorem rawFrame00Block4320_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block4320=true := adjacent_block_sound 0 (by decide) rawFrame00Block4320 rawFrame00Block4320_adjacent_checked
theorem rawFrame00Block4320_size_checked : (rawFrame00Block4320.size==256)=true := by decide +kernel
theorem rawFrame00Block4320_boundary_checked : decide (rawFrame00Block4319[rawFrame00Block4319.size-1]!.singletonWord < rawFrame00Block4320[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block4320_checked

theorem rawFrame00Block4321_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block4321=true := by decide +kernel
theorem rawFrame00Block4321_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block4321=true := adjacent_block_sound 0 (by decide) rawFrame00Block4321 rawFrame00Block4321_adjacent_checked
theorem rawFrame00Block4321_size_checked : (rawFrame00Block4321.size==256)=true := by decide +kernel
theorem rawFrame00Block4321_boundary_checked : decide (rawFrame00Block4320[rawFrame00Block4320.size-1]!.singletonWord < rawFrame00Block4321[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block4321_checked

theorem rawFrame00Block4322_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block4322=true := by decide +kernel
theorem rawFrame00Block4322_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block4322=true := adjacent_block_sound 0 (by decide) rawFrame00Block4322 rawFrame00Block4322_adjacent_checked
theorem rawFrame00Block4322_size_checked : (rawFrame00Block4322.size==256)=true := by decide +kernel
theorem rawFrame00Block4322_boundary_checked : decide (rawFrame00Block4321[rawFrame00Block4321.size-1]!.singletonWord < rawFrame00Block4322[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block4322_checked

theorem rawFrame00Block4323_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block4323=true := by decide +kernel
theorem rawFrame00Block4323_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block4323=true := adjacent_block_sound 0 (by decide) rawFrame00Block4323 rawFrame00Block4323_adjacent_checked
theorem rawFrame00Block4323_size_checked : (rawFrame00Block4323.size==256)=true := by decide +kernel
theorem rawFrame00Block4323_boundary_checked : decide (rawFrame00Block4322[rawFrame00Block4322.size-1]!.singletonWord < rawFrame00Block4323[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block4323_checked

theorem rawFrame00Block4324_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block4324=true := by decide +kernel
theorem rawFrame00Block4324_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block4324=true := adjacent_block_sound 0 (by decide) rawFrame00Block4324 rawFrame00Block4324_adjacent_checked
theorem rawFrame00Block4324_size_checked : (rawFrame00Block4324.size==256)=true := by decide +kernel
theorem rawFrame00Block4324_boundary_checked : decide (rawFrame00Block4323[rawFrame00Block4323.size-1]!.singletonWord < rawFrame00Block4324[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block4324_checked

theorem rawFrame00Block4325_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block4325=true := by decide +kernel
theorem rawFrame00Block4325_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block4325=true := adjacent_block_sound 0 (by decide) rawFrame00Block4325 rawFrame00Block4325_adjacent_checked
theorem rawFrame00Block4325_size_checked : (rawFrame00Block4325.size==256)=true := by decide +kernel
theorem rawFrame00Block4325_boundary_checked : decide (rawFrame00Block4324[rawFrame00Block4324.size-1]!.singletonWord < rawFrame00Block4325[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block4325_checked

theorem rawFrame00Block4326_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block4326=true := by decide +kernel
theorem rawFrame00Block4326_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block4326=true := adjacent_block_sound 0 (by decide) rawFrame00Block4326 rawFrame00Block4326_adjacent_checked
theorem rawFrame00Block4326_size_checked : (rawFrame00Block4326.size==256)=true := by decide +kernel
theorem rawFrame00Block4326_boundary_checked : decide (rawFrame00Block4325[rawFrame00Block4325.size-1]!.singletonWord < rawFrame00Block4326[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block4326_checked

theorem rawFrame00Block4327_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block4327=true := by decide +kernel
theorem rawFrame00Block4327_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block4327=true := adjacent_block_sound 0 (by decide) rawFrame00Block4327 rawFrame00Block4327_adjacent_checked
theorem rawFrame00Block4327_size_checked : (rawFrame00Block4327.size==256)=true := by decide +kernel
theorem rawFrame00Block4327_boundary_checked : decide (rawFrame00Block4326[rawFrame00Block4326.size-1]!.singletonWord < rawFrame00Block4327[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block4327_checked

theorem rawFrame00Block4328_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block4328=true := by decide +kernel
theorem rawFrame00Block4328_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block4328=true := adjacent_block_sound 0 (by decide) rawFrame00Block4328 rawFrame00Block4328_adjacent_checked
theorem rawFrame00Block4328_size_checked : (rawFrame00Block4328.size==256)=true := by decide +kernel
theorem rawFrame00Block4328_boundary_checked : decide (rawFrame00Block4327[rawFrame00Block4327.size-1]!.singletonWord < rawFrame00Block4328[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block4328_checked

theorem rawFrame00Block4329_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block4329=true := by decide +kernel
theorem rawFrame00Block4329_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block4329=true := adjacent_block_sound 0 (by decide) rawFrame00Block4329 rawFrame00Block4329_adjacent_checked
theorem rawFrame00Block4329_size_checked : (rawFrame00Block4329.size==256)=true := by decide +kernel
theorem rawFrame00Block4329_boundary_checked : decide (rawFrame00Block4328[rawFrame00Block4328.size-1]!.singletonWord < rawFrame00Block4329[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block4329_checked

theorem rawFrame00Block4330_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block4330=true := by decide +kernel
theorem rawFrame00Block4330_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block4330=true := adjacent_block_sound 0 (by decide) rawFrame00Block4330 rawFrame00Block4330_adjacent_checked
theorem rawFrame00Block4330_size_checked : (rawFrame00Block4330.size==256)=true := by decide +kernel
theorem rawFrame00Block4330_boundary_checked : decide (rawFrame00Block4329[rawFrame00Block4329.size-1]!.singletonWord < rawFrame00Block4330[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block4330_checked

theorem rawFrame00Block4331_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block4331=true := by decide +kernel
theorem rawFrame00Block4331_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block4331=true := adjacent_block_sound 0 (by decide) rawFrame00Block4331 rawFrame00Block4331_adjacent_checked
theorem rawFrame00Block4331_size_checked : (rawFrame00Block4331.size==256)=true := by decide +kernel
theorem rawFrame00Block4331_boundary_checked : decide (rawFrame00Block4330[rawFrame00Block4330.size-1]!.singletonWord < rawFrame00Block4331[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block4331_checked

theorem rawFrame00Block4332_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block4332=true := by decide +kernel
theorem rawFrame00Block4332_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block4332=true := adjacent_block_sound 0 (by decide) rawFrame00Block4332 rawFrame00Block4332_adjacent_checked
theorem rawFrame00Block4332_size_checked : (rawFrame00Block4332.size==256)=true := by decide +kernel
theorem rawFrame00Block4332_boundary_checked : decide (rawFrame00Block4331[rawFrame00Block4331.size-1]!.singletonWord < rawFrame00Block4332[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block4332_checked

theorem rawFrame00Block4333_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block4333=true := by decide +kernel
theorem rawFrame00Block4333_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block4333=true := adjacent_block_sound 0 (by decide) rawFrame00Block4333 rawFrame00Block4333_adjacent_checked
theorem rawFrame00Block4333_size_checked : (rawFrame00Block4333.size==256)=true := by decide +kernel
theorem rawFrame00Block4333_boundary_checked : decide (rawFrame00Block4332[rawFrame00Block4332.size-1]!.singletonWord < rawFrame00Block4333[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block4333_checked

theorem rawFrame00Block4334_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block4334=true := by decide +kernel
theorem rawFrame00Block4334_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block4334=true := adjacent_block_sound 0 (by decide) rawFrame00Block4334 rawFrame00Block4334_adjacent_checked
theorem rawFrame00Block4334_size_checked : (rawFrame00Block4334.size==256)=true := by decide +kernel
theorem rawFrame00Block4334_boundary_checked : decide (rawFrame00Block4333[rawFrame00Block4333.size-1]!.singletonWord < rawFrame00Block4334[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block4334_checked

theorem rawFrame00Block4335_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block4335=true := by decide +kernel
theorem rawFrame00Block4335_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block4335=true := adjacent_block_sound 0 (by decide) rawFrame00Block4335 rawFrame00Block4335_adjacent_checked
theorem rawFrame00Block4335_size_checked : (rawFrame00Block4335.size==256)=true := by decide +kernel
theorem rawFrame00Block4335_boundary_checked : decide (rawFrame00Block4334[rawFrame00Block4334.size-1]!.singletonWord < rawFrame00Block4335[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block4335_checked

theorem rawFrame00Block4336_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block4336=true := by decide +kernel
theorem rawFrame00Block4336_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block4336=true := adjacent_block_sound 0 (by decide) rawFrame00Block4336 rawFrame00Block4336_adjacent_checked
theorem rawFrame00Block4336_size_checked : (rawFrame00Block4336.size==256)=true := by decide +kernel
theorem rawFrame00Block4336_boundary_checked : decide (rawFrame00Block4335[rawFrame00Block4335.size-1]!.singletonWord < rawFrame00Block4336[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block4336_checked

theorem rawFrame00Block4337_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block4337=true := by decide +kernel
theorem rawFrame00Block4337_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block4337=true := adjacent_block_sound 0 (by decide) rawFrame00Block4337 rawFrame00Block4337_adjacent_checked
theorem rawFrame00Block4337_size_checked : (rawFrame00Block4337.size==256)=true := by decide +kernel
theorem rawFrame00Block4337_boundary_checked : decide (rawFrame00Block4336[rawFrame00Block4336.size-1]!.singletonWord < rawFrame00Block4337[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block4337_checked

theorem rawFrame00Block4338_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block4338=true := by decide +kernel
theorem rawFrame00Block4338_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block4338=true := adjacent_block_sound 0 (by decide) rawFrame00Block4338 rawFrame00Block4338_adjacent_checked
theorem rawFrame00Block4338_size_checked : (rawFrame00Block4338.size==256)=true := by decide +kernel
theorem rawFrame00Block4338_boundary_checked : decide (rawFrame00Block4337[rawFrame00Block4337.size-1]!.singletonWord < rawFrame00Block4338[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block4338_checked

theorem rawFrame00Block4339_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block4339=true := by decide +kernel
theorem rawFrame00Block4339_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block4339=true := adjacent_block_sound 0 (by decide) rawFrame00Block4339 rawFrame00Block4339_adjacent_checked
theorem rawFrame00Block4339_size_checked : (rawFrame00Block4339.size==256)=true := by decide +kernel
theorem rawFrame00Block4339_boundary_checked : decide (rawFrame00Block4338[rawFrame00Block4338.size-1]!.singletonWord < rawFrame00Block4339[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block4339_checked

theorem rawFrame00Block4340_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block4340=true := by decide +kernel
theorem rawFrame00Block4340_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block4340=true := adjacent_block_sound 0 (by decide) rawFrame00Block4340 rawFrame00Block4340_adjacent_checked
theorem rawFrame00Block4340_size_checked : (rawFrame00Block4340.size==256)=true := by decide +kernel
theorem rawFrame00Block4340_boundary_checked : decide (rawFrame00Block4339[rawFrame00Block4339.size-1]!.singletonWord < rawFrame00Block4340[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block4340_checked

theorem rawFrame00Block4341_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block4341=true := by decide +kernel
theorem rawFrame00Block4341_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block4341=true := adjacent_block_sound 0 (by decide) rawFrame00Block4341 rawFrame00Block4341_adjacent_checked
theorem rawFrame00Block4341_size_checked : (rawFrame00Block4341.size==256)=true := by decide +kernel
theorem rawFrame00Block4341_boundary_checked : decide (rawFrame00Block4340[rawFrame00Block4340.size-1]!.singletonWord < rawFrame00Block4341[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block4341_checked

theorem rawFrame00Block4342_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block4342=true := by decide +kernel
theorem rawFrame00Block4342_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block4342=true := adjacent_block_sound 0 (by decide) rawFrame00Block4342 rawFrame00Block4342_adjacent_checked
theorem rawFrame00Block4342_size_checked : (rawFrame00Block4342.size==256)=true := by decide +kernel
theorem rawFrame00Block4342_boundary_checked : decide (rawFrame00Block4341[rawFrame00Block4341.size-1]!.singletonWord < rawFrame00Block4342[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block4342_checked

theorem rawFrame00Block4343_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block4343=true := by decide +kernel
theorem rawFrame00Block4343_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block4343=true := adjacent_block_sound 0 (by decide) rawFrame00Block4343 rawFrame00Block4343_adjacent_checked
theorem rawFrame00Block4343_size_checked : (rawFrame00Block4343.size==256)=true := by decide +kernel
theorem rawFrame00Block4343_boundary_checked : decide (rawFrame00Block4342[rawFrame00Block4342.size-1]!.singletonWord < rawFrame00Block4343[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block4343_checked

theorem rawFrame00Block4344_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block4344=true := by decide +kernel
theorem rawFrame00Block4344_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block4344=true := adjacent_block_sound 0 (by decide) rawFrame00Block4344 rawFrame00Block4344_adjacent_checked
theorem rawFrame00Block4344_size_checked : (rawFrame00Block4344.size==256)=true := by decide +kernel
theorem rawFrame00Block4344_boundary_checked : decide (rawFrame00Block4343[rawFrame00Block4343.size-1]!.singletonWord < rawFrame00Block4344[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block4344_checked

theorem rawFrame00Block4345_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block4345=true := by decide +kernel
theorem rawFrame00Block4345_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block4345=true := adjacent_block_sound 0 (by decide) rawFrame00Block4345 rawFrame00Block4345_adjacent_checked
theorem rawFrame00Block4345_size_checked : (rawFrame00Block4345.size==256)=true := by decide +kernel
theorem rawFrame00Block4345_boundary_checked : decide (rawFrame00Block4344[rawFrame00Block4344.size-1]!.singletonWord < rawFrame00Block4345[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block4345_checked

theorem rawFrame00Block4346_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block4346=true := by decide +kernel
theorem rawFrame00Block4346_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block4346=true := adjacent_block_sound 0 (by decide) rawFrame00Block4346 rawFrame00Block4346_adjacent_checked
theorem rawFrame00Block4346_size_checked : (rawFrame00Block4346.size==256)=true := by decide +kernel
theorem rawFrame00Block4346_boundary_checked : decide (rawFrame00Block4345[rawFrame00Block4345.size-1]!.singletonWord < rawFrame00Block4346[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block4346_checked

theorem rawFrame00Block4347_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block4347=true := by decide +kernel
theorem rawFrame00Block4347_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block4347=true := adjacent_block_sound 0 (by decide) rawFrame00Block4347 rawFrame00Block4347_adjacent_checked
theorem rawFrame00Block4347_size_checked : (rawFrame00Block4347.size==256)=true := by decide +kernel
theorem rawFrame00Block4347_boundary_checked : decide (rawFrame00Block4346[rawFrame00Block4346.size-1]!.singletonWord < rawFrame00Block4347[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block4347_checked

theorem rawFrame00Block4348_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block4348=true := by decide +kernel
theorem rawFrame00Block4348_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block4348=true := adjacent_block_sound 0 (by decide) rawFrame00Block4348 rawFrame00Block4348_adjacent_checked
theorem rawFrame00Block4348_size_checked : (rawFrame00Block4348.size==256)=true := by decide +kernel
theorem rawFrame00Block4348_boundary_checked : decide (rawFrame00Block4347[rawFrame00Block4347.size-1]!.singletonWord < rawFrame00Block4348[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block4348_checked

theorem rawFrame00Block4349_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block4349=true := by decide +kernel
theorem rawFrame00Block4349_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block4349=true := adjacent_block_sound 0 (by decide) rawFrame00Block4349 rawFrame00Block4349_adjacent_checked
theorem rawFrame00Block4349_size_checked : (rawFrame00Block4349.size==256)=true := by decide +kernel
theorem rawFrame00Block4349_boundary_checked : decide (rawFrame00Block4348[rawFrame00Block4348.size-1]!.singletonWord < rawFrame00Block4349[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block4349_checked

theorem rawFrame00Block4350_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block4350=true := by decide +kernel
theorem rawFrame00Block4350_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block4350=true := adjacent_block_sound 0 (by decide) rawFrame00Block4350 rawFrame00Block4350_adjacent_checked
theorem rawFrame00Block4350_size_checked : (rawFrame00Block4350.size==256)=true := by decide +kernel
theorem rawFrame00Block4350_boundary_checked : decide (rawFrame00Block4349[rawFrame00Block4349.size-1]!.singletonWord < rawFrame00Block4350[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block4350_checked

theorem rawFrame00Block4351_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block4351=true := by decide +kernel
theorem rawFrame00Block4351_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block4351=true := adjacent_block_sound 0 (by decide) rawFrame00Block4351 rawFrame00Block4351_adjacent_checked
theorem rawFrame00Block4351_size_checked : (rawFrame00Block4351.size==256)=true := by decide +kernel
theorem rawFrame00Block4351_boundary_checked : decide (rawFrame00Block4350[rawFrame00Block4350.size-1]!.singletonWord < rawFrame00Block4351[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block4351_checked

end TanukiP62.RawSyndromeCover.CertificateData
