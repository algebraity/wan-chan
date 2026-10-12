import P_6_2.output_graph_raw_syndrome_cover_verification.Frame00Part123
import P_6_2.output_graph_raw_syndrome_cover_verification.Frames
import P_6_2.output_graph_raw_syndrome_cover_verification.NormalizedTargets
import P_6_2.output_graph_raw_syndrome_cover_verification.Checks
import P_6_2.output_graph_raw_syndrome_cover_verification.AdjacentListEvaluation
import P_6_2.output_graph_raw_syndrome_cover_verification.Frame00Part122
namespace TanukiP62.RawSyndromeCover.CertificateData
open CoordinateSwapEvaluation
set_option maxHeartbeats 0
set_option maxRecDepth 100000

theorem rawFrame00Block3936_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block3936=true := by decide +kernel
theorem rawFrame00Block3936_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block3936=true := adjacent_block_sound 0 (by decide) rawFrame00Block3936 rawFrame00Block3936_adjacent_checked
theorem rawFrame00Block3936_size_checked : (rawFrame00Block3936.size==256)=true := by decide +kernel
theorem rawFrame00Block3936_boundary_checked : decide (rawFrame00Block3935[rawFrame00Block3935.size-1]!.singletonWord < rawFrame00Block3936[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block3936_checked

theorem rawFrame00Block3937_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block3937=true := by decide +kernel
theorem rawFrame00Block3937_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block3937=true := adjacent_block_sound 0 (by decide) rawFrame00Block3937 rawFrame00Block3937_adjacent_checked
theorem rawFrame00Block3937_size_checked : (rawFrame00Block3937.size==256)=true := by decide +kernel
theorem rawFrame00Block3937_boundary_checked : decide (rawFrame00Block3936[rawFrame00Block3936.size-1]!.singletonWord < rawFrame00Block3937[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block3937_checked

theorem rawFrame00Block3938_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block3938=true := by decide +kernel
theorem rawFrame00Block3938_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block3938=true := adjacent_block_sound 0 (by decide) rawFrame00Block3938 rawFrame00Block3938_adjacent_checked
theorem rawFrame00Block3938_size_checked : (rawFrame00Block3938.size==256)=true := by decide +kernel
theorem rawFrame00Block3938_boundary_checked : decide (rawFrame00Block3937[rawFrame00Block3937.size-1]!.singletonWord < rawFrame00Block3938[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block3938_checked

theorem rawFrame00Block3939_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block3939=true := by decide +kernel
theorem rawFrame00Block3939_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block3939=true := adjacent_block_sound 0 (by decide) rawFrame00Block3939 rawFrame00Block3939_adjacent_checked
theorem rawFrame00Block3939_size_checked : (rawFrame00Block3939.size==256)=true := by decide +kernel
theorem rawFrame00Block3939_boundary_checked : decide (rawFrame00Block3938[rawFrame00Block3938.size-1]!.singletonWord < rawFrame00Block3939[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block3939_checked

theorem rawFrame00Block3940_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block3940=true := by decide +kernel
theorem rawFrame00Block3940_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block3940=true := adjacent_block_sound 0 (by decide) rawFrame00Block3940 rawFrame00Block3940_adjacent_checked
theorem rawFrame00Block3940_size_checked : (rawFrame00Block3940.size==256)=true := by decide +kernel
theorem rawFrame00Block3940_boundary_checked : decide (rawFrame00Block3939[rawFrame00Block3939.size-1]!.singletonWord < rawFrame00Block3940[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block3940_checked

theorem rawFrame00Block3941_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block3941=true := by decide +kernel
theorem rawFrame00Block3941_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block3941=true := adjacent_block_sound 0 (by decide) rawFrame00Block3941 rawFrame00Block3941_adjacent_checked
theorem rawFrame00Block3941_size_checked : (rawFrame00Block3941.size==256)=true := by decide +kernel
theorem rawFrame00Block3941_boundary_checked : decide (rawFrame00Block3940[rawFrame00Block3940.size-1]!.singletonWord < rawFrame00Block3941[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block3941_checked

theorem rawFrame00Block3942_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block3942=true := by decide +kernel
theorem rawFrame00Block3942_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block3942=true := adjacent_block_sound 0 (by decide) rawFrame00Block3942 rawFrame00Block3942_adjacent_checked
theorem rawFrame00Block3942_size_checked : (rawFrame00Block3942.size==256)=true := by decide +kernel
theorem rawFrame00Block3942_boundary_checked : decide (rawFrame00Block3941[rawFrame00Block3941.size-1]!.singletonWord < rawFrame00Block3942[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block3942_checked

theorem rawFrame00Block3943_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block3943=true := by decide +kernel
theorem rawFrame00Block3943_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block3943=true := adjacent_block_sound 0 (by decide) rawFrame00Block3943 rawFrame00Block3943_adjacent_checked
theorem rawFrame00Block3943_size_checked : (rawFrame00Block3943.size==256)=true := by decide +kernel
theorem rawFrame00Block3943_boundary_checked : decide (rawFrame00Block3942[rawFrame00Block3942.size-1]!.singletonWord < rawFrame00Block3943[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block3943_checked

theorem rawFrame00Block3944_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block3944=true := by decide +kernel
theorem rawFrame00Block3944_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block3944=true := adjacent_block_sound 0 (by decide) rawFrame00Block3944 rawFrame00Block3944_adjacent_checked
theorem rawFrame00Block3944_size_checked : (rawFrame00Block3944.size==256)=true := by decide +kernel
theorem rawFrame00Block3944_boundary_checked : decide (rawFrame00Block3943[rawFrame00Block3943.size-1]!.singletonWord < rawFrame00Block3944[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block3944_checked

theorem rawFrame00Block3945_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block3945=true := by decide +kernel
theorem rawFrame00Block3945_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block3945=true := adjacent_block_sound 0 (by decide) rawFrame00Block3945 rawFrame00Block3945_adjacent_checked
theorem rawFrame00Block3945_size_checked : (rawFrame00Block3945.size==256)=true := by decide +kernel
theorem rawFrame00Block3945_boundary_checked : decide (rawFrame00Block3944[rawFrame00Block3944.size-1]!.singletonWord < rawFrame00Block3945[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block3945_checked

theorem rawFrame00Block3946_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block3946=true := by decide +kernel
theorem rawFrame00Block3946_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block3946=true := adjacent_block_sound 0 (by decide) rawFrame00Block3946 rawFrame00Block3946_adjacent_checked
theorem rawFrame00Block3946_size_checked : (rawFrame00Block3946.size==256)=true := by decide +kernel
theorem rawFrame00Block3946_boundary_checked : decide (rawFrame00Block3945[rawFrame00Block3945.size-1]!.singletonWord < rawFrame00Block3946[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block3946_checked

theorem rawFrame00Block3947_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block3947=true := by decide +kernel
theorem rawFrame00Block3947_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block3947=true := adjacent_block_sound 0 (by decide) rawFrame00Block3947 rawFrame00Block3947_adjacent_checked
theorem rawFrame00Block3947_size_checked : (rawFrame00Block3947.size==256)=true := by decide +kernel
theorem rawFrame00Block3947_boundary_checked : decide (rawFrame00Block3946[rawFrame00Block3946.size-1]!.singletonWord < rawFrame00Block3947[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block3947_checked

theorem rawFrame00Block3948_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block3948=true := by decide +kernel
theorem rawFrame00Block3948_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block3948=true := adjacent_block_sound 0 (by decide) rawFrame00Block3948 rawFrame00Block3948_adjacent_checked
theorem rawFrame00Block3948_size_checked : (rawFrame00Block3948.size==256)=true := by decide +kernel
theorem rawFrame00Block3948_boundary_checked : decide (rawFrame00Block3947[rawFrame00Block3947.size-1]!.singletonWord < rawFrame00Block3948[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block3948_checked

theorem rawFrame00Block3949_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block3949=true := by decide +kernel
theorem rawFrame00Block3949_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block3949=true := adjacent_block_sound 0 (by decide) rawFrame00Block3949 rawFrame00Block3949_adjacent_checked
theorem rawFrame00Block3949_size_checked : (rawFrame00Block3949.size==256)=true := by decide +kernel
theorem rawFrame00Block3949_boundary_checked : decide (rawFrame00Block3948[rawFrame00Block3948.size-1]!.singletonWord < rawFrame00Block3949[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block3949_checked

theorem rawFrame00Block3950_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block3950=true := by decide +kernel
theorem rawFrame00Block3950_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block3950=true := adjacent_block_sound 0 (by decide) rawFrame00Block3950 rawFrame00Block3950_adjacent_checked
theorem rawFrame00Block3950_size_checked : (rawFrame00Block3950.size==256)=true := by decide +kernel
theorem rawFrame00Block3950_boundary_checked : decide (rawFrame00Block3949[rawFrame00Block3949.size-1]!.singletonWord < rawFrame00Block3950[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block3950_checked

theorem rawFrame00Block3951_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block3951=true := by decide +kernel
theorem rawFrame00Block3951_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block3951=true := adjacent_block_sound 0 (by decide) rawFrame00Block3951 rawFrame00Block3951_adjacent_checked
theorem rawFrame00Block3951_size_checked : (rawFrame00Block3951.size==256)=true := by decide +kernel
theorem rawFrame00Block3951_boundary_checked : decide (rawFrame00Block3950[rawFrame00Block3950.size-1]!.singletonWord < rawFrame00Block3951[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block3951_checked

theorem rawFrame00Block3952_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block3952=true := by decide +kernel
theorem rawFrame00Block3952_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block3952=true := adjacent_block_sound 0 (by decide) rawFrame00Block3952 rawFrame00Block3952_adjacent_checked
theorem rawFrame00Block3952_size_checked : (rawFrame00Block3952.size==256)=true := by decide +kernel
theorem rawFrame00Block3952_boundary_checked : decide (rawFrame00Block3951[rawFrame00Block3951.size-1]!.singletonWord < rawFrame00Block3952[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block3952_checked

theorem rawFrame00Block3953_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block3953=true := by decide +kernel
theorem rawFrame00Block3953_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block3953=true := adjacent_block_sound 0 (by decide) rawFrame00Block3953 rawFrame00Block3953_adjacent_checked
theorem rawFrame00Block3953_size_checked : (rawFrame00Block3953.size==256)=true := by decide +kernel
theorem rawFrame00Block3953_boundary_checked : decide (rawFrame00Block3952[rawFrame00Block3952.size-1]!.singletonWord < rawFrame00Block3953[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block3953_checked

theorem rawFrame00Block3954_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block3954=true := by decide +kernel
theorem rawFrame00Block3954_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block3954=true := adjacent_block_sound 0 (by decide) rawFrame00Block3954 rawFrame00Block3954_adjacent_checked
theorem rawFrame00Block3954_size_checked : (rawFrame00Block3954.size==256)=true := by decide +kernel
theorem rawFrame00Block3954_boundary_checked : decide (rawFrame00Block3953[rawFrame00Block3953.size-1]!.singletonWord < rawFrame00Block3954[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block3954_checked

theorem rawFrame00Block3955_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block3955=true := by decide +kernel
theorem rawFrame00Block3955_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block3955=true := adjacent_block_sound 0 (by decide) rawFrame00Block3955 rawFrame00Block3955_adjacent_checked
theorem rawFrame00Block3955_size_checked : (rawFrame00Block3955.size==256)=true := by decide +kernel
theorem rawFrame00Block3955_boundary_checked : decide (rawFrame00Block3954[rawFrame00Block3954.size-1]!.singletonWord < rawFrame00Block3955[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block3955_checked

theorem rawFrame00Block3956_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block3956=true := by decide +kernel
theorem rawFrame00Block3956_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block3956=true := adjacent_block_sound 0 (by decide) rawFrame00Block3956 rawFrame00Block3956_adjacent_checked
theorem rawFrame00Block3956_size_checked : (rawFrame00Block3956.size==256)=true := by decide +kernel
theorem rawFrame00Block3956_boundary_checked : decide (rawFrame00Block3955[rawFrame00Block3955.size-1]!.singletonWord < rawFrame00Block3956[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block3956_checked

theorem rawFrame00Block3957_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block3957=true := by decide +kernel
theorem rawFrame00Block3957_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block3957=true := adjacent_block_sound 0 (by decide) rawFrame00Block3957 rawFrame00Block3957_adjacent_checked
theorem rawFrame00Block3957_size_checked : (rawFrame00Block3957.size==256)=true := by decide +kernel
theorem rawFrame00Block3957_boundary_checked : decide (rawFrame00Block3956[rawFrame00Block3956.size-1]!.singletonWord < rawFrame00Block3957[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block3957_checked

theorem rawFrame00Block3958_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block3958=true := by decide +kernel
theorem rawFrame00Block3958_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block3958=true := adjacent_block_sound 0 (by decide) rawFrame00Block3958 rawFrame00Block3958_adjacent_checked
theorem rawFrame00Block3958_size_checked : (rawFrame00Block3958.size==256)=true := by decide +kernel
theorem rawFrame00Block3958_boundary_checked : decide (rawFrame00Block3957[rawFrame00Block3957.size-1]!.singletonWord < rawFrame00Block3958[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block3958_checked

theorem rawFrame00Block3959_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block3959=true := by decide +kernel
theorem rawFrame00Block3959_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block3959=true := adjacent_block_sound 0 (by decide) rawFrame00Block3959 rawFrame00Block3959_adjacent_checked
theorem rawFrame00Block3959_size_checked : (rawFrame00Block3959.size==256)=true := by decide +kernel
theorem rawFrame00Block3959_boundary_checked : decide (rawFrame00Block3958[rawFrame00Block3958.size-1]!.singletonWord < rawFrame00Block3959[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block3959_checked

theorem rawFrame00Block3960_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block3960=true := by decide +kernel
theorem rawFrame00Block3960_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block3960=true := adjacent_block_sound 0 (by decide) rawFrame00Block3960 rawFrame00Block3960_adjacent_checked
theorem rawFrame00Block3960_size_checked : (rawFrame00Block3960.size==256)=true := by decide +kernel
theorem rawFrame00Block3960_boundary_checked : decide (rawFrame00Block3959[rawFrame00Block3959.size-1]!.singletonWord < rawFrame00Block3960[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block3960_checked

theorem rawFrame00Block3961_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block3961=true := by decide +kernel
theorem rawFrame00Block3961_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block3961=true := adjacent_block_sound 0 (by decide) rawFrame00Block3961 rawFrame00Block3961_adjacent_checked
theorem rawFrame00Block3961_size_checked : (rawFrame00Block3961.size==256)=true := by decide +kernel
theorem rawFrame00Block3961_boundary_checked : decide (rawFrame00Block3960[rawFrame00Block3960.size-1]!.singletonWord < rawFrame00Block3961[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block3961_checked

theorem rawFrame00Block3962_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block3962=true := by decide +kernel
theorem rawFrame00Block3962_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block3962=true := adjacent_block_sound 0 (by decide) rawFrame00Block3962 rawFrame00Block3962_adjacent_checked
theorem rawFrame00Block3962_size_checked : (rawFrame00Block3962.size==256)=true := by decide +kernel
theorem rawFrame00Block3962_boundary_checked : decide (rawFrame00Block3961[rawFrame00Block3961.size-1]!.singletonWord < rawFrame00Block3962[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block3962_checked

theorem rawFrame00Block3963_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block3963=true := by decide +kernel
theorem rawFrame00Block3963_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block3963=true := adjacent_block_sound 0 (by decide) rawFrame00Block3963 rawFrame00Block3963_adjacent_checked
theorem rawFrame00Block3963_size_checked : (rawFrame00Block3963.size==256)=true := by decide +kernel
theorem rawFrame00Block3963_boundary_checked : decide (rawFrame00Block3962[rawFrame00Block3962.size-1]!.singletonWord < rawFrame00Block3963[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block3963_checked

theorem rawFrame00Block3964_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block3964=true := by decide +kernel
theorem rawFrame00Block3964_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block3964=true := adjacent_block_sound 0 (by decide) rawFrame00Block3964 rawFrame00Block3964_adjacent_checked
theorem rawFrame00Block3964_size_checked : (rawFrame00Block3964.size==256)=true := by decide +kernel
theorem rawFrame00Block3964_boundary_checked : decide (rawFrame00Block3963[rawFrame00Block3963.size-1]!.singletonWord < rawFrame00Block3964[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block3964_checked

theorem rawFrame00Block3965_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block3965=true := by decide +kernel
theorem rawFrame00Block3965_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block3965=true := adjacent_block_sound 0 (by decide) rawFrame00Block3965 rawFrame00Block3965_adjacent_checked
theorem rawFrame00Block3965_size_checked : (rawFrame00Block3965.size==256)=true := by decide +kernel
theorem rawFrame00Block3965_boundary_checked : decide (rawFrame00Block3964[rawFrame00Block3964.size-1]!.singletonWord < rawFrame00Block3965[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block3965_checked

theorem rawFrame00Block3966_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block3966=true := by decide +kernel
theorem rawFrame00Block3966_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block3966=true := adjacent_block_sound 0 (by decide) rawFrame00Block3966 rawFrame00Block3966_adjacent_checked
theorem rawFrame00Block3966_size_checked : (rawFrame00Block3966.size==256)=true := by decide +kernel
theorem rawFrame00Block3966_boundary_checked : decide (rawFrame00Block3965[rawFrame00Block3965.size-1]!.singletonWord < rawFrame00Block3966[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block3966_checked

theorem rawFrame00Block3967_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block3967=true := by decide +kernel
theorem rawFrame00Block3967_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block3967=true := adjacent_block_sound 0 (by decide) rawFrame00Block3967 rawFrame00Block3967_adjacent_checked
theorem rawFrame00Block3967_size_checked : (rawFrame00Block3967.size==256)=true := by decide +kernel
theorem rawFrame00Block3967_boundary_checked : decide (rawFrame00Block3966[rawFrame00Block3966.size-1]!.singletonWord < rawFrame00Block3967[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block3967_checked

end TanukiP62.RawSyndromeCover.CertificateData
