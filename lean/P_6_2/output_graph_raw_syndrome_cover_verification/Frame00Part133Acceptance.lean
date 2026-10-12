import P_6_2.output_graph_raw_syndrome_cover_verification.Frame00Part133
import P_6_2.output_graph_raw_syndrome_cover_verification.Frames
import P_6_2.output_graph_raw_syndrome_cover_verification.NormalizedTargets
import P_6_2.output_graph_raw_syndrome_cover_verification.Checks
import P_6_2.output_graph_raw_syndrome_cover_verification.AdjacentListEvaluation
import P_6_2.output_graph_raw_syndrome_cover_verification.Frame00Part132
namespace TanukiP62.RawSyndromeCover.CertificateData
open CoordinateSwapEvaluation
set_option maxHeartbeats 0
set_option maxRecDepth 100000

theorem rawFrame00Block4256_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block4256=true := by decide +kernel
theorem rawFrame00Block4256_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block4256=true := adjacent_block_sound 0 (by decide) rawFrame00Block4256 rawFrame00Block4256_adjacent_checked
theorem rawFrame00Block4256_size_checked : (rawFrame00Block4256.size==256)=true := by decide +kernel
theorem rawFrame00Block4256_boundary_checked : decide (rawFrame00Block4255[rawFrame00Block4255.size-1]!.singletonWord < rawFrame00Block4256[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block4256_checked

theorem rawFrame00Block4257_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block4257=true := by decide +kernel
theorem rawFrame00Block4257_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block4257=true := adjacent_block_sound 0 (by decide) rawFrame00Block4257 rawFrame00Block4257_adjacent_checked
theorem rawFrame00Block4257_size_checked : (rawFrame00Block4257.size==256)=true := by decide +kernel
theorem rawFrame00Block4257_boundary_checked : decide (rawFrame00Block4256[rawFrame00Block4256.size-1]!.singletonWord < rawFrame00Block4257[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block4257_checked

theorem rawFrame00Block4258_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block4258=true := by decide +kernel
theorem rawFrame00Block4258_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block4258=true := adjacent_block_sound 0 (by decide) rawFrame00Block4258 rawFrame00Block4258_adjacent_checked
theorem rawFrame00Block4258_size_checked : (rawFrame00Block4258.size==256)=true := by decide +kernel
theorem rawFrame00Block4258_boundary_checked : decide (rawFrame00Block4257[rawFrame00Block4257.size-1]!.singletonWord < rawFrame00Block4258[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block4258_checked

theorem rawFrame00Block4259_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block4259=true := by decide +kernel
theorem rawFrame00Block4259_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block4259=true := adjacent_block_sound 0 (by decide) rawFrame00Block4259 rawFrame00Block4259_adjacent_checked
theorem rawFrame00Block4259_size_checked : (rawFrame00Block4259.size==256)=true := by decide +kernel
theorem rawFrame00Block4259_boundary_checked : decide (rawFrame00Block4258[rawFrame00Block4258.size-1]!.singletonWord < rawFrame00Block4259[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block4259_checked

theorem rawFrame00Block4260_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block4260=true := by decide +kernel
theorem rawFrame00Block4260_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block4260=true := adjacent_block_sound 0 (by decide) rawFrame00Block4260 rawFrame00Block4260_adjacent_checked
theorem rawFrame00Block4260_size_checked : (rawFrame00Block4260.size==256)=true := by decide +kernel
theorem rawFrame00Block4260_boundary_checked : decide (rawFrame00Block4259[rawFrame00Block4259.size-1]!.singletonWord < rawFrame00Block4260[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block4260_checked

theorem rawFrame00Block4261_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block4261=true := by decide +kernel
theorem rawFrame00Block4261_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block4261=true := adjacent_block_sound 0 (by decide) rawFrame00Block4261 rawFrame00Block4261_adjacent_checked
theorem rawFrame00Block4261_size_checked : (rawFrame00Block4261.size==256)=true := by decide +kernel
theorem rawFrame00Block4261_boundary_checked : decide (rawFrame00Block4260[rawFrame00Block4260.size-1]!.singletonWord < rawFrame00Block4261[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block4261_checked

theorem rawFrame00Block4262_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block4262=true := by decide +kernel
theorem rawFrame00Block4262_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block4262=true := adjacent_block_sound 0 (by decide) rawFrame00Block4262 rawFrame00Block4262_adjacent_checked
theorem rawFrame00Block4262_size_checked : (rawFrame00Block4262.size==256)=true := by decide +kernel
theorem rawFrame00Block4262_boundary_checked : decide (rawFrame00Block4261[rawFrame00Block4261.size-1]!.singletonWord < rawFrame00Block4262[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block4262_checked

theorem rawFrame00Block4263_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block4263=true := by decide +kernel
theorem rawFrame00Block4263_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block4263=true := adjacent_block_sound 0 (by decide) rawFrame00Block4263 rawFrame00Block4263_adjacent_checked
theorem rawFrame00Block4263_size_checked : (rawFrame00Block4263.size==256)=true := by decide +kernel
theorem rawFrame00Block4263_boundary_checked : decide (rawFrame00Block4262[rawFrame00Block4262.size-1]!.singletonWord < rawFrame00Block4263[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block4263_checked

theorem rawFrame00Block4264_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block4264=true := by decide +kernel
theorem rawFrame00Block4264_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block4264=true := adjacent_block_sound 0 (by decide) rawFrame00Block4264 rawFrame00Block4264_adjacent_checked
theorem rawFrame00Block4264_size_checked : (rawFrame00Block4264.size==256)=true := by decide +kernel
theorem rawFrame00Block4264_boundary_checked : decide (rawFrame00Block4263[rawFrame00Block4263.size-1]!.singletonWord < rawFrame00Block4264[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block4264_checked

theorem rawFrame00Block4265_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block4265=true := by decide +kernel
theorem rawFrame00Block4265_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block4265=true := adjacent_block_sound 0 (by decide) rawFrame00Block4265 rawFrame00Block4265_adjacent_checked
theorem rawFrame00Block4265_size_checked : (rawFrame00Block4265.size==256)=true := by decide +kernel
theorem rawFrame00Block4265_boundary_checked : decide (rawFrame00Block4264[rawFrame00Block4264.size-1]!.singletonWord < rawFrame00Block4265[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block4265_checked

theorem rawFrame00Block4266_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block4266=true := by decide +kernel
theorem rawFrame00Block4266_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block4266=true := adjacent_block_sound 0 (by decide) rawFrame00Block4266 rawFrame00Block4266_adjacent_checked
theorem rawFrame00Block4266_size_checked : (rawFrame00Block4266.size==256)=true := by decide +kernel
theorem rawFrame00Block4266_boundary_checked : decide (rawFrame00Block4265[rawFrame00Block4265.size-1]!.singletonWord < rawFrame00Block4266[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block4266_checked

theorem rawFrame00Block4267_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block4267=true := by decide +kernel
theorem rawFrame00Block4267_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block4267=true := adjacent_block_sound 0 (by decide) rawFrame00Block4267 rawFrame00Block4267_adjacent_checked
theorem rawFrame00Block4267_size_checked : (rawFrame00Block4267.size==256)=true := by decide +kernel
theorem rawFrame00Block4267_boundary_checked : decide (rawFrame00Block4266[rawFrame00Block4266.size-1]!.singletonWord < rawFrame00Block4267[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block4267_checked

theorem rawFrame00Block4268_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block4268=true := by decide +kernel
theorem rawFrame00Block4268_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block4268=true := adjacent_block_sound 0 (by decide) rawFrame00Block4268 rawFrame00Block4268_adjacent_checked
theorem rawFrame00Block4268_size_checked : (rawFrame00Block4268.size==256)=true := by decide +kernel
theorem rawFrame00Block4268_boundary_checked : decide (rawFrame00Block4267[rawFrame00Block4267.size-1]!.singletonWord < rawFrame00Block4268[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block4268_checked

theorem rawFrame00Block4269_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block4269=true := by decide +kernel
theorem rawFrame00Block4269_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block4269=true := adjacent_block_sound 0 (by decide) rawFrame00Block4269 rawFrame00Block4269_adjacent_checked
theorem rawFrame00Block4269_size_checked : (rawFrame00Block4269.size==256)=true := by decide +kernel
theorem rawFrame00Block4269_boundary_checked : decide (rawFrame00Block4268[rawFrame00Block4268.size-1]!.singletonWord < rawFrame00Block4269[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block4269_checked

theorem rawFrame00Block4270_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block4270=true := by decide +kernel
theorem rawFrame00Block4270_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block4270=true := adjacent_block_sound 0 (by decide) rawFrame00Block4270 rawFrame00Block4270_adjacent_checked
theorem rawFrame00Block4270_size_checked : (rawFrame00Block4270.size==256)=true := by decide +kernel
theorem rawFrame00Block4270_boundary_checked : decide (rawFrame00Block4269[rawFrame00Block4269.size-1]!.singletonWord < rawFrame00Block4270[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block4270_checked

theorem rawFrame00Block4271_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block4271=true := by decide +kernel
theorem rawFrame00Block4271_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block4271=true := adjacent_block_sound 0 (by decide) rawFrame00Block4271 rawFrame00Block4271_adjacent_checked
theorem rawFrame00Block4271_size_checked : (rawFrame00Block4271.size==256)=true := by decide +kernel
theorem rawFrame00Block4271_boundary_checked : decide (rawFrame00Block4270[rawFrame00Block4270.size-1]!.singletonWord < rawFrame00Block4271[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block4271_checked

theorem rawFrame00Block4272_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block4272=true := by decide +kernel
theorem rawFrame00Block4272_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block4272=true := adjacent_block_sound 0 (by decide) rawFrame00Block4272 rawFrame00Block4272_adjacent_checked
theorem rawFrame00Block4272_size_checked : (rawFrame00Block4272.size==256)=true := by decide +kernel
theorem rawFrame00Block4272_boundary_checked : decide (rawFrame00Block4271[rawFrame00Block4271.size-1]!.singletonWord < rawFrame00Block4272[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block4272_checked

theorem rawFrame00Block4273_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block4273=true := by decide +kernel
theorem rawFrame00Block4273_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block4273=true := adjacent_block_sound 0 (by decide) rawFrame00Block4273 rawFrame00Block4273_adjacent_checked
theorem rawFrame00Block4273_size_checked : (rawFrame00Block4273.size==256)=true := by decide +kernel
theorem rawFrame00Block4273_boundary_checked : decide (rawFrame00Block4272[rawFrame00Block4272.size-1]!.singletonWord < rawFrame00Block4273[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block4273_checked

theorem rawFrame00Block4274_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block4274=true := by decide +kernel
theorem rawFrame00Block4274_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block4274=true := adjacent_block_sound 0 (by decide) rawFrame00Block4274 rawFrame00Block4274_adjacent_checked
theorem rawFrame00Block4274_size_checked : (rawFrame00Block4274.size==256)=true := by decide +kernel
theorem rawFrame00Block4274_boundary_checked : decide (rawFrame00Block4273[rawFrame00Block4273.size-1]!.singletonWord < rawFrame00Block4274[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block4274_checked

theorem rawFrame00Block4275_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block4275=true := by decide +kernel
theorem rawFrame00Block4275_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block4275=true := adjacent_block_sound 0 (by decide) rawFrame00Block4275 rawFrame00Block4275_adjacent_checked
theorem rawFrame00Block4275_size_checked : (rawFrame00Block4275.size==256)=true := by decide +kernel
theorem rawFrame00Block4275_boundary_checked : decide (rawFrame00Block4274[rawFrame00Block4274.size-1]!.singletonWord < rawFrame00Block4275[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block4275_checked

theorem rawFrame00Block4276_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block4276=true := by decide +kernel
theorem rawFrame00Block4276_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block4276=true := adjacent_block_sound 0 (by decide) rawFrame00Block4276 rawFrame00Block4276_adjacent_checked
theorem rawFrame00Block4276_size_checked : (rawFrame00Block4276.size==256)=true := by decide +kernel
theorem rawFrame00Block4276_boundary_checked : decide (rawFrame00Block4275[rawFrame00Block4275.size-1]!.singletonWord < rawFrame00Block4276[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block4276_checked

theorem rawFrame00Block4277_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block4277=true := by decide +kernel
theorem rawFrame00Block4277_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block4277=true := adjacent_block_sound 0 (by decide) rawFrame00Block4277 rawFrame00Block4277_adjacent_checked
theorem rawFrame00Block4277_size_checked : (rawFrame00Block4277.size==256)=true := by decide +kernel
theorem rawFrame00Block4277_boundary_checked : decide (rawFrame00Block4276[rawFrame00Block4276.size-1]!.singletonWord < rawFrame00Block4277[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block4277_checked

theorem rawFrame00Block4278_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block4278=true := by decide +kernel
theorem rawFrame00Block4278_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block4278=true := adjacent_block_sound 0 (by decide) rawFrame00Block4278 rawFrame00Block4278_adjacent_checked
theorem rawFrame00Block4278_size_checked : (rawFrame00Block4278.size==256)=true := by decide +kernel
theorem rawFrame00Block4278_boundary_checked : decide (rawFrame00Block4277[rawFrame00Block4277.size-1]!.singletonWord < rawFrame00Block4278[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block4278_checked

theorem rawFrame00Block4279_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block4279=true := by decide +kernel
theorem rawFrame00Block4279_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block4279=true := adjacent_block_sound 0 (by decide) rawFrame00Block4279 rawFrame00Block4279_adjacent_checked
theorem rawFrame00Block4279_size_checked : (rawFrame00Block4279.size==256)=true := by decide +kernel
theorem rawFrame00Block4279_boundary_checked : decide (rawFrame00Block4278[rawFrame00Block4278.size-1]!.singletonWord < rawFrame00Block4279[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block4279_checked

theorem rawFrame00Block4280_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block4280=true := by decide +kernel
theorem rawFrame00Block4280_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block4280=true := adjacent_block_sound 0 (by decide) rawFrame00Block4280 rawFrame00Block4280_adjacent_checked
theorem rawFrame00Block4280_size_checked : (rawFrame00Block4280.size==256)=true := by decide +kernel
theorem rawFrame00Block4280_boundary_checked : decide (rawFrame00Block4279[rawFrame00Block4279.size-1]!.singletonWord < rawFrame00Block4280[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block4280_checked

theorem rawFrame00Block4281_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block4281=true := by decide +kernel
theorem rawFrame00Block4281_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block4281=true := adjacent_block_sound 0 (by decide) rawFrame00Block4281 rawFrame00Block4281_adjacent_checked
theorem rawFrame00Block4281_size_checked : (rawFrame00Block4281.size==256)=true := by decide +kernel
theorem rawFrame00Block4281_boundary_checked : decide (rawFrame00Block4280[rawFrame00Block4280.size-1]!.singletonWord < rawFrame00Block4281[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block4281_checked

theorem rawFrame00Block4282_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block4282=true := by decide +kernel
theorem rawFrame00Block4282_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block4282=true := adjacent_block_sound 0 (by decide) rawFrame00Block4282 rawFrame00Block4282_adjacent_checked
theorem rawFrame00Block4282_size_checked : (rawFrame00Block4282.size==256)=true := by decide +kernel
theorem rawFrame00Block4282_boundary_checked : decide (rawFrame00Block4281[rawFrame00Block4281.size-1]!.singletonWord < rawFrame00Block4282[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block4282_checked

theorem rawFrame00Block4283_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block4283=true := by decide +kernel
theorem rawFrame00Block4283_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block4283=true := adjacent_block_sound 0 (by decide) rawFrame00Block4283 rawFrame00Block4283_adjacent_checked
theorem rawFrame00Block4283_size_checked : (rawFrame00Block4283.size==256)=true := by decide +kernel
theorem rawFrame00Block4283_boundary_checked : decide (rawFrame00Block4282[rawFrame00Block4282.size-1]!.singletonWord < rawFrame00Block4283[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block4283_checked

theorem rawFrame00Block4284_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block4284=true := by decide +kernel
theorem rawFrame00Block4284_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block4284=true := adjacent_block_sound 0 (by decide) rawFrame00Block4284 rawFrame00Block4284_adjacent_checked
theorem rawFrame00Block4284_size_checked : (rawFrame00Block4284.size==256)=true := by decide +kernel
theorem rawFrame00Block4284_boundary_checked : decide (rawFrame00Block4283[rawFrame00Block4283.size-1]!.singletonWord < rawFrame00Block4284[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block4284_checked

theorem rawFrame00Block4285_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block4285=true := by decide +kernel
theorem rawFrame00Block4285_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block4285=true := adjacent_block_sound 0 (by decide) rawFrame00Block4285 rawFrame00Block4285_adjacent_checked
theorem rawFrame00Block4285_size_checked : (rawFrame00Block4285.size==256)=true := by decide +kernel
theorem rawFrame00Block4285_boundary_checked : decide (rawFrame00Block4284[rawFrame00Block4284.size-1]!.singletonWord < rawFrame00Block4285[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block4285_checked

theorem rawFrame00Block4286_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block4286=true := by decide +kernel
theorem rawFrame00Block4286_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block4286=true := adjacent_block_sound 0 (by decide) rawFrame00Block4286 rawFrame00Block4286_adjacent_checked
theorem rawFrame00Block4286_size_checked : (rawFrame00Block4286.size==256)=true := by decide +kernel
theorem rawFrame00Block4286_boundary_checked : decide (rawFrame00Block4285[rawFrame00Block4285.size-1]!.singletonWord < rawFrame00Block4286[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block4286_checked

theorem rawFrame00Block4287_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block4287=true := by decide +kernel
theorem rawFrame00Block4287_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block4287=true := adjacent_block_sound 0 (by decide) rawFrame00Block4287 rawFrame00Block4287_adjacent_checked
theorem rawFrame00Block4287_size_checked : (rawFrame00Block4287.size==256)=true := by decide +kernel
theorem rawFrame00Block4287_boundary_checked : decide (rawFrame00Block4286[rawFrame00Block4286.size-1]!.singletonWord < rawFrame00Block4287[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block4287_checked

end TanukiP62.RawSyndromeCover.CertificateData
