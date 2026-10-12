import P_6_2.output_graph_raw_syndrome_cover_verification.Frame00Part122
import P_6_2.output_graph_raw_syndrome_cover_verification.Frames
import P_6_2.output_graph_raw_syndrome_cover_verification.NormalizedTargets
import P_6_2.output_graph_raw_syndrome_cover_verification.Checks
import P_6_2.output_graph_raw_syndrome_cover_verification.AdjacentListEvaluation
import P_6_2.output_graph_raw_syndrome_cover_verification.Frame00Part121
namespace TanukiP62.RawSyndromeCover.CertificateData
open CoordinateSwapEvaluation
set_option maxHeartbeats 0
set_option maxRecDepth 100000

theorem rawFrame00Block3904_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block3904=true := by decide +kernel
theorem rawFrame00Block3904_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block3904=true := adjacent_block_sound 0 (by decide) rawFrame00Block3904 rawFrame00Block3904_adjacent_checked
theorem rawFrame00Block3904_size_checked : (rawFrame00Block3904.size==256)=true := by decide +kernel
theorem rawFrame00Block3904_boundary_checked : decide (rawFrame00Block3903[rawFrame00Block3903.size-1]!.singletonWord < rawFrame00Block3904[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block3904_checked

theorem rawFrame00Block3905_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block3905=true := by decide +kernel
theorem rawFrame00Block3905_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block3905=true := adjacent_block_sound 0 (by decide) rawFrame00Block3905 rawFrame00Block3905_adjacent_checked
theorem rawFrame00Block3905_size_checked : (rawFrame00Block3905.size==256)=true := by decide +kernel
theorem rawFrame00Block3905_boundary_checked : decide (rawFrame00Block3904[rawFrame00Block3904.size-1]!.singletonWord < rawFrame00Block3905[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block3905_checked

theorem rawFrame00Block3906_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block3906=true := by decide +kernel
theorem rawFrame00Block3906_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block3906=true := adjacent_block_sound 0 (by decide) rawFrame00Block3906 rawFrame00Block3906_adjacent_checked
theorem rawFrame00Block3906_size_checked : (rawFrame00Block3906.size==256)=true := by decide +kernel
theorem rawFrame00Block3906_boundary_checked : decide (rawFrame00Block3905[rawFrame00Block3905.size-1]!.singletonWord < rawFrame00Block3906[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block3906_checked

theorem rawFrame00Block3907_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block3907=true := by decide +kernel
theorem rawFrame00Block3907_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block3907=true := adjacent_block_sound 0 (by decide) rawFrame00Block3907 rawFrame00Block3907_adjacent_checked
theorem rawFrame00Block3907_size_checked : (rawFrame00Block3907.size==256)=true := by decide +kernel
theorem rawFrame00Block3907_boundary_checked : decide (rawFrame00Block3906[rawFrame00Block3906.size-1]!.singletonWord < rawFrame00Block3907[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block3907_checked

theorem rawFrame00Block3908_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block3908=true := by decide +kernel
theorem rawFrame00Block3908_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block3908=true := adjacent_block_sound 0 (by decide) rawFrame00Block3908 rawFrame00Block3908_adjacent_checked
theorem rawFrame00Block3908_size_checked : (rawFrame00Block3908.size==256)=true := by decide +kernel
theorem rawFrame00Block3908_boundary_checked : decide (rawFrame00Block3907[rawFrame00Block3907.size-1]!.singletonWord < rawFrame00Block3908[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block3908_checked

theorem rawFrame00Block3909_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block3909=true := by decide +kernel
theorem rawFrame00Block3909_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block3909=true := adjacent_block_sound 0 (by decide) rawFrame00Block3909 rawFrame00Block3909_adjacent_checked
theorem rawFrame00Block3909_size_checked : (rawFrame00Block3909.size==256)=true := by decide +kernel
theorem rawFrame00Block3909_boundary_checked : decide (rawFrame00Block3908[rawFrame00Block3908.size-1]!.singletonWord < rawFrame00Block3909[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block3909_checked

theorem rawFrame00Block3910_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block3910=true := by decide +kernel
theorem rawFrame00Block3910_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block3910=true := adjacent_block_sound 0 (by decide) rawFrame00Block3910 rawFrame00Block3910_adjacent_checked
theorem rawFrame00Block3910_size_checked : (rawFrame00Block3910.size==256)=true := by decide +kernel
theorem rawFrame00Block3910_boundary_checked : decide (rawFrame00Block3909[rawFrame00Block3909.size-1]!.singletonWord < rawFrame00Block3910[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block3910_checked

theorem rawFrame00Block3911_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block3911=true := by decide +kernel
theorem rawFrame00Block3911_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block3911=true := adjacent_block_sound 0 (by decide) rawFrame00Block3911 rawFrame00Block3911_adjacent_checked
theorem rawFrame00Block3911_size_checked : (rawFrame00Block3911.size==256)=true := by decide +kernel
theorem rawFrame00Block3911_boundary_checked : decide (rawFrame00Block3910[rawFrame00Block3910.size-1]!.singletonWord < rawFrame00Block3911[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block3911_checked

theorem rawFrame00Block3912_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block3912=true := by decide +kernel
theorem rawFrame00Block3912_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block3912=true := adjacent_block_sound 0 (by decide) rawFrame00Block3912 rawFrame00Block3912_adjacent_checked
theorem rawFrame00Block3912_size_checked : (rawFrame00Block3912.size==256)=true := by decide +kernel
theorem rawFrame00Block3912_boundary_checked : decide (rawFrame00Block3911[rawFrame00Block3911.size-1]!.singletonWord < rawFrame00Block3912[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block3912_checked

theorem rawFrame00Block3913_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block3913=true := by decide +kernel
theorem rawFrame00Block3913_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block3913=true := adjacent_block_sound 0 (by decide) rawFrame00Block3913 rawFrame00Block3913_adjacent_checked
theorem rawFrame00Block3913_size_checked : (rawFrame00Block3913.size==256)=true := by decide +kernel
theorem rawFrame00Block3913_boundary_checked : decide (rawFrame00Block3912[rawFrame00Block3912.size-1]!.singletonWord < rawFrame00Block3913[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block3913_checked

theorem rawFrame00Block3914_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block3914=true := by decide +kernel
theorem rawFrame00Block3914_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block3914=true := adjacent_block_sound 0 (by decide) rawFrame00Block3914 rawFrame00Block3914_adjacent_checked
theorem rawFrame00Block3914_size_checked : (rawFrame00Block3914.size==256)=true := by decide +kernel
theorem rawFrame00Block3914_boundary_checked : decide (rawFrame00Block3913[rawFrame00Block3913.size-1]!.singletonWord < rawFrame00Block3914[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block3914_checked

theorem rawFrame00Block3915_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block3915=true := by decide +kernel
theorem rawFrame00Block3915_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block3915=true := adjacent_block_sound 0 (by decide) rawFrame00Block3915 rawFrame00Block3915_adjacent_checked
theorem rawFrame00Block3915_size_checked : (rawFrame00Block3915.size==256)=true := by decide +kernel
theorem rawFrame00Block3915_boundary_checked : decide (rawFrame00Block3914[rawFrame00Block3914.size-1]!.singletonWord < rawFrame00Block3915[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block3915_checked

theorem rawFrame00Block3916_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block3916=true := by decide +kernel
theorem rawFrame00Block3916_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block3916=true := adjacent_block_sound 0 (by decide) rawFrame00Block3916 rawFrame00Block3916_adjacent_checked
theorem rawFrame00Block3916_size_checked : (rawFrame00Block3916.size==256)=true := by decide +kernel
theorem rawFrame00Block3916_boundary_checked : decide (rawFrame00Block3915[rawFrame00Block3915.size-1]!.singletonWord < rawFrame00Block3916[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block3916_checked

theorem rawFrame00Block3917_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block3917=true := by decide +kernel
theorem rawFrame00Block3917_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block3917=true := adjacent_block_sound 0 (by decide) rawFrame00Block3917 rawFrame00Block3917_adjacent_checked
theorem rawFrame00Block3917_size_checked : (rawFrame00Block3917.size==256)=true := by decide +kernel
theorem rawFrame00Block3917_boundary_checked : decide (rawFrame00Block3916[rawFrame00Block3916.size-1]!.singletonWord < rawFrame00Block3917[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block3917_checked

theorem rawFrame00Block3918_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block3918=true := by decide +kernel
theorem rawFrame00Block3918_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block3918=true := adjacent_block_sound 0 (by decide) rawFrame00Block3918 rawFrame00Block3918_adjacent_checked
theorem rawFrame00Block3918_size_checked : (rawFrame00Block3918.size==256)=true := by decide +kernel
theorem rawFrame00Block3918_boundary_checked : decide (rawFrame00Block3917[rawFrame00Block3917.size-1]!.singletonWord < rawFrame00Block3918[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block3918_checked

theorem rawFrame00Block3919_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block3919=true := by decide +kernel
theorem rawFrame00Block3919_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block3919=true := adjacent_block_sound 0 (by decide) rawFrame00Block3919 rawFrame00Block3919_adjacent_checked
theorem rawFrame00Block3919_size_checked : (rawFrame00Block3919.size==256)=true := by decide +kernel
theorem rawFrame00Block3919_boundary_checked : decide (rawFrame00Block3918[rawFrame00Block3918.size-1]!.singletonWord < rawFrame00Block3919[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block3919_checked

theorem rawFrame00Block3920_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block3920=true := by decide +kernel
theorem rawFrame00Block3920_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block3920=true := adjacent_block_sound 0 (by decide) rawFrame00Block3920 rawFrame00Block3920_adjacent_checked
theorem rawFrame00Block3920_size_checked : (rawFrame00Block3920.size==256)=true := by decide +kernel
theorem rawFrame00Block3920_boundary_checked : decide (rawFrame00Block3919[rawFrame00Block3919.size-1]!.singletonWord < rawFrame00Block3920[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block3920_checked

theorem rawFrame00Block3921_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block3921=true := by decide +kernel
theorem rawFrame00Block3921_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block3921=true := adjacent_block_sound 0 (by decide) rawFrame00Block3921 rawFrame00Block3921_adjacent_checked
theorem rawFrame00Block3921_size_checked : (rawFrame00Block3921.size==256)=true := by decide +kernel
theorem rawFrame00Block3921_boundary_checked : decide (rawFrame00Block3920[rawFrame00Block3920.size-1]!.singletonWord < rawFrame00Block3921[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block3921_checked

theorem rawFrame00Block3922_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block3922=true := by decide +kernel
theorem rawFrame00Block3922_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block3922=true := adjacent_block_sound 0 (by decide) rawFrame00Block3922 rawFrame00Block3922_adjacent_checked
theorem rawFrame00Block3922_size_checked : (rawFrame00Block3922.size==256)=true := by decide +kernel
theorem rawFrame00Block3922_boundary_checked : decide (rawFrame00Block3921[rawFrame00Block3921.size-1]!.singletonWord < rawFrame00Block3922[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block3922_checked

theorem rawFrame00Block3923_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block3923=true := by decide +kernel
theorem rawFrame00Block3923_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block3923=true := adjacent_block_sound 0 (by decide) rawFrame00Block3923 rawFrame00Block3923_adjacent_checked
theorem rawFrame00Block3923_size_checked : (rawFrame00Block3923.size==256)=true := by decide +kernel
theorem rawFrame00Block3923_boundary_checked : decide (rawFrame00Block3922[rawFrame00Block3922.size-1]!.singletonWord < rawFrame00Block3923[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block3923_checked

theorem rawFrame00Block3924_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block3924=true := by decide +kernel
theorem rawFrame00Block3924_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block3924=true := adjacent_block_sound 0 (by decide) rawFrame00Block3924 rawFrame00Block3924_adjacent_checked
theorem rawFrame00Block3924_size_checked : (rawFrame00Block3924.size==256)=true := by decide +kernel
theorem rawFrame00Block3924_boundary_checked : decide (rawFrame00Block3923[rawFrame00Block3923.size-1]!.singletonWord < rawFrame00Block3924[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block3924_checked

theorem rawFrame00Block3925_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block3925=true := by decide +kernel
theorem rawFrame00Block3925_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block3925=true := adjacent_block_sound 0 (by decide) rawFrame00Block3925 rawFrame00Block3925_adjacent_checked
theorem rawFrame00Block3925_size_checked : (rawFrame00Block3925.size==256)=true := by decide +kernel
theorem rawFrame00Block3925_boundary_checked : decide (rawFrame00Block3924[rawFrame00Block3924.size-1]!.singletonWord < rawFrame00Block3925[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block3925_checked

theorem rawFrame00Block3926_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block3926=true := by decide +kernel
theorem rawFrame00Block3926_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block3926=true := adjacent_block_sound 0 (by decide) rawFrame00Block3926 rawFrame00Block3926_adjacent_checked
theorem rawFrame00Block3926_size_checked : (rawFrame00Block3926.size==256)=true := by decide +kernel
theorem rawFrame00Block3926_boundary_checked : decide (rawFrame00Block3925[rawFrame00Block3925.size-1]!.singletonWord < rawFrame00Block3926[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block3926_checked

theorem rawFrame00Block3927_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block3927=true := by decide +kernel
theorem rawFrame00Block3927_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block3927=true := adjacent_block_sound 0 (by decide) rawFrame00Block3927 rawFrame00Block3927_adjacent_checked
theorem rawFrame00Block3927_size_checked : (rawFrame00Block3927.size==256)=true := by decide +kernel
theorem rawFrame00Block3927_boundary_checked : decide (rawFrame00Block3926[rawFrame00Block3926.size-1]!.singletonWord < rawFrame00Block3927[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block3927_checked

theorem rawFrame00Block3928_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block3928=true := by decide +kernel
theorem rawFrame00Block3928_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block3928=true := adjacent_block_sound 0 (by decide) rawFrame00Block3928 rawFrame00Block3928_adjacent_checked
theorem rawFrame00Block3928_size_checked : (rawFrame00Block3928.size==256)=true := by decide +kernel
theorem rawFrame00Block3928_boundary_checked : decide (rawFrame00Block3927[rawFrame00Block3927.size-1]!.singletonWord < rawFrame00Block3928[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block3928_checked

theorem rawFrame00Block3929_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block3929=true := by decide +kernel
theorem rawFrame00Block3929_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block3929=true := adjacent_block_sound 0 (by decide) rawFrame00Block3929 rawFrame00Block3929_adjacent_checked
theorem rawFrame00Block3929_size_checked : (rawFrame00Block3929.size==256)=true := by decide +kernel
theorem rawFrame00Block3929_boundary_checked : decide (rawFrame00Block3928[rawFrame00Block3928.size-1]!.singletonWord < rawFrame00Block3929[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block3929_checked

theorem rawFrame00Block3930_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block3930=true := by decide +kernel
theorem rawFrame00Block3930_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block3930=true := adjacent_block_sound 0 (by decide) rawFrame00Block3930 rawFrame00Block3930_adjacent_checked
theorem rawFrame00Block3930_size_checked : (rawFrame00Block3930.size==256)=true := by decide +kernel
theorem rawFrame00Block3930_boundary_checked : decide (rawFrame00Block3929[rawFrame00Block3929.size-1]!.singletonWord < rawFrame00Block3930[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block3930_checked

theorem rawFrame00Block3931_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block3931=true := by decide +kernel
theorem rawFrame00Block3931_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block3931=true := adjacent_block_sound 0 (by decide) rawFrame00Block3931 rawFrame00Block3931_adjacent_checked
theorem rawFrame00Block3931_size_checked : (rawFrame00Block3931.size==256)=true := by decide +kernel
theorem rawFrame00Block3931_boundary_checked : decide (rawFrame00Block3930[rawFrame00Block3930.size-1]!.singletonWord < rawFrame00Block3931[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block3931_checked

theorem rawFrame00Block3932_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block3932=true := by decide +kernel
theorem rawFrame00Block3932_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block3932=true := adjacent_block_sound 0 (by decide) rawFrame00Block3932 rawFrame00Block3932_adjacent_checked
theorem rawFrame00Block3932_size_checked : (rawFrame00Block3932.size==256)=true := by decide +kernel
theorem rawFrame00Block3932_boundary_checked : decide (rawFrame00Block3931[rawFrame00Block3931.size-1]!.singletonWord < rawFrame00Block3932[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block3932_checked

theorem rawFrame00Block3933_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block3933=true := by decide +kernel
theorem rawFrame00Block3933_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block3933=true := adjacent_block_sound 0 (by decide) rawFrame00Block3933 rawFrame00Block3933_adjacent_checked
theorem rawFrame00Block3933_size_checked : (rawFrame00Block3933.size==256)=true := by decide +kernel
theorem rawFrame00Block3933_boundary_checked : decide (rawFrame00Block3932[rawFrame00Block3932.size-1]!.singletonWord < rawFrame00Block3933[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block3933_checked

theorem rawFrame00Block3934_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block3934=true := by decide +kernel
theorem rawFrame00Block3934_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block3934=true := adjacent_block_sound 0 (by decide) rawFrame00Block3934 rawFrame00Block3934_adjacent_checked
theorem rawFrame00Block3934_size_checked : (rawFrame00Block3934.size==256)=true := by decide +kernel
theorem rawFrame00Block3934_boundary_checked : decide (rawFrame00Block3933[rawFrame00Block3933.size-1]!.singletonWord < rawFrame00Block3934[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block3934_checked

theorem rawFrame00Block3935_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block3935=true := by decide +kernel
theorem rawFrame00Block3935_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block3935=true := adjacent_block_sound 0 (by decide) rawFrame00Block3935 rawFrame00Block3935_adjacent_checked
theorem rawFrame00Block3935_size_checked : (rawFrame00Block3935.size==256)=true := by decide +kernel
theorem rawFrame00Block3935_boundary_checked : decide (rawFrame00Block3934[rawFrame00Block3934.size-1]!.singletonWord < rawFrame00Block3935[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block3935_checked

end TanukiP62.RawSyndromeCover.CertificateData
