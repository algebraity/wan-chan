import P_6_2.output_graph_raw_syndrome_cover_verification.Frame00Part126
import P_6_2.output_graph_raw_syndrome_cover_verification.Frames
import P_6_2.output_graph_raw_syndrome_cover_verification.NormalizedTargets
import P_6_2.output_graph_raw_syndrome_cover_verification.Checks
import P_6_2.output_graph_raw_syndrome_cover_verification.AdjacentListEvaluation
import P_6_2.output_graph_raw_syndrome_cover_verification.Frame00Part125
namespace TanukiP62.RawSyndromeCover.CertificateData
open CoordinateSwapEvaluation
set_option maxHeartbeats 0
set_option maxRecDepth 100000

theorem rawFrame00Block4032_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block4032=true := by decide +kernel
theorem rawFrame00Block4032_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block4032=true := adjacent_block_sound 0 (by decide) rawFrame00Block4032 rawFrame00Block4032_adjacent_checked
theorem rawFrame00Block4032_size_checked : (rawFrame00Block4032.size==256)=true := by decide +kernel
theorem rawFrame00Block4032_boundary_checked : decide (rawFrame00Block4031[rawFrame00Block4031.size-1]!.singletonWord < rawFrame00Block4032[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block4032_checked

theorem rawFrame00Block4033_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block4033=true := by decide +kernel
theorem rawFrame00Block4033_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block4033=true := adjacent_block_sound 0 (by decide) rawFrame00Block4033 rawFrame00Block4033_adjacent_checked
theorem rawFrame00Block4033_size_checked : (rawFrame00Block4033.size==256)=true := by decide +kernel
theorem rawFrame00Block4033_boundary_checked : decide (rawFrame00Block4032[rawFrame00Block4032.size-1]!.singletonWord < rawFrame00Block4033[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block4033_checked

theorem rawFrame00Block4034_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block4034=true := by decide +kernel
theorem rawFrame00Block4034_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block4034=true := adjacent_block_sound 0 (by decide) rawFrame00Block4034 rawFrame00Block4034_adjacent_checked
theorem rawFrame00Block4034_size_checked : (rawFrame00Block4034.size==256)=true := by decide +kernel
theorem rawFrame00Block4034_boundary_checked : decide (rawFrame00Block4033[rawFrame00Block4033.size-1]!.singletonWord < rawFrame00Block4034[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block4034_checked

theorem rawFrame00Block4035_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block4035=true := by decide +kernel
theorem rawFrame00Block4035_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block4035=true := adjacent_block_sound 0 (by decide) rawFrame00Block4035 rawFrame00Block4035_adjacent_checked
theorem rawFrame00Block4035_size_checked : (rawFrame00Block4035.size==256)=true := by decide +kernel
theorem rawFrame00Block4035_boundary_checked : decide (rawFrame00Block4034[rawFrame00Block4034.size-1]!.singletonWord < rawFrame00Block4035[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block4035_checked

theorem rawFrame00Block4036_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block4036=true := by decide +kernel
theorem rawFrame00Block4036_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block4036=true := adjacent_block_sound 0 (by decide) rawFrame00Block4036 rawFrame00Block4036_adjacent_checked
theorem rawFrame00Block4036_size_checked : (rawFrame00Block4036.size==256)=true := by decide +kernel
theorem rawFrame00Block4036_boundary_checked : decide (rawFrame00Block4035[rawFrame00Block4035.size-1]!.singletonWord < rawFrame00Block4036[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block4036_checked

theorem rawFrame00Block4037_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block4037=true := by decide +kernel
theorem rawFrame00Block4037_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block4037=true := adjacent_block_sound 0 (by decide) rawFrame00Block4037 rawFrame00Block4037_adjacent_checked
theorem rawFrame00Block4037_size_checked : (rawFrame00Block4037.size==256)=true := by decide +kernel
theorem rawFrame00Block4037_boundary_checked : decide (rawFrame00Block4036[rawFrame00Block4036.size-1]!.singletonWord < rawFrame00Block4037[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block4037_checked

theorem rawFrame00Block4038_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block4038=true := by decide +kernel
theorem rawFrame00Block4038_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block4038=true := adjacent_block_sound 0 (by decide) rawFrame00Block4038 rawFrame00Block4038_adjacent_checked
theorem rawFrame00Block4038_size_checked : (rawFrame00Block4038.size==256)=true := by decide +kernel
theorem rawFrame00Block4038_boundary_checked : decide (rawFrame00Block4037[rawFrame00Block4037.size-1]!.singletonWord < rawFrame00Block4038[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block4038_checked

theorem rawFrame00Block4039_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block4039=true := by decide +kernel
theorem rawFrame00Block4039_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block4039=true := adjacent_block_sound 0 (by decide) rawFrame00Block4039 rawFrame00Block4039_adjacent_checked
theorem rawFrame00Block4039_size_checked : (rawFrame00Block4039.size==256)=true := by decide +kernel
theorem rawFrame00Block4039_boundary_checked : decide (rawFrame00Block4038[rawFrame00Block4038.size-1]!.singletonWord < rawFrame00Block4039[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block4039_checked

theorem rawFrame00Block4040_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block4040=true := by decide +kernel
theorem rawFrame00Block4040_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block4040=true := adjacent_block_sound 0 (by decide) rawFrame00Block4040 rawFrame00Block4040_adjacent_checked
theorem rawFrame00Block4040_size_checked : (rawFrame00Block4040.size==256)=true := by decide +kernel
theorem rawFrame00Block4040_boundary_checked : decide (rawFrame00Block4039[rawFrame00Block4039.size-1]!.singletonWord < rawFrame00Block4040[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block4040_checked

theorem rawFrame00Block4041_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block4041=true := by decide +kernel
theorem rawFrame00Block4041_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block4041=true := adjacent_block_sound 0 (by decide) rawFrame00Block4041 rawFrame00Block4041_adjacent_checked
theorem rawFrame00Block4041_size_checked : (rawFrame00Block4041.size==256)=true := by decide +kernel
theorem rawFrame00Block4041_boundary_checked : decide (rawFrame00Block4040[rawFrame00Block4040.size-1]!.singletonWord < rawFrame00Block4041[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block4041_checked

theorem rawFrame00Block4042_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block4042=true := by decide +kernel
theorem rawFrame00Block4042_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block4042=true := adjacent_block_sound 0 (by decide) rawFrame00Block4042 rawFrame00Block4042_adjacent_checked
theorem rawFrame00Block4042_size_checked : (rawFrame00Block4042.size==256)=true := by decide +kernel
theorem rawFrame00Block4042_boundary_checked : decide (rawFrame00Block4041[rawFrame00Block4041.size-1]!.singletonWord < rawFrame00Block4042[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block4042_checked

theorem rawFrame00Block4043_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block4043=true := by decide +kernel
theorem rawFrame00Block4043_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block4043=true := adjacent_block_sound 0 (by decide) rawFrame00Block4043 rawFrame00Block4043_adjacent_checked
theorem rawFrame00Block4043_size_checked : (rawFrame00Block4043.size==256)=true := by decide +kernel
theorem rawFrame00Block4043_boundary_checked : decide (rawFrame00Block4042[rawFrame00Block4042.size-1]!.singletonWord < rawFrame00Block4043[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block4043_checked

theorem rawFrame00Block4044_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block4044=true := by decide +kernel
theorem rawFrame00Block4044_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block4044=true := adjacent_block_sound 0 (by decide) rawFrame00Block4044 rawFrame00Block4044_adjacent_checked
theorem rawFrame00Block4044_size_checked : (rawFrame00Block4044.size==256)=true := by decide +kernel
theorem rawFrame00Block4044_boundary_checked : decide (rawFrame00Block4043[rawFrame00Block4043.size-1]!.singletonWord < rawFrame00Block4044[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block4044_checked

theorem rawFrame00Block4045_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block4045=true := by decide +kernel
theorem rawFrame00Block4045_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block4045=true := adjacent_block_sound 0 (by decide) rawFrame00Block4045 rawFrame00Block4045_adjacent_checked
theorem rawFrame00Block4045_size_checked : (rawFrame00Block4045.size==256)=true := by decide +kernel
theorem rawFrame00Block4045_boundary_checked : decide (rawFrame00Block4044[rawFrame00Block4044.size-1]!.singletonWord < rawFrame00Block4045[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block4045_checked

theorem rawFrame00Block4046_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block4046=true := by decide +kernel
theorem rawFrame00Block4046_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block4046=true := adjacent_block_sound 0 (by decide) rawFrame00Block4046 rawFrame00Block4046_adjacent_checked
theorem rawFrame00Block4046_size_checked : (rawFrame00Block4046.size==256)=true := by decide +kernel
theorem rawFrame00Block4046_boundary_checked : decide (rawFrame00Block4045[rawFrame00Block4045.size-1]!.singletonWord < rawFrame00Block4046[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block4046_checked

theorem rawFrame00Block4047_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block4047=true := by decide +kernel
theorem rawFrame00Block4047_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block4047=true := adjacent_block_sound 0 (by decide) rawFrame00Block4047 rawFrame00Block4047_adjacent_checked
theorem rawFrame00Block4047_size_checked : (rawFrame00Block4047.size==256)=true := by decide +kernel
theorem rawFrame00Block4047_boundary_checked : decide (rawFrame00Block4046[rawFrame00Block4046.size-1]!.singletonWord < rawFrame00Block4047[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block4047_checked

theorem rawFrame00Block4048_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block4048=true := by decide +kernel
theorem rawFrame00Block4048_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block4048=true := adjacent_block_sound 0 (by decide) rawFrame00Block4048 rawFrame00Block4048_adjacent_checked
theorem rawFrame00Block4048_size_checked : (rawFrame00Block4048.size==256)=true := by decide +kernel
theorem rawFrame00Block4048_boundary_checked : decide (rawFrame00Block4047[rawFrame00Block4047.size-1]!.singletonWord < rawFrame00Block4048[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block4048_checked

theorem rawFrame00Block4049_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block4049=true := by decide +kernel
theorem rawFrame00Block4049_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block4049=true := adjacent_block_sound 0 (by decide) rawFrame00Block4049 rawFrame00Block4049_adjacent_checked
theorem rawFrame00Block4049_size_checked : (rawFrame00Block4049.size==256)=true := by decide +kernel
theorem rawFrame00Block4049_boundary_checked : decide (rawFrame00Block4048[rawFrame00Block4048.size-1]!.singletonWord < rawFrame00Block4049[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block4049_checked

theorem rawFrame00Block4050_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block4050=true := by decide +kernel
theorem rawFrame00Block4050_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block4050=true := adjacent_block_sound 0 (by decide) rawFrame00Block4050 rawFrame00Block4050_adjacent_checked
theorem rawFrame00Block4050_size_checked : (rawFrame00Block4050.size==256)=true := by decide +kernel
theorem rawFrame00Block4050_boundary_checked : decide (rawFrame00Block4049[rawFrame00Block4049.size-1]!.singletonWord < rawFrame00Block4050[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block4050_checked

theorem rawFrame00Block4051_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block4051=true := by decide +kernel
theorem rawFrame00Block4051_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block4051=true := adjacent_block_sound 0 (by decide) rawFrame00Block4051 rawFrame00Block4051_adjacent_checked
theorem rawFrame00Block4051_size_checked : (rawFrame00Block4051.size==256)=true := by decide +kernel
theorem rawFrame00Block4051_boundary_checked : decide (rawFrame00Block4050[rawFrame00Block4050.size-1]!.singletonWord < rawFrame00Block4051[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block4051_checked

theorem rawFrame00Block4052_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block4052=true := by decide +kernel
theorem rawFrame00Block4052_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block4052=true := adjacent_block_sound 0 (by decide) rawFrame00Block4052 rawFrame00Block4052_adjacent_checked
theorem rawFrame00Block4052_size_checked : (rawFrame00Block4052.size==256)=true := by decide +kernel
theorem rawFrame00Block4052_boundary_checked : decide (rawFrame00Block4051[rawFrame00Block4051.size-1]!.singletonWord < rawFrame00Block4052[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block4052_checked

theorem rawFrame00Block4053_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block4053=true := by decide +kernel
theorem rawFrame00Block4053_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block4053=true := adjacent_block_sound 0 (by decide) rawFrame00Block4053 rawFrame00Block4053_adjacent_checked
theorem rawFrame00Block4053_size_checked : (rawFrame00Block4053.size==256)=true := by decide +kernel
theorem rawFrame00Block4053_boundary_checked : decide (rawFrame00Block4052[rawFrame00Block4052.size-1]!.singletonWord < rawFrame00Block4053[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block4053_checked

theorem rawFrame00Block4054_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block4054=true := by decide +kernel
theorem rawFrame00Block4054_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block4054=true := adjacent_block_sound 0 (by decide) rawFrame00Block4054 rawFrame00Block4054_adjacent_checked
theorem rawFrame00Block4054_size_checked : (rawFrame00Block4054.size==256)=true := by decide +kernel
theorem rawFrame00Block4054_boundary_checked : decide (rawFrame00Block4053[rawFrame00Block4053.size-1]!.singletonWord < rawFrame00Block4054[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block4054_checked

theorem rawFrame00Block4055_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block4055=true := by decide +kernel
theorem rawFrame00Block4055_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block4055=true := adjacent_block_sound 0 (by decide) rawFrame00Block4055 rawFrame00Block4055_adjacent_checked
theorem rawFrame00Block4055_size_checked : (rawFrame00Block4055.size==256)=true := by decide +kernel
theorem rawFrame00Block4055_boundary_checked : decide (rawFrame00Block4054[rawFrame00Block4054.size-1]!.singletonWord < rawFrame00Block4055[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block4055_checked

theorem rawFrame00Block4056_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block4056=true := by decide +kernel
theorem rawFrame00Block4056_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block4056=true := adjacent_block_sound 0 (by decide) rawFrame00Block4056 rawFrame00Block4056_adjacent_checked
theorem rawFrame00Block4056_size_checked : (rawFrame00Block4056.size==256)=true := by decide +kernel
theorem rawFrame00Block4056_boundary_checked : decide (rawFrame00Block4055[rawFrame00Block4055.size-1]!.singletonWord < rawFrame00Block4056[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block4056_checked

theorem rawFrame00Block4057_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block4057=true := by decide +kernel
theorem rawFrame00Block4057_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block4057=true := adjacent_block_sound 0 (by decide) rawFrame00Block4057 rawFrame00Block4057_adjacent_checked
theorem rawFrame00Block4057_size_checked : (rawFrame00Block4057.size==256)=true := by decide +kernel
theorem rawFrame00Block4057_boundary_checked : decide (rawFrame00Block4056[rawFrame00Block4056.size-1]!.singletonWord < rawFrame00Block4057[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block4057_checked

theorem rawFrame00Block4058_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block4058=true := by decide +kernel
theorem rawFrame00Block4058_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block4058=true := adjacent_block_sound 0 (by decide) rawFrame00Block4058 rawFrame00Block4058_adjacent_checked
theorem rawFrame00Block4058_size_checked : (rawFrame00Block4058.size==256)=true := by decide +kernel
theorem rawFrame00Block4058_boundary_checked : decide (rawFrame00Block4057[rawFrame00Block4057.size-1]!.singletonWord < rawFrame00Block4058[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block4058_checked

theorem rawFrame00Block4059_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block4059=true := by decide +kernel
theorem rawFrame00Block4059_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block4059=true := adjacent_block_sound 0 (by decide) rawFrame00Block4059 rawFrame00Block4059_adjacent_checked
theorem rawFrame00Block4059_size_checked : (rawFrame00Block4059.size==256)=true := by decide +kernel
theorem rawFrame00Block4059_boundary_checked : decide (rawFrame00Block4058[rawFrame00Block4058.size-1]!.singletonWord < rawFrame00Block4059[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block4059_checked

theorem rawFrame00Block4060_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block4060=true := by decide +kernel
theorem rawFrame00Block4060_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block4060=true := adjacent_block_sound 0 (by decide) rawFrame00Block4060 rawFrame00Block4060_adjacent_checked
theorem rawFrame00Block4060_size_checked : (rawFrame00Block4060.size==256)=true := by decide +kernel
theorem rawFrame00Block4060_boundary_checked : decide (rawFrame00Block4059[rawFrame00Block4059.size-1]!.singletonWord < rawFrame00Block4060[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block4060_checked

theorem rawFrame00Block4061_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block4061=true := by decide +kernel
theorem rawFrame00Block4061_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block4061=true := adjacent_block_sound 0 (by decide) rawFrame00Block4061 rawFrame00Block4061_adjacent_checked
theorem rawFrame00Block4061_size_checked : (rawFrame00Block4061.size==256)=true := by decide +kernel
theorem rawFrame00Block4061_boundary_checked : decide (rawFrame00Block4060[rawFrame00Block4060.size-1]!.singletonWord < rawFrame00Block4061[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block4061_checked

theorem rawFrame00Block4062_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block4062=true := by decide +kernel
theorem rawFrame00Block4062_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block4062=true := adjacent_block_sound 0 (by decide) rawFrame00Block4062 rawFrame00Block4062_adjacent_checked
theorem rawFrame00Block4062_size_checked : (rawFrame00Block4062.size==256)=true := by decide +kernel
theorem rawFrame00Block4062_boundary_checked : decide (rawFrame00Block4061[rawFrame00Block4061.size-1]!.singletonWord < rawFrame00Block4062[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block4062_checked

theorem rawFrame00Block4063_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block4063=true := by decide +kernel
theorem rawFrame00Block4063_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block4063=true := adjacent_block_sound 0 (by decide) rawFrame00Block4063 rawFrame00Block4063_adjacent_checked
theorem rawFrame00Block4063_size_checked : (rawFrame00Block4063.size==256)=true := by decide +kernel
theorem rawFrame00Block4063_boundary_checked : decide (rawFrame00Block4062[rawFrame00Block4062.size-1]!.singletonWord < rawFrame00Block4063[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block4063_checked

end TanukiP62.RawSyndromeCover.CertificateData
