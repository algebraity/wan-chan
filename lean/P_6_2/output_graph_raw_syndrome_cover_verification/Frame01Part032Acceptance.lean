import P_6_2.output_graph_raw_syndrome_cover_verification.Frame01Part032
import P_6_2.output_graph_raw_syndrome_cover_verification.Frames
import P_6_2.output_graph_raw_syndrome_cover_verification.NormalizedTargets
import P_6_2.output_graph_raw_syndrome_cover_verification.Checks
import P_6_2.output_graph_raw_syndrome_cover_verification.AdjacentListEvaluation
import P_6_2.output_graph_raw_syndrome_cover_verification.Frame01Part031
namespace TanukiP62.RawSyndromeCover.CertificateData
open CoordinateSwapEvaluation
set_option maxHeartbeats 0
set_option maxRecDepth 100000

theorem rawFrame01Block1024_adjacent_checked : adjacentBlockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) (familyProgram 1) rawFrame01Block1024=true := by decide +kernel
theorem rawFrame01Block1024_checked : blockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) rawFrame01Block1024=true := adjacent_block_sound 1 (by decide) rawFrame01Block1024 rawFrame01Block1024_adjacent_checked
theorem rawFrame01Block1024_size_checked : (rawFrame01Block1024.size==256)=true := by decide +kernel
theorem rawFrame01Block1024_boundary_checked : decide (rawFrame01Block1023[rawFrame01Block1023.size-1]!.singletonWord < rawFrame01Block1024[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame01Block1024_checked

theorem rawFrame01Block1025_adjacent_checked : adjacentBlockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) (familyProgram 1) rawFrame01Block1025=true := by decide +kernel
theorem rawFrame01Block1025_checked : blockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) rawFrame01Block1025=true := adjacent_block_sound 1 (by decide) rawFrame01Block1025 rawFrame01Block1025_adjacent_checked
theorem rawFrame01Block1025_size_checked : (rawFrame01Block1025.size==256)=true := by decide +kernel
theorem rawFrame01Block1025_boundary_checked : decide (rawFrame01Block1024[rawFrame01Block1024.size-1]!.singletonWord < rawFrame01Block1025[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame01Block1025_checked

theorem rawFrame01Block1026_adjacent_checked : adjacentBlockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) (familyProgram 1) rawFrame01Block1026=true := by decide +kernel
theorem rawFrame01Block1026_checked : blockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) rawFrame01Block1026=true := adjacent_block_sound 1 (by decide) rawFrame01Block1026 rawFrame01Block1026_adjacent_checked
theorem rawFrame01Block1026_size_checked : (rawFrame01Block1026.size==256)=true := by decide +kernel
theorem rawFrame01Block1026_boundary_checked : decide (rawFrame01Block1025[rawFrame01Block1025.size-1]!.singletonWord < rawFrame01Block1026[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame01Block1026_checked

theorem rawFrame01Block1027_adjacent_checked : adjacentBlockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) (familyProgram 1) rawFrame01Block1027=true := by decide +kernel
theorem rawFrame01Block1027_checked : blockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) rawFrame01Block1027=true := adjacent_block_sound 1 (by decide) rawFrame01Block1027 rawFrame01Block1027_adjacent_checked
theorem rawFrame01Block1027_size_checked : (rawFrame01Block1027.size==256)=true := by decide +kernel
theorem rawFrame01Block1027_boundary_checked : decide (rawFrame01Block1026[rawFrame01Block1026.size-1]!.singletonWord < rawFrame01Block1027[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame01Block1027_checked

theorem rawFrame01Block1028_adjacent_checked : adjacentBlockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) (familyProgram 1) rawFrame01Block1028=true := by decide +kernel
theorem rawFrame01Block1028_checked : blockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) rawFrame01Block1028=true := adjacent_block_sound 1 (by decide) rawFrame01Block1028 rawFrame01Block1028_adjacent_checked
theorem rawFrame01Block1028_size_checked : (rawFrame01Block1028.size==256)=true := by decide +kernel
theorem rawFrame01Block1028_boundary_checked : decide (rawFrame01Block1027[rawFrame01Block1027.size-1]!.singletonWord < rawFrame01Block1028[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame01Block1028_checked

theorem rawFrame01Block1029_adjacent_checked : adjacentBlockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) (familyProgram 1) rawFrame01Block1029=true := by decide +kernel
theorem rawFrame01Block1029_checked : blockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) rawFrame01Block1029=true := adjacent_block_sound 1 (by decide) rawFrame01Block1029 rawFrame01Block1029_adjacent_checked
theorem rawFrame01Block1029_size_checked : (rawFrame01Block1029.size==256)=true := by decide +kernel
theorem rawFrame01Block1029_boundary_checked : decide (rawFrame01Block1028[rawFrame01Block1028.size-1]!.singletonWord < rawFrame01Block1029[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame01Block1029_checked

theorem rawFrame01Block1030_adjacent_checked : adjacentBlockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) (familyProgram 1) rawFrame01Block1030=true := by decide +kernel
theorem rawFrame01Block1030_checked : blockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) rawFrame01Block1030=true := adjacent_block_sound 1 (by decide) rawFrame01Block1030 rawFrame01Block1030_adjacent_checked
theorem rawFrame01Block1030_size_checked : (rawFrame01Block1030.size==256)=true := by decide +kernel
theorem rawFrame01Block1030_boundary_checked : decide (rawFrame01Block1029[rawFrame01Block1029.size-1]!.singletonWord < rawFrame01Block1030[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame01Block1030_checked

theorem rawFrame01Block1031_adjacent_checked : adjacentBlockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) (familyProgram 1) rawFrame01Block1031=true := by decide +kernel
theorem rawFrame01Block1031_checked : blockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) rawFrame01Block1031=true := adjacent_block_sound 1 (by decide) rawFrame01Block1031 rawFrame01Block1031_adjacent_checked
theorem rawFrame01Block1031_size_checked : (rawFrame01Block1031.size==256)=true := by decide +kernel
theorem rawFrame01Block1031_boundary_checked : decide (rawFrame01Block1030[rawFrame01Block1030.size-1]!.singletonWord < rawFrame01Block1031[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame01Block1031_checked

theorem rawFrame01Block1032_adjacent_checked : adjacentBlockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) (familyProgram 1) rawFrame01Block1032=true := by decide +kernel
theorem rawFrame01Block1032_checked : blockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) rawFrame01Block1032=true := adjacent_block_sound 1 (by decide) rawFrame01Block1032 rawFrame01Block1032_adjacent_checked
theorem rawFrame01Block1032_size_checked : (rawFrame01Block1032.size==256)=true := by decide +kernel
theorem rawFrame01Block1032_boundary_checked : decide (rawFrame01Block1031[rawFrame01Block1031.size-1]!.singletonWord < rawFrame01Block1032[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame01Block1032_checked

theorem rawFrame01Block1033_adjacent_checked : adjacentBlockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) (familyProgram 1) rawFrame01Block1033=true := by decide +kernel
theorem rawFrame01Block1033_checked : blockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) rawFrame01Block1033=true := adjacent_block_sound 1 (by decide) rawFrame01Block1033 rawFrame01Block1033_adjacent_checked
theorem rawFrame01Block1033_size_checked : (rawFrame01Block1033.size==256)=true := by decide +kernel
theorem rawFrame01Block1033_boundary_checked : decide (rawFrame01Block1032[rawFrame01Block1032.size-1]!.singletonWord < rawFrame01Block1033[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame01Block1033_checked

theorem rawFrame01Block1034_adjacent_checked : adjacentBlockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) (familyProgram 1) rawFrame01Block1034=true := by decide +kernel
theorem rawFrame01Block1034_checked : blockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) rawFrame01Block1034=true := adjacent_block_sound 1 (by decide) rawFrame01Block1034 rawFrame01Block1034_adjacent_checked
theorem rawFrame01Block1034_size_checked : (rawFrame01Block1034.size==256)=true := by decide +kernel
theorem rawFrame01Block1034_boundary_checked : decide (rawFrame01Block1033[rawFrame01Block1033.size-1]!.singletonWord < rawFrame01Block1034[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame01Block1034_checked

theorem rawFrame01Block1035_adjacent_checked : adjacentBlockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) (familyProgram 1) rawFrame01Block1035=true := by decide +kernel
theorem rawFrame01Block1035_checked : blockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) rawFrame01Block1035=true := adjacent_block_sound 1 (by decide) rawFrame01Block1035 rawFrame01Block1035_adjacent_checked
theorem rawFrame01Block1035_size_checked : (rawFrame01Block1035.size==256)=true := by decide +kernel
theorem rawFrame01Block1035_boundary_checked : decide (rawFrame01Block1034[rawFrame01Block1034.size-1]!.singletonWord < rawFrame01Block1035[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame01Block1035_checked

theorem rawFrame01Block1036_adjacent_checked : adjacentBlockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) (familyProgram 1) rawFrame01Block1036=true := by decide +kernel
theorem rawFrame01Block1036_checked : blockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) rawFrame01Block1036=true := adjacent_block_sound 1 (by decide) rawFrame01Block1036 rawFrame01Block1036_adjacent_checked
theorem rawFrame01Block1036_size_checked : (rawFrame01Block1036.size==256)=true := by decide +kernel
theorem rawFrame01Block1036_boundary_checked : decide (rawFrame01Block1035[rawFrame01Block1035.size-1]!.singletonWord < rawFrame01Block1036[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame01Block1036_checked

theorem rawFrame01Block1037_adjacent_checked : adjacentBlockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) (familyProgram 1) rawFrame01Block1037=true := by decide +kernel
theorem rawFrame01Block1037_checked : blockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) rawFrame01Block1037=true := adjacent_block_sound 1 (by decide) rawFrame01Block1037 rawFrame01Block1037_adjacent_checked
theorem rawFrame01Block1037_size_checked : (rawFrame01Block1037.size==256)=true := by decide +kernel
theorem rawFrame01Block1037_boundary_checked : decide (rawFrame01Block1036[rawFrame01Block1036.size-1]!.singletonWord < rawFrame01Block1037[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame01Block1037_checked

theorem rawFrame01Block1038_adjacent_checked : adjacentBlockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) (familyProgram 1) rawFrame01Block1038=true := by decide +kernel
theorem rawFrame01Block1038_checked : blockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) rawFrame01Block1038=true := adjacent_block_sound 1 (by decide) rawFrame01Block1038 rawFrame01Block1038_adjacent_checked
theorem rawFrame01Block1038_size_checked : (rawFrame01Block1038.size==256)=true := by decide +kernel
theorem rawFrame01Block1038_boundary_checked : decide (rawFrame01Block1037[rawFrame01Block1037.size-1]!.singletonWord < rawFrame01Block1038[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame01Block1038_checked

theorem rawFrame01Block1039_adjacent_checked : adjacentBlockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) (familyProgram 1) rawFrame01Block1039=true := by decide +kernel
theorem rawFrame01Block1039_checked : blockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) rawFrame01Block1039=true := adjacent_block_sound 1 (by decide) rawFrame01Block1039 rawFrame01Block1039_adjacent_checked
theorem rawFrame01Block1039_size_checked : (rawFrame01Block1039.size==256)=true := by decide +kernel
theorem rawFrame01Block1039_boundary_checked : decide (rawFrame01Block1038[rawFrame01Block1038.size-1]!.singletonWord < rawFrame01Block1039[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame01Block1039_checked

theorem rawFrame01Block1040_adjacent_checked : adjacentBlockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) (familyProgram 1) rawFrame01Block1040=true := by decide +kernel
theorem rawFrame01Block1040_checked : blockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) rawFrame01Block1040=true := adjacent_block_sound 1 (by decide) rawFrame01Block1040 rawFrame01Block1040_adjacent_checked
theorem rawFrame01Block1040_size_checked : (rawFrame01Block1040.size==256)=true := by decide +kernel
theorem rawFrame01Block1040_boundary_checked : decide (rawFrame01Block1039[rawFrame01Block1039.size-1]!.singletonWord < rawFrame01Block1040[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame01Block1040_checked

theorem rawFrame01Block1041_adjacent_checked : adjacentBlockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) (familyProgram 1) rawFrame01Block1041=true := by decide +kernel
theorem rawFrame01Block1041_checked : blockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) rawFrame01Block1041=true := adjacent_block_sound 1 (by decide) rawFrame01Block1041 rawFrame01Block1041_adjacent_checked
theorem rawFrame01Block1041_size_checked : (rawFrame01Block1041.size==256)=true := by decide +kernel
theorem rawFrame01Block1041_boundary_checked : decide (rawFrame01Block1040[rawFrame01Block1040.size-1]!.singletonWord < rawFrame01Block1041[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame01Block1041_checked

theorem rawFrame01Block1042_adjacent_checked : adjacentBlockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) (familyProgram 1) rawFrame01Block1042=true := by decide +kernel
theorem rawFrame01Block1042_checked : blockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) rawFrame01Block1042=true := adjacent_block_sound 1 (by decide) rawFrame01Block1042 rawFrame01Block1042_adjacent_checked
theorem rawFrame01Block1042_size_checked : (rawFrame01Block1042.size==256)=true := by decide +kernel
theorem rawFrame01Block1042_boundary_checked : decide (rawFrame01Block1041[rawFrame01Block1041.size-1]!.singletonWord < rawFrame01Block1042[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame01Block1042_checked

theorem rawFrame01Block1043_adjacent_checked : adjacentBlockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) (familyProgram 1) rawFrame01Block1043=true := by decide +kernel
theorem rawFrame01Block1043_checked : blockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) rawFrame01Block1043=true := adjacent_block_sound 1 (by decide) rawFrame01Block1043 rawFrame01Block1043_adjacent_checked
theorem rawFrame01Block1043_size_checked : (rawFrame01Block1043.size==256)=true := by decide +kernel
theorem rawFrame01Block1043_boundary_checked : decide (rawFrame01Block1042[rawFrame01Block1042.size-1]!.singletonWord < rawFrame01Block1043[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame01Block1043_checked

theorem rawFrame01Block1044_adjacent_checked : adjacentBlockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) (familyProgram 1) rawFrame01Block1044=true := by decide +kernel
theorem rawFrame01Block1044_checked : blockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) rawFrame01Block1044=true := adjacent_block_sound 1 (by decide) rawFrame01Block1044 rawFrame01Block1044_adjacent_checked
theorem rawFrame01Block1044_size_checked : (rawFrame01Block1044.size==256)=true := by decide +kernel
theorem rawFrame01Block1044_boundary_checked : decide (rawFrame01Block1043[rawFrame01Block1043.size-1]!.singletonWord < rawFrame01Block1044[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame01Block1044_checked

theorem rawFrame01Block1045_adjacent_checked : adjacentBlockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) (familyProgram 1) rawFrame01Block1045=true := by decide +kernel
theorem rawFrame01Block1045_checked : blockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) rawFrame01Block1045=true := adjacent_block_sound 1 (by decide) rawFrame01Block1045 rawFrame01Block1045_adjacent_checked
theorem rawFrame01Block1045_size_checked : (rawFrame01Block1045.size==256)=true := by decide +kernel
theorem rawFrame01Block1045_boundary_checked : decide (rawFrame01Block1044[rawFrame01Block1044.size-1]!.singletonWord < rawFrame01Block1045[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame01Block1045_checked

theorem rawFrame01Block1046_adjacent_checked : adjacentBlockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) (familyProgram 1) rawFrame01Block1046=true := by decide +kernel
theorem rawFrame01Block1046_checked : blockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) rawFrame01Block1046=true := adjacent_block_sound 1 (by decide) rawFrame01Block1046 rawFrame01Block1046_adjacent_checked
theorem rawFrame01Block1046_size_checked : (rawFrame01Block1046.size==256)=true := by decide +kernel
theorem rawFrame01Block1046_boundary_checked : decide (rawFrame01Block1045[rawFrame01Block1045.size-1]!.singletonWord < rawFrame01Block1046[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame01Block1046_checked

theorem rawFrame01Block1047_adjacent_checked : adjacentBlockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) (familyProgram 1) rawFrame01Block1047=true := by decide +kernel
theorem rawFrame01Block1047_checked : blockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) rawFrame01Block1047=true := adjacent_block_sound 1 (by decide) rawFrame01Block1047 rawFrame01Block1047_adjacent_checked
theorem rawFrame01Block1047_size_checked : (rawFrame01Block1047.size==256)=true := by decide +kernel
theorem rawFrame01Block1047_boundary_checked : decide (rawFrame01Block1046[rawFrame01Block1046.size-1]!.singletonWord < rawFrame01Block1047[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame01Block1047_checked

theorem rawFrame01Block1048_adjacent_checked : adjacentBlockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) (familyProgram 1) rawFrame01Block1048=true := by decide +kernel
theorem rawFrame01Block1048_checked : blockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) rawFrame01Block1048=true := adjacent_block_sound 1 (by decide) rawFrame01Block1048 rawFrame01Block1048_adjacent_checked
theorem rawFrame01Block1048_size_checked : (rawFrame01Block1048.size==256)=true := by decide +kernel
theorem rawFrame01Block1048_boundary_checked : decide (rawFrame01Block1047[rawFrame01Block1047.size-1]!.singletonWord < rawFrame01Block1048[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame01Block1048_checked

theorem rawFrame01Block1049_adjacent_checked : adjacentBlockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) (familyProgram 1) rawFrame01Block1049=true := by decide +kernel
theorem rawFrame01Block1049_checked : blockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) rawFrame01Block1049=true := adjacent_block_sound 1 (by decide) rawFrame01Block1049 rawFrame01Block1049_adjacent_checked
theorem rawFrame01Block1049_size_checked : (rawFrame01Block1049.size==256)=true := by decide +kernel
theorem rawFrame01Block1049_boundary_checked : decide (rawFrame01Block1048[rawFrame01Block1048.size-1]!.singletonWord < rawFrame01Block1049[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame01Block1049_checked

theorem rawFrame01Block1050_adjacent_checked : adjacentBlockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) (familyProgram 1) rawFrame01Block1050=true := by decide +kernel
theorem rawFrame01Block1050_checked : blockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) rawFrame01Block1050=true := adjacent_block_sound 1 (by decide) rawFrame01Block1050 rawFrame01Block1050_adjacent_checked
theorem rawFrame01Block1050_size_checked : (rawFrame01Block1050.size==256)=true := by decide +kernel
theorem rawFrame01Block1050_boundary_checked : decide (rawFrame01Block1049[rawFrame01Block1049.size-1]!.singletonWord < rawFrame01Block1050[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame01Block1050_checked

theorem rawFrame01Block1051_adjacent_checked : adjacentBlockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) (familyProgram 1) rawFrame01Block1051=true := by decide +kernel
theorem rawFrame01Block1051_checked : blockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) rawFrame01Block1051=true := adjacent_block_sound 1 (by decide) rawFrame01Block1051 rawFrame01Block1051_adjacent_checked
theorem rawFrame01Block1051_size_checked : (rawFrame01Block1051.size==256)=true := by decide +kernel
theorem rawFrame01Block1051_boundary_checked : decide (rawFrame01Block1050[rawFrame01Block1050.size-1]!.singletonWord < rawFrame01Block1051[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame01Block1051_checked

theorem rawFrame01Block1052_adjacent_checked : adjacentBlockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) (familyProgram 1) rawFrame01Block1052=true := by decide +kernel
theorem rawFrame01Block1052_checked : blockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) rawFrame01Block1052=true := adjacent_block_sound 1 (by decide) rawFrame01Block1052 rawFrame01Block1052_adjacent_checked
theorem rawFrame01Block1052_size_checked : (rawFrame01Block1052.size==256)=true := by decide +kernel
theorem rawFrame01Block1052_boundary_checked : decide (rawFrame01Block1051[rawFrame01Block1051.size-1]!.singletonWord < rawFrame01Block1052[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame01Block1052_checked

theorem rawFrame01Block1053_adjacent_checked : adjacentBlockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) (familyProgram 1) rawFrame01Block1053=true := by decide +kernel
theorem rawFrame01Block1053_checked : blockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) rawFrame01Block1053=true := adjacent_block_sound 1 (by decide) rawFrame01Block1053 rawFrame01Block1053_adjacent_checked
theorem rawFrame01Block1053_size_checked : (rawFrame01Block1053.size==256)=true := by decide +kernel
theorem rawFrame01Block1053_boundary_checked : decide (rawFrame01Block1052[rawFrame01Block1052.size-1]!.singletonWord < rawFrame01Block1053[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame01Block1053_checked

theorem rawFrame01Block1054_adjacent_checked : adjacentBlockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) (familyProgram 1) rawFrame01Block1054=true := by decide +kernel
theorem rawFrame01Block1054_checked : blockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) rawFrame01Block1054=true := adjacent_block_sound 1 (by decide) rawFrame01Block1054 rawFrame01Block1054_adjacent_checked
theorem rawFrame01Block1054_size_checked : (rawFrame01Block1054.size==256)=true := by decide +kernel
theorem rawFrame01Block1054_boundary_checked : decide (rawFrame01Block1053[rawFrame01Block1053.size-1]!.singletonWord < rawFrame01Block1054[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame01Block1054_checked

theorem rawFrame01Block1055_adjacent_checked : adjacentBlockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) (familyProgram 1) rawFrame01Block1055=true := by decide +kernel
theorem rawFrame01Block1055_checked : blockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) rawFrame01Block1055=true := adjacent_block_sound 1 (by decide) rawFrame01Block1055 rawFrame01Block1055_adjacent_checked
theorem rawFrame01Block1055_size_checked : (rawFrame01Block1055.size==256)=true := by decide +kernel
theorem rawFrame01Block1055_boundary_checked : decide (rawFrame01Block1054[rawFrame01Block1054.size-1]!.singletonWord < rawFrame01Block1055[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame01Block1055_checked

end TanukiP62.RawSyndromeCover.CertificateData
