import P_6_2.output_graph_raw_syndrome_cover_verification.Frame00Part159
import P_6_2.output_graph_raw_syndrome_cover_verification.Frames
import P_6_2.output_graph_raw_syndrome_cover_verification.NormalizedTargets
import P_6_2.output_graph_raw_syndrome_cover_verification.Checks
import P_6_2.output_graph_raw_syndrome_cover_verification.AdjacentListEvaluation
import P_6_2.output_graph_raw_syndrome_cover_verification.Frame00Part158
namespace TanukiP62.RawSyndromeCover.CertificateData
open CoordinateSwapEvaluation
set_option maxHeartbeats 0
set_option maxRecDepth 100000

theorem rawFrame00Block5088_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block5088=true := by decide +kernel
theorem rawFrame00Block5088_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block5088=true := adjacent_block_sound 0 (by decide) rawFrame00Block5088 rawFrame00Block5088_adjacent_checked
theorem rawFrame00Block5088_size_checked : (rawFrame00Block5088.size==256)=true := by decide +kernel
theorem rawFrame00Block5088_boundary_checked : decide (rawFrame00Block5087[rawFrame00Block5087.size-1]!.singletonWord < rawFrame00Block5088[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block5088_checked

theorem rawFrame00Block5089_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block5089=true := by decide +kernel
theorem rawFrame00Block5089_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block5089=true := adjacent_block_sound 0 (by decide) rawFrame00Block5089 rawFrame00Block5089_adjacent_checked
theorem rawFrame00Block5089_size_checked : (rawFrame00Block5089.size==256)=true := by decide +kernel
theorem rawFrame00Block5089_boundary_checked : decide (rawFrame00Block5088[rawFrame00Block5088.size-1]!.singletonWord < rawFrame00Block5089[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block5089_checked

theorem rawFrame00Block5090_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block5090=true := by decide +kernel
theorem rawFrame00Block5090_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block5090=true := adjacent_block_sound 0 (by decide) rawFrame00Block5090 rawFrame00Block5090_adjacent_checked
theorem rawFrame00Block5090_size_checked : (rawFrame00Block5090.size==256)=true := by decide +kernel
theorem rawFrame00Block5090_boundary_checked : decide (rawFrame00Block5089[rawFrame00Block5089.size-1]!.singletonWord < rawFrame00Block5090[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block5090_checked

theorem rawFrame00Block5091_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block5091=true := by decide +kernel
theorem rawFrame00Block5091_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block5091=true := adjacent_block_sound 0 (by decide) rawFrame00Block5091 rawFrame00Block5091_adjacent_checked
theorem rawFrame00Block5091_size_checked : (rawFrame00Block5091.size==256)=true := by decide +kernel
theorem rawFrame00Block5091_boundary_checked : decide (rawFrame00Block5090[rawFrame00Block5090.size-1]!.singletonWord < rawFrame00Block5091[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block5091_checked

theorem rawFrame00Block5092_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block5092=true := by decide +kernel
theorem rawFrame00Block5092_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block5092=true := adjacent_block_sound 0 (by decide) rawFrame00Block5092 rawFrame00Block5092_adjacent_checked
theorem rawFrame00Block5092_size_checked : (rawFrame00Block5092.size==256)=true := by decide +kernel
theorem rawFrame00Block5092_boundary_checked : decide (rawFrame00Block5091[rawFrame00Block5091.size-1]!.singletonWord < rawFrame00Block5092[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block5092_checked

theorem rawFrame00Block5093_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block5093=true := by decide +kernel
theorem rawFrame00Block5093_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block5093=true := adjacent_block_sound 0 (by decide) rawFrame00Block5093 rawFrame00Block5093_adjacent_checked
theorem rawFrame00Block5093_size_checked : (rawFrame00Block5093.size==256)=true := by decide +kernel
theorem rawFrame00Block5093_boundary_checked : decide (rawFrame00Block5092[rawFrame00Block5092.size-1]!.singletonWord < rawFrame00Block5093[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block5093_checked

theorem rawFrame00Block5094_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block5094=true := by decide +kernel
theorem rawFrame00Block5094_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block5094=true := adjacent_block_sound 0 (by decide) rawFrame00Block5094 rawFrame00Block5094_adjacent_checked
theorem rawFrame00Block5094_size_checked : (rawFrame00Block5094.size==256)=true := by decide +kernel
theorem rawFrame00Block5094_boundary_checked : decide (rawFrame00Block5093[rawFrame00Block5093.size-1]!.singletonWord < rawFrame00Block5094[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block5094_checked

theorem rawFrame00Block5095_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block5095=true := by decide +kernel
theorem rawFrame00Block5095_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block5095=true := adjacent_block_sound 0 (by decide) rawFrame00Block5095 rawFrame00Block5095_adjacent_checked
theorem rawFrame00Block5095_size_checked : (rawFrame00Block5095.size==256)=true := by decide +kernel
theorem rawFrame00Block5095_boundary_checked : decide (rawFrame00Block5094[rawFrame00Block5094.size-1]!.singletonWord < rawFrame00Block5095[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block5095_checked

theorem rawFrame00Block5096_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block5096=true := by decide +kernel
theorem rawFrame00Block5096_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block5096=true := adjacent_block_sound 0 (by decide) rawFrame00Block5096 rawFrame00Block5096_adjacent_checked
theorem rawFrame00Block5096_size_checked : (rawFrame00Block5096.size==256)=true := by decide +kernel
theorem rawFrame00Block5096_boundary_checked : decide (rawFrame00Block5095[rawFrame00Block5095.size-1]!.singletonWord < rawFrame00Block5096[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block5096_checked

theorem rawFrame00Block5097_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block5097=true := by decide +kernel
theorem rawFrame00Block5097_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block5097=true := adjacent_block_sound 0 (by decide) rawFrame00Block5097 rawFrame00Block5097_adjacent_checked
theorem rawFrame00Block5097_size_checked : (rawFrame00Block5097.size==256)=true := by decide +kernel
theorem rawFrame00Block5097_boundary_checked : decide (rawFrame00Block5096[rawFrame00Block5096.size-1]!.singletonWord < rawFrame00Block5097[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block5097_checked

theorem rawFrame00Block5098_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block5098=true := by decide +kernel
theorem rawFrame00Block5098_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block5098=true := adjacent_block_sound 0 (by decide) rawFrame00Block5098 rawFrame00Block5098_adjacent_checked
theorem rawFrame00Block5098_size_checked : (rawFrame00Block5098.size==256)=true := by decide +kernel
theorem rawFrame00Block5098_boundary_checked : decide (rawFrame00Block5097[rawFrame00Block5097.size-1]!.singletonWord < rawFrame00Block5098[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block5098_checked

theorem rawFrame00Block5099_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block5099=true := by decide +kernel
theorem rawFrame00Block5099_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block5099=true := adjacent_block_sound 0 (by decide) rawFrame00Block5099 rawFrame00Block5099_adjacent_checked
theorem rawFrame00Block5099_size_checked : (rawFrame00Block5099.size==256)=true := by decide +kernel
theorem rawFrame00Block5099_boundary_checked : decide (rawFrame00Block5098[rawFrame00Block5098.size-1]!.singletonWord < rawFrame00Block5099[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block5099_checked

theorem rawFrame00Block5100_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block5100=true := by decide +kernel
theorem rawFrame00Block5100_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block5100=true := adjacent_block_sound 0 (by decide) rawFrame00Block5100 rawFrame00Block5100_adjacent_checked
theorem rawFrame00Block5100_size_checked : (rawFrame00Block5100.size==256)=true := by decide +kernel
theorem rawFrame00Block5100_boundary_checked : decide (rawFrame00Block5099[rawFrame00Block5099.size-1]!.singletonWord < rawFrame00Block5100[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block5100_checked

theorem rawFrame00Block5101_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block5101=true := by decide +kernel
theorem rawFrame00Block5101_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block5101=true := adjacent_block_sound 0 (by decide) rawFrame00Block5101 rawFrame00Block5101_adjacent_checked
theorem rawFrame00Block5101_size_checked : (rawFrame00Block5101.size==256)=true := by decide +kernel
theorem rawFrame00Block5101_boundary_checked : decide (rawFrame00Block5100[rawFrame00Block5100.size-1]!.singletonWord < rawFrame00Block5101[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block5101_checked

theorem rawFrame00Block5102_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block5102=true := by decide +kernel
theorem rawFrame00Block5102_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block5102=true := adjacent_block_sound 0 (by decide) rawFrame00Block5102 rawFrame00Block5102_adjacent_checked
theorem rawFrame00Block5102_size_checked : (rawFrame00Block5102.size==256)=true := by decide +kernel
theorem rawFrame00Block5102_boundary_checked : decide (rawFrame00Block5101[rawFrame00Block5101.size-1]!.singletonWord < rawFrame00Block5102[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block5102_checked

theorem rawFrame00Block5103_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block5103=true := by decide +kernel
theorem rawFrame00Block5103_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block5103=true := adjacent_block_sound 0 (by decide) rawFrame00Block5103 rawFrame00Block5103_adjacent_checked
theorem rawFrame00Block5103_size_checked : (rawFrame00Block5103.size==256)=true := by decide +kernel
theorem rawFrame00Block5103_boundary_checked : decide (rawFrame00Block5102[rawFrame00Block5102.size-1]!.singletonWord < rawFrame00Block5103[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block5103_checked

theorem rawFrame00Block5104_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block5104=true := by decide +kernel
theorem rawFrame00Block5104_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block5104=true := adjacent_block_sound 0 (by decide) rawFrame00Block5104 rawFrame00Block5104_adjacent_checked
theorem rawFrame00Block5104_size_checked : (rawFrame00Block5104.size==256)=true := by decide +kernel
theorem rawFrame00Block5104_boundary_checked : decide (rawFrame00Block5103[rawFrame00Block5103.size-1]!.singletonWord < rawFrame00Block5104[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block5104_checked

theorem rawFrame00Block5105_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block5105=true := by decide +kernel
theorem rawFrame00Block5105_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block5105=true := adjacent_block_sound 0 (by decide) rawFrame00Block5105 rawFrame00Block5105_adjacent_checked
theorem rawFrame00Block5105_size_checked : (rawFrame00Block5105.size==256)=true := by decide +kernel
theorem rawFrame00Block5105_boundary_checked : decide (rawFrame00Block5104[rawFrame00Block5104.size-1]!.singletonWord < rawFrame00Block5105[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block5105_checked

theorem rawFrame00Block5106_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block5106=true := by decide +kernel
theorem rawFrame00Block5106_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block5106=true := adjacent_block_sound 0 (by decide) rawFrame00Block5106 rawFrame00Block5106_adjacent_checked
theorem rawFrame00Block5106_size_checked : (rawFrame00Block5106.size==256)=true := by decide +kernel
theorem rawFrame00Block5106_boundary_checked : decide (rawFrame00Block5105[rawFrame00Block5105.size-1]!.singletonWord < rawFrame00Block5106[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block5106_checked

theorem rawFrame00Block5107_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block5107=true := by decide +kernel
theorem rawFrame00Block5107_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block5107=true := adjacent_block_sound 0 (by decide) rawFrame00Block5107 rawFrame00Block5107_adjacent_checked
theorem rawFrame00Block5107_size_checked : (rawFrame00Block5107.size==256)=true := by decide +kernel
theorem rawFrame00Block5107_boundary_checked : decide (rawFrame00Block5106[rawFrame00Block5106.size-1]!.singletonWord < rawFrame00Block5107[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block5107_checked

theorem rawFrame00Block5108_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block5108=true := by decide +kernel
theorem rawFrame00Block5108_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block5108=true := adjacent_block_sound 0 (by decide) rawFrame00Block5108 rawFrame00Block5108_adjacent_checked
theorem rawFrame00Block5108_size_checked : (rawFrame00Block5108.size==256)=true := by decide +kernel
theorem rawFrame00Block5108_boundary_checked : decide (rawFrame00Block5107[rawFrame00Block5107.size-1]!.singletonWord < rawFrame00Block5108[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block5108_checked

theorem rawFrame00Block5109_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block5109=true := by decide +kernel
theorem rawFrame00Block5109_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block5109=true := adjacent_block_sound 0 (by decide) rawFrame00Block5109 rawFrame00Block5109_adjacent_checked
theorem rawFrame00Block5109_size_checked : (rawFrame00Block5109.size==256)=true := by decide +kernel
theorem rawFrame00Block5109_boundary_checked : decide (rawFrame00Block5108[rawFrame00Block5108.size-1]!.singletonWord < rawFrame00Block5109[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block5109_checked

theorem rawFrame00Block5110_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block5110=true := by decide +kernel
theorem rawFrame00Block5110_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block5110=true := adjacent_block_sound 0 (by decide) rawFrame00Block5110 rawFrame00Block5110_adjacent_checked
theorem rawFrame00Block5110_size_checked : (rawFrame00Block5110.size==256)=true := by decide +kernel
theorem rawFrame00Block5110_boundary_checked : decide (rawFrame00Block5109[rawFrame00Block5109.size-1]!.singletonWord < rawFrame00Block5110[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block5110_checked

theorem rawFrame00Block5111_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block5111=true := by decide +kernel
theorem rawFrame00Block5111_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block5111=true := adjacent_block_sound 0 (by decide) rawFrame00Block5111 rawFrame00Block5111_adjacent_checked
theorem rawFrame00Block5111_size_checked : (rawFrame00Block5111.size==256)=true := by decide +kernel
theorem rawFrame00Block5111_boundary_checked : decide (rawFrame00Block5110[rawFrame00Block5110.size-1]!.singletonWord < rawFrame00Block5111[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block5111_checked

theorem rawFrame00Block5112_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block5112=true := by decide +kernel
theorem rawFrame00Block5112_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block5112=true := adjacent_block_sound 0 (by decide) rawFrame00Block5112 rawFrame00Block5112_adjacent_checked
theorem rawFrame00Block5112_size_checked : (rawFrame00Block5112.size==256)=true := by decide +kernel
theorem rawFrame00Block5112_boundary_checked : decide (rawFrame00Block5111[rawFrame00Block5111.size-1]!.singletonWord < rawFrame00Block5112[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block5112_checked

theorem rawFrame00Block5113_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block5113=true := by decide +kernel
theorem rawFrame00Block5113_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block5113=true := adjacent_block_sound 0 (by decide) rawFrame00Block5113 rawFrame00Block5113_adjacent_checked
theorem rawFrame00Block5113_size_checked : (rawFrame00Block5113.size==256)=true := by decide +kernel
theorem rawFrame00Block5113_boundary_checked : decide (rawFrame00Block5112[rawFrame00Block5112.size-1]!.singletonWord < rawFrame00Block5113[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block5113_checked

theorem rawFrame00Block5114_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block5114=true := by decide +kernel
theorem rawFrame00Block5114_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block5114=true := adjacent_block_sound 0 (by decide) rawFrame00Block5114 rawFrame00Block5114_adjacent_checked
theorem rawFrame00Block5114_size_checked : (rawFrame00Block5114.size==256)=true := by decide +kernel
theorem rawFrame00Block5114_boundary_checked : decide (rawFrame00Block5113[rawFrame00Block5113.size-1]!.singletonWord < rawFrame00Block5114[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block5114_checked

theorem rawFrame00Block5115_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block5115=true := by decide +kernel
theorem rawFrame00Block5115_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block5115=true := adjacent_block_sound 0 (by decide) rawFrame00Block5115 rawFrame00Block5115_adjacent_checked
theorem rawFrame00Block5115_size_checked : (rawFrame00Block5115.size==256)=true := by decide +kernel
theorem rawFrame00Block5115_boundary_checked : decide (rawFrame00Block5114[rawFrame00Block5114.size-1]!.singletonWord < rawFrame00Block5115[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block5115_checked

theorem rawFrame00Block5116_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block5116=true := by decide +kernel
theorem rawFrame00Block5116_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block5116=true := adjacent_block_sound 0 (by decide) rawFrame00Block5116 rawFrame00Block5116_adjacent_checked
theorem rawFrame00Block5116_size_checked : (rawFrame00Block5116.size==256)=true := by decide +kernel
theorem rawFrame00Block5116_boundary_checked : decide (rawFrame00Block5115[rawFrame00Block5115.size-1]!.singletonWord < rawFrame00Block5116[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block5116_checked

theorem rawFrame00Block5117_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block5117=true := by decide +kernel
theorem rawFrame00Block5117_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block5117=true := adjacent_block_sound 0 (by decide) rawFrame00Block5117 rawFrame00Block5117_adjacent_checked
theorem rawFrame00Block5117_size_checked : (rawFrame00Block5117.size==256)=true := by decide +kernel
theorem rawFrame00Block5117_boundary_checked : decide (rawFrame00Block5116[rawFrame00Block5116.size-1]!.singletonWord < rawFrame00Block5117[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block5117_checked

theorem rawFrame00Block5118_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block5118=true := by decide +kernel
theorem rawFrame00Block5118_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block5118=true := adjacent_block_sound 0 (by decide) rawFrame00Block5118 rawFrame00Block5118_adjacent_checked
theorem rawFrame00Block5118_size_checked : (rawFrame00Block5118.size==256)=true := by decide +kernel
theorem rawFrame00Block5118_boundary_checked : decide (rawFrame00Block5117[rawFrame00Block5117.size-1]!.singletonWord < rawFrame00Block5118[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block5118_checked

theorem rawFrame00Block5119_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block5119=true := by decide +kernel
theorem rawFrame00Block5119_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block5119=true := adjacent_block_sound 0 (by decide) rawFrame00Block5119 rawFrame00Block5119_adjacent_checked
theorem rawFrame00Block5119_size_checked : (rawFrame00Block5119.size==256)=true := by decide +kernel
theorem rawFrame00Block5119_boundary_checked : decide (rawFrame00Block5118[rawFrame00Block5118.size-1]!.singletonWord < rawFrame00Block5119[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block5119_checked

end TanukiP62.RawSyndromeCover.CertificateData
