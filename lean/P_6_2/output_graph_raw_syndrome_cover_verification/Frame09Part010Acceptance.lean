import P_6_2.output_graph_raw_syndrome_cover_verification.Frame09Part010
import P_6_2.output_graph_raw_syndrome_cover_verification.Frames
import P_6_2.output_graph_raw_syndrome_cover_verification.NormalizedTargets
import P_6_2.output_graph_raw_syndrome_cover_verification.Checks
import P_6_2.output_graph_raw_syndrome_cover_verification.AdjacentListEvaluation
import P_6_2.output_graph_raw_syndrome_cover_verification.Frame09Part009
namespace TanukiP62.RawSyndromeCover.CertificateData
open CoordinateSwapEvaluation
set_option maxHeartbeats 0
set_option maxRecDepth 100000

theorem rawFrame09Block0320_adjacent_checked : adjacentBlockCheck (getRawFrame 9) targetLengths[9]! (getNormalizedTarget 9) (familyProgram 9) rawFrame09Block0320=true := by decide +kernel
theorem rawFrame09Block0320_checked : blockCheck (getRawFrame 9) targetLengths[9]! (getNormalizedTarget 9) rawFrame09Block0320=true := adjacent_block_sound 9 (by decide) rawFrame09Block0320 rawFrame09Block0320_adjacent_checked
theorem rawFrame09Block0320_size_checked : (rawFrame09Block0320.size==256)=true := by decide +kernel
theorem rawFrame09Block0320_boundary_checked : decide (rawFrame09Block0319[rawFrame09Block0319.size-1]!.singletonWord < rawFrame09Block0320[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame09Block0320_checked

theorem rawFrame09Block0321_adjacent_checked : adjacentBlockCheck (getRawFrame 9) targetLengths[9]! (getNormalizedTarget 9) (familyProgram 9) rawFrame09Block0321=true := by decide +kernel
theorem rawFrame09Block0321_checked : blockCheck (getRawFrame 9) targetLengths[9]! (getNormalizedTarget 9) rawFrame09Block0321=true := adjacent_block_sound 9 (by decide) rawFrame09Block0321 rawFrame09Block0321_adjacent_checked
theorem rawFrame09Block0321_size_checked : (rawFrame09Block0321.size==256)=true := by decide +kernel
theorem rawFrame09Block0321_boundary_checked : decide (rawFrame09Block0320[rawFrame09Block0320.size-1]!.singletonWord < rawFrame09Block0321[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame09Block0321_checked

theorem rawFrame09Block0322_adjacent_checked : adjacentBlockCheck (getRawFrame 9) targetLengths[9]! (getNormalizedTarget 9) (familyProgram 9) rawFrame09Block0322=true := by decide +kernel
theorem rawFrame09Block0322_checked : blockCheck (getRawFrame 9) targetLengths[9]! (getNormalizedTarget 9) rawFrame09Block0322=true := adjacent_block_sound 9 (by decide) rawFrame09Block0322 rawFrame09Block0322_adjacent_checked
theorem rawFrame09Block0322_size_checked : (rawFrame09Block0322.size==256)=true := by decide +kernel
theorem rawFrame09Block0322_boundary_checked : decide (rawFrame09Block0321[rawFrame09Block0321.size-1]!.singletonWord < rawFrame09Block0322[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame09Block0322_checked

theorem rawFrame09Block0323_adjacent_checked : adjacentBlockCheck (getRawFrame 9) targetLengths[9]! (getNormalizedTarget 9) (familyProgram 9) rawFrame09Block0323=true := by decide +kernel
theorem rawFrame09Block0323_checked : blockCheck (getRawFrame 9) targetLengths[9]! (getNormalizedTarget 9) rawFrame09Block0323=true := adjacent_block_sound 9 (by decide) rawFrame09Block0323 rawFrame09Block0323_adjacent_checked
theorem rawFrame09Block0323_size_checked : (rawFrame09Block0323.size==256)=true := by decide +kernel
theorem rawFrame09Block0323_boundary_checked : decide (rawFrame09Block0322[rawFrame09Block0322.size-1]!.singletonWord < rawFrame09Block0323[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame09Block0323_checked

theorem rawFrame09Block0324_adjacent_checked : adjacentBlockCheck (getRawFrame 9) targetLengths[9]! (getNormalizedTarget 9) (familyProgram 9) rawFrame09Block0324=true := by decide +kernel
theorem rawFrame09Block0324_checked : blockCheck (getRawFrame 9) targetLengths[9]! (getNormalizedTarget 9) rawFrame09Block0324=true := adjacent_block_sound 9 (by decide) rawFrame09Block0324 rawFrame09Block0324_adjacent_checked
theorem rawFrame09Block0324_size_checked : (rawFrame09Block0324.size==256)=true := by decide +kernel
theorem rawFrame09Block0324_boundary_checked : decide (rawFrame09Block0323[rawFrame09Block0323.size-1]!.singletonWord < rawFrame09Block0324[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame09Block0324_checked

theorem rawFrame09Block0325_adjacent_checked : adjacentBlockCheck (getRawFrame 9) targetLengths[9]! (getNormalizedTarget 9) (familyProgram 9) rawFrame09Block0325=true := by decide +kernel
theorem rawFrame09Block0325_checked : blockCheck (getRawFrame 9) targetLengths[9]! (getNormalizedTarget 9) rawFrame09Block0325=true := adjacent_block_sound 9 (by decide) rawFrame09Block0325 rawFrame09Block0325_adjacent_checked
theorem rawFrame09Block0325_size_checked : (rawFrame09Block0325.size==256)=true := by decide +kernel
theorem rawFrame09Block0325_boundary_checked : decide (rawFrame09Block0324[rawFrame09Block0324.size-1]!.singletonWord < rawFrame09Block0325[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame09Block0325_checked

theorem rawFrame09Block0326_adjacent_checked : adjacentBlockCheck (getRawFrame 9) targetLengths[9]! (getNormalizedTarget 9) (familyProgram 9) rawFrame09Block0326=true := by decide +kernel
theorem rawFrame09Block0326_checked : blockCheck (getRawFrame 9) targetLengths[9]! (getNormalizedTarget 9) rawFrame09Block0326=true := adjacent_block_sound 9 (by decide) rawFrame09Block0326 rawFrame09Block0326_adjacent_checked
theorem rawFrame09Block0326_size_checked : (rawFrame09Block0326.size==256)=true := by decide +kernel
theorem rawFrame09Block0326_boundary_checked : decide (rawFrame09Block0325[rawFrame09Block0325.size-1]!.singletonWord < rawFrame09Block0326[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame09Block0326_checked

theorem rawFrame09Block0327_adjacent_checked : adjacentBlockCheck (getRawFrame 9) targetLengths[9]! (getNormalizedTarget 9) (familyProgram 9) rawFrame09Block0327=true := by decide +kernel
theorem rawFrame09Block0327_checked : blockCheck (getRawFrame 9) targetLengths[9]! (getNormalizedTarget 9) rawFrame09Block0327=true := adjacent_block_sound 9 (by decide) rawFrame09Block0327 rawFrame09Block0327_adjacent_checked
theorem rawFrame09Block0327_size_checked : (rawFrame09Block0327.size==256)=true := by decide +kernel
theorem rawFrame09Block0327_boundary_checked : decide (rawFrame09Block0326[rawFrame09Block0326.size-1]!.singletonWord < rawFrame09Block0327[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame09Block0327_checked

theorem rawFrame09Block0328_adjacent_checked : adjacentBlockCheck (getRawFrame 9) targetLengths[9]! (getNormalizedTarget 9) (familyProgram 9) rawFrame09Block0328=true := by decide +kernel
theorem rawFrame09Block0328_checked : blockCheck (getRawFrame 9) targetLengths[9]! (getNormalizedTarget 9) rawFrame09Block0328=true := adjacent_block_sound 9 (by decide) rawFrame09Block0328 rawFrame09Block0328_adjacent_checked
theorem rawFrame09Block0328_size_checked : (rawFrame09Block0328.size==256)=true := by decide +kernel
theorem rawFrame09Block0328_boundary_checked : decide (rawFrame09Block0327[rawFrame09Block0327.size-1]!.singletonWord < rawFrame09Block0328[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame09Block0328_checked

theorem rawFrame09Block0329_adjacent_checked : adjacentBlockCheck (getRawFrame 9) targetLengths[9]! (getNormalizedTarget 9) (familyProgram 9) rawFrame09Block0329=true := by decide +kernel
theorem rawFrame09Block0329_checked : blockCheck (getRawFrame 9) targetLengths[9]! (getNormalizedTarget 9) rawFrame09Block0329=true := adjacent_block_sound 9 (by decide) rawFrame09Block0329 rawFrame09Block0329_adjacent_checked
theorem rawFrame09Block0329_size_checked : (rawFrame09Block0329.size==256)=true := by decide +kernel
theorem rawFrame09Block0329_boundary_checked : decide (rawFrame09Block0328[rawFrame09Block0328.size-1]!.singletonWord < rawFrame09Block0329[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame09Block0329_checked

theorem rawFrame09Block0330_adjacent_checked : adjacentBlockCheck (getRawFrame 9) targetLengths[9]! (getNormalizedTarget 9) (familyProgram 9) rawFrame09Block0330=true := by decide +kernel
theorem rawFrame09Block0330_checked : blockCheck (getRawFrame 9) targetLengths[9]! (getNormalizedTarget 9) rawFrame09Block0330=true := adjacent_block_sound 9 (by decide) rawFrame09Block0330 rawFrame09Block0330_adjacent_checked
theorem rawFrame09Block0330_size_checked : (rawFrame09Block0330.size==256)=true := by decide +kernel
theorem rawFrame09Block0330_boundary_checked : decide (rawFrame09Block0329[rawFrame09Block0329.size-1]!.singletonWord < rawFrame09Block0330[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame09Block0330_checked

theorem rawFrame09Block0331_adjacent_checked : adjacentBlockCheck (getRawFrame 9) targetLengths[9]! (getNormalizedTarget 9) (familyProgram 9) rawFrame09Block0331=true := by decide +kernel
theorem rawFrame09Block0331_checked : blockCheck (getRawFrame 9) targetLengths[9]! (getNormalizedTarget 9) rawFrame09Block0331=true := adjacent_block_sound 9 (by decide) rawFrame09Block0331 rawFrame09Block0331_adjacent_checked
theorem rawFrame09Block0331_size_checked : (rawFrame09Block0331.size==256)=true := by decide +kernel
theorem rawFrame09Block0331_boundary_checked : decide (rawFrame09Block0330[rawFrame09Block0330.size-1]!.singletonWord < rawFrame09Block0331[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame09Block0331_checked

theorem rawFrame09Block0332_adjacent_checked : adjacentBlockCheck (getRawFrame 9) targetLengths[9]! (getNormalizedTarget 9) (familyProgram 9) rawFrame09Block0332=true := by decide +kernel
theorem rawFrame09Block0332_checked : blockCheck (getRawFrame 9) targetLengths[9]! (getNormalizedTarget 9) rawFrame09Block0332=true := adjacent_block_sound 9 (by decide) rawFrame09Block0332 rawFrame09Block0332_adjacent_checked
theorem rawFrame09Block0332_size_checked : (rawFrame09Block0332.size==256)=true := by decide +kernel
theorem rawFrame09Block0332_boundary_checked : decide (rawFrame09Block0331[rawFrame09Block0331.size-1]!.singletonWord < rawFrame09Block0332[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame09Block0332_checked

theorem rawFrame09Block0333_adjacent_checked : adjacentBlockCheck (getRawFrame 9) targetLengths[9]! (getNormalizedTarget 9) (familyProgram 9) rawFrame09Block0333=true := by decide +kernel
theorem rawFrame09Block0333_checked : blockCheck (getRawFrame 9) targetLengths[9]! (getNormalizedTarget 9) rawFrame09Block0333=true := adjacent_block_sound 9 (by decide) rawFrame09Block0333 rawFrame09Block0333_adjacent_checked
theorem rawFrame09Block0333_size_checked : (rawFrame09Block0333.size==256)=true := by decide +kernel
theorem rawFrame09Block0333_boundary_checked : decide (rawFrame09Block0332[rawFrame09Block0332.size-1]!.singletonWord < rawFrame09Block0333[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame09Block0333_checked

theorem rawFrame09Block0334_adjacent_checked : adjacentBlockCheck (getRawFrame 9) targetLengths[9]! (getNormalizedTarget 9) (familyProgram 9) rawFrame09Block0334=true := by decide +kernel
theorem rawFrame09Block0334_checked : blockCheck (getRawFrame 9) targetLengths[9]! (getNormalizedTarget 9) rawFrame09Block0334=true := adjacent_block_sound 9 (by decide) rawFrame09Block0334 rawFrame09Block0334_adjacent_checked
theorem rawFrame09Block0334_size_checked : (rawFrame09Block0334.size==256)=true := by decide +kernel
theorem rawFrame09Block0334_boundary_checked : decide (rawFrame09Block0333[rawFrame09Block0333.size-1]!.singletonWord < rawFrame09Block0334[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame09Block0334_checked

theorem rawFrame09Block0335_adjacent_checked : adjacentBlockCheck (getRawFrame 9) targetLengths[9]! (getNormalizedTarget 9) (familyProgram 9) rawFrame09Block0335=true := by decide +kernel
theorem rawFrame09Block0335_checked : blockCheck (getRawFrame 9) targetLengths[9]! (getNormalizedTarget 9) rawFrame09Block0335=true := adjacent_block_sound 9 (by decide) rawFrame09Block0335 rawFrame09Block0335_adjacent_checked
theorem rawFrame09Block0335_size_checked : (rawFrame09Block0335.size==256)=true := by decide +kernel
theorem rawFrame09Block0335_boundary_checked : decide (rawFrame09Block0334[rawFrame09Block0334.size-1]!.singletonWord < rawFrame09Block0335[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame09Block0335_checked

theorem rawFrame09Block0336_adjacent_checked : adjacentBlockCheck (getRawFrame 9) targetLengths[9]! (getNormalizedTarget 9) (familyProgram 9) rawFrame09Block0336=true := by decide +kernel
theorem rawFrame09Block0336_checked : blockCheck (getRawFrame 9) targetLengths[9]! (getNormalizedTarget 9) rawFrame09Block0336=true := adjacent_block_sound 9 (by decide) rawFrame09Block0336 rawFrame09Block0336_adjacent_checked
theorem rawFrame09Block0336_size_checked : (rawFrame09Block0336.size==256)=true := by decide +kernel
theorem rawFrame09Block0336_boundary_checked : decide (rawFrame09Block0335[rawFrame09Block0335.size-1]!.singletonWord < rawFrame09Block0336[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame09Block0336_checked

theorem rawFrame09Block0337_adjacent_checked : adjacentBlockCheck (getRawFrame 9) targetLengths[9]! (getNormalizedTarget 9) (familyProgram 9) rawFrame09Block0337=true := by decide +kernel
theorem rawFrame09Block0337_checked : blockCheck (getRawFrame 9) targetLengths[9]! (getNormalizedTarget 9) rawFrame09Block0337=true := adjacent_block_sound 9 (by decide) rawFrame09Block0337 rawFrame09Block0337_adjacent_checked
theorem rawFrame09Block0337_size_checked : (rawFrame09Block0337.size==256)=true := by decide +kernel
theorem rawFrame09Block0337_boundary_checked : decide (rawFrame09Block0336[rawFrame09Block0336.size-1]!.singletonWord < rawFrame09Block0337[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame09Block0337_checked

theorem rawFrame09Block0338_adjacent_checked : adjacentBlockCheck (getRawFrame 9) targetLengths[9]! (getNormalizedTarget 9) (familyProgram 9) rawFrame09Block0338=true := by decide +kernel
theorem rawFrame09Block0338_checked : blockCheck (getRawFrame 9) targetLengths[9]! (getNormalizedTarget 9) rawFrame09Block0338=true := adjacent_block_sound 9 (by decide) rawFrame09Block0338 rawFrame09Block0338_adjacent_checked
theorem rawFrame09Block0338_size_checked : (rawFrame09Block0338.size==256)=true := by decide +kernel
theorem rawFrame09Block0338_boundary_checked : decide (rawFrame09Block0337[rawFrame09Block0337.size-1]!.singletonWord < rawFrame09Block0338[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame09Block0338_checked

theorem rawFrame09Block0339_adjacent_checked : adjacentBlockCheck (getRawFrame 9) targetLengths[9]! (getNormalizedTarget 9) (familyProgram 9) rawFrame09Block0339=true := by decide +kernel
theorem rawFrame09Block0339_checked : blockCheck (getRawFrame 9) targetLengths[9]! (getNormalizedTarget 9) rawFrame09Block0339=true := adjacent_block_sound 9 (by decide) rawFrame09Block0339 rawFrame09Block0339_adjacent_checked
theorem rawFrame09Block0339_size_checked : (rawFrame09Block0339.size==256)=true := by decide +kernel
theorem rawFrame09Block0339_boundary_checked : decide (rawFrame09Block0338[rawFrame09Block0338.size-1]!.singletonWord < rawFrame09Block0339[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame09Block0339_checked

theorem rawFrame09Block0340_adjacent_checked : adjacentBlockCheck (getRawFrame 9) targetLengths[9]! (getNormalizedTarget 9) (familyProgram 9) rawFrame09Block0340=true := by decide +kernel
theorem rawFrame09Block0340_checked : blockCheck (getRawFrame 9) targetLengths[9]! (getNormalizedTarget 9) rawFrame09Block0340=true := adjacent_block_sound 9 (by decide) rawFrame09Block0340 rawFrame09Block0340_adjacent_checked
theorem rawFrame09Block0340_size_checked : (rawFrame09Block0340.size==256)=true := by decide +kernel
theorem rawFrame09Block0340_boundary_checked : decide (rawFrame09Block0339[rawFrame09Block0339.size-1]!.singletonWord < rawFrame09Block0340[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame09Block0340_checked

theorem rawFrame09Block0341_adjacent_checked : adjacentBlockCheck (getRawFrame 9) targetLengths[9]! (getNormalizedTarget 9) (familyProgram 9) rawFrame09Block0341=true := by decide +kernel
theorem rawFrame09Block0341_checked : blockCheck (getRawFrame 9) targetLengths[9]! (getNormalizedTarget 9) rawFrame09Block0341=true := adjacent_block_sound 9 (by decide) rawFrame09Block0341 rawFrame09Block0341_adjacent_checked
theorem rawFrame09Block0341_size_checked : (rawFrame09Block0341.size==256)=true := by decide +kernel
theorem rawFrame09Block0341_boundary_checked : decide (rawFrame09Block0340[rawFrame09Block0340.size-1]!.singletonWord < rawFrame09Block0341[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame09Block0341_checked

theorem rawFrame09Block0342_adjacent_checked : adjacentBlockCheck (getRawFrame 9) targetLengths[9]! (getNormalizedTarget 9) (familyProgram 9) rawFrame09Block0342=true := by decide +kernel
theorem rawFrame09Block0342_checked : blockCheck (getRawFrame 9) targetLengths[9]! (getNormalizedTarget 9) rawFrame09Block0342=true := adjacent_block_sound 9 (by decide) rawFrame09Block0342 rawFrame09Block0342_adjacent_checked
theorem rawFrame09Block0342_size_checked : (rawFrame09Block0342.size==256)=true := by decide +kernel
theorem rawFrame09Block0342_boundary_checked : decide (rawFrame09Block0341[rawFrame09Block0341.size-1]!.singletonWord < rawFrame09Block0342[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame09Block0342_checked

theorem rawFrame09Block0343_adjacent_checked : adjacentBlockCheck (getRawFrame 9) targetLengths[9]! (getNormalizedTarget 9) (familyProgram 9) rawFrame09Block0343=true := by decide +kernel
theorem rawFrame09Block0343_checked : blockCheck (getRawFrame 9) targetLengths[9]! (getNormalizedTarget 9) rawFrame09Block0343=true := adjacent_block_sound 9 (by decide) rawFrame09Block0343 rawFrame09Block0343_adjacent_checked
theorem rawFrame09Block0343_size_checked : (rawFrame09Block0343.size==256)=true := by decide +kernel
theorem rawFrame09Block0343_boundary_checked : decide (rawFrame09Block0342[rawFrame09Block0342.size-1]!.singletonWord < rawFrame09Block0343[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame09Block0343_checked

theorem rawFrame09Block0344_adjacent_checked : adjacentBlockCheck (getRawFrame 9) targetLengths[9]! (getNormalizedTarget 9) (familyProgram 9) rawFrame09Block0344=true := by decide +kernel
theorem rawFrame09Block0344_checked : blockCheck (getRawFrame 9) targetLengths[9]! (getNormalizedTarget 9) rawFrame09Block0344=true := adjacent_block_sound 9 (by decide) rawFrame09Block0344 rawFrame09Block0344_adjacent_checked
theorem rawFrame09Block0344_size_checked : (rawFrame09Block0344.size==256)=true := by decide +kernel
theorem rawFrame09Block0344_boundary_checked : decide (rawFrame09Block0343[rawFrame09Block0343.size-1]!.singletonWord < rawFrame09Block0344[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame09Block0344_checked

theorem rawFrame09Block0345_adjacent_checked : adjacentBlockCheck (getRawFrame 9) targetLengths[9]! (getNormalizedTarget 9) (familyProgram 9) rawFrame09Block0345=true := by decide +kernel
theorem rawFrame09Block0345_checked : blockCheck (getRawFrame 9) targetLengths[9]! (getNormalizedTarget 9) rawFrame09Block0345=true := adjacent_block_sound 9 (by decide) rawFrame09Block0345 rawFrame09Block0345_adjacent_checked
theorem rawFrame09Block0345_size_checked : (rawFrame09Block0345.size==256)=true := by decide +kernel
theorem rawFrame09Block0345_boundary_checked : decide (rawFrame09Block0344[rawFrame09Block0344.size-1]!.singletonWord < rawFrame09Block0345[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame09Block0345_checked

theorem rawFrame09Block0346_adjacent_checked : adjacentBlockCheck (getRawFrame 9) targetLengths[9]! (getNormalizedTarget 9) (familyProgram 9) rawFrame09Block0346=true := by decide +kernel
theorem rawFrame09Block0346_checked : blockCheck (getRawFrame 9) targetLengths[9]! (getNormalizedTarget 9) rawFrame09Block0346=true := adjacent_block_sound 9 (by decide) rawFrame09Block0346 rawFrame09Block0346_adjacent_checked
theorem rawFrame09Block0346_size_checked : (rawFrame09Block0346.size==256)=true := by decide +kernel
theorem rawFrame09Block0346_boundary_checked : decide (rawFrame09Block0345[rawFrame09Block0345.size-1]!.singletonWord < rawFrame09Block0346[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame09Block0346_checked

theorem rawFrame09Block0347_adjacent_checked : adjacentBlockCheck (getRawFrame 9) targetLengths[9]! (getNormalizedTarget 9) (familyProgram 9) rawFrame09Block0347=true := by decide +kernel
theorem rawFrame09Block0347_checked : blockCheck (getRawFrame 9) targetLengths[9]! (getNormalizedTarget 9) rawFrame09Block0347=true := adjacent_block_sound 9 (by decide) rawFrame09Block0347 rawFrame09Block0347_adjacent_checked
theorem rawFrame09Block0347_size_checked : (rawFrame09Block0347.size==256)=true := by decide +kernel
theorem rawFrame09Block0347_boundary_checked : decide (rawFrame09Block0346[rawFrame09Block0346.size-1]!.singletonWord < rawFrame09Block0347[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame09Block0347_checked

theorem rawFrame09Block0348_adjacent_checked : adjacentBlockCheck (getRawFrame 9) targetLengths[9]! (getNormalizedTarget 9) (familyProgram 9) rawFrame09Block0348=true := by decide +kernel
theorem rawFrame09Block0348_checked : blockCheck (getRawFrame 9) targetLengths[9]! (getNormalizedTarget 9) rawFrame09Block0348=true := adjacent_block_sound 9 (by decide) rawFrame09Block0348 rawFrame09Block0348_adjacent_checked
theorem rawFrame09Block0348_size_checked : (rawFrame09Block0348.size==256)=true := by decide +kernel
theorem rawFrame09Block0348_boundary_checked : decide (rawFrame09Block0347[rawFrame09Block0347.size-1]!.singletonWord < rawFrame09Block0348[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame09Block0348_checked

theorem rawFrame09Block0349_adjacent_checked : adjacentBlockCheck (getRawFrame 9) targetLengths[9]! (getNormalizedTarget 9) (familyProgram 9) rawFrame09Block0349=true := by decide +kernel
theorem rawFrame09Block0349_checked : blockCheck (getRawFrame 9) targetLengths[9]! (getNormalizedTarget 9) rawFrame09Block0349=true := adjacent_block_sound 9 (by decide) rawFrame09Block0349 rawFrame09Block0349_adjacent_checked
theorem rawFrame09Block0349_size_checked : (rawFrame09Block0349.size==256)=true := by decide +kernel
theorem rawFrame09Block0349_boundary_checked : decide (rawFrame09Block0348[rawFrame09Block0348.size-1]!.singletonWord < rawFrame09Block0349[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame09Block0349_checked

theorem rawFrame09Block0350_adjacent_checked : adjacentBlockCheck (getRawFrame 9) targetLengths[9]! (getNormalizedTarget 9) (familyProgram 9) rawFrame09Block0350=true := by decide +kernel
theorem rawFrame09Block0350_checked : blockCheck (getRawFrame 9) targetLengths[9]! (getNormalizedTarget 9) rawFrame09Block0350=true := adjacent_block_sound 9 (by decide) rawFrame09Block0350 rawFrame09Block0350_adjacent_checked
theorem rawFrame09Block0350_size_checked : (rawFrame09Block0350.size==256)=true := by decide +kernel
theorem rawFrame09Block0350_boundary_checked : decide (rawFrame09Block0349[rawFrame09Block0349.size-1]!.singletonWord < rawFrame09Block0350[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame09Block0350_checked

theorem rawFrame09Block0351_adjacent_checked : adjacentBlockCheck (getRawFrame 9) targetLengths[9]! (getNormalizedTarget 9) (familyProgram 9) rawFrame09Block0351=true := by decide +kernel
theorem rawFrame09Block0351_checked : blockCheck (getRawFrame 9) targetLengths[9]! (getNormalizedTarget 9) rawFrame09Block0351=true := adjacent_block_sound 9 (by decide) rawFrame09Block0351 rawFrame09Block0351_adjacent_checked
theorem rawFrame09Block0351_size_checked : (rawFrame09Block0351.size==256)=true := by decide +kernel
theorem rawFrame09Block0351_boundary_checked : decide (rawFrame09Block0350[rawFrame09Block0350.size-1]!.singletonWord < rawFrame09Block0351[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame09Block0351_checked

end TanukiP62.RawSyndromeCover.CertificateData
