import P_6_2.output_graph_raw_syndrome_cover_verification.Frame02Part009
import P_6_2.output_graph_raw_syndrome_cover_verification.Frames
import P_6_2.output_graph_raw_syndrome_cover_verification.NormalizedTargets
import P_6_2.output_graph_raw_syndrome_cover_verification.Checks
import P_6_2.output_graph_raw_syndrome_cover_verification.AdjacentListEvaluation
import P_6_2.output_graph_raw_syndrome_cover_verification.Frame02Part008
namespace TanukiP62.RawSyndromeCover.CertificateData
open CoordinateSwapEvaluation
set_option maxHeartbeats 0
set_option maxRecDepth 100000

theorem rawFrame02Block0288_adjacent_checked : adjacentBlockCheck (getRawFrame 2) targetLengths[2]! (getNormalizedTarget 2) (familyProgram 2) rawFrame02Block0288=true := by decide +kernel
theorem rawFrame02Block0288_checked : blockCheck (getRawFrame 2) targetLengths[2]! (getNormalizedTarget 2) rawFrame02Block0288=true := adjacent_block_sound 2 (by decide) rawFrame02Block0288 rawFrame02Block0288_adjacent_checked
theorem rawFrame02Block0288_size_checked : (rawFrame02Block0288.size==256)=true := by decide +kernel
theorem rawFrame02Block0288_boundary_checked : decide (rawFrame02Block0287[rawFrame02Block0287.size-1]!.singletonWord < rawFrame02Block0288[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame02Block0288_checked

theorem rawFrame02Block0289_adjacent_checked : adjacentBlockCheck (getRawFrame 2) targetLengths[2]! (getNormalizedTarget 2) (familyProgram 2) rawFrame02Block0289=true := by decide +kernel
theorem rawFrame02Block0289_checked : blockCheck (getRawFrame 2) targetLengths[2]! (getNormalizedTarget 2) rawFrame02Block0289=true := adjacent_block_sound 2 (by decide) rawFrame02Block0289 rawFrame02Block0289_adjacent_checked
theorem rawFrame02Block0289_size_checked : (rawFrame02Block0289.size==256)=true := by decide +kernel
theorem rawFrame02Block0289_boundary_checked : decide (rawFrame02Block0288[rawFrame02Block0288.size-1]!.singletonWord < rawFrame02Block0289[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame02Block0289_checked

theorem rawFrame02Block0290_adjacent_checked : adjacentBlockCheck (getRawFrame 2) targetLengths[2]! (getNormalizedTarget 2) (familyProgram 2) rawFrame02Block0290=true := by decide +kernel
theorem rawFrame02Block0290_checked : blockCheck (getRawFrame 2) targetLengths[2]! (getNormalizedTarget 2) rawFrame02Block0290=true := adjacent_block_sound 2 (by decide) rawFrame02Block0290 rawFrame02Block0290_adjacent_checked
theorem rawFrame02Block0290_size_checked : (rawFrame02Block0290.size==256)=true := by decide +kernel
theorem rawFrame02Block0290_boundary_checked : decide (rawFrame02Block0289[rawFrame02Block0289.size-1]!.singletonWord < rawFrame02Block0290[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame02Block0290_checked

theorem rawFrame02Block0291_adjacent_checked : adjacentBlockCheck (getRawFrame 2) targetLengths[2]! (getNormalizedTarget 2) (familyProgram 2) rawFrame02Block0291=true := by decide +kernel
theorem rawFrame02Block0291_checked : blockCheck (getRawFrame 2) targetLengths[2]! (getNormalizedTarget 2) rawFrame02Block0291=true := adjacent_block_sound 2 (by decide) rawFrame02Block0291 rawFrame02Block0291_adjacent_checked
theorem rawFrame02Block0291_size_checked : (rawFrame02Block0291.size==256)=true := by decide +kernel
theorem rawFrame02Block0291_boundary_checked : decide (rawFrame02Block0290[rawFrame02Block0290.size-1]!.singletonWord < rawFrame02Block0291[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame02Block0291_checked

theorem rawFrame02Block0292_adjacent_checked : adjacentBlockCheck (getRawFrame 2) targetLengths[2]! (getNormalizedTarget 2) (familyProgram 2) rawFrame02Block0292=true := by decide +kernel
theorem rawFrame02Block0292_checked : blockCheck (getRawFrame 2) targetLengths[2]! (getNormalizedTarget 2) rawFrame02Block0292=true := adjacent_block_sound 2 (by decide) rawFrame02Block0292 rawFrame02Block0292_adjacent_checked
theorem rawFrame02Block0292_size_checked : (rawFrame02Block0292.size==256)=true := by decide +kernel
theorem rawFrame02Block0292_boundary_checked : decide (rawFrame02Block0291[rawFrame02Block0291.size-1]!.singletonWord < rawFrame02Block0292[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame02Block0292_checked

theorem rawFrame02Block0293_adjacent_checked : adjacentBlockCheck (getRawFrame 2) targetLengths[2]! (getNormalizedTarget 2) (familyProgram 2) rawFrame02Block0293=true := by decide +kernel
theorem rawFrame02Block0293_checked : blockCheck (getRawFrame 2) targetLengths[2]! (getNormalizedTarget 2) rawFrame02Block0293=true := adjacent_block_sound 2 (by decide) rawFrame02Block0293 rawFrame02Block0293_adjacent_checked
theorem rawFrame02Block0293_size_checked : (rawFrame02Block0293.size==256)=true := by decide +kernel
theorem rawFrame02Block0293_boundary_checked : decide (rawFrame02Block0292[rawFrame02Block0292.size-1]!.singletonWord < rawFrame02Block0293[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame02Block0293_checked

theorem rawFrame02Block0294_adjacent_checked : adjacentBlockCheck (getRawFrame 2) targetLengths[2]! (getNormalizedTarget 2) (familyProgram 2) rawFrame02Block0294=true := by decide +kernel
theorem rawFrame02Block0294_checked : blockCheck (getRawFrame 2) targetLengths[2]! (getNormalizedTarget 2) rawFrame02Block0294=true := adjacent_block_sound 2 (by decide) rawFrame02Block0294 rawFrame02Block0294_adjacent_checked
theorem rawFrame02Block0294_size_checked : (rawFrame02Block0294.size==256)=true := by decide +kernel
theorem rawFrame02Block0294_boundary_checked : decide (rawFrame02Block0293[rawFrame02Block0293.size-1]!.singletonWord < rawFrame02Block0294[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame02Block0294_checked

theorem rawFrame02Block0295_adjacent_checked : adjacentBlockCheck (getRawFrame 2) targetLengths[2]! (getNormalizedTarget 2) (familyProgram 2) rawFrame02Block0295=true := by decide +kernel
theorem rawFrame02Block0295_checked : blockCheck (getRawFrame 2) targetLengths[2]! (getNormalizedTarget 2) rawFrame02Block0295=true := adjacent_block_sound 2 (by decide) rawFrame02Block0295 rawFrame02Block0295_adjacent_checked
theorem rawFrame02Block0295_size_checked : (rawFrame02Block0295.size==256)=true := by decide +kernel
theorem rawFrame02Block0295_boundary_checked : decide (rawFrame02Block0294[rawFrame02Block0294.size-1]!.singletonWord < rawFrame02Block0295[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame02Block0295_checked

theorem rawFrame02Block0296_adjacent_checked : adjacentBlockCheck (getRawFrame 2) targetLengths[2]! (getNormalizedTarget 2) (familyProgram 2) rawFrame02Block0296=true := by decide +kernel
theorem rawFrame02Block0296_checked : blockCheck (getRawFrame 2) targetLengths[2]! (getNormalizedTarget 2) rawFrame02Block0296=true := adjacent_block_sound 2 (by decide) rawFrame02Block0296 rawFrame02Block0296_adjacent_checked
theorem rawFrame02Block0296_size_checked : (rawFrame02Block0296.size==256)=true := by decide +kernel
theorem rawFrame02Block0296_boundary_checked : decide (rawFrame02Block0295[rawFrame02Block0295.size-1]!.singletonWord < rawFrame02Block0296[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame02Block0296_checked

theorem rawFrame02Block0297_adjacent_checked : adjacentBlockCheck (getRawFrame 2) targetLengths[2]! (getNormalizedTarget 2) (familyProgram 2) rawFrame02Block0297=true := by decide +kernel
theorem rawFrame02Block0297_checked : blockCheck (getRawFrame 2) targetLengths[2]! (getNormalizedTarget 2) rawFrame02Block0297=true := adjacent_block_sound 2 (by decide) rawFrame02Block0297 rawFrame02Block0297_adjacent_checked
theorem rawFrame02Block0297_size_checked : (rawFrame02Block0297.size==256)=true := by decide +kernel
theorem rawFrame02Block0297_boundary_checked : decide (rawFrame02Block0296[rawFrame02Block0296.size-1]!.singletonWord < rawFrame02Block0297[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame02Block0297_checked

theorem rawFrame02Block0298_adjacent_checked : adjacentBlockCheck (getRawFrame 2) targetLengths[2]! (getNormalizedTarget 2) (familyProgram 2) rawFrame02Block0298=true := by decide +kernel
theorem rawFrame02Block0298_checked : blockCheck (getRawFrame 2) targetLengths[2]! (getNormalizedTarget 2) rawFrame02Block0298=true := adjacent_block_sound 2 (by decide) rawFrame02Block0298 rawFrame02Block0298_adjacent_checked
theorem rawFrame02Block0298_size_checked : (rawFrame02Block0298.size==256)=true := by decide +kernel
theorem rawFrame02Block0298_boundary_checked : decide (rawFrame02Block0297[rawFrame02Block0297.size-1]!.singletonWord < rawFrame02Block0298[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame02Block0298_checked

theorem rawFrame02Block0299_adjacent_checked : adjacentBlockCheck (getRawFrame 2) targetLengths[2]! (getNormalizedTarget 2) (familyProgram 2) rawFrame02Block0299=true := by decide +kernel
theorem rawFrame02Block0299_checked : blockCheck (getRawFrame 2) targetLengths[2]! (getNormalizedTarget 2) rawFrame02Block0299=true := adjacent_block_sound 2 (by decide) rawFrame02Block0299 rawFrame02Block0299_adjacent_checked
theorem rawFrame02Block0299_size_checked : (rawFrame02Block0299.size==256)=true := by decide +kernel
theorem rawFrame02Block0299_boundary_checked : decide (rawFrame02Block0298[rawFrame02Block0298.size-1]!.singletonWord < rawFrame02Block0299[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame02Block0299_checked

theorem rawFrame02Block0300_adjacent_checked : adjacentBlockCheck (getRawFrame 2) targetLengths[2]! (getNormalizedTarget 2) (familyProgram 2) rawFrame02Block0300=true := by decide +kernel
theorem rawFrame02Block0300_checked : blockCheck (getRawFrame 2) targetLengths[2]! (getNormalizedTarget 2) rawFrame02Block0300=true := adjacent_block_sound 2 (by decide) rawFrame02Block0300 rawFrame02Block0300_adjacent_checked
theorem rawFrame02Block0300_size_checked : (rawFrame02Block0300.size==256)=true := by decide +kernel
theorem rawFrame02Block0300_boundary_checked : decide (rawFrame02Block0299[rawFrame02Block0299.size-1]!.singletonWord < rawFrame02Block0300[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame02Block0300_checked

theorem rawFrame02Block0301_adjacent_checked : adjacentBlockCheck (getRawFrame 2) targetLengths[2]! (getNormalizedTarget 2) (familyProgram 2) rawFrame02Block0301=true := by decide +kernel
theorem rawFrame02Block0301_checked : blockCheck (getRawFrame 2) targetLengths[2]! (getNormalizedTarget 2) rawFrame02Block0301=true := adjacent_block_sound 2 (by decide) rawFrame02Block0301 rawFrame02Block0301_adjacent_checked
theorem rawFrame02Block0301_size_checked : (rawFrame02Block0301.size==256)=true := by decide +kernel
theorem rawFrame02Block0301_boundary_checked : decide (rawFrame02Block0300[rawFrame02Block0300.size-1]!.singletonWord < rawFrame02Block0301[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame02Block0301_checked

theorem rawFrame02Block0302_adjacent_checked : adjacentBlockCheck (getRawFrame 2) targetLengths[2]! (getNormalizedTarget 2) (familyProgram 2) rawFrame02Block0302=true := by decide +kernel
theorem rawFrame02Block0302_checked : blockCheck (getRawFrame 2) targetLengths[2]! (getNormalizedTarget 2) rawFrame02Block0302=true := adjacent_block_sound 2 (by decide) rawFrame02Block0302 rawFrame02Block0302_adjacent_checked
theorem rawFrame02Block0302_size_checked : (rawFrame02Block0302.size==256)=true := by decide +kernel
theorem rawFrame02Block0302_boundary_checked : decide (rawFrame02Block0301[rawFrame02Block0301.size-1]!.singletonWord < rawFrame02Block0302[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame02Block0302_checked

theorem rawFrame02Block0303_adjacent_checked : adjacentBlockCheck (getRawFrame 2) targetLengths[2]! (getNormalizedTarget 2) (familyProgram 2) rawFrame02Block0303=true := by decide +kernel
theorem rawFrame02Block0303_checked : blockCheck (getRawFrame 2) targetLengths[2]! (getNormalizedTarget 2) rawFrame02Block0303=true := adjacent_block_sound 2 (by decide) rawFrame02Block0303 rawFrame02Block0303_adjacent_checked
theorem rawFrame02Block0303_size_checked : (rawFrame02Block0303.size==256)=true := by decide +kernel
theorem rawFrame02Block0303_boundary_checked : decide (rawFrame02Block0302[rawFrame02Block0302.size-1]!.singletonWord < rawFrame02Block0303[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame02Block0303_checked

theorem rawFrame02Block0304_adjacent_checked : adjacentBlockCheck (getRawFrame 2) targetLengths[2]! (getNormalizedTarget 2) (familyProgram 2) rawFrame02Block0304=true := by decide +kernel
theorem rawFrame02Block0304_checked : blockCheck (getRawFrame 2) targetLengths[2]! (getNormalizedTarget 2) rawFrame02Block0304=true := adjacent_block_sound 2 (by decide) rawFrame02Block0304 rawFrame02Block0304_adjacent_checked
theorem rawFrame02Block0304_size_checked : (rawFrame02Block0304.size==256)=true := by decide +kernel
theorem rawFrame02Block0304_boundary_checked : decide (rawFrame02Block0303[rawFrame02Block0303.size-1]!.singletonWord < rawFrame02Block0304[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame02Block0304_checked

theorem rawFrame02Block0305_adjacent_checked : adjacentBlockCheck (getRawFrame 2) targetLengths[2]! (getNormalizedTarget 2) (familyProgram 2) rawFrame02Block0305=true := by decide +kernel
theorem rawFrame02Block0305_checked : blockCheck (getRawFrame 2) targetLengths[2]! (getNormalizedTarget 2) rawFrame02Block0305=true := adjacent_block_sound 2 (by decide) rawFrame02Block0305 rawFrame02Block0305_adjacent_checked
theorem rawFrame02Block0305_size_checked : (rawFrame02Block0305.size==256)=true := by decide +kernel
theorem rawFrame02Block0305_boundary_checked : decide (rawFrame02Block0304[rawFrame02Block0304.size-1]!.singletonWord < rawFrame02Block0305[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame02Block0305_checked

theorem rawFrame02Block0306_adjacent_checked : adjacentBlockCheck (getRawFrame 2) targetLengths[2]! (getNormalizedTarget 2) (familyProgram 2) rawFrame02Block0306=true := by decide +kernel
theorem rawFrame02Block0306_checked : blockCheck (getRawFrame 2) targetLengths[2]! (getNormalizedTarget 2) rawFrame02Block0306=true := adjacent_block_sound 2 (by decide) rawFrame02Block0306 rawFrame02Block0306_adjacent_checked
theorem rawFrame02Block0306_size_checked : (rawFrame02Block0306.size==256)=true := by decide +kernel
theorem rawFrame02Block0306_boundary_checked : decide (rawFrame02Block0305[rawFrame02Block0305.size-1]!.singletonWord < rawFrame02Block0306[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame02Block0306_checked

theorem rawFrame02Block0307_adjacent_checked : adjacentBlockCheck (getRawFrame 2) targetLengths[2]! (getNormalizedTarget 2) (familyProgram 2) rawFrame02Block0307=true := by decide +kernel
theorem rawFrame02Block0307_checked : blockCheck (getRawFrame 2) targetLengths[2]! (getNormalizedTarget 2) rawFrame02Block0307=true := adjacent_block_sound 2 (by decide) rawFrame02Block0307 rawFrame02Block0307_adjacent_checked
theorem rawFrame02Block0307_size_checked : (rawFrame02Block0307.size==256)=true := by decide +kernel
theorem rawFrame02Block0307_boundary_checked : decide (rawFrame02Block0306[rawFrame02Block0306.size-1]!.singletonWord < rawFrame02Block0307[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame02Block0307_checked

theorem rawFrame02Block0308_adjacent_checked : adjacentBlockCheck (getRawFrame 2) targetLengths[2]! (getNormalizedTarget 2) (familyProgram 2) rawFrame02Block0308=true := by decide +kernel
theorem rawFrame02Block0308_checked : blockCheck (getRawFrame 2) targetLengths[2]! (getNormalizedTarget 2) rawFrame02Block0308=true := adjacent_block_sound 2 (by decide) rawFrame02Block0308 rawFrame02Block0308_adjacent_checked
theorem rawFrame02Block0308_size_checked : (rawFrame02Block0308.size==256)=true := by decide +kernel
theorem rawFrame02Block0308_boundary_checked : decide (rawFrame02Block0307[rawFrame02Block0307.size-1]!.singletonWord < rawFrame02Block0308[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame02Block0308_checked

theorem rawFrame02Block0309_adjacent_checked : adjacentBlockCheck (getRawFrame 2) targetLengths[2]! (getNormalizedTarget 2) (familyProgram 2) rawFrame02Block0309=true := by decide +kernel
theorem rawFrame02Block0309_checked : blockCheck (getRawFrame 2) targetLengths[2]! (getNormalizedTarget 2) rawFrame02Block0309=true := adjacent_block_sound 2 (by decide) rawFrame02Block0309 rawFrame02Block0309_adjacent_checked
theorem rawFrame02Block0309_size_checked : (rawFrame02Block0309.size==256)=true := by decide +kernel
theorem rawFrame02Block0309_boundary_checked : decide (rawFrame02Block0308[rawFrame02Block0308.size-1]!.singletonWord < rawFrame02Block0309[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame02Block0309_checked

theorem rawFrame02Block0310_adjacent_checked : adjacentBlockCheck (getRawFrame 2) targetLengths[2]! (getNormalizedTarget 2) (familyProgram 2) rawFrame02Block0310=true := by decide +kernel
theorem rawFrame02Block0310_checked : blockCheck (getRawFrame 2) targetLengths[2]! (getNormalizedTarget 2) rawFrame02Block0310=true := adjacent_block_sound 2 (by decide) rawFrame02Block0310 rawFrame02Block0310_adjacent_checked
theorem rawFrame02Block0310_size_checked : (rawFrame02Block0310.size==256)=true := by decide +kernel
theorem rawFrame02Block0310_boundary_checked : decide (rawFrame02Block0309[rawFrame02Block0309.size-1]!.singletonWord < rawFrame02Block0310[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame02Block0310_checked

theorem rawFrame02Block0311_adjacent_checked : adjacentBlockCheck (getRawFrame 2) targetLengths[2]! (getNormalizedTarget 2) (familyProgram 2) rawFrame02Block0311=true := by decide +kernel
theorem rawFrame02Block0311_checked : blockCheck (getRawFrame 2) targetLengths[2]! (getNormalizedTarget 2) rawFrame02Block0311=true := adjacent_block_sound 2 (by decide) rawFrame02Block0311 rawFrame02Block0311_adjacent_checked
theorem rawFrame02Block0311_size_checked : (rawFrame02Block0311.size==256)=true := by decide +kernel
theorem rawFrame02Block0311_boundary_checked : decide (rawFrame02Block0310[rawFrame02Block0310.size-1]!.singletonWord < rawFrame02Block0311[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame02Block0311_checked

theorem rawFrame02Block0312_adjacent_checked : adjacentBlockCheck (getRawFrame 2) targetLengths[2]! (getNormalizedTarget 2) (familyProgram 2) rawFrame02Block0312=true := by decide +kernel
theorem rawFrame02Block0312_checked : blockCheck (getRawFrame 2) targetLengths[2]! (getNormalizedTarget 2) rawFrame02Block0312=true := adjacent_block_sound 2 (by decide) rawFrame02Block0312 rawFrame02Block0312_adjacent_checked
theorem rawFrame02Block0312_size_checked : (rawFrame02Block0312.size==256)=true := by decide +kernel
theorem rawFrame02Block0312_boundary_checked : decide (rawFrame02Block0311[rawFrame02Block0311.size-1]!.singletonWord < rawFrame02Block0312[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame02Block0312_checked

theorem rawFrame02Block0313_adjacent_checked : adjacentBlockCheck (getRawFrame 2) targetLengths[2]! (getNormalizedTarget 2) (familyProgram 2) rawFrame02Block0313=true := by decide +kernel
theorem rawFrame02Block0313_checked : blockCheck (getRawFrame 2) targetLengths[2]! (getNormalizedTarget 2) rawFrame02Block0313=true := adjacent_block_sound 2 (by decide) rawFrame02Block0313 rawFrame02Block0313_adjacent_checked
theorem rawFrame02Block0313_size_checked : (rawFrame02Block0313.size==256)=true := by decide +kernel
theorem rawFrame02Block0313_boundary_checked : decide (rawFrame02Block0312[rawFrame02Block0312.size-1]!.singletonWord < rawFrame02Block0313[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame02Block0313_checked

theorem rawFrame02Block0314_adjacent_checked : adjacentBlockCheck (getRawFrame 2) targetLengths[2]! (getNormalizedTarget 2) (familyProgram 2) rawFrame02Block0314=true := by decide +kernel
theorem rawFrame02Block0314_checked : blockCheck (getRawFrame 2) targetLengths[2]! (getNormalizedTarget 2) rawFrame02Block0314=true := adjacent_block_sound 2 (by decide) rawFrame02Block0314 rawFrame02Block0314_adjacent_checked
theorem rawFrame02Block0314_size_checked : (rawFrame02Block0314.size==256)=true := by decide +kernel
theorem rawFrame02Block0314_boundary_checked : decide (rawFrame02Block0313[rawFrame02Block0313.size-1]!.singletonWord < rawFrame02Block0314[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame02Block0314_checked

theorem rawFrame02Block0315_adjacent_checked : adjacentBlockCheck (getRawFrame 2) targetLengths[2]! (getNormalizedTarget 2) (familyProgram 2) rawFrame02Block0315=true := by decide +kernel
theorem rawFrame02Block0315_checked : blockCheck (getRawFrame 2) targetLengths[2]! (getNormalizedTarget 2) rawFrame02Block0315=true := adjacent_block_sound 2 (by decide) rawFrame02Block0315 rawFrame02Block0315_adjacent_checked
theorem rawFrame02Block0315_size_checked : (rawFrame02Block0315.size==256)=true := by decide +kernel
theorem rawFrame02Block0315_boundary_checked : decide (rawFrame02Block0314[rawFrame02Block0314.size-1]!.singletonWord < rawFrame02Block0315[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame02Block0315_checked

theorem rawFrame02Block0316_adjacent_checked : adjacentBlockCheck (getRawFrame 2) targetLengths[2]! (getNormalizedTarget 2) (familyProgram 2) rawFrame02Block0316=true := by decide +kernel
theorem rawFrame02Block0316_checked : blockCheck (getRawFrame 2) targetLengths[2]! (getNormalizedTarget 2) rawFrame02Block0316=true := adjacent_block_sound 2 (by decide) rawFrame02Block0316 rawFrame02Block0316_adjacent_checked
theorem rawFrame02Block0316_size_checked : (rawFrame02Block0316.size==256)=true := by decide +kernel
theorem rawFrame02Block0316_boundary_checked : decide (rawFrame02Block0315[rawFrame02Block0315.size-1]!.singletonWord < rawFrame02Block0316[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame02Block0316_checked

theorem rawFrame02Block0317_adjacent_checked : adjacentBlockCheck (getRawFrame 2) targetLengths[2]! (getNormalizedTarget 2) (familyProgram 2) rawFrame02Block0317=true := by decide +kernel
theorem rawFrame02Block0317_checked : blockCheck (getRawFrame 2) targetLengths[2]! (getNormalizedTarget 2) rawFrame02Block0317=true := adjacent_block_sound 2 (by decide) rawFrame02Block0317 rawFrame02Block0317_adjacent_checked
theorem rawFrame02Block0317_size_checked : (rawFrame02Block0317.size==256)=true := by decide +kernel
theorem rawFrame02Block0317_boundary_checked : decide (rawFrame02Block0316[rawFrame02Block0316.size-1]!.singletonWord < rawFrame02Block0317[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame02Block0317_checked

theorem rawFrame02Block0318_adjacent_checked : adjacentBlockCheck (getRawFrame 2) targetLengths[2]! (getNormalizedTarget 2) (familyProgram 2) rawFrame02Block0318=true := by decide +kernel
theorem rawFrame02Block0318_checked : blockCheck (getRawFrame 2) targetLengths[2]! (getNormalizedTarget 2) rawFrame02Block0318=true := adjacent_block_sound 2 (by decide) rawFrame02Block0318 rawFrame02Block0318_adjacent_checked
theorem rawFrame02Block0318_size_checked : (rawFrame02Block0318.size==256)=true := by decide +kernel
theorem rawFrame02Block0318_boundary_checked : decide (rawFrame02Block0317[rawFrame02Block0317.size-1]!.singletonWord < rawFrame02Block0318[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame02Block0318_checked

theorem rawFrame02Block0319_adjacent_checked : adjacentBlockCheck (getRawFrame 2) targetLengths[2]! (getNormalizedTarget 2) (familyProgram 2) rawFrame02Block0319=true := by decide +kernel
theorem rawFrame02Block0319_checked : blockCheck (getRawFrame 2) targetLengths[2]! (getNormalizedTarget 2) rawFrame02Block0319=true := adjacent_block_sound 2 (by decide) rawFrame02Block0319 rawFrame02Block0319_adjacent_checked
theorem rawFrame02Block0319_size_checked : (rawFrame02Block0319.size==256)=true := by decide +kernel
theorem rawFrame02Block0319_boundary_checked : decide (rawFrame02Block0318[rawFrame02Block0318.size-1]!.singletonWord < rawFrame02Block0319[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame02Block0319_checked

end TanukiP62.RawSyndromeCover.CertificateData
