import P_6_2.output_graph_raw_syndrome_cover_verification.Frame00Part098
import P_6_2.output_graph_raw_syndrome_cover_verification.Frames
import P_6_2.output_graph_raw_syndrome_cover_verification.NormalizedTargets
import P_6_2.output_graph_raw_syndrome_cover_verification.Checks
import P_6_2.output_graph_raw_syndrome_cover_verification.AdjacentListEvaluation
import P_6_2.output_graph_raw_syndrome_cover_verification.Frame00Part097
namespace TanukiP62.RawSyndromeCover.CertificateData
open CoordinateSwapEvaluation
set_option maxHeartbeats 0
set_option maxRecDepth 100000

theorem rawFrame00Block3136_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block3136=true := by decide +kernel
theorem rawFrame00Block3136_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block3136=true := adjacent_block_sound 0 (by decide) rawFrame00Block3136 rawFrame00Block3136_adjacent_checked
theorem rawFrame00Block3136_size_checked : (rawFrame00Block3136.size==256)=true := by decide +kernel
theorem rawFrame00Block3136_boundary_checked : decide (rawFrame00Block3135[rawFrame00Block3135.size-1]!.singletonWord < rawFrame00Block3136[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block3136_checked

theorem rawFrame00Block3137_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block3137=true := by decide +kernel
theorem rawFrame00Block3137_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block3137=true := adjacent_block_sound 0 (by decide) rawFrame00Block3137 rawFrame00Block3137_adjacent_checked
theorem rawFrame00Block3137_size_checked : (rawFrame00Block3137.size==256)=true := by decide +kernel
theorem rawFrame00Block3137_boundary_checked : decide (rawFrame00Block3136[rawFrame00Block3136.size-1]!.singletonWord < rawFrame00Block3137[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block3137_checked

theorem rawFrame00Block3138_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block3138=true := by decide +kernel
theorem rawFrame00Block3138_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block3138=true := adjacent_block_sound 0 (by decide) rawFrame00Block3138 rawFrame00Block3138_adjacent_checked
theorem rawFrame00Block3138_size_checked : (rawFrame00Block3138.size==256)=true := by decide +kernel
theorem rawFrame00Block3138_boundary_checked : decide (rawFrame00Block3137[rawFrame00Block3137.size-1]!.singletonWord < rawFrame00Block3138[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block3138_checked

theorem rawFrame00Block3139_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block3139=true := by decide +kernel
theorem rawFrame00Block3139_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block3139=true := adjacent_block_sound 0 (by decide) rawFrame00Block3139 rawFrame00Block3139_adjacent_checked
theorem rawFrame00Block3139_size_checked : (rawFrame00Block3139.size==256)=true := by decide +kernel
theorem rawFrame00Block3139_boundary_checked : decide (rawFrame00Block3138[rawFrame00Block3138.size-1]!.singletonWord < rawFrame00Block3139[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block3139_checked

theorem rawFrame00Block3140_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block3140=true := by decide +kernel
theorem rawFrame00Block3140_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block3140=true := adjacent_block_sound 0 (by decide) rawFrame00Block3140 rawFrame00Block3140_adjacent_checked
theorem rawFrame00Block3140_size_checked : (rawFrame00Block3140.size==256)=true := by decide +kernel
theorem rawFrame00Block3140_boundary_checked : decide (rawFrame00Block3139[rawFrame00Block3139.size-1]!.singletonWord < rawFrame00Block3140[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block3140_checked

theorem rawFrame00Block3141_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block3141=true := by decide +kernel
theorem rawFrame00Block3141_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block3141=true := adjacent_block_sound 0 (by decide) rawFrame00Block3141 rawFrame00Block3141_adjacent_checked
theorem rawFrame00Block3141_size_checked : (rawFrame00Block3141.size==256)=true := by decide +kernel
theorem rawFrame00Block3141_boundary_checked : decide (rawFrame00Block3140[rawFrame00Block3140.size-1]!.singletonWord < rawFrame00Block3141[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block3141_checked

theorem rawFrame00Block3142_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block3142=true := by decide +kernel
theorem rawFrame00Block3142_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block3142=true := adjacent_block_sound 0 (by decide) rawFrame00Block3142 rawFrame00Block3142_adjacent_checked
theorem rawFrame00Block3142_size_checked : (rawFrame00Block3142.size==256)=true := by decide +kernel
theorem rawFrame00Block3142_boundary_checked : decide (rawFrame00Block3141[rawFrame00Block3141.size-1]!.singletonWord < rawFrame00Block3142[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block3142_checked

theorem rawFrame00Block3143_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block3143=true := by decide +kernel
theorem rawFrame00Block3143_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block3143=true := adjacent_block_sound 0 (by decide) rawFrame00Block3143 rawFrame00Block3143_adjacent_checked
theorem rawFrame00Block3143_size_checked : (rawFrame00Block3143.size==256)=true := by decide +kernel
theorem rawFrame00Block3143_boundary_checked : decide (rawFrame00Block3142[rawFrame00Block3142.size-1]!.singletonWord < rawFrame00Block3143[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block3143_checked

theorem rawFrame00Block3144_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block3144=true := by decide +kernel
theorem rawFrame00Block3144_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block3144=true := adjacent_block_sound 0 (by decide) rawFrame00Block3144 rawFrame00Block3144_adjacent_checked
theorem rawFrame00Block3144_size_checked : (rawFrame00Block3144.size==256)=true := by decide +kernel
theorem rawFrame00Block3144_boundary_checked : decide (rawFrame00Block3143[rawFrame00Block3143.size-1]!.singletonWord < rawFrame00Block3144[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block3144_checked

theorem rawFrame00Block3145_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block3145=true := by decide +kernel
theorem rawFrame00Block3145_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block3145=true := adjacent_block_sound 0 (by decide) rawFrame00Block3145 rawFrame00Block3145_adjacent_checked
theorem rawFrame00Block3145_size_checked : (rawFrame00Block3145.size==256)=true := by decide +kernel
theorem rawFrame00Block3145_boundary_checked : decide (rawFrame00Block3144[rawFrame00Block3144.size-1]!.singletonWord < rawFrame00Block3145[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block3145_checked

theorem rawFrame00Block3146_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block3146=true := by decide +kernel
theorem rawFrame00Block3146_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block3146=true := adjacent_block_sound 0 (by decide) rawFrame00Block3146 rawFrame00Block3146_adjacent_checked
theorem rawFrame00Block3146_size_checked : (rawFrame00Block3146.size==256)=true := by decide +kernel
theorem rawFrame00Block3146_boundary_checked : decide (rawFrame00Block3145[rawFrame00Block3145.size-1]!.singletonWord < rawFrame00Block3146[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block3146_checked

theorem rawFrame00Block3147_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block3147=true := by decide +kernel
theorem rawFrame00Block3147_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block3147=true := adjacent_block_sound 0 (by decide) rawFrame00Block3147 rawFrame00Block3147_adjacent_checked
theorem rawFrame00Block3147_size_checked : (rawFrame00Block3147.size==256)=true := by decide +kernel
theorem rawFrame00Block3147_boundary_checked : decide (rawFrame00Block3146[rawFrame00Block3146.size-1]!.singletonWord < rawFrame00Block3147[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block3147_checked

theorem rawFrame00Block3148_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block3148=true := by decide +kernel
theorem rawFrame00Block3148_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block3148=true := adjacent_block_sound 0 (by decide) rawFrame00Block3148 rawFrame00Block3148_adjacent_checked
theorem rawFrame00Block3148_size_checked : (rawFrame00Block3148.size==256)=true := by decide +kernel
theorem rawFrame00Block3148_boundary_checked : decide (rawFrame00Block3147[rawFrame00Block3147.size-1]!.singletonWord < rawFrame00Block3148[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block3148_checked

theorem rawFrame00Block3149_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block3149=true := by decide +kernel
theorem rawFrame00Block3149_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block3149=true := adjacent_block_sound 0 (by decide) rawFrame00Block3149 rawFrame00Block3149_adjacent_checked
theorem rawFrame00Block3149_size_checked : (rawFrame00Block3149.size==256)=true := by decide +kernel
theorem rawFrame00Block3149_boundary_checked : decide (rawFrame00Block3148[rawFrame00Block3148.size-1]!.singletonWord < rawFrame00Block3149[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block3149_checked

theorem rawFrame00Block3150_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block3150=true := by decide +kernel
theorem rawFrame00Block3150_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block3150=true := adjacent_block_sound 0 (by decide) rawFrame00Block3150 rawFrame00Block3150_adjacent_checked
theorem rawFrame00Block3150_size_checked : (rawFrame00Block3150.size==256)=true := by decide +kernel
theorem rawFrame00Block3150_boundary_checked : decide (rawFrame00Block3149[rawFrame00Block3149.size-1]!.singletonWord < rawFrame00Block3150[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block3150_checked

theorem rawFrame00Block3151_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block3151=true := by decide +kernel
theorem rawFrame00Block3151_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block3151=true := adjacent_block_sound 0 (by decide) rawFrame00Block3151 rawFrame00Block3151_adjacent_checked
theorem rawFrame00Block3151_size_checked : (rawFrame00Block3151.size==256)=true := by decide +kernel
theorem rawFrame00Block3151_boundary_checked : decide (rawFrame00Block3150[rawFrame00Block3150.size-1]!.singletonWord < rawFrame00Block3151[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block3151_checked

theorem rawFrame00Block3152_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block3152=true := by decide +kernel
theorem rawFrame00Block3152_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block3152=true := adjacent_block_sound 0 (by decide) rawFrame00Block3152 rawFrame00Block3152_adjacent_checked
theorem rawFrame00Block3152_size_checked : (rawFrame00Block3152.size==256)=true := by decide +kernel
theorem rawFrame00Block3152_boundary_checked : decide (rawFrame00Block3151[rawFrame00Block3151.size-1]!.singletonWord < rawFrame00Block3152[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block3152_checked

theorem rawFrame00Block3153_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block3153=true := by decide +kernel
theorem rawFrame00Block3153_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block3153=true := adjacent_block_sound 0 (by decide) rawFrame00Block3153 rawFrame00Block3153_adjacent_checked
theorem rawFrame00Block3153_size_checked : (rawFrame00Block3153.size==256)=true := by decide +kernel
theorem rawFrame00Block3153_boundary_checked : decide (rawFrame00Block3152[rawFrame00Block3152.size-1]!.singletonWord < rawFrame00Block3153[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block3153_checked

theorem rawFrame00Block3154_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block3154=true := by decide +kernel
theorem rawFrame00Block3154_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block3154=true := adjacent_block_sound 0 (by decide) rawFrame00Block3154 rawFrame00Block3154_adjacent_checked
theorem rawFrame00Block3154_size_checked : (rawFrame00Block3154.size==256)=true := by decide +kernel
theorem rawFrame00Block3154_boundary_checked : decide (rawFrame00Block3153[rawFrame00Block3153.size-1]!.singletonWord < rawFrame00Block3154[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block3154_checked

theorem rawFrame00Block3155_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block3155=true := by decide +kernel
theorem rawFrame00Block3155_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block3155=true := adjacent_block_sound 0 (by decide) rawFrame00Block3155 rawFrame00Block3155_adjacent_checked
theorem rawFrame00Block3155_size_checked : (rawFrame00Block3155.size==256)=true := by decide +kernel
theorem rawFrame00Block3155_boundary_checked : decide (rawFrame00Block3154[rawFrame00Block3154.size-1]!.singletonWord < rawFrame00Block3155[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block3155_checked

theorem rawFrame00Block3156_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block3156=true := by decide +kernel
theorem rawFrame00Block3156_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block3156=true := adjacent_block_sound 0 (by decide) rawFrame00Block3156 rawFrame00Block3156_adjacent_checked
theorem rawFrame00Block3156_size_checked : (rawFrame00Block3156.size==256)=true := by decide +kernel
theorem rawFrame00Block3156_boundary_checked : decide (rawFrame00Block3155[rawFrame00Block3155.size-1]!.singletonWord < rawFrame00Block3156[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block3156_checked

theorem rawFrame00Block3157_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block3157=true := by decide +kernel
theorem rawFrame00Block3157_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block3157=true := adjacent_block_sound 0 (by decide) rawFrame00Block3157 rawFrame00Block3157_adjacent_checked
theorem rawFrame00Block3157_size_checked : (rawFrame00Block3157.size==256)=true := by decide +kernel
theorem rawFrame00Block3157_boundary_checked : decide (rawFrame00Block3156[rawFrame00Block3156.size-1]!.singletonWord < rawFrame00Block3157[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block3157_checked

theorem rawFrame00Block3158_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block3158=true := by decide +kernel
theorem rawFrame00Block3158_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block3158=true := adjacent_block_sound 0 (by decide) rawFrame00Block3158 rawFrame00Block3158_adjacent_checked
theorem rawFrame00Block3158_size_checked : (rawFrame00Block3158.size==256)=true := by decide +kernel
theorem rawFrame00Block3158_boundary_checked : decide (rawFrame00Block3157[rawFrame00Block3157.size-1]!.singletonWord < rawFrame00Block3158[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block3158_checked

theorem rawFrame00Block3159_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block3159=true := by decide +kernel
theorem rawFrame00Block3159_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block3159=true := adjacent_block_sound 0 (by decide) rawFrame00Block3159 rawFrame00Block3159_adjacent_checked
theorem rawFrame00Block3159_size_checked : (rawFrame00Block3159.size==256)=true := by decide +kernel
theorem rawFrame00Block3159_boundary_checked : decide (rawFrame00Block3158[rawFrame00Block3158.size-1]!.singletonWord < rawFrame00Block3159[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block3159_checked

theorem rawFrame00Block3160_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block3160=true := by decide +kernel
theorem rawFrame00Block3160_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block3160=true := adjacent_block_sound 0 (by decide) rawFrame00Block3160 rawFrame00Block3160_adjacent_checked
theorem rawFrame00Block3160_size_checked : (rawFrame00Block3160.size==256)=true := by decide +kernel
theorem rawFrame00Block3160_boundary_checked : decide (rawFrame00Block3159[rawFrame00Block3159.size-1]!.singletonWord < rawFrame00Block3160[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block3160_checked

theorem rawFrame00Block3161_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block3161=true := by decide +kernel
theorem rawFrame00Block3161_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block3161=true := adjacent_block_sound 0 (by decide) rawFrame00Block3161 rawFrame00Block3161_adjacent_checked
theorem rawFrame00Block3161_size_checked : (rawFrame00Block3161.size==256)=true := by decide +kernel
theorem rawFrame00Block3161_boundary_checked : decide (rawFrame00Block3160[rawFrame00Block3160.size-1]!.singletonWord < rawFrame00Block3161[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block3161_checked

theorem rawFrame00Block3162_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block3162=true := by decide +kernel
theorem rawFrame00Block3162_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block3162=true := adjacent_block_sound 0 (by decide) rawFrame00Block3162 rawFrame00Block3162_adjacent_checked
theorem rawFrame00Block3162_size_checked : (rawFrame00Block3162.size==256)=true := by decide +kernel
theorem rawFrame00Block3162_boundary_checked : decide (rawFrame00Block3161[rawFrame00Block3161.size-1]!.singletonWord < rawFrame00Block3162[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block3162_checked

theorem rawFrame00Block3163_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block3163=true := by decide +kernel
theorem rawFrame00Block3163_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block3163=true := adjacent_block_sound 0 (by decide) rawFrame00Block3163 rawFrame00Block3163_adjacent_checked
theorem rawFrame00Block3163_size_checked : (rawFrame00Block3163.size==256)=true := by decide +kernel
theorem rawFrame00Block3163_boundary_checked : decide (rawFrame00Block3162[rawFrame00Block3162.size-1]!.singletonWord < rawFrame00Block3163[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block3163_checked

theorem rawFrame00Block3164_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block3164=true := by decide +kernel
theorem rawFrame00Block3164_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block3164=true := adjacent_block_sound 0 (by decide) rawFrame00Block3164 rawFrame00Block3164_adjacent_checked
theorem rawFrame00Block3164_size_checked : (rawFrame00Block3164.size==256)=true := by decide +kernel
theorem rawFrame00Block3164_boundary_checked : decide (rawFrame00Block3163[rawFrame00Block3163.size-1]!.singletonWord < rawFrame00Block3164[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block3164_checked

theorem rawFrame00Block3165_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block3165=true := by decide +kernel
theorem rawFrame00Block3165_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block3165=true := adjacent_block_sound 0 (by decide) rawFrame00Block3165 rawFrame00Block3165_adjacent_checked
theorem rawFrame00Block3165_size_checked : (rawFrame00Block3165.size==256)=true := by decide +kernel
theorem rawFrame00Block3165_boundary_checked : decide (rawFrame00Block3164[rawFrame00Block3164.size-1]!.singletonWord < rawFrame00Block3165[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block3165_checked

theorem rawFrame00Block3166_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block3166=true := by decide +kernel
theorem rawFrame00Block3166_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block3166=true := adjacent_block_sound 0 (by decide) rawFrame00Block3166 rawFrame00Block3166_adjacent_checked
theorem rawFrame00Block3166_size_checked : (rawFrame00Block3166.size==256)=true := by decide +kernel
theorem rawFrame00Block3166_boundary_checked : decide (rawFrame00Block3165[rawFrame00Block3165.size-1]!.singletonWord < rawFrame00Block3166[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block3166_checked

theorem rawFrame00Block3167_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block3167=true := by decide +kernel
theorem rawFrame00Block3167_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block3167=true := adjacent_block_sound 0 (by decide) rawFrame00Block3167 rawFrame00Block3167_adjacent_checked
theorem rawFrame00Block3167_size_checked : (rawFrame00Block3167.size==256)=true := by decide +kernel
theorem rawFrame00Block3167_boundary_checked : decide (rawFrame00Block3166[rawFrame00Block3166.size-1]!.singletonWord < rawFrame00Block3167[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block3167_checked

end TanukiP62.RawSyndromeCover.CertificateData
