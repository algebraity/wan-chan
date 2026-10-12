import P_6_2.output_graph_raw_syndrome_cover_verification.Frame00Part166
import P_6_2.output_graph_raw_syndrome_cover_verification.Frames
import P_6_2.output_graph_raw_syndrome_cover_verification.NormalizedTargets
import P_6_2.output_graph_raw_syndrome_cover_verification.Checks
import P_6_2.output_graph_raw_syndrome_cover_verification.AdjacentListEvaluation
import P_6_2.output_graph_raw_syndrome_cover_verification.Frame00Part165
namespace TanukiP62.RawSyndromeCover.CertificateData
open CoordinateSwapEvaluation
set_option maxHeartbeats 0
set_option maxRecDepth 100000

theorem rawFrame00Block5312_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block5312=true := by decide +kernel
theorem rawFrame00Block5312_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block5312=true := adjacent_block_sound 0 (by decide) rawFrame00Block5312 rawFrame00Block5312_adjacent_checked
theorem rawFrame00Block5312_size_checked : (rawFrame00Block5312.size==256)=true := by decide +kernel
theorem rawFrame00Block5312_boundary_checked : decide (rawFrame00Block5311[rawFrame00Block5311.size-1]!.singletonWord < rawFrame00Block5312[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block5312_checked

theorem rawFrame00Block5313_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block5313=true := by decide +kernel
theorem rawFrame00Block5313_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block5313=true := adjacent_block_sound 0 (by decide) rawFrame00Block5313 rawFrame00Block5313_adjacent_checked
theorem rawFrame00Block5313_size_checked : (rawFrame00Block5313.size==256)=true := by decide +kernel
theorem rawFrame00Block5313_boundary_checked : decide (rawFrame00Block5312[rawFrame00Block5312.size-1]!.singletonWord < rawFrame00Block5313[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block5313_checked

theorem rawFrame00Block5314_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block5314=true := by decide +kernel
theorem rawFrame00Block5314_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block5314=true := adjacent_block_sound 0 (by decide) rawFrame00Block5314 rawFrame00Block5314_adjacent_checked
theorem rawFrame00Block5314_size_checked : (rawFrame00Block5314.size==256)=true := by decide +kernel
theorem rawFrame00Block5314_boundary_checked : decide (rawFrame00Block5313[rawFrame00Block5313.size-1]!.singletonWord < rawFrame00Block5314[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block5314_checked

theorem rawFrame00Block5315_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block5315=true := by decide +kernel
theorem rawFrame00Block5315_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block5315=true := adjacent_block_sound 0 (by decide) rawFrame00Block5315 rawFrame00Block5315_adjacent_checked
theorem rawFrame00Block5315_size_checked : (rawFrame00Block5315.size==256)=true := by decide +kernel
theorem rawFrame00Block5315_boundary_checked : decide (rawFrame00Block5314[rawFrame00Block5314.size-1]!.singletonWord < rawFrame00Block5315[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block5315_checked

theorem rawFrame00Block5316_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block5316=true := by decide +kernel
theorem rawFrame00Block5316_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block5316=true := adjacent_block_sound 0 (by decide) rawFrame00Block5316 rawFrame00Block5316_adjacent_checked
theorem rawFrame00Block5316_size_checked : (rawFrame00Block5316.size==256)=true := by decide +kernel
theorem rawFrame00Block5316_boundary_checked : decide (rawFrame00Block5315[rawFrame00Block5315.size-1]!.singletonWord < rawFrame00Block5316[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block5316_checked

theorem rawFrame00Block5317_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block5317=true := by decide +kernel
theorem rawFrame00Block5317_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block5317=true := adjacent_block_sound 0 (by decide) rawFrame00Block5317 rawFrame00Block5317_adjacent_checked
theorem rawFrame00Block5317_size_checked : (rawFrame00Block5317.size==256)=true := by decide +kernel
theorem rawFrame00Block5317_boundary_checked : decide (rawFrame00Block5316[rawFrame00Block5316.size-1]!.singletonWord < rawFrame00Block5317[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block5317_checked

theorem rawFrame00Block5318_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block5318=true := by decide +kernel
theorem rawFrame00Block5318_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block5318=true := adjacent_block_sound 0 (by decide) rawFrame00Block5318 rawFrame00Block5318_adjacent_checked
theorem rawFrame00Block5318_size_checked : (rawFrame00Block5318.size==256)=true := by decide +kernel
theorem rawFrame00Block5318_boundary_checked : decide (rawFrame00Block5317[rawFrame00Block5317.size-1]!.singletonWord < rawFrame00Block5318[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block5318_checked

theorem rawFrame00Block5319_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block5319=true := by decide +kernel
theorem rawFrame00Block5319_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block5319=true := adjacent_block_sound 0 (by decide) rawFrame00Block5319 rawFrame00Block5319_adjacent_checked
theorem rawFrame00Block5319_size_checked : (rawFrame00Block5319.size==256)=true := by decide +kernel
theorem rawFrame00Block5319_boundary_checked : decide (rawFrame00Block5318[rawFrame00Block5318.size-1]!.singletonWord < rawFrame00Block5319[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block5319_checked

theorem rawFrame00Block5320_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block5320=true := by decide +kernel
theorem rawFrame00Block5320_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block5320=true := adjacent_block_sound 0 (by decide) rawFrame00Block5320 rawFrame00Block5320_adjacent_checked
theorem rawFrame00Block5320_size_checked : (rawFrame00Block5320.size==256)=true := by decide +kernel
theorem rawFrame00Block5320_boundary_checked : decide (rawFrame00Block5319[rawFrame00Block5319.size-1]!.singletonWord < rawFrame00Block5320[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block5320_checked

theorem rawFrame00Block5321_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block5321=true := by decide +kernel
theorem rawFrame00Block5321_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block5321=true := adjacent_block_sound 0 (by decide) rawFrame00Block5321 rawFrame00Block5321_adjacent_checked
theorem rawFrame00Block5321_size_checked : (rawFrame00Block5321.size==256)=true := by decide +kernel
theorem rawFrame00Block5321_boundary_checked : decide (rawFrame00Block5320[rawFrame00Block5320.size-1]!.singletonWord < rawFrame00Block5321[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block5321_checked

theorem rawFrame00Block5322_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block5322=true := by decide +kernel
theorem rawFrame00Block5322_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block5322=true := adjacent_block_sound 0 (by decide) rawFrame00Block5322 rawFrame00Block5322_adjacent_checked
theorem rawFrame00Block5322_size_checked : (rawFrame00Block5322.size==256)=true := by decide +kernel
theorem rawFrame00Block5322_boundary_checked : decide (rawFrame00Block5321[rawFrame00Block5321.size-1]!.singletonWord < rawFrame00Block5322[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block5322_checked

theorem rawFrame00Block5323_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block5323=true := by decide +kernel
theorem rawFrame00Block5323_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block5323=true := adjacent_block_sound 0 (by decide) rawFrame00Block5323 rawFrame00Block5323_adjacent_checked
theorem rawFrame00Block5323_size_checked : (rawFrame00Block5323.size==256)=true := by decide +kernel
theorem rawFrame00Block5323_boundary_checked : decide (rawFrame00Block5322[rawFrame00Block5322.size-1]!.singletonWord < rawFrame00Block5323[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block5323_checked

theorem rawFrame00Block5324_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block5324=true := by decide +kernel
theorem rawFrame00Block5324_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block5324=true := adjacent_block_sound 0 (by decide) rawFrame00Block5324 rawFrame00Block5324_adjacent_checked
theorem rawFrame00Block5324_size_checked : (rawFrame00Block5324.size==256)=true := by decide +kernel
theorem rawFrame00Block5324_boundary_checked : decide (rawFrame00Block5323[rawFrame00Block5323.size-1]!.singletonWord < rawFrame00Block5324[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block5324_checked

theorem rawFrame00Block5325_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block5325=true := by decide +kernel
theorem rawFrame00Block5325_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block5325=true := adjacent_block_sound 0 (by decide) rawFrame00Block5325 rawFrame00Block5325_adjacent_checked
theorem rawFrame00Block5325_size_checked : (rawFrame00Block5325.size==256)=true := by decide +kernel
theorem rawFrame00Block5325_boundary_checked : decide (rawFrame00Block5324[rawFrame00Block5324.size-1]!.singletonWord < rawFrame00Block5325[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block5325_checked

theorem rawFrame00Block5326_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block5326=true := by decide +kernel
theorem rawFrame00Block5326_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block5326=true := adjacent_block_sound 0 (by decide) rawFrame00Block5326 rawFrame00Block5326_adjacent_checked
theorem rawFrame00Block5326_size_checked : (rawFrame00Block5326.size==256)=true := by decide +kernel
theorem rawFrame00Block5326_boundary_checked : decide (rawFrame00Block5325[rawFrame00Block5325.size-1]!.singletonWord < rawFrame00Block5326[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block5326_checked

theorem rawFrame00Block5327_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block5327=true := by decide +kernel
theorem rawFrame00Block5327_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block5327=true := adjacent_block_sound 0 (by decide) rawFrame00Block5327 rawFrame00Block5327_adjacent_checked
theorem rawFrame00Block5327_size_checked : (rawFrame00Block5327.size==256)=true := by decide +kernel
theorem rawFrame00Block5327_boundary_checked : decide (rawFrame00Block5326[rawFrame00Block5326.size-1]!.singletonWord < rawFrame00Block5327[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block5327_checked

theorem rawFrame00Block5328_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block5328=true := by decide +kernel
theorem rawFrame00Block5328_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block5328=true := adjacent_block_sound 0 (by decide) rawFrame00Block5328 rawFrame00Block5328_adjacent_checked
theorem rawFrame00Block5328_size_checked : (rawFrame00Block5328.size==256)=true := by decide +kernel
theorem rawFrame00Block5328_boundary_checked : decide (rawFrame00Block5327[rawFrame00Block5327.size-1]!.singletonWord < rawFrame00Block5328[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block5328_checked

theorem rawFrame00Block5329_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block5329=true := by decide +kernel
theorem rawFrame00Block5329_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block5329=true := adjacent_block_sound 0 (by decide) rawFrame00Block5329 rawFrame00Block5329_adjacent_checked
theorem rawFrame00Block5329_size_checked : (rawFrame00Block5329.size==256)=true := by decide +kernel
theorem rawFrame00Block5329_boundary_checked : decide (rawFrame00Block5328[rawFrame00Block5328.size-1]!.singletonWord < rawFrame00Block5329[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block5329_checked

theorem rawFrame00Block5330_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block5330=true := by decide +kernel
theorem rawFrame00Block5330_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block5330=true := adjacent_block_sound 0 (by decide) rawFrame00Block5330 rawFrame00Block5330_adjacent_checked
theorem rawFrame00Block5330_size_checked : (rawFrame00Block5330.size==256)=true := by decide +kernel
theorem rawFrame00Block5330_boundary_checked : decide (rawFrame00Block5329[rawFrame00Block5329.size-1]!.singletonWord < rawFrame00Block5330[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block5330_checked

theorem rawFrame00Block5331_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block5331=true := by decide +kernel
theorem rawFrame00Block5331_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block5331=true := adjacent_block_sound 0 (by decide) rawFrame00Block5331 rawFrame00Block5331_adjacent_checked
theorem rawFrame00Block5331_size_checked : (rawFrame00Block5331.size==256)=true := by decide +kernel
theorem rawFrame00Block5331_boundary_checked : decide (rawFrame00Block5330[rawFrame00Block5330.size-1]!.singletonWord < rawFrame00Block5331[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block5331_checked

theorem rawFrame00Block5332_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block5332=true := by decide +kernel
theorem rawFrame00Block5332_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block5332=true := adjacent_block_sound 0 (by decide) rawFrame00Block5332 rawFrame00Block5332_adjacent_checked
theorem rawFrame00Block5332_size_checked : (rawFrame00Block5332.size==256)=true := by decide +kernel
theorem rawFrame00Block5332_boundary_checked : decide (rawFrame00Block5331[rawFrame00Block5331.size-1]!.singletonWord < rawFrame00Block5332[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block5332_checked

theorem rawFrame00Block5333_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block5333=true := by decide +kernel
theorem rawFrame00Block5333_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block5333=true := adjacent_block_sound 0 (by decide) rawFrame00Block5333 rawFrame00Block5333_adjacent_checked
theorem rawFrame00Block5333_size_checked : (rawFrame00Block5333.size==256)=true := by decide +kernel
theorem rawFrame00Block5333_boundary_checked : decide (rawFrame00Block5332[rawFrame00Block5332.size-1]!.singletonWord < rawFrame00Block5333[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block5333_checked

theorem rawFrame00Block5334_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block5334=true := by decide +kernel
theorem rawFrame00Block5334_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block5334=true := adjacent_block_sound 0 (by decide) rawFrame00Block5334 rawFrame00Block5334_adjacent_checked
theorem rawFrame00Block5334_size_checked : (rawFrame00Block5334.size==256)=true := by decide +kernel
theorem rawFrame00Block5334_boundary_checked : decide (rawFrame00Block5333[rawFrame00Block5333.size-1]!.singletonWord < rawFrame00Block5334[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block5334_checked

theorem rawFrame00Block5335_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block5335=true := by decide +kernel
theorem rawFrame00Block5335_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block5335=true := adjacent_block_sound 0 (by decide) rawFrame00Block5335 rawFrame00Block5335_adjacent_checked
theorem rawFrame00Block5335_size_checked : (rawFrame00Block5335.size==256)=true := by decide +kernel
theorem rawFrame00Block5335_boundary_checked : decide (rawFrame00Block5334[rawFrame00Block5334.size-1]!.singletonWord < rawFrame00Block5335[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block5335_checked

theorem rawFrame00Block5336_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block5336=true := by decide +kernel
theorem rawFrame00Block5336_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block5336=true := adjacent_block_sound 0 (by decide) rawFrame00Block5336 rawFrame00Block5336_adjacent_checked
theorem rawFrame00Block5336_size_checked : (rawFrame00Block5336.size==256)=true := by decide +kernel
theorem rawFrame00Block5336_boundary_checked : decide (rawFrame00Block5335[rawFrame00Block5335.size-1]!.singletonWord < rawFrame00Block5336[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block5336_checked

theorem rawFrame00Block5337_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block5337=true := by decide +kernel
theorem rawFrame00Block5337_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block5337=true := adjacent_block_sound 0 (by decide) rawFrame00Block5337 rawFrame00Block5337_adjacent_checked
theorem rawFrame00Block5337_size_checked : (rawFrame00Block5337.size==256)=true := by decide +kernel
theorem rawFrame00Block5337_boundary_checked : decide (rawFrame00Block5336[rawFrame00Block5336.size-1]!.singletonWord < rawFrame00Block5337[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block5337_checked

theorem rawFrame00Block5338_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block5338=true := by decide +kernel
theorem rawFrame00Block5338_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block5338=true := adjacent_block_sound 0 (by decide) rawFrame00Block5338 rawFrame00Block5338_adjacent_checked
theorem rawFrame00Block5338_size_checked : (rawFrame00Block5338.size==256)=true := by decide +kernel
theorem rawFrame00Block5338_boundary_checked : decide (rawFrame00Block5337[rawFrame00Block5337.size-1]!.singletonWord < rawFrame00Block5338[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block5338_checked

theorem rawFrame00Block5339_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block5339=true := by decide +kernel
theorem rawFrame00Block5339_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block5339=true := adjacent_block_sound 0 (by decide) rawFrame00Block5339 rawFrame00Block5339_adjacent_checked
theorem rawFrame00Block5339_size_checked : (rawFrame00Block5339.size==256)=true := by decide +kernel
theorem rawFrame00Block5339_boundary_checked : decide (rawFrame00Block5338[rawFrame00Block5338.size-1]!.singletonWord < rawFrame00Block5339[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block5339_checked

theorem rawFrame00Block5340_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block5340=true := by decide +kernel
theorem rawFrame00Block5340_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block5340=true := adjacent_block_sound 0 (by decide) rawFrame00Block5340 rawFrame00Block5340_adjacent_checked
theorem rawFrame00Block5340_size_checked : (rawFrame00Block5340.size==256)=true := by decide +kernel
theorem rawFrame00Block5340_boundary_checked : decide (rawFrame00Block5339[rawFrame00Block5339.size-1]!.singletonWord < rawFrame00Block5340[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block5340_checked

theorem rawFrame00Block5341_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block5341=true := by decide +kernel
theorem rawFrame00Block5341_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block5341=true := adjacent_block_sound 0 (by decide) rawFrame00Block5341 rawFrame00Block5341_adjacent_checked
theorem rawFrame00Block5341_size_checked : (rawFrame00Block5341.size==256)=true := by decide +kernel
theorem rawFrame00Block5341_boundary_checked : decide (rawFrame00Block5340[rawFrame00Block5340.size-1]!.singletonWord < rawFrame00Block5341[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block5341_checked

theorem rawFrame00Block5342_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block5342=true := by decide +kernel
theorem rawFrame00Block5342_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block5342=true := adjacent_block_sound 0 (by decide) rawFrame00Block5342 rawFrame00Block5342_adjacent_checked
theorem rawFrame00Block5342_size_checked : (rawFrame00Block5342.size==256)=true := by decide +kernel
theorem rawFrame00Block5342_boundary_checked : decide (rawFrame00Block5341[rawFrame00Block5341.size-1]!.singletonWord < rawFrame00Block5342[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block5342_checked

theorem rawFrame00Block5343_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block5343=true := by decide +kernel
theorem rawFrame00Block5343_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block5343=true := adjacent_block_sound 0 (by decide) rawFrame00Block5343 rawFrame00Block5343_adjacent_checked
theorem rawFrame00Block5343_size_checked : (rawFrame00Block5343.size==256)=true := by decide +kernel
theorem rawFrame00Block5343_boundary_checked : decide (rawFrame00Block5342[rawFrame00Block5342.size-1]!.singletonWord < rawFrame00Block5343[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block5343_checked

end TanukiP62.RawSyndromeCover.CertificateData
