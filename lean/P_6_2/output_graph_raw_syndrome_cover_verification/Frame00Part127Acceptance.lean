import P_6_2.output_graph_raw_syndrome_cover_verification.Frame00Part127
import P_6_2.output_graph_raw_syndrome_cover_verification.Frames
import P_6_2.output_graph_raw_syndrome_cover_verification.NormalizedTargets
import P_6_2.output_graph_raw_syndrome_cover_verification.Checks
import P_6_2.output_graph_raw_syndrome_cover_verification.AdjacentListEvaluation
import P_6_2.output_graph_raw_syndrome_cover_verification.Frame00Part126
namespace TanukiP62.RawSyndromeCover.CertificateData
open CoordinateSwapEvaluation
set_option maxHeartbeats 0
set_option maxRecDepth 100000

theorem rawFrame00Block4064_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block4064=true := by decide +kernel
theorem rawFrame00Block4064_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block4064=true := adjacent_block_sound 0 (by decide) rawFrame00Block4064 rawFrame00Block4064_adjacent_checked
theorem rawFrame00Block4064_size_checked : (rawFrame00Block4064.size==256)=true := by decide +kernel
theorem rawFrame00Block4064_boundary_checked : decide (rawFrame00Block4063[rawFrame00Block4063.size-1]!.singletonWord < rawFrame00Block4064[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block4064_checked

theorem rawFrame00Block4065_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block4065=true := by decide +kernel
theorem rawFrame00Block4065_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block4065=true := adjacent_block_sound 0 (by decide) rawFrame00Block4065 rawFrame00Block4065_adjacent_checked
theorem rawFrame00Block4065_size_checked : (rawFrame00Block4065.size==256)=true := by decide +kernel
theorem rawFrame00Block4065_boundary_checked : decide (rawFrame00Block4064[rawFrame00Block4064.size-1]!.singletonWord < rawFrame00Block4065[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block4065_checked

theorem rawFrame00Block4066_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block4066=true := by decide +kernel
theorem rawFrame00Block4066_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block4066=true := adjacent_block_sound 0 (by decide) rawFrame00Block4066 rawFrame00Block4066_adjacent_checked
theorem rawFrame00Block4066_size_checked : (rawFrame00Block4066.size==256)=true := by decide +kernel
theorem rawFrame00Block4066_boundary_checked : decide (rawFrame00Block4065[rawFrame00Block4065.size-1]!.singletonWord < rawFrame00Block4066[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block4066_checked

theorem rawFrame00Block4067_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block4067=true := by decide +kernel
theorem rawFrame00Block4067_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block4067=true := adjacent_block_sound 0 (by decide) rawFrame00Block4067 rawFrame00Block4067_adjacent_checked
theorem rawFrame00Block4067_size_checked : (rawFrame00Block4067.size==256)=true := by decide +kernel
theorem rawFrame00Block4067_boundary_checked : decide (rawFrame00Block4066[rawFrame00Block4066.size-1]!.singletonWord < rawFrame00Block4067[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block4067_checked

theorem rawFrame00Block4068_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block4068=true := by decide +kernel
theorem rawFrame00Block4068_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block4068=true := adjacent_block_sound 0 (by decide) rawFrame00Block4068 rawFrame00Block4068_adjacent_checked
theorem rawFrame00Block4068_size_checked : (rawFrame00Block4068.size==256)=true := by decide +kernel
theorem rawFrame00Block4068_boundary_checked : decide (rawFrame00Block4067[rawFrame00Block4067.size-1]!.singletonWord < rawFrame00Block4068[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block4068_checked

theorem rawFrame00Block4069_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block4069=true := by decide +kernel
theorem rawFrame00Block4069_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block4069=true := adjacent_block_sound 0 (by decide) rawFrame00Block4069 rawFrame00Block4069_adjacent_checked
theorem rawFrame00Block4069_size_checked : (rawFrame00Block4069.size==256)=true := by decide +kernel
theorem rawFrame00Block4069_boundary_checked : decide (rawFrame00Block4068[rawFrame00Block4068.size-1]!.singletonWord < rawFrame00Block4069[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block4069_checked

theorem rawFrame00Block4070_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block4070=true := by decide +kernel
theorem rawFrame00Block4070_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block4070=true := adjacent_block_sound 0 (by decide) rawFrame00Block4070 rawFrame00Block4070_adjacent_checked
theorem rawFrame00Block4070_size_checked : (rawFrame00Block4070.size==256)=true := by decide +kernel
theorem rawFrame00Block4070_boundary_checked : decide (rawFrame00Block4069[rawFrame00Block4069.size-1]!.singletonWord < rawFrame00Block4070[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block4070_checked

theorem rawFrame00Block4071_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block4071=true := by decide +kernel
theorem rawFrame00Block4071_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block4071=true := adjacent_block_sound 0 (by decide) rawFrame00Block4071 rawFrame00Block4071_adjacent_checked
theorem rawFrame00Block4071_size_checked : (rawFrame00Block4071.size==256)=true := by decide +kernel
theorem rawFrame00Block4071_boundary_checked : decide (rawFrame00Block4070[rawFrame00Block4070.size-1]!.singletonWord < rawFrame00Block4071[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block4071_checked

theorem rawFrame00Block4072_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block4072=true := by decide +kernel
theorem rawFrame00Block4072_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block4072=true := adjacent_block_sound 0 (by decide) rawFrame00Block4072 rawFrame00Block4072_adjacent_checked
theorem rawFrame00Block4072_size_checked : (rawFrame00Block4072.size==256)=true := by decide +kernel
theorem rawFrame00Block4072_boundary_checked : decide (rawFrame00Block4071[rawFrame00Block4071.size-1]!.singletonWord < rawFrame00Block4072[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block4072_checked

theorem rawFrame00Block4073_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block4073=true := by decide +kernel
theorem rawFrame00Block4073_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block4073=true := adjacent_block_sound 0 (by decide) rawFrame00Block4073 rawFrame00Block4073_adjacent_checked
theorem rawFrame00Block4073_size_checked : (rawFrame00Block4073.size==256)=true := by decide +kernel
theorem rawFrame00Block4073_boundary_checked : decide (rawFrame00Block4072[rawFrame00Block4072.size-1]!.singletonWord < rawFrame00Block4073[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block4073_checked

theorem rawFrame00Block4074_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block4074=true := by decide +kernel
theorem rawFrame00Block4074_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block4074=true := adjacent_block_sound 0 (by decide) rawFrame00Block4074 rawFrame00Block4074_adjacent_checked
theorem rawFrame00Block4074_size_checked : (rawFrame00Block4074.size==256)=true := by decide +kernel
theorem rawFrame00Block4074_boundary_checked : decide (rawFrame00Block4073[rawFrame00Block4073.size-1]!.singletonWord < rawFrame00Block4074[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block4074_checked

theorem rawFrame00Block4075_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block4075=true := by decide +kernel
theorem rawFrame00Block4075_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block4075=true := adjacent_block_sound 0 (by decide) rawFrame00Block4075 rawFrame00Block4075_adjacent_checked
theorem rawFrame00Block4075_size_checked : (rawFrame00Block4075.size==256)=true := by decide +kernel
theorem rawFrame00Block4075_boundary_checked : decide (rawFrame00Block4074[rawFrame00Block4074.size-1]!.singletonWord < rawFrame00Block4075[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block4075_checked

theorem rawFrame00Block4076_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block4076=true := by decide +kernel
theorem rawFrame00Block4076_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block4076=true := adjacent_block_sound 0 (by decide) rawFrame00Block4076 rawFrame00Block4076_adjacent_checked
theorem rawFrame00Block4076_size_checked : (rawFrame00Block4076.size==256)=true := by decide +kernel
theorem rawFrame00Block4076_boundary_checked : decide (rawFrame00Block4075[rawFrame00Block4075.size-1]!.singletonWord < rawFrame00Block4076[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block4076_checked

theorem rawFrame00Block4077_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block4077=true := by decide +kernel
theorem rawFrame00Block4077_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block4077=true := adjacent_block_sound 0 (by decide) rawFrame00Block4077 rawFrame00Block4077_adjacent_checked
theorem rawFrame00Block4077_size_checked : (rawFrame00Block4077.size==256)=true := by decide +kernel
theorem rawFrame00Block4077_boundary_checked : decide (rawFrame00Block4076[rawFrame00Block4076.size-1]!.singletonWord < rawFrame00Block4077[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block4077_checked

theorem rawFrame00Block4078_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block4078=true := by decide +kernel
theorem rawFrame00Block4078_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block4078=true := adjacent_block_sound 0 (by decide) rawFrame00Block4078 rawFrame00Block4078_adjacent_checked
theorem rawFrame00Block4078_size_checked : (rawFrame00Block4078.size==256)=true := by decide +kernel
theorem rawFrame00Block4078_boundary_checked : decide (rawFrame00Block4077[rawFrame00Block4077.size-1]!.singletonWord < rawFrame00Block4078[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block4078_checked

theorem rawFrame00Block4079_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block4079=true := by decide +kernel
theorem rawFrame00Block4079_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block4079=true := adjacent_block_sound 0 (by decide) rawFrame00Block4079 rawFrame00Block4079_adjacent_checked
theorem rawFrame00Block4079_size_checked : (rawFrame00Block4079.size==256)=true := by decide +kernel
theorem rawFrame00Block4079_boundary_checked : decide (rawFrame00Block4078[rawFrame00Block4078.size-1]!.singletonWord < rawFrame00Block4079[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block4079_checked

theorem rawFrame00Block4080_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block4080=true := by decide +kernel
theorem rawFrame00Block4080_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block4080=true := adjacent_block_sound 0 (by decide) rawFrame00Block4080 rawFrame00Block4080_adjacent_checked
theorem rawFrame00Block4080_size_checked : (rawFrame00Block4080.size==256)=true := by decide +kernel
theorem rawFrame00Block4080_boundary_checked : decide (rawFrame00Block4079[rawFrame00Block4079.size-1]!.singletonWord < rawFrame00Block4080[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block4080_checked

theorem rawFrame00Block4081_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block4081=true := by decide +kernel
theorem rawFrame00Block4081_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block4081=true := adjacent_block_sound 0 (by decide) rawFrame00Block4081 rawFrame00Block4081_adjacent_checked
theorem rawFrame00Block4081_size_checked : (rawFrame00Block4081.size==256)=true := by decide +kernel
theorem rawFrame00Block4081_boundary_checked : decide (rawFrame00Block4080[rawFrame00Block4080.size-1]!.singletonWord < rawFrame00Block4081[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block4081_checked

theorem rawFrame00Block4082_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block4082=true := by decide +kernel
theorem rawFrame00Block4082_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block4082=true := adjacent_block_sound 0 (by decide) rawFrame00Block4082 rawFrame00Block4082_adjacent_checked
theorem rawFrame00Block4082_size_checked : (rawFrame00Block4082.size==256)=true := by decide +kernel
theorem rawFrame00Block4082_boundary_checked : decide (rawFrame00Block4081[rawFrame00Block4081.size-1]!.singletonWord < rawFrame00Block4082[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block4082_checked

theorem rawFrame00Block4083_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block4083=true := by decide +kernel
theorem rawFrame00Block4083_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block4083=true := adjacent_block_sound 0 (by decide) rawFrame00Block4083 rawFrame00Block4083_adjacent_checked
theorem rawFrame00Block4083_size_checked : (rawFrame00Block4083.size==256)=true := by decide +kernel
theorem rawFrame00Block4083_boundary_checked : decide (rawFrame00Block4082[rawFrame00Block4082.size-1]!.singletonWord < rawFrame00Block4083[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block4083_checked

theorem rawFrame00Block4084_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block4084=true := by decide +kernel
theorem rawFrame00Block4084_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block4084=true := adjacent_block_sound 0 (by decide) rawFrame00Block4084 rawFrame00Block4084_adjacent_checked
theorem rawFrame00Block4084_size_checked : (rawFrame00Block4084.size==256)=true := by decide +kernel
theorem rawFrame00Block4084_boundary_checked : decide (rawFrame00Block4083[rawFrame00Block4083.size-1]!.singletonWord < rawFrame00Block4084[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block4084_checked

theorem rawFrame00Block4085_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block4085=true := by decide +kernel
theorem rawFrame00Block4085_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block4085=true := adjacent_block_sound 0 (by decide) rawFrame00Block4085 rawFrame00Block4085_adjacent_checked
theorem rawFrame00Block4085_size_checked : (rawFrame00Block4085.size==256)=true := by decide +kernel
theorem rawFrame00Block4085_boundary_checked : decide (rawFrame00Block4084[rawFrame00Block4084.size-1]!.singletonWord < rawFrame00Block4085[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block4085_checked

theorem rawFrame00Block4086_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block4086=true := by decide +kernel
theorem rawFrame00Block4086_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block4086=true := adjacent_block_sound 0 (by decide) rawFrame00Block4086 rawFrame00Block4086_adjacent_checked
theorem rawFrame00Block4086_size_checked : (rawFrame00Block4086.size==256)=true := by decide +kernel
theorem rawFrame00Block4086_boundary_checked : decide (rawFrame00Block4085[rawFrame00Block4085.size-1]!.singletonWord < rawFrame00Block4086[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block4086_checked

theorem rawFrame00Block4087_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block4087=true := by decide +kernel
theorem rawFrame00Block4087_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block4087=true := adjacent_block_sound 0 (by decide) rawFrame00Block4087 rawFrame00Block4087_adjacent_checked
theorem rawFrame00Block4087_size_checked : (rawFrame00Block4087.size==256)=true := by decide +kernel
theorem rawFrame00Block4087_boundary_checked : decide (rawFrame00Block4086[rawFrame00Block4086.size-1]!.singletonWord < rawFrame00Block4087[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block4087_checked

theorem rawFrame00Block4088_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block4088=true := by decide +kernel
theorem rawFrame00Block4088_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block4088=true := adjacent_block_sound 0 (by decide) rawFrame00Block4088 rawFrame00Block4088_adjacent_checked
theorem rawFrame00Block4088_size_checked : (rawFrame00Block4088.size==256)=true := by decide +kernel
theorem rawFrame00Block4088_boundary_checked : decide (rawFrame00Block4087[rawFrame00Block4087.size-1]!.singletonWord < rawFrame00Block4088[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block4088_checked

theorem rawFrame00Block4089_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block4089=true := by decide +kernel
theorem rawFrame00Block4089_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block4089=true := adjacent_block_sound 0 (by decide) rawFrame00Block4089 rawFrame00Block4089_adjacent_checked
theorem rawFrame00Block4089_size_checked : (rawFrame00Block4089.size==256)=true := by decide +kernel
theorem rawFrame00Block4089_boundary_checked : decide (rawFrame00Block4088[rawFrame00Block4088.size-1]!.singletonWord < rawFrame00Block4089[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block4089_checked

theorem rawFrame00Block4090_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block4090=true := by decide +kernel
theorem rawFrame00Block4090_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block4090=true := adjacent_block_sound 0 (by decide) rawFrame00Block4090 rawFrame00Block4090_adjacent_checked
theorem rawFrame00Block4090_size_checked : (rawFrame00Block4090.size==256)=true := by decide +kernel
theorem rawFrame00Block4090_boundary_checked : decide (rawFrame00Block4089[rawFrame00Block4089.size-1]!.singletonWord < rawFrame00Block4090[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block4090_checked

theorem rawFrame00Block4091_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block4091=true := by decide +kernel
theorem rawFrame00Block4091_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block4091=true := adjacent_block_sound 0 (by decide) rawFrame00Block4091 rawFrame00Block4091_adjacent_checked
theorem rawFrame00Block4091_size_checked : (rawFrame00Block4091.size==256)=true := by decide +kernel
theorem rawFrame00Block4091_boundary_checked : decide (rawFrame00Block4090[rawFrame00Block4090.size-1]!.singletonWord < rawFrame00Block4091[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block4091_checked

theorem rawFrame00Block4092_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block4092=true := by decide +kernel
theorem rawFrame00Block4092_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block4092=true := adjacent_block_sound 0 (by decide) rawFrame00Block4092 rawFrame00Block4092_adjacent_checked
theorem rawFrame00Block4092_size_checked : (rawFrame00Block4092.size==256)=true := by decide +kernel
theorem rawFrame00Block4092_boundary_checked : decide (rawFrame00Block4091[rawFrame00Block4091.size-1]!.singletonWord < rawFrame00Block4092[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block4092_checked

theorem rawFrame00Block4093_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block4093=true := by decide +kernel
theorem rawFrame00Block4093_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block4093=true := adjacent_block_sound 0 (by decide) rawFrame00Block4093 rawFrame00Block4093_adjacent_checked
theorem rawFrame00Block4093_size_checked : (rawFrame00Block4093.size==256)=true := by decide +kernel
theorem rawFrame00Block4093_boundary_checked : decide (rawFrame00Block4092[rawFrame00Block4092.size-1]!.singletonWord < rawFrame00Block4093[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block4093_checked

theorem rawFrame00Block4094_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block4094=true := by decide +kernel
theorem rawFrame00Block4094_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block4094=true := adjacent_block_sound 0 (by decide) rawFrame00Block4094 rawFrame00Block4094_adjacent_checked
theorem rawFrame00Block4094_size_checked : (rawFrame00Block4094.size==256)=true := by decide +kernel
theorem rawFrame00Block4094_boundary_checked : decide (rawFrame00Block4093[rawFrame00Block4093.size-1]!.singletonWord < rawFrame00Block4094[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block4094_checked

theorem rawFrame00Block4095_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block4095=true := by decide +kernel
theorem rawFrame00Block4095_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block4095=true := adjacent_block_sound 0 (by decide) rawFrame00Block4095 rawFrame00Block4095_adjacent_checked
theorem rawFrame00Block4095_size_checked : (rawFrame00Block4095.size==256)=true := by decide +kernel
theorem rawFrame00Block4095_boundary_checked : decide (rawFrame00Block4094[rawFrame00Block4094.size-1]!.singletonWord < rawFrame00Block4095[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block4095_checked

end TanukiP62.RawSyndromeCover.CertificateData
