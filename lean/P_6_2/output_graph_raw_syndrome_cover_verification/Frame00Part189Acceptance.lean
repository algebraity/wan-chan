import P_6_2.output_graph_raw_syndrome_cover_verification.Frame00Part189
import P_6_2.output_graph_raw_syndrome_cover_verification.Frames
import P_6_2.output_graph_raw_syndrome_cover_verification.NormalizedTargets
import P_6_2.output_graph_raw_syndrome_cover_verification.Checks
import P_6_2.output_graph_raw_syndrome_cover_verification.AdjacentListEvaluation
import P_6_2.output_graph_raw_syndrome_cover_verification.Frame00Part188
namespace TanukiP62.RawSyndromeCover.CertificateData
open CoordinateSwapEvaluation
set_option maxHeartbeats 0
set_option maxRecDepth 100000

theorem rawFrame00Block6048_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block6048=true := by decide +kernel
theorem rawFrame00Block6048_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block6048=true := adjacent_block_sound 0 (by decide) rawFrame00Block6048 rawFrame00Block6048_adjacent_checked
theorem rawFrame00Block6048_size_checked : (rawFrame00Block6048.size==256)=true := by decide +kernel
theorem rawFrame00Block6048_boundary_checked : decide (rawFrame00Block6047[rawFrame00Block6047.size-1]!.singletonWord < rawFrame00Block6048[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block6048_checked

theorem rawFrame00Block6049_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block6049=true := by decide +kernel
theorem rawFrame00Block6049_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block6049=true := adjacent_block_sound 0 (by decide) rawFrame00Block6049 rawFrame00Block6049_adjacent_checked
theorem rawFrame00Block6049_size_checked : (rawFrame00Block6049.size==256)=true := by decide +kernel
theorem rawFrame00Block6049_boundary_checked : decide (rawFrame00Block6048[rawFrame00Block6048.size-1]!.singletonWord < rawFrame00Block6049[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block6049_checked

theorem rawFrame00Block6050_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block6050=true := by decide +kernel
theorem rawFrame00Block6050_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block6050=true := adjacent_block_sound 0 (by decide) rawFrame00Block6050 rawFrame00Block6050_adjacent_checked
theorem rawFrame00Block6050_size_checked : (rawFrame00Block6050.size==256)=true := by decide +kernel
theorem rawFrame00Block6050_boundary_checked : decide (rawFrame00Block6049[rawFrame00Block6049.size-1]!.singletonWord < rawFrame00Block6050[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block6050_checked

theorem rawFrame00Block6051_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block6051=true := by decide +kernel
theorem rawFrame00Block6051_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block6051=true := adjacent_block_sound 0 (by decide) rawFrame00Block6051 rawFrame00Block6051_adjacent_checked
theorem rawFrame00Block6051_size_checked : (rawFrame00Block6051.size==256)=true := by decide +kernel
theorem rawFrame00Block6051_boundary_checked : decide (rawFrame00Block6050[rawFrame00Block6050.size-1]!.singletonWord < rawFrame00Block6051[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block6051_checked

theorem rawFrame00Block6052_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block6052=true := by decide +kernel
theorem rawFrame00Block6052_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block6052=true := adjacent_block_sound 0 (by decide) rawFrame00Block6052 rawFrame00Block6052_adjacent_checked
theorem rawFrame00Block6052_size_checked : (rawFrame00Block6052.size==256)=true := by decide +kernel
theorem rawFrame00Block6052_boundary_checked : decide (rawFrame00Block6051[rawFrame00Block6051.size-1]!.singletonWord < rawFrame00Block6052[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block6052_checked

theorem rawFrame00Block6053_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block6053=true := by decide +kernel
theorem rawFrame00Block6053_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block6053=true := adjacent_block_sound 0 (by decide) rawFrame00Block6053 rawFrame00Block6053_adjacent_checked
theorem rawFrame00Block6053_size_checked : (rawFrame00Block6053.size==256)=true := by decide +kernel
theorem rawFrame00Block6053_boundary_checked : decide (rawFrame00Block6052[rawFrame00Block6052.size-1]!.singletonWord < rawFrame00Block6053[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block6053_checked

theorem rawFrame00Block6054_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block6054=true := by decide +kernel
theorem rawFrame00Block6054_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block6054=true := adjacent_block_sound 0 (by decide) rawFrame00Block6054 rawFrame00Block6054_adjacent_checked
theorem rawFrame00Block6054_size_checked : (rawFrame00Block6054.size==256)=true := by decide +kernel
theorem rawFrame00Block6054_boundary_checked : decide (rawFrame00Block6053[rawFrame00Block6053.size-1]!.singletonWord < rawFrame00Block6054[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block6054_checked

theorem rawFrame00Block6055_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block6055=true := by decide +kernel
theorem rawFrame00Block6055_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block6055=true := adjacent_block_sound 0 (by decide) rawFrame00Block6055 rawFrame00Block6055_adjacent_checked
theorem rawFrame00Block6055_size_checked : (rawFrame00Block6055.size==256)=true := by decide +kernel
theorem rawFrame00Block6055_boundary_checked : decide (rawFrame00Block6054[rawFrame00Block6054.size-1]!.singletonWord < rawFrame00Block6055[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block6055_checked

theorem rawFrame00Block6056_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block6056=true := by decide +kernel
theorem rawFrame00Block6056_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block6056=true := adjacent_block_sound 0 (by decide) rawFrame00Block6056 rawFrame00Block6056_adjacent_checked
theorem rawFrame00Block6056_size_checked : (rawFrame00Block6056.size==256)=true := by decide +kernel
theorem rawFrame00Block6056_boundary_checked : decide (rawFrame00Block6055[rawFrame00Block6055.size-1]!.singletonWord < rawFrame00Block6056[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block6056_checked

theorem rawFrame00Block6057_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block6057=true := by decide +kernel
theorem rawFrame00Block6057_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block6057=true := adjacent_block_sound 0 (by decide) rawFrame00Block6057 rawFrame00Block6057_adjacent_checked
theorem rawFrame00Block6057_size_checked : (rawFrame00Block6057.size==256)=true := by decide +kernel
theorem rawFrame00Block6057_boundary_checked : decide (rawFrame00Block6056[rawFrame00Block6056.size-1]!.singletonWord < rawFrame00Block6057[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block6057_checked

theorem rawFrame00Block6058_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block6058=true := by decide +kernel
theorem rawFrame00Block6058_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block6058=true := adjacent_block_sound 0 (by decide) rawFrame00Block6058 rawFrame00Block6058_adjacent_checked
theorem rawFrame00Block6058_size_checked : (rawFrame00Block6058.size==256)=true := by decide +kernel
theorem rawFrame00Block6058_boundary_checked : decide (rawFrame00Block6057[rawFrame00Block6057.size-1]!.singletonWord < rawFrame00Block6058[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block6058_checked

theorem rawFrame00Block6059_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block6059=true := by decide +kernel
theorem rawFrame00Block6059_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block6059=true := adjacent_block_sound 0 (by decide) rawFrame00Block6059 rawFrame00Block6059_adjacent_checked
theorem rawFrame00Block6059_size_checked : (rawFrame00Block6059.size==256)=true := by decide +kernel
theorem rawFrame00Block6059_boundary_checked : decide (rawFrame00Block6058[rawFrame00Block6058.size-1]!.singletonWord < rawFrame00Block6059[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block6059_checked

theorem rawFrame00Block6060_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block6060=true := by decide +kernel
theorem rawFrame00Block6060_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block6060=true := adjacent_block_sound 0 (by decide) rawFrame00Block6060 rawFrame00Block6060_adjacent_checked
theorem rawFrame00Block6060_size_checked : (rawFrame00Block6060.size==256)=true := by decide +kernel
theorem rawFrame00Block6060_boundary_checked : decide (rawFrame00Block6059[rawFrame00Block6059.size-1]!.singletonWord < rawFrame00Block6060[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block6060_checked

theorem rawFrame00Block6061_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block6061=true := by decide +kernel
theorem rawFrame00Block6061_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block6061=true := adjacent_block_sound 0 (by decide) rawFrame00Block6061 rawFrame00Block6061_adjacent_checked
theorem rawFrame00Block6061_size_checked : (rawFrame00Block6061.size==256)=true := by decide +kernel
theorem rawFrame00Block6061_boundary_checked : decide (rawFrame00Block6060[rawFrame00Block6060.size-1]!.singletonWord < rawFrame00Block6061[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block6061_checked

theorem rawFrame00Block6062_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block6062=true := by decide +kernel
theorem rawFrame00Block6062_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block6062=true := adjacent_block_sound 0 (by decide) rawFrame00Block6062 rawFrame00Block6062_adjacent_checked
theorem rawFrame00Block6062_size_checked : (rawFrame00Block6062.size==256)=true := by decide +kernel
theorem rawFrame00Block6062_boundary_checked : decide (rawFrame00Block6061[rawFrame00Block6061.size-1]!.singletonWord < rawFrame00Block6062[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block6062_checked

theorem rawFrame00Block6063_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block6063=true := by decide +kernel
theorem rawFrame00Block6063_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block6063=true := adjacent_block_sound 0 (by decide) rawFrame00Block6063 rawFrame00Block6063_adjacent_checked
theorem rawFrame00Block6063_size_checked : (rawFrame00Block6063.size==256)=true := by decide +kernel
theorem rawFrame00Block6063_boundary_checked : decide (rawFrame00Block6062[rawFrame00Block6062.size-1]!.singletonWord < rawFrame00Block6063[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block6063_checked

theorem rawFrame00Block6064_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block6064=true := by decide +kernel
theorem rawFrame00Block6064_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block6064=true := adjacent_block_sound 0 (by decide) rawFrame00Block6064 rawFrame00Block6064_adjacent_checked
theorem rawFrame00Block6064_size_checked : (rawFrame00Block6064.size==256)=true := by decide +kernel
theorem rawFrame00Block6064_boundary_checked : decide (rawFrame00Block6063[rawFrame00Block6063.size-1]!.singletonWord < rawFrame00Block6064[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block6064_checked

theorem rawFrame00Block6065_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block6065=true := by decide +kernel
theorem rawFrame00Block6065_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block6065=true := adjacent_block_sound 0 (by decide) rawFrame00Block6065 rawFrame00Block6065_adjacent_checked
theorem rawFrame00Block6065_size_checked : (rawFrame00Block6065.size==256)=true := by decide +kernel
theorem rawFrame00Block6065_boundary_checked : decide (rawFrame00Block6064[rawFrame00Block6064.size-1]!.singletonWord < rawFrame00Block6065[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block6065_checked

theorem rawFrame00Block6066_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block6066=true := by decide +kernel
theorem rawFrame00Block6066_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block6066=true := adjacent_block_sound 0 (by decide) rawFrame00Block6066 rawFrame00Block6066_adjacent_checked
theorem rawFrame00Block6066_size_checked : (rawFrame00Block6066.size==256)=true := by decide +kernel
theorem rawFrame00Block6066_boundary_checked : decide (rawFrame00Block6065[rawFrame00Block6065.size-1]!.singletonWord < rawFrame00Block6066[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block6066_checked

theorem rawFrame00Block6067_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block6067=true := by decide +kernel
theorem rawFrame00Block6067_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block6067=true := adjacent_block_sound 0 (by decide) rawFrame00Block6067 rawFrame00Block6067_adjacent_checked
theorem rawFrame00Block6067_size_checked : (rawFrame00Block6067.size==256)=true := by decide +kernel
theorem rawFrame00Block6067_boundary_checked : decide (rawFrame00Block6066[rawFrame00Block6066.size-1]!.singletonWord < rawFrame00Block6067[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block6067_checked

theorem rawFrame00Block6068_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block6068=true := by decide +kernel
theorem rawFrame00Block6068_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block6068=true := adjacent_block_sound 0 (by decide) rawFrame00Block6068 rawFrame00Block6068_adjacent_checked
theorem rawFrame00Block6068_size_checked : (rawFrame00Block6068.size==256)=true := by decide +kernel
theorem rawFrame00Block6068_boundary_checked : decide (rawFrame00Block6067[rawFrame00Block6067.size-1]!.singletonWord < rawFrame00Block6068[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block6068_checked

theorem rawFrame00Block6069_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block6069=true := by decide +kernel
theorem rawFrame00Block6069_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block6069=true := adjacent_block_sound 0 (by decide) rawFrame00Block6069 rawFrame00Block6069_adjacent_checked
theorem rawFrame00Block6069_size_checked : (rawFrame00Block6069.size==256)=true := by decide +kernel
theorem rawFrame00Block6069_boundary_checked : decide (rawFrame00Block6068[rawFrame00Block6068.size-1]!.singletonWord < rawFrame00Block6069[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block6069_checked

theorem rawFrame00Block6070_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block6070=true := by decide +kernel
theorem rawFrame00Block6070_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block6070=true := adjacent_block_sound 0 (by decide) rawFrame00Block6070 rawFrame00Block6070_adjacent_checked
theorem rawFrame00Block6070_size_checked : (rawFrame00Block6070.size==256)=true := by decide +kernel
theorem rawFrame00Block6070_boundary_checked : decide (rawFrame00Block6069[rawFrame00Block6069.size-1]!.singletonWord < rawFrame00Block6070[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block6070_checked

theorem rawFrame00Block6071_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block6071=true := by decide +kernel
theorem rawFrame00Block6071_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block6071=true := adjacent_block_sound 0 (by decide) rawFrame00Block6071 rawFrame00Block6071_adjacent_checked
theorem rawFrame00Block6071_size_checked : (rawFrame00Block6071.size==256)=true := by decide +kernel
theorem rawFrame00Block6071_boundary_checked : decide (rawFrame00Block6070[rawFrame00Block6070.size-1]!.singletonWord < rawFrame00Block6071[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block6071_checked

theorem rawFrame00Block6072_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block6072=true := by decide +kernel
theorem rawFrame00Block6072_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block6072=true := adjacent_block_sound 0 (by decide) rawFrame00Block6072 rawFrame00Block6072_adjacent_checked
theorem rawFrame00Block6072_size_checked : (rawFrame00Block6072.size==256)=true := by decide +kernel
theorem rawFrame00Block6072_boundary_checked : decide (rawFrame00Block6071[rawFrame00Block6071.size-1]!.singletonWord < rawFrame00Block6072[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block6072_checked

theorem rawFrame00Block6073_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block6073=true := by decide +kernel
theorem rawFrame00Block6073_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block6073=true := adjacent_block_sound 0 (by decide) rawFrame00Block6073 rawFrame00Block6073_adjacent_checked
theorem rawFrame00Block6073_size_checked : (rawFrame00Block6073.size==256)=true := by decide +kernel
theorem rawFrame00Block6073_boundary_checked : decide (rawFrame00Block6072[rawFrame00Block6072.size-1]!.singletonWord < rawFrame00Block6073[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block6073_checked

theorem rawFrame00Block6074_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block6074=true := by decide +kernel
theorem rawFrame00Block6074_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block6074=true := adjacent_block_sound 0 (by decide) rawFrame00Block6074 rawFrame00Block6074_adjacent_checked
theorem rawFrame00Block6074_size_checked : (rawFrame00Block6074.size==256)=true := by decide +kernel
theorem rawFrame00Block6074_boundary_checked : decide (rawFrame00Block6073[rawFrame00Block6073.size-1]!.singletonWord < rawFrame00Block6074[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block6074_checked

theorem rawFrame00Block6075_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block6075=true := by decide +kernel
theorem rawFrame00Block6075_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block6075=true := adjacent_block_sound 0 (by decide) rawFrame00Block6075 rawFrame00Block6075_adjacent_checked
theorem rawFrame00Block6075_size_checked : (rawFrame00Block6075.size==256)=true := by decide +kernel
theorem rawFrame00Block6075_boundary_checked : decide (rawFrame00Block6074[rawFrame00Block6074.size-1]!.singletonWord < rawFrame00Block6075[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block6075_checked

theorem rawFrame00Block6076_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block6076=true := by decide +kernel
theorem rawFrame00Block6076_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block6076=true := adjacent_block_sound 0 (by decide) rawFrame00Block6076 rawFrame00Block6076_adjacent_checked
theorem rawFrame00Block6076_size_checked : (rawFrame00Block6076.size==256)=true := by decide +kernel
theorem rawFrame00Block6076_boundary_checked : decide (rawFrame00Block6075[rawFrame00Block6075.size-1]!.singletonWord < rawFrame00Block6076[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block6076_checked

theorem rawFrame00Block6077_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block6077=true := by decide +kernel
theorem rawFrame00Block6077_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block6077=true := adjacent_block_sound 0 (by decide) rawFrame00Block6077 rawFrame00Block6077_adjacent_checked
theorem rawFrame00Block6077_size_checked : (rawFrame00Block6077.size==256)=true := by decide +kernel
theorem rawFrame00Block6077_boundary_checked : decide (rawFrame00Block6076[rawFrame00Block6076.size-1]!.singletonWord < rawFrame00Block6077[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block6077_checked

theorem rawFrame00Block6078_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block6078=true := by decide +kernel
theorem rawFrame00Block6078_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block6078=true := adjacent_block_sound 0 (by decide) rawFrame00Block6078 rawFrame00Block6078_adjacent_checked
theorem rawFrame00Block6078_size_checked : (rawFrame00Block6078.size==256)=true := by decide +kernel
theorem rawFrame00Block6078_boundary_checked : decide (rawFrame00Block6077[rawFrame00Block6077.size-1]!.singletonWord < rawFrame00Block6078[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block6078_checked

theorem rawFrame00Block6079_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block6079=true := by decide +kernel
theorem rawFrame00Block6079_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block6079=true := adjacent_block_sound 0 (by decide) rawFrame00Block6079 rawFrame00Block6079_adjacent_checked
theorem rawFrame00Block6079_size_checked : (rawFrame00Block6079.size==256)=true := by decide +kernel
theorem rawFrame00Block6079_boundary_checked : decide (rawFrame00Block6078[rawFrame00Block6078.size-1]!.singletonWord < rawFrame00Block6079[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block6079_checked

end TanukiP62.RawSyndromeCover.CertificateData
