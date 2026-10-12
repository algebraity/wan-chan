import P_6_2.output_graph_raw_syndrome_cover_verification.Frame00Part158
import P_6_2.output_graph_raw_syndrome_cover_verification.Frames
import P_6_2.output_graph_raw_syndrome_cover_verification.NormalizedTargets
import P_6_2.output_graph_raw_syndrome_cover_verification.Checks
import P_6_2.output_graph_raw_syndrome_cover_verification.AdjacentListEvaluation
import P_6_2.output_graph_raw_syndrome_cover_verification.Frame00Part157
namespace TanukiP62.RawSyndromeCover.CertificateData
open CoordinateSwapEvaluation
set_option maxHeartbeats 0
set_option maxRecDepth 100000

theorem rawFrame00Block5056_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block5056=true := by decide +kernel
theorem rawFrame00Block5056_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block5056=true := adjacent_block_sound 0 (by decide) rawFrame00Block5056 rawFrame00Block5056_adjacent_checked
theorem rawFrame00Block5056_size_checked : (rawFrame00Block5056.size==256)=true := by decide +kernel
theorem rawFrame00Block5056_boundary_checked : decide (rawFrame00Block5055[rawFrame00Block5055.size-1]!.singletonWord < rawFrame00Block5056[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block5056_checked

theorem rawFrame00Block5057_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block5057=true := by decide +kernel
theorem rawFrame00Block5057_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block5057=true := adjacent_block_sound 0 (by decide) rawFrame00Block5057 rawFrame00Block5057_adjacent_checked
theorem rawFrame00Block5057_size_checked : (rawFrame00Block5057.size==256)=true := by decide +kernel
theorem rawFrame00Block5057_boundary_checked : decide (rawFrame00Block5056[rawFrame00Block5056.size-1]!.singletonWord < rawFrame00Block5057[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block5057_checked

theorem rawFrame00Block5058_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block5058=true := by decide +kernel
theorem rawFrame00Block5058_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block5058=true := adjacent_block_sound 0 (by decide) rawFrame00Block5058 rawFrame00Block5058_adjacent_checked
theorem rawFrame00Block5058_size_checked : (rawFrame00Block5058.size==256)=true := by decide +kernel
theorem rawFrame00Block5058_boundary_checked : decide (rawFrame00Block5057[rawFrame00Block5057.size-1]!.singletonWord < rawFrame00Block5058[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block5058_checked

theorem rawFrame00Block5059_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block5059=true := by decide +kernel
theorem rawFrame00Block5059_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block5059=true := adjacent_block_sound 0 (by decide) rawFrame00Block5059 rawFrame00Block5059_adjacent_checked
theorem rawFrame00Block5059_size_checked : (rawFrame00Block5059.size==256)=true := by decide +kernel
theorem rawFrame00Block5059_boundary_checked : decide (rawFrame00Block5058[rawFrame00Block5058.size-1]!.singletonWord < rawFrame00Block5059[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block5059_checked

theorem rawFrame00Block5060_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block5060=true := by decide +kernel
theorem rawFrame00Block5060_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block5060=true := adjacent_block_sound 0 (by decide) rawFrame00Block5060 rawFrame00Block5060_adjacent_checked
theorem rawFrame00Block5060_size_checked : (rawFrame00Block5060.size==256)=true := by decide +kernel
theorem rawFrame00Block5060_boundary_checked : decide (rawFrame00Block5059[rawFrame00Block5059.size-1]!.singletonWord < rawFrame00Block5060[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block5060_checked

theorem rawFrame00Block5061_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block5061=true := by decide +kernel
theorem rawFrame00Block5061_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block5061=true := adjacent_block_sound 0 (by decide) rawFrame00Block5061 rawFrame00Block5061_adjacent_checked
theorem rawFrame00Block5061_size_checked : (rawFrame00Block5061.size==256)=true := by decide +kernel
theorem rawFrame00Block5061_boundary_checked : decide (rawFrame00Block5060[rawFrame00Block5060.size-1]!.singletonWord < rawFrame00Block5061[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block5061_checked

theorem rawFrame00Block5062_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block5062=true := by decide +kernel
theorem rawFrame00Block5062_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block5062=true := adjacent_block_sound 0 (by decide) rawFrame00Block5062 rawFrame00Block5062_adjacent_checked
theorem rawFrame00Block5062_size_checked : (rawFrame00Block5062.size==256)=true := by decide +kernel
theorem rawFrame00Block5062_boundary_checked : decide (rawFrame00Block5061[rawFrame00Block5061.size-1]!.singletonWord < rawFrame00Block5062[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block5062_checked

theorem rawFrame00Block5063_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block5063=true := by decide +kernel
theorem rawFrame00Block5063_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block5063=true := adjacent_block_sound 0 (by decide) rawFrame00Block5063 rawFrame00Block5063_adjacent_checked
theorem rawFrame00Block5063_size_checked : (rawFrame00Block5063.size==256)=true := by decide +kernel
theorem rawFrame00Block5063_boundary_checked : decide (rawFrame00Block5062[rawFrame00Block5062.size-1]!.singletonWord < rawFrame00Block5063[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block5063_checked

theorem rawFrame00Block5064_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block5064=true := by decide +kernel
theorem rawFrame00Block5064_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block5064=true := adjacent_block_sound 0 (by decide) rawFrame00Block5064 rawFrame00Block5064_adjacent_checked
theorem rawFrame00Block5064_size_checked : (rawFrame00Block5064.size==256)=true := by decide +kernel
theorem rawFrame00Block5064_boundary_checked : decide (rawFrame00Block5063[rawFrame00Block5063.size-1]!.singletonWord < rawFrame00Block5064[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block5064_checked

theorem rawFrame00Block5065_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block5065=true := by decide +kernel
theorem rawFrame00Block5065_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block5065=true := adjacent_block_sound 0 (by decide) rawFrame00Block5065 rawFrame00Block5065_adjacent_checked
theorem rawFrame00Block5065_size_checked : (rawFrame00Block5065.size==256)=true := by decide +kernel
theorem rawFrame00Block5065_boundary_checked : decide (rawFrame00Block5064[rawFrame00Block5064.size-1]!.singletonWord < rawFrame00Block5065[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block5065_checked

theorem rawFrame00Block5066_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block5066=true := by decide +kernel
theorem rawFrame00Block5066_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block5066=true := adjacent_block_sound 0 (by decide) rawFrame00Block5066 rawFrame00Block5066_adjacent_checked
theorem rawFrame00Block5066_size_checked : (rawFrame00Block5066.size==256)=true := by decide +kernel
theorem rawFrame00Block5066_boundary_checked : decide (rawFrame00Block5065[rawFrame00Block5065.size-1]!.singletonWord < rawFrame00Block5066[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block5066_checked

theorem rawFrame00Block5067_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block5067=true := by decide +kernel
theorem rawFrame00Block5067_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block5067=true := adjacent_block_sound 0 (by decide) rawFrame00Block5067 rawFrame00Block5067_adjacent_checked
theorem rawFrame00Block5067_size_checked : (rawFrame00Block5067.size==256)=true := by decide +kernel
theorem rawFrame00Block5067_boundary_checked : decide (rawFrame00Block5066[rawFrame00Block5066.size-1]!.singletonWord < rawFrame00Block5067[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block5067_checked

theorem rawFrame00Block5068_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block5068=true := by decide +kernel
theorem rawFrame00Block5068_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block5068=true := adjacent_block_sound 0 (by decide) rawFrame00Block5068 rawFrame00Block5068_adjacent_checked
theorem rawFrame00Block5068_size_checked : (rawFrame00Block5068.size==256)=true := by decide +kernel
theorem rawFrame00Block5068_boundary_checked : decide (rawFrame00Block5067[rawFrame00Block5067.size-1]!.singletonWord < rawFrame00Block5068[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block5068_checked

theorem rawFrame00Block5069_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block5069=true := by decide +kernel
theorem rawFrame00Block5069_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block5069=true := adjacent_block_sound 0 (by decide) rawFrame00Block5069 rawFrame00Block5069_adjacent_checked
theorem rawFrame00Block5069_size_checked : (rawFrame00Block5069.size==256)=true := by decide +kernel
theorem rawFrame00Block5069_boundary_checked : decide (rawFrame00Block5068[rawFrame00Block5068.size-1]!.singletonWord < rawFrame00Block5069[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block5069_checked

theorem rawFrame00Block5070_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block5070=true := by decide +kernel
theorem rawFrame00Block5070_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block5070=true := adjacent_block_sound 0 (by decide) rawFrame00Block5070 rawFrame00Block5070_adjacent_checked
theorem rawFrame00Block5070_size_checked : (rawFrame00Block5070.size==256)=true := by decide +kernel
theorem rawFrame00Block5070_boundary_checked : decide (rawFrame00Block5069[rawFrame00Block5069.size-1]!.singletonWord < rawFrame00Block5070[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block5070_checked

theorem rawFrame00Block5071_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block5071=true := by decide +kernel
theorem rawFrame00Block5071_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block5071=true := adjacent_block_sound 0 (by decide) rawFrame00Block5071 rawFrame00Block5071_adjacent_checked
theorem rawFrame00Block5071_size_checked : (rawFrame00Block5071.size==256)=true := by decide +kernel
theorem rawFrame00Block5071_boundary_checked : decide (rawFrame00Block5070[rawFrame00Block5070.size-1]!.singletonWord < rawFrame00Block5071[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block5071_checked

theorem rawFrame00Block5072_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block5072=true := by decide +kernel
theorem rawFrame00Block5072_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block5072=true := adjacent_block_sound 0 (by decide) rawFrame00Block5072 rawFrame00Block5072_adjacent_checked
theorem rawFrame00Block5072_size_checked : (rawFrame00Block5072.size==256)=true := by decide +kernel
theorem rawFrame00Block5072_boundary_checked : decide (rawFrame00Block5071[rawFrame00Block5071.size-1]!.singletonWord < rawFrame00Block5072[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block5072_checked

theorem rawFrame00Block5073_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block5073=true := by decide +kernel
theorem rawFrame00Block5073_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block5073=true := adjacent_block_sound 0 (by decide) rawFrame00Block5073 rawFrame00Block5073_adjacent_checked
theorem rawFrame00Block5073_size_checked : (rawFrame00Block5073.size==256)=true := by decide +kernel
theorem rawFrame00Block5073_boundary_checked : decide (rawFrame00Block5072[rawFrame00Block5072.size-1]!.singletonWord < rawFrame00Block5073[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block5073_checked

theorem rawFrame00Block5074_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block5074=true := by decide +kernel
theorem rawFrame00Block5074_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block5074=true := adjacent_block_sound 0 (by decide) rawFrame00Block5074 rawFrame00Block5074_adjacent_checked
theorem rawFrame00Block5074_size_checked : (rawFrame00Block5074.size==256)=true := by decide +kernel
theorem rawFrame00Block5074_boundary_checked : decide (rawFrame00Block5073[rawFrame00Block5073.size-1]!.singletonWord < rawFrame00Block5074[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block5074_checked

theorem rawFrame00Block5075_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block5075=true := by decide +kernel
theorem rawFrame00Block5075_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block5075=true := adjacent_block_sound 0 (by decide) rawFrame00Block5075 rawFrame00Block5075_adjacent_checked
theorem rawFrame00Block5075_size_checked : (rawFrame00Block5075.size==256)=true := by decide +kernel
theorem rawFrame00Block5075_boundary_checked : decide (rawFrame00Block5074[rawFrame00Block5074.size-1]!.singletonWord < rawFrame00Block5075[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block5075_checked

theorem rawFrame00Block5076_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block5076=true := by decide +kernel
theorem rawFrame00Block5076_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block5076=true := adjacent_block_sound 0 (by decide) rawFrame00Block5076 rawFrame00Block5076_adjacent_checked
theorem rawFrame00Block5076_size_checked : (rawFrame00Block5076.size==256)=true := by decide +kernel
theorem rawFrame00Block5076_boundary_checked : decide (rawFrame00Block5075[rawFrame00Block5075.size-1]!.singletonWord < rawFrame00Block5076[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block5076_checked

theorem rawFrame00Block5077_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block5077=true := by decide +kernel
theorem rawFrame00Block5077_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block5077=true := adjacent_block_sound 0 (by decide) rawFrame00Block5077 rawFrame00Block5077_adjacent_checked
theorem rawFrame00Block5077_size_checked : (rawFrame00Block5077.size==256)=true := by decide +kernel
theorem rawFrame00Block5077_boundary_checked : decide (rawFrame00Block5076[rawFrame00Block5076.size-1]!.singletonWord < rawFrame00Block5077[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block5077_checked

theorem rawFrame00Block5078_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block5078=true := by decide +kernel
theorem rawFrame00Block5078_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block5078=true := adjacent_block_sound 0 (by decide) rawFrame00Block5078 rawFrame00Block5078_adjacent_checked
theorem rawFrame00Block5078_size_checked : (rawFrame00Block5078.size==256)=true := by decide +kernel
theorem rawFrame00Block5078_boundary_checked : decide (rawFrame00Block5077[rawFrame00Block5077.size-1]!.singletonWord < rawFrame00Block5078[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block5078_checked

theorem rawFrame00Block5079_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block5079=true := by decide +kernel
theorem rawFrame00Block5079_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block5079=true := adjacent_block_sound 0 (by decide) rawFrame00Block5079 rawFrame00Block5079_adjacent_checked
theorem rawFrame00Block5079_size_checked : (rawFrame00Block5079.size==256)=true := by decide +kernel
theorem rawFrame00Block5079_boundary_checked : decide (rawFrame00Block5078[rawFrame00Block5078.size-1]!.singletonWord < rawFrame00Block5079[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block5079_checked

theorem rawFrame00Block5080_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block5080=true := by decide +kernel
theorem rawFrame00Block5080_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block5080=true := adjacent_block_sound 0 (by decide) rawFrame00Block5080 rawFrame00Block5080_adjacent_checked
theorem rawFrame00Block5080_size_checked : (rawFrame00Block5080.size==256)=true := by decide +kernel
theorem rawFrame00Block5080_boundary_checked : decide (rawFrame00Block5079[rawFrame00Block5079.size-1]!.singletonWord < rawFrame00Block5080[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block5080_checked

theorem rawFrame00Block5081_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block5081=true := by decide +kernel
theorem rawFrame00Block5081_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block5081=true := adjacent_block_sound 0 (by decide) rawFrame00Block5081 rawFrame00Block5081_adjacent_checked
theorem rawFrame00Block5081_size_checked : (rawFrame00Block5081.size==256)=true := by decide +kernel
theorem rawFrame00Block5081_boundary_checked : decide (rawFrame00Block5080[rawFrame00Block5080.size-1]!.singletonWord < rawFrame00Block5081[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block5081_checked

theorem rawFrame00Block5082_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block5082=true := by decide +kernel
theorem rawFrame00Block5082_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block5082=true := adjacent_block_sound 0 (by decide) rawFrame00Block5082 rawFrame00Block5082_adjacent_checked
theorem rawFrame00Block5082_size_checked : (rawFrame00Block5082.size==256)=true := by decide +kernel
theorem rawFrame00Block5082_boundary_checked : decide (rawFrame00Block5081[rawFrame00Block5081.size-1]!.singletonWord < rawFrame00Block5082[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block5082_checked

theorem rawFrame00Block5083_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block5083=true := by decide +kernel
theorem rawFrame00Block5083_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block5083=true := adjacent_block_sound 0 (by decide) rawFrame00Block5083 rawFrame00Block5083_adjacent_checked
theorem rawFrame00Block5083_size_checked : (rawFrame00Block5083.size==256)=true := by decide +kernel
theorem rawFrame00Block5083_boundary_checked : decide (rawFrame00Block5082[rawFrame00Block5082.size-1]!.singletonWord < rawFrame00Block5083[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block5083_checked

theorem rawFrame00Block5084_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block5084=true := by decide +kernel
theorem rawFrame00Block5084_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block5084=true := adjacent_block_sound 0 (by decide) rawFrame00Block5084 rawFrame00Block5084_adjacent_checked
theorem rawFrame00Block5084_size_checked : (rawFrame00Block5084.size==256)=true := by decide +kernel
theorem rawFrame00Block5084_boundary_checked : decide (rawFrame00Block5083[rawFrame00Block5083.size-1]!.singletonWord < rawFrame00Block5084[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block5084_checked

theorem rawFrame00Block5085_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block5085=true := by decide +kernel
theorem rawFrame00Block5085_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block5085=true := adjacent_block_sound 0 (by decide) rawFrame00Block5085 rawFrame00Block5085_adjacent_checked
theorem rawFrame00Block5085_size_checked : (rawFrame00Block5085.size==256)=true := by decide +kernel
theorem rawFrame00Block5085_boundary_checked : decide (rawFrame00Block5084[rawFrame00Block5084.size-1]!.singletonWord < rawFrame00Block5085[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block5085_checked

theorem rawFrame00Block5086_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block5086=true := by decide +kernel
theorem rawFrame00Block5086_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block5086=true := adjacent_block_sound 0 (by decide) rawFrame00Block5086 rawFrame00Block5086_adjacent_checked
theorem rawFrame00Block5086_size_checked : (rawFrame00Block5086.size==256)=true := by decide +kernel
theorem rawFrame00Block5086_boundary_checked : decide (rawFrame00Block5085[rawFrame00Block5085.size-1]!.singletonWord < rawFrame00Block5086[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block5086_checked

theorem rawFrame00Block5087_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block5087=true := by decide +kernel
theorem rawFrame00Block5087_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block5087=true := adjacent_block_sound 0 (by decide) rawFrame00Block5087 rawFrame00Block5087_adjacent_checked
theorem rawFrame00Block5087_size_checked : (rawFrame00Block5087.size==256)=true := by decide +kernel
theorem rawFrame00Block5087_boundary_checked : decide (rawFrame00Block5086[rawFrame00Block5086.size-1]!.singletonWord < rawFrame00Block5087[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block5087_checked

end TanukiP62.RawSyndromeCover.CertificateData
