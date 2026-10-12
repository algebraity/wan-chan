import P_6_2.output_graph_raw_syndrome_cover_verification.Frame00Part092
import P_6_2.output_graph_raw_syndrome_cover_verification.Frames
import P_6_2.output_graph_raw_syndrome_cover_verification.NormalizedTargets
import P_6_2.output_graph_raw_syndrome_cover_verification.Checks
import P_6_2.output_graph_raw_syndrome_cover_verification.AdjacentListEvaluation
import P_6_2.output_graph_raw_syndrome_cover_verification.Frame00Part091
namespace TanukiP62.RawSyndromeCover.CertificateData
open CoordinateSwapEvaluation
set_option maxHeartbeats 0
set_option maxRecDepth 100000

theorem rawFrame00Block2944_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block2944=true := by decide +kernel
theorem rawFrame00Block2944_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block2944=true := adjacent_block_sound 0 (by decide) rawFrame00Block2944 rawFrame00Block2944_adjacent_checked
theorem rawFrame00Block2944_size_checked : (rawFrame00Block2944.size==256)=true := by decide +kernel
theorem rawFrame00Block2944_boundary_checked : decide (rawFrame00Block2943[rawFrame00Block2943.size-1]!.singletonWord < rawFrame00Block2944[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block2944_checked

theorem rawFrame00Block2945_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block2945=true := by decide +kernel
theorem rawFrame00Block2945_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block2945=true := adjacent_block_sound 0 (by decide) rawFrame00Block2945 rawFrame00Block2945_adjacent_checked
theorem rawFrame00Block2945_size_checked : (rawFrame00Block2945.size==256)=true := by decide +kernel
theorem rawFrame00Block2945_boundary_checked : decide (rawFrame00Block2944[rawFrame00Block2944.size-1]!.singletonWord < rawFrame00Block2945[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block2945_checked

theorem rawFrame00Block2946_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block2946=true := by decide +kernel
theorem rawFrame00Block2946_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block2946=true := adjacent_block_sound 0 (by decide) rawFrame00Block2946 rawFrame00Block2946_adjacent_checked
theorem rawFrame00Block2946_size_checked : (rawFrame00Block2946.size==256)=true := by decide +kernel
theorem rawFrame00Block2946_boundary_checked : decide (rawFrame00Block2945[rawFrame00Block2945.size-1]!.singletonWord < rawFrame00Block2946[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block2946_checked

theorem rawFrame00Block2947_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block2947=true := by decide +kernel
theorem rawFrame00Block2947_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block2947=true := adjacent_block_sound 0 (by decide) rawFrame00Block2947 rawFrame00Block2947_adjacent_checked
theorem rawFrame00Block2947_size_checked : (rawFrame00Block2947.size==256)=true := by decide +kernel
theorem rawFrame00Block2947_boundary_checked : decide (rawFrame00Block2946[rawFrame00Block2946.size-1]!.singletonWord < rawFrame00Block2947[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block2947_checked

theorem rawFrame00Block2948_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block2948=true := by decide +kernel
theorem rawFrame00Block2948_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block2948=true := adjacent_block_sound 0 (by decide) rawFrame00Block2948 rawFrame00Block2948_adjacent_checked
theorem rawFrame00Block2948_size_checked : (rawFrame00Block2948.size==256)=true := by decide +kernel
theorem rawFrame00Block2948_boundary_checked : decide (rawFrame00Block2947[rawFrame00Block2947.size-1]!.singletonWord < rawFrame00Block2948[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block2948_checked

theorem rawFrame00Block2949_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block2949=true := by decide +kernel
theorem rawFrame00Block2949_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block2949=true := adjacent_block_sound 0 (by decide) rawFrame00Block2949 rawFrame00Block2949_adjacent_checked
theorem rawFrame00Block2949_size_checked : (rawFrame00Block2949.size==256)=true := by decide +kernel
theorem rawFrame00Block2949_boundary_checked : decide (rawFrame00Block2948[rawFrame00Block2948.size-1]!.singletonWord < rawFrame00Block2949[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block2949_checked

theorem rawFrame00Block2950_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block2950=true := by decide +kernel
theorem rawFrame00Block2950_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block2950=true := adjacent_block_sound 0 (by decide) rawFrame00Block2950 rawFrame00Block2950_adjacent_checked
theorem rawFrame00Block2950_size_checked : (rawFrame00Block2950.size==256)=true := by decide +kernel
theorem rawFrame00Block2950_boundary_checked : decide (rawFrame00Block2949[rawFrame00Block2949.size-1]!.singletonWord < rawFrame00Block2950[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block2950_checked

theorem rawFrame00Block2951_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block2951=true := by decide +kernel
theorem rawFrame00Block2951_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block2951=true := adjacent_block_sound 0 (by decide) rawFrame00Block2951 rawFrame00Block2951_adjacent_checked
theorem rawFrame00Block2951_size_checked : (rawFrame00Block2951.size==256)=true := by decide +kernel
theorem rawFrame00Block2951_boundary_checked : decide (rawFrame00Block2950[rawFrame00Block2950.size-1]!.singletonWord < rawFrame00Block2951[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block2951_checked

theorem rawFrame00Block2952_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block2952=true := by decide +kernel
theorem rawFrame00Block2952_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block2952=true := adjacent_block_sound 0 (by decide) rawFrame00Block2952 rawFrame00Block2952_adjacent_checked
theorem rawFrame00Block2952_size_checked : (rawFrame00Block2952.size==256)=true := by decide +kernel
theorem rawFrame00Block2952_boundary_checked : decide (rawFrame00Block2951[rawFrame00Block2951.size-1]!.singletonWord < rawFrame00Block2952[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block2952_checked

theorem rawFrame00Block2953_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block2953=true := by decide +kernel
theorem rawFrame00Block2953_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block2953=true := adjacent_block_sound 0 (by decide) rawFrame00Block2953 rawFrame00Block2953_adjacent_checked
theorem rawFrame00Block2953_size_checked : (rawFrame00Block2953.size==256)=true := by decide +kernel
theorem rawFrame00Block2953_boundary_checked : decide (rawFrame00Block2952[rawFrame00Block2952.size-1]!.singletonWord < rawFrame00Block2953[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block2953_checked

theorem rawFrame00Block2954_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block2954=true := by decide +kernel
theorem rawFrame00Block2954_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block2954=true := adjacent_block_sound 0 (by decide) rawFrame00Block2954 rawFrame00Block2954_adjacent_checked
theorem rawFrame00Block2954_size_checked : (rawFrame00Block2954.size==256)=true := by decide +kernel
theorem rawFrame00Block2954_boundary_checked : decide (rawFrame00Block2953[rawFrame00Block2953.size-1]!.singletonWord < rawFrame00Block2954[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block2954_checked

theorem rawFrame00Block2955_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block2955=true := by decide +kernel
theorem rawFrame00Block2955_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block2955=true := adjacent_block_sound 0 (by decide) rawFrame00Block2955 rawFrame00Block2955_adjacent_checked
theorem rawFrame00Block2955_size_checked : (rawFrame00Block2955.size==256)=true := by decide +kernel
theorem rawFrame00Block2955_boundary_checked : decide (rawFrame00Block2954[rawFrame00Block2954.size-1]!.singletonWord < rawFrame00Block2955[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block2955_checked

theorem rawFrame00Block2956_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block2956=true := by decide +kernel
theorem rawFrame00Block2956_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block2956=true := adjacent_block_sound 0 (by decide) rawFrame00Block2956 rawFrame00Block2956_adjacent_checked
theorem rawFrame00Block2956_size_checked : (rawFrame00Block2956.size==256)=true := by decide +kernel
theorem rawFrame00Block2956_boundary_checked : decide (rawFrame00Block2955[rawFrame00Block2955.size-1]!.singletonWord < rawFrame00Block2956[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block2956_checked

theorem rawFrame00Block2957_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block2957=true := by decide +kernel
theorem rawFrame00Block2957_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block2957=true := adjacent_block_sound 0 (by decide) rawFrame00Block2957 rawFrame00Block2957_adjacent_checked
theorem rawFrame00Block2957_size_checked : (rawFrame00Block2957.size==256)=true := by decide +kernel
theorem rawFrame00Block2957_boundary_checked : decide (rawFrame00Block2956[rawFrame00Block2956.size-1]!.singletonWord < rawFrame00Block2957[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block2957_checked

theorem rawFrame00Block2958_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block2958=true := by decide +kernel
theorem rawFrame00Block2958_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block2958=true := adjacent_block_sound 0 (by decide) rawFrame00Block2958 rawFrame00Block2958_adjacent_checked
theorem rawFrame00Block2958_size_checked : (rawFrame00Block2958.size==256)=true := by decide +kernel
theorem rawFrame00Block2958_boundary_checked : decide (rawFrame00Block2957[rawFrame00Block2957.size-1]!.singletonWord < rawFrame00Block2958[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block2958_checked

theorem rawFrame00Block2959_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block2959=true := by decide +kernel
theorem rawFrame00Block2959_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block2959=true := adjacent_block_sound 0 (by decide) rawFrame00Block2959 rawFrame00Block2959_adjacent_checked
theorem rawFrame00Block2959_size_checked : (rawFrame00Block2959.size==256)=true := by decide +kernel
theorem rawFrame00Block2959_boundary_checked : decide (rawFrame00Block2958[rawFrame00Block2958.size-1]!.singletonWord < rawFrame00Block2959[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block2959_checked

theorem rawFrame00Block2960_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block2960=true := by decide +kernel
theorem rawFrame00Block2960_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block2960=true := adjacent_block_sound 0 (by decide) rawFrame00Block2960 rawFrame00Block2960_adjacent_checked
theorem rawFrame00Block2960_size_checked : (rawFrame00Block2960.size==256)=true := by decide +kernel
theorem rawFrame00Block2960_boundary_checked : decide (rawFrame00Block2959[rawFrame00Block2959.size-1]!.singletonWord < rawFrame00Block2960[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block2960_checked

theorem rawFrame00Block2961_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block2961=true := by decide +kernel
theorem rawFrame00Block2961_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block2961=true := adjacent_block_sound 0 (by decide) rawFrame00Block2961 rawFrame00Block2961_adjacent_checked
theorem rawFrame00Block2961_size_checked : (rawFrame00Block2961.size==256)=true := by decide +kernel
theorem rawFrame00Block2961_boundary_checked : decide (rawFrame00Block2960[rawFrame00Block2960.size-1]!.singletonWord < rawFrame00Block2961[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block2961_checked

theorem rawFrame00Block2962_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block2962=true := by decide +kernel
theorem rawFrame00Block2962_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block2962=true := adjacent_block_sound 0 (by decide) rawFrame00Block2962 rawFrame00Block2962_adjacent_checked
theorem rawFrame00Block2962_size_checked : (rawFrame00Block2962.size==256)=true := by decide +kernel
theorem rawFrame00Block2962_boundary_checked : decide (rawFrame00Block2961[rawFrame00Block2961.size-1]!.singletonWord < rawFrame00Block2962[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block2962_checked

theorem rawFrame00Block2963_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block2963=true := by decide +kernel
theorem rawFrame00Block2963_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block2963=true := adjacent_block_sound 0 (by decide) rawFrame00Block2963 rawFrame00Block2963_adjacent_checked
theorem rawFrame00Block2963_size_checked : (rawFrame00Block2963.size==256)=true := by decide +kernel
theorem rawFrame00Block2963_boundary_checked : decide (rawFrame00Block2962[rawFrame00Block2962.size-1]!.singletonWord < rawFrame00Block2963[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block2963_checked

theorem rawFrame00Block2964_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block2964=true := by decide +kernel
theorem rawFrame00Block2964_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block2964=true := adjacent_block_sound 0 (by decide) rawFrame00Block2964 rawFrame00Block2964_adjacent_checked
theorem rawFrame00Block2964_size_checked : (rawFrame00Block2964.size==256)=true := by decide +kernel
theorem rawFrame00Block2964_boundary_checked : decide (rawFrame00Block2963[rawFrame00Block2963.size-1]!.singletonWord < rawFrame00Block2964[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block2964_checked

theorem rawFrame00Block2965_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block2965=true := by decide +kernel
theorem rawFrame00Block2965_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block2965=true := adjacent_block_sound 0 (by decide) rawFrame00Block2965 rawFrame00Block2965_adjacent_checked
theorem rawFrame00Block2965_size_checked : (rawFrame00Block2965.size==256)=true := by decide +kernel
theorem rawFrame00Block2965_boundary_checked : decide (rawFrame00Block2964[rawFrame00Block2964.size-1]!.singletonWord < rawFrame00Block2965[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block2965_checked

theorem rawFrame00Block2966_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block2966=true := by decide +kernel
theorem rawFrame00Block2966_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block2966=true := adjacent_block_sound 0 (by decide) rawFrame00Block2966 rawFrame00Block2966_adjacent_checked
theorem rawFrame00Block2966_size_checked : (rawFrame00Block2966.size==256)=true := by decide +kernel
theorem rawFrame00Block2966_boundary_checked : decide (rawFrame00Block2965[rawFrame00Block2965.size-1]!.singletonWord < rawFrame00Block2966[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block2966_checked

theorem rawFrame00Block2967_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block2967=true := by decide +kernel
theorem rawFrame00Block2967_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block2967=true := adjacent_block_sound 0 (by decide) rawFrame00Block2967 rawFrame00Block2967_adjacent_checked
theorem rawFrame00Block2967_size_checked : (rawFrame00Block2967.size==256)=true := by decide +kernel
theorem rawFrame00Block2967_boundary_checked : decide (rawFrame00Block2966[rawFrame00Block2966.size-1]!.singletonWord < rawFrame00Block2967[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block2967_checked

theorem rawFrame00Block2968_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block2968=true := by decide +kernel
theorem rawFrame00Block2968_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block2968=true := adjacent_block_sound 0 (by decide) rawFrame00Block2968 rawFrame00Block2968_adjacent_checked
theorem rawFrame00Block2968_size_checked : (rawFrame00Block2968.size==256)=true := by decide +kernel
theorem rawFrame00Block2968_boundary_checked : decide (rawFrame00Block2967[rawFrame00Block2967.size-1]!.singletonWord < rawFrame00Block2968[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block2968_checked

theorem rawFrame00Block2969_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block2969=true := by decide +kernel
theorem rawFrame00Block2969_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block2969=true := adjacent_block_sound 0 (by decide) rawFrame00Block2969 rawFrame00Block2969_adjacent_checked
theorem rawFrame00Block2969_size_checked : (rawFrame00Block2969.size==256)=true := by decide +kernel
theorem rawFrame00Block2969_boundary_checked : decide (rawFrame00Block2968[rawFrame00Block2968.size-1]!.singletonWord < rawFrame00Block2969[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block2969_checked

theorem rawFrame00Block2970_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block2970=true := by decide +kernel
theorem rawFrame00Block2970_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block2970=true := adjacent_block_sound 0 (by decide) rawFrame00Block2970 rawFrame00Block2970_adjacent_checked
theorem rawFrame00Block2970_size_checked : (rawFrame00Block2970.size==256)=true := by decide +kernel
theorem rawFrame00Block2970_boundary_checked : decide (rawFrame00Block2969[rawFrame00Block2969.size-1]!.singletonWord < rawFrame00Block2970[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block2970_checked

theorem rawFrame00Block2971_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block2971=true := by decide +kernel
theorem rawFrame00Block2971_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block2971=true := adjacent_block_sound 0 (by decide) rawFrame00Block2971 rawFrame00Block2971_adjacent_checked
theorem rawFrame00Block2971_size_checked : (rawFrame00Block2971.size==256)=true := by decide +kernel
theorem rawFrame00Block2971_boundary_checked : decide (rawFrame00Block2970[rawFrame00Block2970.size-1]!.singletonWord < rawFrame00Block2971[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block2971_checked

theorem rawFrame00Block2972_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block2972=true := by decide +kernel
theorem rawFrame00Block2972_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block2972=true := adjacent_block_sound 0 (by decide) rawFrame00Block2972 rawFrame00Block2972_adjacent_checked
theorem rawFrame00Block2972_size_checked : (rawFrame00Block2972.size==256)=true := by decide +kernel
theorem rawFrame00Block2972_boundary_checked : decide (rawFrame00Block2971[rawFrame00Block2971.size-1]!.singletonWord < rawFrame00Block2972[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block2972_checked

theorem rawFrame00Block2973_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block2973=true := by decide +kernel
theorem rawFrame00Block2973_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block2973=true := adjacent_block_sound 0 (by decide) rawFrame00Block2973 rawFrame00Block2973_adjacent_checked
theorem rawFrame00Block2973_size_checked : (rawFrame00Block2973.size==256)=true := by decide +kernel
theorem rawFrame00Block2973_boundary_checked : decide (rawFrame00Block2972[rawFrame00Block2972.size-1]!.singletonWord < rawFrame00Block2973[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block2973_checked

theorem rawFrame00Block2974_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block2974=true := by decide +kernel
theorem rawFrame00Block2974_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block2974=true := adjacent_block_sound 0 (by decide) rawFrame00Block2974 rawFrame00Block2974_adjacent_checked
theorem rawFrame00Block2974_size_checked : (rawFrame00Block2974.size==256)=true := by decide +kernel
theorem rawFrame00Block2974_boundary_checked : decide (rawFrame00Block2973[rawFrame00Block2973.size-1]!.singletonWord < rawFrame00Block2974[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block2974_checked

theorem rawFrame00Block2975_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block2975=true := by decide +kernel
theorem rawFrame00Block2975_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block2975=true := adjacent_block_sound 0 (by decide) rawFrame00Block2975 rawFrame00Block2975_adjacent_checked
theorem rawFrame00Block2975_size_checked : (rawFrame00Block2975.size==256)=true := by decide +kernel
theorem rawFrame00Block2975_boundary_checked : decide (rawFrame00Block2974[rawFrame00Block2974.size-1]!.singletonWord < rawFrame00Block2975[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block2975_checked

end TanukiP62.RawSyndromeCover.CertificateData
