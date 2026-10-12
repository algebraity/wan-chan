import P_6_2.output_graph_raw_syndrome_cover_verification.Frame00Part156
import P_6_2.output_graph_raw_syndrome_cover_verification.Frames
import P_6_2.output_graph_raw_syndrome_cover_verification.NormalizedTargets
import P_6_2.output_graph_raw_syndrome_cover_verification.Checks
import P_6_2.output_graph_raw_syndrome_cover_verification.AdjacentListEvaluation
import P_6_2.output_graph_raw_syndrome_cover_verification.Frame00Part155
namespace TanukiP62.RawSyndromeCover.CertificateData
open CoordinateSwapEvaluation
set_option maxHeartbeats 0
set_option maxRecDepth 100000

theorem rawFrame00Block4992_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block4992=true := by decide +kernel
theorem rawFrame00Block4992_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block4992=true := adjacent_block_sound 0 (by decide) rawFrame00Block4992 rawFrame00Block4992_adjacent_checked
theorem rawFrame00Block4992_size_checked : (rawFrame00Block4992.size==256)=true := by decide +kernel
theorem rawFrame00Block4992_boundary_checked : decide (rawFrame00Block4991[rawFrame00Block4991.size-1]!.singletonWord < rawFrame00Block4992[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block4992_checked

theorem rawFrame00Block4993_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block4993=true := by decide +kernel
theorem rawFrame00Block4993_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block4993=true := adjacent_block_sound 0 (by decide) rawFrame00Block4993 rawFrame00Block4993_adjacent_checked
theorem rawFrame00Block4993_size_checked : (rawFrame00Block4993.size==256)=true := by decide +kernel
theorem rawFrame00Block4993_boundary_checked : decide (rawFrame00Block4992[rawFrame00Block4992.size-1]!.singletonWord < rawFrame00Block4993[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block4993_checked

theorem rawFrame00Block4994_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block4994=true := by decide +kernel
theorem rawFrame00Block4994_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block4994=true := adjacent_block_sound 0 (by decide) rawFrame00Block4994 rawFrame00Block4994_adjacent_checked
theorem rawFrame00Block4994_size_checked : (rawFrame00Block4994.size==256)=true := by decide +kernel
theorem rawFrame00Block4994_boundary_checked : decide (rawFrame00Block4993[rawFrame00Block4993.size-1]!.singletonWord < rawFrame00Block4994[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block4994_checked

theorem rawFrame00Block4995_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block4995=true := by decide +kernel
theorem rawFrame00Block4995_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block4995=true := adjacent_block_sound 0 (by decide) rawFrame00Block4995 rawFrame00Block4995_adjacent_checked
theorem rawFrame00Block4995_size_checked : (rawFrame00Block4995.size==256)=true := by decide +kernel
theorem rawFrame00Block4995_boundary_checked : decide (rawFrame00Block4994[rawFrame00Block4994.size-1]!.singletonWord < rawFrame00Block4995[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block4995_checked

theorem rawFrame00Block4996_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block4996=true := by decide +kernel
theorem rawFrame00Block4996_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block4996=true := adjacent_block_sound 0 (by decide) rawFrame00Block4996 rawFrame00Block4996_adjacent_checked
theorem rawFrame00Block4996_size_checked : (rawFrame00Block4996.size==256)=true := by decide +kernel
theorem rawFrame00Block4996_boundary_checked : decide (rawFrame00Block4995[rawFrame00Block4995.size-1]!.singletonWord < rawFrame00Block4996[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block4996_checked

theorem rawFrame00Block4997_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block4997=true := by decide +kernel
theorem rawFrame00Block4997_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block4997=true := adjacent_block_sound 0 (by decide) rawFrame00Block4997 rawFrame00Block4997_adjacent_checked
theorem rawFrame00Block4997_size_checked : (rawFrame00Block4997.size==256)=true := by decide +kernel
theorem rawFrame00Block4997_boundary_checked : decide (rawFrame00Block4996[rawFrame00Block4996.size-1]!.singletonWord < rawFrame00Block4997[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block4997_checked

theorem rawFrame00Block4998_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block4998=true := by decide +kernel
theorem rawFrame00Block4998_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block4998=true := adjacent_block_sound 0 (by decide) rawFrame00Block4998 rawFrame00Block4998_adjacent_checked
theorem rawFrame00Block4998_size_checked : (rawFrame00Block4998.size==256)=true := by decide +kernel
theorem rawFrame00Block4998_boundary_checked : decide (rawFrame00Block4997[rawFrame00Block4997.size-1]!.singletonWord < rawFrame00Block4998[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block4998_checked

theorem rawFrame00Block4999_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block4999=true := by decide +kernel
theorem rawFrame00Block4999_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block4999=true := adjacent_block_sound 0 (by decide) rawFrame00Block4999 rawFrame00Block4999_adjacent_checked
theorem rawFrame00Block4999_size_checked : (rawFrame00Block4999.size==256)=true := by decide +kernel
theorem rawFrame00Block4999_boundary_checked : decide (rawFrame00Block4998[rawFrame00Block4998.size-1]!.singletonWord < rawFrame00Block4999[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block4999_checked

theorem rawFrame00Block5000_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block5000=true := by decide +kernel
theorem rawFrame00Block5000_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block5000=true := adjacent_block_sound 0 (by decide) rawFrame00Block5000 rawFrame00Block5000_adjacent_checked
theorem rawFrame00Block5000_size_checked : (rawFrame00Block5000.size==256)=true := by decide +kernel
theorem rawFrame00Block5000_boundary_checked : decide (rawFrame00Block4999[rawFrame00Block4999.size-1]!.singletonWord < rawFrame00Block5000[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block5000_checked

theorem rawFrame00Block5001_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block5001=true := by decide +kernel
theorem rawFrame00Block5001_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block5001=true := adjacent_block_sound 0 (by decide) rawFrame00Block5001 rawFrame00Block5001_adjacent_checked
theorem rawFrame00Block5001_size_checked : (rawFrame00Block5001.size==256)=true := by decide +kernel
theorem rawFrame00Block5001_boundary_checked : decide (rawFrame00Block5000[rawFrame00Block5000.size-1]!.singletonWord < rawFrame00Block5001[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block5001_checked

theorem rawFrame00Block5002_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block5002=true := by decide +kernel
theorem rawFrame00Block5002_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block5002=true := adjacent_block_sound 0 (by decide) rawFrame00Block5002 rawFrame00Block5002_adjacent_checked
theorem rawFrame00Block5002_size_checked : (rawFrame00Block5002.size==256)=true := by decide +kernel
theorem rawFrame00Block5002_boundary_checked : decide (rawFrame00Block5001[rawFrame00Block5001.size-1]!.singletonWord < rawFrame00Block5002[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block5002_checked

theorem rawFrame00Block5003_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block5003=true := by decide +kernel
theorem rawFrame00Block5003_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block5003=true := adjacent_block_sound 0 (by decide) rawFrame00Block5003 rawFrame00Block5003_adjacent_checked
theorem rawFrame00Block5003_size_checked : (rawFrame00Block5003.size==256)=true := by decide +kernel
theorem rawFrame00Block5003_boundary_checked : decide (rawFrame00Block5002[rawFrame00Block5002.size-1]!.singletonWord < rawFrame00Block5003[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block5003_checked

theorem rawFrame00Block5004_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block5004=true := by decide +kernel
theorem rawFrame00Block5004_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block5004=true := adjacent_block_sound 0 (by decide) rawFrame00Block5004 rawFrame00Block5004_adjacent_checked
theorem rawFrame00Block5004_size_checked : (rawFrame00Block5004.size==256)=true := by decide +kernel
theorem rawFrame00Block5004_boundary_checked : decide (rawFrame00Block5003[rawFrame00Block5003.size-1]!.singletonWord < rawFrame00Block5004[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block5004_checked

theorem rawFrame00Block5005_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block5005=true := by decide +kernel
theorem rawFrame00Block5005_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block5005=true := adjacent_block_sound 0 (by decide) rawFrame00Block5005 rawFrame00Block5005_adjacent_checked
theorem rawFrame00Block5005_size_checked : (rawFrame00Block5005.size==256)=true := by decide +kernel
theorem rawFrame00Block5005_boundary_checked : decide (rawFrame00Block5004[rawFrame00Block5004.size-1]!.singletonWord < rawFrame00Block5005[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block5005_checked

theorem rawFrame00Block5006_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block5006=true := by decide +kernel
theorem rawFrame00Block5006_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block5006=true := adjacent_block_sound 0 (by decide) rawFrame00Block5006 rawFrame00Block5006_adjacent_checked
theorem rawFrame00Block5006_size_checked : (rawFrame00Block5006.size==256)=true := by decide +kernel
theorem rawFrame00Block5006_boundary_checked : decide (rawFrame00Block5005[rawFrame00Block5005.size-1]!.singletonWord < rawFrame00Block5006[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block5006_checked

theorem rawFrame00Block5007_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block5007=true := by decide +kernel
theorem rawFrame00Block5007_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block5007=true := adjacent_block_sound 0 (by decide) rawFrame00Block5007 rawFrame00Block5007_adjacent_checked
theorem rawFrame00Block5007_size_checked : (rawFrame00Block5007.size==256)=true := by decide +kernel
theorem rawFrame00Block5007_boundary_checked : decide (rawFrame00Block5006[rawFrame00Block5006.size-1]!.singletonWord < rawFrame00Block5007[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block5007_checked

theorem rawFrame00Block5008_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block5008=true := by decide +kernel
theorem rawFrame00Block5008_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block5008=true := adjacent_block_sound 0 (by decide) rawFrame00Block5008 rawFrame00Block5008_adjacent_checked
theorem rawFrame00Block5008_size_checked : (rawFrame00Block5008.size==256)=true := by decide +kernel
theorem rawFrame00Block5008_boundary_checked : decide (rawFrame00Block5007[rawFrame00Block5007.size-1]!.singletonWord < rawFrame00Block5008[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block5008_checked

theorem rawFrame00Block5009_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block5009=true := by decide +kernel
theorem rawFrame00Block5009_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block5009=true := adjacent_block_sound 0 (by decide) rawFrame00Block5009 rawFrame00Block5009_adjacent_checked
theorem rawFrame00Block5009_size_checked : (rawFrame00Block5009.size==256)=true := by decide +kernel
theorem rawFrame00Block5009_boundary_checked : decide (rawFrame00Block5008[rawFrame00Block5008.size-1]!.singletonWord < rawFrame00Block5009[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block5009_checked

theorem rawFrame00Block5010_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block5010=true := by decide +kernel
theorem rawFrame00Block5010_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block5010=true := adjacent_block_sound 0 (by decide) rawFrame00Block5010 rawFrame00Block5010_adjacent_checked
theorem rawFrame00Block5010_size_checked : (rawFrame00Block5010.size==256)=true := by decide +kernel
theorem rawFrame00Block5010_boundary_checked : decide (rawFrame00Block5009[rawFrame00Block5009.size-1]!.singletonWord < rawFrame00Block5010[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block5010_checked

theorem rawFrame00Block5011_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block5011=true := by decide +kernel
theorem rawFrame00Block5011_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block5011=true := adjacent_block_sound 0 (by decide) rawFrame00Block5011 rawFrame00Block5011_adjacent_checked
theorem rawFrame00Block5011_size_checked : (rawFrame00Block5011.size==256)=true := by decide +kernel
theorem rawFrame00Block5011_boundary_checked : decide (rawFrame00Block5010[rawFrame00Block5010.size-1]!.singletonWord < rawFrame00Block5011[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block5011_checked

theorem rawFrame00Block5012_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block5012=true := by decide +kernel
theorem rawFrame00Block5012_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block5012=true := adjacent_block_sound 0 (by decide) rawFrame00Block5012 rawFrame00Block5012_adjacent_checked
theorem rawFrame00Block5012_size_checked : (rawFrame00Block5012.size==256)=true := by decide +kernel
theorem rawFrame00Block5012_boundary_checked : decide (rawFrame00Block5011[rawFrame00Block5011.size-1]!.singletonWord < rawFrame00Block5012[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block5012_checked

theorem rawFrame00Block5013_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block5013=true := by decide +kernel
theorem rawFrame00Block5013_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block5013=true := adjacent_block_sound 0 (by decide) rawFrame00Block5013 rawFrame00Block5013_adjacent_checked
theorem rawFrame00Block5013_size_checked : (rawFrame00Block5013.size==256)=true := by decide +kernel
theorem rawFrame00Block5013_boundary_checked : decide (rawFrame00Block5012[rawFrame00Block5012.size-1]!.singletonWord < rawFrame00Block5013[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block5013_checked

theorem rawFrame00Block5014_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block5014=true := by decide +kernel
theorem rawFrame00Block5014_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block5014=true := adjacent_block_sound 0 (by decide) rawFrame00Block5014 rawFrame00Block5014_adjacent_checked
theorem rawFrame00Block5014_size_checked : (rawFrame00Block5014.size==256)=true := by decide +kernel
theorem rawFrame00Block5014_boundary_checked : decide (rawFrame00Block5013[rawFrame00Block5013.size-1]!.singletonWord < rawFrame00Block5014[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block5014_checked

theorem rawFrame00Block5015_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block5015=true := by decide +kernel
theorem rawFrame00Block5015_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block5015=true := adjacent_block_sound 0 (by decide) rawFrame00Block5015 rawFrame00Block5015_adjacent_checked
theorem rawFrame00Block5015_size_checked : (rawFrame00Block5015.size==256)=true := by decide +kernel
theorem rawFrame00Block5015_boundary_checked : decide (rawFrame00Block5014[rawFrame00Block5014.size-1]!.singletonWord < rawFrame00Block5015[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block5015_checked

theorem rawFrame00Block5016_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block5016=true := by decide +kernel
theorem rawFrame00Block5016_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block5016=true := adjacent_block_sound 0 (by decide) rawFrame00Block5016 rawFrame00Block5016_adjacent_checked
theorem rawFrame00Block5016_size_checked : (rawFrame00Block5016.size==256)=true := by decide +kernel
theorem rawFrame00Block5016_boundary_checked : decide (rawFrame00Block5015[rawFrame00Block5015.size-1]!.singletonWord < rawFrame00Block5016[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block5016_checked

theorem rawFrame00Block5017_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block5017=true := by decide +kernel
theorem rawFrame00Block5017_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block5017=true := adjacent_block_sound 0 (by decide) rawFrame00Block5017 rawFrame00Block5017_adjacent_checked
theorem rawFrame00Block5017_size_checked : (rawFrame00Block5017.size==256)=true := by decide +kernel
theorem rawFrame00Block5017_boundary_checked : decide (rawFrame00Block5016[rawFrame00Block5016.size-1]!.singletonWord < rawFrame00Block5017[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block5017_checked

theorem rawFrame00Block5018_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block5018=true := by decide +kernel
theorem rawFrame00Block5018_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block5018=true := adjacent_block_sound 0 (by decide) rawFrame00Block5018 rawFrame00Block5018_adjacent_checked
theorem rawFrame00Block5018_size_checked : (rawFrame00Block5018.size==256)=true := by decide +kernel
theorem rawFrame00Block5018_boundary_checked : decide (rawFrame00Block5017[rawFrame00Block5017.size-1]!.singletonWord < rawFrame00Block5018[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block5018_checked

theorem rawFrame00Block5019_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block5019=true := by decide +kernel
theorem rawFrame00Block5019_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block5019=true := adjacent_block_sound 0 (by decide) rawFrame00Block5019 rawFrame00Block5019_adjacent_checked
theorem rawFrame00Block5019_size_checked : (rawFrame00Block5019.size==256)=true := by decide +kernel
theorem rawFrame00Block5019_boundary_checked : decide (rawFrame00Block5018[rawFrame00Block5018.size-1]!.singletonWord < rawFrame00Block5019[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block5019_checked

theorem rawFrame00Block5020_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block5020=true := by decide +kernel
theorem rawFrame00Block5020_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block5020=true := adjacent_block_sound 0 (by decide) rawFrame00Block5020 rawFrame00Block5020_adjacent_checked
theorem rawFrame00Block5020_size_checked : (rawFrame00Block5020.size==256)=true := by decide +kernel
theorem rawFrame00Block5020_boundary_checked : decide (rawFrame00Block5019[rawFrame00Block5019.size-1]!.singletonWord < rawFrame00Block5020[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block5020_checked

theorem rawFrame00Block5021_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block5021=true := by decide +kernel
theorem rawFrame00Block5021_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block5021=true := adjacent_block_sound 0 (by decide) rawFrame00Block5021 rawFrame00Block5021_adjacent_checked
theorem rawFrame00Block5021_size_checked : (rawFrame00Block5021.size==256)=true := by decide +kernel
theorem rawFrame00Block5021_boundary_checked : decide (rawFrame00Block5020[rawFrame00Block5020.size-1]!.singletonWord < rawFrame00Block5021[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block5021_checked

theorem rawFrame00Block5022_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block5022=true := by decide +kernel
theorem rawFrame00Block5022_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block5022=true := adjacent_block_sound 0 (by decide) rawFrame00Block5022 rawFrame00Block5022_adjacent_checked
theorem rawFrame00Block5022_size_checked : (rawFrame00Block5022.size==256)=true := by decide +kernel
theorem rawFrame00Block5022_boundary_checked : decide (rawFrame00Block5021[rawFrame00Block5021.size-1]!.singletonWord < rawFrame00Block5022[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block5022_checked

theorem rawFrame00Block5023_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block5023=true := by decide +kernel
theorem rawFrame00Block5023_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block5023=true := adjacent_block_sound 0 (by decide) rawFrame00Block5023 rawFrame00Block5023_adjacent_checked
theorem rawFrame00Block5023_size_checked : (rawFrame00Block5023.size==256)=true := by decide +kernel
theorem rawFrame00Block5023_boundary_checked : decide (rawFrame00Block5022[rawFrame00Block5022.size-1]!.singletonWord < rawFrame00Block5023[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block5023_checked

end TanukiP62.RawSyndromeCover.CertificateData
