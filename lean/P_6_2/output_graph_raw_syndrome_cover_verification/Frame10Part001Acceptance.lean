import P_6_2.output_graph_raw_syndrome_cover_verification.Frame10Part001
import P_6_2.output_graph_raw_syndrome_cover_verification.Frames
import P_6_2.output_graph_raw_syndrome_cover_verification.NormalizedTargets
import P_6_2.output_graph_raw_syndrome_cover_verification.Checks
import P_6_2.output_graph_raw_syndrome_cover_verification.AdjacentListEvaluation
import P_6_2.output_graph_raw_syndrome_cover_verification.Frame10Part000
namespace TanukiP62.RawSyndromeCover.CertificateData
open CoordinateSwapEvaluation
set_option maxHeartbeats 0
set_option maxRecDepth 100000

theorem rawFrame10Block0032_adjacent_checked : adjacentBlockCheck (getRawFrame 10) targetLengths[10]! (getNormalizedTarget 10) (familyProgram 10) rawFrame10Block0032=true := by decide +kernel
theorem rawFrame10Block0032_checked : blockCheck (getRawFrame 10) targetLengths[10]! (getNormalizedTarget 10) rawFrame10Block0032=true := adjacent_block_sound 10 (by decide) rawFrame10Block0032 rawFrame10Block0032_adjacent_checked
theorem rawFrame10Block0032_size_checked : (rawFrame10Block0032.size==256)=true := by decide +kernel
theorem rawFrame10Block0032_boundary_checked : decide (rawFrame10Block0031[rawFrame10Block0031.size-1]!.singletonWord < rawFrame10Block0032[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame10Block0032_checked

theorem rawFrame10Block0033_adjacent_checked : adjacentBlockCheck (getRawFrame 10) targetLengths[10]! (getNormalizedTarget 10) (familyProgram 10) rawFrame10Block0033=true := by decide +kernel
theorem rawFrame10Block0033_checked : blockCheck (getRawFrame 10) targetLengths[10]! (getNormalizedTarget 10) rawFrame10Block0033=true := adjacent_block_sound 10 (by decide) rawFrame10Block0033 rawFrame10Block0033_adjacent_checked
theorem rawFrame10Block0033_size_checked : (rawFrame10Block0033.size==256)=true := by decide +kernel
theorem rawFrame10Block0033_boundary_checked : decide (rawFrame10Block0032[rawFrame10Block0032.size-1]!.singletonWord < rawFrame10Block0033[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame10Block0033_checked

theorem rawFrame10Block0034_adjacent_checked : adjacentBlockCheck (getRawFrame 10) targetLengths[10]! (getNormalizedTarget 10) (familyProgram 10) rawFrame10Block0034=true := by decide +kernel
theorem rawFrame10Block0034_checked : blockCheck (getRawFrame 10) targetLengths[10]! (getNormalizedTarget 10) rawFrame10Block0034=true := adjacent_block_sound 10 (by decide) rawFrame10Block0034 rawFrame10Block0034_adjacent_checked
theorem rawFrame10Block0034_size_checked : (rawFrame10Block0034.size==256)=true := by decide +kernel
theorem rawFrame10Block0034_boundary_checked : decide (rawFrame10Block0033[rawFrame10Block0033.size-1]!.singletonWord < rawFrame10Block0034[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame10Block0034_checked

theorem rawFrame10Block0035_adjacent_checked : adjacentBlockCheck (getRawFrame 10) targetLengths[10]! (getNormalizedTarget 10) (familyProgram 10) rawFrame10Block0035=true := by decide +kernel
theorem rawFrame10Block0035_checked : blockCheck (getRawFrame 10) targetLengths[10]! (getNormalizedTarget 10) rawFrame10Block0035=true := adjacent_block_sound 10 (by decide) rawFrame10Block0035 rawFrame10Block0035_adjacent_checked
theorem rawFrame10Block0035_size_checked : (rawFrame10Block0035.size==256)=true := by decide +kernel
theorem rawFrame10Block0035_boundary_checked : decide (rawFrame10Block0034[rawFrame10Block0034.size-1]!.singletonWord < rawFrame10Block0035[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame10Block0035_checked

theorem rawFrame10Block0036_adjacent_checked : adjacentBlockCheck (getRawFrame 10) targetLengths[10]! (getNormalizedTarget 10) (familyProgram 10) rawFrame10Block0036=true := by decide +kernel
theorem rawFrame10Block0036_checked : blockCheck (getRawFrame 10) targetLengths[10]! (getNormalizedTarget 10) rawFrame10Block0036=true := adjacent_block_sound 10 (by decide) rawFrame10Block0036 rawFrame10Block0036_adjacent_checked
theorem rawFrame10Block0036_size_checked : (rawFrame10Block0036.size==256)=true := by decide +kernel
theorem rawFrame10Block0036_boundary_checked : decide (rawFrame10Block0035[rawFrame10Block0035.size-1]!.singletonWord < rawFrame10Block0036[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame10Block0036_checked

theorem rawFrame10Block0037_adjacent_checked : adjacentBlockCheck (getRawFrame 10) targetLengths[10]! (getNormalizedTarget 10) (familyProgram 10) rawFrame10Block0037=true := by decide +kernel
theorem rawFrame10Block0037_checked : blockCheck (getRawFrame 10) targetLengths[10]! (getNormalizedTarget 10) rawFrame10Block0037=true := adjacent_block_sound 10 (by decide) rawFrame10Block0037 rawFrame10Block0037_adjacent_checked
theorem rawFrame10Block0037_size_checked : (rawFrame10Block0037.size==256)=true := by decide +kernel
theorem rawFrame10Block0037_boundary_checked : decide (rawFrame10Block0036[rawFrame10Block0036.size-1]!.singletonWord < rawFrame10Block0037[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame10Block0037_checked

theorem rawFrame10Block0038_adjacent_checked : adjacentBlockCheck (getRawFrame 10) targetLengths[10]! (getNormalizedTarget 10) (familyProgram 10) rawFrame10Block0038=true := by decide +kernel
theorem rawFrame10Block0038_checked : blockCheck (getRawFrame 10) targetLengths[10]! (getNormalizedTarget 10) rawFrame10Block0038=true := adjacent_block_sound 10 (by decide) rawFrame10Block0038 rawFrame10Block0038_adjacent_checked
theorem rawFrame10Block0038_size_checked : (rawFrame10Block0038.size==256)=true := by decide +kernel
theorem rawFrame10Block0038_boundary_checked : decide (rawFrame10Block0037[rawFrame10Block0037.size-1]!.singletonWord < rawFrame10Block0038[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame10Block0038_checked

theorem rawFrame10Block0039_adjacent_checked : adjacentBlockCheck (getRawFrame 10) targetLengths[10]! (getNormalizedTarget 10) (familyProgram 10) rawFrame10Block0039=true := by decide +kernel
theorem rawFrame10Block0039_checked : blockCheck (getRawFrame 10) targetLengths[10]! (getNormalizedTarget 10) rawFrame10Block0039=true := adjacent_block_sound 10 (by decide) rawFrame10Block0039 rawFrame10Block0039_adjacent_checked
theorem rawFrame10Block0039_size_checked : (rawFrame10Block0039.size==256)=true := by decide +kernel
theorem rawFrame10Block0039_boundary_checked : decide (rawFrame10Block0038[rawFrame10Block0038.size-1]!.singletonWord < rawFrame10Block0039[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame10Block0039_checked

theorem rawFrame10Block0040_adjacent_checked : adjacentBlockCheck (getRawFrame 10) targetLengths[10]! (getNormalizedTarget 10) (familyProgram 10) rawFrame10Block0040=true := by decide +kernel
theorem rawFrame10Block0040_checked : blockCheck (getRawFrame 10) targetLengths[10]! (getNormalizedTarget 10) rawFrame10Block0040=true := adjacent_block_sound 10 (by decide) rawFrame10Block0040 rawFrame10Block0040_adjacent_checked
theorem rawFrame10Block0040_size_checked : (rawFrame10Block0040.size==256)=true := by decide +kernel
theorem rawFrame10Block0040_boundary_checked : decide (rawFrame10Block0039[rawFrame10Block0039.size-1]!.singletonWord < rawFrame10Block0040[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame10Block0040_checked

theorem rawFrame10Block0041_adjacent_checked : adjacentBlockCheck (getRawFrame 10) targetLengths[10]! (getNormalizedTarget 10) (familyProgram 10) rawFrame10Block0041=true := by decide +kernel
theorem rawFrame10Block0041_checked : blockCheck (getRawFrame 10) targetLengths[10]! (getNormalizedTarget 10) rawFrame10Block0041=true := adjacent_block_sound 10 (by decide) rawFrame10Block0041 rawFrame10Block0041_adjacent_checked
theorem rawFrame10Block0041_size_checked : (rawFrame10Block0041.size==256)=true := by decide +kernel
theorem rawFrame10Block0041_boundary_checked : decide (rawFrame10Block0040[rawFrame10Block0040.size-1]!.singletonWord < rawFrame10Block0041[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame10Block0041_checked

theorem rawFrame10Block0042_adjacent_checked : adjacentBlockCheck (getRawFrame 10) targetLengths[10]! (getNormalizedTarget 10) (familyProgram 10) rawFrame10Block0042=true := by decide +kernel
theorem rawFrame10Block0042_checked : blockCheck (getRawFrame 10) targetLengths[10]! (getNormalizedTarget 10) rawFrame10Block0042=true := adjacent_block_sound 10 (by decide) rawFrame10Block0042 rawFrame10Block0042_adjacent_checked
theorem rawFrame10Block0042_size_checked : (rawFrame10Block0042.size==256)=true := by decide +kernel
theorem rawFrame10Block0042_boundary_checked : decide (rawFrame10Block0041[rawFrame10Block0041.size-1]!.singletonWord < rawFrame10Block0042[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame10Block0042_checked

theorem rawFrame10Block0043_adjacent_checked : adjacentBlockCheck (getRawFrame 10) targetLengths[10]! (getNormalizedTarget 10) (familyProgram 10) rawFrame10Block0043=true := by decide +kernel
theorem rawFrame10Block0043_checked : blockCheck (getRawFrame 10) targetLengths[10]! (getNormalizedTarget 10) rawFrame10Block0043=true := adjacent_block_sound 10 (by decide) rawFrame10Block0043 rawFrame10Block0043_adjacent_checked
theorem rawFrame10Block0043_size_checked : (rawFrame10Block0043.size==256)=true := by decide +kernel
theorem rawFrame10Block0043_boundary_checked : decide (rawFrame10Block0042[rawFrame10Block0042.size-1]!.singletonWord < rawFrame10Block0043[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame10Block0043_checked

theorem rawFrame10Block0044_adjacent_checked : adjacentBlockCheck (getRawFrame 10) targetLengths[10]! (getNormalizedTarget 10) (familyProgram 10) rawFrame10Block0044=true := by decide +kernel
theorem rawFrame10Block0044_checked : blockCheck (getRawFrame 10) targetLengths[10]! (getNormalizedTarget 10) rawFrame10Block0044=true := adjacent_block_sound 10 (by decide) rawFrame10Block0044 rawFrame10Block0044_adjacent_checked
theorem rawFrame10Block0044_size_checked : (rawFrame10Block0044.size==256)=true := by decide +kernel
theorem rawFrame10Block0044_boundary_checked : decide (rawFrame10Block0043[rawFrame10Block0043.size-1]!.singletonWord < rawFrame10Block0044[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame10Block0044_checked

theorem rawFrame10Block0045_adjacent_checked : adjacentBlockCheck (getRawFrame 10) targetLengths[10]! (getNormalizedTarget 10) (familyProgram 10) rawFrame10Block0045=true := by decide +kernel
theorem rawFrame10Block0045_checked : blockCheck (getRawFrame 10) targetLengths[10]! (getNormalizedTarget 10) rawFrame10Block0045=true := adjacent_block_sound 10 (by decide) rawFrame10Block0045 rawFrame10Block0045_adjacent_checked
theorem rawFrame10Block0045_size_checked : (rawFrame10Block0045.size==256)=true := by decide +kernel
theorem rawFrame10Block0045_boundary_checked : decide (rawFrame10Block0044[rawFrame10Block0044.size-1]!.singletonWord < rawFrame10Block0045[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame10Block0045_checked

theorem rawFrame10Block0046_adjacent_checked : adjacentBlockCheck (getRawFrame 10) targetLengths[10]! (getNormalizedTarget 10) (familyProgram 10) rawFrame10Block0046=true := by decide +kernel
theorem rawFrame10Block0046_checked : blockCheck (getRawFrame 10) targetLengths[10]! (getNormalizedTarget 10) rawFrame10Block0046=true := adjacent_block_sound 10 (by decide) rawFrame10Block0046 rawFrame10Block0046_adjacent_checked
theorem rawFrame10Block0046_size_checked : (rawFrame10Block0046.size==256)=true := by decide +kernel
theorem rawFrame10Block0046_boundary_checked : decide (rawFrame10Block0045[rawFrame10Block0045.size-1]!.singletonWord < rawFrame10Block0046[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame10Block0046_checked

theorem rawFrame10Block0047_adjacent_checked : adjacentBlockCheck (getRawFrame 10) targetLengths[10]! (getNormalizedTarget 10) (familyProgram 10) rawFrame10Block0047=true := by decide +kernel
theorem rawFrame10Block0047_checked : blockCheck (getRawFrame 10) targetLengths[10]! (getNormalizedTarget 10) rawFrame10Block0047=true := adjacent_block_sound 10 (by decide) rawFrame10Block0047 rawFrame10Block0047_adjacent_checked
theorem rawFrame10Block0047_size_checked : (rawFrame10Block0047.size==256)=true := by decide +kernel
theorem rawFrame10Block0047_boundary_checked : decide (rawFrame10Block0046[rawFrame10Block0046.size-1]!.singletonWord < rawFrame10Block0047[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame10Block0047_checked

theorem rawFrame10Block0048_adjacent_checked : adjacentBlockCheck (getRawFrame 10) targetLengths[10]! (getNormalizedTarget 10) (familyProgram 10) rawFrame10Block0048=true := by decide +kernel
theorem rawFrame10Block0048_checked : blockCheck (getRawFrame 10) targetLengths[10]! (getNormalizedTarget 10) rawFrame10Block0048=true := adjacent_block_sound 10 (by decide) rawFrame10Block0048 rawFrame10Block0048_adjacent_checked
theorem rawFrame10Block0048_size_checked : (rawFrame10Block0048.size==256)=true := by decide +kernel
theorem rawFrame10Block0048_boundary_checked : decide (rawFrame10Block0047[rawFrame10Block0047.size-1]!.singletonWord < rawFrame10Block0048[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame10Block0048_checked

theorem rawFrame10Block0049_adjacent_checked : adjacentBlockCheck (getRawFrame 10) targetLengths[10]! (getNormalizedTarget 10) (familyProgram 10) rawFrame10Block0049=true := by decide +kernel
theorem rawFrame10Block0049_checked : blockCheck (getRawFrame 10) targetLengths[10]! (getNormalizedTarget 10) rawFrame10Block0049=true := adjacent_block_sound 10 (by decide) rawFrame10Block0049 rawFrame10Block0049_adjacent_checked
theorem rawFrame10Block0049_size_checked : (rawFrame10Block0049.size==256)=true := by decide +kernel
theorem rawFrame10Block0049_boundary_checked : decide (rawFrame10Block0048[rawFrame10Block0048.size-1]!.singletonWord < rawFrame10Block0049[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame10Block0049_checked

theorem rawFrame10Block0050_adjacent_checked : adjacentBlockCheck (getRawFrame 10) targetLengths[10]! (getNormalizedTarget 10) (familyProgram 10) rawFrame10Block0050=true := by decide +kernel
theorem rawFrame10Block0050_checked : blockCheck (getRawFrame 10) targetLengths[10]! (getNormalizedTarget 10) rawFrame10Block0050=true := adjacent_block_sound 10 (by decide) rawFrame10Block0050 rawFrame10Block0050_adjacent_checked
theorem rawFrame10Block0050_size_checked : (rawFrame10Block0050.size==256)=true := by decide +kernel
theorem rawFrame10Block0050_boundary_checked : decide (rawFrame10Block0049[rawFrame10Block0049.size-1]!.singletonWord < rawFrame10Block0050[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame10Block0050_checked

theorem rawFrame10Block0051_adjacent_checked : adjacentBlockCheck (getRawFrame 10) targetLengths[10]! (getNormalizedTarget 10) (familyProgram 10) rawFrame10Block0051=true := by decide +kernel
theorem rawFrame10Block0051_checked : blockCheck (getRawFrame 10) targetLengths[10]! (getNormalizedTarget 10) rawFrame10Block0051=true := adjacent_block_sound 10 (by decide) rawFrame10Block0051 rawFrame10Block0051_adjacent_checked
theorem rawFrame10Block0051_size_checked : (rawFrame10Block0051.size==256)=true := by decide +kernel
theorem rawFrame10Block0051_boundary_checked : decide (rawFrame10Block0050[rawFrame10Block0050.size-1]!.singletonWord < rawFrame10Block0051[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame10Block0051_checked

theorem rawFrame10Block0052_adjacent_checked : adjacentBlockCheck (getRawFrame 10) targetLengths[10]! (getNormalizedTarget 10) (familyProgram 10) rawFrame10Block0052=true := by decide +kernel
theorem rawFrame10Block0052_checked : blockCheck (getRawFrame 10) targetLengths[10]! (getNormalizedTarget 10) rawFrame10Block0052=true := adjacent_block_sound 10 (by decide) rawFrame10Block0052 rawFrame10Block0052_adjacent_checked
theorem rawFrame10Block0052_size_checked : (rawFrame10Block0052.size==256)=true := by decide +kernel
theorem rawFrame10Block0052_boundary_checked : decide (rawFrame10Block0051[rawFrame10Block0051.size-1]!.singletonWord < rawFrame10Block0052[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame10Block0052_checked

theorem rawFrame10Block0053_adjacent_checked : adjacentBlockCheck (getRawFrame 10) targetLengths[10]! (getNormalizedTarget 10) (familyProgram 10) rawFrame10Block0053=true := by decide +kernel
theorem rawFrame10Block0053_checked : blockCheck (getRawFrame 10) targetLengths[10]! (getNormalizedTarget 10) rawFrame10Block0053=true := adjacent_block_sound 10 (by decide) rawFrame10Block0053 rawFrame10Block0053_adjacent_checked
theorem rawFrame10Block0053_size_checked : (rawFrame10Block0053.size==256)=true := by decide +kernel
theorem rawFrame10Block0053_boundary_checked : decide (rawFrame10Block0052[rawFrame10Block0052.size-1]!.singletonWord < rawFrame10Block0053[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame10Block0053_checked

theorem rawFrame10Block0054_adjacent_checked : adjacentBlockCheck (getRawFrame 10) targetLengths[10]! (getNormalizedTarget 10) (familyProgram 10) rawFrame10Block0054=true := by decide +kernel
theorem rawFrame10Block0054_checked : blockCheck (getRawFrame 10) targetLengths[10]! (getNormalizedTarget 10) rawFrame10Block0054=true := adjacent_block_sound 10 (by decide) rawFrame10Block0054 rawFrame10Block0054_adjacent_checked
theorem rawFrame10Block0054_size_checked : (rawFrame10Block0054.size==256)=true := by decide +kernel
theorem rawFrame10Block0054_boundary_checked : decide (rawFrame10Block0053[rawFrame10Block0053.size-1]!.singletonWord < rawFrame10Block0054[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame10Block0054_checked

theorem rawFrame10Block0055_adjacent_checked : adjacentBlockCheck (getRawFrame 10) targetLengths[10]! (getNormalizedTarget 10) (familyProgram 10) rawFrame10Block0055=true := by decide +kernel
theorem rawFrame10Block0055_checked : blockCheck (getRawFrame 10) targetLengths[10]! (getNormalizedTarget 10) rawFrame10Block0055=true := adjacent_block_sound 10 (by decide) rawFrame10Block0055 rawFrame10Block0055_adjacent_checked
theorem rawFrame10Block0055_size_checked : (rawFrame10Block0055.size==256)=true := by decide +kernel
theorem rawFrame10Block0055_boundary_checked : decide (rawFrame10Block0054[rawFrame10Block0054.size-1]!.singletonWord < rawFrame10Block0055[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame10Block0055_checked

theorem rawFrame10Block0056_adjacent_checked : adjacentBlockCheck (getRawFrame 10) targetLengths[10]! (getNormalizedTarget 10) (familyProgram 10) rawFrame10Block0056=true := by decide +kernel
theorem rawFrame10Block0056_checked : blockCheck (getRawFrame 10) targetLengths[10]! (getNormalizedTarget 10) rawFrame10Block0056=true := adjacent_block_sound 10 (by decide) rawFrame10Block0056 rawFrame10Block0056_adjacent_checked
theorem rawFrame10Block0056_size_checked : (rawFrame10Block0056.size==256)=true := by decide +kernel
theorem rawFrame10Block0056_boundary_checked : decide (rawFrame10Block0055[rawFrame10Block0055.size-1]!.singletonWord < rawFrame10Block0056[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame10Block0056_checked

theorem rawFrame10Block0057_adjacent_checked : adjacentBlockCheck (getRawFrame 10) targetLengths[10]! (getNormalizedTarget 10) (familyProgram 10) rawFrame10Block0057=true := by decide +kernel
theorem rawFrame10Block0057_checked : blockCheck (getRawFrame 10) targetLengths[10]! (getNormalizedTarget 10) rawFrame10Block0057=true := adjacent_block_sound 10 (by decide) rawFrame10Block0057 rawFrame10Block0057_adjacent_checked
theorem rawFrame10Block0057_size_checked : (rawFrame10Block0057.size==256)=true := by decide +kernel
theorem rawFrame10Block0057_boundary_checked : decide (rawFrame10Block0056[rawFrame10Block0056.size-1]!.singletonWord < rawFrame10Block0057[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame10Block0057_checked

theorem rawFrame10Block0058_adjacent_checked : adjacentBlockCheck (getRawFrame 10) targetLengths[10]! (getNormalizedTarget 10) (familyProgram 10) rawFrame10Block0058=true := by decide +kernel
theorem rawFrame10Block0058_checked : blockCheck (getRawFrame 10) targetLengths[10]! (getNormalizedTarget 10) rawFrame10Block0058=true := adjacent_block_sound 10 (by decide) rawFrame10Block0058 rawFrame10Block0058_adjacent_checked
theorem rawFrame10Block0058_size_checked : (rawFrame10Block0058.size==256)=true := by decide +kernel
theorem rawFrame10Block0058_boundary_checked : decide (rawFrame10Block0057[rawFrame10Block0057.size-1]!.singletonWord < rawFrame10Block0058[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame10Block0058_checked

theorem rawFrame10Block0059_adjacent_checked : adjacentBlockCheck (getRawFrame 10) targetLengths[10]! (getNormalizedTarget 10) (familyProgram 10) rawFrame10Block0059=true := by decide +kernel
theorem rawFrame10Block0059_checked : blockCheck (getRawFrame 10) targetLengths[10]! (getNormalizedTarget 10) rawFrame10Block0059=true := adjacent_block_sound 10 (by decide) rawFrame10Block0059 rawFrame10Block0059_adjacent_checked
theorem rawFrame10Block0059_size_checked : (rawFrame10Block0059.size==256)=true := by decide +kernel
theorem rawFrame10Block0059_boundary_checked : decide (rawFrame10Block0058[rawFrame10Block0058.size-1]!.singletonWord < rawFrame10Block0059[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame10Block0059_checked

theorem rawFrame10Block0060_adjacent_checked : adjacentBlockCheck (getRawFrame 10) targetLengths[10]! (getNormalizedTarget 10) (familyProgram 10) rawFrame10Block0060=true := by decide +kernel
theorem rawFrame10Block0060_checked : blockCheck (getRawFrame 10) targetLengths[10]! (getNormalizedTarget 10) rawFrame10Block0060=true := adjacent_block_sound 10 (by decide) rawFrame10Block0060 rawFrame10Block0060_adjacent_checked
theorem rawFrame10Block0060_size_checked : (rawFrame10Block0060.size==256)=true := by decide +kernel
theorem rawFrame10Block0060_boundary_checked : decide (rawFrame10Block0059[rawFrame10Block0059.size-1]!.singletonWord < rawFrame10Block0060[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame10Block0060_checked

theorem rawFrame10Block0061_adjacent_checked : adjacentBlockCheck (getRawFrame 10) targetLengths[10]! (getNormalizedTarget 10) (familyProgram 10) rawFrame10Block0061=true := by decide +kernel
theorem rawFrame10Block0061_checked : blockCheck (getRawFrame 10) targetLengths[10]! (getNormalizedTarget 10) rawFrame10Block0061=true := adjacent_block_sound 10 (by decide) rawFrame10Block0061 rawFrame10Block0061_adjacent_checked
theorem rawFrame10Block0061_size_checked : (rawFrame10Block0061.size==256)=true := by decide +kernel
theorem rawFrame10Block0061_boundary_checked : decide (rawFrame10Block0060[rawFrame10Block0060.size-1]!.singletonWord < rawFrame10Block0061[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame10Block0061_checked

theorem rawFrame10Block0062_adjacent_checked : adjacentBlockCheck (getRawFrame 10) targetLengths[10]! (getNormalizedTarget 10) (familyProgram 10) rawFrame10Block0062=true := by decide +kernel
theorem rawFrame10Block0062_checked : blockCheck (getRawFrame 10) targetLengths[10]! (getNormalizedTarget 10) rawFrame10Block0062=true := adjacent_block_sound 10 (by decide) rawFrame10Block0062 rawFrame10Block0062_adjacent_checked
theorem rawFrame10Block0062_size_checked : (rawFrame10Block0062.size==256)=true := by decide +kernel
theorem rawFrame10Block0062_boundary_checked : decide (rawFrame10Block0061[rawFrame10Block0061.size-1]!.singletonWord < rawFrame10Block0062[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame10Block0062_checked

theorem rawFrame10Block0063_adjacent_checked : adjacentBlockCheck (getRawFrame 10) targetLengths[10]! (getNormalizedTarget 10) (familyProgram 10) rawFrame10Block0063=true := by decide +kernel
theorem rawFrame10Block0063_checked : blockCheck (getRawFrame 10) targetLengths[10]! (getNormalizedTarget 10) rawFrame10Block0063=true := adjacent_block_sound 10 (by decide) rawFrame10Block0063 rawFrame10Block0063_adjacent_checked
theorem rawFrame10Block0063_size_checked : (rawFrame10Block0063.size==256)=true := by decide +kernel
theorem rawFrame10Block0063_boundary_checked : decide (rawFrame10Block0062[rawFrame10Block0062.size-1]!.singletonWord < rawFrame10Block0063[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame10Block0063_checked

end TanukiP62.RawSyndromeCover.CertificateData
