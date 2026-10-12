import P_6_2.output_graph_raw_syndrome_cover_verification.Frame11Part000
import P_6_2.output_graph_raw_syndrome_cover_verification.Frames
import P_6_2.output_graph_raw_syndrome_cover_verification.NormalizedTargets
import P_6_2.output_graph_raw_syndrome_cover_verification.Checks
import P_6_2.output_graph_raw_syndrome_cover_verification.AdjacentListEvaluation
namespace TanukiP62.RawSyndromeCover.CertificateData
open CoordinateSwapEvaluation
set_option maxHeartbeats 0
set_option maxRecDepth 100000

theorem rawFrame11Block0000_adjacent_checked : adjacentBlockCheck (getRawFrame 11) targetLengths[11]! (getNormalizedTarget 11) (familyProgram 11) rawFrame11Block0000=true := by decide +kernel
theorem rawFrame11Block0000_checked : blockCheck (getRawFrame 11) targetLengths[11]! (getNormalizedTarget 11) rawFrame11Block0000=true := adjacent_block_sound 11 (by decide) rawFrame11Block0000 rawFrame11Block0000_adjacent_checked
theorem rawFrame11Block0000_size_checked : (rawFrame11Block0000.size==256)=true := by decide +kernel
#print axioms rawFrame11Block0000_checked

