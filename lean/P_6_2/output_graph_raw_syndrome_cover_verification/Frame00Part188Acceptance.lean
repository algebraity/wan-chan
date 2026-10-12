import P_6_2.output_graph_raw_syndrome_cover_verification.Frame00Part188
import P_6_2.output_graph_raw_syndrome_cover_verification.Frames
import P_6_2.output_graph_raw_syndrome_cover_verification.NormalizedTargets
import P_6_2.output_graph_raw_syndrome_cover_verification.Checks
import P_6_2.output_graph_raw_syndrome_cover_verification.AdjacentListEvaluation
import P_6_2.output_graph_raw_syndrome_cover_verification.Frame00Part187
namespace TanukiP62.RawSyndromeCover.CertificateData
open CoordinateSwapEvaluation
set_option maxHeartbeats 0
set_option maxRecDepth 100000

theorem rawFrame00Block6016_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block6016=true := by decide +kernel
theorem rawFrame00Block6016_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block6016=true := adjacent_block_sound 0 (by decide) rawFrame00Block6016 rawFrame00Block6016_adjacent_checked
theorem rawFrame00Block6016_size_checked : (rawFrame00Block6016.size==256)=true := by decide +kernel
theorem rawFrame00Block6016_boundary_checked : decide (rawFrame00Block6015[rawFrame00Block6015.size-1]!.singletonWord < rawFrame00Block6016[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block6016_checked

theorem rawFrame00Block6017_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block6017=true := by decide +kernel
theorem rawFrame00Block6017_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block6017=true := adjacent_block_sound 0 (by decide) rawFrame00Block6017 rawFrame00Block6017_adjacent_checked
theorem rawFrame00Block6017_size_checked : (rawFrame00Block6017.size==256)=true := by decide +kernel
theorem rawFrame00Block6017_boundary_checked : decide (rawFrame00Block6016[rawFrame00Block6016.size-1]!.singletonWord < rawFrame00Block6017[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block6017_checked

theorem rawFrame00Block6018_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block6018=true := by decide +kernel
theorem rawFrame00Block6018_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block6018=true := adjacent_block_sound 0 (by decide) rawFrame00Block6018 rawFrame00Block6018_adjacent_checked
theorem rawFrame00Block6018_size_checked : (rawFrame00Block6018.size==256)=true := by decide +kernel
theorem rawFrame00Block6018_boundary_checked : decide (rawFrame00Block6017[rawFrame00Block6017.size-1]!.singletonWord < rawFrame00Block6018[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block6018_checked

theorem rawFrame00Block6019_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block6019=true := by decide +kernel
theorem rawFrame00Block6019_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block6019=true := adjacent_block_sound 0 (by decide) rawFrame00Block6019 rawFrame00Block6019_adjacent_checked
theorem rawFrame00Block6019_size_checked : (rawFrame00Block6019.size==256)=true := by decide +kernel
theorem rawFrame00Block6019_boundary_checked : decide (rawFrame00Block6018[rawFrame00Block6018.size-1]!.singletonWord < rawFrame00Block6019[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block6019_checked

theorem rawFrame00Block6020_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block6020=true := by decide +kernel
theorem rawFrame00Block6020_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block6020=true := adjacent_block_sound 0 (by decide) rawFrame00Block6020 rawFrame00Block6020_adjacent_checked
theorem rawFrame00Block6020_size_checked : (rawFrame00Block6020.size==256)=true := by decide +kernel
theorem rawFrame00Block6020_boundary_checked : decide (rawFrame00Block6019[rawFrame00Block6019.size-1]!.singletonWord < rawFrame00Block6020[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block6020_checked

theorem rawFrame00Block6021_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block6021=true := by decide +kernel
theorem rawFrame00Block6021_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block6021=true := adjacent_block_sound 0 (by decide) rawFrame00Block6021 rawFrame00Block6021_adjacent_checked
theorem rawFrame00Block6021_size_checked : (rawFrame00Block6021.size==256)=true := by decide +kernel
theorem rawFrame00Block6021_boundary_checked : decide (rawFrame00Block6020[rawFrame00Block6020.size-1]!.singletonWord < rawFrame00Block6021[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block6021_checked

theorem rawFrame00Block6022_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block6022=true := by decide +kernel
theorem rawFrame00Block6022_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block6022=true := adjacent_block_sound 0 (by decide) rawFrame00Block6022 rawFrame00Block6022_adjacent_checked
theorem rawFrame00Block6022_size_checked : (rawFrame00Block6022.size==256)=true := by decide +kernel
theorem rawFrame00Block6022_boundary_checked : decide (rawFrame00Block6021[rawFrame00Block6021.size-1]!.singletonWord < rawFrame00Block6022[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block6022_checked

theorem rawFrame00Block6023_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block6023=true := by decide +kernel
theorem rawFrame00Block6023_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block6023=true := adjacent_block_sound 0 (by decide) rawFrame00Block6023 rawFrame00Block6023_adjacent_checked
theorem rawFrame00Block6023_size_checked : (rawFrame00Block6023.size==256)=true := by decide +kernel
theorem rawFrame00Block6023_boundary_checked : decide (rawFrame00Block6022[rawFrame00Block6022.size-1]!.singletonWord < rawFrame00Block6023[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block6023_checked

theorem rawFrame00Block6024_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block6024=true := by decide +kernel
theorem rawFrame00Block6024_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block6024=true := adjacent_block_sound 0 (by decide) rawFrame00Block6024 rawFrame00Block6024_adjacent_checked
theorem rawFrame00Block6024_size_checked : (rawFrame00Block6024.size==256)=true := by decide +kernel
theorem rawFrame00Block6024_boundary_checked : decide (rawFrame00Block6023[rawFrame00Block6023.size-1]!.singletonWord < rawFrame00Block6024[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block6024_checked

theorem rawFrame00Block6025_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block6025=true := by decide +kernel
theorem rawFrame00Block6025_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block6025=true := adjacent_block_sound 0 (by decide) rawFrame00Block6025 rawFrame00Block6025_adjacent_checked
theorem rawFrame00Block6025_size_checked : (rawFrame00Block6025.size==256)=true := by decide +kernel
theorem rawFrame00Block6025_boundary_checked : decide (rawFrame00Block6024[rawFrame00Block6024.size-1]!.singletonWord < rawFrame00Block6025[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block6025_checked

theorem rawFrame00Block6026_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block6026=true := by decide +kernel
theorem rawFrame00Block6026_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block6026=true := adjacent_block_sound 0 (by decide) rawFrame00Block6026 rawFrame00Block6026_adjacent_checked
theorem rawFrame00Block6026_size_checked : (rawFrame00Block6026.size==256)=true := by decide +kernel
theorem rawFrame00Block6026_boundary_checked : decide (rawFrame00Block6025[rawFrame00Block6025.size-1]!.singletonWord < rawFrame00Block6026[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block6026_checked

theorem rawFrame00Block6027_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block6027=true := by decide +kernel
theorem rawFrame00Block6027_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block6027=true := adjacent_block_sound 0 (by decide) rawFrame00Block6027 rawFrame00Block6027_adjacent_checked
theorem rawFrame00Block6027_size_checked : (rawFrame00Block6027.size==256)=true := by decide +kernel
theorem rawFrame00Block6027_boundary_checked : decide (rawFrame00Block6026[rawFrame00Block6026.size-1]!.singletonWord < rawFrame00Block6027[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block6027_checked

theorem rawFrame00Block6028_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block6028=true := by decide +kernel
theorem rawFrame00Block6028_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block6028=true := adjacent_block_sound 0 (by decide) rawFrame00Block6028 rawFrame00Block6028_adjacent_checked
theorem rawFrame00Block6028_size_checked : (rawFrame00Block6028.size==256)=true := by decide +kernel
theorem rawFrame00Block6028_boundary_checked : decide (rawFrame00Block6027[rawFrame00Block6027.size-1]!.singletonWord < rawFrame00Block6028[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block6028_checked

theorem rawFrame00Block6029_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block6029=true := by decide +kernel
theorem rawFrame00Block6029_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block6029=true := adjacent_block_sound 0 (by decide) rawFrame00Block6029 rawFrame00Block6029_adjacent_checked
theorem rawFrame00Block6029_size_checked : (rawFrame00Block6029.size==256)=true := by decide +kernel
theorem rawFrame00Block6029_boundary_checked : decide (rawFrame00Block6028[rawFrame00Block6028.size-1]!.singletonWord < rawFrame00Block6029[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block6029_checked

theorem rawFrame00Block6030_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block6030=true := by decide +kernel
theorem rawFrame00Block6030_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block6030=true := adjacent_block_sound 0 (by decide) rawFrame00Block6030 rawFrame00Block6030_adjacent_checked
theorem rawFrame00Block6030_size_checked : (rawFrame00Block6030.size==256)=true := by decide +kernel
theorem rawFrame00Block6030_boundary_checked : decide (rawFrame00Block6029[rawFrame00Block6029.size-1]!.singletonWord < rawFrame00Block6030[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block6030_checked

theorem rawFrame00Block6031_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block6031=true := by decide +kernel
theorem rawFrame00Block6031_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block6031=true := adjacent_block_sound 0 (by decide) rawFrame00Block6031 rawFrame00Block6031_adjacent_checked
theorem rawFrame00Block6031_size_checked : (rawFrame00Block6031.size==256)=true := by decide +kernel
theorem rawFrame00Block6031_boundary_checked : decide (rawFrame00Block6030[rawFrame00Block6030.size-1]!.singletonWord < rawFrame00Block6031[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block6031_checked

theorem rawFrame00Block6032_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block6032=true := by decide +kernel
theorem rawFrame00Block6032_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block6032=true := adjacent_block_sound 0 (by decide) rawFrame00Block6032 rawFrame00Block6032_adjacent_checked
theorem rawFrame00Block6032_size_checked : (rawFrame00Block6032.size==256)=true := by decide +kernel
theorem rawFrame00Block6032_boundary_checked : decide (rawFrame00Block6031[rawFrame00Block6031.size-1]!.singletonWord < rawFrame00Block6032[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block6032_checked

theorem rawFrame00Block6033_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block6033=true := by decide +kernel
theorem rawFrame00Block6033_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block6033=true := adjacent_block_sound 0 (by decide) rawFrame00Block6033 rawFrame00Block6033_adjacent_checked
theorem rawFrame00Block6033_size_checked : (rawFrame00Block6033.size==256)=true := by decide +kernel
theorem rawFrame00Block6033_boundary_checked : decide (rawFrame00Block6032[rawFrame00Block6032.size-1]!.singletonWord < rawFrame00Block6033[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block6033_checked

theorem rawFrame00Block6034_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block6034=true := by decide +kernel
theorem rawFrame00Block6034_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block6034=true := adjacent_block_sound 0 (by decide) rawFrame00Block6034 rawFrame00Block6034_adjacent_checked
theorem rawFrame00Block6034_size_checked : (rawFrame00Block6034.size==256)=true := by decide +kernel
theorem rawFrame00Block6034_boundary_checked : decide (rawFrame00Block6033[rawFrame00Block6033.size-1]!.singletonWord < rawFrame00Block6034[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block6034_checked

theorem rawFrame00Block6035_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block6035=true := by decide +kernel
theorem rawFrame00Block6035_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block6035=true := adjacent_block_sound 0 (by decide) rawFrame00Block6035 rawFrame00Block6035_adjacent_checked
theorem rawFrame00Block6035_size_checked : (rawFrame00Block6035.size==256)=true := by decide +kernel
theorem rawFrame00Block6035_boundary_checked : decide (rawFrame00Block6034[rawFrame00Block6034.size-1]!.singletonWord < rawFrame00Block6035[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block6035_checked

theorem rawFrame00Block6036_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block6036=true := by decide +kernel
theorem rawFrame00Block6036_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block6036=true := adjacent_block_sound 0 (by decide) rawFrame00Block6036 rawFrame00Block6036_adjacent_checked
theorem rawFrame00Block6036_size_checked : (rawFrame00Block6036.size==256)=true := by decide +kernel
theorem rawFrame00Block6036_boundary_checked : decide (rawFrame00Block6035[rawFrame00Block6035.size-1]!.singletonWord < rawFrame00Block6036[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block6036_checked

theorem rawFrame00Block6037_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block6037=true := by decide +kernel
theorem rawFrame00Block6037_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block6037=true := adjacent_block_sound 0 (by decide) rawFrame00Block6037 rawFrame00Block6037_adjacent_checked
theorem rawFrame00Block6037_size_checked : (rawFrame00Block6037.size==256)=true := by decide +kernel
theorem rawFrame00Block6037_boundary_checked : decide (rawFrame00Block6036[rawFrame00Block6036.size-1]!.singletonWord < rawFrame00Block6037[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block6037_checked

theorem rawFrame00Block6038_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block6038=true := by decide +kernel
theorem rawFrame00Block6038_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block6038=true := adjacent_block_sound 0 (by decide) rawFrame00Block6038 rawFrame00Block6038_adjacent_checked
theorem rawFrame00Block6038_size_checked : (rawFrame00Block6038.size==256)=true := by decide +kernel
theorem rawFrame00Block6038_boundary_checked : decide (rawFrame00Block6037[rawFrame00Block6037.size-1]!.singletonWord < rawFrame00Block6038[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block6038_checked

theorem rawFrame00Block6039_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block6039=true := by decide +kernel
theorem rawFrame00Block6039_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block6039=true := adjacent_block_sound 0 (by decide) rawFrame00Block6039 rawFrame00Block6039_adjacent_checked
theorem rawFrame00Block6039_size_checked : (rawFrame00Block6039.size==256)=true := by decide +kernel
theorem rawFrame00Block6039_boundary_checked : decide (rawFrame00Block6038[rawFrame00Block6038.size-1]!.singletonWord < rawFrame00Block6039[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block6039_checked

theorem rawFrame00Block6040_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block6040=true := by decide +kernel
theorem rawFrame00Block6040_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block6040=true := adjacent_block_sound 0 (by decide) rawFrame00Block6040 rawFrame00Block6040_adjacent_checked
theorem rawFrame00Block6040_size_checked : (rawFrame00Block6040.size==256)=true := by decide +kernel
theorem rawFrame00Block6040_boundary_checked : decide (rawFrame00Block6039[rawFrame00Block6039.size-1]!.singletonWord < rawFrame00Block6040[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block6040_checked

theorem rawFrame00Block6041_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block6041=true := by decide +kernel
theorem rawFrame00Block6041_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block6041=true := adjacent_block_sound 0 (by decide) rawFrame00Block6041 rawFrame00Block6041_adjacent_checked
theorem rawFrame00Block6041_size_checked : (rawFrame00Block6041.size==256)=true := by decide +kernel
theorem rawFrame00Block6041_boundary_checked : decide (rawFrame00Block6040[rawFrame00Block6040.size-1]!.singletonWord < rawFrame00Block6041[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block6041_checked

theorem rawFrame00Block6042_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block6042=true := by decide +kernel
theorem rawFrame00Block6042_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block6042=true := adjacent_block_sound 0 (by decide) rawFrame00Block6042 rawFrame00Block6042_adjacent_checked
theorem rawFrame00Block6042_size_checked : (rawFrame00Block6042.size==256)=true := by decide +kernel
theorem rawFrame00Block6042_boundary_checked : decide (rawFrame00Block6041[rawFrame00Block6041.size-1]!.singletonWord < rawFrame00Block6042[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block6042_checked

theorem rawFrame00Block6043_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block6043=true := by decide +kernel
theorem rawFrame00Block6043_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block6043=true := adjacent_block_sound 0 (by decide) rawFrame00Block6043 rawFrame00Block6043_adjacent_checked
theorem rawFrame00Block6043_size_checked : (rawFrame00Block6043.size==256)=true := by decide +kernel
theorem rawFrame00Block6043_boundary_checked : decide (rawFrame00Block6042[rawFrame00Block6042.size-1]!.singletonWord < rawFrame00Block6043[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block6043_checked

theorem rawFrame00Block6044_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block6044=true := by decide +kernel
theorem rawFrame00Block6044_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block6044=true := adjacent_block_sound 0 (by decide) rawFrame00Block6044 rawFrame00Block6044_adjacent_checked
theorem rawFrame00Block6044_size_checked : (rawFrame00Block6044.size==256)=true := by decide +kernel
theorem rawFrame00Block6044_boundary_checked : decide (rawFrame00Block6043[rawFrame00Block6043.size-1]!.singletonWord < rawFrame00Block6044[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block6044_checked

theorem rawFrame00Block6045_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block6045=true := by decide +kernel
theorem rawFrame00Block6045_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block6045=true := adjacent_block_sound 0 (by decide) rawFrame00Block6045 rawFrame00Block6045_adjacent_checked
theorem rawFrame00Block6045_size_checked : (rawFrame00Block6045.size==256)=true := by decide +kernel
theorem rawFrame00Block6045_boundary_checked : decide (rawFrame00Block6044[rawFrame00Block6044.size-1]!.singletonWord < rawFrame00Block6045[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block6045_checked

theorem rawFrame00Block6046_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block6046=true := by decide +kernel
theorem rawFrame00Block6046_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block6046=true := adjacent_block_sound 0 (by decide) rawFrame00Block6046 rawFrame00Block6046_adjacent_checked
theorem rawFrame00Block6046_size_checked : (rawFrame00Block6046.size==256)=true := by decide +kernel
theorem rawFrame00Block6046_boundary_checked : decide (rawFrame00Block6045[rawFrame00Block6045.size-1]!.singletonWord < rawFrame00Block6046[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block6046_checked

theorem rawFrame00Block6047_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block6047=true := by decide +kernel
theorem rawFrame00Block6047_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block6047=true := adjacent_block_sound 0 (by decide) rawFrame00Block6047 rawFrame00Block6047_adjacent_checked
theorem rawFrame00Block6047_size_checked : (rawFrame00Block6047.size==256)=true := by decide +kernel
theorem rawFrame00Block6047_boundary_checked : decide (rawFrame00Block6046[rawFrame00Block6046.size-1]!.singletonWord < rawFrame00Block6047[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block6047_checked

end TanukiP62.RawSyndromeCover.CertificateData
