import P_6_2.output_graph_raw_syndrome_cover_verification.Frame01Part030
import P_6_2.output_graph_raw_syndrome_cover_verification.Frames
import P_6_2.output_graph_raw_syndrome_cover_verification.NormalizedTargets
import P_6_2.output_graph_raw_syndrome_cover_verification.Checks
import P_6_2.output_graph_raw_syndrome_cover_verification.AdjacentListEvaluation
import P_6_2.output_graph_raw_syndrome_cover_verification.Frame01Part029
namespace TanukiP62.RawSyndromeCover.CertificateData
open CoordinateSwapEvaluation
set_option maxHeartbeats 0
set_option maxRecDepth 100000

theorem rawFrame01Block0960_adjacent_checked : adjacentBlockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) (familyProgram 1) rawFrame01Block0960=true := by decide +kernel
theorem rawFrame01Block0960_checked : blockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) rawFrame01Block0960=true := adjacent_block_sound 1 (by decide) rawFrame01Block0960 rawFrame01Block0960_adjacent_checked
theorem rawFrame01Block0960_size_checked : (rawFrame01Block0960.size==256)=true := by decide +kernel
theorem rawFrame01Block0960_boundary_checked : decide (rawFrame01Block0959[rawFrame01Block0959.size-1]!.singletonWord < rawFrame01Block0960[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame01Block0960_checked

theorem rawFrame01Block0961_adjacent_checked : adjacentBlockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) (familyProgram 1) rawFrame01Block0961=true := by decide +kernel
theorem rawFrame01Block0961_checked : blockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) rawFrame01Block0961=true := adjacent_block_sound 1 (by decide) rawFrame01Block0961 rawFrame01Block0961_adjacent_checked
theorem rawFrame01Block0961_size_checked : (rawFrame01Block0961.size==256)=true := by decide +kernel
theorem rawFrame01Block0961_boundary_checked : decide (rawFrame01Block0960[rawFrame01Block0960.size-1]!.singletonWord < rawFrame01Block0961[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame01Block0961_checked

theorem rawFrame01Block0962_adjacent_checked : adjacentBlockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) (familyProgram 1) rawFrame01Block0962=true := by decide +kernel
theorem rawFrame01Block0962_checked : blockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) rawFrame01Block0962=true := adjacent_block_sound 1 (by decide) rawFrame01Block0962 rawFrame01Block0962_adjacent_checked
theorem rawFrame01Block0962_size_checked : (rawFrame01Block0962.size==256)=true := by decide +kernel
theorem rawFrame01Block0962_boundary_checked : decide (rawFrame01Block0961[rawFrame01Block0961.size-1]!.singletonWord < rawFrame01Block0962[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame01Block0962_checked

theorem rawFrame01Block0963_adjacent_checked : adjacentBlockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) (familyProgram 1) rawFrame01Block0963=true := by decide +kernel
theorem rawFrame01Block0963_checked : blockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) rawFrame01Block0963=true := adjacent_block_sound 1 (by decide) rawFrame01Block0963 rawFrame01Block0963_adjacent_checked
theorem rawFrame01Block0963_size_checked : (rawFrame01Block0963.size==256)=true := by decide +kernel
theorem rawFrame01Block0963_boundary_checked : decide (rawFrame01Block0962[rawFrame01Block0962.size-1]!.singletonWord < rawFrame01Block0963[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame01Block0963_checked

theorem rawFrame01Block0964_adjacent_checked : adjacentBlockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) (familyProgram 1) rawFrame01Block0964=true := by decide +kernel
theorem rawFrame01Block0964_checked : blockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) rawFrame01Block0964=true := adjacent_block_sound 1 (by decide) rawFrame01Block0964 rawFrame01Block0964_adjacent_checked
theorem rawFrame01Block0964_size_checked : (rawFrame01Block0964.size==256)=true := by decide +kernel
theorem rawFrame01Block0964_boundary_checked : decide (rawFrame01Block0963[rawFrame01Block0963.size-1]!.singletonWord < rawFrame01Block0964[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame01Block0964_checked

theorem rawFrame01Block0965_adjacent_checked : adjacentBlockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) (familyProgram 1) rawFrame01Block0965=true := by decide +kernel
theorem rawFrame01Block0965_checked : blockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) rawFrame01Block0965=true := adjacent_block_sound 1 (by decide) rawFrame01Block0965 rawFrame01Block0965_adjacent_checked
theorem rawFrame01Block0965_size_checked : (rawFrame01Block0965.size==256)=true := by decide +kernel
theorem rawFrame01Block0965_boundary_checked : decide (rawFrame01Block0964[rawFrame01Block0964.size-1]!.singletonWord < rawFrame01Block0965[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame01Block0965_checked

theorem rawFrame01Block0966_adjacent_checked : adjacentBlockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) (familyProgram 1) rawFrame01Block0966=true := by decide +kernel
theorem rawFrame01Block0966_checked : blockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) rawFrame01Block0966=true := adjacent_block_sound 1 (by decide) rawFrame01Block0966 rawFrame01Block0966_adjacent_checked
theorem rawFrame01Block0966_size_checked : (rawFrame01Block0966.size==256)=true := by decide +kernel
theorem rawFrame01Block0966_boundary_checked : decide (rawFrame01Block0965[rawFrame01Block0965.size-1]!.singletonWord < rawFrame01Block0966[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame01Block0966_checked

theorem rawFrame01Block0967_adjacent_checked : adjacentBlockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) (familyProgram 1) rawFrame01Block0967=true := by decide +kernel
theorem rawFrame01Block0967_checked : blockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) rawFrame01Block0967=true := adjacent_block_sound 1 (by decide) rawFrame01Block0967 rawFrame01Block0967_adjacent_checked
theorem rawFrame01Block0967_size_checked : (rawFrame01Block0967.size==256)=true := by decide +kernel
theorem rawFrame01Block0967_boundary_checked : decide (rawFrame01Block0966[rawFrame01Block0966.size-1]!.singletonWord < rawFrame01Block0967[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame01Block0967_checked

theorem rawFrame01Block0968_adjacent_checked : adjacentBlockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) (familyProgram 1) rawFrame01Block0968=true := by decide +kernel
theorem rawFrame01Block0968_checked : blockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) rawFrame01Block0968=true := adjacent_block_sound 1 (by decide) rawFrame01Block0968 rawFrame01Block0968_adjacent_checked
theorem rawFrame01Block0968_size_checked : (rawFrame01Block0968.size==256)=true := by decide +kernel
theorem rawFrame01Block0968_boundary_checked : decide (rawFrame01Block0967[rawFrame01Block0967.size-1]!.singletonWord < rawFrame01Block0968[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame01Block0968_checked

theorem rawFrame01Block0969_adjacent_checked : adjacentBlockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) (familyProgram 1) rawFrame01Block0969=true := by decide +kernel
theorem rawFrame01Block0969_checked : blockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) rawFrame01Block0969=true := adjacent_block_sound 1 (by decide) rawFrame01Block0969 rawFrame01Block0969_adjacent_checked
theorem rawFrame01Block0969_size_checked : (rawFrame01Block0969.size==256)=true := by decide +kernel
theorem rawFrame01Block0969_boundary_checked : decide (rawFrame01Block0968[rawFrame01Block0968.size-1]!.singletonWord < rawFrame01Block0969[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame01Block0969_checked

theorem rawFrame01Block0970_adjacent_checked : adjacentBlockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) (familyProgram 1) rawFrame01Block0970=true := by decide +kernel
theorem rawFrame01Block0970_checked : blockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) rawFrame01Block0970=true := adjacent_block_sound 1 (by decide) rawFrame01Block0970 rawFrame01Block0970_adjacent_checked
theorem rawFrame01Block0970_size_checked : (rawFrame01Block0970.size==256)=true := by decide +kernel
theorem rawFrame01Block0970_boundary_checked : decide (rawFrame01Block0969[rawFrame01Block0969.size-1]!.singletonWord < rawFrame01Block0970[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame01Block0970_checked

theorem rawFrame01Block0971_adjacent_checked : adjacentBlockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) (familyProgram 1) rawFrame01Block0971=true := by decide +kernel
theorem rawFrame01Block0971_checked : blockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) rawFrame01Block0971=true := adjacent_block_sound 1 (by decide) rawFrame01Block0971 rawFrame01Block0971_adjacent_checked
theorem rawFrame01Block0971_size_checked : (rawFrame01Block0971.size==256)=true := by decide +kernel
theorem rawFrame01Block0971_boundary_checked : decide (rawFrame01Block0970[rawFrame01Block0970.size-1]!.singletonWord < rawFrame01Block0971[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame01Block0971_checked

theorem rawFrame01Block0972_adjacent_checked : adjacentBlockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) (familyProgram 1) rawFrame01Block0972=true := by decide +kernel
theorem rawFrame01Block0972_checked : blockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) rawFrame01Block0972=true := adjacent_block_sound 1 (by decide) rawFrame01Block0972 rawFrame01Block0972_adjacent_checked
theorem rawFrame01Block0972_size_checked : (rawFrame01Block0972.size==256)=true := by decide +kernel
theorem rawFrame01Block0972_boundary_checked : decide (rawFrame01Block0971[rawFrame01Block0971.size-1]!.singletonWord < rawFrame01Block0972[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame01Block0972_checked

theorem rawFrame01Block0973_adjacent_checked : adjacentBlockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) (familyProgram 1) rawFrame01Block0973=true := by decide +kernel
theorem rawFrame01Block0973_checked : blockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) rawFrame01Block0973=true := adjacent_block_sound 1 (by decide) rawFrame01Block0973 rawFrame01Block0973_adjacent_checked
theorem rawFrame01Block0973_size_checked : (rawFrame01Block0973.size==256)=true := by decide +kernel
theorem rawFrame01Block0973_boundary_checked : decide (rawFrame01Block0972[rawFrame01Block0972.size-1]!.singletonWord < rawFrame01Block0973[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame01Block0973_checked

theorem rawFrame01Block0974_adjacent_checked : adjacentBlockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) (familyProgram 1) rawFrame01Block0974=true := by decide +kernel
theorem rawFrame01Block0974_checked : blockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) rawFrame01Block0974=true := adjacent_block_sound 1 (by decide) rawFrame01Block0974 rawFrame01Block0974_adjacent_checked
theorem rawFrame01Block0974_size_checked : (rawFrame01Block0974.size==256)=true := by decide +kernel
theorem rawFrame01Block0974_boundary_checked : decide (rawFrame01Block0973[rawFrame01Block0973.size-1]!.singletonWord < rawFrame01Block0974[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame01Block0974_checked

theorem rawFrame01Block0975_adjacent_checked : adjacentBlockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) (familyProgram 1) rawFrame01Block0975=true := by decide +kernel
theorem rawFrame01Block0975_checked : blockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) rawFrame01Block0975=true := adjacent_block_sound 1 (by decide) rawFrame01Block0975 rawFrame01Block0975_adjacent_checked
theorem rawFrame01Block0975_size_checked : (rawFrame01Block0975.size==256)=true := by decide +kernel
theorem rawFrame01Block0975_boundary_checked : decide (rawFrame01Block0974[rawFrame01Block0974.size-1]!.singletonWord < rawFrame01Block0975[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame01Block0975_checked

theorem rawFrame01Block0976_adjacent_checked : adjacentBlockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) (familyProgram 1) rawFrame01Block0976=true := by decide +kernel
theorem rawFrame01Block0976_checked : blockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) rawFrame01Block0976=true := adjacent_block_sound 1 (by decide) rawFrame01Block0976 rawFrame01Block0976_adjacent_checked
theorem rawFrame01Block0976_size_checked : (rawFrame01Block0976.size==256)=true := by decide +kernel
theorem rawFrame01Block0976_boundary_checked : decide (rawFrame01Block0975[rawFrame01Block0975.size-1]!.singletonWord < rawFrame01Block0976[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame01Block0976_checked

theorem rawFrame01Block0977_adjacent_checked : adjacentBlockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) (familyProgram 1) rawFrame01Block0977=true := by decide +kernel
theorem rawFrame01Block0977_checked : blockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) rawFrame01Block0977=true := adjacent_block_sound 1 (by decide) rawFrame01Block0977 rawFrame01Block0977_adjacent_checked
theorem rawFrame01Block0977_size_checked : (rawFrame01Block0977.size==256)=true := by decide +kernel
theorem rawFrame01Block0977_boundary_checked : decide (rawFrame01Block0976[rawFrame01Block0976.size-1]!.singletonWord < rawFrame01Block0977[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame01Block0977_checked

theorem rawFrame01Block0978_adjacent_checked : adjacentBlockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) (familyProgram 1) rawFrame01Block0978=true := by decide +kernel
theorem rawFrame01Block0978_checked : blockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) rawFrame01Block0978=true := adjacent_block_sound 1 (by decide) rawFrame01Block0978 rawFrame01Block0978_adjacent_checked
theorem rawFrame01Block0978_size_checked : (rawFrame01Block0978.size==256)=true := by decide +kernel
theorem rawFrame01Block0978_boundary_checked : decide (rawFrame01Block0977[rawFrame01Block0977.size-1]!.singletonWord < rawFrame01Block0978[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame01Block0978_checked

theorem rawFrame01Block0979_adjacent_checked : adjacentBlockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) (familyProgram 1) rawFrame01Block0979=true := by decide +kernel
theorem rawFrame01Block0979_checked : blockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) rawFrame01Block0979=true := adjacent_block_sound 1 (by decide) rawFrame01Block0979 rawFrame01Block0979_adjacent_checked
theorem rawFrame01Block0979_size_checked : (rawFrame01Block0979.size==256)=true := by decide +kernel
theorem rawFrame01Block0979_boundary_checked : decide (rawFrame01Block0978[rawFrame01Block0978.size-1]!.singletonWord < rawFrame01Block0979[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame01Block0979_checked

theorem rawFrame01Block0980_adjacent_checked : adjacentBlockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) (familyProgram 1) rawFrame01Block0980=true := by decide +kernel
theorem rawFrame01Block0980_checked : blockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) rawFrame01Block0980=true := adjacent_block_sound 1 (by decide) rawFrame01Block0980 rawFrame01Block0980_adjacent_checked
theorem rawFrame01Block0980_size_checked : (rawFrame01Block0980.size==256)=true := by decide +kernel
theorem rawFrame01Block0980_boundary_checked : decide (rawFrame01Block0979[rawFrame01Block0979.size-1]!.singletonWord < rawFrame01Block0980[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame01Block0980_checked

theorem rawFrame01Block0981_adjacent_checked : adjacentBlockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) (familyProgram 1) rawFrame01Block0981=true := by decide +kernel
theorem rawFrame01Block0981_checked : blockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) rawFrame01Block0981=true := adjacent_block_sound 1 (by decide) rawFrame01Block0981 rawFrame01Block0981_adjacent_checked
theorem rawFrame01Block0981_size_checked : (rawFrame01Block0981.size==256)=true := by decide +kernel
theorem rawFrame01Block0981_boundary_checked : decide (rawFrame01Block0980[rawFrame01Block0980.size-1]!.singletonWord < rawFrame01Block0981[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame01Block0981_checked

theorem rawFrame01Block0982_adjacent_checked : adjacentBlockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) (familyProgram 1) rawFrame01Block0982=true := by decide +kernel
theorem rawFrame01Block0982_checked : blockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) rawFrame01Block0982=true := adjacent_block_sound 1 (by decide) rawFrame01Block0982 rawFrame01Block0982_adjacent_checked
theorem rawFrame01Block0982_size_checked : (rawFrame01Block0982.size==256)=true := by decide +kernel
theorem rawFrame01Block0982_boundary_checked : decide (rawFrame01Block0981[rawFrame01Block0981.size-1]!.singletonWord < rawFrame01Block0982[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame01Block0982_checked

theorem rawFrame01Block0983_adjacent_checked : adjacentBlockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) (familyProgram 1) rawFrame01Block0983=true := by decide +kernel
theorem rawFrame01Block0983_checked : blockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) rawFrame01Block0983=true := adjacent_block_sound 1 (by decide) rawFrame01Block0983 rawFrame01Block0983_adjacent_checked
theorem rawFrame01Block0983_size_checked : (rawFrame01Block0983.size==256)=true := by decide +kernel
theorem rawFrame01Block0983_boundary_checked : decide (rawFrame01Block0982[rawFrame01Block0982.size-1]!.singletonWord < rawFrame01Block0983[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame01Block0983_checked

theorem rawFrame01Block0984_adjacent_checked : adjacentBlockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) (familyProgram 1) rawFrame01Block0984=true := by decide +kernel
theorem rawFrame01Block0984_checked : blockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) rawFrame01Block0984=true := adjacent_block_sound 1 (by decide) rawFrame01Block0984 rawFrame01Block0984_adjacent_checked
theorem rawFrame01Block0984_size_checked : (rawFrame01Block0984.size==256)=true := by decide +kernel
theorem rawFrame01Block0984_boundary_checked : decide (rawFrame01Block0983[rawFrame01Block0983.size-1]!.singletonWord < rawFrame01Block0984[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame01Block0984_checked

theorem rawFrame01Block0985_adjacent_checked : adjacentBlockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) (familyProgram 1) rawFrame01Block0985=true := by decide +kernel
theorem rawFrame01Block0985_checked : blockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) rawFrame01Block0985=true := adjacent_block_sound 1 (by decide) rawFrame01Block0985 rawFrame01Block0985_adjacent_checked
theorem rawFrame01Block0985_size_checked : (rawFrame01Block0985.size==256)=true := by decide +kernel
theorem rawFrame01Block0985_boundary_checked : decide (rawFrame01Block0984[rawFrame01Block0984.size-1]!.singletonWord < rawFrame01Block0985[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame01Block0985_checked

theorem rawFrame01Block0986_adjacent_checked : adjacentBlockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) (familyProgram 1) rawFrame01Block0986=true := by decide +kernel
theorem rawFrame01Block0986_checked : blockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) rawFrame01Block0986=true := adjacent_block_sound 1 (by decide) rawFrame01Block0986 rawFrame01Block0986_adjacent_checked
theorem rawFrame01Block0986_size_checked : (rawFrame01Block0986.size==256)=true := by decide +kernel
theorem rawFrame01Block0986_boundary_checked : decide (rawFrame01Block0985[rawFrame01Block0985.size-1]!.singletonWord < rawFrame01Block0986[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame01Block0986_checked

theorem rawFrame01Block0987_adjacent_checked : adjacentBlockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) (familyProgram 1) rawFrame01Block0987=true := by decide +kernel
theorem rawFrame01Block0987_checked : blockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) rawFrame01Block0987=true := adjacent_block_sound 1 (by decide) rawFrame01Block0987 rawFrame01Block0987_adjacent_checked
theorem rawFrame01Block0987_size_checked : (rawFrame01Block0987.size==256)=true := by decide +kernel
theorem rawFrame01Block0987_boundary_checked : decide (rawFrame01Block0986[rawFrame01Block0986.size-1]!.singletonWord < rawFrame01Block0987[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame01Block0987_checked

theorem rawFrame01Block0988_adjacent_checked : adjacentBlockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) (familyProgram 1) rawFrame01Block0988=true := by decide +kernel
theorem rawFrame01Block0988_checked : blockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) rawFrame01Block0988=true := adjacent_block_sound 1 (by decide) rawFrame01Block0988 rawFrame01Block0988_adjacent_checked
theorem rawFrame01Block0988_size_checked : (rawFrame01Block0988.size==256)=true := by decide +kernel
theorem rawFrame01Block0988_boundary_checked : decide (rawFrame01Block0987[rawFrame01Block0987.size-1]!.singletonWord < rawFrame01Block0988[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame01Block0988_checked

theorem rawFrame01Block0989_adjacent_checked : adjacentBlockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) (familyProgram 1) rawFrame01Block0989=true := by decide +kernel
theorem rawFrame01Block0989_checked : blockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) rawFrame01Block0989=true := adjacent_block_sound 1 (by decide) rawFrame01Block0989 rawFrame01Block0989_adjacent_checked
theorem rawFrame01Block0989_size_checked : (rawFrame01Block0989.size==256)=true := by decide +kernel
theorem rawFrame01Block0989_boundary_checked : decide (rawFrame01Block0988[rawFrame01Block0988.size-1]!.singletonWord < rawFrame01Block0989[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame01Block0989_checked

theorem rawFrame01Block0990_adjacent_checked : adjacentBlockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) (familyProgram 1) rawFrame01Block0990=true := by decide +kernel
theorem rawFrame01Block0990_checked : blockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) rawFrame01Block0990=true := adjacent_block_sound 1 (by decide) rawFrame01Block0990 rawFrame01Block0990_adjacent_checked
theorem rawFrame01Block0990_size_checked : (rawFrame01Block0990.size==256)=true := by decide +kernel
theorem rawFrame01Block0990_boundary_checked : decide (rawFrame01Block0989[rawFrame01Block0989.size-1]!.singletonWord < rawFrame01Block0990[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame01Block0990_checked

theorem rawFrame01Block0991_adjacent_checked : adjacentBlockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) (familyProgram 1) rawFrame01Block0991=true := by decide +kernel
theorem rawFrame01Block0991_checked : blockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) rawFrame01Block0991=true := adjacent_block_sound 1 (by decide) rawFrame01Block0991 rawFrame01Block0991_adjacent_checked
theorem rawFrame01Block0991_size_checked : (rawFrame01Block0991.size==256)=true := by decide +kernel
theorem rawFrame01Block0991_boundary_checked : decide (rawFrame01Block0990[rawFrame01Block0990.size-1]!.singletonWord < rawFrame01Block0991[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame01Block0991_checked

end TanukiP62.RawSyndromeCover.CertificateData
