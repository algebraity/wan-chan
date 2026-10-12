import P_6_2.output_graph_raw_syndrome_cover_verification.Frame10Part004
import P_6_2.output_graph_raw_syndrome_cover_verification.Frames
import P_6_2.output_graph_raw_syndrome_cover_verification.NormalizedTargets
import P_6_2.output_graph_raw_syndrome_cover_verification.Checks
import P_6_2.output_graph_raw_syndrome_cover_verification.AdjacentListEvaluation
import P_6_2.output_graph_raw_syndrome_cover_verification.Frame10Part003
namespace TanukiP62.RawSyndromeCover.CertificateData
open CoordinateSwapEvaluation
set_option maxHeartbeats 0
set_option maxRecDepth 100000

theorem rawFrame10Block0128_adjacent_checked : adjacentBlockCheck (getRawFrame 10) targetLengths[10]! (getNormalizedTarget 10) (familyProgram 10) rawFrame10Block0128=true := by decide +kernel
theorem rawFrame10Block0128_checked : blockCheck (getRawFrame 10) targetLengths[10]! (getNormalizedTarget 10) rawFrame10Block0128=true := adjacent_block_sound 10 (by decide) rawFrame10Block0128 rawFrame10Block0128_adjacent_checked
theorem rawFrame10Block0128_size_checked : (rawFrame10Block0128.size==256)=true := by decide +kernel
theorem rawFrame10Block0128_boundary_checked : decide (rawFrame10Block0127[rawFrame10Block0127.size-1]!.singletonWord < rawFrame10Block0128[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame10Block0128_checked

theorem rawFrame10Block0129_adjacent_checked : adjacentBlockCheck (getRawFrame 10) targetLengths[10]! (getNormalizedTarget 10) (familyProgram 10) rawFrame10Block0129=true := by decide +kernel
theorem rawFrame10Block0129_checked : blockCheck (getRawFrame 10) targetLengths[10]! (getNormalizedTarget 10) rawFrame10Block0129=true := adjacent_block_sound 10 (by decide) rawFrame10Block0129 rawFrame10Block0129_adjacent_checked
theorem rawFrame10Block0129_size_checked : (rawFrame10Block0129.size==256)=true := by decide +kernel
theorem rawFrame10Block0129_boundary_checked : decide (rawFrame10Block0128[rawFrame10Block0128.size-1]!.singletonWord < rawFrame10Block0129[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame10Block0129_checked

theorem rawFrame10Block0130_adjacent_checked : adjacentBlockCheck (getRawFrame 10) targetLengths[10]! (getNormalizedTarget 10) (familyProgram 10) rawFrame10Block0130=true := by decide +kernel
theorem rawFrame10Block0130_checked : blockCheck (getRawFrame 10) targetLengths[10]! (getNormalizedTarget 10) rawFrame10Block0130=true := adjacent_block_sound 10 (by decide) rawFrame10Block0130 rawFrame10Block0130_adjacent_checked
theorem rawFrame10Block0130_size_checked : (rawFrame10Block0130.size==256)=true := by decide +kernel
theorem rawFrame10Block0130_boundary_checked : decide (rawFrame10Block0129[rawFrame10Block0129.size-1]!.singletonWord < rawFrame10Block0130[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame10Block0130_checked

theorem rawFrame10Block0131_adjacent_checked : adjacentBlockCheck (getRawFrame 10) targetLengths[10]! (getNormalizedTarget 10) (familyProgram 10) rawFrame10Block0131=true := by decide +kernel
theorem rawFrame10Block0131_checked : blockCheck (getRawFrame 10) targetLengths[10]! (getNormalizedTarget 10) rawFrame10Block0131=true := adjacent_block_sound 10 (by decide) rawFrame10Block0131 rawFrame10Block0131_adjacent_checked
theorem rawFrame10Block0131_size_checked : (rawFrame10Block0131.size==256)=true := by decide +kernel
theorem rawFrame10Block0131_boundary_checked : decide (rawFrame10Block0130[rawFrame10Block0130.size-1]!.singletonWord < rawFrame10Block0131[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame10Block0131_checked

theorem rawFrame10Block0132_adjacent_checked : adjacentBlockCheck (getRawFrame 10) targetLengths[10]! (getNormalizedTarget 10) (familyProgram 10) rawFrame10Block0132=true := by decide +kernel
theorem rawFrame10Block0132_checked : blockCheck (getRawFrame 10) targetLengths[10]! (getNormalizedTarget 10) rawFrame10Block0132=true := adjacent_block_sound 10 (by decide) rawFrame10Block0132 rawFrame10Block0132_adjacent_checked
theorem rawFrame10Block0132_size_checked : (rawFrame10Block0132.size==256)=true := by decide +kernel
theorem rawFrame10Block0132_boundary_checked : decide (rawFrame10Block0131[rawFrame10Block0131.size-1]!.singletonWord < rawFrame10Block0132[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame10Block0132_checked

theorem rawFrame10Block0133_adjacent_checked : adjacentBlockCheck (getRawFrame 10) targetLengths[10]! (getNormalizedTarget 10) (familyProgram 10) rawFrame10Block0133=true := by decide +kernel
theorem rawFrame10Block0133_checked : blockCheck (getRawFrame 10) targetLengths[10]! (getNormalizedTarget 10) rawFrame10Block0133=true := adjacent_block_sound 10 (by decide) rawFrame10Block0133 rawFrame10Block0133_adjacent_checked
theorem rawFrame10Block0133_size_checked : (rawFrame10Block0133.size==256)=true := by decide +kernel
theorem rawFrame10Block0133_boundary_checked : decide (rawFrame10Block0132[rawFrame10Block0132.size-1]!.singletonWord < rawFrame10Block0133[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame10Block0133_checked

theorem rawFrame10Block0134_adjacent_checked : adjacentBlockCheck (getRawFrame 10) targetLengths[10]! (getNormalizedTarget 10) (familyProgram 10) rawFrame10Block0134=true := by decide +kernel
theorem rawFrame10Block0134_checked : blockCheck (getRawFrame 10) targetLengths[10]! (getNormalizedTarget 10) rawFrame10Block0134=true := adjacent_block_sound 10 (by decide) rawFrame10Block0134 rawFrame10Block0134_adjacent_checked
theorem rawFrame10Block0134_size_checked : (rawFrame10Block0134.size==256)=true := by decide +kernel
theorem rawFrame10Block0134_boundary_checked : decide (rawFrame10Block0133[rawFrame10Block0133.size-1]!.singletonWord < rawFrame10Block0134[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame10Block0134_checked

theorem rawFrame10Block0135_adjacent_checked : adjacentBlockCheck (getRawFrame 10) targetLengths[10]! (getNormalizedTarget 10) (familyProgram 10) rawFrame10Block0135=true := by decide +kernel
theorem rawFrame10Block0135_checked : blockCheck (getRawFrame 10) targetLengths[10]! (getNormalizedTarget 10) rawFrame10Block0135=true := adjacent_block_sound 10 (by decide) rawFrame10Block0135 rawFrame10Block0135_adjacent_checked
theorem rawFrame10Block0135_size_checked : (rawFrame10Block0135.size==256)=true := by decide +kernel
theorem rawFrame10Block0135_boundary_checked : decide (rawFrame10Block0134[rawFrame10Block0134.size-1]!.singletonWord < rawFrame10Block0135[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame10Block0135_checked

theorem rawFrame10Block0136_adjacent_checked : adjacentBlockCheck (getRawFrame 10) targetLengths[10]! (getNormalizedTarget 10) (familyProgram 10) rawFrame10Block0136=true := by decide +kernel
theorem rawFrame10Block0136_checked : blockCheck (getRawFrame 10) targetLengths[10]! (getNormalizedTarget 10) rawFrame10Block0136=true := adjacent_block_sound 10 (by decide) rawFrame10Block0136 rawFrame10Block0136_adjacent_checked
theorem rawFrame10Block0136_size_checked : (rawFrame10Block0136.size==256)=true := by decide +kernel
theorem rawFrame10Block0136_boundary_checked : decide (rawFrame10Block0135[rawFrame10Block0135.size-1]!.singletonWord < rawFrame10Block0136[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame10Block0136_checked

theorem rawFrame10Block0137_adjacent_checked : adjacentBlockCheck (getRawFrame 10) targetLengths[10]! (getNormalizedTarget 10) (familyProgram 10) rawFrame10Block0137=true := by decide +kernel
theorem rawFrame10Block0137_checked : blockCheck (getRawFrame 10) targetLengths[10]! (getNormalizedTarget 10) rawFrame10Block0137=true := adjacent_block_sound 10 (by decide) rawFrame10Block0137 rawFrame10Block0137_adjacent_checked
theorem rawFrame10Block0137_size_checked : (rawFrame10Block0137.size==256)=true := by decide +kernel
theorem rawFrame10Block0137_boundary_checked : decide (rawFrame10Block0136[rawFrame10Block0136.size-1]!.singletonWord < rawFrame10Block0137[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame10Block0137_checked

theorem rawFrame10Block0138_adjacent_checked : adjacentBlockCheck (getRawFrame 10) targetLengths[10]! (getNormalizedTarget 10) (familyProgram 10) rawFrame10Block0138=true := by decide +kernel
theorem rawFrame10Block0138_checked : blockCheck (getRawFrame 10) targetLengths[10]! (getNormalizedTarget 10) rawFrame10Block0138=true := adjacent_block_sound 10 (by decide) rawFrame10Block0138 rawFrame10Block0138_adjacent_checked
theorem rawFrame10Block0138_size_checked : (rawFrame10Block0138.size==256)=true := by decide +kernel
theorem rawFrame10Block0138_boundary_checked : decide (rawFrame10Block0137[rawFrame10Block0137.size-1]!.singletonWord < rawFrame10Block0138[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame10Block0138_checked

theorem rawFrame10Block0139_adjacent_checked : adjacentBlockCheck (getRawFrame 10) targetLengths[10]! (getNormalizedTarget 10) (familyProgram 10) rawFrame10Block0139=true := by decide +kernel
theorem rawFrame10Block0139_checked : blockCheck (getRawFrame 10) targetLengths[10]! (getNormalizedTarget 10) rawFrame10Block0139=true := adjacent_block_sound 10 (by decide) rawFrame10Block0139 rawFrame10Block0139_adjacent_checked
theorem rawFrame10Block0139_size_checked : (rawFrame10Block0139.size==256)=true := by decide +kernel
theorem rawFrame10Block0139_boundary_checked : decide (rawFrame10Block0138[rawFrame10Block0138.size-1]!.singletonWord < rawFrame10Block0139[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame10Block0139_checked

theorem rawFrame10Block0140_adjacent_checked : adjacentBlockCheck (getRawFrame 10) targetLengths[10]! (getNormalizedTarget 10) (familyProgram 10) rawFrame10Block0140=true := by decide +kernel
theorem rawFrame10Block0140_checked : blockCheck (getRawFrame 10) targetLengths[10]! (getNormalizedTarget 10) rawFrame10Block0140=true := adjacent_block_sound 10 (by decide) rawFrame10Block0140 rawFrame10Block0140_adjacent_checked
theorem rawFrame10Block0140_size_checked : (rawFrame10Block0140.size==256)=true := by decide +kernel
theorem rawFrame10Block0140_boundary_checked : decide (rawFrame10Block0139[rawFrame10Block0139.size-1]!.singletonWord < rawFrame10Block0140[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame10Block0140_checked

theorem rawFrame10Block0141_adjacent_checked : adjacentBlockCheck (getRawFrame 10) targetLengths[10]! (getNormalizedTarget 10) (familyProgram 10) rawFrame10Block0141=true := by decide +kernel
theorem rawFrame10Block0141_checked : blockCheck (getRawFrame 10) targetLengths[10]! (getNormalizedTarget 10) rawFrame10Block0141=true := adjacent_block_sound 10 (by decide) rawFrame10Block0141 rawFrame10Block0141_adjacent_checked
theorem rawFrame10Block0141_size_checked : (rawFrame10Block0141.size==256)=true := by decide +kernel
theorem rawFrame10Block0141_boundary_checked : decide (rawFrame10Block0140[rawFrame10Block0140.size-1]!.singletonWord < rawFrame10Block0141[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame10Block0141_checked

theorem rawFrame10Block0142_adjacent_checked : adjacentBlockCheck (getRawFrame 10) targetLengths[10]! (getNormalizedTarget 10) (familyProgram 10) rawFrame10Block0142=true := by decide +kernel
theorem rawFrame10Block0142_checked : blockCheck (getRawFrame 10) targetLengths[10]! (getNormalizedTarget 10) rawFrame10Block0142=true := adjacent_block_sound 10 (by decide) rawFrame10Block0142 rawFrame10Block0142_adjacent_checked
theorem rawFrame10Block0142_size_checked : (rawFrame10Block0142.size==256)=true := by decide +kernel
theorem rawFrame10Block0142_boundary_checked : decide (rawFrame10Block0141[rawFrame10Block0141.size-1]!.singletonWord < rawFrame10Block0142[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame10Block0142_checked

theorem rawFrame10Block0143_adjacent_checked : adjacentBlockCheck (getRawFrame 10) targetLengths[10]! (getNormalizedTarget 10) (familyProgram 10) rawFrame10Block0143=true := by decide +kernel
theorem rawFrame10Block0143_checked : blockCheck (getRawFrame 10) targetLengths[10]! (getNormalizedTarget 10) rawFrame10Block0143=true := adjacent_block_sound 10 (by decide) rawFrame10Block0143 rawFrame10Block0143_adjacent_checked
theorem rawFrame10Block0143_size_checked : (rawFrame10Block0143.size==256)=true := by decide +kernel
theorem rawFrame10Block0143_boundary_checked : decide (rawFrame10Block0142[rawFrame10Block0142.size-1]!.singletonWord < rawFrame10Block0143[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame10Block0143_checked

theorem rawFrame10Block0144_adjacent_checked : adjacentBlockCheck (getRawFrame 10) targetLengths[10]! (getNormalizedTarget 10) (familyProgram 10) rawFrame10Block0144=true := by decide +kernel
theorem rawFrame10Block0144_checked : blockCheck (getRawFrame 10) targetLengths[10]! (getNormalizedTarget 10) rawFrame10Block0144=true := adjacent_block_sound 10 (by decide) rawFrame10Block0144 rawFrame10Block0144_adjacent_checked
theorem rawFrame10Block0144_size_checked : (rawFrame10Block0144.size==256)=true := by decide +kernel
theorem rawFrame10Block0144_boundary_checked : decide (rawFrame10Block0143[rawFrame10Block0143.size-1]!.singletonWord < rawFrame10Block0144[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame10Block0144_checked

theorem rawFrame10Block0145_adjacent_checked : adjacentBlockCheck (getRawFrame 10) targetLengths[10]! (getNormalizedTarget 10) (familyProgram 10) rawFrame10Block0145=true := by decide +kernel
theorem rawFrame10Block0145_checked : blockCheck (getRawFrame 10) targetLengths[10]! (getNormalizedTarget 10) rawFrame10Block0145=true := adjacent_block_sound 10 (by decide) rawFrame10Block0145 rawFrame10Block0145_adjacent_checked
theorem rawFrame10Block0145_size_checked : (rawFrame10Block0145.size==256)=true := by decide +kernel
theorem rawFrame10Block0145_boundary_checked : decide (rawFrame10Block0144[rawFrame10Block0144.size-1]!.singletonWord < rawFrame10Block0145[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame10Block0145_checked

theorem rawFrame10Block0146_adjacent_checked : adjacentBlockCheck (getRawFrame 10) targetLengths[10]! (getNormalizedTarget 10) (familyProgram 10) rawFrame10Block0146=true := by decide +kernel
theorem rawFrame10Block0146_checked : blockCheck (getRawFrame 10) targetLengths[10]! (getNormalizedTarget 10) rawFrame10Block0146=true := adjacent_block_sound 10 (by decide) rawFrame10Block0146 rawFrame10Block0146_adjacent_checked
theorem rawFrame10Block0146_size_checked : (rawFrame10Block0146.size==256)=true := by decide +kernel
theorem rawFrame10Block0146_boundary_checked : decide (rawFrame10Block0145[rawFrame10Block0145.size-1]!.singletonWord < rawFrame10Block0146[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame10Block0146_checked

theorem rawFrame10Block0147_adjacent_checked : adjacentBlockCheck (getRawFrame 10) targetLengths[10]! (getNormalizedTarget 10) (familyProgram 10) rawFrame10Block0147=true := by decide +kernel
theorem rawFrame10Block0147_checked : blockCheck (getRawFrame 10) targetLengths[10]! (getNormalizedTarget 10) rawFrame10Block0147=true := adjacent_block_sound 10 (by decide) rawFrame10Block0147 rawFrame10Block0147_adjacent_checked
theorem rawFrame10Block0147_size_checked : (rawFrame10Block0147.size==256)=true := by decide +kernel
theorem rawFrame10Block0147_boundary_checked : decide (rawFrame10Block0146[rawFrame10Block0146.size-1]!.singletonWord < rawFrame10Block0147[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame10Block0147_checked

theorem rawFrame10Block0148_adjacent_checked : adjacentBlockCheck (getRawFrame 10) targetLengths[10]! (getNormalizedTarget 10) (familyProgram 10) rawFrame10Block0148=true := by decide +kernel
theorem rawFrame10Block0148_checked : blockCheck (getRawFrame 10) targetLengths[10]! (getNormalizedTarget 10) rawFrame10Block0148=true := adjacent_block_sound 10 (by decide) rawFrame10Block0148 rawFrame10Block0148_adjacent_checked
theorem rawFrame10Block0148_size_checked : (rawFrame10Block0148.size==256)=true := by decide +kernel
theorem rawFrame10Block0148_boundary_checked : decide (rawFrame10Block0147[rawFrame10Block0147.size-1]!.singletonWord < rawFrame10Block0148[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame10Block0148_checked

theorem rawFrame10Block0149_adjacent_checked : adjacentBlockCheck (getRawFrame 10) targetLengths[10]! (getNormalizedTarget 10) (familyProgram 10) rawFrame10Block0149=true := by decide +kernel
theorem rawFrame10Block0149_checked : blockCheck (getRawFrame 10) targetLengths[10]! (getNormalizedTarget 10) rawFrame10Block0149=true := adjacent_block_sound 10 (by decide) rawFrame10Block0149 rawFrame10Block0149_adjacent_checked
theorem rawFrame10Block0149_size_checked : (rawFrame10Block0149.size==256)=true := by decide +kernel
theorem rawFrame10Block0149_boundary_checked : decide (rawFrame10Block0148[rawFrame10Block0148.size-1]!.singletonWord < rawFrame10Block0149[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame10Block0149_checked

theorem rawFrame10Block0150_adjacent_checked : adjacentBlockCheck (getRawFrame 10) targetLengths[10]! (getNormalizedTarget 10) (familyProgram 10) rawFrame10Block0150=true := by decide +kernel
theorem rawFrame10Block0150_checked : blockCheck (getRawFrame 10) targetLengths[10]! (getNormalizedTarget 10) rawFrame10Block0150=true := adjacent_block_sound 10 (by decide) rawFrame10Block0150 rawFrame10Block0150_adjacent_checked
theorem rawFrame10Block0150_size_checked : (rawFrame10Block0150.size==256)=true := by decide +kernel
theorem rawFrame10Block0150_boundary_checked : decide (rawFrame10Block0149[rawFrame10Block0149.size-1]!.singletonWord < rawFrame10Block0150[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame10Block0150_checked

theorem rawFrame10Block0151_adjacent_checked : adjacentBlockCheck (getRawFrame 10) targetLengths[10]! (getNormalizedTarget 10) (familyProgram 10) rawFrame10Block0151=true := by decide +kernel
theorem rawFrame10Block0151_checked : blockCheck (getRawFrame 10) targetLengths[10]! (getNormalizedTarget 10) rawFrame10Block0151=true := adjacent_block_sound 10 (by decide) rawFrame10Block0151 rawFrame10Block0151_adjacent_checked
theorem rawFrame10Block0151_size_checked : (rawFrame10Block0151.size==256)=true := by decide +kernel
theorem rawFrame10Block0151_boundary_checked : decide (rawFrame10Block0150[rawFrame10Block0150.size-1]!.singletonWord < rawFrame10Block0151[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame10Block0151_checked

theorem rawFrame10Block0152_adjacent_checked : adjacentBlockCheck (getRawFrame 10) targetLengths[10]! (getNormalizedTarget 10) (familyProgram 10) rawFrame10Block0152=true := by decide +kernel
theorem rawFrame10Block0152_checked : blockCheck (getRawFrame 10) targetLengths[10]! (getNormalizedTarget 10) rawFrame10Block0152=true := adjacent_block_sound 10 (by decide) rawFrame10Block0152 rawFrame10Block0152_adjacent_checked
theorem rawFrame10Block0152_size_checked : (rawFrame10Block0152.size==256)=true := by decide +kernel
theorem rawFrame10Block0152_boundary_checked : decide (rawFrame10Block0151[rawFrame10Block0151.size-1]!.singletonWord < rawFrame10Block0152[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame10Block0152_checked

theorem rawFrame10Block0153_adjacent_checked : adjacentBlockCheck (getRawFrame 10) targetLengths[10]! (getNormalizedTarget 10) (familyProgram 10) rawFrame10Block0153=true := by decide +kernel
theorem rawFrame10Block0153_checked : blockCheck (getRawFrame 10) targetLengths[10]! (getNormalizedTarget 10) rawFrame10Block0153=true := adjacent_block_sound 10 (by decide) rawFrame10Block0153 rawFrame10Block0153_adjacent_checked
theorem rawFrame10Block0153_size_checked : (rawFrame10Block0153.size==256)=true := by decide +kernel
theorem rawFrame10Block0153_boundary_checked : decide (rawFrame10Block0152[rawFrame10Block0152.size-1]!.singletonWord < rawFrame10Block0153[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame10Block0153_checked

theorem rawFrame10Block0154_adjacent_checked : adjacentBlockCheck (getRawFrame 10) targetLengths[10]! (getNormalizedTarget 10) (familyProgram 10) rawFrame10Block0154=true := by decide +kernel
theorem rawFrame10Block0154_checked : blockCheck (getRawFrame 10) targetLengths[10]! (getNormalizedTarget 10) rawFrame10Block0154=true := adjacent_block_sound 10 (by decide) rawFrame10Block0154 rawFrame10Block0154_adjacent_checked
theorem rawFrame10Block0154_size_checked : (rawFrame10Block0154.size==256)=true := by decide +kernel
theorem rawFrame10Block0154_boundary_checked : decide (rawFrame10Block0153[rawFrame10Block0153.size-1]!.singletonWord < rawFrame10Block0154[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame10Block0154_checked

theorem rawFrame10Block0155_adjacent_checked : adjacentBlockCheck (getRawFrame 10) targetLengths[10]! (getNormalizedTarget 10) (familyProgram 10) rawFrame10Block0155=true := by decide +kernel
theorem rawFrame10Block0155_checked : blockCheck (getRawFrame 10) targetLengths[10]! (getNormalizedTarget 10) rawFrame10Block0155=true := adjacent_block_sound 10 (by decide) rawFrame10Block0155 rawFrame10Block0155_adjacent_checked
theorem rawFrame10Block0155_size_checked : (rawFrame10Block0155.size==256)=true := by decide +kernel
theorem rawFrame10Block0155_boundary_checked : decide (rawFrame10Block0154[rawFrame10Block0154.size-1]!.singletonWord < rawFrame10Block0155[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame10Block0155_checked

theorem rawFrame10Block0156_adjacent_checked : adjacentBlockCheck (getRawFrame 10) targetLengths[10]! (getNormalizedTarget 10) (familyProgram 10) rawFrame10Block0156=true := by decide +kernel
theorem rawFrame10Block0156_checked : blockCheck (getRawFrame 10) targetLengths[10]! (getNormalizedTarget 10) rawFrame10Block0156=true := adjacent_block_sound 10 (by decide) rawFrame10Block0156 rawFrame10Block0156_adjacent_checked
theorem rawFrame10Block0156_size_checked : (rawFrame10Block0156.size==256)=true := by decide +kernel
theorem rawFrame10Block0156_boundary_checked : decide (rawFrame10Block0155[rawFrame10Block0155.size-1]!.singletonWord < rawFrame10Block0156[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame10Block0156_checked

theorem rawFrame10Block0157_adjacent_checked : adjacentBlockCheck (getRawFrame 10) targetLengths[10]! (getNormalizedTarget 10) (familyProgram 10) rawFrame10Block0157=true := by decide +kernel
theorem rawFrame10Block0157_checked : blockCheck (getRawFrame 10) targetLengths[10]! (getNormalizedTarget 10) rawFrame10Block0157=true := adjacent_block_sound 10 (by decide) rawFrame10Block0157 rawFrame10Block0157_adjacent_checked
theorem rawFrame10Block0157_size_checked : (rawFrame10Block0157.size==256)=true := by decide +kernel
theorem rawFrame10Block0157_boundary_checked : decide (rawFrame10Block0156[rawFrame10Block0156.size-1]!.singletonWord < rawFrame10Block0157[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame10Block0157_checked

theorem rawFrame10Block0158_adjacent_checked : adjacentBlockCheck (getRawFrame 10) targetLengths[10]! (getNormalizedTarget 10) (familyProgram 10) rawFrame10Block0158=true := by decide +kernel
theorem rawFrame10Block0158_checked : blockCheck (getRawFrame 10) targetLengths[10]! (getNormalizedTarget 10) rawFrame10Block0158=true := adjacent_block_sound 10 (by decide) rawFrame10Block0158 rawFrame10Block0158_adjacent_checked
theorem rawFrame10Block0158_size_checked : (rawFrame10Block0158.size==256)=true := by decide +kernel
theorem rawFrame10Block0158_boundary_checked : decide (rawFrame10Block0157[rawFrame10Block0157.size-1]!.singletonWord < rawFrame10Block0158[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame10Block0158_checked

theorem rawFrame10Block0159_adjacent_checked : adjacentBlockCheck (getRawFrame 10) targetLengths[10]! (getNormalizedTarget 10) (familyProgram 10) rawFrame10Block0159=true := by decide +kernel
theorem rawFrame10Block0159_checked : blockCheck (getRawFrame 10) targetLengths[10]! (getNormalizedTarget 10) rawFrame10Block0159=true := adjacent_block_sound 10 (by decide) rawFrame10Block0159 rawFrame10Block0159_adjacent_checked
theorem rawFrame10Block0159_size_checked : (rawFrame10Block0159.size==256)=true := by decide +kernel
theorem rawFrame10Block0159_boundary_checked : decide (rawFrame10Block0158[rawFrame10Block0158.size-1]!.singletonWord < rawFrame10Block0159[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame10Block0159_checked

end TanukiP62.RawSyndromeCover.CertificateData
