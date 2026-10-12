import P_6_2.output_graph_raw_syndrome_cover_verification.Frame00Part134
import P_6_2.output_graph_raw_syndrome_cover_verification.Frames
import P_6_2.output_graph_raw_syndrome_cover_verification.NormalizedTargets
import P_6_2.output_graph_raw_syndrome_cover_verification.Checks
import P_6_2.output_graph_raw_syndrome_cover_verification.AdjacentListEvaluation
import P_6_2.output_graph_raw_syndrome_cover_verification.Frame00Part133
namespace TanukiP62.RawSyndromeCover.CertificateData
open CoordinateSwapEvaluation
set_option maxHeartbeats 0
set_option maxRecDepth 100000

theorem rawFrame00Block4288_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block4288=true := by decide +kernel
theorem rawFrame00Block4288_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block4288=true := adjacent_block_sound 0 (by decide) rawFrame00Block4288 rawFrame00Block4288_adjacent_checked
theorem rawFrame00Block4288_size_checked : (rawFrame00Block4288.size==256)=true := by decide +kernel
theorem rawFrame00Block4288_boundary_checked : decide (rawFrame00Block4287[rawFrame00Block4287.size-1]!.singletonWord < rawFrame00Block4288[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block4288_checked

theorem rawFrame00Block4289_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block4289=true := by decide +kernel
theorem rawFrame00Block4289_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block4289=true := adjacent_block_sound 0 (by decide) rawFrame00Block4289 rawFrame00Block4289_adjacent_checked
theorem rawFrame00Block4289_size_checked : (rawFrame00Block4289.size==256)=true := by decide +kernel
theorem rawFrame00Block4289_boundary_checked : decide (rawFrame00Block4288[rawFrame00Block4288.size-1]!.singletonWord < rawFrame00Block4289[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block4289_checked

theorem rawFrame00Block4290_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block4290=true := by decide +kernel
theorem rawFrame00Block4290_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block4290=true := adjacent_block_sound 0 (by decide) rawFrame00Block4290 rawFrame00Block4290_adjacent_checked
theorem rawFrame00Block4290_size_checked : (rawFrame00Block4290.size==256)=true := by decide +kernel
theorem rawFrame00Block4290_boundary_checked : decide (rawFrame00Block4289[rawFrame00Block4289.size-1]!.singletonWord < rawFrame00Block4290[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block4290_checked

theorem rawFrame00Block4291_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block4291=true := by decide +kernel
theorem rawFrame00Block4291_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block4291=true := adjacent_block_sound 0 (by decide) rawFrame00Block4291 rawFrame00Block4291_adjacent_checked
theorem rawFrame00Block4291_size_checked : (rawFrame00Block4291.size==256)=true := by decide +kernel
theorem rawFrame00Block4291_boundary_checked : decide (rawFrame00Block4290[rawFrame00Block4290.size-1]!.singletonWord < rawFrame00Block4291[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block4291_checked

theorem rawFrame00Block4292_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block4292=true := by decide +kernel
theorem rawFrame00Block4292_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block4292=true := adjacent_block_sound 0 (by decide) rawFrame00Block4292 rawFrame00Block4292_adjacent_checked
theorem rawFrame00Block4292_size_checked : (rawFrame00Block4292.size==256)=true := by decide +kernel
theorem rawFrame00Block4292_boundary_checked : decide (rawFrame00Block4291[rawFrame00Block4291.size-1]!.singletonWord < rawFrame00Block4292[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block4292_checked

theorem rawFrame00Block4293_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block4293=true := by decide +kernel
theorem rawFrame00Block4293_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block4293=true := adjacent_block_sound 0 (by decide) rawFrame00Block4293 rawFrame00Block4293_adjacent_checked
theorem rawFrame00Block4293_size_checked : (rawFrame00Block4293.size==256)=true := by decide +kernel
theorem rawFrame00Block4293_boundary_checked : decide (rawFrame00Block4292[rawFrame00Block4292.size-1]!.singletonWord < rawFrame00Block4293[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block4293_checked

theorem rawFrame00Block4294_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block4294=true := by decide +kernel
theorem rawFrame00Block4294_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block4294=true := adjacent_block_sound 0 (by decide) rawFrame00Block4294 rawFrame00Block4294_adjacent_checked
theorem rawFrame00Block4294_size_checked : (rawFrame00Block4294.size==256)=true := by decide +kernel
theorem rawFrame00Block4294_boundary_checked : decide (rawFrame00Block4293[rawFrame00Block4293.size-1]!.singletonWord < rawFrame00Block4294[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block4294_checked

theorem rawFrame00Block4295_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block4295=true := by decide +kernel
theorem rawFrame00Block4295_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block4295=true := adjacent_block_sound 0 (by decide) rawFrame00Block4295 rawFrame00Block4295_adjacent_checked
theorem rawFrame00Block4295_size_checked : (rawFrame00Block4295.size==256)=true := by decide +kernel
theorem rawFrame00Block4295_boundary_checked : decide (rawFrame00Block4294[rawFrame00Block4294.size-1]!.singletonWord < rawFrame00Block4295[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block4295_checked

theorem rawFrame00Block4296_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block4296=true := by decide +kernel
theorem rawFrame00Block4296_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block4296=true := adjacent_block_sound 0 (by decide) rawFrame00Block4296 rawFrame00Block4296_adjacent_checked
theorem rawFrame00Block4296_size_checked : (rawFrame00Block4296.size==256)=true := by decide +kernel
theorem rawFrame00Block4296_boundary_checked : decide (rawFrame00Block4295[rawFrame00Block4295.size-1]!.singletonWord < rawFrame00Block4296[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block4296_checked

theorem rawFrame00Block4297_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block4297=true := by decide +kernel
theorem rawFrame00Block4297_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block4297=true := adjacent_block_sound 0 (by decide) rawFrame00Block4297 rawFrame00Block4297_adjacent_checked
theorem rawFrame00Block4297_size_checked : (rawFrame00Block4297.size==256)=true := by decide +kernel
theorem rawFrame00Block4297_boundary_checked : decide (rawFrame00Block4296[rawFrame00Block4296.size-1]!.singletonWord < rawFrame00Block4297[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block4297_checked

theorem rawFrame00Block4298_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block4298=true := by decide +kernel
theorem rawFrame00Block4298_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block4298=true := adjacent_block_sound 0 (by decide) rawFrame00Block4298 rawFrame00Block4298_adjacent_checked
theorem rawFrame00Block4298_size_checked : (rawFrame00Block4298.size==256)=true := by decide +kernel
theorem rawFrame00Block4298_boundary_checked : decide (rawFrame00Block4297[rawFrame00Block4297.size-1]!.singletonWord < rawFrame00Block4298[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block4298_checked

theorem rawFrame00Block4299_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block4299=true := by decide +kernel
theorem rawFrame00Block4299_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block4299=true := adjacent_block_sound 0 (by decide) rawFrame00Block4299 rawFrame00Block4299_adjacent_checked
theorem rawFrame00Block4299_size_checked : (rawFrame00Block4299.size==256)=true := by decide +kernel
theorem rawFrame00Block4299_boundary_checked : decide (rawFrame00Block4298[rawFrame00Block4298.size-1]!.singletonWord < rawFrame00Block4299[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block4299_checked

theorem rawFrame00Block4300_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block4300=true := by decide +kernel
theorem rawFrame00Block4300_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block4300=true := adjacent_block_sound 0 (by decide) rawFrame00Block4300 rawFrame00Block4300_adjacent_checked
theorem rawFrame00Block4300_size_checked : (rawFrame00Block4300.size==256)=true := by decide +kernel
theorem rawFrame00Block4300_boundary_checked : decide (rawFrame00Block4299[rawFrame00Block4299.size-1]!.singletonWord < rawFrame00Block4300[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block4300_checked

theorem rawFrame00Block4301_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block4301=true := by decide +kernel
theorem rawFrame00Block4301_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block4301=true := adjacent_block_sound 0 (by decide) rawFrame00Block4301 rawFrame00Block4301_adjacent_checked
theorem rawFrame00Block4301_size_checked : (rawFrame00Block4301.size==256)=true := by decide +kernel
theorem rawFrame00Block4301_boundary_checked : decide (rawFrame00Block4300[rawFrame00Block4300.size-1]!.singletonWord < rawFrame00Block4301[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block4301_checked

theorem rawFrame00Block4302_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block4302=true := by decide +kernel
theorem rawFrame00Block4302_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block4302=true := adjacent_block_sound 0 (by decide) rawFrame00Block4302 rawFrame00Block4302_adjacent_checked
theorem rawFrame00Block4302_size_checked : (rawFrame00Block4302.size==256)=true := by decide +kernel
theorem rawFrame00Block4302_boundary_checked : decide (rawFrame00Block4301[rawFrame00Block4301.size-1]!.singletonWord < rawFrame00Block4302[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block4302_checked

theorem rawFrame00Block4303_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block4303=true := by decide +kernel
theorem rawFrame00Block4303_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block4303=true := adjacent_block_sound 0 (by decide) rawFrame00Block4303 rawFrame00Block4303_adjacent_checked
theorem rawFrame00Block4303_size_checked : (rawFrame00Block4303.size==256)=true := by decide +kernel
theorem rawFrame00Block4303_boundary_checked : decide (rawFrame00Block4302[rawFrame00Block4302.size-1]!.singletonWord < rawFrame00Block4303[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block4303_checked

theorem rawFrame00Block4304_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block4304=true := by decide +kernel
theorem rawFrame00Block4304_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block4304=true := adjacent_block_sound 0 (by decide) rawFrame00Block4304 rawFrame00Block4304_adjacent_checked
theorem rawFrame00Block4304_size_checked : (rawFrame00Block4304.size==256)=true := by decide +kernel
theorem rawFrame00Block4304_boundary_checked : decide (rawFrame00Block4303[rawFrame00Block4303.size-1]!.singletonWord < rawFrame00Block4304[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block4304_checked

theorem rawFrame00Block4305_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block4305=true := by decide +kernel
theorem rawFrame00Block4305_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block4305=true := adjacent_block_sound 0 (by decide) rawFrame00Block4305 rawFrame00Block4305_adjacent_checked
theorem rawFrame00Block4305_size_checked : (rawFrame00Block4305.size==256)=true := by decide +kernel
theorem rawFrame00Block4305_boundary_checked : decide (rawFrame00Block4304[rawFrame00Block4304.size-1]!.singletonWord < rawFrame00Block4305[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block4305_checked

theorem rawFrame00Block4306_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block4306=true := by decide +kernel
theorem rawFrame00Block4306_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block4306=true := adjacent_block_sound 0 (by decide) rawFrame00Block4306 rawFrame00Block4306_adjacent_checked
theorem rawFrame00Block4306_size_checked : (rawFrame00Block4306.size==256)=true := by decide +kernel
theorem rawFrame00Block4306_boundary_checked : decide (rawFrame00Block4305[rawFrame00Block4305.size-1]!.singletonWord < rawFrame00Block4306[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block4306_checked

theorem rawFrame00Block4307_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block4307=true := by decide +kernel
theorem rawFrame00Block4307_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block4307=true := adjacent_block_sound 0 (by decide) rawFrame00Block4307 rawFrame00Block4307_adjacent_checked
theorem rawFrame00Block4307_size_checked : (rawFrame00Block4307.size==256)=true := by decide +kernel
theorem rawFrame00Block4307_boundary_checked : decide (rawFrame00Block4306[rawFrame00Block4306.size-1]!.singletonWord < rawFrame00Block4307[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block4307_checked

theorem rawFrame00Block4308_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block4308=true := by decide +kernel
theorem rawFrame00Block4308_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block4308=true := adjacent_block_sound 0 (by decide) rawFrame00Block4308 rawFrame00Block4308_adjacent_checked
theorem rawFrame00Block4308_size_checked : (rawFrame00Block4308.size==256)=true := by decide +kernel
theorem rawFrame00Block4308_boundary_checked : decide (rawFrame00Block4307[rawFrame00Block4307.size-1]!.singletonWord < rawFrame00Block4308[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block4308_checked

theorem rawFrame00Block4309_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block4309=true := by decide +kernel
theorem rawFrame00Block4309_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block4309=true := adjacent_block_sound 0 (by decide) rawFrame00Block4309 rawFrame00Block4309_adjacent_checked
theorem rawFrame00Block4309_size_checked : (rawFrame00Block4309.size==256)=true := by decide +kernel
theorem rawFrame00Block4309_boundary_checked : decide (rawFrame00Block4308[rawFrame00Block4308.size-1]!.singletonWord < rawFrame00Block4309[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block4309_checked

theorem rawFrame00Block4310_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block4310=true := by decide +kernel
theorem rawFrame00Block4310_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block4310=true := adjacent_block_sound 0 (by decide) rawFrame00Block4310 rawFrame00Block4310_adjacent_checked
theorem rawFrame00Block4310_size_checked : (rawFrame00Block4310.size==256)=true := by decide +kernel
theorem rawFrame00Block4310_boundary_checked : decide (rawFrame00Block4309[rawFrame00Block4309.size-1]!.singletonWord < rawFrame00Block4310[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block4310_checked

theorem rawFrame00Block4311_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block4311=true := by decide +kernel
theorem rawFrame00Block4311_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block4311=true := adjacent_block_sound 0 (by decide) rawFrame00Block4311 rawFrame00Block4311_adjacent_checked
theorem rawFrame00Block4311_size_checked : (rawFrame00Block4311.size==256)=true := by decide +kernel
theorem rawFrame00Block4311_boundary_checked : decide (rawFrame00Block4310[rawFrame00Block4310.size-1]!.singletonWord < rawFrame00Block4311[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block4311_checked

theorem rawFrame00Block4312_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block4312=true := by decide +kernel
theorem rawFrame00Block4312_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block4312=true := adjacent_block_sound 0 (by decide) rawFrame00Block4312 rawFrame00Block4312_adjacent_checked
theorem rawFrame00Block4312_size_checked : (rawFrame00Block4312.size==256)=true := by decide +kernel
theorem rawFrame00Block4312_boundary_checked : decide (rawFrame00Block4311[rawFrame00Block4311.size-1]!.singletonWord < rawFrame00Block4312[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block4312_checked

theorem rawFrame00Block4313_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block4313=true := by decide +kernel
theorem rawFrame00Block4313_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block4313=true := adjacent_block_sound 0 (by decide) rawFrame00Block4313 rawFrame00Block4313_adjacent_checked
theorem rawFrame00Block4313_size_checked : (rawFrame00Block4313.size==256)=true := by decide +kernel
theorem rawFrame00Block4313_boundary_checked : decide (rawFrame00Block4312[rawFrame00Block4312.size-1]!.singletonWord < rawFrame00Block4313[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block4313_checked

theorem rawFrame00Block4314_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block4314=true := by decide +kernel
theorem rawFrame00Block4314_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block4314=true := adjacent_block_sound 0 (by decide) rawFrame00Block4314 rawFrame00Block4314_adjacent_checked
theorem rawFrame00Block4314_size_checked : (rawFrame00Block4314.size==256)=true := by decide +kernel
theorem rawFrame00Block4314_boundary_checked : decide (rawFrame00Block4313[rawFrame00Block4313.size-1]!.singletonWord < rawFrame00Block4314[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block4314_checked

theorem rawFrame00Block4315_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block4315=true := by decide +kernel
theorem rawFrame00Block4315_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block4315=true := adjacent_block_sound 0 (by decide) rawFrame00Block4315 rawFrame00Block4315_adjacent_checked
theorem rawFrame00Block4315_size_checked : (rawFrame00Block4315.size==256)=true := by decide +kernel
theorem rawFrame00Block4315_boundary_checked : decide (rawFrame00Block4314[rawFrame00Block4314.size-1]!.singletonWord < rawFrame00Block4315[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block4315_checked

theorem rawFrame00Block4316_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block4316=true := by decide +kernel
theorem rawFrame00Block4316_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block4316=true := adjacent_block_sound 0 (by decide) rawFrame00Block4316 rawFrame00Block4316_adjacent_checked
theorem rawFrame00Block4316_size_checked : (rawFrame00Block4316.size==256)=true := by decide +kernel
theorem rawFrame00Block4316_boundary_checked : decide (rawFrame00Block4315[rawFrame00Block4315.size-1]!.singletonWord < rawFrame00Block4316[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block4316_checked

theorem rawFrame00Block4317_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block4317=true := by decide +kernel
theorem rawFrame00Block4317_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block4317=true := adjacent_block_sound 0 (by decide) rawFrame00Block4317 rawFrame00Block4317_adjacent_checked
theorem rawFrame00Block4317_size_checked : (rawFrame00Block4317.size==256)=true := by decide +kernel
theorem rawFrame00Block4317_boundary_checked : decide (rawFrame00Block4316[rawFrame00Block4316.size-1]!.singletonWord < rawFrame00Block4317[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block4317_checked

theorem rawFrame00Block4318_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block4318=true := by decide +kernel
theorem rawFrame00Block4318_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block4318=true := adjacent_block_sound 0 (by decide) rawFrame00Block4318 rawFrame00Block4318_adjacent_checked
theorem rawFrame00Block4318_size_checked : (rawFrame00Block4318.size==256)=true := by decide +kernel
theorem rawFrame00Block4318_boundary_checked : decide (rawFrame00Block4317[rawFrame00Block4317.size-1]!.singletonWord < rawFrame00Block4318[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block4318_checked

theorem rawFrame00Block4319_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block4319=true := by decide +kernel
theorem rawFrame00Block4319_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block4319=true := adjacent_block_sound 0 (by decide) rawFrame00Block4319 rawFrame00Block4319_adjacent_checked
theorem rawFrame00Block4319_size_checked : (rawFrame00Block4319.size==256)=true := by decide +kernel
theorem rawFrame00Block4319_boundary_checked : decide (rawFrame00Block4318[rawFrame00Block4318.size-1]!.singletonWord < rawFrame00Block4319[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block4319_checked

end TanukiP62.RawSyndromeCover.CertificateData
