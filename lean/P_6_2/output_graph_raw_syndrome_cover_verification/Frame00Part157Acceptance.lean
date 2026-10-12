import P_6_2.output_graph_raw_syndrome_cover_verification.Frame00Part157
import P_6_2.output_graph_raw_syndrome_cover_verification.Frames
import P_6_2.output_graph_raw_syndrome_cover_verification.NormalizedTargets
import P_6_2.output_graph_raw_syndrome_cover_verification.Checks
import P_6_2.output_graph_raw_syndrome_cover_verification.AdjacentListEvaluation
import P_6_2.output_graph_raw_syndrome_cover_verification.Frame00Part156
namespace TanukiP62.RawSyndromeCover.CertificateData
open CoordinateSwapEvaluation
set_option maxHeartbeats 0
set_option maxRecDepth 100000

theorem rawFrame00Block5024_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block5024=true := by decide +kernel
theorem rawFrame00Block5024_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block5024=true := adjacent_block_sound 0 (by decide) rawFrame00Block5024 rawFrame00Block5024_adjacent_checked
theorem rawFrame00Block5024_size_checked : (rawFrame00Block5024.size==256)=true := by decide +kernel
theorem rawFrame00Block5024_boundary_checked : decide (rawFrame00Block5023[rawFrame00Block5023.size-1]!.singletonWord < rawFrame00Block5024[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block5024_checked

theorem rawFrame00Block5025_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block5025=true := by decide +kernel
theorem rawFrame00Block5025_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block5025=true := adjacent_block_sound 0 (by decide) rawFrame00Block5025 rawFrame00Block5025_adjacent_checked
theorem rawFrame00Block5025_size_checked : (rawFrame00Block5025.size==256)=true := by decide +kernel
theorem rawFrame00Block5025_boundary_checked : decide (rawFrame00Block5024[rawFrame00Block5024.size-1]!.singletonWord < rawFrame00Block5025[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block5025_checked

theorem rawFrame00Block5026_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block5026=true := by decide +kernel
theorem rawFrame00Block5026_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block5026=true := adjacent_block_sound 0 (by decide) rawFrame00Block5026 rawFrame00Block5026_adjacent_checked
theorem rawFrame00Block5026_size_checked : (rawFrame00Block5026.size==256)=true := by decide +kernel
theorem rawFrame00Block5026_boundary_checked : decide (rawFrame00Block5025[rawFrame00Block5025.size-1]!.singletonWord < rawFrame00Block5026[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block5026_checked

theorem rawFrame00Block5027_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block5027=true := by decide +kernel
theorem rawFrame00Block5027_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block5027=true := adjacent_block_sound 0 (by decide) rawFrame00Block5027 rawFrame00Block5027_adjacent_checked
theorem rawFrame00Block5027_size_checked : (rawFrame00Block5027.size==256)=true := by decide +kernel
theorem rawFrame00Block5027_boundary_checked : decide (rawFrame00Block5026[rawFrame00Block5026.size-1]!.singletonWord < rawFrame00Block5027[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block5027_checked

theorem rawFrame00Block5028_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block5028=true := by decide +kernel
theorem rawFrame00Block5028_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block5028=true := adjacent_block_sound 0 (by decide) rawFrame00Block5028 rawFrame00Block5028_adjacent_checked
theorem rawFrame00Block5028_size_checked : (rawFrame00Block5028.size==256)=true := by decide +kernel
theorem rawFrame00Block5028_boundary_checked : decide (rawFrame00Block5027[rawFrame00Block5027.size-1]!.singletonWord < rawFrame00Block5028[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block5028_checked

theorem rawFrame00Block5029_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block5029=true := by decide +kernel
theorem rawFrame00Block5029_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block5029=true := adjacent_block_sound 0 (by decide) rawFrame00Block5029 rawFrame00Block5029_adjacent_checked
theorem rawFrame00Block5029_size_checked : (rawFrame00Block5029.size==256)=true := by decide +kernel
theorem rawFrame00Block5029_boundary_checked : decide (rawFrame00Block5028[rawFrame00Block5028.size-1]!.singletonWord < rawFrame00Block5029[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block5029_checked

theorem rawFrame00Block5030_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block5030=true := by decide +kernel
theorem rawFrame00Block5030_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block5030=true := adjacent_block_sound 0 (by decide) rawFrame00Block5030 rawFrame00Block5030_adjacent_checked
theorem rawFrame00Block5030_size_checked : (rawFrame00Block5030.size==256)=true := by decide +kernel
theorem rawFrame00Block5030_boundary_checked : decide (rawFrame00Block5029[rawFrame00Block5029.size-1]!.singletonWord < rawFrame00Block5030[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block5030_checked

theorem rawFrame00Block5031_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block5031=true := by decide +kernel
theorem rawFrame00Block5031_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block5031=true := adjacent_block_sound 0 (by decide) rawFrame00Block5031 rawFrame00Block5031_adjacent_checked
theorem rawFrame00Block5031_size_checked : (rawFrame00Block5031.size==256)=true := by decide +kernel
theorem rawFrame00Block5031_boundary_checked : decide (rawFrame00Block5030[rawFrame00Block5030.size-1]!.singletonWord < rawFrame00Block5031[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block5031_checked

theorem rawFrame00Block5032_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block5032=true := by decide +kernel
theorem rawFrame00Block5032_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block5032=true := adjacent_block_sound 0 (by decide) rawFrame00Block5032 rawFrame00Block5032_adjacent_checked
theorem rawFrame00Block5032_size_checked : (rawFrame00Block5032.size==256)=true := by decide +kernel
theorem rawFrame00Block5032_boundary_checked : decide (rawFrame00Block5031[rawFrame00Block5031.size-1]!.singletonWord < rawFrame00Block5032[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block5032_checked

theorem rawFrame00Block5033_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block5033=true := by decide +kernel
theorem rawFrame00Block5033_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block5033=true := adjacent_block_sound 0 (by decide) rawFrame00Block5033 rawFrame00Block5033_adjacent_checked
theorem rawFrame00Block5033_size_checked : (rawFrame00Block5033.size==256)=true := by decide +kernel
theorem rawFrame00Block5033_boundary_checked : decide (rawFrame00Block5032[rawFrame00Block5032.size-1]!.singletonWord < rawFrame00Block5033[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block5033_checked

theorem rawFrame00Block5034_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block5034=true := by decide +kernel
theorem rawFrame00Block5034_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block5034=true := adjacent_block_sound 0 (by decide) rawFrame00Block5034 rawFrame00Block5034_adjacent_checked
theorem rawFrame00Block5034_size_checked : (rawFrame00Block5034.size==256)=true := by decide +kernel
theorem rawFrame00Block5034_boundary_checked : decide (rawFrame00Block5033[rawFrame00Block5033.size-1]!.singletonWord < rawFrame00Block5034[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block5034_checked

theorem rawFrame00Block5035_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block5035=true := by decide +kernel
theorem rawFrame00Block5035_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block5035=true := adjacent_block_sound 0 (by decide) rawFrame00Block5035 rawFrame00Block5035_adjacent_checked
theorem rawFrame00Block5035_size_checked : (rawFrame00Block5035.size==256)=true := by decide +kernel
theorem rawFrame00Block5035_boundary_checked : decide (rawFrame00Block5034[rawFrame00Block5034.size-1]!.singletonWord < rawFrame00Block5035[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block5035_checked

theorem rawFrame00Block5036_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block5036=true := by decide +kernel
theorem rawFrame00Block5036_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block5036=true := adjacent_block_sound 0 (by decide) rawFrame00Block5036 rawFrame00Block5036_adjacent_checked
theorem rawFrame00Block5036_size_checked : (rawFrame00Block5036.size==256)=true := by decide +kernel
theorem rawFrame00Block5036_boundary_checked : decide (rawFrame00Block5035[rawFrame00Block5035.size-1]!.singletonWord < rawFrame00Block5036[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block5036_checked

theorem rawFrame00Block5037_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block5037=true := by decide +kernel
theorem rawFrame00Block5037_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block5037=true := adjacent_block_sound 0 (by decide) rawFrame00Block5037 rawFrame00Block5037_adjacent_checked
theorem rawFrame00Block5037_size_checked : (rawFrame00Block5037.size==256)=true := by decide +kernel
theorem rawFrame00Block5037_boundary_checked : decide (rawFrame00Block5036[rawFrame00Block5036.size-1]!.singletonWord < rawFrame00Block5037[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block5037_checked

theorem rawFrame00Block5038_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block5038=true := by decide +kernel
theorem rawFrame00Block5038_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block5038=true := adjacent_block_sound 0 (by decide) rawFrame00Block5038 rawFrame00Block5038_adjacent_checked
theorem rawFrame00Block5038_size_checked : (rawFrame00Block5038.size==256)=true := by decide +kernel
theorem rawFrame00Block5038_boundary_checked : decide (rawFrame00Block5037[rawFrame00Block5037.size-1]!.singletonWord < rawFrame00Block5038[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block5038_checked

theorem rawFrame00Block5039_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block5039=true := by decide +kernel
theorem rawFrame00Block5039_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block5039=true := adjacent_block_sound 0 (by decide) rawFrame00Block5039 rawFrame00Block5039_adjacent_checked
theorem rawFrame00Block5039_size_checked : (rawFrame00Block5039.size==256)=true := by decide +kernel
theorem rawFrame00Block5039_boundary_checked : decide (rawFrame00Block5038[rawFrame00Block5038.size-1]!.singletonWord < rawFrame00Block5039[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block5039_checked

theorem rawFrame00Block5040_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block5040=true := by decide +kernel
theorem rawFrame00Block5040_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block5040=true := adjacent_block_sound 0 (by decide) rawFrame00Block5040 rawFrame00Block5040_adjacent_checked
theorem rawFrame00Block5040_size_checked : (rawFrame00Block5040.size==256)=true := by decide +kernel
theorem rawFrame00Block5040_boundary_checked : decide (rawFrame00Block5039[rawFrame00Block5039.size-1]!.singletonWord < rawFrame00Block5040[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block5040_checked

theorem rawFrame00Block5041_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block5041=true := by decide +kernel
theorem rawFrame00Block5041_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block5041=true := adjacent_block_sound 0 (by decide) rawFrame00Block5041 rawFrame00Block5041_adjacent_checked
theorem rawFrame00Block5041_size_checked : (rawFrame00Block5041.size==256)=true := by decide +kernel
theorem rawFrame00Block5041_boundary_checked : decide (rawFrame00Block5040[rawFrame00Block5040.size-1]!.singletonWord < rawFrame00Block5041[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block5041_checked

theorem rawFrame00Block5042_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block5042=true := by decide +kernel
theorem rawFrame00Block5042_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block5042=true := adjacent_block_sound 0 (by decide) rawFrame00Block5042 rawFrame00Block5042_adjacent_checked
theorem rawFrame00Block5042_size_checked : (rawFrame00Block5042.size==256)=true := by decide +kernel
theorem rawFrame00Block5042_boundary_checked : decide (rawFrame00Block5041[rawFrame00Block5041.size-1]!.singletonWord < rawFrame00Block5042[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block5042_checked

theorem rawFrame00Block5043_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block5043=true := by decide +kernel
theorem rawFrame00Block5043_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block5043=true := adjacent_block_sound 0 (by decide) rawFrame00Block5043 rawFrame00Block5043_adjacent_checked
theorem rawFrame00Block5043_size_checked : (rawFrame00Block5043.size==256)=true := by decide +kernel
theorem rawFrame00Block5043_boundary_checked : decide (rawFrame00Block5042[rawFrame00Block5042.size-1]!.singletonWord < rawFrame00Block5043[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block5043_checked

theorem rawFrame00Block5044_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block5044=true := by decide +kernel
theorem rawFrame00Block5044_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block5044=true := adjacent_block_sound 0 (by decide) rawFrame00Block5044 rawFrame00Block5044_adjacent_checked
theorem rawFrame00Block5044_size_checked : (rawFrame00Block5044.size==256)=true := by decide +kernel
theorem rawFrame00Block5044_boundary_checked : decide (rawFrame00Block5043[rawFrame00Block5043.size-1]!.singletonWord < rawFrame00Block5044[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block5044_checked

theorem rawFrame00Block5045_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block5045=true := by decide +kernel
theorem rawFrame00Block5045_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block5045=true := adjacent_block_sound 0 (by decide) rawFrame00Block5045 rawFrame00Block5045_adjacent_checked
theorem rawFrame00Block5045_size_checked : (rawFrame00Block5045.size==256)=true := by decide +kernel
theorem rawFrame00Block5045_boundary_checked : decide (rawFrame00Block5044[rawFrame00Block5044.size-1]!.singletonWord < rawFrame00Block5045[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block5045_checked

theorem rawFrame00Block5046_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block5046=true := by decide +kernel
theorem rawFrame00Block5046_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block5046=true := adjacent_block_sound 0 (by decide) rawFrame00Block5046 rawFrame00Block5046_adjacent_checked
theorem rawFrame00Block5046_size_checked : (rawFrame00Block5046.size==256)=true := by decide +kernel
theorem rawFrame00Block5046_boundary_checked : decide (rawFrame00Block5045[rawFrame00Block5045.size-1]!.singletonWord < rawFrame00Block5046[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block5046_checked

theorem rawFrame00Block5047_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block5047=true := by decide +kernel
theorem rawFrame00Block5047_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block5047=true := adjacent_block_sound 0 (by decide) rawFrame00Block5047 rawFrame00Block5047_adjacent_checked
theorem rawFrame00Block5047_size_checked : (rawFrame00Block5047.size==256)=true := by decide +kernel
theorem rawFrame00Block5047_boundary_checked : decide (rawFrame00Block5046[rawFrame00Block5046.size-1]!.singletonWord < rawFrame00Block5047[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block5047_checked

theorem rawFrame00Block5048_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block5048=true := by decide +kernel
theorem rawFrame00Block5048_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block5048=true := adjacent_block_sound 0 (by decide) rawFrame00Block5048 rawFrame00Block5048_adjacent_checked
theorem rawFrame00Block5048_size_checked : (rawFrame00Block5048.size==256)=true := by decide +kernel
theorem rawFrame00Block5048_boundary_checked : decide (rawFrame00Block5047[rawFrame00Block5047.size-1]!.singletonWord < rawFrame00Block5048[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block5048_checked

theorem rawFrame00Block5049_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block5049=true := by decide +kernel
theorem rawFrame00Block5049_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block5049=true := adjacent_block_sound 0 (by decide) rawFrame00Block5049 rawFrame00Block5049_adjacent_checked
theorem rawFrame00Block5049_size_checked : (rawFrame00Block5049.size==256)=true := by decide +kernel
theorem rawFrame00Block5049_boundary_checked : decide (rawFrame00Block5048[rawFrame00Block5048.size-1]!.singletonWord < rawFrame00Block5049[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block5049_checked

theorem rawFrame00Block5050_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block5050=true := by decide +kernel
theorem rawFrame00Block5050_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block5050=true := adjacent_block_sound 0 (by decide) rawFrame00Block5050 rawFrame00Block5050_adjacent_checked
theorem rawFrame00Block5050_size_checked : (rawFrame00Block5050.size==256)=true := by decide +kernel
theorem rawFrame00Block5050_boundary_checked : decide (rawFrame00Block5049[rawFrame00Block5049.size-1]!.singletonWord < rawFrame00Block5050[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block5050_checked

theorem rawFrame00Block5051_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block5051=true := by decide +kernel
theorem rawFrame00Block5051_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block5051=true := adjacent_block_sound 0 (by decide) rawFrame00Block5051 rawFrame00Block5051_adjacent_checked
theorem rawFrame00Block5051_size_checked : (rawFrame00Block5051.size==256)=true := by decide +kernel
theorem rawFrame00Block5051_boundary_checked : decide (rawFrame00Block5050[rawFrame00Block5050.size-1]!.singletonWord < rawFrame00Block5051[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block5051_checked

theorem rawFrame00Block5052_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block5052=true := by decide +kernel
theorem rawFrame00Block5052_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block5052=true := adjacent_block_sound 0 (by decide) rawFrame00Block5052 rawFrame00Block5052_adjacent_checked
theorem rawFrame00Block5052_size_checked : (rawFrame00Block5052.size==256)=true := by decide +kernel
theorem rawFrame00Block5052_boundary_checked : decide (rawFrame00Block5051[rawFrame00Block5051.size-1]!.singletonWord < rawFrame00Block5052[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block5052_checked

theorem rawFrame00Block5053_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block5053=true := by decide +kernel
theorem rawFrame00Block5053_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block5053=true := adjacent_block_sound 0 (by decide) rawFrame00Block5053 rawFrame00Block5053_adjacent_checked
theorem rawFrame00Block5053_size_checked : (rawFrame00Block5053.size==256)=true := by decide +kernel
theorem rawFrame00Block5053_boundary_checked : decide (rawFrame00Block5052[rawFrame00Block5052.size-1]!.singletonWord < rawFrame00Block5053[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block5053_checked

theorem rawFrame00Block5054_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block5054=true := by decide +kernel
theorem rawFrame00Block5054_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block5054=true := adjacent_block_sound 0 (by decide) rawFrame00Block5054 rawFrame00Block5054_adjacent_checked
theorem rawFrame00Block5054_size_checked : (rawFrame00Block5054.size==256)=true := by decide +kernel
theorem rawFrame00Block5054_boundary_checked : decide (rawFrame00Block5053[rawFrame00Block5053.size-1]!.singletonWord < rawFrame00Block5054[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block5054_checked

theorem rawFrame00Block5055_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block5055=true := by decide +kernel
theorem rawFrame00Block5055_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block5055=true := adjacent_block_sound 0 (by decide) rawFrame00Block5055 rawFrame00Block5055_adjacent_checked
theorem rawFrame00Block5055_size_checked : (rawFrame00Block5055.size==256)=true := by decide +kernel
theorem rawFrame00Block5055_boundary_checked : decide (rawFrame00Block5054[rawFrame00Block5054.size-1]!.singletonWord < rawFrame00Block5055[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block5055_checked

end TanukiP62.RawSyndromeCover.CertificateData