theorem rawFrame11Block0001_adjacent_checked : adjacentBlockCheck (getRawFrame 11) targetLengths[11]! (getNormalizedTarget 11) (familyProgram 11) rawFrame11Block0001=true := by decide +kernel
theorem rawFrame11Block0001_checked : blockCheck (getRawFrame 11) targetLengths[11]! (getNormalizedTarget 11) rawFrame11Block0001=true := adjacent_block_sound 11 (by decide) rawFrame11Block0001 rawFrame11Block0001_adjacent_checked
theorem rawFrame11Block0001_size_checked : (rawFrame11Block0001.size==256)=true := by decide +kernel
theorem rawFrame11Block0001_boundary_checked : decide (rawFrame11Block0000[rawFrame11Block0000.size-1]!.singletonWord < rawFrame11Block0001[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame11Block0001_checked

theorem rawFrame11Block0002_adjacent_checked : adjacentBlockCheck (getRawFrame 11) targetLengths[11]! (getNormalizedTarget 11) (familyProgram 11) rawFrame11Block0002=true := by decide +kernel
theorem rawFrame11Block0002_checked : blockCheck (getRawFrame 11) targetLengths[11]! (getNormalizedTarget 11) rawFrame11Block0002=true := adjacent_block_sound 11 (by decide) rawFrame11Block0002 rawFrame11Block0002_adjacent_checked
theorem rawFrame11Block0002_size_checked : (rawFrame11Block0002.size==256)=true := by decide +kernel
theorem rawFrame11Block0002_boundary_checked : decide (rawFrame11Block0001[rawFrame11Block0001.size-1]!.singletonWord < rawFrame11Block0002[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame11Block0002_checked

theorem rawFrame11Block0003_adjacent_checked : adjacentBlockCheck (getRawFrame 11) targetLengths[11]! (getNormalizedTarget 11) (familyProgram 11) rawFrame11Block0003=true := by decide +kernel
theorem rawFrame11Block0003_checked : blockCheck (getRawFrame 11) targetLengths[11]! (getNormalizedTarget 11) rawFrame11Block0003=true := adjacent_block_sound 11 (by decide) rawFrame11Block0003 rawFrame11Block0003_adjacent_checked
theorem rawFrame11Block0003_size_checked : (rawFrame11Block0003.size==256)=true := by decide +kernel
theorem rawFrame11Block0003_boundary_checked : decide (rawFrame11Block0002[rawFrame11Block0002.size-1]!.singletonWord < rawFrame11Block0003[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame11Block0003_checked

theorem rawFrame11Block0004_adjacent_checked : adjacentBlockCheck (getRawFrame 11) targetLengths[11]! (getNormalizedTarget 11) (familyProgram 11) rawFrame11Block0004=true := by decide +kernel
theorem rawFrame11Block0004_checked : blockCheck (getRawFrame 11) targetLengths[11]! (getNormalizedTarget 11) rawFrame11Block0004=true := adjacent_block_sound 11 (by decide) rawFrame11Block0004 rawFrame11Block0004_adjacent_checked
theorem rawFrame11Block0004_size_checked : (rawFrame11Block0004.size==256)=true := by decide +kernel
theorem rawFrame11Block0004_boundary_checked : decide (rawFrame11Block0003[rawFrame11Block0003.size-1]!.singletonWord < rawFrame11Block0004[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame11Block0004_checked

theorem rawFrame11Block0005_adjacent_checked : adjacentBlockCheck (getRawFrame 11) targetLengths[11]! (getNormalizedTarget 11) (familyProgram 11) rawFrame11Block0005=true := by decide +kernel
theorem rawFrame11Block0005_checked : blockCheck (getRawFrame 11) targetLengths[11]! (getNormalizedTarget 11) rawFrame11Block0005=true := adjacent_block_sound 11 (by decide) rawFrame11Block0005 rawFrame11Block0005_adjacent_checked
theorem rawFrame11Block0005_size_checked : (rawFrame11Block0005.size==256)=true := by decide +kernel
theorem rawFrame11Block0005_boundary_checked : decide (rawFrame11Block0004[rawFrame11Block0004.size-1]!.singletonWord < rawFrame11Block0005[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame11Block0005_checked

theorem rawFrame11Block0006_adjacent_checked : adjacentBlockCheck (getRawFrame 11) targetLengths[11]! (getNormalizedTarget 11) (familyProgram 11) rawFrame11Block0006=true := by decide +kernel
theorem rawFrame11Block0006_checked : blockCheck (getRawFrame 11) targetLengths[11]! (getNormalizedTarget 11) rawFrame11Block0006=true := adjacent_block_sound 11 (by decide) rawFrame11Block0006 rawFrame11Block0006_adjacent_checked
theorem rawFrame11Block0006_size_checked : (rawFrame11Block0006.size==256)=true := by decide +kernel
theorem rawFrame11Block0006_boundary_checked : decide (rawFrame11Block0005[rawFrame11Block0005.size-1]!.singletonWord < rawFrame11Block0006[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame11Block0006_checked

theorem rawFrame11Block0007_adjacent_checked : adjacentBlockCheck (getRawFrame 11) targetLengths[11]! (getNormalizedTarget 11) (familyProgram 11) rawFrame11Block0007=true := by decide +kernel
theorem rawFrame11Block0007_checked : blockCheck (getRawFrame 11) targetLengths[11]! (getNormalizedTarget 11) rawFrame11Block0007=true := adjacent_block_sound 11 (by decide) rawFrame11Block0007 rawFrame11Block0007_adjacent_checked
theorem rawFrame11Block0007_size_checked : (rawFrame11Block0007.size==256)=true := by decide +kernel
theorem rawFrame11Block0007_boundary_checked : decide (rawFrame11Block0006[rawFrame11Block0006.size-1]!.singletonWord < rawFrame11Block0007[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame11Block0007_checked

theorem rawFrame11Block0008_adjacent_checked : adjacentBlockCheck (getRawFrame 11) targetLengths[11]! (getNormalizedTarget 11) (familyProgram 11) rawFrame11Block0008=true := by decide +kernel
theorem rawFrame11Block0008_checked : blockCheck (getRawFrame 11) targetLengths[11]! (getNormalizedTarget 11) rawFrame11Block0008=true := adjacent_block_sound 11 (by decide) rawFrame11Block0008 rawFrame11Block0008_adjacent_checked
theorem rawFrame11Block0008_size_checked : (rawFrame11Block0008.size==256)=true := by decide +kernel
theorem rawFrame11Block0008_boundary_checked : decide (rawFrame11Block0007[rawFrame11Block0007.size-1]!.singletonWord < rawFrame11Block0008[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame11Block0008_checked

theorem rawFrame11Block0009_adjacent_checked : adjacentBlockCheck (getRawFrame 11) targetLengths[11]! (getNormalizedTarget 11) (familyProgram 11) rawFrame11Block0009=true := by decide +kernel
theorem rawFrame11Block0009_checked : blockCheck (getRawFrame 11) targetLengths[11]! (getNormalizedTarget 11) rawFrame11Block0009=true := adjacent_block_sound 11 (by decide) rawFrame11Block0009 rawFrame11Block0009_adjacent_checked
theorem rawFrame11Block0009_size_checked : (rawFrame11Block0009.size==256)=true := by decide +kernel
theorem rawFrame11Block0009_boundary_checked : decide (rawFrame11Block0008[rawFrame11Block0008.size-1]!.singletonWord < rawFrame11Block0009[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame11Block0009_checked

theorem rawFrame11Block0010_adjacent_checked : adjacentBlockCheck (getRawFrame 11) targetLengths[11]! (getNormalizedTarget 11) (familyProgram 11) rawFrame11Block0010=true := by decide +kernel
theorem rawFrame11Block0010_checked : blockCheck (getRawFrame 11) targetLengths[11]! (getNormalizedTarget 11) rawFrame11Block0010=true := adjacent_block_sound 11 (by decide) rawFrame11Block0010 rawFrame11Block0010_adjacent_checked
theorem rawFrame11Block0010_size_checked : (rawFrame11Block0010.size==256)=true := by decide +kernel
theorem rawFrame11Block0010_boundary_checked : decide (rawFrame11Block0009[rawFrame11Block0009.size-1]!.singletonWord < rawFrame11Block0010[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame11Block0010_checked

theorem rawFrame11Block0011_adjacent_checked : adjacentBlockCheck (getRawFrame 11) targetLengths[11]! (getNormalizedTarget 11) (familyProgram 11) rawFrame11Block0011=true := by decide +kernel
theorem rawFrame11Block0011_checked : blockCheck (getRawFrame 11) targetLengths[11]! (getNormalizedTarget 11) rawFrame11Block0011=true := adjacent_block_sound 11 (by decide) rawFrame11Block0011 rawFrame11Block0011_adjacent_checked
theorem rawFrame11Block0011_size_checked : (rawFrame11Block0011.size==256)=true := by decide +kernel
theorem rawFrame11Block0011_boundary_checked : decide (rawFrame11Block0010[rawFrame11Block0010.size-1]!.singletonWord < rawFrame11Block0011[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame11Block0011_checked

theorem rawFrame11Block0012_adjacent_checked : adjacentBlockCheck (getRawFrame 11) targetLengths[11]! (getNormalizedTarget 11) (familyProgram 11) rawFrame11Block0012=true := by decide +kernel
theorem rawFrame11Block0012_checked : blockCheck (getRawFrame 11) targetLengths[11]! (getNormalizedTarget 11) rawFrame11Block0012=true := adjacent_block_sound 11 (by decide) rawFrame11Block0012 rawFrame11Block0012_adjacent_checked
theorem rawFrame11Block0012_size_checked : (rawFrame11Block0012.size==256)=true := by decide +kernel
theorem rawFrame11Block0012_boundary_checked : decide (rawFrame11Block0011[rawFrame11Block0011.size-1]!.singletonWord < rawFrame11Block0012[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame11Block0012_checked

theorem rawFrame11Block0013_adjacent_checked : adjacentBlockCheck (getRawFrame 11) targetLengths[11]! (getNormalizedTarget 11) (familyProgram 11) rawFrame11Block0013=true := by decide +kernel
theorem rawFrame11Block0013_checked : blockCheck (getRawFrame 11) targetLengths[11]! (getNormalizedTarget 11) rawFrame11Block0013=true := adjacent_block_sound 11 (by decide) rawFrame11Block0013 rawFrame11Block0013_adjacent_checked
theorem rawFrame11Block0013_size_checked : (rawFrame11Block0013.size==256)=true := by decide +kernel
theorem rawFrame11Block0013_boundary_checked : decide (rawFrame11Block0012[rawFrame11Block0012.size-1]!.singletonWord < rawFrame11Block0013[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame11Block0013_checked

theorem rawFrame11Block0014_adjacent_checked : adjacentBlockCheck (getRawFrame 11) targetLengths[11]! (getNormalizedTarget 11) (familyProgram 11) rawFrame11Block0014=true := by decide +kernel
theorem rawFrame11Block0014_checked : blockCheck (getRawFrame 11) targetLengths[11]! (getNormalizedTarget 11) rawFrame11Block0014=true := adjacent_block_sound 11 (by decide) rawFrame11Block0014 rawFrame11Block0014_adjacent_checked
theorem rawFrame11Block0014_size_checked : (rawFrame11Block0014.size==256)=true := by decide +kernel
theorem rawFrame11Block0014_boundary_checked : decide (rawFrame11Block0013[rawFrame11Block0013.size-1]!.singletonWord < rawFrame11Block0014[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame11Block0014_checked

theorem rawFrame11Block0015_adjacent_checked : adjacentBlockCheck (getRawFrame 11) targetLengths[11]! (getNormalizedTarget 11) (familyProgram 11) rawFrame11Block0015=true := by decide +kernel
theorem rawFrame11Block0015_checked : blockCheck (getRawFrame 11) targetLengths[11]! (getNormalizedTarget 11) rawFrame11Block0015=true := adjacent_block_sound 11 (by decide) rawFrame11Block0015 rawFrame11Block0015_adjacent_checked
theorem rawFrame11Block0015_size_checked : (rawFrame11Block0015.size==256)=true := by decide +kernel
theorem rawFrame11Block0015_boundary_checked : decide (rawFrame11Block0014[rawFrame11Block0014.size-1]!.singletonWord < rawFrame11Block0015[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame11Block0015_checked

theorem rawFrame11Block0016_adjacent_checked : adjacentBlockCheck (getRawFrame 11) targetLengths[11]! (getNormalizedTarget 11) (familyProgram 11) rawFrame11Block0016=true := by decide +kernel
theorem rawFrame11Block0016_checked : blockCheck (getRawFrame 11) targetLengths[11]! (getNormalizedTarget 11) rawFrame11Block0016=true := adjacent_block_sound 11 (by decide) rawFrame11Block0016 rawFrame11Block0016_adjacent_checked
theorem rawFrame11Block0016_size_checked : (rawFrame11Block0016.size==256)=true := by decide +kernel
theorem rawFrame11Block0016_boundary_checked : decide (rawFrame11Block0015[rawFrame11Block0015.size-1]!.singletonWord < rawFrame11Block0016[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame11Block0016_checked

theorem rawFrame11Block0017_adjacent_checked : adjacentBlockCheck (getRawFrame 11) targetLengths[11]! (getNormalizedTarget 11) (familyProgram 11) rawFrame11Block0017=true := by decide +kernel
theorem rawFrame11Block0017_checked : blockCheck (getRawFrame 11) targetLengths[11]! (getNormalizedTarget 11) rawFrame11Block0017=true := adjacent_block_sound 11 (by decide) rawFrame11Block0017 rawFrame11Block0017_adjacent_checked
theorem rawFrame11Block0017_size_checked : (rawFrame11Block0017.size==256)=true := by decide +kernel
theorem rawFrame11Block0017_boundary_checked : decide (rawFrame11Block0016[rawFrame11Block0016.size-1]!.singletonWord < rawFrame11Block0017[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame11Block0017_checked

theorem rawFrame11Block0018_adjacent_checked : adjacentBlockCheck (getRawFrame 11) targetLengths[11]! (getNormalizedTarget 11) (familyProgram 11) rawFrame11Block0018=true := by decide +kernel
theorem rawFrame11Block0018_checked : blockCheck (getRawFrame 11) targetLengths[11]! (getNormalizedTarget 11) rawFrame11Block0018=true := adjacent_block_sound 11 (by decide) rawFrame11Block0018 rawFrame11Block0018_adjacent_checked
theorem rawFrame11Block0018_size_checked : (rawFrame11Block0018.size==256)=true := by decide +kernel
theorem rawFrame11Block0018_boundary_checked : decide (rawFrame11Block0017[rawFrame11Block0017.size-1]!.singletonWord < rawFrame11Block0018[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame11Block0018_checked

theorem rawFrame11Block0019_adjacent_checked : adjacentBlockCheck (getRawFrame 11) targetLengths[11]! (getNormalizedTarget 11) (familyProgram 11) rawFrame11Block0019=true := by decide +kernel
theorem rawFrame11Block0019_checked : blockCheck (getRawFrame 11) targetLengths[11]! (getNormalizedTarget 11) rawFrame11Block0019=true := adjacent_block_sound 11 (by decide) rawFrame11Block0019 rawFrame11Block0019_adjacent_checked
theorem rawFrame11Block0019_size_checked : (rawFrame11Block0019.size==256)=true := by decide +kernel
theorem rawFrame11Block0019_boundary_checked : decide (rawFrame11Block0018[rawFrame11Block0018.size-1]!.singletonWord < rawFrame11Block0019[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame11Block0019_checked

theorem rawFrame11Block0020_adjacent_checked : adjacentBlockCheck (getRawFrame 11) targetLengths[11]! (getNormalizedTarget 11) (familyProgram 11) rawFrame11Block0020=true := by decide +kernel
theorem rawFrame11Block0020_checked : blockCheck (getRawFrame 11) targetLengths[11]! (getNormalizedTarget 11) rawFrame11Block0020=true := adjacent_block_sound 11 (by decide) rawFrame11Block0020 rawFrame11Block0020_adjacent_checked
theorem rawFrame11Block0020_size_checked : (rawFrame11Block0020.size==256)=true := by decide +kernel
theorem rawFrame11Block0020_boundary_checked : decide (rawFrame11Block0019[rawFrame11Block0019.size-1]!.singletonWord < rawFrame11Block0020[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame11Block0020_checked

theorem rawFrame11Block0021_adjacent_checked : adjacentBlockCheck (getRawFrame 11) targetLengths[11]! (getNormalizedTarget 11) (familyProgram 11) rawFrame11Block0021=true := by decide +kernel
theorem rawFrame11Block0021_checked : blockCheck (getRawFrame 11) targetLengths[11]! (getNormalizedTarget 11) rawFrame11Block0021=true := adjacent_block_sound 11 (by decide) rawFrame11Block0021 rawFrame11Block0021_adjacent_checked
theorem rawFrame11Block0021_size_checked : (rawFrame11Block0021.size==256)=true := by decide +kernel
theorem rawFrame11Block0021_boundary_checked : decide (rawFrame11Block0020[rawFrame11Block0020.size-1]!.singletonWord < rawFrame11Block0021[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame11Block0021_checked

theorem rawFrame11Block0022_adjacent_checked : adjacentBlockCheck (getRawFrame 11) targetLengths[11]! (getNormalizedTarget 11) (familyProgram 11) rawFrame11Block0022=true := by decide +kernel
theorem rawFrame11Block0022_checked : blockCheck (getRawFrame 11) targetLengths[11]! (getNormalizedTarget 11) rawFrame11Block0022=true := adjacent_block_sound 11 (by decide) rawFrame11Block0022 rawFrame11Block0022_adjacent_checked
theorem rawFrame11Block0022_size_checked : (rawFrame11Block0022.size==256)=true := by decide +kernel
theorem rawFrame11Block0022_boundary_checked : decide (rawFrame11Block0021[rawFrame11Block0021.size-1]!.singletonWord < rawFrame11Block0022[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame11Block0022_checked

theorem rawFrame11Block0023_adjacent_checked : adjacentBlockCheck (getRawFrame 11) targetLengths[11]! (getNormalizedTarget 11) (familyProgram 11) rawFrame11Block0023=true := by decide +kernel
theorem rawFrame11Block0023_checked : blockCheck (getRawFrame 11) targetLengths[11]! (getNormalizedTarget 11) rawFrame11Block0023=true := adjacent_block_sound 11 (by decide) rawFrame11Block0023 rawFrame11Block0023_adjacent_checked
theorem rawFrame11Block0023_size_checked : (rawFrame11Block0023.size==256)=true := by decide +kernel
theorem rawFrame11Block0023_boundary_checked : decide (rawFrame11Block0022[rawFrame11Block0022.size-1]!.singletonWord < rawFrame11Block0023[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame11Block0023_checked

theorem rawFrame11Block0024_adjacent_checked : adjacentBlockCheck (getRawFrame 11) targetLengths[11]! (getNormalizedTarget 11) (familyProgram 11) rawFrame11Block0024=true := by decide +kernel
theorem rawFrame11Block0024_checked : blockCheck (getRawFrame 11) targetLengths[11]! (getNormalizedTarget 11) rawFrame11Block0024=true := adjacent_block_sound 11 (by decide) rawFrame11Block0024 rawFrame11Block0024_adjacent_checked
theorem rawFrame11Block0024_size_checked : (rawFrame11Block0024.size==256)=true := by decide +kernel
theorem rawFrame11Block0024_boundary_checked : decide (rawFrame11Block0023[rawFrame11Block0023.size-1]!.singletonWord < rawFrame11Block0024[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame11Block0024_checked

theorem rawFrame11Block0025_adjacent_checked : adjacentBlockCheck (getRawFrame 11) targetLengths[11]! (getNormalizedTarget 11) (familyProgram 11) rawFrame11Block0025=true := by decide +kernel
theorem rawFrame11Block0025_checked : blockCheck (getRawFrame 11) targetLengths[11]! (getNormalizedTarget 11) rawFrame11Block0025=true := adjacent_block_sound 11 (by decide) rawFrame11Block0025 rawFrame11Block0025_adjacent_checked
theorem rawFrame11Block0025_size_checked : (rawFrame11Block0025.size==256)=true := by decide +kernel
theorem rawFrame11Block0025_boundary_checked : decide (rawFrame11Block0024[rawFrame11Block0024.size-1]!.singletonWord < rawFrame11Block0025[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame11Block0025_checked

theorem rawFrame11Block0026_adjacent_checked : adjacentBlockCheck (getRawFrame 11) targetLengths[11]! (getNormalizedTarget 11) (familyProgram 11) rawFrame11Block0026=true := by decide +kernel
theorem rawFrame11Block0026_checked : blockCheck (getRawFrame 11) targetLengths[11]! (getNormalizedTarget 11) rawFrame11Block0026=true := adjacent_block_sound 11 (by decide) rawFrame11Block0026 rawFrame11Block0026_adjacent_checked
theorem rawFrame11Block0026_size_checked : (rawFrame11Block0026.size==256)=true := by decide +kernel
theorem rawFrame11Block0026_boundary_checked : decide (rawFrame11Block0025[rawFrame11Block0025.size-1]!.singletonWord < rawFrame11Block0026[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame11Block0026_checked

theorem rawFrame11Block0027_adjacent_checked : adjacentBlockCheck (getRawFrame 11) targetLengths[11]! (getNormalizedTarget 11) (familyProgram 11) rawFrame11Block0027=true := by decide +kernel
theorem rawFrame11Block0027_checked : blockCheck (getRawFrame 11) targetLengths[11]! (getNormalizedTarget 11) rawFrame11Block0027=true := adjacent_block_sound 11 (by decide) rawFrame11Block0027 rawFrame11Block0027_adjacent_checked
theorem rawFrame11Block0027_size_checked : (rawFrame11Block0027.size==256)=true := by decide +kernel
theorem rawFrame11Block0027_boundary_checked : decide (rawFrame11Block0026[rawFrame11Block0026.size-1]!.singletonWord < rawFrame11Block0027[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame11Block0027_checked

theorem rawFrame11Block0028_adjacent_checked : adjacentBlockCheck (getRawFrame 11) targetLengths[11]! (getNormalizedTarget 11) (familyProgram 11) rawFrame11Block0028=true := by decide +kernel
theorem rawFrame11Block0028_checked : blockCheck (getRawFrame 11) targetLengths[11]! (getNormalizedTarget 11) rawFrame11Block0028=true := adjacent_block_sound 11 (by decide) rawFrame11Block0028 rawFrame11Block0028_adjacent_checked
theorem rawFrame11Block0028_size_checked : (rawFrame11Block0028.size==256)=true := by decide +kernel
theorem rawFrame11Block0028_boundary_checked : decide (rawFrame11Block0027[rawFrame11Block0027.size-1]!.singletonWord < rawFrame11Block0028[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame11Block0028_checked

theorem rawFrame11Block0029_adjacent_checked : adjacentBlockCheck (getRawFrame 11) targetLengths[11]! (getNormalizedTarget 11) (familyProgram 11) rawFrame11Block0029=true := by decide +kernel
theorem rawFrame11Block0029_checked : blockCheck (getRawFrame 11) targetLengths[11]! (getNormalizedTarget 11) rawFrame11Block0029=true := adjacent_block_sound 11 (by decide) rawFrame11Block0029 rawFrame11Block0029_adjacent_checked
theorem rawFrame11Block0029_size_checked : (rawFrame11Block0029.size==256)=true := by decide +kernel
theorem rawFrame11Block0029_boundary_checked : decide (rawFrame11Block0028[rawFrame11Block0028.size-1]!.singletonWord < rawFrame11Block0029[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame11Block0029_checked

theorem rawFrame11Block0030_adjacent_checked : adjacentBlockCheck (getRawFrame 11) targetLengths[11]! (getNormalizedTarget 11) (familyProgram 11) rawFrame11Block0030=true := by decide +kernel
theorem rawFrame11Block0030_checked : blockCheck (getRawFrame 11) targetLengths[11]! (getNormalizedTarget 11) rawFrame11Block0030=true := adjacent_block_sound 11 (by decide) rawFrame11Block0030 rawFrame11Block0030_adjacent_checked
theorem rawFrame11Block0030_size_checked : (rawFrame11Block0030.size==256)=true := by decide +kernel
theorem rawFrame11Block0030_boundary_checked : decide (rawFrame11Block0029[rawFrame11Block0029.size-1]!.singletonWord < rawFrame11Block0030[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame11Block0030_checked

theorem rawFrame11Block0031_adjacent_checked : adjacentBlockCheck (getRawFrame 11) targetLengths[11]! (getNormalizedTarget 11) (familyProgram 11) rawFrame11Block0031=true := by decide +kernel
theorem rawFrame11Block0031_checked : blockCheck (getRawFrame 11) targetLengths[11]! (getNormalizedTarget 11) rawFrame11Block0031=true := adjacent_block_sound 11 (by decide) rawFrame11Block0031 rawFrame11Block0031_adjacent_checked
theorem rawFrame11Block0031_size_checked : (rawFrame11Block0031.size==256)=true := by decide +kernel
theorem rawFrame11Block0031_boundary_checked : decide (rawFrame11Block0030[rawFrame11Block0030.size-1]!.singletonWord < rawFrame11Block0031[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame11Block0031_checked

end TanukiP62.RawSyndromeCover.CertificateData
