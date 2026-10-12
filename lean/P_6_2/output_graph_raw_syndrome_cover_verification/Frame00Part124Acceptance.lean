import P_6_2.output_graph_raw_syndrome_cover_verification.Frame00Part124
import P_6_2.output_graph_raw_syndrome_cover_verification.Frames
import P_6_2.output_graph_raw_syndrome_cover_verification.NormalizedTargets
import P_6_2.output_graph_raw_syndrome_cover_verification.Checks
import P_6_2.output_graph_raw_syndrome_cover_verification.AdjacentListEvaluation
import P_6_2.output_graph_raw_syndrome_cover_verification.Frame00Part123
namespace TanukiP62.RawSyndromeCover.CertificateData
open CoordinateSwapEvaluation
set_option maxHeartbeats 0
set_option maxRecDepth 100000

theorem rawFrame00Block3968_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block3968=true := by decide +kernel
theorem rawFrame00Block3968_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block3968=true := adjacent_block_sound 0 (by decide) rawFrame00Block3968 rawFrame00Block3968_adjacent_checked
theorem rawFrame00Block3968_size_checked : (rawFrame00Block3968.size==256)=true := by decide +kernel
theorem rawFrame00Block3968_boundary_checked : decide (rawFrame00Block3967[rawFrame00Block3967.size-1]!.singletonWord < rawFrame00Block3968[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block3968_checked

theorem rawFrame00Block3969_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block3969=true := by decide +kernel
theorem rawFrame00Block3969_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block3969=true := adjacent_block_sound 0 (by decide) rawFrame00Block3969 rawFrame00Block3969_adjacent_checked
theorem rawFrame00Block3969_size_checked : (rawFrame00Block3969.size==256)=true := by decide +kernel
theorem rawFrame00Block3969_boundary_checked : decide (rawFrame00Block3968[rawFrame00Block3968.size-1]!.singletonWord < rawFrame00Block3969[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block3969_checked

theorem rawFrame00Block3970_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block3970=true := by decide +kernel
theorem rawFrame00Block3970_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block3970=true := adjacent_block_sound 0 (by decide) rawFrame00Block3970 rawFrame00Block3970_adjacent_checked
theorem rawFrame00Block3970_size_checked : (rawFrame00Block3970.size==256)=true := by decide +kernel
theorem rawFrame00Block3970_boundary_checked : decide (rawFrame00Block3969[rawFrame00Block3969.size-1]!.singletonWord < rawFrame00Block3970[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block3970_checked

theorem rawFrame00Block3971_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block3971=true := by decide +kernel
theorem rawFrame00Block3971_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block3971=true := adjacent_block_sound 0 (by decide) rawFrame00Block3971 rawFrame00Block3971_adjacent_checked
theorem rawFrame00Block3971_size_checked : (rawFrame00Block3971.size==256)=true := by decide +kernel
theorem rawFrame00Block3971_boundary_checked : decide (rawFrame00Block3970[rawFrame00Block3970.size-1]!.singletonWord < rawFrame00Block3971[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block3971_checked

theorem rawFrame00Block3972_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block3972=true := by decide +kernel
theorem rawFrame00Block3972_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block3972=true := adjacent_block_sound 0 (by decide) rawFrame00Block3972 rawFrame00Block3972_adjacent_checked
theorem rawFrame00Block3972_size_checked : (rawFrame00Block3972.size==256)=true := by decide +kernel
theorem rawFrame00Block3972_boundary_checked : decide (rawFrame00Block3971[rawFrame00Block3971.size-1]!.singletonWord < rawFrame00Block3972[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block3972_checked

theorem rawFrame00Block3973_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block3973=true := by decide +kernel
theorem rawFrame00Block3973_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block3973=true := adjacent_block_sound 0 (by decide) rawFrame00Block3973 rawFrame00Block3973_adjacent_checked
theorem rawFrame00Block3973_size_checked : (rawFrame00Block3973.size==256)=true := by decide +kernel
theorem rawFrame00Block3973_boundary_checked : decide (rawFrame00Block3972[rawFrame00Block3972.size-1]!.singletonWord < rawFrame00Block3973[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block3973_checked

theorem rawFrame00Block3974_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block3974=true := by decide +kernel
theorem rawFrame00Block3974_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block3974=true := adjacent_block_sound 0 (by decide) rawFrame00Block3974 rawFrame00Block3974_adjacent_checked
theorem rawFrame00Block3974_size_checked : (rawFrame00Block3974.size==256)=true := by decide +kernel
theorem rawFrame00Block3974_boundary_checked : decide (rawFrame00Block3973[rawFrame00Block3973.size-1]!.singletonWord < rawFrame00Block3974[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block3974_checked

theorem rawFrame00Block3975_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block3975=true := by decide +kernel
theorem rawFrame00Block3975_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block3975=true := adjacent_block_sound 0 (by decide) rawFrame00Block3975 rawFrame00Block3975_adjacent_checked
theorem rawFrame00Block3975_size_checked : (rawFrame00Block3975.size==256)=true := by decide +kernel
theorem rawFrame00Block3975_boundary_checked : decide (rawFrame00Block3974[rawFrame00Block3974.size-1]!.singletonWord < rawFrame00Block3975[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block3975_checked

theorem rawFrame00Block3976_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block3976=true := by decide +kernel
theorem rawFrame00Block3976_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block3976=true := adjacent_block_sound 0 (by decide) rawFrame00Block3976 rawFrame00Block3976_adjacent_checked
theorem rawFrame00Block3976_size_checked : (rawFrame00Block3976.size==256)=true := by decide +kernel
theorem rawFrame00Block3976_boundary_checked : decide (rawFrame00Block3975[rawFrame00Block3975.size-1]!.singletonWord < rawFrame00Block3976[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block3976_checked

theorem rawFrame00Block3977_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block3977=true := by decide +kernel
theorem rawFrame00Block3977_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block3977=true := adjacent_block_sound 0 (by decide) rawFrame00Block3977 rawFrame00Block3977_adjacent_checked
theorem rawFrame00Block3977_size_checked : (rawFrame00Block3977.size==256)=true := by decide +kernel
theorem rawFrame00Block3977_boundary_checked : decide (rawFrame00Block3976[rawFrame00Block3976.size-1]!.singletonWord < rawFrame00Block3977[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block3977_checked

theorem rawFrame00Block3978_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block3978=true := by decide +kernel
theorem rawFrame00Block3978_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block3978=true := adjacent_block_sound 0 (by decide) rawFrame00Block3978 rawFrame00Block3978_adjacent_checked
theorem rawFrame00Block3978_size_checked : (rawFrame00Block3978.size==256)=true := by decide +kernel
theorem rawFrame00Block3978_boundary_checked : decide (rawFrame00Block3977[rawFrame00Block3977.size-1]!.singletonWord < rawFrame00Block3978[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block3978_checked

theorem rawFrame00Block3979_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block3979=true := by decide +kernel
theorem rawFrame00Block3979_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block3979=true := adjacent_block_sound 0 (by decide) rawFrame00Block3979 rawFrame00Block3979_adjacent_checked
theorem rawFrame00Block3979_size_checked : (rawFrame00Block3979.size==256)=true := by decide +kernel
theorem rawFrame00Block3979_boundary_checked : decide (rawFrame00Block3978[rawFrame00Block3978.size-1]!.singletonWord < rawFrame00Block3979[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block3979_checked

theorem rawFrame00Block3980_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block3980=true := by decide +kernel
theorem rawFrame00Block3980_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block3980=true := adjacent_block_sound 0 (by decide) rawFrame00Block3980 rawFrame00Block3980_adjacent_checked
theorem rawFrame00Block3980_size_checked : (rawFrame00Block3980.size==256)=true := by decide +kernel
theorem rawFrame00Block3980_boundary_checked : decide (rawFrame00Block3979[rawFrame00Block3979.size-1]!.singletonWord < rawFrame00Block3980[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block3980_checked

theorem rawFrame00Block3981_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block3981=true := by decide +kernel
theorem rawFrame00Block3981_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block3981=true := adjacent_block_sound 0 (by decide) rawFrame00Block3981 rawFrame00Block3981_adjacent_checked
theorem rawFrame00Block3981_size_checked : (rawFrame00Block3981.size==256)=true := by decide +kernel
theorem rawFrame00Block3981_boundary_checked : decide (rawFrame00Block3980[rawFrame00Block3980.size-1]!.singletonWord < rawFrame00Block3981[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block3981_checked

theorem rawFrame00Block3982_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block3982=true := by decide +kernel
theorem rawFrame00Block3982_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block3982=true := adjacent_block_sound 0 (by decide) rawFrame00Block3982 rawFrame00Block3982_adjacent_checked
theorem rawFrame00Block3982_size_checked : (rawFrame00Block3982.size==256)=true := by decide +kernel
theorem rawFrame00Block3982_boundary_checked : decide (rawFrame00Block3981[rawFrame00Block3981.size-1]!.singletonWord < rawFrame00Block3982[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block3982_checked

theorem rawFrame00Block3983_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block3983=true := by decide +kernel
theorem rawFrame00Block3983_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block3983=true := adjacent_block_sound 0 (by decide) rawFrame00Block3983 rawFrame00Block3983_adjacent_checked
theorem rawFrame00Block3983_size_checked : (rawFrame00Block3983.size==256)=true := by decide +kernel
theorem rawFrame00Block3983_boundary_checked : decide (rawFrame00Block3982[rawFrame00Block3982.size-1]!.singletonWord < rawFrame00Block3983[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block3983_checked

theorem rawFrame00Block3984_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block3984=true := by decide +kernel
theorem rawFrame00Block3984_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block3984=true := adjacent_block_sound 0 (by decide) rawFrame00Block3984 rawFrame00Block3984_adjacent_checked
theorem rawFrame00Block3984_size_checked : (rawFrame00Block3984.size==256)=true := by decide +kernel
theorem rawFrame00Block3984_boundary_checked : decide (rawFrame00Block3983[rawFrame00Block3983.size-1]!.singletonWord < rawFrame00Block3984[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block3984_checked

theorem rawFrame00Block3985_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block3985=true := by decide +kernel
theorem rawFrame00Block3985_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block3985=true := adjacent_block_sound 0 (by decide) rawFrame00Block3985 rawFrame00Block3985_adjacent_checked
theorem rawFrame00Block3985_size_checked : (rawFrame00Block3985.size==256)=true := by decide +kernel
theorem rawFrame00Block3985_boundary_checked : decide (rawFrame00Block3984[rawFrame00Block3984.size-1]!.singletonWord < rawFrame00Block3985[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block3985_checked

theorem rawFrame00Block3986_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block3986=true := by decide +kernel
theorem rawFrame00Block3986_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block3986=true := adjacent_block_sound 0 (by decide) rawFrame00Block3986 rawFrame00Block3986_adjacent_checked
theorem rawFrame00Block3986_size_checked : (rawFrame00Block3986.size==256)=true := by decide +kernel
theorem rawFrame00Block3986_boundary_checked : decide (rawFrame00Block3985[rawFrame00Block3985.size-1]!.singletonWord < rawFrame00Block3986[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block3986_checked

theorem rawFrame00Block3987_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block3987=true := by decide +kernel
theorem rawFrame00Block3987_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block3987=true := adjacent_block_sound 0 (by decide) rawFrame00Block3987 rawFrame00Block3987_adjacent_checked
theorem rawFrame00Block3987_size_checked : (rawFrame00Block3987.size==256)=true := by decide +kernel
theorem rawFrame00Block3987_boundary_checked : decide (rawFrame00Block3986[rawFrame00Block3986.size-1]!.singletonWord < rawFrame00Block3987[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block3987_checked

theorem rawFrame00Block3988_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block3988=true := by decide +kernel
theorem rawFrame00Block3988_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block3988=true := adjacent_block_sound 0 (by decide) rawFrame00Block3988 rawFrame00Block3988_adjacent_checked
theorem rawFrame00Block3988_size_checked : (rawFrame00Block3988.size==256)=true := by decide +kernel
theorem rawFrame00Block3988_boundary_checked : decide (rawFrame00Block3987[rawFrame00Block3987.size-1]!.singletonWord < rawFrame00Block3988[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block3988_checked

theorem rawFrame00Block3989_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block3989=true := by decide +kernel
theorem rawFrame00Block3989_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block3989=true := adjacent_block_sound 0 (by decide) rawFrame00Block3989 rawFrame00Block3989_adjacent_checked
theorem rawFrame00Block3989_size_checked : (rawFrame00Block3989.size==256)=true := by decide +kernel
theorem rawFrame00Block3989_boundary_checked : decide (rawFrame00Block3988[rawFrame00Block3988.size-1]!.singletonWord < rawFrame00Block3989[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block3989_checked

theorem rawFrame00Block3990_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block3990=true := by decide +kernel
theorem rawFrame00Block3990_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block3990=true := adjacent_block_sound 0 (by decide) rawFrame00Block3990 rawFrame00Block3990_adjacent_checked
theorem rawFrame00Block3990_size_checked : (rawFrame00Block3990.size==256)=true := by decide +kernel
theorem rawFrame00Block3990_boundary_checked : decide (rawFrame00Block3989[rawFrame00Block3989.size-1]!.singletonWord < rawFrame00Block3990[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block3990_checked

theorem rawFrame00Block3991_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block3991=true := by decide +kernel
theorem rawFrame00Block3991_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block3991=true := adjacent_block_sound 0 (by decide) rawFrame00Block3991 rawFrame00Block3991_adjacent_checked
theorem rawFrame00Block3991_size_checked : (rawFrame00Block3991.size==256)=true := by decide +kernel
theorem rawFrame00Block3991_boundary_checked : decide (rawFrame00Block3990[rawFrame00Block3990.size-1]!.singletonWord < rawFrame00Block3991[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block3991_checked

theorem rawFrame00Block3992_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block3992=true := by decide +kernel
theorem rawFrame00Block3992_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block3992=true := adjacent_block_sound 0 (by decide) rawFrame00Block3992 rawFrame00Block3992_adjacent_checked
theorem rawFrame00Block3992_size_checked : (rawFrame00Block3992.size==256)=true := by decide +kernel
theorem rawFrame00Block3992_boundary_checked : decide (rawFrame00Block3991[rawFrame00Block3991.size-1]!.singletonWord < rawFrame00Block3992[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block3992_checked

theorem rawFrame00Block3993_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block3993=true := by decide +kernel
theorem rawFrame00Block3993_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block3993=true := adjacent_block_sound 0 (by decide) rawFrame00Block3993 rawFrame00Block3993_adjacent_checked
theorem rawFrame00Block3993_size_checked : (rawFrame00Block3993.size==256)=true := by decide +kernel
theorem rawFrame00Block3993_boundary_checked : decide (rawFrame00Block3992[rawFrame00Block3992.size-1]!.singletonWord < rawFrame00Block3993[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block3993_checked

theorem rawFrame00Block3994_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block3994=true := by decide +kernel
theorem rawFrame00Block3994_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block3994=true := adjacent_block_sound 0 (by decide) rawFrame00Block3994 rawFrame00Block3994_adjacent_checked
theorem rawFrame00Block3994_size_checked : (rawFrame00Block3994.size==256)=true := by decide +kernel
theorem rawFrame00Block3994_boundary_checked : decide (rawFrame00Block3993[rawFrame00Block3993.size-1]!.singletonWord < rawFrame00Block3994[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block3994_checked

theorem rawFrame00Block3995_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block3995=true := by decide +kernel
theorem rawFrame00Block3995_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block3995=true := adjacent_block_sound 0 (by decide) rawFrame00Block3995 rawFrame00Block3995_adjacent_checked
theorem rawFrame00Block3995_size_checked : (rawFrame00Block3995.size==256)=true := by decide +kernel
theorem rawFrame00Block3995_boundary_checked : decide (rawFrame00Block3994[rawFrame00Block3994.size-1]!.singletonWord < rawFrame00Block3995[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block3995_checked

theorem rawFrame00Block3996_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block3996=true := by decide +kernel
theorem rawFrame00Block3996_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block3996=true := adjacent_block_sound 0 (by decide) rawFrame00Block3996 rawFrame00Block3996_adjacent_checked
theorem rawFrame00Block3996_size_checked : (rawFrame00Block3996.size==256)=true := by decide +kernel
theorem rawFrame00Block3996_boundary_checked : decide (rawFrame00Block3995[rawFrame00Block3995.size-1]!.singletonWord < rawFrame00Block3996[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block3996_checked

theorem rawFrame00Block3997_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block3997=true := by decide +kernel
theorem rawFrame00Block3997_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block3997=true := adjacent_block_sound 0 (by decide) rawFrame00Block3997 rawFrame00Block3997_adjacent_checked
theorem rawFrame00Block3997_size_checked : (rawFrame00Block3997.size==256)=true := by decide +kernel
theorem rawFrame00Block3997_boundary_checked : decide (rawFrame00Block3996[rawFrame00Block3996.size-1]!.singletonWord < rawFrame00Block3997[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block3997_checked

theorem rawFrame00Block3998_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block3998=true := by decide +kernel
theorem rawFrame00Block3998_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block3998=true := adjacent_block_sound 0 (by decide) rawFrame00Block3998 rawFrame00Block3998_adjacent_checked
theorem rawFrame00Block3998_size_checked : (rawFrame00Block3998.size==256)=true := by decide +kernel
theorem rawFrame00Block3998_boundary_checked : decide (rawFrame00Block3997[rawFrame00Block3997.size-1]!.singletonWord < rawFrame00Block3998[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block3998_checked

theorem rawFrame00Block3999_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block3999=true := by decide +kernel
theorem rawFrame00Block3999_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block3999=true := adjacent_block_sound 0 (by decide) rawFrame00Block3999 rawFrame00Block3999_adjacent_checked
theorem rawFrame00Block3999_size_checked : (rawFrame00Block3999.size==256)=true := by decide +kernel
theorem rawFrame00Block3999_boundary_checked : decide (rawFrame00Block3998[rawFrame00Block3998.size-1]!.singletonWord < rawFrame00Block3999[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block3999_checked

end TanukiP62.RawSyndromeCover.CertificateData
