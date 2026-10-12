import P_6_2.output_graph_raw_syndrome_cover_verification.Frame10Part003
import P_6_2.output_graph_raw_syndrome_cover_verification.Frames
import P_6_2.output_graph_raw_syndrome_cover_verification.NormalizedTargets
import P_6_2.output_graph_raw_syndrome_cover_verification.Checks
import P_6_2.output_graph_raw_syndrome_cover_verification.AdjacentListEvaluation
import P_6_2.output_graph_raw_syndrome_cover_verification.Frame10Part002
namespace TanukiP62.RawSyndromeCover.CertificateData
open CoordinateSwapEvaluation
set_option maxHeartbeats 0
set_option maxRecDepth 100000

theorem rawFrame10Block0096_adjacent_checked : adjacentBlockCheck (getRawFrame 10) targetLengths[10]! (getNormalizedTarget 10) (familyProgram 10) rawFrame10Block0096=true := by decide +kernel
theorem rawFrame10Block0096_checked : blockCheck (getRawFrame 10) targetLengths[10]! (getNormalizedTarget 10) rawFrame10Block0096=true := adjacent_block_sound 10 (by decide) rawFrame10Block0096 rawFrame10Block0096_adjacent_checked
theorem rawFrame10Block0096_size_checked : (rawFrame10Block0096.size==256)=true := by decide +kernel
theorem rawFrame10Block0096_boundary_checked : decide (rawFrame10Block0095[rawFrame10Block0095.size-1]!.singletonWord < rawFrame10Block0096[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame10Block0096_checked

theorem rawFrame10Block0097_adjacent_checked : adjacentBlockCheck (getRawFrame 10) targetLengths[10]! (getNormalizedTarget 10) (familyProgram 10) rawFrame10Block0097=true := by decide +kernel
theorem rawFrame10Block0097_checked : blockCheck (getRawFrame 10) targetLengths[10]! (getNormalizedTarget 10) rawFrame10Block0097=true := adjacent_block_sound 10 (by decide) rawFrame10Block0097 rawFrame10Block0097_adjacent_checked
theorem rawFrame10Block0097_size_checked : (rawFrame10Block0097.size==256)=true := by decide +kernel
theorem rawFrame10Block0097_boundary_checked : decide (rawFrame10Block0096[rawFrame10Block0096.size-1]!.singletonWord < rawFrame10Block0097[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame10Block0097_checked

theorem rawFrame10Block0098_adjacent_checked : adjacentBlockCheck (getRawFrame 10) targetLengths[10]! (getNormalizedTarget 10) (familyProgram 10) rawFrame10Block0098=true := by decide +kernel
theorem rawFrame10Block0098_checked : blockCheck (getRawFrame 10) targetLengths[10]! (getNormalizedTarget 10) rawFrame10Block0098=true := adjacent_block_sound 10 (by decide) rawFrame10Block0098 rawFrame10Block0098_adjacent_checked
theorem rawFrame10Block0098_size_checked : (rawFrame10Block0098.size==256)=true := by decide +kernel
theorem rawFrame10Block0098_boundary_checked : decide (rawFrame10Block0097[rawFrame10Block0097.size-1]!.singletonWord < rawFrame10Block0098[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame10Block0098_checked

theorem rawFrame10Block0099_adjacent_checked : adjacentBlockCheck (getRawFrame 10) targetLengths[10]! (getNormalizedTarget 10) (familyProgram 10) rawFrame10Block0099=true := by decide +kernel
theorem rawFrame10Block0099_checked : blockCheck (getRawFrame 10) targetLengths[10]! (getNormalizedTarget 10) rawFrame10Block0099=true := adjacent_block_sound 10 (by decide) rawFrame10Block0099 rawFrame10Block0099_adjacent_checked
theorem rawFrame10Block0099_size_checked : (rawFrame10Block0099.size==256)=true := by decide +kernel
theorem rawFrame10Block0099_boundary_checked : decide (rawFrame10Block0098[rawFrame10Block0098.size-1]!.singletonWord < rawFrame10Block0099[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame10Block0099_checked

theorem rawFrame10Block0100_adjacent_checked : adjacentBlockCheck (getRawFrame 10) targetLengths[10]! (getNormalizedTarget 10) (familyProgram 10) rawFrame10Block0100=true := by decide +kernel
theorem rawFrame10Block0100_checked : blockCheck (getRawFrame 10) targetLengths[10]! (getNormalizedTarget 10) rawFrame10Block0100=true := adjacent_block_sound 10 (by decide) rawFrame10Block0100 rawFrame10Block0100_adjacent_checked
theorem rawFrame10Block0100_size_checked : (rawFrame10Block0100.size==256)=true := by decide +kernel
theorem rawFrame10Block0100_boundary_checked : decide (rawFrame10Block0099[rawFrame10Block0099.size-1]!.singletonWord < rawFrame10Block0100[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame10Block0100_checked

theorem rawFrame10Block0101_adjacent_checked : adjacentBlockCheck (getRawFrame 10) targetLengths[10]! (getNormalizedTarget 10) (familyProgram 10) rawFrame10Block0101=true := by decide +kernel
theorem rawFrame10Block0101_checked : blockCheck (getRawFrame 10) targetLengths[10]! (getNormalizedTarget 10) rawFrame10Block0101=true := adjacent_block_sound 10 (by decide) rawFrame10Block0101 rawFrame10Block0101_adjacent_checked
theorem rawFrame10Block0101_size_checked : (rawFrame10Block0101.size==256)=true := by decide +kernel
theorem rawFrame10Block0101_boundary_checked : decide (rawFrame10Block0100[rawFrame10Block0100.size-1]!.singletonWord < rawFrame10Block0101[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame10Block0101_checked

theorem rawFrame10Block0102_adjacent_checked : adjacentBlockCheck (getRawFrame 10) targetLengths[10]! (getNormalizedTarget 10) (familyProgram 10) rawFrame10Block0102=true := by decide +kernel
theorem rawFrame10Block0102_checked : blockCheck (getRawFrame 10) targetLengths[10]! (getNormalizedTarget 10) rawFrame10Block0102=true := adjacent_block_sound 10 (by decide) rawFrame10Block0102 rawFrame10Block0102_adjacent_checked
theorem rawFrame10Block0102_size_checked : (rawFrame10Block0102.size==256)=true := by decide +kernel
theorem rawFrame10Block0102_boundary_checked : decide (rawFrame10Block0101[rawFrame10Block0101.size-1]!.singletonWord < rawFrame10Block0102[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame10Block0102_checked

theorem rawFrame10Block0103_adjacent_checked : adjacentBlockCheck (getRawFrame 10) targetLengths[10]! (getNormalizedTarget 10) (familyProgram 10) rawFrame10Block0103=true := by decide +kernel
theorem rawFrame10Block0103_checked : blockCheck (getRawFrame 10) targetLengths[10]! (getNormalizedTarget 10) rawFrame10Block0103=true := adjacent_block_sound 10 (by decide) rawFrame10Block0103 rawFrame10Block0103_adjacent_checked
theorem rawFrame10Block0103_size_checked : (rawFrame10Block0103.size==256)=true := by decide +kernel
theorem rawFrame10Block0103_boundary_checked : decide (rawFrame10Block0102[rawFrame10Block0102.size-1]!.singletonWord < rawFrame10Block0103[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame10Block0103_checked

theorem rawFrame10Block0104_adjacent_checked : adjacentBlockCheck (getRawFrame 10) targetLengths[10]! (getNormalizedTarget 10) (familyProgram 10) rawFrame10Block0104=true := by decide +kernel
theorem rawFrame10Block0104_checked : blockCheck (getRawFrame 10) targetLengths[10]! (getNormalizedTarget 10) rawFrame10Block0104=true := adjacent_block_sound 10 (by decide) rawFrame10Block0104 rawFrame10Block0104_adjacent_checked
theorem rawFrame10Block0104_size_checked : (rawFrame10Block0104.size==256)=true := by decide +kernel
theorem rawFrame10Block0104_boundary_checked : decide (rawFrame10Block0103[rawFrame10Block0103.size-1]!.singletonWord < rawFrame10Block0104[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame10Block0104_checked

theorem rawFrame10Block0105_adjacent_checked : adjacentBlockCheck (getRawFrame 10) targetLengths[10]! (getNormalizedTarget 10) (familyProgram 10) rawFrame10Block0105=true := by decide +kernel
theorem rawFrame10Block0105_checked : blockCheck (getRawFrame 10) targetLengths[10]! (getNormalizedTarget 10) rawFrame10Block0105=true := adjacent_block_sound 10 (by decide) rawFrame10Block0105 rawFrame10Block0105_adjacent_checked
theorem rawFrame10Block0105_size_checked : (rawFrame10Block0105.size==256)=true := by decide +kernel
theorem rawFrame10Block0105_boundary_checked : decide (rawFrame10Block0104[rawFrame10Block0104.size-1]!.singletonWord < rawFrame10Block0105[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame10Block0105_checked

theorem rawFrame10Block0106_adjacent_checked : adjacentBlockCheck (getRawFrame 10) targetLengths[10]! (getNormalizedTarget 10) (familyProgram 10) rawFrame10Block0106=true := by decide +kernel
theorem rawFrame10Block0106_checked : blockCheck (getRawFrame 10) targetLengths[10]! (getNormalizedTarget 10) rawFrame10Block0106=true := adjacent_block_sound 10 (by decide) rawFrame10Block0106 rawFrame10Block0106_adjacent_checked
theorem rawFrame10Block0106_size_checked : (rawFrame10Block0106.size==256)=true := by decide +kernel
theorem rawFrame10Block0106_boundary_checked : decide (rawFrame10Block0105[rawFrame10Block0105.size-1]!.singletonWord < rawFrame10Block0106[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame10Block0106_checked

theorem rawFrame10Block0107_adjacent_checked : adjacentBlockCheck (getRawFrame 10) targetLengths[10]! (getNormalizedTarget 10) (familyProgram 10) rawFrame10Block0107=true := by decide +kernel
theorem rawFrame10Block0107_checked : blockCheck (getRawFrame 10) targetLengths[10]! (getNormalizedTarget 10) rawFrame10Block0107=true := adjacent_block_sound 10 (by decide) rawFrame10Block0107 rawFrame10Block0107_adjacent_checked
theorem rawFrame10Block0107_size_checked : (rawFrame10Block0107.size==256)=true := by decide +kernel
theorem rawFrame10Block0107_boundary_checked : decide (rawFrame10Block0106[rawFrame10Block0106.size-1]!.singletonWord < rawFrame10Block0107[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame10Block0107_checked

theorem rawFrame10Block0108_adjacent_checked : adjacentBlockCheck (getRawFrame 10) targetLengths[10]! (getNormalizedTarget 10) (familyProgram 10) rawFrame10Block0108=true := by decide +kernel
theorem rawFrame10Block0108_checked : blockCheck (getRawFrame 10) targetLengths[10]! (getNormalizedTarget 10) rawFrame10Block0108=true := adjacent_block_sound 10 (by decide) rawFrame10Block0108 rawFrame10Block0108_adjacent_checked
theorem rawFrame10Block0108_size_checked : (rawFrame10Block0108.size==256)=true := by decide +kernel
theorem rawFrame10Block0108_boundary_checked : decide (rawFrame10Block0107[rawFrame10Block0107.size-1]!.singletonWord < rawFrame10Block0108[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame10Block0108_checked

theorem rawFrame10Block0109_adjacent_checked : adjacentBlockCheck (getRawFrame 10) targetLengths[10]! (getNormalizedTarget 10) (familyProgram 10) rawFrame10Block0109=true := by decide +kernel
theorem rawFrame10Block0109_checked : blockCheck (getRawFrame 10) targetLengths[10]! (getNormalizedTarget 10) rawFrame10Block0109=true := adjacent_block_sound 10 (by decide) rawFrame10Block0109 rawFrame10Block0109_adjacent_checked
theorem rawFrame10Block0109_size_checked : (rawFrame10Block0109.size==256)=true := by decide +kernel
theorem rawFrame10Block0109_boundary_checked : decide (rawFrame10Block0108[rawFrame10Block0108.size-1]!.singletonWord < rawFrame10Block0109[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame10Block0109_checked

theorem rawFrame10Block0110_adjacent_checked : adjacentBlockCheck (getRawFrame 10) targetLengths[10]! (getNormalizedTarget 10) (familyProgram 10) rawFrame10Block0110=true := by decide +kernel
theorem rawFrame10Block0110_checked : blockCheck (getRawFrame 10) targetLengths[10]! (getNormalizedTarget 10) rawFrame10Block0110=true := adjacent_block_sound 10 (by decide) rawFrame10Block0110 rawFrame10Block0110_adjacent_checked
theorem rawFrame10Block0110_size_checked : (rawFrame10Block0110.size==256)=true := by decide +kernel
theorem rawFrame10Block0110_boundary_checked : decide (rawFrame10Block0109[rawFrame10Block0109.size-1]!.singletonWord < rawFrame10Block0110[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame10Block0110_checked

theorem rawFrame10Block0111_adjacent_checked : adjacentBlockCheck (getRawFrame 10) targetLengths[10]! (getNormalizedTarget 10) (familyProgram 10) rawFrame10Block0111=true := by decide +kernel
theorem rawFrame10Block0111_checked : blockCheck (getRawFrame 10) targetLengths[10]! (getNormalizedTarget 10) rawFrame10Block0111=true := adjacent_block_sound 10 (by decide) rawFrame10Block0111 rawFrame10Block0111_adjacent_checked
theorem rawFrame10Block0111_size_checked : (rawFrame10Block0111.size==256)=true := by decide +kernel
theorem rawFrame10Block0111_boundary_checked : decide (rawFrame10Block0110[rawFrame10Block0110.size-1]!.singletonWord < rawFrame10Block0111[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame10Block0111_checked

theorem rawFrame10Block0112_adjacent_checked : adjacentBlockCheck (getRawFrame 10) targetLengths[10]! (getNormalizedTarget 10) (familyProgram 10) rawFrame10Block0112=true := by decide +kernel
theorem rawFrame10Block0112_checked : blockCheck (getRawFrame 10) targetLengths[10]! (getNormalizedTarget 10) rawFrame10Block0112=true := adjacent_block_sound 10 (by decide) rawFrame10Block0112 rawFrame10Block0112_adjacent_checked
theorem rawFrame10Block0112_size_checked : (rawFrame10Block0112.size==256)=true := by decide +kernel
theorem rawFrame10Block0112_boundary_checked : decide (rawFrame10Block0111[rawFrame10Block0111.size-1]!.singletonWord < rawFrame10Block0112[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame10Block0112_checked

theorem rawFrame10Block0113_adjacent_checked : adjacentBlockCheck (getRawFrame 10) targetLengths[10]! (getNormalizedTarget 10) (familyProgram 10) rawFrame10Block0113=true := by decide +kernel
theorem rawFrame10Block0113_checked : blockCheck (getRawFrame 10) targetLengths[10]! (getNormalizedTarget 10) rawFrame10Block0113=true := adjacent_block_sound 10 (by decide) rawFrame10Block0113 rawFrame10Block0113_adjacent_checked
theorem rawFrame10Block0113_size_checked : (rawFrame10Block0113.size==256)=true := by decide +kernel
theorem rawFrame10Block0113_boundary_checked : decide (rawFrame10Block0112[rawFrame10Block0112.size-1]!.singletonWord < rawFrame10Block0113[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame10Block0113_checked

theorem rawFrame10Block0114_adjacent_checked : adjacentBlockCheck (getRawFrame 10) targetLengths[10]! (getNormalizedTarget 10) (familyProgram 10) rawFrame10Block0114=true := by decide +kernel
theorem rawFrame10Block0114_checked : blockCheck (getRawFrame 10) targetLengths[10]! (getNormalizedTarget 10) rawFrame10Block0114=true := adjacent_block_sound 10 (by decide) rawFrame10Block0114 rawFrame10Block0114_adjacent_checked
theorem rawFrame10Block0114_size_checked : (rawFrame10Block0114.size==256)=true := by decide +kernel
theorem rawFrame10Block0114_boundary_checked : decide (rawFrame10Block0113[rawFrame10Block0113.size-1]!.singletonWord < rawFrame10Block0114[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame10Block0114_checked

theorem rawFrame10Block0115_adjacent_checked : adjacentBlockCheck (getRawFrame 10) targetLengths[10]! (getNormalizedTarget 10) (familyProgram 10) rawFrame10Block0115=true := by decide +kernel
theorem rawFrame10Block0115_checked : blockCheck (getRawFrame 10) targetLengths[10]! (getNormalizedTarget 10) rawFrame10Block0115=true := adjacent_block_sound 10 (by decide) rawFrame10Block0115 rawFrame10Block0115_adjacent_checked
theorem rawFrame10Block0115_size_checked : (rawFrame10Block0115.size==256)=true := by decide +kernel
theorem rawFrame10Block0115_boundary_checked : decide (rawFrame10Block0114[rawFrame10Block0114.size-1]!.singletonWord < rawFrame10Block0115[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame10Block0115_checked

theorem rawFrame10Block0116_adjacent_checked : adjacentBlockCheck (getRawFrame 10) targetLengths[10]! (getNormalizedTarget 10) (familyProgram 10) rawFrame10Block0116=true := by decide +kernel
theorem rawFrame10Block0116_checked : blockCheck (getRawFrame 10) targetLengths[10]! (getNormalizedTarget 10) rawFrame10Block0116=true := adjacent_block_sound 10 (by decide) rawFrame10Block0116 rawFrame10Block0116_adjacent_checked
theorem rawFrame10Block0116_size_checked : (rawFrame10Block0116.size==256)=true := by decide +kernel
theorem rawFrame10Block0116_boundary_checked : decide (rawFrame10Block0115[rawFrame10Block0115.size-1]!.singletonWord < rawFrame10Block0116[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame10Block0116_checked

theorem rawFrame10Block0117_adjacent_checked : adjacentBlockCheck (getRawFrame 10) targetLengths[10]! (getNormalizedTarget 10) (familyProgram 10) rawFrame10Block0117=true := by decide +kernel
theorem rawFrame10Block0117_checked : blockCheck (getRawFrame 10) targetLengths[10]! (getNormalizedTarget 10) rawFrame10Block0117=true := adjacent_block_sound 10 (by decide) rawFrame10Block0117 rawFrame10Block0117_adjacent_checked
theorem rawFrame10Block0117_size_checked : (rawFrame10Block0117.size==256)=true := by decide +kernel
theorem rawFrame10Block0117_boundary_checked : decide (rawFrame10Block0116[rawFrame10Block0116.size-1]!.singletonWord < rawFrame10Block0117[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame10Block0117_checked

theorem rawFrame10Block0118_adjacent_checked : adjacentBlockCheck (getRawFrame 10) targetLengths[10]! (getNormalizedTarget 10) (familyProgram 10) rawFrame10Block0118=true := by decide +kernel
theorem rawFrame10Block0118_checked : blockCheck (getRawFrame 10) targetLengths[10]! (getNormalizedTarget 10) rawFrame10Block0118=true := adjacent_block_sound 10 (by decide) rawFrame10Block0118 rawFrame10Block0118_adjacent_checked
theorem rawFrame10Block0118_size_checked : (rawFrame10Block0118.size==256)=true := by decide +kernel
theorem rawFrame10Block0118_boundary_checked : decide (rawFrame10Block0117[rawFrame10Block0117.size-1]!.singletonWord < rawFrame10Block0118[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame10Block0118_checked

theorem rawFrame10Block0119_adjacent_checked : adjacentBlockCheck (getRawFrame 10) targetLengths[10]! (getNormalizedTarget 10) (familyProgram 10) rawFrame10Block0119=true := by decide +kernel
theorem rawFrame10Block0119_checked : blockCheck (getRawFrame 10) targetLengths[10]! (getNormalizedTarget 10) rawFrame10Block0119=true := adjacent_block_sound 10 (by decide) rawFrame10Block0119 rawFrame10Block0119_adjacent_checked
theorem rawFrame10Block0119_size_checked : (rawFrame10Block0119.size==256)=true := by decide +kernel
theorem rawFrame10Block0119_boundary_checked : decide (rawFrame10Block0118[rawFrame10Block0118.size-1]!.singletonWord < rawFrame10Block0119[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame10Block0119_checked

theorem rawFrame10Block0120_adjacent_checked : adjacentBlockCheck (getRawFrame 10) targetLengths[10]! (getNormalizedTarget 10) (familyProgram 10) rawFrame10Block0120=true := by decide +kernel
theorem rawFrame10Block0120_checked : blockCheck (getRawFrame 10) targetLengths[10]! (getNormalizedTarget 10) rawFrame10Block0120=true := adjacent_block_sound 10 (by decide) rawFrame10Block0120 rawFrame10Block0120_adjacent_checked
theorem rawFrame10Block0120_size_checked : (rawFrame10Block0120.size==256)=true := by decide +kernel
theorem rawFrame10Block0120_boundary_checked : decide (rawFrame10Block0119[rawFrame10Block0119.size-1]!.singletonWord < rawFrame10Block0120[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame10Block0120_checked

theorem rawFrame10Block0121_adjacent_checked : adjacentBlockCheck (getRawFrame 10) targetLengths[10]! (getNormalizedTarget 10) (familyProgram 10) rawFrame10Block0121=true := by decide +kernel
theorem rawFrame10Block0121_checked : blockCheck (getRawFrame 10) targetLengths[10]! (getNormalizedTarget 10) rawFrame10Block0121=true := adjacent_block_sound 10 (by decide) rawFrame10Block0121 rawFrame10Block0121_adjacent_checked
theorem rawFrame10Block0121_size_checked : (rawFrame10Block0121.size==256)=true := by decide +kernel
theorem rawFrame10Block0121_boundary_checked : decide (rawFrame10Block0120[rawFrame10Block0120.size-1]!.singletonWord < rawFrame10Block0121[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame10Block0121_checked

theorem rawFrame10Block0122_adjacent_checked : adjacentBlockCheck (getRawFrame 10) targetLengths[10]! (getNormalizedTarget 10) (familyProgram 10) rawFrame10Block0122=true := by decide +kernel
theorem rawFrame10Block0122_checked : blockCheck (getRawFrame 10) targetLengths[10]! (getNormalizedTarget 10) rawFrame10Block0122=true := adjacent_block_sound 10 (by decide) rawFrame10Block0122 rawFrame10Block0122_adjacent_checked
theorem rawFrame10Block0122_size_checked : (rawFrame10Block0122.size==256)=true := by decide +kernel
theorem rawFrame10Block0122_boundary_checked : decide (rawFrame10Block0121[rawFrame10Block0121.size-1]!.singletonWord < rawFrame10Block0122[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame10Block0122_checked

theorem rawFrame10Block0123_adjacent_checked : adjacentBlockCheck (getRawFrame 10) targetLengths[10]! (getNormalizedTarget 10) (familyProgram 10) rawFrame10Block0123=true := by decide +kernel
theorem rawFrame10Block0123_checked : blockCheck (getRawFrame 10) targetLengths[10]! (getNormalizedTarget 10) rawFrame10Block0123=true := adjacent_block_sound 10 (by decide) rawFrame10Block0123 rawFrame10Block0123_adjacent_checked
theorem rawFrame10Block0123_size_checked : (rawFrame10Block0123.size==256)=true := by decide +kernel
theorem rawFrame10Block0123_boundary_checked : decide (rawFrame10Block0122[rawFrame10Block0122.size-1]!.singletonWord < rawFrame10Block0123[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame10Block0123_checked

theorem rawFrame10Block0124_adjacent_checked : adjacentBlockCheck (getRawFrame 10) targetLengths[10]! (getNormalizedTarget 10) (familyProgram 10) rawFrame10Block0124=true := by decide +kernel
theorem rawFrame10Block0124_checked : blockCheck (getRawFrame 10) targetLengths[10]! (getNormalizedTarget 10) rawFrame10Block0124=true := adjacent_block_sound 10 (by decide) rawFrame10Block0124 rawFrame10Block0124_adjacent_checked
theorem rawFrame10Block0124_size_checked : (rawFrame10Block0124.size==256)=true := by decide +kernel
theorem rawFrame10Block0124_boundary_checked : decide (rawFrame10Block0123[rawFrame10Block0123.size-1]!.singletonWord < rawFrame10Block0124[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame10Block0124_checked

theorem rawFrame10Block0125_adjacent_checked : adjacentBlockCheck (getRawFrame 10) targetLengths[10]! (getNormalizedTarget 10) (familyProgram 10) rawFrame10Block0125=true := by decide +kernel
theorem rawFrame10Block0125_checked : blockCheck (getRawFrame 10) targetLengths[10]! (getNormalizedTarget 10) rawFrame10Block0125=true := adjacent_block_sound 10 (by decide) rawFrame10Block0125 rawFrame10Block0125_adjacent_checked
theorem rawFrame10Block0125_size_checked : (rawFrame10Block0125.size==256)=true := by decide +kernel
theorem rawFrame10Block0125_boundary_checked : decide (rawFrame10Block0124[rawFrame10Block0124.size-1]!.singletonWord < rawFrame10Block0125[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame10Block0125_checked

theorem rawFrame10Block0126_adjacent_checked : adjacentBlockCheck (getRawFrame 10) targetLengths[10]! (getNormalizedTarget 10) (familyProgram 10) rawFrame10Block0126=true := by decide +kernel
theorem rawFrame10Block0126_checked : blockCheck (getRawFrame 10) targetLengths[10]! (getNormalizedTarget 10) rawFrame10Block0126=true := adjacent_block_sound 10 (by decide) rawFrame10Block0126 rawFrame10Block0126_adjacent_checked
theorem rawFrame10Block0126_size_checked : (rawFrame10Block0126.size==256)=true := by decide +kernel
theorem rawFrame10Block0126_boundary_checked : decide (rawFrame10Block0125[rawFrame10Block0125.size-1]!.singletonWord < rawFrame10Block0126[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame10Block0126_checked

theorem rawFrame10Block0127_adjacent_checked : adjacentBlockCheck (getRawFrame 10) targetLengths[10]! (getNormalizedTarget 10) (familyProgram 10) rawFrame10Block0127=true := by decide +kernel
theorem rawFrame10Block0127_checked : blockCheck (getRawFrame 10) targetLengths[10]! (getNormalizedTarget 10) rawFrame10Block0127=true := adjacent_block_sound 10 (by decide) rawFrame10Block0127 rawFrame10Block0127_adjacent_checked
theorem rawFrame10Block0127_size_checked : (rawFrame10Block0127.size==256)=true := by decide +kernel
theorem rawFrame10Block0127_boundary_checked : decide (rawFrame10Block0126[rawFrame10Block0126.size-1]!.singletonWord < rawFrame10Block0127[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame10Block0127_checked

end TanukiP62.RawSyndromeCover.CertificateData
