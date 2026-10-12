import P_6_2.output_graph_raw_syndrome_cover_verification.Frame00Part099
import P_6_2.output_graph_raw_syndrome_cover_verification.Frames
import P_6_2.output_graph_raw_syndrome_cover_verification.NormalizedTargets
import P_6_2.output_graph_raw_syndrome_cover_verification.Checks
import P_6_2.output_graph_raw_syndrome_cover_verification.AdjacentListEvaluation
import P_6_2.output_graph_raw_syndrome_cover_verification.Frame00Part098
namespace TanukiP62.RawSyndromeCover.CertificateData
open CoordinateSwapEvaluation
set_option maxHeartbeats 0
set_option maxRecDepth 100000

theorem rawFrame00Block3168_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block3168=true := by decide +kernel
theorem rawFrame00Block3168_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block3168=true := adjacent_block_sound 0 (by decide) rawFrame00Block3168 rawFrame00Block3168_adjacent_checked
theorem rawFrame00Block3168_size_checked : (rawFrame00Block3168.size==256)=true := by decide +kernel
theorem rawFrame00Block3168_boundary_checked : decide (rawFrame00Block3167[rawFrame00Block3167.size-1]!.singletonWord < rawFrame00Block3168[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block3168_checked

theorem rawFrame00Block3169_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block3169=true := by decide +kernel
theorem rawFrame00Block3169_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block3169=true := adjacent_block_sound 0 (by decide) rawFrame00Block3169 rawFrame00Block3169_adjacent_checked
theorem rawFrame00Block3169_size_checked : (rawFrame00Block3169.size==256)=true := by decide +kernel
theorem rawFrame00Block3169_boundary_checked : decide (rawFrame00Block3168[rawFrame00Block3168.size-1]!.singletonWord < rawFrame00Block3169[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block3169_checked

theorem rawFrame00Block3170_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block3170=true := by decide +kernel
theorem rawFrame00Block3170_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block3170=true := adjacent_block_sound 0 (by decide) rawFrame00Block3170 rawFrame00Block3170_adjacent_checked
theorem rawFrame00Block3170_size_checked : (rawFrame00Block3170.size==256)=true := by decide +kernel
theorem rawFrame00Block3170_boundary_checked : decide (rawFrame00Block3169[rawFrame00Block3169.size-1]!.singletonWord < rawFrame00Block3170[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block3170_checked

theorem rawFrame00Block3171_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block3171=true := by decide +kernel
theorem rawFrame00Block3171_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block3171=true := adjacent_block_sound 0 (by decide) rawFrame00Block3171 rawFrame00Block3171_adjacent_checked
theorem rawFrame00Block3171_size_checked : (rawFrame00Block3171.size==256)=true := by decide +kernel
theorem rawFrame00Block3171_boundary_checked : decide (rawFrame00Block3170[rawFrame00Block3170.size-1]!.singletonWord < rawFrame00Block3171[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block3171_checked

theorem rawFrame00Block3172_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block3172=true := by decide +kernel
theorem rawFrame00Block3172_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block3172=true := adjacent_block_sound 0 (by decide) rawFrame00Block3172 rawFrame00Block3172_adjacent_checked
theorem rawFrame00Block3172_size_checked : (rawFrame00Block3172.size==256)=true := by decide +kernel
theorem rawFrame00Block3172_boundary_checked : decide (rawFrame00Block3171[rawFrame00Block3171.size-1]!.singletonWord < rawFrame00Block3172[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block3172_checked

theorem rawFrame00Block3173_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block3173=true := by decide +kernel
theorem rawFrame00Block3173_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block3173=true := adjacent_block_sound 0 (by decide) rawFrame00Block3173 rawFrame00Block3173_adjacent_checked
theorem rawFrame00Block3173_size_checked : (rawFrame00Block3173.size==256)=true := by decide +kernel
theorem rawFrame00Block3173_boundary_checked : decide (rawFrame00Block3172[rawFrame00Block3172.size-1]!.singletonWord < rawFrame00Block3173[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block3173_checked

theorem rawFrame00Block3174_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block3174=true := by decide +kernel
theorem rawFrame00Block3174_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block3174=true := adjacent_block_sound 0 (by decide) rawFrame00Block3174 rawFrame00Block3174_adjacent_checked
theorem rawFrame00Block3174_size_checked : (rawFrame00Block3174.size==256)=true := by decide +kernel
theorem rawFrame00Block3174_boundary_checked : decide (rawFrame00Block3173[rawFrame00Block3173.size-1]!.singletonWord < rawFrame00Block3174[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block3174_checked

theorem rawFrame00Block3175_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block3175=true := by decide +kernel
theorem rawFrame00Block3175_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block3175=true := adjacent_block_sound 0 (by decide) rawFrame00Block3175 rawFrame00Block3175_adjacent_checked
theorem rawFrame00Block3175_size_checked : (rawFrame00Block3175.size==256)=true := by decide +kernel
theorem rawFrame00Block3175_boundary_checked : decide (rawFrame00Block3174[rawFrame00Block3174.size-1]!.singletonWord < rawFrame00Block3175[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block3175_checked

theorem rawFrame00Block3176_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block3176=true := by decide +kernel
theorem rawFrame00Block3176_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block3176=true := adjacent_block_sound 0 (by decide) rawFrame00Block3176 rawFrame00Block3176_adjacent_checked
theorem rawFrame00Block3176_size_checked : (rawFrame00Block3176.size==256)=true := by decide +kernel
theorem rawFrame00Block3176_boundary_checked : decide (rawFrame00Block3175[rawFrame00Block3175.size-1]!.singletonWord < rawFrame00Block3176[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block3176_checked

theorem rawFrame00Block3177_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block3177=true := by decide +kernel
theorem rawFrame00Block3177_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block3177=true := adjacent_block_sound 0 (by decide) rawFrame00Block3177 rawFrame00Block3177_adjacent_checked
theorem rawFrame00Block3177_size_checked : (rawFrame00Block3177.size==256)=true := by decide +kernel
theorem rawFrame00Block3177_boundary_checked : decide (rawFrame00Block3176[rawFrame00Block3176.size-1]!.singletonWord < rawFrame00Block3177[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block3177_checked

theorem rawFrame00Block3178_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block3178=true := by decide +kernel
theorem rawFrame00Block3178_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block3178=true := adjacent_block_sound 0 (by decide) rawFrame00Block3178 rawFrame00Block3178_adjacent_checked
theorem rawFrame00Block3178_size_checked : (rawFrame00Block3178.size==256)=true := by decide +kernel
theorem rawFrame00Block3178_boundary_checked : decide (rawFrame00Block3177[rawFrame00Block3177.size-1]!.singletonWord < rawFrame00Block3178[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block3178_checked

theorem rawFrame00Block3179_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block3179=true := by decide +kernel
theorem rawFrame00Block3179_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block3179=true := adjacent_block_sound 0 (by decide) rawFrame00Block3179 rawFrame00Block3179_adjacent_checked
theorem rawFrame00Block3179_size_checked : (rawFrame00Block3179.size==256)=true := by decide +kernel
theorem rawFrame00Block3179_boundary_checked : decide (rawFrame00Block3178[rawFrame00Block3178.size-1]!.singletonWord < rawFrame00Block3179[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block3179_checked

theorem rawFrame00Block3180_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block3180=true := by decide +kernel
theorem rawFrame00Block3180_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block3180=true := adjacent_block_sound 0 (by decide) rawFrame00Block3180 rawFrame00Block3180_adjacent_checked
theorem rawFrame00Block3180_size_checked : (rawFrame00Block3180.size==256)=true := by decide +kernel
theorem rawFrame00Block3180_boundary_checked : decide (rawFrame00Block3179[rawFrame00Block3179.size-1]!.singletonWord < rawFrame00Block3180[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block3180_checked

theorem rawFrame00Block3181_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block3181=true := by decide +kernel
theorem rawFrame00Block3181_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block3181=true := adjacent_block_sound 0 (by decide) rawFrame00Block3181 rawFrame00Block3181_adjacent_checked
theorem rawFrame00Block3181_size_checked : (rawFrame00Block3181.size==256)=true := by decide +kernel
theorem rawFrame00Block3181_boundary_checked : decide (rawFrame00Block3180[rawFrame00Block3180.size-1]!.singletonWord < rawFrame00Block3181[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block3181_checked

theorem rawFrame00Block3182_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block3182=true := by decide +kernel
theorem rawFrame00Block3182_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block3182=true := adjacent_block_sound 0 (by decide) rawFrame00Block3182 rawFrame00Block3182_adjacent_checked
theorem rawFrame00Block3182_size_checked : (rawFrame00Block3182.size==256)=true := by decide +kernel
theorem rawFrame00Block3182_boundary_checked : decide (rawFrame00Block3181[rawFrame00Block3181.size-1]!.singletonWord < rawFrame00Block3182[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block3182_checked

theorem rawFrame00Block3183_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block3183=true := by decide +kernel
theorem rawFrame00Block3183_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block3183=true := adjacent_block_sound 0 (by decide) rawFrame00Block3183 rawFrame00Block3183_adjacent_checked
theorem rawFrame00Block3183_size_checked : (rawFrame00Block3183.size==256)=true := by decide +kernel
theorem rawFrame00Block3183_boundary_checked : decide (rawFrame00Block3182[rawFrame00Block3182.size-1]!.singletonWord < rawFrame00Block3183[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block3183_checked

theorem rawFrame00Block3184_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block3184=true := by decide +kernel
theorem rawFrame00Block3184_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block3184=true := adjacent_block_sound 0 (by decide) rawFrame00Block3184 rawFrame00Block3184_adjacent_checked
theorem rawFrame00Block3184_size_checked : (rawFrame00Block3184.size==256)=true := by decide +kernel
theorem rawFrame00Block3184_boundary_checked : decide (rawFrame00Block3183[rawFrame00Block3183.size-1]!.singletonWord < rawFrame00Block3184[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block3184_checked

theorem rawFrame00Block3185_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block3185=true := by decide +kernel
theorem rawFrame00Block3185_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block3185=true := adjacent_block_sound 0 (by decide) rawFrame00Block3185 rawFrame00Block3185_adjacent_checked
theorem rawFrame00Block3185_size_checked : (rawFrame00Block3185.size==256)=true := by decide +kernel
theorem rawFrame00Block3185_boundary_checked : decide (rawFrame00Block3184[rawFrame00Block3184.size-1]!.singletonWord < rawFrame00Block3185[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block3185_checked

theorem rawFrame00Block3186_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block3186=true := by decide +kernel
theorem rawFrame00Block3186_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block3186=true := adjacent_block_sound 0 (by decide) rawFrame00Block3186 rawFrame00Block3186_adjacent_checked
theorem rawFrame00Block3186_size_checked : (rawFrame00Block3186.size==256)=true := by decide +kernel
theorem rawFrame00Block3186_boundary_checked : decide (rawFrame00Block3185[rawFrame00Block3185.size-1]!.singletonWord < rawFrame00Block3186[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block3186_checked

theorem rawFrame00Block3187_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block3187=true := by decide +kernel
theorem rawFrame00Block3187_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block3187=true := adjacent_block_sound 0 (by decide) rawFrame00Block3187 rawFrame00Block3187_adjacent_checked
theorem rawFrame00Block3187_size_checked : (rawFrame00Block3187.size==256)=true := by decide +kernel
theorem rawFrame00Block3187_boundary_checked : decide (rawFrame00Block3186[rawFrame00Block3186.size-1]!.singletonWord < rawFrame00Block3187[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block3187_checked

theorem rawFrame00Block3188_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block3188=true := by decide +kernel
theorem rawFrame00Block3188_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block3188=true := adjacent_block_sound 0 (by decide) rawFrame00Block3188 rawFrame00Block3188_adjacent_checked
theorem rawFrame00Block3188_size_checked : (rawFrame00Block3188.size==256)=true := by decide +kernel
theorem rawFrame00Block3188_boundary_checked : decide (rawFrame00Block3187[rawFrame00Block3187.size-1]!.singletonWord < rawFrame00Block3188[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block3188_checked

theorem rawFrame00Block3189_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block3189=true := by decide +kernel
theorem rawFrame00Block3189_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block3189=true := adjacent_block_sound 0 (by decide) rawFrame00Block3189 rawFrame00Block3189_adjacent_checked
theorem rawFrame00Block3189_size_checked : (rawFrame00Block3189.size==256)=true := by decide +kernel
theorem rawFrame00Block3189_boundary_checked : decide (rawFrame00Block3188[rawFrame00Block3188.size-1]!.singletonWord < rawFrame00Block3189[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block3189_checked

theorem rawFrame00Block3190_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block3190=true := by decide +kernel
theorem rawFrame00Block3190_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block3190=true := adjacent_block_sound 0 (by decide) rawFrame00Block3190 rawFrame00Block3190_adjacent_checked
theorem rawFrame00Block3190_size_checked : (rawFrame00Block3190.size==256)=true := by decide +kernel
theorem rawFrame00Block3190_boundary_checked : decide (rawFrame00Block3189[rawFrame00Block3189.size-1]!.singletonWord < rawFrame00Block3190[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block3190_checked

theorem rawFrame00Block3191_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block3191=true := by decide +kernel
theorem rawFrame00Block3191_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block3191=true := adjacent_block_sound 0 (by decide) rawFrame00Block3191 rawFrame00Block3191_adjacent_checked
theorem rawFrame00Block3191_size_checked : (rawFrame00Block3191.size==256)=true := by decide +kernel
theorem rawFrame00Block3191_boundary_checked : decide (rawFrame00Block3190[rawFrame00Block3190.size-1]!.singletonWord < rawFrame00Block3191[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block3191_checked

theorem rawFrame00Block3192_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block3192=true := by decide +kernel
theorem rawFrame00Block3192_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block3192=true := adjacent_block_sound 0 (by decide) rawFrame00Block3192 rawFrame00Block3192_adjacent_checked
theorem rawFrame00Block3192_size_checked : (rawFrame00Block3192.size==256)=true := by decide +kernel
theorem rawFrame00Block3192_boundary_checked : decide (rawFrame00Block3191[rawFrame00Block3191.size-1]!.singletonWord < rawFrame00Block3192[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block3192_checked

theorem rawFrame00Block3193_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block3193=true := by decide +kernel
theorem rawFrame00Block3193_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block3193=true := adjacent_block_sound 0 (by decide) rawFrame00Block3193 rawFrame00Block3193_adjacent_checked
theorem rawFrame00Block3193_size_checked : (rawFrame00Block3193.size==256)=true := by decide +kernel
theorem rawFrame00Block3193_boundary_checked : decide (rawFrame00Block3192[rawFrame00Block3192.size-1]!.singletonWord < rawFrame00Block3193[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block3193_checked

theorem rawFrame00Block3194_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block3194=true := by decide +kernel
theorem rawFrame00Block3194_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block3194=true := adjacent_block_sound 0 (by decide) rawFrame00Block3194 rawFrame00Block3194_adjacent_checked
theorem rawFrame00Block3194_size_checked : (rawFrame00Block3194.size==256)=true := by decide +kernel
theorem rawFrame00Block3194_boundary_checked : decide (rawFrame00Block3193[rawFrame00Block3193.size-1]!.singletonWord < rawFrame00Block3194[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block3194_checked

theorem rawFrame00Block3195_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block3195=true := by decide +kernel
theorem rawFrame00Block3195_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block3195=true := adjacent_block_sound 0 (by decide) rawFrame00Block3195 rawFrame00Block3195_adjacent_checked
theorem rawFrame00Block3195_size_checked : (rawFrame00Block3195.size==256)=true := by decide +kernel
theorem rawFrame00Block3195_boundary_checked : decide (rawFrame00Block3194[rawFrame00Block3194.size-1]!.singletonWord < rawFrame00Block3195[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block3195_checked

theorem rawFrame00Block3196_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block3196=true := by decide +kernel
theorem rawFrame00Block3196_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block3196=true := adjacent_block_sound 0 (by decide) rawFrame00Block3196 rawFrame00Block3196_adjacent_checked
theorem rawFrame00Block3196_size_checked : (rawFrame00Block3196.size==256)=true := by decide +kernel
theorem rawFrame00Block3196_boundary_checked : decide (rawFrame00Block3195[rawFrame00Block3195.size-1]!.singletonWord < rawFrame00Block3196[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block3196_checked

theorem rawFrame00Block3197_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block3197=true := by decide +kernel
theorem rawFrame00Block3197_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block3197=true := adjacent_block_sound 0 (by decide) rawFrame00Block3197 rawFrame00Block3197_adjacent_checked
theorem rawFrame00Block3197_size_checked : (rawFrame00Block3197.size==256)=true := by decide +kernel
theorem rawFrame00Block3197_boundary_checked : decide (rawFrame00Block3196[rawFrame00Block3196.size-1]!.singletonWord < rawFrame00Block3197[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block3197_checked

theorem rawFrame00Block3198_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block3198=true := by decide +kernel
theorem rawFrame00Block3198_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block3198=true := adjacent_block_sound 0 (by decide) rawFrame00Block3198 rawFrame00Block3198_adjacent_checked
theorem rawFrame00Block3198_size_checked : (rawFrame00Block3198.size==256)=true := by decide +kernel
theorem rawFrame00Block3198_boundary_checked : decide (rawFrame00Block3197[rawFrame00Block3197.size-1]!.singletonWord < rawFrame00Block3198[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block3198_checked

theorem rawFrame00Block3199_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block3199=true := by decide +kernel
theorem rawFrame00Block3199_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block3199=true := adjacent_block_sound 0 (by decide) rawFrame00Block3199 rawFrame00Block3199_adjacent_checked
theorem rawFrame00Block3199_size_checked : (rawFrame00Block3199.size==256)=true := by decide +kernel
theorem rawFrame00Block3199_boundary_checked : decide (rawFrame00Block3198[rawFrame00Block3198.size-1]!.singletonWord < rawFrame00Block3199[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block3199_checked

end TanukiP62.RawSyndromeCover.CertificateData
