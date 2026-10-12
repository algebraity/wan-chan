import P_6_2.output_graph_raw_syndrome_cover_verification.Frame00Part187
import P_6_2.output_graph_raw_syndrome_cover_verification.Frames
import P_6_2.output_graph_raw_syndrome_cover_verification.NormalizedTargets
import P_6_2.output_graph_raw_syndrome_cover_verification.Checks
import P_6_2.output_graph_raw_syndrome_cover_verification.AdjacentListEvaluation
import P_6_2.output_graph_raw_syndrome_cover_verification.Frame00Part186
namespace TanukiP62.RawSyndromeCover.CertificateData
open CoordinateSwapEvaluation
set_option maxHeartbeats 0
set_option maxRecDepth 100000

theorem rawFrame00Block5984_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block5984=true := by decide +kernel
theorem rawFrame00Block5984_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block5984=true := adjacent_block_sound 0 (by decide) rawFrame00Block5984 rawFrame00Block5984_adjacent_checked
theorem rawFrame00Block5984_size_checked : (rawFrame00Block5984.size==256)=true := by decide +kernel
theorem rawFrame00Block5984_boundary_checked : decide (rawFrame00Block5983[rawFrame00Block5983.size-1]!.singletonWord < rawFrame00Block5984[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block5984_checked

theorem rawFrame00Block5985_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block5985=true := by decide +kernel
theorem rawFrame00Block5985_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block5985=true := adjacent_block_sound 0 (by decide) rawFrame00Block5985 rawFrame00Block5985_adjacent_checked
theorem rawFrame00Block5985_size_checked : (rawFrame00Block5985.size==256)=true := by decide +kernel
theorem rawFrame00Block5985_boundary_checked : decide (rawFrame00Block5984[rawFrame00Block5984.size-1]!.singletonWord < rawFrame00Block5985[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block5985_checked

theorem rawFrame00Block5986_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block5986=true := by decide +kernel
theorem rawFrame00Block5986_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block5986=true := adjacent_block_sound 0 (by decide) rawFrame00Block5986 rawFrame00Block5986_adjacent_checked
theorem rawFrame00Block5986_size_checked : (rawFrame00Block5986.size==256)=true := by decide +kernel
theorem rawFrame00Block5986_boundary_checked : decide (rawFrame00Block5985[rawFrame00Block5985.size-1]!.singletonWord < rawFrame00Block5986[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block5986_checked

theorem rawFrame00Block5987_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block5987=true := by decide +kernel
theorem rawFrame00Block5987_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block5987=true := adjacent_block_sound 0 (by decide) rawFrame00Block5987 rawFrame00Block5987_adjacent_checked
theorem rawFrame00Block5987_size_checked : (rawFrame00Block5987.size==256)=true := by decide +kernel
theorem rawFrame00Block5987_boundary_checked : decide (rawFrame00Block5986[rawFrame00Block5986.size-1]!.singletonWord < rawFrame00Block5987[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block5987_checked

theorem rawFrame00Block5988_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block5988=true := by decide +kernel
theorem rawFrame00Block5988_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block5988=true := adjacent_block_sound 0 (by decide) rawFrame00Block5988 rawFrame00Block5988_adjacent_checked
theorem rawFrame00Block5988_size_checked : (rawFrame00Block5988.size==256)=true := by decide +kernel
theorem rawFrame00Block5988_boundary_checked : decide (rawFrame00Block5987[rawFrame00Block5987.size-1]!.singletonWord < rawFrame00Block5988[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block5988_checked

theorem rawFrame00Block5989_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block5989=true := by decide +kernel
theorem rawFrame00Block5989_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block5989=true := adjacent_block_sound 0 (by decide) rawFrame00Block5989 rawFrame00Block5989_adjacent_checked
theorem rawFrame00Block5989_size_checked : (rawFrame00Block5989.size==256)=true := by decide +kernel
theorem rawFrame00Block5989_boundary_checked : decide (rawFrame00Block5988[rawFrame00Block5988.size-1]!.singletonWord < rawFrame00Block5989[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block5989_checked

theorem rawFrame00Block5990_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block5990=true := by decide +kernel
theorem rawFrame00Block5990_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block5990=true := adjacent_block_sound 0 (by decide) rawFrame00Block5990 rawFrame00Block5990_adjacent_checked
theorem rawFrame00Block5990_size_checked : (rawFrame00Block5990.size==256)=true := by decide +kernel
theorem rawFrame00Block5990_boundary_checked : decide (rawFrame00Block5989[rawFrame00Block5989.size-1]!.singletonWord < rawFrame00Block5990[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block5990_checked

theorem rawFrame00Block5991_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block5991=true := by decide +kernel
theorem rawFrame00Block5991_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block5991=true := adjacent_block_sound 0 (by decide) rawFrame00Block5991 rawFrame00Block5991_adjacent_checked
theorem rawFrame00Block5991_size_checked : (rawFrame00Block5991.size==256)=true := by decide +kernel
theorem rawFrame00Block5991_boundary_checked : decide (rawFrame00Block5990[rawFrame00Block5990.size-1]!.singletonWord < rawFrame00Block5991[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block5991_checked

theorem rawFrame00Block5992_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block5992=true := by decide +kernel
theorem rawFrame00Block5992_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block5992=true := adjacent_block_sound 0 (by decide) rawFrame00Block5992 rawFrame00Block5992_adjacent_checked
theorem rawFrame00Block5992_size_checked : (rawFrame00Block5992.size==256)=true := by decide +kernel
theorem rawFrame00Block5992_boundary_checked : decide (rawFrame00Block5991[rawFrame00Block5991.size-1]!.singletonWord < rawFrame00Block5992[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block5992_checked

theorem rawFrame00Block5993_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block5993=true := by decide +kernel
theorem rawFrame00Block5993_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block5993=true := adjacent_block_sound 0 (by decide) rawFrame00Block5993 rawFrame00Block5993_adjacent_checked
theorem rawFrame00Block5993_size_checked : (rawFrame00Block5993.size==256)=true := by decide +kernel
theorem rawFrame00Block5993_boundary_checked : decide (rawFrame00Block5992[rawFrame00Block5992.size-1]!.singletonWord < rawFrame00Block5993[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block5993_checked

theorem rawFrame00Block5994_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block5994=true := by decide +kernel
theorem rawFrame00Block5994_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block5994=true := adjacent_block_sound 0 (by decide) rawFrame00Block5994 rawFrame00Block5994_adjacent_checked
theorem rawFrame00Block5994_size_checked : (rawFrame00Block5994.size==256)=true := by decide +kernel
theorem rawFrame00Block5994_boundary_checked : decide (rawFrame00Block5993[rawFrame00Block5993.size-1]!.singletonWord < rawFrame00Block5994[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block5994_checked

theorem rawFrame00Block5995_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block5995=true := by decide +kernel
theorem rawFrame00Block5995_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block5995=true := adjacent_block_sound 0 (by decide) rawFrame00Block5995 rawFrame00Block5995_adjacent_checked
theorem rawFrame00Block5995_size_checked : (rawFrame00Block5995.size==256)=true := by decide +kernel
theorem rawFrame00Block5995_boundary_checked : decide (rawFrame00Block5994[rawFrame00Block5994.size-1]!.singletonWord < rawFrame00Block5995[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block5995_checked

theorem rawFrame00Block5996_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block5996=true := by decide +kernel
theorem rawFrame00Block5996_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block5996=true := adjacent_block_sound 0 (by decide) rawFrame00Block5996 rawFrame00Block5996_adjacent_checked
theorem rawFrame00Block5996_size_checked : (rawFrame00Block5996.size==256)=true := by decide +kernel
theorem rawFrame00Block5996_boundary_checked : decide (rawFrame00Block5995[rawFrame00Block5995.size-1]!.singletonWord < rawFrame00Block5996[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block5996_checked

theorem rawFrame00Block5997_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block5997=true := by decide +kernel
theorem rawFrame00Block5997_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block5997=true := adjacent_block_sound 0 (by decide) rawFrame00Block5997 rawFrame00Block5997_adjacent_checked
theorem rawFrame00Block5997_size_checked : (rawFrame00Block5997.size==256)=true := by decide +kernel
theorem rawFrame00Block5997_boundary_checked : decide (rawFrame00Block5996[rawFrame00Block5996.size-1]!.singletonWord < rawFrame00Block5997[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block5997_checked

theorem rawFrame00Block5998_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block5998=true := by decide +kernel
theorem rawFrame00Block5998_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block5998=true := adjacent_block_sound 0 (by decide) rawFrame00Block5998 rawFrame00Block5998_adjacent_checked
theorem rawFrame00Block5998_size_checked : (rawFrame00Block5998.size==256)=true := by decide +kernel
theorem rawFrame00Block5998_boundary_checked : decide (rawFrame00Block5997[rawFrame00Block5997.size-1]!.singletonWord < rawFrame00Block5998[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block5998_checked

theorem rawFrame00Block5999_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block5999=true := by decide +kernel
theorem rawFrame00Block5999_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block5999=true := adjacent_block_sound 0 (by decide) rawFrame00Block5999 rawFrame00Block5999_adjacent_checked
theorem rawFrame00Block5999_size_checked : (rawFrame00Block5999.size==256)=true := by decide +kernel
theorem rawFrame00Block5999_boundary_checked : decide (rawFrame00Block5998[rawFrame00Block5998.size-1]!.singletonWord < rawFrame00Block5999[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block5999_checked

theorem rawFrame00Block6000_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block6000=true := by decide +kernel
theorem rawFrame00Block6000_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block6000=true := adjacent_block_sound 0 (by decide) rawFrame00Block6000 rawFrame00Block6000_adjacent_checked
theorem rawFrame00Block6000_size_checked : (rawFrame00Block6000.size==256)=true := by decide +kernel
theorem rawFrame00Block6000_boundary_checked : decide (rawFrame00Block5999[rawFrame00Block5999.size-1]!.singletonWord < rawFrame00Block6000[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block6000_checked

theorem rawFrame00Block6001_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block6001=true := by decide +kernel
theorem rawFrame00Block6001_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block6001=true := adjacent_block_sound 0 (by decide) rawFrame00Block6001 rawFrame00Block6001_adjacent_checked
theorem rawFrame00Block6001_size_checked : (rawFrame00Block6001.size==256)=true := by decide +kernel
theorem rawFrame00Block6001_boundary_checked : decide (rawFrame00Block6000[rawFrame00Block6000.size-1]!.singletonWord < rawFrame00Block6001[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block6001_checked

theorem rawFrame00Block6002_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block6002=true := by decide +kernel
theorem rawFrame00Block6002_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block6002=true := adjacent_block_sound 0 (by decide) rawFrame00Block6002 rawFrame00Block6002_adjacent_checked
theorem rawFrame00Block6002_size_checked : (rawFrame00Block6002.size==256)=true := by decide +kernel
theorem rawFrame00Block6002_boundary_checked : decide (rawFrame00Block6001[rawFrame00Block6001.size-1]!.singletonWord < rawFrame00Block6002[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block6002_checked

theorem rawFrame00Block6003_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block6003=true := by decide +kernel
theorem rawFrame00Block6003_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block6003=true := adjacent_block_sound 0 (by decide) rawFrame00Block6003 rawFrame00Block6003_adjacent_checked
theorem rawFrame00Block6003_size_checked : (rawFrame00Block6003.size==256)=true := by decide +kernel
theorem rawFrame00Block6003_boundary_checked : decide (rawFrame00Block6002[rawFrame00Block6002.size-1]!.singletonWord < rawFrame00Block6003[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block6003_checked

theorem rawFrame00Block6004_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block6004=true := by decide +kernel
theorem rawFrame00Block6004_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block6004=true := adjacent_block_sound 0 (by decide) rawFrame00Block6004 rawFrame00Block6004_adjacent_checked
theorem rawFrame00Block6004_size_checked : (rawFrame00Block6004.size==256)=true := by decide +kernel
theorem rawFrame00Block6004_boundary_checked : decide (rawFrame00Block6003[rawFrame00Block6003.size-1]!.singletonWord < rawFrame00Block6004[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block6004_checked

theorem rawFrame00Block6005_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block6005=true := by decide +kernel
theorem rawFrame00Block6005_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block6005=true := adjacent_block_sound 0 (by decide) rawFrame00Block6005 rawFrame00Block6005_adjacent_checked
theorem rawFrame00Block6005_size_checked : (rawFrame00Block6005.size==256)=true := by decide +kernel
theorem rawFrame00Block6005_boundary_checked : decide (rawFrame00Block6004[rawFrame00Block6004.size-1]!.singletonWord < rawFrame00Block6005[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block6005_checked

theorem rawFrame00Block6006_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block6006=true := by decide +kernel
theorem rawFrame00Block6006_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block6006=true := adjacent_block_sound 0 (by decide) rawFrame00Block6006 rawFrame00Block6006_adjacent_checked
theorem rawFrame00Block6006_size_checked : (rawFrame00Block6006.size==256)=true := by decide +kernel
theorem rawFrame00Block6006_boundary_checked : decide (rawFrame00Block6005[rawFrame00Block6005.size-1]!.singletonWord < rawFrame00Block6006[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block6006_checked

theorem rawFrame00Block6007_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block6007=true := by decide +kernel
theorem rawFrame00Block6007_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block6007=true := adjacent_block_sound 0 (by decide) rawFrame00Block6007 rawFrame00Block6007_adjacent_checked
theorem rawFrame00Block6007_size_checked : (rawFrame00Block6007.size==256)=true := by decide +kernel
theorem rawFrame00Block6007_boundary_checked : decide (rawFrame00Block6006[rawFrame00Block6006.size-1]!.singletonWord < rawFrame00Block6007[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block6007_checked

theorem rawFrame00Block6008_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block6008=true := by decide +kernel
theorem rawFrame00Block6008_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block6008=true := adjacent_block_sound 0 (by decide) rawFrame00Block6008 rawFrame00Block6008_adjacent_checked
theorem rawFrame00Block6008_size_checked : (rawFrame00Block6008.size==256)=true := by decide +kernel
theorem rawFrame00Block6008_boundary_checked : decide (rawFrame00Block6007[rawFrame00Block6007.size-1]!.singletonWord < rawFrame00Block6008[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block6008_checked

theorem rawFrame00Block6009_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block6009=true := by decide +kernel
theorem rawFrame00Block6009_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block6009=true := adjacent_block_sound 0 (by decide) rawFrame00Block6009 rawFrame00Block6009_adjacent_checked
theorem rawFrame00Block6009_size_checked : (rawFrame00Block6009.size==256)=true := by decide +kernel
theorem rawFrame00Block6009_boundary_checked : decide (rawFrame00Block6008[rawFrame00Block6008.size-1]!.singletonWord < rawFrame00Block6009[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block6009_checked

theorem rawFrame00Block6010_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block6010=true := by decide +kernel
theorem rawFrame00Block6010_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block6010=true := adjacent_block_sound 0 (by decide) rawFrame00Block6010 rawFrame00Block6010_adjacent_checked
theorem rawFrame00Block6010_size_checked : (rawFrame00Block6010.size==256)=true := by decide +kernel
theorem rawFrame00Block6010_boundary_checked : decide (rawFrame00Block6009[rawFrame00Block6009.size-1]!.singletonWord < rawFrame00Block6010[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block6010_checked

theorem rawFrame00Block6011_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block6011=true := by decide +kernel
theorem rawFrame00Block6011_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block6011=true := adjacent_block_sound 0 (by decide) rawFrame00Block6011 rawFrame00Block6011_adjacent_checked
theorem rawFrame00Block6011_size_checked : (rawFrame00Block6011.size==256)=true := by decide +kernel
theorem rawFrame00Block6011_boundary_checked : decide (rawFrame00Block6010[rawFrame00Block6010.size-1]!.singletonWord < rawFrame00Block6011[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block6011_checked

theorem rawFrame00Block6012_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block6012=true := by decide +kernel
theorem rawFrame00Block6012_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block6012=true := adjacent_block_sound 0 (by decide) rawFrame00Block6012 rawFrame00Block6012_adjacent_checked
theorem rawFrame00Block6012_size_checked : (rawFrame00Block6012.size==256)=true := by decide +kernel
theorem rawFrame00Block6012_boundary_checked : decide (rawFrame00Block6011[rawFrame00Block6011.size-1]!.singletonWord < rawFrame00Block6012[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block6012_checked

theorem rawFrame00Block6013_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block6013=true := by decide +kernel
theorem rawFrame00Block6013_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block6013=true := adjacent_block_sound 0 (by decide) rawFrame00Block6013 rawFrame00Block6013_adjacent_checked
theorem rawFrame00Block6013_size_checked : (rawFrame00Block6013.size==256)=true := by decide +kernel
theorem rawFrame00Block6013_boundary_checked : decide (rawFrame00Block6012[rawFrame00Block6012.size-1]!.singletonWord < rawFrame00Block6013[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block6013_checked

theorem rawFrame00Block6014_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block6014=true := by decide +kernel
theorem rawFrame00Block6014_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block6014=true := adjacent_block_sound 0 (by decide) rawFrame00Block6014 rawFrame00Block6014_adjacent_checked
theorem rawFrame00Block6014_size_checked : (rawFrame00Block6014.size==256)=true := by decide +kernel
theorem rawFrame00Block6014_boundary_checked : decide (rawFrame00Block6013[rawFrame00Block6013.size-1]!.singletonWord < rawFrame00Block6014[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block6014_checked

theorem rawFrame00Block6015_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block6015=true := by decide +kernel
theorem rawFrame00Block6015_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block6015=true := adjacent_block_sound 0 (by decide) rawFrame00Block6015 rawFrame00Block6015_adjacent_checked
theorem rawFrame00Block6015_size_checked : (rawFrame00Block6015.size==256)=true := by decide +kernel
theorem rawFrame00Block6015_boundary_checked : decide (rawFrame00Block6014[rawFrame00Block6014.size-1]!.singletonWord < rawFrame00Block6015[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block6015_checked

end TanukiP62.RawSyndromeCover.CertificateData
