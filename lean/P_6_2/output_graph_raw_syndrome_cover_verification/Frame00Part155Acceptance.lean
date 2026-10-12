import P_6_2.output_graph_raw_syndrome_cover_verification.Frame00Part155
import P_6_2.output_graph_raw_syndrome_cover_verification.Frames
import P_6_2.output_graph_raw_syndrome_cover_verification.NormalizedTargets
import P_6_2.output_graph_raw_syndrome_cover_verification.Checks
import P_6_2.output_graph_raw_syndrome_cover_verification.AdjacentListEvaluation
import P_6_2.output_graph_raw_syndrome_cover_verification.Frame00Part154
namespace TanukiP62.RawSyndromeCover.CertificateData
open CoordinateSwapEvaluation
set_option maxHeartbeats 0
set_option maxRecDepth 100000

theorem rawFrame00Block4960_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block4960=true := by decide +kernel
theorem rawFrame00Block4960_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block4960=true := adjacent_block_sound 0 (by decide) rawFrame00Block4960 rawFrame00Block4960_adjacent_checked
theorem rawFrame00Block4960_size_checked : (rawFrame00Block4960.size==256)=true := by decide +kernel
theorem rawFrame00Block4960_boundary_checked : decide (rawFrame00Block4959[rawFrame00Block4959.size-1]!.singletonWord < rawFrame00Block4960[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block4960_checked

theorem rawFrame00Block4961_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block4961=true := by decide +kernel
theorem rawFrame00Block4961_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block4961=true := adjacent_block_sound 0 (by decide) rawFrame00Block4961 rawFrame00Block4961_adjacent_checked
theorem rawFrame00Block4961_size_checked : (rawFrame00Block4961.size==256)=true := by decide +kernel
theorem rawFrame00Block4961_boundary_checked : decide (rawFrame00Block4960[rawFrame00Block4960.size-1]!.singletonWord < rawFrame00Block4961[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block4961_checked

theorem rawFrame00Block4962_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block4962=true := by decide +kernel
theorem rawFrame00Block4962_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block4962=true := adjacent_block_sound 0 (by decide) rawFrame00Block4962 rawFrame00Block4962_adjacent_checked
theorem rawFrame00Block4962_size_checked : (rawFrame00Block4962.size==256)=true := by decide +kernel
theorem rawFrame00Block4962_boundary_checked : decide (rawFrame00Block4961[rawFrame00Block4961.size-1]!.singletonWord < rawFrame00Block4962[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block4962_checked

theorem rawFrame00Block4963_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block4963=true := by decide +kernel
theorem rawFrame00Block4963_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block4963=true := adjacent_block_sound 0 (by decide) rawFrame00Block4963 rawFrame00Block4963_adjacent_checked
theorem rawFrame00Block4963_size_checked : (rawFrame00Block4963.size==256)=true := by decide +kernel
theorem rawFrame00Block4963_boundary_checked : decide (rawFrame00Block4962[rawFrame00Block4962.size-1]!.singletonWord < rawFrame00Block4963[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block4963_checked

theorem rawFrame00Block4964_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block4964=true := by decide +kernel
theorem rawFrame00Block4964_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block4964=true := adjacent_block_sound 0 (by decide) rawFrame00Block4964 rawFrame00Block4964_adjacent_checked
theorem rawFrame00Block4964_size_checked : (rawFrame00Block4964.size==256)=true := by decide +kernel
theorem rawFrame00Block4964_boundary_checked : decide (rawFrame00Block4963[rawFrame00Block4963.size-1]!.singletonWord < rawFrame00Block4964[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block4964_checked

theorem rawFrame00Block4965_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block4965=true := by decide +kernel
theorem rawFrame00Block4965_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block4965=true := adjacent_block_sound 0 (by decide) rawFrame00Block4965 rawFrame00Block4965_adjacent_checked
theorem rawFrame00Block4965_size_checked : (rawFrame00Block4965.size==256)=true := by decide +kernel
theorem rawFrame00Block4965_boundary_checked : decide (rawFrame00Block4964[rawFrame00Block4964.size-1]!.singletonWord < rawFrame00Block4965[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block4965_checked

theorem rawFrame00Block4966_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block4966=true := by decide +kernel
theorem rawFrame00Block4966_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block4966=true := adjacent_block_sound 0 (by decide) rawFrame00Block4966 rawFrame00Block4966_adjacent_checked
theorem rawFrame00Block4966_size_checked : (rawFrame00Block4966.size==256)=true := by decide +kernel
theorem rawFrame00Block4966_boundary_checked : decide (rawFrame00Block4965[rawFrame00Block4965.size-1]!.singletonWord < rawFrame00Block4966[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block4966_checked

theorem rawFrame00Block4967_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block4967=true := by decide +kernel
theorem rawFrame00Block4967_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block4967=true := adjacent_block_sound 0 (by decide) rawFrame00Block4967 rawFrame00Block4967_adjacent_checked
theorem rawFrame00Block4967_size_checked : (rawFrame00Block4967.size==256)=true := by decide +kernel
theorem rawFrame00Block4967_boundary_checked : decide (rawFrame00Block4966[rawFrame00Block4966.size-1]!.singletonWord < rawFrame00Block4967[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block4967_checked

theorem rawFrame00Block4968_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block4968=true := by decide +kernel
theorem rawFrame00Block4968_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block4968=true := adjacent_block_sound 0 (by decide) rawFrame00Block4968 rawFrame00Block4968_adjacent_checked
theorem rawFrame00Block4968_size_checked : (rawFrame00Block4968.size==256)=true := by decide +kernel
theorem rawFrame00Block4968_boundary_checked : decide (rawFrame00Block4967[rawFrame00Block4967.size-1]!.singletonWord < rawFrame00Block4968[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block4968_checked

theorem rawFrame00Block4969_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block4969=true := by decide +kernel
theorem rawFrame00Block4969_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block4969=true := adjacent_block_sound 0 (by decide) rawFrame00Block4969 rawFrame00Block4969_adjacent_checked
theorem rawFrame00Block4969_size_checked : (rawFrame00Block4969.size==256)=true := by decide +kernel
theorem rawFrame00Block4969_boundary_checked : decide (rawFrame00Block4968[rawFrame00Block4968.size-1]!.singletonWord < rawFrame00Block4969[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block4969_checked

theorem rawFrame00Block4970_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block4970=true := by decide +kernel
theorem rawFrame00Block4970_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block4970=true := adjacent_block_sound 0 (by decide) rawFrame00Block4970 rawFrame00Block4970_adjacent_checked
theorem rawFrame00Block4970_size_checked : (rawFrame00Block4970.size==256)=true := by decide +kernel
theorem rawFrame00Block4970_boundary_checked : decide (rawFrame00Block4969[rawFrame00Block4969.size-1]!.singletonWord < rawFrame00Block4970[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block4970_checked

theorem rawFrame00Block4971_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block4971=true := by decide +kernel
theorem rawFrame00Block4971_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block4971=true := adjacent_block_sound 0 (by decide) rawFrame00Block4971 rawFrame00Block4971_adjacent_checked
theorem rawFrame00Block4971_size_checked : (rawFrame00Block4971.size==256)=true := by decide +kernel
theorem rawFrame00Block4971_boundary_checked : decide (rawFrame00Block4970[rawFrame00Block4970.size-1]!.singletonWord < rawFrame00Block4971[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block4971_checked

theorem rawFrame00Block4972_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block4972=true := by decide +kernel
theorem rawFrame00Block4972_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block4972=true := adjacent_block_sound 0 (by decide) rawFrame00Block4972 rawFrame00Block4972_adjacent_checked
theorem rawFrame00Block4972_size_checked : (rawFrame00Block4972.size==256)=true := by decide +kernel
theorem rawFrame00Block4972_boundary_checked : decide (rawFrame00Block4971[rawFrame00Block4971.size-1]!.singletonWord < rawFrame00Block4972[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block4972_checked

theorem rawFrame00Block4973_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block4973=true := by decide +kernel
theorem rawFrame00Block4973_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block4973=true := adjacent_block_sound 0 (by decide) rawFrame00Block4973 rawFrame00Block4973_adjacent_checked
theorem rawFrame00Block4973_size_checked : (rawFrame00Block4973.size==256)=true := by decide +kernel
theorem rawFrame00Block4973_boundary_checked : decide (rawFrame00Block4972[rawFrame00Block4972.size-1]!.singletonWord < rawFrame00Block4973[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block4973_checked

theorem rawFrame00Block4974_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block4974=true := by decide +kernel
theorem rawFrame00Block4974_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block4974=true := adjacent_block_sound 0 (by decide) rawFrame00Block4974 rawFrame00Block4974_adjacent_checked
theorem rawFrame00Block4974_size_checked : (rawFrame00Block4974.size==256)=true := by decide +kernel
theorem rawFrame00Block4974_boundary_checked : decide (rawFrame00Block4973[rawFrame00Block4973.size-1]!.singletonWord < rawFrame00Block4974[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block4974_checked

theorem rawFrame00Block4975_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block4975=true := by decide +kernel
theorem rawFrame00Block4975_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block4975=true := adjacent_block_sound 0 (by decide) rawFrame00Block4975 rawFrame00Block4975_adjacent_checked
theorem rawFrame00Block4975_size_checked : (rawFrame00Block4975.size==256)=true := by decide +kernel
theorem rawFrame00Block4975_boundary_checked : decide (rawFrame00Block4974[rawFrame00Block4974.size-1]!.singletonWord < rawFrame00Block4975[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block4975_checked

theorem rawFrame00Block4976_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block4976=true := by decide +kernel
theorem rawFrame00Block4976_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block4976=true := adjacent_block_sound 0 (by decide) rawFrame00Block4976 rawFrame00Block4976_adjacent_checked
theorem rawFrame00Block4976_size_checked : (rawFrame00Block4976.size==256)=true := by decide +kernel
theorem rawFrame00Block4976_boundary_checked : decide (rawFrame00Block4975[rawFrame00Block4975.size-1]!.singletonWord < rawFrame00Block4976[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block4976_checked

theorem rawFrame00Block4977_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block4977=true := by decide +kernel
theorem rawFrame00Block4977_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block4977=true := adjacent_block_sound 0 (by decide) rawFrame00Block4977 rawFrame00Block4977_adjacent_checked
theorem rawFrame00Block4977_size_checked : (rawFrame00Block4977.size==256)=true := by decide +kernel
theorem rawFrame00Block4977_boundary_checked : decide (rawFrame00Block4976[rawFrame00Block4976.size-1]!.singletonWord < rawFrame00Block4977[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block4977_checked

theorem rawFrame00Block4978_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block4978=true := by decide +kernel
theorem rawFrame00Block4978_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block4978=true := adjacent_block_sound 0 (by decide) rawFrame00Block4978 rawFrame00Block4978_adjacent_checked
theorem rawFrame00Block4978_size_checked : (rawFrame00Block4978.size==256)=true := by decide +kernel
theorem rawFrame00Block4978_boundary_checked : decide (rawFrame00Block4977[rawFrame00Block4977.size-1]!.singletonWord < rawFrame00Block4978[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block4978_checked

theorem rawFrame00Block4979_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block4979=true := by decide +kernel
theorem rawFrame00Block4979_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block4979=true := adjacent_block_sound 0 (by decide) rawFrame00Block4979 rawFrame00Block4979_adjacent_checked
theorem rawFrame00Block4979_size_checked : (rawFrame00Block4979.size==256)=true := by decide +kernel
theorem rawFrame00Block4979_boundary_checked : decide (rawFrame00Block4978[rawFrame00Block4978.size-1]!.singletonWord < rawFrame00Block4979[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block4979_checked

theorem rawFrame00Block4980_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block4980=true := by decide +kernel
theorem rawFrame00Block4980_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block4980=true := adjacent_block_sound 0 (by decide) rawFrame00Block4980 rawFrame00Block4980_adjacent_checked
theorem rawFrame00Block4980_size_checked : (rawFrame00Block4980.size==256)=true := by decide +kernel
theorem rawFrame00Block4980_boundary_checked : decide (rawFrame00Block4979[rawFrame00Block4979.size-1]!.singletonWord < rawFrame00Block4980[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block4980_checked

theorem rawFrame00Block4981_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block4981=true := by decide +kernel
theorem rawFrame00Block4981_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block4981=true := adjacent_block_sound 0 (by decide) rawFrame00Block4981 rawFrame00Block4981_adjacent_checked
theorem rawFrame00Block4981_size_checked : (rawFrame00Block4981.size==256)=true := by decide +kernel
theorem rawFrame00Block4981_boundary_checked : decide (rawFrame00Block4980[rawFrame00Block4980.size-1]!.singletonWord < rawFrame00Block4981[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block4981_checked

theorem rawFrame00Block4982_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block4982=true := by decide +kernel
theorem rawFrame00Block4982_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block4982=true := adjacent_block_sound 0 (by decide) rawFrame00Block4982 rawFrame00Block4982_adjacent_checked
theorem rawFrame00Block4982_size_checked : (rawFrame00Block4982.size==256)=true := by decide +kernel
theorem rawFrame00Block4982_boundary_checked : decide (rawFrame00Block4981[rawFrame00Block4981.size-1]!.singletonWord < rawFrame00Block4982[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block4982_checked

theorem rawFrame00Block4983_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block4983=true := by decide +kernel
theorem rawFrame00Block4983_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block4983=true := adjacent_block_sound 0 (by decide) rawFrame00Block4983 rawFrame00Block4983_adjacent_checked
theorem rawFrame00Block4983_size_checked : (rawFrame00Block4983.size==256)=true := by decide +kernel
theorem rawFrame00Block4983_boundary_checked : decide (rawFrame00Block4982[rawFrame00Block4982.size-1]!.singletonWord < rawFrame00Block4983[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block4983_checked

theorem rawFrame00Block4984_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block4984=true := by decide +kernel
theorem rawFrame00Block4984_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block4984=true := adjacent_block_sound 0 (by decide) rawFrame00Block4984 rawFrame00Block4984_adjacent_checked
theorem rawFrame00Block4984_size_checked : (rawFrame00Block4984.size==256)=true := by decide +kernel
theorem rawFrame00Block4984_boundary_checked : decide (rawFrame00Block4983[rawFrame00Block4983.size-1]!.singletonWord < rawFrame00Block4984[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block4984_checked

theorem rawFrame00Block4985_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block4985=true := by decide +kernel
theorem rawFrame00Block4985_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block4985=true := adjacent_block_sound 0 (by decide) rawFrame00Block4985 rawFrame00Block4985_adjacent_checked
theorem rawFrame00Block4985_size_checked : (rawFrame00Block4985.size==256)=true := by decide +kernel
theorem rawFrame00Block4985_boundary_checked : decide (rawFrame00Block4984[rawFrame00Block4984.size-1]!.singletonWord < rawFrame00Block4985[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block4985_checked

theorem rawFrame00Block4986_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block4986=true := by decide +kernel
theorem rawFrame00Block4986_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block4986=true := adjacent_block_sound 0 (by decide) rawFrame00Block4986 rawFrame00Block4986_adjacent_checked
theorem rawFrame00Block4986_size_checked : (rawFrame00Block4986.size==256)=true := by decide +kernel
theorem rawFrame00Block4986_boundary_checked : decide (rawFrame00Block4985[rawFrame00Block4985.size-1]!.singletonWord < rawFrame00Block4986[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block4986_checked

theorem rawFrame00Block4987_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block4987=true := by decide +kernel
theorem rawFrame00Block4987_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block4987=true := adjacent_block_sound 0 (by decide) rawFrame00Block4987 rawFrame00Block4987_adjacent_checked
theorem rawFrame00Block4987_size_checked : (rawFrame00Block4987.size==256)=true := by decide +kernel
theorem rawFrame00Block4987_boundary_checked : decide (rawFrame00Block4986[rawFrame00Block4986.size-1]!.singletonWord < rawFrame00Block4987[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block4987_checked

theorem rawFrame00Block4988_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block4988=true := by decide +kernel
theorem rawFrame00Block4988_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block4988=true := adjacent_block_sound 0 (by decide) rawFrame00Block4988 rawFrame00Block4988_adjacent_checked
theorem rawFrame00Block4988_size_checked : (rawFrame00Block4988.size==256)=true := by decide +kernel
theorem rawFrame00Block4988_boundary_checked : decide (rawFrame00Block4987[rawFrame00Block4987.size-1]!.singletonWord < rawFrame00Block4988[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block4988_checked

theorem rawFrame00Block4989_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block4989=true := by decide +kernel
theorem rawFrame00Block4989_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block4989=true := adjacent_block_sound 0 (by decide) rawFrame00Block4989 rawFrame00Block4989_adjacent_checked
theorem rawFrame00Block4989_size_checked : (rawFrame00Block4989.size==256)=true := by decide +kernel
theorem rawFrame00Block4989_boundary_checked : decide (rawFrame00Block4988[rawFrame00Block4988.size-1]!.singletonWord < rawFrame00Block4989[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block4989_checked

theorem rawFrame00Block4990_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block4990=true := by decide +kernel
theorem rawFrame00Block4990_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block4990=true := adjacent_block_sound 0 (by decide) rawFrame00Block4990 rawFrame00Block4990_adjacent_checked
theorem rawFrame00Block4990_size_checked : (rawFrame00Block4990.size==256)=true := by decide +kernel
theorem rawFrame00Block4990_boundary_checked : decide (rawFrame00Block4989[rawFrame00Block4989.size-1]!.singletonWord < rawFrame00Block4990[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block4990_checked

theorem rawFrame00Block4991_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block4991=true := by decide +kernel
theorem rawFrame00Block4991_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block4991=true := adjacent_block_sound 0 (by decide) rawFrame00Block4991 rawFrame00Block4991_adjacent_checked
theorem rawFrame00Block4991_size_checked : (rawFrame00Block4991.size==256)=true := by decide +kernel
theorem rawFrame00Block4991_boundary_checked : decide (rawFrame00Block4990[rawFrame00Block4990.size-1]!.singletonWord < rawFrame00Block4991[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block4991_checked

end TanukiP62.RawSyndromeCover.CertificateData
