import P_6_2.output_graph_raw_syndrome_cover_verification.Frame00Part096
import P_6_2.output_graph_raw_syndrome_cover_verification.Frames
import P_6_2.output_graph_raw_syndrome_cover_verification.NormalizedTargets
import P_6_2.output_graph_raw_syndrome_cover_verification.Checks
import P_6_2.output_graph_raw_syndrome_cover_verification.AdjacentListEvaluation
import P_6_2.output_graph_raw_syndrome_cover_verification.Frame00Part095
namespace TanukiP62.RawSyndromeCover.CertificateData
open CoordinateSwapEvaluation
set_option maxHeartbeats 0
set_option maxRecDepth 100000

theorem rawFrame00Block3072_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block3072=true := by decide +kernel
theorem rawFrame00Block3072_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block3072=true := adjacent_block_sound 0 (by decide) rawFrame00Block3072 rawFrame00Block3072_adjacent_checked
theorem rawFrame00Block3072_size_checked : (rawFrame00Block3072.size==256)=true := by decide +kernel
theorem rawFrame00Block3072_boundary_checked : decide (rawFrame00Block3071[rawFrame00Block3071.size-1]!.singletonWord < rawFrame00Block3072[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block3072_checked

theorem rawFrame00Block3073_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block3073=true := by decide +kernel
theorem rawFrame00Block3073_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block3073=true := adjacent_block_sound 0 (by decide) rawFrame00Block3073 rawFrame00Block3073_adjacent_checked
theorem rawFrame00Block3073_size_checked : (rawFrame00Block3073.size==256)=true := by decide +kernel
theorem rawFrame00Block3073_boundary_checked : decide (rawFrame00Block3072[rawFrame00Block3072.size-1]!.singletonWord < rawFrame00Block3073[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block3073_checked

theorem rawFrame00Block3074_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block3074=true := by decide +kernel
theorem rawFrame00Block3074_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block3074=true := adjacent_block_sound 0 (by decide) rawFrame00Block3074 rawFrame00Block3074_adjacent_checked
theorem rawFrame00Block3074_size_checked : (rawFrame00Block3074.size==256)=true := by decide +kernel
theorem rawFrame00Block3074_boundary_checked : decide (rawFrame00Block3073[rawFrame00Block3073.size-1]!.singletonWord < rawFrame00Block3074[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block3074_checked

theorem rawFrame00Block3075_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block3075=true := by decide +kernel
theorem rawFrame00Block3075_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block3075=true := adjacent_block_sound 0 (by decide) rawFrame00Block3075 rawFrame00Block3075_adjacent_checked
theorem rawFrame00Block3075_size_checked : (rawFrame00Block3075.size==256)=true := by decide +kernel
theorem rawFrame00Block3075_boundary_checked : decide (rawFrame00Block3074[rawFrame00Block3074.size-1]!.singletonWord < rawFrame00Block3075[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block3075_checked

theorem rawFrame00Block3076_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block3076=true := by decide +kernel
theorem rawFrame00Block3076_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block3076=true := adjacent_block_sound 0 (by decide) rawFrame00Block3076 rawFrame00Block3076_adjacent_checked
theorem rawFrame00Block3076_size_checked : (rawFrame00Block3076.size==256)=true := by decide +kernel
theorem rawFrame00Block3076_boundary_checked : decide (rawFrame00Block3075[rawFrame00Block3075.size-1]!.singletonWord < rawFrame00Block3076[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block3076_checked

theorem rawFrame00Block3077_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block3077=true := by decide +kernel
theorem rawFrame00Block3077_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block3077=true := adjacent_block_sound 0 (by decide) rawFrame00Block3077 rawFrame00Block3077_adjacent_checked
theorem rawFrame00Block3077_size_checked : (rawFrame00Block3077.size==256)=true := by decide +kernel
theorem rawFrame00Block3077_boundary_checked : decide (rawFrame00Block3076[rawFrame00Block3076.size-1]!.singletonWord < rawFrame00Block3077[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block3077_checked

theorem rawFrame00Block3078_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block3078=true := by decide +kernel
theorem rawFrame00Block3078_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block3078=true := adjacent_block_sound 0 (by decide) rawFrame00Block3078 rawFrame00Block3078_adjacent_checked
theorem rawFrame00Block3078_size_checked : (rawFrame00Block3078.size==256)=true := by decide +kernel
theorem rawFrame00Block3078_boundary_checked : decide (rawFrame00Block3077[rawFrame00Block3077.size-1]!.singletonWord < rawFrame00Block3078[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block3078_checked

theorem rawFrame00Block3079_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block3079=true := by decide +kernel
theorem rawFrame00Block3079_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block3079=true := adjacent_block_sound 0 (by decide) rawFrame00Block3079 rawFrame00Block3079_adjacent_checked
theorem rawFrame00Block3079_size_checked : (rawFrame00Block3079.size==256)=true := by decide +kernel
theorem rawFrame00Block3079_boundary_checked : decide (rawFrame00Block3078[rawFrame00Block3078.size-1]!.singletonWord < rawFrame00Block3079[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block3079_checked

theorem rawFrame00Block3080_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block3080=true := by decide +kernel
theorem rawFrame00Block3080_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block3080=true := adjacent_block_sound 0 (by decide) rawFrame00Block3080 rawFrame00Block3080_adjacent_checked
theorem rawFrame00Block3080_size_checked : (rawFrame00Block3080.size==256)=true := by decide +kernel
theorem rawFrame00Block3080_boundary_checked : decide (rawFrame00Block3079[rawFrame00Block3079.size-1]!.singletonWord < rawFrame00Block3080[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block3080_checked

theorem rawFrame00Block3081_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block3081=true := by decide +kernel
theorem rawFrame00Block3081_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block3081=true := adjacent_block_sound 0 (by decide) rawFrame00Block3081 rawFrame00Block3081_adjacent_checked
theorem rawFrame00Block3081_size_checked : (rawFrame00Block3081.size==256)=true := by decide +kernel
theorem rawFrame00Block3081_boundary_checked : decide (rawFrame00Block3080[rawFrame00Block3080.size-1]!.singletonWord < rawFrame00Block3081[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block3081_checked

theorem rawFrame00Block3082_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block3082=true := by decide +kernel
theorem rawFrame00Block3082_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block3082=true := adjacent_block_sound 0 (by decide) rawFrame00Block3082 rawFrame00Block3082_adjacent_checked
theorem rawFrame00Block3082_size_checked : (rawFrame00Block3082.size==256)=true := by decide +kernel
theorem rawFrame00Block3082_boundary_checked : decide (rawFrame00Block3081[rawFrame00Block3081.size-1]!.singletonWord < rawFrame00Block3082[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block3082_checked

theorem rawFrame00Block3083_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block3083=true := by decide +kernel
theorem rawFrame00Block3083_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block3083=true := adjacent_block_sound 0 (by decide) rawFrame00Block3083 rawFrame00Block3083_adjacent_checked
theorem rawFrame00Block3083_size_checked : (rawFrame00Block3083.size==256)=true := by decide +kernel
theorem rawFrame00Block3083_boundary_checked : decide (rawFrame00Block3082[rawFrame00Block3082.size-1]!.singletonWord < rawFrame00Block3083[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block3083_checked

theorem rawFrame00Block3084_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block3084=true := by decide +kernel
theorem rawFrame00Block3084_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block3084=true := adjacent_block_sound 0 (by decide) rawFrame00Block3084 rawFrame00Block3084_adjacent_checked
theorem rawFrame00Block3084_size_checked : (rawFrame00Block3084.size==256)=true := by decide +kernel
theorem rawFrame00Block3084_boundary_checked : decide (rawFrame00Block3083[rawFrame00Block3083.size-1]!.singletonWord < rawFrame00Block3084[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block3084_checked

theorem rawFrame00Block3085_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block3085=true := by decide +kernel
theorem rawFrame00Block3085_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block3085=true := adjacent_block_sound 0 (by decide) rawFrame00Block3085 rawFrame00Block3085_adjacent_checked
theorem rawFrame00Block3085_size_checked : (rawFrame00Block3085.size==256)=true := by decide +kernel
theorem rawFrame00Block3085_boundary_checked : decide (rawFrame00Block3084[rawFrame00Block3084.size-1]!.singletonWord < rawFrame00Block3085[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block3085_checked

theorem rawFrame00Block3086_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block3086=true := by decide +kernel
theorem rawFrame00Block3086_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block3086=true := adjacent_block_sound 0 (by decide) rawFrame00Block3086 rawFrame00Block3086_adjacent_checked
theorem rawFrame00Block3086_size_checked : (rawFrame00Block3086.size==256)=true := by decide +kernel
theorem rawFrame00Block3086_boundary_checked : decide (rawFrame00Block3085[rawFrame00Block3085.size-1]!.singletonWord < rawFrame00Block3086[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block3086_checked

theorem rawFrame00Block3087_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block3087=true := by decide +kernel
theorem rawFrame00Block3087_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block3087=true := adjacent_block_sound 0 (by decide) rawFrame00Block3087 rawFrame00Block3087_adjacent_checked
theorem rawFrame00Block3087_size_checked : (rawFrame00Block3087.size==256)=true := by decide +kernel
theorem rawFrame00Block3087_boundary_checked : decide (rawFrame00Block3086[rawFrame00Block3086.size-1]!.singletonWord < rawFrame00Block3087[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block3087_checked

theorem rawFrame00Block3088_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block3088=true := by decide +kernel
theorem rawFrame00Block3088_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block3088=true := adjacent_block_sound 0 (by decide) rawFrame00Block3088 rawFrame00Block3088_adjacent_checked
theorem rawFrame00Block3088_size_checked : (rawFrame00Block3088.size==256)=true := by decide +kernel
theorem rawFrame00Block3088_boundary_checked : decide (rawFrame00Block3087[rawFrame00Block3087.size-1]!.singletonWord < rawFrame00Block3088[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block3088_checked

theorem rawFrame00Block3089_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block3089=true := by decide +kernel
theorem rawFrame00Block3089_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block3089=true := adjacent_block_sound 0 (by decide) rawFrame00Block3089 rawFrame00Block3089_adjacent_checked
theorem rawFrame00Block3089_size_checked : (rawFrame00Block3089.size==256)=true := by decide +kernel
theorem rawFrame00Block3089_boundary_checked : decide (rawFrame00Block3088[rawFrame00Block3088.size-1]!.singletonWord < rawFrame00Block3089[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block3089_checked

theorem rawFrame00Block3090_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block3090=true := by decide +kernel
theorem rawFrame00Block3090_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block3090=true := adjacent_block_sound 0 (by decide) rawFrame00Block3090 rawFrame00Block3090_adjacent_checked
theorem rawFrame00Block3090_size_checked : (rawFrame00Block3090.size==256)=true := by decide +kernel
theorem rawFrame00Block3090_boundary_checked : decide (rawFrame00Block3089[rawFrame00Block3089.size-1]!.singletonWord < rawFrame00Block3090[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block3090_checked

theorem rawFrame00Block3091_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block3091=true := by decide +kernel
theorem rawFrame00Block3091_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block3091=true := adjacent_block_sound 0 (by decide) rawFrame00Block3091 rawFrame00Block3091_adjacent_checked
theorem rawFrame00Block3091_size_checked : (rawFrame00Block3091.size==256)=true := by decide +kernel
theorem rawFrame00Block3091_boundary_checked : decide (rawFrame00Block3090[rawFrame00Block3090.size-1]!.singletonWord < rawFrame00Block3091[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block3091_checked

theorem rawFrame00Block3092_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block3092=true := by decide +kernel
theorem rawFrame00Block3092_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block3092=true := adjacent_block_sound 0 (by decide) rawFrame00Block3092 rawFrame00Block3092_adjacent_checked
theorem rawFrame00Block3092_size_checked : (rawFrame00Block3092.size==256)=true := by decide +kernel
theorem rawFrame00Block3092_boundary_checked : decide (rawFrame00Block3091[rawFrame00Block3091.size-1]!.singletonWord < rawFrame00Block3092[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block3092_checked

theorem rawFrame00Block3093_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block3093=true := by decide +kernel
theorem rawFrame00Block3093_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block3093=true := adjacent_block_sound 0 (by decide) rawFrame00Block3093 rawFrame00Block3093_adjacent_checked
theorem rawFrame00Block3093_size_checked : (rawFrame00Block3093.size==256)=true := by decide +kernel
theorem rawFrame00Block3093_boundary_checked : decide (rawFrame00Block3092[rawFrame00Block3092.size-1]!.singletonWord < rawFrame00Block3093[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block3093_checked

theorem rawFrame00Block3094_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block3094=true := by decide +kernel
theorem rawFrame00Block3094_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block3094=true := adjacent_block_sound 0 (by decide) rawFrame00Block3094 rawFrame00Block3094_adjacent_checked
theorem rawFrame00Block3094_size_checked : (rawFrame00Block3094.size==256)=true := by decide +kernel
theorem rawFrame00Block3094_boundary_checked : decide (rawFrame00Block3093[rawFrame00Block3093.size-1]!.singletonWord < rawFrame00Block3094[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block3094_checked

theorem rawFrame00Block3095_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block3095=true := by decide +kernel
theorem rawFrame00Block3095_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block3095=true := adjacent_block_sound 0 (by decide) rawFrame00Block3095 rawFrame00Block3095_adjacent_checked
theorem rawFrame00Block3095_size_checked : (rawFrame00Block3095.size==256)=true := by decide +kernel
theorem rawFrame00Block3095_boundary_checked : decide (rawFrame00Block3094[rawFrame00Block3094.size-1]!.singletonWord < rawFrame00Block3095[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block3095_checked

theorem rawFrame00Block3096_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block3096=true := by decide +kernel
theorem rawFrame00Block3096_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block3096=true := adjacent_block_sound 0 (by decide) rawFrame00Block3096 rawFrame00Block3096_adjacent_checked
theorem rawFrame00Block3096_size_checked : (rawFrame00Block3096.size==256)=true := by decide +kernel
theorem rawFrame00Block3096_boundary_checked : decide (rawFrame00Block3095[rawFrame00Block3095.size-1]!.singletonWord < rawFrame00Block3096[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block3096_checked

theorem rawFrame00Block3097_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block3097=true := by decide +kernel
theorem rawFrame00Block3097_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block3097=true := adjacent_block_sound 0 (by decide) rawFrame00Block3097 rawFrame00Block3097_adjacent_checked
theorem rawFrame00Block3097_size_checked : (rawFrame00Block3097.size==256)=true := by decide +kernel
theorem rawFrame00Block3097_boundary_checked : decide (rawFrame00Block3096[rawFrame00Block3096.size-1]!.singletonWord < rawFrame00Block3097[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block3097_checked

theorem rawFrame00Block3098_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block3098=true := by decide +kernel
theorem rawFrame00Block3098_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block3098=true := adjacent_block_sound 0 (by decide) rawFrame00Block3098 rawFrame00Block3098_adjacent_checked
theorem rawFrame00Block3098_size_checked : (rawFrame00Block3098.size==256)=true := by decide +kernel
theorem rawFrame00Block3098_boundary_checked : decide (rawFrame00Block3097[rawFrame00Block3097.size-1]!.singletonWord < rawFrame00Block3098[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block3098_checked

theorem rawFrame00Block3099_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block3099=true := by decide +kernel
theorem rawFrame00Block3099_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block3099=true := adjacent_block_sound 0 (by decide) rawFrame00Block3099 rawFrame00Block3099_adjacent_checked
theorem rawFrame00Block3099_size_checked : (rawFrame00Block3099.size==256)=true := by decide +kernel
theorem rawFrame00Block3099_boundary_checked : decide (rawFrame00Block3098[rawFrame00Block3098.size-1]!.singletonWord < rawFrame00Block3099[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block3099_checked

theorem rawFrame00Block3100_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block3100=true := by decide +kernel
theorem rawFrame00Block3100_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block3100=true := adjacent_block_sound 0 (by decide) rawFrame00Block3100 rawFrame00Block3100_adjacent_checked
theorem rawFrame00Block3100_size_checked : (rawFrame00Block3100.size==256)=true := by decide +kernel
theorem rawFrame00Block3100_boundary_checked : decide (rawFrame00Block3099[rawFrame00Block3099.size-1]!.singletonWord < rawFrame00Block3100[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block3100_checked

theorem rawFrame00Block3101_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block3101=true := by decide +kernel
theorem rawFrame00Block3101_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block3101=true := adjacent_block_sound 0 (by decide) rawFrame00Block3101 rawFrame00Block3101_adjacent_checked
theorem rawFrame00Block3101_size_checked : (rawFrame00Block3101.size==256)=true := by decide +kernel
theorem rawFrame00Block3101_boundary_checked : decide (rawFrame00Block3100[rawFrame00Block3100.size-1]!.singletonWord < rawFrame00Block3101[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block3101_checked

theorem rawFrame00Block3102_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block3102=true := by decide +kernel
theorem rawFrame00Block3102_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block3102=true := adjacent_block_sound 0 (by decide) rawFrame00Block3102 rawFrame00Block3102_adjacent_checked
theorem rawFrame00Block3102_size_checked : (rawFrame00Block3102.size==256)=true := by decide +kernel
theorem rawFrame00Block3102_boundary_checked : decide (rawFrame00Block3101[rawFrame00Block3101.size-1]!.singletonWord < rawFrame00Block3102[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block3102_checked

theorem rawFrame00Block3103_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block3103=true := by decide +kernel
theorem rawFrame00Block3103_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block3103=true := adjacent_block_sound 0 (by decide) rawFrame00Block3103 rawFrame00Block3103_adjacent_checked
theorem rawFrame00Block3103_size_checked : (rawFrame00Block3103.size==256)=true := by decide +kernel
theorem rawFrame00Block3103_boundary_checked : decide (rawFrame00Block3102[rawFrame00Block3102.size-1]!.singletonWord < rawFrame00Block3103[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block3103_checked

end TanukiP62.RawSyndromeCover.CertificateData
