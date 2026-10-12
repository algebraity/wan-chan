import P_6_2.output_graph_raw_syndrome_cover_verification.Frame10Part002
import P_6_2.output_graph_raw_syndrome_cover_verification.Frames
import P_6_2.output_graph_raw_syndrome_cover_verification.NormalizedTargets
import P_6_2.output_graph_raw_syndrome_cover_verification.Checks
import P_6_2.output_graph_raw_syndrome_cover_verification.AdjacentListEvaluation
import P_6_2.output_graph_raw_syndrome_cover_verification.Frame10Part001
namespace TanukiP62.RawSyndromeCover.CertificateData
open CoordinateSwapEvaluation
set_option maxHeartbeats 0
set_option maxRecDepth 100000

theorem rawFrame10Block0064_adjacent_checked : adjacentBlockCheck (getRawFrame 10) targetLengths[10]! (getNormalizedTarget 10) (familyProgram 10) rawFrame10Block0064=true := by decide +kernel
theorem rawFrame10Block0064_checked : blockCheck (getRawFrame 10) targetLengths[10]! (getNormalizedTarget 10) rawFrame10Block0064=true := adjacent_block_sound 10 (by decide) rawFrame10Block0064 rawFrame10Block0064_adjacent_checked
theorem rawFrame10Block0064_size_checked : (rawFrame10Block0064.size==256)=true := by decide +kernel
theorem rawFrame10Block0064_boundary_checked : decide (rawFrame10Block0063[rawFrame10Block0063.size-1]!.singletonWord < rawFrame10Block0064[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame10Block0064_checked

theorem rawFrame10Block0065_adjacent_checked : adjacentBlockCheck (getRawFrame 10) targetLengths[10]! (getNormalizedTarget 10) (familyProgram 10) rawFrame10Block0065=true := by decide +kernel
theorem rawFrame10Block0065_checked : blockCheck (getRawFrame 10) targetLengths[10]! (getNormalizedTarget 10) rawFrame10Block0065=true := adjacent_block_sound 10 (by decide) rawFrame10Block0065 rawFrame10Block0065_adjacent_checked
theorem rawFrame10Block0065_size_checked : (rawFrame10Block0065.size==256)=true := by decide +kernel
theorem rawFrame10Block0065_boundary_checked : decide (rawFrame10Block0064[rawFrame10Block0064.size-1]!.singletonWord < rawFrame10Block0065[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame10Block0065_checked

theorem rawFrame10Block0066_adjacent_checked : adjacentBlockCheck (getRawFrame 10) targetLengths[10]! (getNormalizedTarget 10) (familyProgram 10) rawFrame10Block0066=true := by decide +kernel
theorem rawFrame10Block0066_checked : blockCheck (getRawFrame 10) targetLengths[10]! (getNormalizedTarget 10) rawFrame10Block0066=true := adjacent_block_sound 10 (by decide) rawFrame10Block0066 rawFrame10Block0066_adjacent_checked
theorem rawFrame10Block0066_size_checked : (rawFrame10Block0066.size==256)=true := by decide +kernel
theorem rawFrame10Block0066_boundary_checked : decide (rawFrame10Block0065[rawFrame10Block0065.size-1]!.singletonWord < rawFrame10Block0066[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame10Block0066_checked

theorem rawFrame10Block0067_adjacent_checked : adjacentBlockCheck (getRawFrame 10) targetLengths[10]! (getNormalizedTarget 10) (familyProgram 10) rawFrame10Block0067=true := by decide +kernel
theorem rawFrame10Block0067_checked : blockCheck (getRawFrame 10) targetLengths[10]! (getNormalizedTarget 10) rawFrame10Block0067=true := adjacent_block_sound 10 (by decide) rawFrame10Block0067 rawFrame10Block0067_adjacent_checked
theorem rawFrame10Block0067_size_checked : (rawFrame10Block0067.size==256)=true := by decide +kernel
theorem rawFrame10Block0067_boundary_checked : decide (rawFrame10Block0066[rawFrame10Block0066.size-1]!.singletonWord < rawFrame10Block0067[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame10Block0067_checked

theorem rawFrame10Block0068_adjacent_checked : adjacentBlockCheck (getRawFrame 10) targetLengths[10]! (getNormalizedTarget 10) (familyProgram 10) rawFrame10Block0068=true := by decide +kernel
theorem rawFrame10Block0068_checked : blockCheck (getRawFrame 10) targetLengths[10]! (getNormalizedTarget 10) rawFrame10Block0068=true := adjacent_block_sound 10 (by decide) rawFrame10Block0068 rawFrame10Block0068_adjacent_checked
theorem rawFrame10Block0068_size_checked : (rawFrame10Block0068.size==256)=true := by decide +kernel
theorem rawFrame10Block0068_boundary_checked : decide (rawFrame10Block0067[rawFrame10Block0067.size-1]!.singletonWord < rawFrame10Block0068[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame10Block0068_checked

theorem rawFrame10Block0069_adjacent_checked : adjacentBlockCheck (getRawFrame 10) targetLengths[10]! (getNormalizedTarget 10) (familyProgram 10) rawFrame10Block0069=true := by decide +kernel
theorem rawFrame10Block0069_checked : blockCheck (getRawFrame 10) targetLengths[10]! (getNormalizedTarget 10) rawFrame10Block0069=true := adjacent_block_sound 10 (by decide) rawFrame10Block0069 rawFrame10Block0069_adjacent_checked
theorem rawFrame10Block0069_size_checked : (rawFrame10Block0069.size==256)=true := by decide +kernel
theorem rawFrame10Block0069_boundary_checked : decide (rawFrame10Block0068[rawFrame10Block0068.size-1]!.singletonWord < rawFrame10Block0069[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame10Block0069_checked

theorem rawFrame10Block0070_adjacent_checked : adjacentBlockCheck (getRawFrame 10) targetLengths[10]! (getNormalizedTarget 10) (familyProgram 10) rawFrame10Block0070=true := by decide +kernel
theorem rawFrame10Block0070_checked : blockCheck (getRawFrame 10) targetLengths[10]! (getNormalizedTarget 10) rawFrame10Block0070=true := adjacent_block_sound 10 (by decide) rawFrame10Block0070 rawFrame10Block0070_adjacent_checked
theorem rawFrame10Block0070_size_checked : (rawFrame10Block0070.size==256)=true := by decide +kernel
theorem rawFrame10Block0070_boundary_checked : decide (rawFrame10Block0069[rawFrame10Block0069.size-1]!.singletonWord < rawFrame10Block0070[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame10Block0070_checked

theorem rawFrame10Block0071_adjacent_checked : adjacentBlockCheck (getRawFrame 10) targetLengths[10]! (getNormalizedTarget 10) (familyProgram 10) rawFrame10Block0071=true := by decide +kernel
theorem rawFrame10Block0071_checked : blockCheck (getRawFrame 10) targetLengths[10]! (getNormalizedTarget 10) rawFrame10Block0071=true := adjacent_block_sound 10 (by decide) rawFrame10Block0071 rawFrame10Block0071_adjacent_checked
theorem rawFrame10Block0071_size_checked : (rawFrame10Block0071.size==256)=true := by decide +kernel
theorem rawFrame10Block0071_boundary_checked : decide (rawFrame10Block0070[rawFrame10Block0070.size-1]!.singletonWord < rawFrame10Block0071[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame10Block0071_checked

theorem rawFrame10Block0072_adjacent_checked : adjacentBlockCheck (getRawFrame 10) targetLengths[10]! (getNormalizedTarget 10) (familyProgram 10) rawFrame10Block0072=true := by decide +kernel
theorem rawFrame10Block0072_checked : blockCheck (getRawFrame 10) targetLengths[10]! (getNormalizedTarget 10) rawFrame10Block0072=true := adjacent_block_sound 10 (by decide) rawFrame10Block0072 rawFrame10Block0072_adjacent_checked
theorem rawFrame10Block0072_size_checked : (rawFrame10Block0072.size==256)=true := by decide +kernel
theorem rawFrame10Block0072_boundary_checked : decide (rawFrame10Block0071[rawFrame10Block0071.size-1]!.singletonWord < rawFrame10Block0072[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame10Block0072_checked

theorem rawFrame10Block0073_adjacent_checked : adjacentBlockCheck (getRawFrame 10) targetLengths[10]! (getNormalizedTarget 10) (familyProgram 10) rawFrame10Block0073=true := by decide +kernel
theorem rawFrame10Block0073_checked : blockCheck (getRawFrame 10) targetLengths[10]! (getNormalizedTarget 10) rawFrame10Block0073=true := adjacent_block_sound 10 (by decide) rawFrame10Block0073 rawFrame10Block0073_adjacent_checked
theorem rawFrame10Block0073_size_checked : (rawFrame10Block0073.size==256)=true := by decide +kernel
theorem rawFrame10Block0073_boundary_checked : decide (rawFrame10Block0072[rawFrame10Block0072.size-1]!.singletonWord < rawFrame10Block0073[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame10Block0073_checked

theorem rawFrame10Block0074_adjacent_checked : adjacentBlockCheck (getRawFrame 10) targetLengths[10]! (getNormalizedTarget 10) (familyProgram 10) rawFrame10Block0074=true := by decide +kernel
theorem rawFrame10Block0074_checked : blockCheck (getRawFrame 10) targetLengths[10]! (getNormalizedTarget 10) rawFrame10Block0074=true := adjacent_block_sound 10 (by decide) rawFrame10Block0074 rawFrame10Block0074_adjacent_checked
theorem rawFrame10Block0074_size_checked : (rawFrame10Block0074.size==256)=true := by decide +kernel
theorem rawFrame10Block0074_boundary_checked : decide (rawFrame10Block0073[rawFrame10Block0073.size-1]!.singletonWord < rawFrame10Block0074[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame10Block0074_checked

theorem rawFrame10Block0075_adjacent_checked : adjacentBlockCheck (getRawFrame 10) targetLengths[10]! (getNormalizedTarget 10) (familyProgram 10) rawFrame10Block0075=true := by decide +kernel
theorem rawFrame10Block0075_checked : blockCheck (getRawFrame 10) targetLengths[10]! (getNormalizedTarget 10) rawFrame10Block0075=true := adjacent_block_sound 10 (by decide) rawFrame10Block0075 rawFrame10Block0075_adjacent_checked
theorem rawFrame10Block0075_size_checked : (rawFrame10Block0075.size==256)=true := by decide +kernel
theorem rawFrame10Block0075_boundary_checked : decide (rawFrame10Block0074[rawFrame10Block0074.size-1]!.singletonWord < rawFrame10Block0075[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame10Block0075_checked

theorem rawFrame10Block0076_adjacent_checked : adjacentBlockCheck (getRawFrame 10) targetLengths[10]! (getNormalizedTarget 10) (familyProgram 10) rawFrame10Block0076=true := by decide +kernel
theorem rawFrame10Block0076_checked : blockCheck (getRawFrame 10) targetLengths[10]! (getNormalizedTarget 10) rawFrame10Block0076=true := adjacent_block_sound 10 (by decide) rawFrame10Block0076 rawFrame10Block0076_adjacent_checked
theorem rawFrame10Block0076_size_checked : (rawFrame10Block0076.size==256)=true := by decide +kernel
theorem rawFrame10Block0076_boundary_checked : decide (rawFrame10Block0075[rawFrame10Block0075.size-1]!.singletonWord < rawFrame10Block0076[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame10Block0076_checked

theorem rawFrame10Block0077_adjacent_checked : adjacentBlockCheck (getRawFrame 10) targetLengths[10]! (getNormalizedTarget 10) (familyProgram 10) rawFrame10Block0077=true := by decide +kernel
theorem rawFrame10Block0077_checked : blockCheck (getRawFrame 10) targetLengths[10]! (getNormalizedTarget 10) rawFrame10Block0077=true := adjacent_block_sound 10 (by decide) rawFrame10Block0077 rawFrame10Block0077_adjacent_checked
theorem rawFrame10Block0077_size_checked : (rawFrame10Block0077.size==256)=true := by decide +kernel
theorem rawFrame10Block0077_boundary_checked : decide (rawFrame10Block0076[rawFrame10Block0076.size-1]!.singletonWord < rawFrame10Block0077[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame10Block0077_checked

theorem rawFrame10Block0078_adjacent_checked : adjacentBlockCheck (getRawFrame 10) targetLengths[10]! (getNormalizedTarget 10) (familyProgram 10) rawFrame10Block0078=true := by decide +kernel
theorem rawFrame10Block0078_checked : blockCheck (getRawFrame 10) targetLengths[10]! (getNormalizedTarget 10) rawFrame10Block0078=true := adjacent_block_sound 10 (by decide) rawFrame10Block0078 rawFrame10Block0078_adjacent_checked
theorem rawFrame10Block0078_size_checked : (rawFrame10Block0078.size==256)=true := by decide +kernel
theorem rawFrame10Block0078_boundary_checked : decide (rawFrame10Block0077[rawFrame10Block0077.size-1]!.singletonWord < rawFrame10Block0078[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame10Block0078_checked

theorem rawFrame10Block0079_adjacent_checked : adjacentBlockCheck (getRawFrame 10) targetLengths[10]! (getNormalizedTarget 10) (familyProgram 10) rawFrame10Block0079=true := by decide +kernel
theorem rawFrame10Block0079_checked : blockCheck (getRawFrame 10) targetLengths[10]! (getNormalizedTarget 10) rawFrame10Block0079=true := adjacent_block_sound 10 (by decide) rawFrame10Block0079 rawFrame10Block0079_adjacent_checked
theorem rawFrame10Block0079_size_checked : (rawFrame10Block0079.size==256)=true := by decide +kernel
theorem rawFrame10Block0079_boundary_checked : decide (rawFrame10Block0078[rawFrame10Block0078.size-1]!.singletonWord < rawFrame10Block0079[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame10Block0079_checked

theorem rawFrame10Block0080_adjacent_checked : adjacentBlockCheck (getRawFrame 10) targetLengths[10]! (getNormalizedTarget 10) (familyProgram 10) rawFrame10Block0080=true := by decide +kernel
theorem rawFrame10Block0080_checked : blockCheck (getRawFrame 10) targetLengths[10]! (getNormalizedTarget 10) rawFrame10Block0080=true := adjacent_block_sound 10 (by decide) rawFrame10Block0080 rawFrame10Block0080_adjacent_checked
theorem rawFrame10Block0080_size_checked : (rawFrame10Block0080.size==256)=true := by decide +kernel
theorem rawFrame10Block0080_boundary_checked : decide (rawFrame10Block0079[rawFrame10Block0079.size-1]!.singletonWord < rawFrame10Block0080[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame10Block0080_checked

theorem rawFrame10Block0081_adjacent_checked : adjacentBlockCheck (getRawFrame 10) targetLengths[10]! (getNormalizedTarget 10) (familyProgram 10) rawFrame10Block0081=true := by decide +kernel
theorem rawFrame10Block0081_checked : blockCheck (getRawFrame 10) targetLengths[10]! (getNormalizedTarget 10) rawFrame10Block0081=true := adjacent_block_sound 10 (by decide) rawFrame10Block0081 rawFrame10Block0081_adjacent_checked
theorem rawFrame10Block0081_size_checked : (rawFrame10Block0081.size==256)=true := by decide +kernel
theorem rawFrame10Block0081_boundary_checked : decide (rawFrame10Block0080[rawFrame10Block0080.size-1]!.singletonWord < rawFrame10Block0081[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame10Block0081_checked

theorem rawFrame10Block0082_adjacent_checked : adjacentBlockCheck (getRawFrame 10) targetLengths[10]! (getNormalizedTarget 10) (familyProgram 10) rawFrame10Block0082=true := by decide +kernel
theorem rawFrame10Block0082_checked : blockCheck (getRawFrame 10) targetLengths[10]! (getNormalizedTarget 10) rawFrame10Block0082=true := adjacent_block_sound 10 (by decide) rawFrame10Block0082 rawFrame10Block0082_adjacent_checked
theorem rawFrame10Block0082_size_checked : (rawFrame10Block0082.size==256)=true := by decide +kernel
theorem rawFrame10Block0082_boundary_checked : decide (rawFrame10Block0081[rawFrame10Block0081.size-1]!.singletonWord < rawFrame10Block0082[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame10Block0082_checked

theorem rawFrame10Block0083_adjacent_checked : adjacentBlockCheck (getRawFrame 10) targetLengths[10]! (getNormalizedTarget 10) (familyProgram 10) rawFrame10Block0083=true := by decide +kernel
theorem rawFrame10Block0083_checked : blockCheck (getRawFrame 10) targetLengths[10]! (getNormalizedTarget 10) rawFrame10Block0083=true := adjacent_block_sound 10 (by decide) rawFrame10Block0083 rawFrame10Block0083_adjacent_checked
theorem rawFrame10Block0083_size_checked : (rawFrame10Block0083.size==256)=true := by decide +kernel
theorem rawFrame10Block0083_boundary_checked : decide (rawFrame10Block0082[rawFrame10Block0082.size-1]!.singletonWord < rawFrame10Block0083[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame10Block0083_checked

theorem rawFrame10Block0084_adjacent_checked : adjacentBlockCheck (getRawFrame 10) targetLengths[10]! (getNormalizedTarget 10) (familyProgram 10) rawFrame10Block0084=true := by decide +kernel
theorem rawFrame10Block0084_checked : blockCheck (getRawFrame 10) targetLengths[10]! (getNormalizedTarget 10) rawFrame10Block0084=true := adjacent_block_sound 10 (by decide) rawFrame10Block0084 rawFrame10Block0084_adjacent_checked
theorem rawFrame10Block0084_size_checked : (rawFrame10Block0084.size==256)=true := by decide +kernel
theorem rawFrame10Block0084_boundary_checked : decide (rawFrame10Block0083[rawFrame10Block0083.size-1]!.singletonWord < rawFrame10Block0084[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame10Block0084_checked

theorem rawFrame10Block0085_adjacent_checked : adjacentBlockCheck (getRawFrame 10) targetLengths[10]! (getNormalizedTarget 10) (familyProgram 10) rawFrame10Block0085=true := by decide +kernel
theorem rawFrame10Block0085_checked : blockCheck (getRawFrame 10) targetLengths[10]! (getNormalizedTarget 10) rawFrame10Block0085=true := adjacent_block_sound 10 (by decide) rawFrame10Block0085 rawFrame10Block0085_adjacent_checked
theorem rawFrame10Block0085_size_checked : (rawFrame10Block0085.size==256)=true := by decide +kernel
theorem rawFrame10Block0085_boundary_checked : decide (rawFrame10Block0084[rawFrame10Block0084.size-1]!.singletonWord < rawFrame10Block0085[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame10Block0085_checked

theorem rawFrame10Block0086_adjacent_checked : adjacentBlockCheck (getRawFrame 10) targetLengths[10]! (getNormalizedTarget 10) (familyProgram 10) rawFrame10Block0086=true := by decide +kernel
theorem rawFrame10Block0086_checked : blockCheck (getRawFrame 10) targetLengths[10]! (getNormalizedTarget 10) rawFrame10Block0086=true := adjacent_block_sound 10 (by decide) rawFrame10Block0086 rawFrame10Block0086_adjacent_checked
theorem rawFrame10Block0086_size_checked : (rawFrame10Block0086.size==256)=true := by decide +kernel
theorem rawFrame10Block0086_boundary_checked : decide (rawFrame10Block0085[rawFrame10Block0085.size-1]!.singletonWord < rawFrame10Block0086[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame10Block0086_checked

theorem rawFrame10Block0087_adjacent_checked : adjacentBlockCheck (getRawFrame 10) targetLengths[10]! (getNormalizedTarget 10) (familyProgram 10) rawFrame10Block0087=true := by decide +kernel
theorem rawFrame10Block0087_checked : blockCheck (getRawFrame 10) targetLengths[10]! (getNormalizedTarget 10) rawFrame10Block0087=true := adjacent_block_sound 10 (by decide) rawFrame10Block0087 rawFrame10Block0087_adjacent_checked
theorem rawFrame10Block0087_size_checked : (rawFrame10Block0087.size==256)=true := by decide +kernel
theorem rawFrame10Block0087_boundary_checked : decide (rawFrame10Block0086[rawFrame10Block0086.size-1]!.singletonWord < rawFrame10Block0087[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame10Block0087_checked

theorem rawFrame10Block0088_adjacent_checked : adjacentBlockCheck (getRawFrame 10) targetLengths[10]! (getNormalizedTarget 10) (familyProgram 10) rawFrame10Block0088=true := by decide +kernel
theorem rawFrame10Block0088_checked : blockCheck (getRawFrame 10) targetLengths[10]! (getNormalizedTarget 10) rawFrame10Block0088=true := adjacent_block_sound 10 (by decide) rawFrame10Block0088 rawFrame10Block0088_adjacent_checked
theorem rawFrame10Block0088_size_checked : (rawFrame10Block0088.size==256)=true := by decide +kernel
theorem rawFrame10Block0088_boundary_checked : decide (rawFrame10Block0087[rawFrame10Block0087.size-1]!.singletonWord < rawFrame10Block0088[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame10Block0088_checked

theorem rawFrame10Block0089_adjacent_checked : adjacentBlockCheck (getRawFrame 10) targetLengths[10]! (getNormalizedTarget 10) (familyProgram 10) rawFrame10Block0089=true := by decide +kernel
theorem rawFrame10Block0089_checked : blockCheck (getRawFrame 10) targetLengths[10]! (getNormalizedTarget 10) rawFrame10Block0089=true := adjacent_block_sound 10 (by decide) rawFrame10Block0089 rawFrame10Block0089_adjacent_checked
theorem rawFrame10Block0089_size_checked : (rawFrame10Block0089.size==256)=true := by decide +kernel
theorem rawFrame10Block0089_boundary_checked : decide (rawFrame10Block0088[rawFrame10Block0088.size-1]!.singletonWord < rawFrame10Block0089[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame10Block0089_checked

theorem rawFrame10Block0090_adjacent_checked : adjacentBlockCheck (getRawFrame 10) targetLengths[10]! (getNormalizedTarget 10) (familyProgram 10) rawFrame10Block0090=true := by decide +kernel
theorem rawFrame10Block0090_checked : blockCheck (getRawFrame 10) targetLengths[10]! (getNormalizedTarget 10) rawFrame10Block0090=true := adjacent_block_sound 10 (by decide) rawFrame10Block0090 rawFrame10Block0090_adjacent_checked
theorem rawFrame10Block0090_size_checked : (rawFrame10Block0090.size==256)=true := by decide +kernel
theorem rawFrame10Block0090_boundary_checked : decide (rawFrame10Block0089[rawFrame10Block0089.size-1]!.singletonWord < rawFrame10Block0090[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame10Block0090_checked

theorem rawFrame10Block0091_adjacent_checked : adjacentBlockCheck (getRawFrame 10) targetLengths[10]! (getNormalizedTarget 10) (familyProgram 10) rawFrame10Block0091=true := by decide +kernel
theorem rawFrame10Block0091_checked : blockCheck (getRawFrame 10) targetLengths[10]! (getNormalizedTarget 10) rawFrame10Block0091=true := adjacent_block_sound 10 (by decide) rawFrame10Block0091 rawFrame10Block0091_adjacent_checked
theorem rawFrame10Block0091_size_checked : (rawFrame10Block0091.size==256)=true := by decide +kernel
theorem rawFrame10Block0091_boundary_checked : decide (rawFrame10Block0090[rawFrame10Block0090.size-1]!.singletonWord < rawFrame10Block0091[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame10Block0091_checked

theorem rawFrame10Block0092_adjacent_checked : adjacentBlockCheck (getRawFrame 10) targetLengths[10]! (getNormalizedTarget 10) (familyProgram 10) rawFrame10Block0092=true := by decide +kernel
theorem rawFrame10Block0092_checked : blockCheck (getRawFrame 10) targetLengths[10]! (getNormalizedTarget 10) rawFrame10Block0092=true := adjacent_block_sound 10 (by decide) rawFrame10Block0092 rawFrame10Block0092_adjacent_checked
theorem rawFrame10Block0092_size_checked : (rawFrame10Block0092.size==256)=true := by decide +kernel
theorem rawFrame10Block0092_boundary_checked : decide (rawFrame10Block0091[rawFrame10Block0091.size-1]!.singletonWord < rawFrame10Block0092[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame10Block0092_checked

theorem rawFrame10Block0093_adjacent_checked : adjacentBlockCheck (getRawFrame 10) targetLengths[10]! (getNormalizedTarget 10) (familyProgram 10) rawFrame10Block0093=true := by decide +kernel
theorem rawFrame10Block0093_checked : blockCheck (getRawFrame 10) targetLengths[10]! (getNormalizedTarget 10) rawFrame10Block0093=true := adjacent_block_sound 10 (by decide) rawFrame10Block0093 rawFrame10Block0093_adjacent_checked
theorem rawFrame10Block0093_size_checked : (rawFrame10Block0093.size==256)=true := by decide +kernel
theorem rawFrame10Block0093_boundary_checked : decide (rawFrame10Block0092[rawFrame10Block0092.size-1]!.singletonWord < rawFrame10Block0093[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame10Block0093_checked

theorem rawFrame10Block0094_adjacent_checked : adjacentBlockCheck (getRawFrame 10) targetLengths[10]! (getNormalizedTarget 10) (familyProgram 10) rawFrame10Block0094=true := by decide +kernel
theorem rawFrame10Block0094_checked : blockCheck (getRawFrame 10) targetLengths[10]! (getNormalizedTarget 10) rawFrame10Block0094=true := adjacent_block_sound 10 (by decide) rawFrame10Block0094 rawFrame10Block0094_adjacent_checked
theorem rawFrame10Block0094_size_checked : (rawFrame10Block0094.size==256)=true := by decide +kernel
theorem rawFrame10Block0094_boundary_checked : decide (rawFrame10Block0093[rawFrame10Block0093.size-1]!.singletonWord < rawFrame10Block0094[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame10Block0094_checked

theorem rawFrame10Block0095_adjacent_checked : adjacentBlockCheck (getRawFrame 10) targetLengths[10]! (getNormalizedTarget 10) (familyProgram 10) rawFrame10Block0095=true := by decide +kernel
theorem rawFrame10Block0095_checked : blockCheck (getRawFrame 10) targetLengths[10]! (getNormalizedTarget 10) rawFrame10Block0095=true := adjacent_block_sound 10 (by decide) rawFrame10Block0095 rawFrame10Block0095_adjacent_checked
theorem rawFrame10Block0095_size_checked : (rawFrame10Block0095.size==256)=true := by decide +kernel
theorem rawFrame10Block0095_boundary_checked : decide (rawFrame10Block0094[rawFrame10Block0094.size-1]!.singletonWord < rawFrame10Block0095[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame10Block0095_checked

end TanukiP62.RawSyndromeCover.CertificateData
