import P_6_2.output_graph_raw_syndrome_cover_verification.Frame00Part091
import P_6_2.output_graph_raw_syndrome_cover_verification.Frames
import P_6_2.output_graph_raw_syndrome_cover_verification.NormalizedTargets
import P_6_2.output_graph_raw_syndrome_cover_verification.Checks
import P_6_2.output_graph_raw_syndrome_cover_verification.AdjacentListEvaluation
import P_6_2.output_graph_raw_syndrome_cover_verification.Frame00Part090
namespace TanukiP62.RawSyndromeCover.CertificateData
open CoordinateSwapEvaluation
set_option maxHeartbeats 0
set_option maxRecDepth 100000

theorem rawFrame00Block2912_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block2912=true := by decide +kernel
theorem rawFrame00Block2912_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block2912=true := adjacent_block_sound 0 (by decide) rawFrame00Block2912 rawFrame00Block2912_adjacent_checked
theorem rawFrame00Block2912_size_checked : (rawFrame00Block2912.size==256)=true := by decide +kernel
theorem rawFrame00Block2912_boundary_checked : decide (rawFrame00Block2911[rawFrame00Block2911.size-1]!.singletonWord < rawFrame00Block2912[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block2912_checked

theorem rawFrame00Block2913_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block2913=true := by decide +kernel
theorem rawFrame00Block2913_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block2913=true := adjacent_block_sound 0 (by decide) rawFrame00Block2913 rawFrame00Block2913_adjacent_checked
theorem rawFrame00Block2913_size_checked : (rawFrame00Block2913.size==256)=true := by decide +kernel
theorem rawFrame00Block2913_boundary_checked : decide (rawFrame00Block2912[rawFrame00Block2912.size-1]!.singletonWord < rawFrame00Block2913[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block2913_checked

theorem rawFrame00Block2914_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block2914=true := by decide +kernel
theorem rawFrame00Block2914_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block2914=true := adjacent_block_sound 0 (by decide) rawFrame00Block2914 rawFrame00Block2914_adjacent_checked
theorem rawFrame00Block2914_size_checked : (rawFrame00Block2914.size==256)=true := by decide +kernel
theorem rawFrame00Block2914_boundary_checked : decide (rawFrame00Block2913[rawFrame00Block2913.size-1]!.singletonWord < rawFrame00Block2914[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block2914_checked

theorem rawFrame00Block2915_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block2915=true := by decide +kernel
theorem rawFrame00Block2915_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block2915=true := adjacent_block_sound 0 (by decide) rawFrame00Block2915 rawFrame00Block2915_adjacent_checked
theorem rawFrame00Block2915_size_checked : (rawFrame00Block2915.size==256)=true := by decide +kernel
theorem rawFrame00Block2915_boundary_checked : decide (rawFrame00Block2914[rawFrame00Block2914.size-1]!.singletonWord < rawFrame00Block2915[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block2915_checked

theorem rawFrame00Block2916_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block2916=true := by decide +kernel
theorem rawFrame00Block2916_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block2916=true := adjacent_block_sound 0 (by decide) rawFrame00Block2916 rawFrame00Block2916_adjacent_checked
theorem rawFrame00Block2916_size_checked : (rawFrame00Block2916.size==256)=true := by decide +kernel
theorem rawFrame00Block2916_boundary_checked : decide (rawFrame00Block2915[rawFrame00Block2915.size-1]!.singletonWord < rawFrame00Block2916[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block2916_checked

theorem rawFrame00Block2917_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block2917=true := by decide +kernel
theorem rawFrame00Block2917_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block2917=true := adjacent_block_sound 0 (by decide) rawFrame00Block2917 rawFrame00Block2917_adjacent_checked
theorem rawFrame00Block2917_size_checked : (rawFrame00Block2917.size==256)=true := by decide +kernel
theorem rawFrame00Block2917_boundary_checked : decide (rawFrame00Block2916[rawFrame00Block2916.size-1]!.singletonWord < rawFrame00Block2917[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block2917_checked

theorem rawFrame00Block2918_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block2918=true := by decide +kernel
theorem rawFrame00Block2918_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block2918=true := adjacent_block_sound 0 (by decide) rawFrame00Block2918 rawFrame00Block2918_adjacent_checked
theorem rawFrame00Block2918_size_checked : (rawFrame00Block2918.size==256)=true := by decide +kernel
theorem rawFrame00Block2918_boundary_checked : decide (rawFrame00Block2917[rawFrame00Block2917.size-1]!.singletonWord < rawFrame00Block2918[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block2918_checked

theorem rawFrame00Block2919_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block2919=true := by decide +kernel
theorem rawFrame00Block2919_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block2919=true := adjacent_block_sound 0 (by decide) rawFrame00Block2919 rawFrame00Block2919_adjacent_checked
theorem rawFrame00Block2919_size_checked : (rawFrame00Block2919.size==256)=true := by decide +kernel
theorem rawFrame00Block2919_boundary_checked : decide (rawFrame00Block2918[rawFrame00Block2918.size-1]!.singletonWord < rawFrame00Block2919[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block2919_checked

theorem rawFrame00Block2920_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block2920=true := by decide +kernel
theorem rawFrame00Block2920_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block2920=true := adjacent_block_sound 0 (by decide) rawFrame00Block2920 rawFrame00Block2920_adjacent_checked
theorem rawFrame00Block2920_size_checked : (rawFrame00Block2920.size==256)=true := by decide +kernel
theorem rawFrame00Block2920_boundary_checked : decide (rawFrame00Block2919[rawFrame00Block2919.size-1]!.singletonWord < rawFrame00Block2920[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block2920_checked

theorem rawFrame00Block2921_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block2921=true := by decide +kernel
theorem rawFrame00Block2921_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block2921=true := adjacent_block_sound 0 (by decide) rawFrame00Block2921 rawFrame00Block2921_adjacent_checked
theorem rawFrame00Block2921_size_checked : (rawFrame00Block2921.size==256)=true := by decide +kernel
theorem rawFrame00Block2921_boundary_checked : decide (rawFrame00Block2920[rawFrame00Block2920.size-1]!.singletonWord < rawFrame00Block2921[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block2921_checked

theorem rawFrame00Block2922_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block2922=true := by decide +kernel
theorem rawFrame00Block2922_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block2922=true := adjacent_block_sound 0 (by decide) rawFrame00Block2922 rawFrame00Block2922_adjacent_checked
theorem rawFrame00Block2922_size_checked : (rawFrame00Block2922.size==256)=true := by decide +kernel
theorem rawFrame00Block2922_boundary_checked : decide (rawFrame00Block2921[rawFrame00Block2921.size-1]!.singletonWord < rawFrame00Block2922[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block2922_checked

theorem rawFrame00Block2923_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block2923=true := by decide +kernel
theorem rawFrame00Block2923_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block2923=true := adjacent_block_sound 0 (by decide) rawFrame00Block2923 rawFrame00Block2923_adjacent_checked
theorem rawFrame00Block2923_size_checked : (rawFrame00Block2923.size==256)=true := by decide +kernel
theorem rawFrame00Block2923_boundary_checked : decide (rawFrame00Block2922[rawFrame00Block2922.size-1]!.singletonWord < rawFrame00Block2923[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block2923_checked

theorem rawFrame00Block2924_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block2924=true := by decide +kernel
theorem rawFrame00Block2924_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block2924=true := adjacent_block_sound 0 (by decide) rawFrame00Block2924 rawFrame00Block2924_adjacent_checked
theorem rawFrame00Block2924_size_checked : (rawFrame00Block2924.size==256)=true := by decide +kernel
theorem rawFrame00Block2924_boundary_checked : decide (rawFrame00Block2923[rawFrame00Block2923.size-1]!.singletonWord < rawFrame00Block2924[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block2924_checked

theorem rawFrame00Block2925_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block2925=true := by decide +kernel
theorem rawFrame00Block2925_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block2925=true := adjacent_block_sound 0 (by decide) rawFrame00Block2925 rawFrame00Block2925_adjacent_checked
theorem rawFrame00Block2925_size_checked : (rawFrame00Block2925.size==256)=true := by decide +kernel
theorem rawFrame00Block2925_boundary_checked : decide (rawFrame00Block2924[rawFrame00Block2924.size-1]!.singletonWord < rawFrame00Block2925[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block2925_checked

theorem rawFrame00Block2926_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block2926=true := by decide +kernel
theorem rawFrame00Block2926_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block2926=true := adjacent_block_sound 0 (by decide) rawFrame00Block2926 rawFrame00Block2926_adjacent_checked
theorem rawFrame00Block2926_size_checked : (rawFrame00Block2926.size==256)=true := by decide +kernel
theorem rawFrame00Block2926_boundary_checked : decide (rawFrame00Block2925[rawFrame00Block2925.size-1]!.singletonWord < rawFrame00Block2926[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block2926_checked

theorem rawFrame00Block2927_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block2927=true := by decide +kernel
theorem rawFrame00Block2927_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block2927=true := adjacent_block_sound 0 (by decide) rawFrame00Block2927 rawFrame00Block2927_adjacent_checked
theorem rawFrame00Block2927_size_checked : (rawFrame00Block2927.size==256)=true := by decide +kernel
theorem rawFrame00Block2927_boundary_checked : decide (rawFrame00Block2926[rawFrame00Block2926.size-1]!.singletonWord < rawFrame00Block2927[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block2927_checked

theorem rawFrame00Block2928_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block2928=true := by decide +kernel
theorem rawFrame00Block2928_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block2928=true := adjacent_block_sound 0 (by decide) rawFrame00Block2928 rawFrame00Block2928_adjacent_checked
theorem rawFrame00Block2928_size_checked : (rawFrame00Block2928.size==256)=true := by decide +kernel
theorem rawFrame00Block2928_boundary_checked : decide (rawFrame00Block2927[rawFrame00Block2927.size-1]!.singletonWord < rawFrame00Block2928[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block2928_checked

theorem rawFrame00Block2929_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block2929=true := by decide +kernel
theorem rawFrame00Block2929_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block2929=true := adjacent_block_sound 0 (by decide) rawFrame00Block2929 rawFrame00Block2929_adjacent_checked
theorem rawFrame00Block2929_size_checked : (rawFrame00Block2929.size==256)=true := by decide +kernel
theorem rawFrame00Block2929_boundary_checked : decide (rawFrame00Block2928[rawFrame00Block2928.size-1]!.singletonWord < rawFrame00Block2929[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block2929_checked

theorem rawFrame00Block2930_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block2930=true := by decide +kernel
theorem rawFrame00Block2930_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block2930=true := adjacent_block_sound 0 (by decide) rawFrame00Block2930 rawFrame00Block2930_adjacent_checked
theorem rawFrame00Block2930_size_checked : (rawFrame00Block2930.size==256)=true := by decide +kernel
theorem rawFrame00Block2930_boundary_checked : decide (rawFrame00Block2929[rawFrame00Block2929.size-1]!.singletonWord < rawFrame00Block2930[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block2930_checked

theorem rawFrame00Block2931_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block2931=true := by decide +kernel
theorem rawFrame00Block2931_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block2931=true := adjacent_block_sound 0 (by decide) rawFrame00Block2931 rawFrame00Block2931_adjacent_checked
theorem rawFrame00Block2931_size_checked : (rawFrame00Block2931.size==256)=true := by decide +kernel
theorem rawFrame00Block2931_boundary_checked : decide (rawFrame00Block2930[rawFrame00Block2930.size-1]!.singletonWord < rawFrame00Block2931[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block2931_checked

theorem rawFrame00Block2932_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block2932=true := by decide +kernel
theorem rawFrame00Block2932_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block2932=true := adjacent_block_sound 0 (by decide) rawFrame00Block2932 rawFrame00Block2932_adjacent_checked
theorem rawFrame00Block2932_size_checked : (rawFrame00Block2932.size==256)=true := by decide +kernel
theorem rawFrame00Block2932_boundary_checked : decide (rawFrame00Block2931[rawFrame00Block2931.size-1]!.singletonWord < rawFrame00Block2932[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block2932_checked

theorem rawFrame00Block2933_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block2933=true := by decide +kernel
theorem rawFrame00Block2933_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block2933=true := adjacent_block_sound 0 (by decide) rawFrame00Block2933 rawFrame00Block2933_adjacent_checked
theorem rawFrame00Block2933_size_checked : (rawFrame00Block2933.size==256)=true := by decide +kernel
theorem rawFrame00Block2933_boundary_checked : decide (rawFrame00Block2932[rawFrame00Block2932.size-1]!.singletonWord < rawFrame00Block2933[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block2933_checked

theorem rawFrame00Block2934_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block2934=true := by decide +kernel
theorem rawFrame00Block2934_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block2934=true := adjacent_block_sound 0 (by decide) rawFrame00Block2934 rawFrame00Block2934_adjacent_checked
theorem rawFrame00Block2934_size_checked : (rawFrame00Block2934.size==256)=true := by decide +kernel
theorem rawFrame00Block2934_boundary_checked : decide (rawFrame00Block2933[rawFrame00Block2933.size-1]!.singletonWord < rawFrame00Block2934[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block2934_checked

theorem rawFrame00Block2935_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block2935=true := by decide +kernel
theorem rawFrame00Block2935_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block2935=true := adjacent_block_sound 0 (by decide) rawFrame00Block2935 rawFrame00Block2935_adjacent_checked
theorem rawFrame00Block2935_size_checked : (rawFrame00Block2935.size==256)=true := by decide +kernel
theorem rawFrame00Block2935_boundary_checked : decide (rawFrame00Block2934[rawFrame00Block2934.size-1]!.singletonWord < rawFrame00Block2935[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block2935_checked

theorem rawFrame00Block2936_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block2936=true := by decide +kernel
theorem rawFrame00Block2936_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block2936=true := adjacent_block_sound 0 (by decide) rawFrame00Block2936 rawFrame00Block2936_adjacent_checked
theorem rawFrame00Block2936_size_checked : (rawFrame00Block2936.size==256)=true := by decide +kernel
theorem rawFrame00Block2936_boundary_checked : decide (rawFrame00Block2935[rawFrame00Block2935.size-1]!.singletonWord < rawFrame00Block2936[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block2936_checked

theorem rawFrame00Block2937_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block2937=true := by decide +kernel
theorem rawFrame00Block2937_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block2937=true := adjacent_block_sound 0 (by decide) rawFrame00Block2937 rawFrame00Block2937_adjacent_checked
theorem rawFrame00Block2937_size_checked : (rawFrame00Block2937.size==256)=true := by decide +kernel
theorem rawFrame00Block2937_boundary_checked : decide (rawFrame00Block2936[rawFrame00Block2936.size-1]!.singletonWord < rawFrame00Block2937[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block2937_checked

theorem rawFrame00Block2938_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block2938=true := by decide +kernel
theorem rawFrame00Block2938_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block2938=true := adjacent_block_sound 0 (by decide) rawFrame00Block2938 rawFrame00Block2938_adjacent_checked
theorem rawFrame00Block2938_size_checked : (rawFrame00Block2938.size==256)=true := by decide +kernel
theorem rawFrame00Block2938_boundary_checked : decide (rawFrame00Block2937[rawFrame00Block2937.size-1]!.singletonWord < rawFrame00Block2938[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block2938_checked

theorem rawFrame00Block2939_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block2939=true := by decide +kernel
theorem rawFrame00Block2939_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block2939=true := adjacent_block_sound 0 (by decide) rawFrame00Block2939 rawFrame00Block2939_adjacent_checked
theorem rawFrame00Block2939_size_checked : (rawFrame00Block2939.size==256)=true := by decide +kernel
theorem rawFrame00Block2939_boundary_checked : decide (rawFrame00Block2938[rawFrame00Block2938.size-1]!.singletonWord < rawFrame00Block2939[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block2939_checked

theorem rawFrame00Block2940_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block2940=true := by decide +kernel
theorem rawFrame00Block2940_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block2940=true := adjacent_block_sound 0 (by decide) rawFrame00Block2940 rawFrame00Block2940_adjacent_checked
theorem rawFrame00Block2940_size_checked : (rawFrame00Block2940.size==256)=true := by decide +kernel
theorem rawFrame00Block2940_boundary_checked : decide (rawFrame00Block2939[rawFrame00Block2939.size-1]!.singletonWord < rawFrame00Block2940[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block2940_checked

theorem rawFrame00Block2941_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block2941=true := by decide +kernel
theorem rawFrame00Block2941_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block2941=true := adjacent_block_sound 0 (by decide) rawFrame00Block2941 rawFrame00Block2941_adjacent_checked
theorem rawFrame00Block2941_size_checked : (rawFrame00Block2941.size==256)=true := by decide +kernel
theorem rawFrame00Block2941_boundary_checked : decide (rawFrame00Block2940[rawFrame00Block2940.size-1]!.singletonWord < rawFrame00Block2941[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block2941_checked

theorem rawFrame00Block2942_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block2942=true := by decide +kernel
theorem rawFrame00Block2942_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block2942=true := adjacent_block_sound 0 (by decide) rawFrame00Block2942 rawFrame00Block2942_adjacent_checked
theorem rawFrame00Block2942_size_checked : (rawFrame00Block2942.size==256)=true := by decide +kernel
theorem rawFrame00Block2942_boundary_checked : decide (rawFrame00Block2941[rawFrame00Block2941.size-1]!.singletonWord < rawFrame00Block2942[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block2942_checked

theorem rawFrame00Block2943_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block2943=true := by decide +kernel
theorem rawFrame00Block2943_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block2943=true := adjacent_block_sound 0 (by decide) rawFrame00Block2943 rawFrame00Block2943_adjacent_checked
theorem rawFrame00Block2943_size_checked : (rawFrame00Block2943.size==256)=true := by decide +kernel
theorem rawFrame00Block2943_boundary_checked : decide (rawFrame00Block2942[rawFrame00Block2942.size-1]!.singletonWord < rawFrame00Block2943[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block2943_checked

end TanukiP62.RawSyndromeCover.CertificateData
