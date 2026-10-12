import P_6_2.output_graph_raw_syndrome_cover_verification.Frame00Part165
import P_6_2.output_graph_raw_syndrome_cover_verification.Frames
import P_6_2.output_graph_raw_syndrome_cover_verification.NormalizedTargets
import P_6_2.output_graph_raw_syndrome_cover_verification.Checks
import P_6_2.output_graph_raw_syndrome_cover_verification.AdjacentListEvaluation
import P_6_2.output_graph_raw_syndrome_cover_verification.Frame00Part164
namespace TanukiP62.RawSyndromeCover.CertificateData
open CoordinateSwapEvaluation
set_option maxHeartbeats 0
set_option maxRecDepth 100000

theorem rawFrame00Block5280_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block5280=true := by decide +kernel
theorem rawFrame00Block5280_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block5280=true := adjacent_block_sound 0 (by decide) rawFrame00Block5280 rawFrame00Block5280_adjacent_checked
theorem rawFrame00Block5280_size_checked : (rawFrame00Block5280.size==256)=true := by decide +kernel
theorem rawFrame00Block5280_boundary_checked : decide (rawFrame00Block5279[rawFrame00Block5279.size-1]!.singletonWord < rawFrame00Block5280[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block5280_checked

theorem rawFrame00Block5281_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block5281=true := by decide +kernel
theorem rawFrame00Block5281_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block5281=true := adjacent_block_sound 0 (by decide) rawFrame00Block5281 rawFrame00Block5281_adjacent_checked
theorem rawFrame00Block5281_size_checked : (rawFrame00Block5281.size==256)=true := by decide +kernel
theorem rawFrame00Block5281_boundary_checked : decide (rawFrame00Block5280[rawFrame00Block5280.size-1]!.singletonWord < rawFrame00Block5281[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block5281_checked

theorem rawFrame00Block5282_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block5282=true := by decide +kernel
theorem rawFrame00Block5282_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block5282=true := adjacent_block_sound 0 (by decide) rawFrame00Block5282 rawFrame00Block5282_adjacent_checked
theorem rawFrame00Block5282_size_checked : (rawFrame00Block5282.size==256)=true := by decide +kernel
theorem rawFrame00Block5282_boundary_checked : decide (rawFrame00Block5281[rawFrame00Block5281.size-1]!.singletonWord < rawFrame00Block5282[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block5282_checked

theorem rawFrame00Block5283_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block5283=true := by decide +kernel
theorem rawFrame00Block5283_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block5283=true := adjacent_block_sound 0 (by decide) rawFrame00Block5283 rawFrame00Block5283_adjacent_checked
theorem rawFrame00Block5283_size_checked : (rawFrame00Block5283.size==256)=true := by decide +kernel
theorem rawFrame00Block5283_boundary_checked : decide (rawFrame00Block5282[rawFrame00Block5282.size-1]!.singletonWord < rawFrame00Block5283[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block5283_checked

theorem rawFrame00Block5284_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block5284=true := by decide +kernel
theorem rawFrame00Block5284_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block5284=true := adjacent_block_sound 0 (by decide) rawFrame00Block5284 rawFrame00Block5284_adjacent_checked
theorem rawFrame00Block5284_size_checked : (rawFrame00Block5284.size==256)=true := by decide +kernel
theorem rawFrame00Block5284_boundary_checked : decide (rawFrame00Block5283[rawFrame00Block5283.size-1]!.singletonWord < rawFrame00Block5284[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block5284_checked

theorem rawFrame00Block5285_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block5285=true := by decide +kernel
theorem rawFrame00Block5285_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block5285=true := adjacent_block_sound 0 (by decide) rawFrame00Block5285 rawFrame00Block5285_adjacent_checked
theorem rawFrame00Block5285_size_checked : (rawFrame00Block5285.size==256)=true := by decide +kernel
theorem rawFrame00Block5285_boundary_checked : decide (rawFrame00Block5284[rawFrame00Block5284.size-1]!.singletonWord < rawFrame00Block5285[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block5285_checked

theorem rawFrame00Block5286_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block5286=true := by decide +kernel
theorem rawFrame00Block5286_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block5286=true := adjacent_block_sound 0 (by decide) rawFrame00Block5286 rawFrame00Block5286_adjacent_checked
theorem rawFrame00Block5286_size_checked : (rawFrame00Block5286.size==256)=true := by decide +kernel
theorem rawFrame00Block5286_boundary_checked : decide (rawFrame00Block5285[rawFrame00Block5285.size-1]!.singletonWord < rawFrame00Block5286[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block5286_checked

theorem rawFrame00Block5287_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block5287=true := by decide +kernel
theorem rawFrame00Block5287_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block5287=true := adjacent_block_sound 0 (by decide) rawFrame00Block5287 rawFrame00Block5287_adjacent_checked
theorem rawFrame00Block5287_size_checked : (rawFrame00Block5287.size==256)=true := by decide +kernel
theorem rawFrame00Block5287_boundary_checked : decide (rawFrame00Block5286[rawFrame00Block5286.size-1]!.singletonWord < rawFrame00Block5287[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block5287_checked

theorem rawFrame00Block5288_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block5288=true := by decide +kernel
theorem rawFrame00Block5288_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block5288=true := adjacent_block_sound 0 (by decide) rawFrame00Block5288 rawFrame00Block5288_adjacent_checked
theorem rawFrame00Block5288_size_checked : (rawFrame00Block5288.size==256)=true := by decide +kernel
theorem rawFrame00Block5288_boundary_checked : decide (rawFrame00Block5287[rawFrame00Block5287.size-1]!.singletonWord < rawFrame00Block5288[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block5288_checked

theorem rawFrame00Block5289_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block5289=true := by decide +kernel
theorem rawFrame00Block5289_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block5289=true := adjacent_block_sound 0 (by decide) rawFrame00Block5289 rawFrame00Block5289_adjacent_checked
theorem rawFrame00Block5289_size_checked : (rawFrame00Block5289.size==256)=true := by decide +kernel
theorem rawFrame00Block5289_boundary_checked : decide (rawFrame00Block5288[rawFrame00Block5288.size-1]!.singletonWord < rawFrame00Block5289[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block5289_checked

theorem rawFrame00Block5290_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block5290=true := by decide +kernel
theorem rawFrame00Block5290_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block5290=true := adjacent_block_sound 0 (by decide) rawFrame00Block5290 rawFrame00Block5290_adjacent_checked
theorem rawFrame00Block5290_size_checked : (rawFrame00Block5290.size==256)=true := by decide +kernel
theorem rawFrame00Block5290_boundary_checked : decide (rawFrame00Block5289[rawFrame00Block5289.size-1]!.singletonWord < rawFrame00Block5290[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block5290_checked

theorem rawFrame00Block5291_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block5291=true := by decide +kernel
theorem rawFrame00Block5291_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block5291=true := adjacent_block_sound 0 (by decide) rawFrame00Block5291 rawFrame00Block5291_adjacent_checked
theorem rawFrame00Block5291_size_checked : (rawFrame00Block5291.size==256)=true := by decide +kernel
theorem rawFrame00Block5291_boundary_checked : decide (rawFrame00Block5290[rawFrame00Block5290.size-1]!.singletonWord < rawFrame00Block5291[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block5291_checked

theorem rawFrame00Block5292_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block5292=true := by decide +kernel
theorem rawFrame00Block5292_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block5292=true := adjacent_block_sound 0 (by decide) rawFrame00Block5292 rawFrame00Block5292_adjacent_checked
theorem rawFrame00Block5292_size_checked : (rawFrame00Block5292.size==256)=true := by decide +kernel
theorem rawFrame00Block5292_boundary_checked : decide (rawFrame00Block5291[rawFrame00Block5291.size-1]!.singletonWord < rawFrame00Block5292[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block5292_checked

theorem rawFrame00Block5293_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block5293=true := by decide +kernel
theorem rawFrame00Block5293_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block5293=true := adjacent_block_sound 0 (by decide) rawFrame00Block5293 rawFrame00Block5293_adjacent_checked
theorem rawFrame00Block5293_size_checked : (rawFrame00Block5293.size==256)=true := by decide +kernel
theorem rawFrame00Block5293_boundary_checked : decide (rawFrame00Block5292[rawFrame00Block5292.size-1]!.singletonWord < rawFrame00Block5293[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block5293_checked

theorem rawFrame00Block5294_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block5294=true := by decide +kernel
theorem rawFrame00Block5294_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block5294=true := adjacent_block_sound 0 (by decide) rawFrame00Block5294 rawFrame00Block5294_adjacent_checked
theorem rawFrame00Block5294_size_checked : (rawFrame00Block5294.size==256)=true := by decide +kernel
theorem rawFrame00Block5294_boundary_checked : decide (rawFrame00Block5293[rawFrame00Block5293.size-1]!.singletonWord < rawFrame00Block5294[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block5294_checked

theorem rawFrame00Block5295_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block5295=true := by decide +kernel
theorem rawFrame00Block5295_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block5295=true := adjacent_block_sound 0 (by decide) rawFrame00Block5295 rawFrame00Block5295_adjacent_checked
theorem rawFrame00Block5295_size_checked : (rawFrame00Block5295.size==256)=true := by decide +kernel
theorem rawFrame00Block5295_boundary_checked : decide (rawFrame00Block5294[rawFrame00Block5294.size-1]!.singletonWord < rawFrame00Block5295[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block5295_checked

theorem rawFrame00Block5296_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block5296=true := by decide +kernel
theorem rawFrame00Block5296_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block5296=true := adjacent_block_sound 0 (by decide) rawFrame00Block5296 rawFrame00Block5296_adjacent_checked
theorem rawFrame00Block5296_size_checked : (rawFrame00Block5296.size==256)=true := by decide +kernel
theorem rawFrame00Block5296_boundary_checked : decide (rawFrame00Block5295[rawFrame00Block5295.size-1]!.singletonWord < rawFrame00Block5296[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block5296_checked

theorem rawFrame00Block5297_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block5297=true := by decide +kernel
theorem rawFrame00Block5297_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block5297=true := adjacent_block_sound 0 (by decide) rawFrame00Block5297 rawFrame00Block5297_adjacent_checked
theorem rawFrame00Block5297_size_checked : (rawFrame00Block5297.size==256)=true := by decide +kernel
theorem rawFrame00Block5297_boundary_checked : decide (rawFrame00Block5296[rawFrame00Block5296.size-1]!.singletonWord < rawFrame00Block5297[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block5297_checked

theorem rawFrame00Block5298_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block5298=true := by decide +kernel
theorem rawFrame00Block5298_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block5298=true := adjacent_block_sound 0 (by decide) rawFrame00Block5298 rawFrame00Block5298_adjacent_checked
theorem rawFrame00Block5298_size_checked : (rawFrame00Block5298.size==256)=true := by decide +kernel
theorem rawFrame00Block5298_boundary_checked : decide (rawFrame00Block5297[rawFrame00Block5297.size-1]!.singletonWord < rawFrame00Block5298[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block5298_checked

theorem rawFrame00Block5299_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block5299=true := by decide +kernel
theorem rawFrame00Block5299_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block5299=true := adjacent_block_sound 0 (by decide) rawFrame00Block5299 rawFrame00Block5299_adjacent_checked
theorem rawFrame00Block5299_size_checked : (rawFrame00Block5299.size==256)=true := by decide +kernel
theorem rawFrame00Block5299_boundary_checked : decide (rawFrame00Block5298[rawFrame00Block5298.size-1]!.singletonWord < rawFrame00Block5299[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block5299_checked

theorem rawFrame00Block5300_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block5300=true := by decide +kernel
theorem rawFrame00Block5300_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block5300=true := adjacent_block_sound 0 (by decide) rawFrame00Block5300 rawFrame00Block5300_adjacent_checked
theorem rawFrame00Block5300_size_checked : (rawFrame00Block5300.size==256)=true := by decide +kernel
theorem rawFrame00Block5300_boundary_checked : decide (rawFrame00Block5299[rawFrame00Block5299.size-1]!.singletonWord < rawFrame00Block5300[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block5300_checked

theorem rawFrame00Block5301_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block5301=true := by decide +kernel
theorem rawFrame00Block5301_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block5301=true := adjacent_block_sound 0 (by decide) rawFrame00Block5301 rawFrame00Block5301_adjacent_checked
theorem rawFrame00Block5301_size_checked : (rawFrame00Block5301.size==256)=true := by decide +kernel
theorem rawFrame00Block5301_boundary_checked : decide (rawFrame00Block5300[rawFrame00Block5300.size-1]!.singletonWord < rawFrame00Block5301[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block5301_checked

theorem rawFrame00Block5302_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block5302=true := by decide +kernel
theorem rawFrame00Block5302_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block5302=true := adjacent_block_sound 0 (by decide) rawFrame00Block5302 rawFrame00Block5302_adjacent_checked
theorem rawFrame00Block5302_size_checked : (rawFrame00Block5302.size==256)=true := by decide +kernel
theorem rawFrame00Block5302_boundary_checked : decide (rawFrame00Block5301[rawFrame00Block5301.size-1]!.singletonWord < rawFrame00Block5302[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block5302_checked

theorem rawFrame00Block5303_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block5303=true := by decide +kernel
theorem rawFrame00Block5303_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block5303=true := adjacent_block_sound 0 (by decide) rawFrame00Block5303 rawFrame00Block5303_adjacent_checked
theorem rawFrame00Block5303_size_checked : (rawFrame00Block5303.size==256)=true := by decide +kernel
theorem rawFrame00Block5303_boundary_checked : decide (rawFrame00Block5302[rawFrame00Block5302.size-1]!.singletonWord < rawFrame00Block5303[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block5303_checked

theorem rawFrame00Block5304_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block5304=true := by decide +kernel
theorem rawFrame00Block5304_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block5304=true := adjacent_block_sound 0 (by decide) rawFrame00Block5304 rawFrame00Block5304_adjacent_checked
theorem rawFrame00Block5304_size_checked : (rawFrame00Block5304.size==256)=true := by decide +kernel
theorem rawFrame00Block5304_boundary_checked : decide (rawFrame00Block5303[rawFrame00Block5303.size-1]!.singletonWord < rawFrame00Block5304[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block5304_checked

theorem rawFrame00Block5305_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block5305=true := by decide +kernel
theorem rawFrame00Block5305_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block5305=true := adjacent_block_sound 0 (by decide) rawFrame00Block5305 rawFrame00Block5305_adjacent_checked
theorem rawFrame00Block5305_size_checked : (rawFrame00Block5305.size==256)=true := by decide +kernel
theorem rawFrame00Block5305_boundary_checked : decide (rawFrame00Block5304[rawFrame00Block5304.size-1]!.singletonWord < rawFrame00Block5305[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block5305_checked

theorem rawFrame00Block5306_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block5306=true := by decide +kernel
theorem rawFrame00Block5306_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block5306=true := adjacent_block_sound 0 (by decide) rawFrame00Block5306 rawFrame00Block5306_adjacent_checked
theorem rawFrame00Block5306_size_checked : (rawFrame00Block5306.size==256)=true := by decide +kernel
theorem rawFrame00Block5306_boundary_checked : decide (rawFrame00Block5305[rawFrame00Block5305.size-1]!.singletonWord < rawFrame00Block5306[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block5306_checked

theorem rawFrame00Block5307_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block5307=true := by decide +kernel
theorem rawFrame00Block5307_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block5307=true := adjacent_block_sound 0 (by decide) rawFrame00Block5307 rawFrame00Block5307_adjacent_checked
theorem rawFrame00Block5307_size_checked : (rawFrame00Block5307.size==256)=true := by decide +kernel
theorem rawFrame00Block5307_boundary_checked : decide (rawFrame00Block5306[rawFrame00Block5306.size-1]!.singletonWord < rawFrame00Block5307[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block5307_checked

theorem rawFrame00Block5308_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block5308=true := by decide +kernel
theorem rawFrame00Block5308_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block5308=true := adjacent_block_sound 0 (by decide) rawFrame00Block5308 rawFrame00Block5308_adjacent_checked
theorem rawFrame00Block5308_size_checked : (rawFrame00Block5308.size==256)=true := by decide +kernel
theorem rawFrame00Block5308_boundary_checked : decide (rawFrame00Block5307[rawFrame00Block5307.size-1]!.singletonWord < rawFrame00Block5308[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block5308_checked

theorem rawFrame00Block5309_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block5309=true := by decide +kernel
theorem rawFrame00Block5309_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block5309=true := adjacent_block_sound 0 (by decide) rawFrame00Block5309 rawFrame00Block5309_adjacent_checked
theorem rawFrame00Block5309_size_checked : (rawFrame00Block5309.size==256)=true := by decide +kernel
theorem rawFrame00Block5309_boundary_checked : decide (rawFrame00Block5308[rawFrame00Block5308.size-1]!.singletonWord < rawFrame00Block5309[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block5309_checked

theorem rawFrame00Block5310_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block5310=true := by decide +kernel
theorem rawFrame00Block5310_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block5310=true := adjacent_block_sound 0 (by decide) rawFrame00Block5310 rawFrame00Block5310_adjacent_checked
theorem rawFrame00Block5310_size_checked : (rawFrame00Block5310.size==256)=true := by decide +kernel
theorem rawFrame00Block5310_boundary_checked : decide (rawFrame00Block5309[rawFrame00Block5309.size-1]!.singletonWord < rawFrame00Block5310[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block5310_checked

theorem rawFrame00Block5311_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block5311=true := by decide +kernel
theorem rawFrame00Block5311_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block5311=true := adjacent_block_sound 0 (by decide) rawFrame00Block5311 rawFrame00Block5311_adjacent_checked
theorem rawFrame00Block5311_size_checked : (rawFrame00Block5311.size==256)=true := by decide +kernel
theorem rawFrame00Block5311_boundary_checked : decide (rawFrame00Block5310[rawFrame00Block5310.size-1]!.singletonWord < rawFrame00Block5311[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block5311_checked

end TanukiP62.RawSyndromeCover.CertificateData
