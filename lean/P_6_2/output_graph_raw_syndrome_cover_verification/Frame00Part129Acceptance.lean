import P_6_2.output_graph_raw_syndrome_cover_verification.Frame00Part129
import P_6_2.output_graph_raw_syndrome_cover_verification.Frames
import P_6_2.output_graph_raw_syndrome_cover_verification.NormalizedTargets
import P_6_2.output_graph_raw_syndrome_cover_verification.Checks
import P_6_2.output_graph_raw_syndrome_cover_verification.AdjacentListEvaluation
import P_6_2.output_graph_raw_syndrome_cover_verification.Frame00Part128
namespace TanukiP62.RawSyndromeCover.CertificateData
open CoordinateSwapEvaluation
set_option maxHeartbeats 0
set_option maxRecDepth 100000

theorem rawFrame00Block4128_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block4128=true := by decide +kernel
theorem rawFrame00Block4128_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block4128=true := adjacent_block_sound 0 (by decide) rawFrame00Block4128 rawFrame00Block4128_adjacent_checked
theorem rawFrame00Block4128_size_checked : (rawFrame00Block4128.size==256)=true := by decide +kernel
theorem rawFrame00Block4128_boundary_checked : decide (rawFrame00Block4127[rawFrame00Block4127.size-1]!.singletonWord < rawFrame00Block4128[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block4128_checked

theorem rawFrame00Block4129_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block4129=true := by decide +kernel
theorem rawFrame00Block4129_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block4129=true := adjacent_block_sound 0 (by decide) rawFrame00Block4129 rawFrame00Block4129_adjacent_checked
theorem rawFrame00Block4129_size_checked : (rawFrame00Block4129.size==256)=true := by decide +kernel
theorem rawFrame00Block4129_boundary_checked : decide (rawFrame00Block4128[rawFrame00Block4128.size-1]!.singletonWord < rawFrame00Block4129[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block4129_checked

theorem rawFrame00Block4130_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block4130=true := by decide +kernel
theorem rawFrame00Block4130_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block4130=true := adjacent_block_sound 0 (by decide) rawFrame00Block4130 rawFrame00Block4130_adjacent_checked
theorem rawFrame00Block4130_size_checked : (rawFrame00Block4130.size==256)=true := by decide +kernel
theorem rawFrame00Block4130_boundary_checked : decide (rawFrame00Block4129[rawFrame00Block4129.size-1]!.singletonWord < rawFrame00Block4130[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block4130_checked

theorem rawFrame00Block4131_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block4131=true := by decide +kernel
theorem rawFrame00Block4131_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block4131=true := adjacent_block_sound 0 (by decide) rawFrame00Block4131 rawFrame00Block4131_adjacent_checked
theorem rawFrame00Block4131_size_checked : (rawFrame00Block4131.size==256)=true := by decide +kernel
theorem rawFrame00Block4131_boundary_checked : decide (rawFrame00Block4130[rawFrame00Block4130.size-1]!.singletonWord < rawFrame00Block4131[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block4131_checked

theorem rawFrame00Block4132_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block4132=true := by decide +kernel
theorem rawFrame00Block4132_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block4132=true := adjacent_block_sound 0 (by decide) rawFrame00Block4132 rawFrame00Block4132_adjacent_checked
theorem rawFrame00Block4132_size_checked : (rawFrame00Block4132.size==256)=true := by decide +kernel
theorem rawFrame00Block4132_boundary_checked : decide (rawFrame00Block4131[rawFrame00Block4131.size-1]!.singletonWord < rawFrame00Block4132[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block4132_checked

theorem rawFrame00Block4133_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block4133=true := by decide +kernel
theorem rawFrame00Block4133_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block4133=true := adjacent_block_sound 0 (by decide) rawFrame00Block4133 rawFrame00Block4133_adjacent_checked
theorem rawFrame00Block4133_size_checked : (rawFrame00Block4133.size==256)=true := by decide +kernel
theorem rawFrame00Block4133_boundary_checked : decide (rawFrame00Block4132[rawFrame00Block4132.size-1]!.singletonWord < rawFrame00Block4133[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block4133_checked

theorem rawFrame00Block4134_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block4134=true := by decide +kernel
theorem rawFrame00Block4134_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block4134=true := adjacent_block_sound 0 (by decide) rawFrame00Block4134 rawFrame00Block4134_adjacent_checked
theorem rawFrame00Block4134_size_checked : (rawFrame00Block4134.size==256)=true := by decide +kernel
theorem rawFrame00Block4134_boundary_checked : decide (rawFrame00Block4133[rawFrame00Block4133.size-1]!.singletonWord < rawFrame00Block4134[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block4134_checked

theorem rawFrame00Block4135_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block4135=true := by decide +kernel
theorem rawFrame00Block4135_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block4135=true := adjacent_block_sound 0 (by decide) rawFrame00Block4135 rawFrame00Block4135_adjacent_checked
theorem rawFrame00Block4135_size_checked : (rawFrame00Block4135.size==256)=true := by decide +kernel
theorem rawFrame00Block4135_boundary_checked : decide (rawFrame00Block4134[rawFrame00Block4134.size-1]!.singletonWord < rawFrame00Block4135[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block4135_checked

theorem rawFrame00Block4136_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block4136=true := by decide +kernel
theorem rawFrame00Block4136_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block4136=true := adjacent_block_sound 0 (by decide) rawFrame00Block4136 rawFrame00Block4136_adjacent_checked
theorem rawFrame00Block4136_size_checked : (rawFrame00Block4136.size==256)=true := by decide +kernel
theorem rawFrame00Block4136_boundary_checked : decide (rawFrame00Block4135[rawFrame00Block4135.size-1]!.singletonWord < rawFrame00Block4136[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block4136_checked

theorem rawFrame00Block4137_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block4137=true := by decide +kernel
theorem rawFrame00Block4137_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block4137=true := adjacent_block_sound 0 (by decide) rawFrame00Block4137 rawFrame00Block4137_adjacent_checked
theorem rawFrame00Block4137_size_checked : (rawFrame00Block4137.size==256)=true := by decide +kernel
theorem rawFrame00Block4137_boundary_checked : decide (rawFrame00Block4136[rawFrame00Block4136.size-1]!.singletonWord < rawFrame00Block4137[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block4137_checked

theorem rawFrame00Block4138_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block4138=true := by decide +kernel
theorem rawFrame00Block4138_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block4138=true := adjacent_block_sound 0 (by decide) rawFrame00Block4138 rawFrame00Block4138_adjacent_checked
theorem rawFrame00Block4138_size_checked : (rawFrame00Block4138.size==256)=true := by decide +kernel
theorem rawFrame00Block4138_boundary_checked : decide (rawFrame00Block4137[rawFrame00Block4137.size-1]!.singletonWord < rawFrame00Block4138[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block4138_checked

theorem rawFrame00Block4139_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block4139=true := by decide +kernel
theorem rawFrame00Block4139_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block4139=true := adjacent_block_sound 0 (by decide) rawFrame00Block4139 rawFrame00Block4139_adjacent_checked
theorem rawFrame00Block4139_size_checked : (rawFrame00Block4139.size==256)=true := by decide +kernel
theorem rawFrame00Block4139_boundary_checked : decide (rawFrame00Block4138[rawFrame00Block4138.size-1]!.singletonWord < rawFrame00Block4139[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block4139_checked

theorem rawFrame00Block4140_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block4140=true := by decide +kernel
theorem rawFrame00Block4140_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block4140=true := adjacent_block_sound 0 (by decide) rawFrame00Block4140 rawFrame00Block4140_adjacent_checked
theorem rawFrame00Block4140_size_checked : (rawFrame00Block4140.size==256)=true := by decide +kernel
theorem rawFrame00Block4140_boundary_checked : decide (rawFrame00Block4139[rawFrame00Block4139.size-1]!.singletonWord < rawFrame00Block4140[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block4140_checked

theorem rawFrame00Block4141_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block4141=true := by decide +kernel
theorem rawFrame00Block4141_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block4141=true := adjacent_block_sound 0 (by decide) rawFrame00Block4141 rawFrame00Block4141_adjacent_checked
theorem rawFrame00Block4141_size_checked : (rawFrame00Block4141.size==256)=true := by decide +kernel
theorem rawFrame00Block4141_boundary_checked : decide (rawFrame00Block4140[rawFrame00Block4140.size-1]!.singletonWord < rawFrame00Block4141[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block4141_checked

theorem rawFrame00Block4142_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block4142=true := by decide +kernel
theorem rawFrame00Block4142_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block4142=true := adjacent_block_sound 0 (by decide) rawFrame00Block4142 rawFrame00Block4142_adjacent_checked
theorem rawFrame00Block4142_size_checked : (rawFrame00Block4142.size==256)=true := by decide +kernel
theorem rawFrame00Block4142_boundary_checked : decide (rawFrame00Block4141[rawFrame00Block4141.size-1]!.singletonWord < rawFrame00Block4142[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block4142_checked

theorem rawFrame00Block4143_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block4143=true := by decide +kernel
theorem rawFrame00Block4143_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block4143=true := adjacent_block_sound 0 (by decide) rawFrame00Block4143 rawFrame00Block4143_adjacent_checked
theorem rawFrame00Block4143_size_checked : (rawFrame00Block4143.size==256)=true := by decide +kernel
theorem rawFrame00Block4143_boundary_checked : decide (rawFrame00Block4142[rawFrame00Block4142.size-1]!.singletonWord < rawFrame00Block4143[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block4143_checked

theorem rawFrame00Block4144_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block4144=true := by decide +kernel
theorem rawFrame00Block4144_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block4144=true := adjacent_block_sound 0 (by decide) rawFrame00Block4144 rawFrame00Block4144_adjacent_checked
theorem rawFrame00Block4144_size_checked : (rawFrame00Block4144.size==256)=true := by decide +kernel
theorem rawFrame00Block4144_boundary_checked : decide (rawFrame00Block4143[rawFrame00Block4143.size-1]!.singletonWord < rawFrame00Block4144[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block4144_checked

theorem rawFrame00Block4145_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block4145=true := by decide +kernel
theorem rawFrame00Block4145_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block4145=true := adjacent_block_sound 0 (by decide) rawFrame00Block4145 rawFrame00Block4145_adjacent_checked
theorem rawFrame00Block4145_size_checked : (rawFrame00Block4145.size==256)=true := by decide +kernel
theorem rawFrame00Block4145_boundary_checked : decide (rawFrame00Block4144[rawFrame00Block4144.size-1]!.singletonWord < rawFrame00Block4145[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block4145_checked

theorem rawFrame00Block4146_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block4146=true := by decide +kernel
theorem rawFrame00Block4146_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block4146=true := adjacent_block_sound 0 (by decide) rawFrame00Block4146 rawFrame00Block4146_adjacent_checked
theorem rawFrame00Block4146_size_checked : (rawFrame00Block4146.size==256)=true := by decide +kernel
theorem rawFrame00Block4146_boundary_checked : decide (rawFrame00Block4145[rawFrame00Block4145.size-1]!.singletonWord < rawFrame00Block4146[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block4146_checked

theorem rawFrame00Block4147_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block4147=true := by decide +kernel
theorem rawFrame00Block4147_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block4147=true := adjacent_block_sound 0 (by decide) rawFrame00Block4147 rawFrame00Block4147_adjacent_checked
theorem rawFrame00Block4147_size_checked : (rawFrame00Block4147.size==256)=true := by decide +kernel
theorem rawFrame00Block4147_boundary_checked : decide (rawFrame00Block4146[rawFrame00Block4146.size-1]!.singletonWord < rawFrame00Block4147[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block4147_checked

theorem rawFrame00Block4148_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block4148=true := by decide +kernel
theorem rawFrame00Block4148_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block4148=true := adjacent_block_sound 0 (by decide) rawFrame00Block4148 rawFrame00Block4148_adjacent_checked
theorem rawFrame00Block4148_size_checked : (rawFrame00Block4148.size==256)=true := by decide +kernel
theorem rawFrame00Block4148_boundary_checked : decide (rawFrame00Block4147[rawFrame00Block4147.size-1]!.singletonWord < rawFrame00Block4148[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block4148_checked

theorem rawFrame00Block4149_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block4149=true := by decide +kernel
theorem rawFrame00Block4149_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block4149=true := adjacent_block_sound 0 (by decide) rawFrame00Block4149 rawFrame00Block4149_adjacent_checked
theorem rawFrame00Block4149_size_checked : (rawFrame00Block4149.size==256)=true := by decide +kernel
theorem rawFrame00Block4149_boundary_checked : decide (rawFrame00Block4148[rawFrame00Block4148.size-1]!.singletonWord < rawFrame00Block4149[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block4149_checked

theorem rawFrame00Block4150_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block4150=true := by decide +kernel
theorem rawFrame00Block4150_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block4150=true := adjacent_block_sound 0 (by decide) rawFrame00Block4150 rawFrame00Block4150_adjacent_checked
theorem rawFrame00Block4150_size_checked : (rawFrame00Block4150.size==256)=true := by decide +kernel
theorem rawFrame00Block4150_boundary_checked : decide (rawFrame00Block4149[rawFrame00Block4149.size-1]!.singletonWord < rawFrame00Block4150[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block4150_checked

theorem rawFrame00Block4151_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block4151=true := by decide +kernel
theorem rawFrame00Block4151_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block4151=true := adjacent_block_sound 0 (by decide) rawFrame00Block4151 rawFrame00Block4151_adjacent_checked
theorem rawFrame00Block4151_size_checked : (rawFrame00Block4151.size==256)=true := by decide +kernel
theorem rawFrame00Block4151_boundary_checked : decide (rawFrame00Block4150[rawFrame00Block4150.size-1]!.singletonWord < rawFrame00Block4151[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block4151_checked

theorem rawFrame00Block4152_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block4152=true := by decide +kernel
theorem rawFrame00Block4152_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block4152=true := adjacent_block_sound 0 (by decide) rawFrame00Block4152 rawFrame00Block4152_adjacent_checked
theorem rawFrame00Block4152_size_checked : (rawFrame00Block4152.size==256)=true := by decide +kernel
theorem rawFrame00Block4152_boundary_checked : decide (rawFrame00Block4151[rawFrame00Block4151.size-1]!.singletonWord < rawFrame00Block4152[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block4152_checked

theorem rawFrame00Block4153_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block4153=true := by decide +kernel
theorem rawFrame00Block4153_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block4153=true := adjacent_block_sound 0 (by decide) rawFrame00Block4153 rawFrame00Block4153_adjacent_checked
theorem rawFrame00Block4153_size_checked : (rawFrame00Block4153.size==256)=true := by decide +kernel
theorem rawFrame00Block4153_boundary_checked : decide (rawFrame00Block4152[rawFrame00Block4152.size-1]!.singletonWord < rawFrame00Block4153[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block4153_checked

theorem rawFrame00Block4154_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block4154=true := by decide +kernel
theorem rawFrame00Block4154_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block4154=true := adjacent_block_sound 0 (by decide) rawFrame00Block4154 rawFrame00Block4154_adjacent_checked
theorem rawFrame00Block4154_size_checked : (rawFrame00Block4154.size==256)=true := by decide +kernel
theorem rawFrame00Block4154_boundary_checked : decide (rawFrame00Block4153[rawFrame00Block4153.size-1]!.singletonWord < rawFrame00Block4154[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block4154_checked

theorem rawFrame00Block4155_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block4155=true := by decide +kernel
theorem rawFrame00Block4155_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block4155=true := adjacent_block_sound 0 (by decide) rawFrame00Block4155 rawFrame00Block4155_adjacent_checked
theorem rawFrame00Block4155_size_checked : (rawFrame00Block4155.size==256)=true := by decide +kernel
theorem rawFrame00Block4155_boundary_checked : decide (rawFrame00Block4154[rawFrame00Block4154.size-1]!.singletonWord < rawFrame00Block4155[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block4155_checked

theorem rawFrame00Block4156_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block4156=true := by decide +kernel
theorem rawFrame00Block4156_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block4156=true := adjacent_block_sound 0 (by decide) rawFrame00Block4156 rawFrame00Block4156_adjacent_checked
theorem rawFrame00Block4156_size_checked : (rawFrame00Block4156.size==256)=true := by decide +kernel
theorem rawFrame00Block4156_boundary_checked : decide (rawFrame00Block4155[rawFrame00Block4155.size-1]!.singletonWord < rawFrame00Block4156[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block4156_checked

theorem rawFrame00Block4157_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block4157=true := by decide +kernel
theorem rawFrame00Block4157_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block4157=true := adjacent_block_sound 0 (by decide) rawFrame00Block4157 rawFrame00Block4157_adjacent_checked
theorem rawFrame00Block4157_size_checked : (rawFrame00Block4157.size==256)=true := by decide +kernel
theorem rawFrame00Block4157_boundary_checked : decide (rawFrame00Block4156[rawFrame00Block4156.size-1]!.singletonWord < rawFrame00Block4157[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block4157_checked

theorem rawFrame00Block4158_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block4158=true := by decide +kernel
theorem rawFrame00Block4158_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block4158=true := adjacent_block_sound 0 (by decide) rawFrame00Block4158 rawFrame00Block4158_adjacent_checked
theorem rawFrame00Block4158_size_checked : (rawFrame00Block4158.size==256)=true := by decide +kernel
theorem rawFrame00Block4158_boundary_checked : decide (rawFrame00Block4157[rawFrame00Block4157.size-1]!.singletonWord < rawFrame00Block4158[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block4158_checked

theorem rawFrame00Block4159_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block4159=true := by decide +kernel
theorem rawFrame00Block4159_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block4159=true := adjacent_block_sound 0 (by decide) rawFrame00Block4159 rawFrame00Block4159_adjacent_checked
theorem rawFrame00Block4159_size_checked : (rawFrame00Block4159.size==256)=true := by decide +kernel
theorem rawFrame00Block4159_boundary_checked : decide (rawFrame00Block4158[rawFrame00Block4158.size-1]!.singletonWord < rawFrame00Block4159[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block4159_checked

end TanukiP62.RawSyndromeCover.CertificateData
