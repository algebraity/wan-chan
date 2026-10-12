import P_6_2.output_graph_raw_syndrome_cover_verification.Frame02Part003
import P_6_2.output_graph_raw_syndrome_cover_verification.Frames
import P_6_2.output_graph_raw_syndrome_cover_verification.NormalizedTargets
import P_6_2.output_graph_raw_syndrome_cover_verification.Checks
import P_6_2.output_graph_raw_syndrome_cover_verification.AdjacentListEvaluation
import P_6_2.output_graph_raw_syndrome_cover_verification.Frame02Part002
namespace TanukiP62.RawSyndromeCover.CertificateData
open CoordinateSwapEvaluation
set_option maxHeartbeats 0
set_option maxRecDepth 100000

theorem rawFrame02Block0096_adjacent_checked : adjacentBlockCheck (getRawFrame 2) targetLengths[2]! (getNormalizedTarget 2) (familyProgram 2) rawFrame02Block0096=true := by decide +kernel
theorem rawFrame02Block0096_checked : blockCheck (getRawFrame 2) targetLengths[2]! (getNormalizedTarget 2) rawFrame02Block0096=true := adjacent_block_sound 2 (by decide) rawFrame02Block0096 rawFrame02Block0096_adjacent_checked
theorem rawFrame02Block0096_size_checked : (rawFrame02Block0096.size==256)=true := by decide +kernel
theorem rawFrame02Block0096_boundary_checked : decide (rawFrame02Block0095[rawFrame02Block0095.size-1]!.singletonWord < rawFrame02Block0096[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame02Block0096_checked

theorem rawFrame02Block0097_adjacent_checked : adjacentBlockCheck (getRawFrame 2) targetLengths[2]! (getNormalizedTarget 2) (familyProgram 2) rawFrame02Block0097=true := by decide +kernel
theorem rawFrame02Block0097_checked : blockCheck (getRawFrame 2) targetLengths[2]! (getNormalizedTarget 2) rawFrame02Block0097=true := adjacent_block_sound 2 (by decide) rawFrame02Block0097 rawFrame02Block0097_adjacent_checked
theorem rawFrame02Block0097_size_checked : (rawFrame02Block0097.size==256)=true := by decide +kernel
theorem rawFrame02Block0097_boundary_checked : decide (rawFrame02Block0096[rawFrame02Block0096.size-1]!.singletonWord < rawFrame02Block0097[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame02Block0097_checked

theorem rawFrame02Block0098_adjacent_checked : adjacentBlockCheck (getRawFrame 2) targetLengths[2]! (getNormalizedTarget 2) (familyProgram 2) rawFrame02Block0098=true := by decide +kernel
theorem rawFrame02Block0098_checked : blockCheck (getRawFrame 2) targetLengths[2]! (getNormalizedTarget 2) rawFrame02Block0098=true := adjacent_block_sound 2 (by decide) rawFrame02Block0098 rawFrame02Block0098_adjacent_checked
theorem rawFrame02Block0098_size_checked : (rawFrame02Block0098.size==256)=true := by decide +kernel
theorem rawFrame02Block0098_boundary_checked : decide (rawFrame02Block0097[rawFrame02Block0097.size-1]!.singletonWord < rawFrame02Block0098[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame02Block0098_checked

theorem rawFrame02Block0099_adjacent_checked : adjacentBlockCheck (getRawFrame 2) targetLengths[2]! (getNormalizedTarget 2) (familyProgram 2) rawFrame02Block0099=true := by decide +kernel
theorem rawFrame02Block0099_checked : blockCheck (getRawFrame 2) targetLengths[2]! (getNormalizedTarget 2) rawFrame02Block0099=true := adjacent_block_sound 2 (by decide) rawFrame02Block0099 rawFrame02Block0099_adjacent_checked
theorem rawFrame02Block0099_size_checked : (rawFrame02Block0099.size==256)=true := by decide +kernel
theorem rawFrame02Block0099_boundary_checked : decide (rawFrame02Block0098[rawFrame02Block0098.size-1]!.singletonWord < rawFrame02Block0099[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame02Block0099_checked

theorem rawFrame02Block0100_adjacent_checked : adjacentBlockCheck (getRawFrame 2) targetLengths[2]! (getNormalizedTarget 2) (familyProgram 2) rawFrame02Block0100=true := by decide +kernel
theorem rawFrame02Block0100_checked : blockCheck (getRawFrame 2) targetLengths[2]! (getNormalizedTarget 2) rawFrame02Block0100=true := adjacent_block_sound 2 (by decide) rawFrame02Block0100 rawFrame02Block0100_adjacent_checked
theorem rawFrame02Block0100_size_checked : (rawFrame02Block0100.size==256)=true := by decide +kernel
theorem rawFrame02Block0100_boundary_checked : decide (rawFrame02Block0099[rawFrame02Block0099.size-1]!.singletonWord < rawFrame02Block0100[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame02Block0100_checked

theorem rawFrame02Block0101_adjacent_checked : adjacentBlockCheck (getRawFrame 2) targetLengths[2]! (getNormalizedTarget 2) (familyProgram 2) rawFrame02Block0101=true := by decide +kernel
theorem rawFrame02Block0101_checked : blockCheck (getRawFrame 2) targetLengths[2]! (getNormalizedTarget 2) rawFrame02Block0101=true := adjacent_block_sound 2 (by decide) rawFrame02Block0101 rawFrame02Block0101_adjacent_checked
theorem rawFrame02Block0101_size_checked : (rawFrame02Block0101.size==256)=true := by decide +kernel
theorem rawFrame02Block0101_boundary_checked : decide (rawFrame02Block0100[rawFrame02Block0100.size-1]!.singletonWord < rawFrame02Block0101[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame02Block0101_checked

theorem rawFrame02Block0102_adjacent_checked : adjacentBlockCheck (getRawFrame 2) targetLengths[2]! (getNormalizedTarget 2) (familyProgram 2) rawFrame02Block0102=true := by decide +kernel
theorem rawFrame02Block0102_checked : blockCheck (getRawFrame 2) targetLengths[2]! (getNormalizedTarget 2) rawFrame02Block0102=true := adjacent_block_sound 2 (by decide) rawFrame02Block0102 rawFrame02Block0102_adjacent_checked
theorem rawFrame02Block0102_size_checked : (rawFrame02Block0102.size==256)=true := by decide +kernel
theorem rawFrame02Block0102_boundary_checked : decide (rawFrame02Block0101[rawFrame02Block0101.size-1]!.singletonWord < rawFrame02Block0102[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame02Block0102_checked

theorem rawFrame02Block0103_adjacent_checked : adjacentBlockCheck (getRawFrame 2) targetLengths[2]! (getNormalizedTarget 2) (familyProgram 2) rawFrame02Block0103=true := by decide +kernel
theorem rawFrame02Block0103_checked : blockCheck (getRawFrame 2) targetLengths[2]! (getNormalizedTarget 2) rawFrame02Block0103=true := adjacent_block_sound 2 (by decide) rawFrame02Block0103 rawFrame02Block0103_adjacent_checked
theorem rawFrame02Block0103_size_checked : (rawFrame02Block0103.size==256)=true := by decide +kernel
theorem rawFrame02Block0103_boundary_checked : decide (rawFrame02Block0102[rawFrame02Block0102.size-1]!.singletonWord < rawFrame02Block0103[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame02Block0103_checked

theorem rawFrame02Block0104_adjacent_checked : adjacentBlockCheck (getRawFrame 2) targetLengths[2]! (getNormalizedTarget 2) (familyProgram 2) rawFrame02Block0104=true := by decide +kernel
theorem rawFrame02Block0104_checked : blockCheck (getRawFrame 2) targetLengths[2]! (getNormalizedTarget 2) rawFrame02Block0104=true := adjacent_block_sound 2 (by decide) rawFrame02Block0104 rawFrame02Block0104_adjacent_checked
theorem rawFrame02Block0104_size_checked : (rawFrame02Block0104.size==256)=true := by decide +kernel
theorem rawFrame02Block0104_boundary_checked : decide (rawFrame02Block0103[rawFrame02Block0103.size-1]!.singletonWord < rawFrame02Block0104[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame02Block0104_checked

theorem rawFrame02Block0105_adjacent_checked : adjacentBlockCheck (getRawFrame 2) targetLengths[2]! (getNormalizedTarget 2) (familyProgram 2) rawFrame02Block0105=true := by decide +kernel
theorem rawFrame02Block0105_checked : blockCheck (getRawFrame 2) targetLengths[2]! (getNormalizedTarget 2) rawFrame02Block0105=true := adjacent_block_sound 2 (by decide) rawFrame02Block0105 rawFrame02Block0105_adjacent_checked
theorem rawFrame02Block0105_size_checked : (rawFrame02Block0105.size==256)=true := by decide +kernel
theorem rawFrame02Block0105_boundary_checked : decide (rawFrame02Block0104[rawFrame02Block0104.size-1]!.singletonWord < rawFrame02Block0105[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame02Block0105_checked

theorem rawFrame02Block0106_adjacent_checked : adjacentBlockCheck (getRawFrame 2) targetLengths[2]! (getNormalizedTarget 2) (familyProgram 2) rawFrame02Block0106=true := by decide +kernel
theorem rawFrame02Block0106_checked : blockCheck (getRawFrame 2) targetLengths[2]! (getNormalizedTarget 2) rawFrame02Block0106=true := adjacent_block_sound 2 (by decide) rawFrame02Block0106 rawFrame02Block0106_adjacent_checked
theorem rawFrame02Block0106_size_checked : (rawFrame02Block0106.size==256)=true := by decide +kernel
theorem rawFrame02Block0106_boundary_checked : decide (rawFrame02Block0105[rawFrame02Block0105.size-1]!.singletonWord < rawFrame02Block0106[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame02Block0106_checked

theorem rawFrame02Block0107_adjacent_checked : adjacentBlockCheck (getRawFrame 2) targetLengths[2]! (getNormalizedTarget 2) (familyProgram 2) rawFrame02Block0107=true := by decide +kernel
theorem rawFrame02Block0107_checked : blockCheck (getRawFrame 2) targetLengths[2]! (getNormalizedTarget 2) rawFrame02Block0107=true := adjacent_block_sound 2 (by decide) rawFrame02Block0107 rawFrame02Block0107_adjacent_checked
theorem rawFrame02Block0107_size_checked : (rawFrame02Block0107.size==256)=true := by decide +kernel
theorem rawFrame02Block0107_boundary_checked : decide (rawFrame02Block0106[rawFrame02Block0106.size-1]!.singletonWord < rawFrame02Block0107[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame02Block0107_checked

theorem rawFrame02Block0108_adjacent_checked : adjacentBlockCheck (getRawFrame 2) targetLengths[2]! (getNormalizedTarget 2) (familyProgram 2) rawFrame02Block0108=true := by decide +kernel
theorem rawFrame02Block0108_checked : blockCheck (getRawFrame 2) targetLengths[2]! (getNormalizedTarget 2) rawFrame02Block0108=true := adjacent_block_sound 2 (by decide) rawFrame02Block0108 rawFrame02Block0108_adjacent_checked
theorem rawFrame02Block0108_size_checked : (rawFrame02Block0108.size==256)=true := by decide +kernel
theorem rawFrame02Block0108_boundary_checked : decide (rawFrame02Block0107[rawFrame02Block0107.size-1]!.singletonWord < rawFrame02Block0108[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame02Block0108_checked

theorem rawFrame02Block0109_adjacent_checked : adjacentBlockCheck (getRawFrame 2) targetLengths[2]! (getNormalizedTarget 2) (familyProgram 2) rawFrame02Block0109=true := by decide +kernel
theorem rawFrame02Block0109_checked : blockCheck (getRawFrame 2) targetLengths[2]! (getNormalizedTarget 2) rawFrame02Block0109=true := adjacent_block_sound 2 (by decide) rawFrame02Block0109 rawFrame02Block0109_adjacent_checked
theorem rawFrame02Block0109_size_checked : (rawFrame02Block0109.size==256)=true := by decide +kernel
theorem rawFrame02Block0109_boundary_checked : decide (rawFrame02Block0108[rawFrame02Block0108.size-1]!.singletonWord < rawFrame02Block0109[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame02Block0109_checked

theorem rawFrame02Block0110_adjacent_checked : adjacentBlockCheck (getRawFrame 2) targetLengths[2]! (getNormalizedTarget 2) (familyProgram 2) rawFrame02Block0110=true := by decide +kernel
theorem rawFrame02Block0110_checked : blockCheck (getRawFrame 2) targetLengths[2]! (getNormalizedTarget 2) rawFrame02Block0110=true := adjacent_block_sound 2 (by decide) rawFrame02Block0110 rawFrame02Block0110_adjacent_checked
theorem rawFrame02Block0110_size_checked : (rawFrame02Block0110.size==256)=true := by decide +kernel
theorem rawFrame02Block0110_boundary_checked : decide (rawFrame02Block0109[rawFrame02Block0109.size-1]!.singletonWord < rawFrame02Block0110[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame02Block0110_checked

theorem rawFrame02Block0111_adjacent_checked : adjacentBlockCheck (getRawFrame 2) targetLengths[2]! (getNormalizedTarget 2) (familyProgram 2) rawFrame02Block0111=true := by decide +kernel
theorem rawFrame02Block0111_checked : blockCheck (getRawFrame 2) targetLengths[2]! (getNormalizedTarget 2) rawFrame02Block0111=true := adjacent_block_sound 2 (by decide) rawFrame02Block0111 rawFrame02Block0111_adjacent_checked
theorem rawFrame02Block0111_size_checked : (rawFrame02Block0111.size==256)=true := by decide +kernel
theorem rawFrame02Block0111_boundary_checked : decide (rawFrame02Block0110[rawFrame02Block0110.size-1]!.singletonWord < rawFrame02Block0111[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame02Block0111_checked

theorem rawFrame02Block0112_adjacent_checked : adjacentBlockCheck (getRawFrame 2) targetLengths[2]! (getNormalizedTarget 2) (familyProgram 2) rawFrame02Block0112=true := by decide +kernel
theorem rawFrame02Block0112_checked : blockCheck (getRawFrame 2) targetLengths[2]! (getNormalizedTarget 2) rawFrame02Block0112=true := adjacent_block_sound 2 (by decide) rawFrame02Block0112 rawFrame02Block0112_adjacent_checked
theorem rawFrame02Block0112_size_checked : (rawFrame02Block0112.size==256)=true := by decide +kernel
theorem rawFrame02Block0112_boundary_checked : decide (rawFrame02Block0111[rawFrame02Block0111.size-1]!.singletonWord < rawFrame02Block0112[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame02Block0112_checked

theorem rawFrame02Block0113_adjacent_checked : adjacentBlockCheck (getRawFrame 2) targetLengths[2]! (getNormalizedTarget 2) (familyProgram 2) rawFrame02Block0113=true := by decide +kernel
theorem rawFrame02Block0113_checked : blockCheck (getRawFrame 2) targetLengths[2]! (getNormalizedTarget 2) rawFrame02Block0113=true := adjacent_block_sound 2 (by decide) rawFrame02Block0113 rawFrame02Block0113_adjacent_checked
theorem rawFrame02Block0113_size_checked : (rawFrame02Block0113.size==256)=true := by decide +kernel
theorem rawFrame02Block0113_boundary_checked : decide (rawFrame02Block0112[rawFrame02Block0112.size-1]!.singletonWord < rawFrame02Block0113[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame02Block0113_checked

theorem rawFrame02Block0114_adjacent_checked : adjacentBlockCheck (getRawFrame 2) targetLengths[2]! (getNormalizedTarget 2) (familyProgram 2) rawFrame02Block0114=true := by decide +kernel
theorem rawFrame02Block0114_checked : blockCheck (getRawFrame 2) targetLengths[2]! (getNormalizedTarget 2) rawFrame02Block0114=true := adjacent_block_sound 2 (by decide) rawFrame02Block0114 rawFrame02Block0114_adjacent_checked
theorem rawFrame02Block0114_size_checked : (rawFrame02Block0114.size==256)=true := by decide +kernel
theorem rawFrame02Block0114_boundary_checked : decide (rawFrame02Block0113[rawFrame02Block0113.size-1]!.singletonWord < rawFrame02Block0114[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame02Block0114_checked

theorem rawFrame02Block0115_adjacent_checked : adjacentBlockCheck (getRawFrame 2) targetLengths[2]! (getNormalizedTarget 2) (familyProgram 2) rawFrame02Block0115=true := by decide +kernel
theorem rawFrame02Block0115_checked : blockCheck (getRawFrame 2) targetLengths[2]! (getNormalizedTarget 2) rawFrame02Block0115=true := adjacent_block_sound 2 (by decide) rawFrame02Block0115 rawFrame02Block0115_adjacent_checked
theorem rawFrame02Block0115_size_checked : (rawFrame02Block0115.size==256)=true := by decide +kernel
theorem rawFrame02Block0115_boundary_checked : decide (rawFrame02Block0114[rawFrame02Block0114.size-1]!.singletonWord < rawFrame02Block0115[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame02Block0115_checked

theorem rawFrame02Block0116_adjacent_checked : adjacentBlockCheck (getRawFrame 2) targetLengths[2]! (getNormalizedTarget 2) (familyProgram 2) rawFrame02Block0116=true := by decide +kernel
theorem rawFrame02Block0116_checked : blockCheck (getRawFrame 2) targetLengths[2]! (getNormalizedTarget 2) rawFrame02Block0116=true := adjacent_block_sound 2 (by decide) rawFrame02Block0116 rawFrame02Block0116_adjacent_checked
theorem rawFrame02Block0116_size_checked : (rawFrame02Block0116.size==256)=true := by decide +kernel
theorem rawFrame02Block0116_boundary_checked : decide (rawFrame02Block0115[rawFrame02Block0115.size-1]!.singletonWord < rawFrame02Block0116[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame02Block0116_checked

theorem rawFrame02Block0117_adjacent_checked : adjacentBlockCheck (getRawFrame 2) targetLengths[2]! (getNormalizedTarget 2) (familyProgram 2) rawFrame02Block0117=true := by decide +kernel
theorem rawFrame02Block0117_checked : blockCheck (getRawFrame 2) targetLengths[2]! (getNormalizedTarget 2) rawFrame02Block0117=true := adjacent_block_sound 2 (by decide) rawFrame02Block0117 rawFrame02Block0117_adjacent_checked
theorem rawFrame02Block0117_size_checked : (rawFrame02Block0117.size==256)=true := by decide +kernel
theorem rawFrame02Block0117_boundary_checked : decide (rawFrame02Block0116[rawFrame02Block0116.size-1]!.singletonWord < rawFrame02Block0117[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame02Block0117_checked

theorem rawFrame02Block0118_adjacent_checked : adjacentBlockCheck (getRawFrame 2) targetLengths[2]! (getNormalizedTarget 2) (familyProgram 2) rawFrame02Block0118=true := by decide +kernel
theorem rawFrame02Block0118_checked : blockCheck (getRawFrame 2) targetLengths[2]! (getNormalizedTarget 2) rawFrame02Block0118=true := adjacent_block_sound 2 (by decide) rawFrame02Block0118 rawFrame02Block0118_adjacent_checked
theorem rawFrame02Block0118_size_checked : (rawFrame02Block0118.size==256)=true := by decide +kernel
theorem rawFrame02Block0118_boundary_checked : decide (rawFrame02Block0117[rawFrame02Block0117.size-1]!.singletonWord < rawFrame02Block0118[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame02Block0118_checked

theorem rawFrame02Block0119_adjacent_checked : adjacentBlockCheck (getRawFrame 2) targetLengths[2]! (getNormalizedTarget 2) (familyProgram 2) rawFrame02Block0119=true := by decide +kernel
theorem rawFrame02Block0119_checked : blockCheck (getRawFrame 2) targetLengths[2]! (getNormalizedTarget 2) rawFrame02Block0119=true := adjacent_block_sound 2 (by decide) rawFrame02Block0119 rawFrame02Block0119_adjacent_checked
theorem rawFrame02Block0119_size_checked : (rawFrame02Block0119.size==256)=true := by decide +kernel
theorem rawFrame02Block0119_boundary_checked : decide (rawFrame02Block0118[rawFrame02Block0118.size-1]!.singletonWord < rawFrame02Block0119[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame02Block0119_checked

theorem rawFrame02Block0120_adjacent_checked : adjacentBlockCheck (getRawFrame 2) targetLengths[2]! (getNormalizedTarget 2) (familyProgram 2) rawFrame02Block0120=true := by decide +kernel
theorem rawFrame02Block0120_checked : blockCheck (getRawFrame 2) targetLengths[2]! (getNormalizedTarget 2) rawFrame02Block0120=true := adjacent_block_sound 2 (by decide) rawFrame02Block0120 rawFrame02Block0120_adjacent_checked
theorem rawFrame02Block0120_size_checked : (rawFrame02Block0120.size==256)=true := by decide +kernel
theorem rawFrame02Block0120_boundary_checked : decide (rawFrame02Block0119[rawFrame02Block0119.size-1]!.singletonWord < rawFrame02Block0120[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame02Block0120_checked

theorem rawFrame02Block0121_adjacent_checked : adjacentBlockCheck (getRawFrame 2) targetLengths[2]! (getNormalizedTarget 2) (familyProgram 2) rawFrame02Block0121=true := by decide +kernel
theorem rawFrame02Block0121_checked : blockCheck (getRawFrame 2) targetLengths[2]! (getNormalizedTarget 2) rawFrame02Block0121=true := adjacent_block_sound 2 (by decide) rawFrame02Block0121 rawFrame02Block0121_adjacent_checked
theorem rawFrame02Block0121_size_checked : (rawFrame02Block0121.size==256)=true := by decide +kernel
theorem rawFrame02Block0121_boundary_checked : decide (rawFrame02Block0120[rawFrame02Block0120.size-1]!.singletonWord < rawFrame02Block0121[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame02Block0121_checked

theorem rawFrame02Block0122_adjacent_checked : adjacentBlockCheck (getRawFrame 2) targetLengths[2]! (getNormalizedTarget 2) (familyProgram 2) rawFrame02Block0122=true := by decide +kernel
theorem rawFrame02Block0122_checked : blockCheck (getRawFrame 2) targetLengths[2]! (getNormalizedTarget 2) rawFrame02Block0122=true := adjacent_block_sound 2 (by decide) rawFrame02Block0122 rawFrame02Block0122_adjacent_checked
theorem rawFrame02Block0122_size_checked : (rawFrame02Block0122.size==256)=true := by decide +kernel
theorem rawFrame02Block0122_boundary_checked : decide (rawFrame02Block0121[rawFrame02Block0121.size-1]!.singletonWord < rawFrame02Block0122[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame02Block0122_checked

theorem rawFrame02Block0123_adjacent_checked : adjacentBlockCheck (getRawFrame 2) targetLengths[2]! (getNormalizedTarget 2) (familyProgram 2) rawFrame02Block0123=true := by decide +kernel
theorem rawFrame02Block0123_checked : blockCheck (getRawFrame 2) targetLengths[2]! (getNormalizedTarget 2) rawFrame02Block0123=true := adjacent_block_sound 2 (by decide) rawFrame02Block0123 rawFrame02Block0123_adjacent_checked
theorem rawFrame02Block0123_size_checked : (rawFrame02Block0123.size==256)=true := by decide +kernel
theorem rawFrame02Block0123_boundary_checked : decide (rawFrame02Block0122[rawFrame02Block0122.size-1]!.singletonWord < rawFrame02Block0123[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame02Block0123_checked

theorem rawFrame02Block0124_adjacent_checked : adjacentBlockCheck (getRawFrame 2) targetLengths[2]! (getNormalizedTarget 2) (familyProgram 2) rawFrame02Block0124=true := by decide +kernel
theorem rawFrame02Block0124_checked : blockCheck (getRawFrame 2) targetLengths[2]! (getNormalizedTarget 2) rawFrame02Block0124=true := adjacent_block_sound 2 (by decide) rawFrame02Block0124 rawFrame02Block0124_adjacent_checked
theorem rawFrame02Block0124_size_checked : (rawFrame02Block0124.size==256)=true := by decide +kernel
theorem rawFrame02Block0124_boundary_checked : decide (rawFrame02Block0123[rawFrame02Block0123.size-1]!.singletonWord < rawFrame02Block0124[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame02Block0124_checked

theorem rawFrame02Block0125_adjacent_checked : adjacentBlockCheck (getRawFrame 2) targetLengths[2]! (getNormalizedTarget 2) (familyProgram 2) rawFrame02Block0125=true := by decide +kernel
theorem rawFrame02Block0125_checked : blockCheck (getRawFrame 2) targetLengths[2]! (getNormalizedTarget 2) rawFrame02Block0125=true := adjacent_block_sound 2 (by decide) rawFrame02Block0125 rawFrame02Block0125_adjacent_checked
theorem rawFrame02Block0125_size_checked : (rawFrame02Block0125.size==256)=true := by decide +kernel
theorem rawFrame02Block0125_boundary_checked : decide (rawFrame02Block0124[rawFrame02Block0124.size-1]!.singletonWord < rawFrame02Block0125[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame02Block0125_checked

theorem rawFrame02Block0126_adjacent_checked : adjacentBlockCheck (getRawFrame 2) targetLengths[2]! (getNormalizedTarget 2) (familyProgram 2) rawFrame02Block0126=true := by decide +kernel
theorem rawFrame02Block0126_checked : blockCheck (getRawFrame 2) targetLengths[2]! (getNormalizedTarget 2) rawFrame02Block0126=true := adjacent_block_sound 2 (by decide) rawFrame02Block0126 rawFrame02Block0126_adjacent_checked
theorem rawFrame02Block0126_size_checked : (rawFrame02Block0126.size==256)=true := by decide +kernel
theorem rawFrame02Block0126_boundary_checked : decide (rawFrame02Block0125[rawFrame02Block0125.size-1]!.singletonWord < rawFrame02Block0126[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame02Block0126_checked

theorem rawFrame02Block0127_adjacent_checked : adjacentBlockCheck (getRawFrame 2) targetLengths[2]! (getNormalizedTarget 2) (familyProgram 2) rawFrame02Block0127=true := by decide +kernel
theorem rawFrame02Block0127_checked : blockCheck (getRawFrame 2) targetLengths[2]! (getNormalizedTarget 2) rawFrame02Block0127=true := adjacent_block_sound 2 (by decide) rawFrame02Block0127 rawFrame02Block0127_adjacent_checked
theorem rawFrame02Block0127_size_checked : (rawFrame02Block0127.size==256)=true := by decide +kernel
theorem rawFrame02Block0127_boundary_checked : decide (rawFrame02Block0126[rawFrame02Block0126.size-1]!.singletonWord < rawFrame02Block0127[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame02Block0127_checked

end TanukiP62.RawSyndromeCover.CertificateData
