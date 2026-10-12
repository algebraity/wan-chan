import P_6_2.output_graph_raw_syndrome_cover_verification.Frame00Part093
import P_6_2.output_graph_raw_syndrome_cover_verification.Frames
import P_6_2.output_graph_raw_syndrome_cover_verification.NormalizedTargets
import P_6_2.output_graph_raw_syndrome_cover_verification.Checks
import P_6_2.output_graph_raw_syndrome_cover_verification.AdjacentListEvaluation
import P_6_2.output_graph_raw_syndrome_cover_verification.Frame00Part092
namespace TanukiP62.RawSyndromeCover.CertificateData
open CoordinateSwapEvaluation
set_option maxHeartbeats 0
set_option maxRecDepth 100000

theorem rawFrame00Block2976_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block2976=true := by decide +kernel
theorem rawFrame00Block2976_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block2976=true := adjacent_block_sound 0 (by decide) rawFrame00Block2976 rawFrame00Block2976_adjacent_checked
theorem rawFrame00Block2976_size_checked : (rawFrame00Block2976.size==256)=true := by decide +kernel
theorem rawFrame00Block2976_boundary_checked : decide (rawFrame00Block2975[rawFrame00Block2975.size-1]!.singletonWord < rawFrame00Block2976[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block2976_checked

theorem rawFrame00Block2977_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block2977=true := by decide +kernel
theorem rawFrame00Block2977_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block2977=true := adjacent_block_sound 0 (by decide) rawFrame00Block2977 rawFrame00Block2977_adjacent_checked
theorem rawFrame00Block2977_size_checked : (rawFrame00Block2977.size==256)=true := by decide +kernel
theorem rawFrame00Block2977_boundary_checked : decide (rawFrame00Block2976[rawFrame00Block2976.size-1]!.singletonWord < rawFrame00Block2977[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block2977_checked

theorem rawFrame00Block2978_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block2978=true := by decide +kernel
theorem rawFrame00Block2978_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block2978=true := adjacent_block_sound 0 (by decide) rawFrame00Block2978 rawFrame00Block2978_adjacent_checked
theorem rawFrame00Block2978_size_checked : (rawFrame00Block2978.size==256)=true := by decide +kernel
theorem rawFrame00Block2978_boundary_checked : decide (rawFrame00Block2977[rawFrame00Block2977.size-1]!.singletonWord < rawFrame00Block2978[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block2978_checked

theorem rawFrame00Block2979_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block2979=true := by decide +kernel
theorem rawFrame00Block2979_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block2979=true := adjacent_block_sound 0 (by decide) rawFrame00Block2979 rawFrame00Block2979_adjacent_checked
theorem rawFrame00Block2979_size_checked : (rawFrame00Block2979.size==256)=true := by decide +kernel
theorem rawFrame00Block2979_boundary_checked : decide (rawFrame00Block2978[rawFrame00Block2978.size-1]!.singletonWord < rawFrame00Block2979[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block2979_checked

theorem rawFrame00Block2980_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block2980=true := by decide +kernel
theorem rawFrame00Block2980_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block2980=true := adjacent_block_sound 0 (by decide) rawFrame00Block2980 rawFrame00Block2980_adjacent_checked
theorem rawFrame00Block2980_size_checked : (rawFrame00Block2980.size==256)=true := by decide +kernel
theorem rawFrame00Block2980_boundary_checked : decide (rawFrame00Block2979[rawFrame00Block2979.size-1]!.singletonWord < rawFrame00Block2980[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block2980_checked

theorem rawFrame00Block2981_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block2981=true := by decide +kernel
theorem rawFrame00Block2981_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block2981=true := adjacent_block_sound 0 (by decide) rawFrame00Block2981 rawFrame00Block2981_adjacent_checked
theorem rawFrame00Block2981_size_checked : (rawFrame00Block2981.size==256)=true := by decide +kernel
theorem rawFrame00Block2981_boundary_checked : decide (rawFrame00Block2980[rawFrame00Block2980.size-1]!.singletonWord < rawFrame00Block2981[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block2981_checked

theorem rawFrame00Block2982_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block2982=true := by decide +kernel
theorem rawFrame00Block2982_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block2982=true := adjacent_block_sound 0 (by decide) rawFrame00Block2982 rawFrame00Block2982_adjacent_checked
theorem rawFrame00Block2982_size_checked : (rawFrame00Block2982.size==256)=true := by decide +kernel
theorem rawFrame00Block2982_boundary_checked : decide (rawFrame00Block2981[rawFrame00Block2981.size-1]!.singletonWord < rawFrame00Block2982[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block2982_checked

theorem rawFrame00Block2983_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block2983=true := by decide +kernel
theorem rawFrame00Block2983_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block2983=true := adjacent_block_sound 0 (by decide) rawFrame00Block2983 rawFrame00Block2983_adjacent_checked
theorem rawFrame00Block2983_size_checked : (rawFrame00Block2983.size==256)=true := by decide +kernel
theorem rawFrame00Block2983_boundary_checked : decide (rawFrame00Block2982[rawFrame00Block2982.size-1]!.singletonWord < rawFrame00Block2983[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block2983_checked

theorem rawFrame00Block2984_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block2984=true := by decide +kernel
theorem rawFrame00Block2984_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block2984=true := adjacent_block_sound 0 (by decide) rawFrame00Block2984 rawFrame00Block2984_adjacent_checked
theorem rawFrame00Block2984_size_checked : (rawFrame00Block2984.size==256)=true := by decide +kernel
theorem rawFrame00Block2984_boundary_checked : decide (rawFrame00Block2983[rawFrame00Block2983.size-1]!.singletonWord < rawFrame00Block2984[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block2984_checked

theorem rawFrame00Block2985_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block2985=true := by decide +kernel
theorem rawFrame00Block2985_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block2985=true := adjacent_block_sound 0 (by decide) rawFrame00Block2985 rawFrame00Block2985_adjacent_checked
theorem rawFrame00Block2985_size_checked : (rawFrame00Block2985.size==256)=true := by decide +kernel
theorem rawFrame00Block2985_boundary_checked : decide (rawFrame00Block2984[rawFrame00Block2984.size-1]!.singletonWord < rawFrame00Block2985[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block2985_checked

theorem rawFrame00Block2986_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block2986=true := by decide +kernel
theorem rawFrame00Block2986_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block2986=true := adjacent_block_sound 0 (by decide) rawFrame00Block2986 rawFrame00Block2986_adjacent_checked
theorem rawFrame00Block2986_size_checked : (rawFrame00Block2986.size==256)=true := by decide +kernel
theorem rawFrame00Block2986_boundary_checked : decide (rawFrame00Block2985[rawFrame00Block2985.size-1]!.singletonWord < rawFrame00Block2986[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block2986_checked

theorem rawFrame00Block2987_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block2987=true := by decide +kernel
theorem rawFrame00Block2987_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block2987=true := adjacent_block_sound 0 (by decide) rawFrame00Block2987 rawFrame00Block2987_adjacent_checked
theorem rawFrame00Block2987_size_checked : (rawFrame00Block2987.size==256)=true := by decide +kernel
theorem rawFrame00Block2987_boundary_checked : decide (rawFrame00Block2986[rawFrame00Block2986.size-1]!.singletonWord < rawFrame00Block2987[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block2987_checked

theorem rawFrame00Block2988_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block2988=true := by decide +kernel
theorem rawFrame00Block2988_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block2988=true := adjacent_block_sound 0 (by decide) rawFrame00Block2988 rawFrame00Block2988_adjacent_checked
theorem rawFrame00Block2988_size_checked : (rawFrame00Block2988.size==256)=true := by decide +kernel
theorem rawFrame00Block2988_boundary_checked : decide (rawFrame00Block2987[rawFrame00Block2987.size-1]!.singletonWord < rawFrame00Block2988[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block2988_checked

theorem rawFrame00Block2989_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block2989=true := by decide +kernel
theorem rawFrame00Block2989_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block2989=true := adjacent_block_sound 0 (by decide) rawFrame00Block2989 rawFrame00Block2989_adjacent_checked
theorem rawFrame00Block2989_size_checked : (rawFrame00Block2989.size==256)=true := by decide +kernel
theorem rawFrame00Block2989_boundary_checked : decide (rawFrame00Block2988[rawFrame00Block2988.size-1]!.singletonWord < rawFrame00Block2989[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block2989_checked

theorem rawFrame00Block2990_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block2990=true := by decide +kernel
theorem rawFrame00Block2990_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block2990=true := adjacent_block_sound 0 (by decide) rawFrame00Block2990 rawFrame00Block2990_adjacent_checked
theorem rawFrame00Block2990_size_checked : (rawFrame00Block2990.size==256)=true := by decide +kernel
theorem rawFrame00Block2990_boundary_checked : decide (rawFrame00Block2989[rawFrame00Block2989.size-1]!.singletonWord < rawFrame00Block2990[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block2990_checked

theorem rawFrame00Block2991_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block2991=true := by decide +kernel
theorem rawFrame00Block2991_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block2991=true := adjacent_block_sound 0 (by decide) rawFrame00Block2991 rawFrame00Block2991_adjacent_checked
theorem rawFrame00Block2991_size_checked : (rawFrame00Block2991.size==256)=true := by decide +kernel
theorem rawFrame00Block2991_boundary_checked : decide (rawFrame00Block2990[rawFrame00Block2990.size-1]!.singletonWord < rawFrame00Block2991[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block2991_checked

theorem rawFrame00Block2992_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block2992=true := by decide +kernel
theorem rawFrame00Block2992_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block2992=true := adjacent_block_sound 0 (by decide) rawFrame00Block2992 rawFrame00Block2992_adjacent_checked
theorem rawFrame00Block2992_size_checked : (rawFrame00Block2992.size==256)=true := by decide +kernel
theorem rawFrame00Block2992_boundary_checked : decide (rawFrame00Block2991[rawFrame00Block2991.size-1]!.singletonWord < rawFrame00Block2992[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block2992_checked

theorem rawFrame00Block2993_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block2993=true := by decide +kernel
theorem rawFrame00Block2993_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block2993=true := adjacent_block_sound 0 (by decide) rawFrame00Block2993 rawFrame00Block2993_adjacent_checked
theorem rawFrame00Block2993_size_checked : (rawFrame00Block2993.size==256)=true := by decide +kernel
theorem rawFrame00Block2993_boundary_checked : decide (rawFrame00Block2992[rawFrame00Block2992.size-1]!.singletonWord < rawFrame00Block2993[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block2993_checked

theorem rawFrame00Block2994_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block2994=true := by decide +kernel
theorem rawFrame00Block2994_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block2994=true := adjacent_block_sound 0 (by decide) rawFrame00Block2994 rawFrame00Block2994_adjacent_checked
theorem rawFrame00Block2994_size_checked : (rawFrame00Block2994.size==256)=true := by decide +kernel
theorem rawFrame00Block2994_boundary_checked : decide (rawFrame00Block2993[rawFrame00Block2993.size-1]!.singletonWord < rawFrame00Block2994[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block2994_checked

theorem rawFrame00Block2995_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block2995=true := by decide +kernel
theorem rawFrame00Block2995_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block2995=true := adjacent_block_sound 0 (by decide) rawFrame00Block2995 rawFrame00Block2995_adjacent_checked
theorem rawFrame00Block2995_size_checked : (rawFrame00Block2995.size==256)=true := by decide +kernel
theorem rawFrame00Block2995_boundary_checked : decide (rawFrame00Block2994[rawFrame00Block2994.size-1]!.singletonWord < rawFrame00Block2995[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block2995_checked

theorem rawFrame00Block2996_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block2996=true := by decide +kernel
theorem rawFrame00Block2996_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block2996=true := adjacent_block_sound 0 (by decide) rawFrame00Block2996 rawFrame00Block2996_adjacent_checked
theorem rawFrame00Block2996_size_checked : (rawFrame00Block2996.size==256)=true := by decide +kernel
theorem rawFrame00Block2996_boundary_checked : decide (rawFrame00Block2995[rawFrame00Block2995.size-1]!.singletonWord < rawFrame00Block2996[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block2996_checked

theorem rawFrame00Block2997_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block2997=true := by decide +kernel
theorem rawFrame00Block2997_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block2997=true := adjacent_block_sound 0 (by decide) rawFrame00Block2997 rawFrame00Block2997_adjacent_checked
theorem rawFrame00Block2997_size_checked : (rawFrame00Block2997.size==256)=true := by decide +kernel
theorem rawFrame00Block2997_boundary_checked : decide (rawFrame00Block2996[rawFrame00Block2996.size-1]!.singletonWord < rawFrame00Block2997[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block2997_checked

theorem rawFrame00Block2998_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block2998=true := by decide +kernel
theorem rawFrame00Block2998_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block2998=true := adjacent_block_sound 0 (by decide) rawFrame00Block2998 rawFrame00Block2998_adjacent_checked
theorem rawFrame00Block2998_size_checked : (rawFrame00Block2998.size==256)=true := by decide +kernel
theorem rawFrame00Block2998_boundary_checked : decide (rawFrame00Block2997[rawFrame00Block2997.size-1]!.singletonWord < rawFrame00Block2998[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block2998_checked

theorem rawFrame00Block2999_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block2999=true := by decide +kernel
theorem rawFrame00Block2999_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block2999=true := adjacent_block_sound 0 (by decide) rawFrame00Block2999 rawFrame00Block2999_adjacent_checked
theorem rawFrame00Block2999_size_checked : (rawFrame00Block2999.size==256)=true := by decide +kernel
theorem rawFrame00Block2999_boundary_checked : decide (rawFrame00Block2998[rawFrame00Block2998.size-1]!.singletonWord < rawFrame00Block2999[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block2999_checked

theorem rawFrame00Block3000_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block3000=true := by decide +kernel
theorem rawFrame00Block3000_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block3000=true := adjacent_block_sound 0 (by decide) rawFrame00Block3000 rawFrame00Block3000_adjacent_checked
theorem rawFrame00Block3000_size_checked : (rawFrame00Block3000.size==256)=true := by decide +kernel
theorem rawFrame00Block3000_boundary_checked : decide (rawFrame00Block2999[rawFrame00Block2999.size-1]!.singletonWord < rawFrame00Block3000[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block3000_checked

theorem rawFrame00Block3001_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block3001=true := by decide +kernel
theorem rawFrame00Block3001_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block3001=true := adjacent_block_sound 0 (by decide) rawFrame00Block3001 rawFrame00Block3001_adjacent_checked
theorem rawFrame00Block3001_size_checked : (rawFrame00Block3001.size==256)=true := by decide +kernel
theorem rawFrame00Block3001_boundary_checked : decide (rawFrame00Block3000[rawFrame00Block3000.size-1]!.singletonWord < rawFrame00Block3001[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block3001_checked

theorem rawFrame00Block3002_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block3002=true := by decide +kernel
theorem rawFrame00Block3002_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block3002=true := adjacent_block_sound 0 (by decide) rawFrame00Block3002 rawFrame00Block3002_adjacent_checked
theorem rawFrame00Block3002_size_checked : (rawFrame00Block3002.size==256)=true := by decide +kernel
theorem rawFrame00Block3002_boundary_checked : decide (rawFrame00Block3001[rawFrame00Block3001.size-1]!.singletonWord < rawFrame00Block3002[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block3002_checked

theorem rawFrame00Block3003_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block3003=true := by decide +kernel
theorem rawFrame00Block3003_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block3003=true := adjacent_block_sound 0 (by decide) rawFrame00Block3003 rawFrame00Block3003_adjacent_checked
theorem rawFrame00Block3003_size_checked : (rawFrame00Block3003.size==256)=true := by decide +kernel
theorem rawFrame00Block3003_boundary_checked : decide (rawFrame00Block3002[rawFrame00Block3002.size-1]!.singletonWord < rawFrame00Block3003[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block3003_checked

theorem rawFrame00Block3004_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block3004=true := by decide +kernel
theorem rawFrame00Block3004_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block3004=true := adjacent_block_sound 0 (by decide) rawFrame00Block3004 rawFrame00Block3004_adjacent_checked
theorem rawFrame00Block3004_size_checked : (rawFrame00Block3004.size==256)=true := by decide +kernel
theorem rawFrame00Block3004_boundary_checked : decide (rawFrame00Block3003[rawFrame00Block3003.size-1]!.singletonWord < rawFrame00Block3004[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block3004_checked

theorem rawFrame00Block3005_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block3005=true := by decide +kernel
theorem rawFrame00Block3005_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block3005=true := adjacent_block_sound 0 (by decide) rawFrame00Block3005 rawFrame00Block3005_adjacent_checked
theorem rawFrame00Block3005_size_checked : (rawFrame00Block3005.size==256)=true := by decide +kernel
theorem rawFrame00Block3005_boundary_checked : decide (rawFrame00Block3004[rawFrame00Block3004.size-1]!.singletonWord < rawFrame00Block3005[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block3005_checked

theorem rawFrame00Block3006_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block3006=true := by decide +kernel
theorem rawFrame00Block3006_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block3006=true := adjacent_block_sound 0 (by decide) rawFrame00Block3006 rawFrame00Block3006_adjacent_checked
theorem rawFrame00Block3006_size_checked : (rawFrame00Block3006.size==256)=true := by decide +kernel
theorem rawFrame00Block3006_boundary_checked : decide (rawFrame00Block3005[rawFrame00Block3005.size-1]!.singletonWord < rawFrame00Block3006[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block3006_checked

theorem rawFrame00Block3007_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block3007=true := by decide +kernel
theorem rawFrame00Block3007_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block3007=true := adjacent_block_sound 0 (by decide) rawFrame00Block3007 rawFrame00Block3007_adjacent_checked
theorem rawFrame00Block3007_size_checked : (rawFrame00Block3007.size==256)=true := by decide +kernel
theorem rawFrame00Block3007_boundary_checked : decide (rawFrame00Block3006[rawFrame00Block3006.size-1]!.singletonWord < rawFrame00Block3007[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block3007_checked

end TanukiP62.RawSyndromeCover.CertificateData
