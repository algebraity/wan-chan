import P_6_2.output_graph_raw_syndrome_cover_verification.Frame00Part128
import P_6_2.output_graph_raw_syndrome_cover_verification.Frames
import P_6_2.output_graph_raw_syndrome_cover_verification.NormalizedTargets
import P_6_2.output_graph_raw_syndrome_cover_verification.Checks
import P_6_2.output_graph_raw_syndrome_cover_verification.AdjacentListEvaluation
import P_6_2.output_graph_raw_syndrome_cover_verification.Frame00Part127
namespace TanukiP62.RawSyndromeCover.CertificateData
open CoordinateSwapEvaluation
set_option maxHeartbeats 0
set_option maxRecDepth 100000

theorem rawFrame00Block4096_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block4096=true := by decide +kernel
theorem rawFrame00Block4096_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block4096=true := adjacent_block_sound 0 (by decide) rawFrame00Block4096 rawFrame00Block4096_adjacent_checked
theorem rawFrame00Block4096_size_checked : (rawFrame00Block4096.size==256)=true := by decide +kernel
theorem rawFrame00Block4096_boundary_checked : decide (rawFrame00Block4095[rawFrame00Block4095.size-1]!.singletonWord < rawFrame00Block4096[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block4096_checked

theorem rawFrame00Block4097_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block4097=true := by decide +kernel
theorem rawFrame00Block4097_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block4097=true := adjacent_block_sound 0 (by decide) rawFrame00Block4097 rawFrame00Block4097_adjacent_checked
theorem rawFrame00Block4097_size_checked : (rawFrame00Block4097.size==256)=true := by decide +kernel
theorem rawFrame00Block4097_boundary_checked : decide (rawFrame00Block4096[rawFrame00Block4096.size-1]!.singletonWord < rawFrame00Block4097[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block4097_checked

theorem rawFrame00Block4098_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block4098=true := by decide +kernel
theorem rawFrame00Block4098_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block4098=true := adjacent_block_sound 0 (by decide) rawFrame00Block4098 rawFrame00Block4098_adjacent_checked
theorem rawFrame00Block4098_size_checked : (rawFrame00Block4098.size==256)=true := by decide +kernel
theorem rawFrame00Block4098_boundary_checked : decide (rawFrame00Block4097[rawFrame00Block4097.size-1]!.singletonWord < rawFrame00Block4098[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block4098_checked

theorem rawFrame00Block4099_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block4099=true := by decide +kernel
theorem rawFrame00Block4099_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block4099=true := adjacent_block_sound 0 (by decide) rawFrame00Block4099 rawFrame00Block4099_adjacent_checked
theorem rawFrame00Block4099_size_checked : (rawFrame00Block4099.size==256)=true := by decide +kernel
theorem rawFrame00Block4099_boundary_checked : decide (rawFrame00Block4098[rawFrame00Block4098.size-1]!.singletonWord < rawFrame00Block4099[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block4099_checked

theorem rawFrame00Block4100_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block4100=true := by decide +kernel
theorem rawFrame00Block4100_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block4100=true := adjacent_block_sound 0 (by decide) rawFrame00Block4100 rawFrame00Block4100_adjacent_checked
theorem rawFrame00Block4100_size_checked : (rawFrame00Block4100.size==256)=true := by decide +kernel
theorem rawFrame00Block4100_boundary_checked : decide (rawFrame00Block4099[rawFrame00Block4099.size-1]!.singletonWord < rawFrame00Block4100[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block4100_checked

theorem rawFrame00Block4101_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block4101=true := by decide +kernel
theorem rawFrame00Block4101_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block4101=true := adjacent_block_sound 0 (by decide) rawFrame00Block4101 rawFrame00Block4101_adjacent_checked
theorem rawFrame00Block4101_size_checked : (rawFrame00Block4101.size==256)=true := by decide +kernel
theorem rawFrame00Block4101_boundary_checked : decide (rawFrame00Block4100[rawFrame00Block4100.size-1]!.singletonWord < rawFrame00Block4101[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block4101_checked

theorem rawFrame00Block4102_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block4102=true := by decide +kernel
theorem rawFrame00Block4102_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block4102=true := adjacent_block_sound 0 (by decide) rawFrame00Block4102 rawFrame00Block4102_adjacent_checked
theorem rawFrame00Block4102_size_checked : (rawFrame00Block4102.size==256)=true := by decide +kernel
theorem rawFrame00Block4102_boundary_checked : decide (rawFrame00Block4101[rawFrame00Block4101.size-1]!.singletonWord < rawFrame00Block4102[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block4102_checked

theorem rawFrame00Block4103_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block4103=true := by decide +kernel
theorem rawFrame00Block4103_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block4103=true := adjacent_block_sound 0 (by decide) rawFrame00Block4103 rawFrame00Block4103_adjacent_checked
theorem rawFrame00Block4103_size_checked : (rawFrame00Block4103.size==256)=true := by decide +kernel
theorem rawFrame00Block4103_boundary_checked : decide (rawFrame00Block4102[rawFrame00Block4102.size-1]!.singletonWord < rawFrame00Block4103[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block4103_checked

theorem rawFrame00Block4104_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block4104=true := by decide +kernel
theorem rawFrame00Block4104_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block4104=true := adjacent_block_sound 0 (by decide) rawFrame00Block4104 rawFrame00Block4104_adjacent_checked
theorem rawFrame00Block4104_size_checked : (rawFrame00Block4104.size==256)=true := by decide +kernel
theorem rawFrame00Block4104_boundary_checked : decide (rawFrame00Block4103[rawFrame00Block4103.size-1]!.singletonWord < rawFrame00Block4104[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block4104_checked

theorem rawFrame00Block4105_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block4105=true := by decide +kernel
theorem rawFrame00Block4105_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block4105=true := adjacent_block_sound 0 (by decide) rawFrame00Block4105 rawFrame00Block4105_adjacent_checked
theorem rawFrame00Block4105_size_checked : (rawFrame00Block4105.size==256)=true := by decide +kernel
theorem rawFrame00Block4105_boundary_checked : decide (rawFrame00Block4104[rawFrame00Block4104.size-1]!.singletonWord < rawFrame00Block4105[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block4105_checked

theorem rawFrame00Block4106_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block4106=true := by decide +kernel
theorem rawFrame00Block4106_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block4106=true := adjacent_block_sound 0 (by decide) rawFrame00Block4106 rawFrame00Block4106_adjacent_checked
theorem rawFrame00Block4106_size_checked : (rawFrame00Block4106.size==256)=true := by decide +kernel
theorem rawFrame00Block4106_boundary_checked : decide (rawFrame00Block4105[rawFrame00Block4105.size-1]!.singletonWord < rawFrame00Block4106[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block4106_checked

theorem rawFrame00Block4107_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block4107=true := by decide +kernel
theorem rawFrame00Block4107_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block4107=true := adjacent_block_sound 0 (by decide) rawFrame00Block4107 rawFrame00Block4107_adjacent_checked
theorem rawFrame00Block4107_size_checked : (rawFrame00Block4107.size==256)=true := by decide +kernel
theorem rawFrame00Block4107_boundary_checked : decide (rawFrame00Block4106[rawFrame00Block4106.size-1]!.singletonWord < rawFrame00Block4107[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block4107_checked

theorem rawFrame00Block4108_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block4108=true := by decide +kernel
theorem rawFrame00Block4108_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block4108=true := adjacent_block_sound 0 (by decide) rawFrame00Block4108 rawFrame00Block4108_adjacent_checked
theorem rawFrame00Block4108_size_checked : (rawFrame00Block4108.size==256)=true := by decide +kernel
theorem rawFrame00Block4108_boundary_checked : decide (rawFrame00Block4107[rawFrame00Block4107.size-1]!.singletonWord < rawFrame00Block4108[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block4108_checked

theorem rawFrame00Block4109_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block4109=true := by decide +kernel
theorem rawFrame00Block4109_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block4109=true := adjacent_block_sound 0 (by decide) rawFrame00Block4109 rawFrame00Block4109_adjacent_checked
theorem rawFrame00Block4109_size_checked : (rawFrame00Block4109.size==256)=true := by decide +kernel
theorem rawFrame00Block4109_boundary_checked : decide (rawFrame00Block4108[rawFrame00Block4108.size-1]!.singletonWord < rawFrame00Block4109[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block4109_checked

theorem rawFrame00Block4110_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block4110=true := by decide +kernel
theorem rawFrame00Block4110_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block4110=true := adjacent_block_sound 0 (by decide) rawFrame00Block4110 rawFrame00Block4110_adjacent_checked
theorem rawFrame00Block4110_size_checked : (rawFrame00Block4110.size==256)=true := by decide +kernel
theorem rawFrame00Block4110_boundary_checked : decide (rawFrame00Block4109[rawFrame00Block4109.size-1]!.singletonWord < rawFrame00Block4110[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block4110_checked

theorem rawFrame00Block4111_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block4111=true := by decide +kernel
theorem rawFrame00Block4111_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block4111=true := adjacent_block_sound 0 (by decide) rawFrame00Block4111 rawFrame00Block4111_adjacent_checked
theorem rawFrame00Block4111_size_checked : (rawFrame00Block4111.size==256)=true := by decide +kernel
theorem rawFrame00Block4111_boundary_checked : decide (rawFrame00Block4110[rawFrame00Block4110.size-1]!.singletonWord < rawFrame00Block4111[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block4111_checked

theorem rawFrame00Block4112_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block4112=true := by decide +kernel
theorem rawFrame00Block4112_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block4112=true := adjacent_block_sound 0 (by decide) rawFrame00Block4112 rawFrame00Block4112_adjacent_checked
theorem rawFrame00Block4112_size_checked : (rawFrame00Block4112.size==256)=true := by decide +kernel
theorem rawFrame00Block4112_boundary_checked : decide (rawFrame00Block4111[rawFrame00Block4111.size-1]!.singletonWord < rawFrame00Block4112[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block4112_checked

theorem rawFrame00Block4113_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block4113=true := by decide +kernel
theorem rawFrame00Block4113_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block4113=true := adjacent_block_sound 0 (by decide) rawFrame00Block4113 rawFrame00Block4113_adjacent_checked
theorem rawFrame00Block4113_size_checked : (rawFrame00Block4113.size==256)=true := by decide +kernel
theorem rawFrame00Block4113_boundary_checked : decide (rawFrame00Block4112[rawFrame00Block4112.size-1]!.singletonWord < rawFrame00Block4113[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block4113_checked

theorem rawFrame00Block4114_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block4114=true := by decide +kernel
theorem rawFrame00Block4114_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block4114=true := adjacent_block_sound 0 (by decide) rawFrame00Block4114 rawFrame00Block4114_adjacent_checked
theorem rawFrame00Block4114_size_checked : (rawFrame00Block4114.size==256)=true := by decide +kernel
theorem rawFrame00Block4114_boundary_checked : decide (rawFrame00Block4113[rawFrame00Block4113.size-1]!.singletonWord < rawFrame00Block4114[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block4114_checked

theorem rawFrame00Block4115_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block4115=true := by decide +kernel
theorem rawFrame00Block4115_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block4115=true := adjacent_block_sound 0 (by decide) rawFrame00Block4115 rawFrame00Block4115_adjacent_checked
theorem rawFrame00Block4115_size_checked : (rawFrame00Block4115.size==256)=true := by decide +kernel
theorem rawFrame00Block4115_boundary_checked : decide (rawFrame00Block4114[rawFrame00Block4114.size-1]!.singletonWord < rawFrame00Block4115[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block4115_checked

theorem rawFrame00Block4116_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block4116=true := by decide +kernel
theorem rawFrame00Block4116_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block4116=true := adjacent_block_sound 0 (by decide) rawFrame00Block4116 rawFrame00Block4116_adjacent_checked
theorem rawFrame00Block4116_size_checked : (rawFrame00Block4116.size==256)=true := by decide +kernel
theorem rawFrame00Block4116_boundary_checked : decide (rawFrame00Block4115[rawFrame00Block4115.size-1]!.singletonWord < rawFrame00Block4116[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block4116_checked

theorem rawFrame00Block4117_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block4117=true := by decide +kernel
theorem rawFrame00Block4117_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block4117=true := adjacent_block_sound 0 (by decide) rawFrame00Block4117 rawFrame00Block4117_adjacent_checked
theorem rawFrame00Block4117_size_checked : (rawFrame00Block4117.size==256)=true := by decide +kernel
theorem rawFrame00Block4117_boundary_checked : decide (rawFrame00Block4116[rawFrame00Block4116.size-1]!.singletonWord < rawFrame00Block4117[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block4117_checked

theorem rawFrame00Block4118_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block4118=true := by decide +kernel
theorem rawFrame00Block4118_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block4118=true := adjacent_block_sound 0 (by decide) rawFrame00Block4118 rawFrame00Block4118_adjacent_checked
theorem rawFrame00Block4118_size_checked : (rawFrame00Block4118.size==256)=true := by decide +kernel
theorem rawFrame00Block4118_boundary_checked : decide (rawFrame00Block4117[rawFrame00Block4117.size-1]!.singletonWord < rawFrame00Block4118[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block4118_checked

theorem rawFrame00Block4119_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block4119=true := by decide +kernel
theorem rawFrame00Block4119_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block4119=true := adjacent_block_sound 0 (by decide) rawFrame00Block4119 rawFrame00Block4119_adjacent_checked
theorem rawFrame00Block4119_size_checked : (rawFrame00Block4119.size==256)=true := by decide +kernel
theorem rawFrame00Block4119_boundary_checked : decide (rawFrame00Block4118[rawFrame00Block4118.size-1]!.singletonWord < rawFrame00Block4119[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block4119_checked

theorem rawFrame00Block4120_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block4120=true := by decide +kernel
theorem rawFrame00Block4120_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block4120=true := adjacent_block_sound 0 (by decide) rawFrame00Block4120 rawFrame00Block4120_adjacent_checked
theorem rawFrame00Block4120_size_checked : (rawFrame00Block4120.size==256)=true := by decide +kernel
theorem rawFrame00Block4120_boundary_checked : decide (rawFrame00Block4119[rawFrame00Block4119.size-1]!.singletonWord < rawFrame00Block4120[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block4120_checked

theorem rawFrame00Block4121_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block4121=true := by decide +kernel
theorem rawFrame00Block4121_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block4121=true := adjacent_block_sound 0 (by decide) rawFrame00Block4121 rawFrame00Block4121_adjacent_checked
theorem rawFrame00Block4121_size_checked : (rawFrame00Block4121.size==256)=true := by decide +kernel
theorem rawFrame00Block4121_boundary_checked : decide (rawFrame00Block4120[rawFrame00Block4120.size-1]!.singletonWord < rawFrame00Block4121[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block4121_checked

theorem rawFrame00Block4122_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block4122=true := by decide +kernel
theorem rawFrame00Block4122_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block4122=true := adjacent_block_sound 0 (by decide) rawFrame00Block4122 rawFrame00Block4122_adjacent_checked
theorem rawFrame00Block4122_size_checked : (rawFrame00Block4122.size==256)=true := by decide +kernel
theorem rawFrame00Block4122_boundary_checked : decide (rawFrame00Block4121[rawFrame00Block4121.size-1]!.singletonWord < rawFrame00Block4122[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block4122_checked

theorem rawFrame00Block4123_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block4123=true := by decide +kernel
theorem rawFrame00Block4123_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block4123=true := adjacent_block_sound 0 (by decide) rawFrame00Block4123 rawFrame00Block4123_adjacent_checked
theorem rawFrame00Block4123_size_checked : (rawFrame00Block4123.size==256)=true := by decide +kernel
theorem rawFrame00Block4123_boundary_checked : decide (rawFrame00Block4122[rawFrame00Block4122.size-1]!.singletonWord < rawFrame00Block4123[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block4123_checked

theorem rawFrame00Block4124_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block4124=true := by decide +kernel
theorem rawFrame00Block4124_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block4124=true := adjacent_block_sound 0 (by decide) rawFrame00Block4124 rawFrame00Block4124_adjacent_checked
theorem rawFrame00Block4124_size_checked : (rawFrame00Block4124.size==256)=true := by decide +kernel
theorem rawFrame00Block4124_boundary_checked : decide (rawFrame00Block4123[rawFrame00Block4123.size-1]!.singletonWord < rawFrame00Block4124[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block4124_checked

theorem rawFrame00Block4125_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block4125=true := by decide +kernel
theorem rawFrame00Block4125_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block4125=true := adjacent_block_sound 0 (by decide) rawFrame00Block4125 rawFrame00Block4125_adjacent_checked
theorem rawFrame00Block4125_size_checked : (rawFrame00Block4125.size==256)=true := by decide +kernel
theorem rawFrame00Block4125_boundary_checked : decide (rawFrame00Block4124[rawFrame00Block4124.size-1]!.singletonWord < rawFrame00Block4125[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block4125_checked

theorem rawFrame00Block4126_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block4126=true := by decide +kernel
theorem rawFrame00Block4126_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block4126=true := adjacent_block_sound 0 (by decide) rawFrame00Block4126 rawFrame00Block4126_adjacent_checked
theorem rawFrame00Block4126_size_checked : (rawFrame00Block4126.size==256)=true := by decide +kernel
theorem rawFrame00Block4126_boundary_checked : decide (rawFrame00Block4125[rawFrame00Block4125.size-1]!.singletonWord < rawFrame00Block4126[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block4126_checked

theorem rawFrame00Block4127_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block4127=true := by decide +kernel
theorem rawFrame00Block4127_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block4127=true := adjacent_block_sound 0 (by decide) rawFrame00Block4127 rawFrame00Block4127_adjacent_checked
theorem rawFrame00Block4127_size_checked : (rawFrame00Block4127.size==256)=true := by decide +kernel
theorem rawFrame00Block4127_boundary_checked : decide (rawFrame00Block4126[rawFrame00Block4126.size-1]!.singletonWord < rawFrame00Block4127[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block4127_checked

end TanukiP62.RawSyndromeCover.CertificateData
