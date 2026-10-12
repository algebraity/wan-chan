import P_6_2.output_graph_raw_syndrome_cover_verification.Frame01Part031
import P_6_2.output_graph_raw_syndrome_cover_verification.Frames
import P_6_2.output_graph_raw_syndrome_cover_verification.NormalizedTargets
import P_6_2.output_graph_raw_syndrome_cover_verification.Checks
import P_6_2.output_graph_raw_syndrome_cover_verification.AdjacentListEvaluation
import P_6_2.output_graph_raw_syndrome_cover_verification.Frame01Part030
namespace TanukiP62.RawSyndromeCover.CertificateData
open CoordinateSwapEvaluation
set_option maxHeartbeats 0
set_option maxRecDepth 100000

theorem rawFrame01Block0992_adjacent_checked : adjacentBlockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) (familyProgram 1) rawFrame01Block0992=true := by decide +kernel
theorem rawFrame01Block0992_checked : blockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) rawFrame01Block0992=true := adjacent_block_sound 1 (by decide) rawFrame01Block0992 rawFrame01Block0992_adjacent_checked
theorem rawFrame01Block0992_size_checked : (rawFrame01Block0992.size==256)=true := by decide +kernel
theorem rawFrame01Block0992_boundary_checked : decide (rawFrame01Block0991[rawFrame01Block0991.size-1]!.singletonWord < rawFrame01Block0992[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame01Block0992_checked

theorem rawFrame01Block0993_adjacent_checked : adjacentBlockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) (familyProgram 1) rawFrame01Block0993=true := by decide +kernel
theorem rawFrame01Block0993_checked : blockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) rawFrame01Block0993=true := adjacent_block_sound 1 (by decide) rawFrame01Block0993 rawFrame01Block0993_adjacent_checked
theorem rawFrame01Block0993_size_checked : (rawFrame01Block0993.size==256)=true := by decide +kernel
theorem rawFrame01Block0993_boundary_checked : decide (rawFrame01Block0992[rawFrame01Block0992.size-1]!.singletonWord < rawFrame01Block0993[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame01Block0993_checked

theorem rawFrame01Block0994_adjacent_checked : adjacentBlockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) (familyProgram 1) rawFrame01Block0994=true := by decide +kernel
theorem rawFrame01Block0994_checked : blockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) rawFrame01Block0994=true := adjacent_block_sound 1 (by decide) rawFrame01Block0994 rawFrame01Block0994_adjacent_checked
theorem rawFrame01Block0994_size_checked : (rawFrame01Block0994.size==256)=true := by decide +kernel
theorem rawFrame01Block0994_boundary_checked : decide (rawFrame01Block0993[rawFrame01Block0993.size-1]!.singletonWord < rawFrame01Block0994[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame01Block0994_checked

theorem rawFrame01Block0995_adjacent_checked : adjacentBlockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) (familyProgram 1) rawFrame01Block0995=true := by decide +kernel
theorem rawFrame01Block0995_checked : blockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) rawFrame01Block0995=true := adjacent_block_sound 1 (by decide) rawFrame01Block0995 rawFrame01Block0995_adjacent_checked
theorem rawFrame01Block0995_size_checked : (rawFrame01Block0995.size==256)=true := by decide +kernel
theorem rawFrame01Block0995_boundary_checked : decide (rawFrame01Block0994[rawFrame01Block0994.size-1]!.singletonWord < rawFrame01Block0995[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame01Block0995_checked

theorem rawFrame01Block0996_adjacent_checked : adjacentBlockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) (familyProgram 1) rawFrame01Block0996=true := by decide +kernel
theorem rawFrame01Block0996_checked : blockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) rawFrame01Block0996=true := adjacent_block_sound 1 (by decide) rawFrame01Block0996 rawFrame01Block0996_adjacent_checked
theorem rawFrame01Block0996_size_checked : (rawFrame01Block0996.size==256)=true := by decide +kernel
theorem rawFrame01Block0996_boundary_checked : decide (rawFrame01Block0995[rawFrame01Block0995.size-1]!.singletonWord < rawFrame01Block0996[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame01Block0996_checked

theorem rawFrame01Block0997_adjacent_checked : adjacentBlockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) (familyProgram 1) rawFrame01Block0997=true := by decide +kernel
theorem rawFrame01Block0997_checked : blockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) rawFrame01Block0997=true := adjacent_block_sound 1 (by decide) rawFrame01Block0997 rawFrame01Block0997_adjacent_checked
theorem rawFrame01Block0997_size_checked : (rawFrame01Block0997.size==256)=true := by decide +kernel
theorem rawFrame01Block0997_boundary_checked : decide (rawFrame01Block0996[rawFrame01Block0996.size-1]!.singletonWord < rawFrame01Block0997[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame01Block0997_checked

theorem rawFrame01Block0998_adjacent_checked : adjacentBlockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) (familyProgram 1) rawFrame01Block0998=true := by decide +kernel
theorem rawFrame01Block0998_checked : blockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) rawFrame01Block0998=true := adjacent_block_sound 1 (by decide) rawFrame01Block0998 rawFrame01Block0998_adjacent_checked
theorem rawFrame01Block0998_size_checked : (rawFrame01Block0998.size==256)=true := by decide +kernel
theorem rawFrame01Block0998_boundary_checked : decide (rawFrame01Block0997[rawFrame01Block0997.size-1]!.singletonWord < rawFrame01Block0998[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame01Block0998_checked

theorem rawFrame01Block0999_adjacent_checked : adjacentBlockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) (familyProgram 1) rawFrame01Block0999=true := by decide +kernel
theorem rawFrame01Block0999_checked : blockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) rawFrame01Block0999=true := adjacent_block_sound 1 (by decide) rawFrame01Block0999 rawFrame01Block0999_adjacent_checked
theorem rawFrame01Block0999_size_checked : (rawFrame01Block0999.size==256)=true := by decide +kernel
theorem rawFrame01Block0999_boundary_checked : decide (rawFrame01Block0998[rawFrame01Block0998.size-1]!.singletonWord < rawFrame01Block0999[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame01Block0999_checked

theorem rawFrame01Block1000_adjacent_checked : adjacentBlockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) (familyProgram 1) rawFrame01Block1000=true := by decide +kernel
theorem rawFrame01Block1000_checked : blockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) rawFrame01Block1000=true := adjacent_block_sound 1 (by decide) rawFrame01Block1000 rawFrame01Block1000_adjacent_checked
theorem rawFrame01Block1000_size_checked : (rawFrame01Block1000.size==256)=true := by decide +kernel
theorem rawFrame01Block1000_boundary_checked : decide (rawFrame01Block0999[rawFrame01Block0999.size-1]!.singletonWord < rawFrame01Block1000[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame01Block1000_checked

theorem rawFrame01Block1001_adjacent_checked : adjacentBlockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) (familyProgram 1) rawFrame01Block1001=true := by decide +kernel
theorem rawFrame01Block1001_checked : blockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) rawFrame01Block1001=true := adjacent_block_sound 1 (by decide) rawFrame01Block1001 rawFrame01Block1001_adjacent_checked
theorem rawFrame01Block1001_size_checked : (rawFrame01Block1001.size==256)=true := by decide +kernel
theorem rawFrame01Block1001_boundary_checked : decide (rawFrame01Block1000[rawFrame01Block1000.size-1]!.singletonWord < rawFrame01Block1001[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame01Block1001_checked

theorem rawFrame01Block1002_adjacent_checked : adjacentBlockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) (familyProgram 1) rawFrame01Block1002=true := by decide +kernel
theorem rawFrame01Block1002_checked : blockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) rawFrame01Block1002=true := adjacent_block_sound 1 (by decide) rawFrame01Block1002 rawFrame01Block1002_adjacent_checked
theorem rawFrame01Block1002_size_checked : (rawFrame01Block1002.size==256)=true := by decide +kernel
theorem rawFrame01Block1002_boundary_checked : decide (rawFrame01Block1001[rawFrame01Block1001.size-1]!.singletonWord < rawFrame01Block1002[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame01Block1002_checked

theorem rawFrame01Block1003_adjacent_checked : adjacentBlockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) (familyProgram 1) rawFrame01Block1003=true := by decide +kernel
theorem rawFrame01Block1003_checked : blockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) rawFrame01Block1003=true := adjacent_block_sound 1 (by decide) rawFrame01Block1003 rawFrame01Block1003_adjacent_checked
theorem rawFrame01Block1003_size_checked : (rawFrame01Block1003.size==256)=true := by decide +kernel
theorem rawFrame01Block1003_boundary_checked : decide (rawFrame01Block1002[rawFrame01Block1002.size-1]!.singletonWord < rawFrame01Block1003[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame01Block1003_checked

theorem rawFrame01Block1004_adjacent_checked : adjacentBlockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) (familyProgram 1) rawFrame01Block1004=true := by decide +kernel
theorem rawFrame01Block1004_checked : blockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) rawFrame01Block1004=true := adjacent_block_sound 1 (by decide) rawFrame01Block1004 rawFrame01Block1004_adjacent_checked
theorem rawFrame01Block1004_size_checked : (rawFrame01Block1004.size==256)=true := by decide +kernel
theorem rawFrame01Block1004_boundary_checked : decide (rawFrame01Block1003[rawFrame01Block1003.size-1]!.singletonWord < rawFrame01Block1004[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame01Block1004_checked

theorem rawFrame01Block1005_adjacent_checked : adjacentBlockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) (familyProgram 1) rawFrame01Block1005=true := by decide +kernel
theorem rawFrame01Block1005_checked : blockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) rawFrame01Block1005=true := adjacent_block_sound 1 (by decide) rawFrame01Block1005 rawFrame01Block1005_adjacent_checked
theorem rawFrame01Block1005_size_checked : (rawFrame01Block1005.size==256)=true := by decide +kernel
theorem rawFrame01Block1005_boundary_checked : decide (rawFrame01Block1004[rawFrame01Block1004.size-1]!.singletonWord < rawFrame01Block1005[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame01Block1005_checked

theorem rawFrame01Block1006_adjacent_checked : adjacentBlockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) (familyProgram 1) rawFrame01Block1006=true := by decide +kernel
theorem rawFrame01Block1006_checked : blockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) rawFrame01Block1006=true := adjacent_block_sound 1 (by decide) rawFrame01Block1006 rawFrame01Block1006_adjacent_checked
theorem rawFrame01Block1006_size_checked : (rawFrame01Block1006.size==256)=true := by decide +kernel
theorem rawFrame01Block1006_boundary_checked : decide (rawFrame01Block1005[rawFrame01Block1005.size-1]!.singletonWord < rawFrame01Block1006[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame01Block1006_checked

theorem rawFrame01Block1007_adjacent_checked : adjacentBlockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) (familyProgram 1) rawFrame01Block1007=true := by decide +kernel
theorem rawFrame01Block1007_checked : blockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) rawFrame01Block1007=true := adjacent_block_sound 1 (by decide) rawFrame01Block1007 rawFrame01Block1007_adjacent_checked
theorem rawFrame01Block1007_size_checked : (rawFrame01Block1007.size==256)=true := by decide +kernel
theorem rawFrame01Block1007_boundary_checked : decide (rawFrame01Block1006[rawFrame01Block1006.size-1]!.singletonWord < rawFrame01Block1007[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame01Block1007_checked

theorem rawFrame01Block1008_adjacent_checked : adjacentBlockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) (familyProgram 1) rawFrame01Block1008=true := by decide +kernel
theorem rawFrame01Block1008_checked : blockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) rawFrame01Block1008=true := adjacent_block_sound 1 (by decide) rawFrame01Block1008 rawFrame01Block1008_adjacent_checked
theorem rawFrame01Block1008_size_checked : (rawFrame01Block1008.size==256)=true := by decide +kernel
theorem rawFrame01Block1008_boundary_checked : decide (rawFrame01Block1007[rawFrame01Block1007.size-1]!.singletonWord < rawFrame01Block1008[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame01Block1008_checked

theorem rawFrame01Block1009_adjacent_checked : adjacentBlockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) (familyProgram 1) rawFrame01Block1009=true := by decide +kernel
theorem rawFrame01Block1009_checked : blockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) rawFrame01Block1009=true := adjacent_block_sound 1 (by decide) rawFrame01Block1009 rawFrame01Block1009_adjacent_checked
theorem rawFrame01Block1009_size_checked : (rawFrame01Block1009.size==256)=true := by decide +kernel
theorem rawFrame01Block1009_boundary_checked : decide (rawFrame01Block1008[rawFrame01Block1008.size-1]!.singletonWord < rawFrame01Block1009[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame01Block1009_checked

theorem rawFrame01Block1010_adjacent_checked : adjacentBlockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) (familyProgram 1) rawFrame01Block1010=true := by decide +kernel
theorem rawFrame01Block1010_checked : blockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) rawFrame01Block1010=true := adjacent_block_sound 1 (by decide) rawFrame01Block1010 rawFrame01Block1010_adjacent_checked
theorem rawFrame01Block1010_size_checked : (rawFrame01Block1010.size==256)=true := by decide +kernel
theorem rawFrame01Block1010_boundary_checked : decide (rawFrame01Block1009[rawFrame01Block1009.size-1]!.singletonWord < rawFrame01Block1010[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame01Block1010_checked

theorem rawFrame01Block1011_adjacent_checked : adjacentBlockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) (familyProgram 1) rawFrame01Block1011=true := by decide +kernel
theorem rawFrame01Block1011_checked : blockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) rawFrame01Block1011=true := adjacent_block_sound 1 (by decide) rawFrame01Block1011 rawFrame01Block1011_adjacent_checked
theorem rawFrame01Block1011_size_checked : (rawFrame01Block1011.size==256)=true := by decide +kernel
theorem rawFrame01Block1011_boundary_checked : decide (rawFrame01Block1010[rawFrame01Block1010.size-1]!.singletonWord < rawFrame01Block1011[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame01Block1011_checked

theorem rawFrame01Block1012_adjacent_checked : adjacentBlockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) (familyProgram 1) rawFrame01Block1012=true := by decide +kernel
theorem rawFrame01Block1012_checked : blockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) rawFrame01Block1012=true := adjacent_block_sound 1 (by decide) rawFrame01Block1012 rawFrame01Block1012_adjacent_checked
theorem rawFrame01Block1012_size_checked : (rawFrame01Block1012.size==256)=true := by decide +kernel
theorem rawFrame01Block1012_boundary_checked : decide (rawFrame01Block1011[rawFrame01Block1011.size-1]!.singletonWord < rawFrame01Block1012[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame01Block1012_checked

theorem rawFrame01Block1013_adjacent_checked : adjacentBlockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) (familyProgram 1) rawFrame01Block1013=true := by decide +kernel
theorem rawFrame01Block1013_checked : blockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) rawFrame01Block1013=true := adjacent_block_sound 1 (by decide) rawFrame01Block1013 rawFrame01Block1013_adjacent_checked
theorem rawFrame01Block1013_size_checked : (rawFrame01Block1013.size==256)=true := by decide +kernel
theorem rawFrame01Block1013_boundary_checked : decide (rawFrame01Block1012[rawFrame01Block1012.size-1]!.singletonWord < rawFrame01Block1013[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame01Block1013_checked

theorem rawFrame01Block1014_adjacent_checked : adjacentBlockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) (familyProgram 1) rawFrame01Block1014=true := by decide +kernel
theorem rawFrame01Block1014_checked : blockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) rawFrame01Block1014=true := adjacent_block_sound 1 (by decide) rawFrame01Block1014 rawFrame01Block1014_adjacent_checked
theorem rawFrame01Block1014_size_checked : (rawFrame01Block1014.size==256)=true := by decide +kernel
theorem rawFrame01Block1014_boundary_checked : decide (rawFrame01Block1013[rawFrame01Block1013.size-1]!.singletonWord < rawFrame01Block1014[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame01Block1014_checked

theorem rawFrame01Block1015_adjacent_checked : adjacentBlockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) (familyProgram 1) rawFrame01Block1015=true := by decide +kernel
theorem rawFrame01Block1015_checked : blockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) rawFrame01Block1015=true := adjacent_block_sound 1 (by decide) rawFrame01Block1015 rawFrame01Block1015_adjacent_checked
theorem rawFrame01Block1015_size_checked : (rawFrame01Block1015.size==256)=true := by decide +kernel
theorem rawFrame01Block1015_boundary_checked : decide (rawFrame01Block1014[rawFrame01Block1014.size-1]!.singletonWord < rawFrame01Block1015[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame01Block1015_checked

theorem rawFrame01Block1016_adjacent_checked : adjacentBlockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) (familyProgram 1) rawFrame01Block1016=true := by decide +kernel
theorem rawFrame01Block1016_checked : blockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) rawFrame01Block1016=true := adjacent_block_sound 1 (by decide) rawFrame01Block1016 rawFrame01Block1016_adjacent_checked
theorem rawFrame01Block1016_size_checked : (rawFrame01Block1016.size==256)=true := by decide +kernel
theorem rawFrame01Block1016_boundary_checked : decide (rawFrame01Block1015[rawFrame01Block1015.size-1]!.singletonWord < rawFrame01Block1016[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame01Block1016_checked

theorem rawFrame01Block1017_adjacent_checked : adjacentBlockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) (familyProgram 1) rawFrame01Block1017=true := by decide +kernel
theorem rawFrame01Block1017_checked : blockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) rawFrame01Block1017=true := adjacent_block_sound 1 (by decide) rawFrame01Block1017 rawFrame01Block1017_adjacent_checked
theorem rawFrame01Block1017_size_checked : (rawFrame01Block1017.size==256)=true := by decide +kernel
theorem rawFrame01Block1017_boundary_checked : decide (rawFrame01Block1016[rawFrame01Block1016.size-1]!.singletonWord < rawFrame01Block1017[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame01Block1017_checked

theorem rawFrame01Block1018_adjacent_checked : adjacentBlockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) (familyProgram 1) rawFrame01Block1018=true := by decide +kernel
theorem rawFrame01Block1018_checked : blockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) rawFrame01Block1018=true := adjacent_block_sound 1 (by decide) rawFrame01Block1018 rawFrame01Block1018_adjacent_checked
theorem rawFrame01Block1018_size_checked : (rawFrame01Block1018.size==256)=true := by decide +kernel
theorem rawFrame01Block1018_boundary_checked : decide (rawFrame01Block1017[rawFrame01Block1017.size-1]!.singletonWord < rawFrame01Block1018[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame01Block1018_checked

theorem rawFrame01Block1019_adjacent_checked : adjacentBlockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) (familyProgram 1) rawFrame01Block1019=true := by decide +kernel
theorem rawFrame01Block1019_checked : blockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) rawFrame01Block1019=true := adjacent_block_sound 1 (by decide) rawFrame01Block1019 rawFrame01Block1019_adjacent_checked
theorem rawFrame01Block1019_size_checked : (rawFrame01Block1019.size==256)=true := by decide +kernel
theorem rawFrame01Block1019_boundary_checked : decide (rawFrame01Block1018[rawFrame01Block1018.size-1]!.singletonWord < rawFrame01Block1019[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame01Block1019_checked

theorem rawFrame01Block1020_adjacent_checked : adjacentBlockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) (familyProgram 1) rawFrame01Block1020=true := by decide +kernel
theorem rawFrame01Block1020_checked : blockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) rawFrame01Block1020=true := adjacent_block_sound 1 (by decide) rawFrame01Block1020 rawFrame01Block1020_adjacent_checked
theorem rawFrame01Block1020_size_checked : (rawFrame01Block1020.size==256)=true := by decide +kernel
theorem rawFrame01Block1020_boundary_checked : decide (rawFrame01Block1019[rawFrame01Block1019.size-1]!.singletonWord < rawFrame01Block1020[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame01Block1020_checked

theorem rawFrame01Block1021_adjacent_checked : adjacentBlockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) (familyProgram 1) rawFrame01Block1021=true := by decide +kernel
theorem rawFrame01Block1021_checked : blockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) rawFrame01Block1021=true := adjacent_block_sound 1 (by decide) rawFrame01Block1021 rawFrame01Block1021_adjacent_checked
theorem rawFrame01Block1021_size_checked : (rawFrame01Block1021.size==256)=true := by decide +kernel
theorem rawFrame01Block1021_boundary_checked : decide (rawFrame01Block1020[rawFrame01Block1020.size-1]!.singletonWord < rawFrame01Block1021[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame01Block1021_checked

theorem rawFrame01Block1022_adjacent_checked : adjacentBlockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) (familyProgram 1) rawFrame01Block1022=true := by decide +kernel
theorem rawFrame01Block1022_checked : blockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) rawFrame01Block1022=true := adjacent_block_sound 1 (by decide) rawFrame01Block1022 rawFrame01Block1022_adjacent_checked
theorem rawFrame01Block1022_size_checked : (rawFrame01Block1022.size==256)=true := by decide +kernel
theorem rawFrame01Block1022_boundary_checked : decide (rawFrame01Block1021[rawFrame01Block1021.size-1]!.singletonWord < rawFrame01Block1022[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame01Block1022_checked

theorem rawFrame01Block1023_adjacent_checked : adjacentBlockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) (familyProgram 1) rawFrame01Block1023=true := by decide +kernel
theorem rawFrame01Block1023_checked : blockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) rawFrame01Block1023=true := adjacent_block_sound 1 (by decide) rawFrame01Block1023 rawFrame01Block1023_adjacent_checked
theorem rawFrame01Block1023_size_checked : (rawFrame01Block1023.size==256)=true := by decide +kernel
theorem rawFrame01Block1023_boundary_checked : decide (rawFrame01Block1022[rawFrame01Block1022.size-1]!.singletonWord < rawFrame01Block1023[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame01Block1023_checked

end TanukiP62.RawSyndromeCover.CertificateData
