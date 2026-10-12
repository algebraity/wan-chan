import P_6_2.output_graph_raw_syndrome_cover_verification.Frame04Part000
import P_6_2.output_graph_raw_syndrome_cover_verification.Frames
import P_6_2.output_graph_raw_syndrome_cover_verification.NormalizedTargets
import P_6_2.output_graph_raw_syndrome_cover_verification.Checks
import P_6_2.output_graph_raw_syndrome_cover_verification.AdjacentListEvaluation
namespace TanukiP62.RawSyndromeCover.CertificateData
open CoordinateSwapEvaluation
set_option maxHeartbeats 0
set_option maxRecDepth 100000

theorem rawFrame04Block0000_adjacent_checked : adjacentBlockCheck (getRawFrame 4) targetLengths[4]! (getNormalizedTarget 4) (familyProgram 4) rawFrame04Block0000=true := by decide +kernel
theorem rawFrame04Block0000_checked : blockCheck (getRawFrame 4) targetLengths[4]! (getNormalizedTarget 4) rawFrame04Block0000=true := adjacent_block_sound 4 (by decide) rawFrame04Block0000 rawFrame04Block0000_adjacent_checked
theorem rawFrame04Block0000_size_checked : (rawFrame04Block0000.size==256)=true := by decide +kernel
#print axioms rawFrame04Block0000_checked

theorem rawFrame04Block0001_adjacent_checked : adjacentBlockCheck (getRawFrame 4) targetLengths[4]! (getNormalizedTarget 4) (familyProgram 4) rawFrame04Block0001=true := by decide +kernel
theorem rawFrame04Block0001_checked : blockCheck (getRawFrame 4) targetLengths[4]! (getNormalizedTarget 4) rawFrame04Block0001=true := adjacent_block_sound 4 (by decide) rawFrame04Block0001 rawFrame04Block0001_adjacent_checked
theorem rawFrame04Block0001_size_checked : (rawFrame04Block0001.size==256)=true := by decide +kernel
theorem rawFrame04Block0001_boundary_checked : decide (rawFrame04Block0000[rawFrame04Block0000.size-1]!.singletonWord < rawFrame04Block0001[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame04Block0001_checked

theorem rawFrame04Block0002_adjacent_checked : adjacentBlockCheck (getRawFrame 4) targetLengths[4]! (getNormalizedTarget 4) (familyProgram 4) rawFrame04Block0002=true := by decide +kernel
theorem rawFrame04Block0002_checked : blockCheck (getRawFrame 4) targetLengths[4]! (getNormalizedTarget 4) rawFrame04Block0002=true := adjacent_block_sound 4 (by decide) rawFrame04Block0002 rawFrame04Block0002_adjacent_checked
theorem rawFrame04Block0002_size_checked : (rawFrame04Block0002.size==256)=true := by decide +kernel
theorem rawFrame04Block0002_boundary_checked : decide (rawFrame04Block0001[rawFrame04Block0001.size-1]!.singletonWord < rawFrame04Block0002[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame04Block0002_checked

theorem rawFrame04Block0003_adjacent_checked : adjacentBlockCheck (getRawFrame 4) targetLengths[4]! (getNormalizedTarget 4) (familyProgram 4) rawFrame04Block0003=true := by decide +kernel
theorem rawFrame04Block0003_checked : blockCheck (getRawFrame 4) targetLengths[4]! (getNormalizedTarget 4) rawFrame04Block0003=true := adjacent_block_sound 4 (by decide) rawFrame04Block0003 rawFrame04Block0003_adjacent_checked
theorem rawFrame04Block0003_size_checked : (rawFrame04Block0003.size==256)=true := by decide +kernel
theorem rawFrame04Block0003_boundary_checked : decide (rawFrame04Block0002[rawFrame04Block0002.size-1]!.singletonWord < rawFrame04Block0003[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame04Block0003_checked

theorem rawFrame04Block0004_adjacent_checked : adjacentBlockCheck (getRawFrame 4) targetLengths[4]! (getNormalizedTarget 4) (familyProgram 4) rawFrame04Block0004=true := by decide +kernel
theorem rawFrame04Block0004_checked : blockCheck (getRawFrame 4) targetLengths[4]! (getNormalizedTarget 4) rawFrame04Block0004=true := adjacent_block_sound 4 (by decide) rawFrame04Block0004 rawFrame04Block0004_adjacent_checked
theorem rawFrame04Block0004_size_checked : (rawFrame04Block0004.size==256)=true := by decide +kernel
theorem rawFrame04Block0004_boundary_checked : decide (rawFrame04Block0003[rawFrame04Block0003.size-1]!.singletonWord < rawFrame04Block0004[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame04Block0004_checked

theorem rawFrame04Block0005_adjacent_checked : adjacentBlockCheck (getRawFrame 4) targetLengths[4]! (getNormalizedTarget 4) (familyProgram 4) rawFrame04Block0005=true := by decide +kernel
theorem rawFrame04Block0005_checked : blockCheck (getRawFrame 4) targetLengths[4]! (getNormalizedTarget 4) rawFrame04Block0005=true := adjacent_block_sound 4 (by decide) rawFrame04Block0005 rawFrame04Block0005_adjacent_checked
theorem rawFrame04Block0005_size_checked : (rawFrame04Block0005.size==256)=true := by decide +kernel
theorem rawFrame04Block0005_boundary_checked : decide (rawFrame04Block0004[rawFrame04Block0004.size-1]!.singletonWord < rawFrame04Block0005[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame04Block0005_checked

theorem rawFrame04Block0006_adjacent_checked : adjacentBlockCheck (getRawFrame 4) targetLengths[4]! (getNormalizedTarget 4) (familyProgram 4) rawFrame04Block0006=true := by decide +kernel
theorem rawFrame04Block0006_checked : blockCheck (getRawFrame 4) targetLengths[4]! (getNormalizedTarget 4) rawFrame04Block0006=true := adjacent_block_sound 4 (by decide) rawFrame04Block0006 rawFrame04Block0006_adjacent_checked
theorem rawFrame04Block0006_size_checked : (rawFrame04Block0006.size==256)=true := by decide +kernel
theorem rawFrame04Block0006_boundary_checked : decide (rawFrame04Block0005[rawFrame04Block0005.size-1]!.singletonWord < rawFrame04Block0006[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame04Block0006_checked

theorem rawFrame04Block0007_adjacent_checked : adjacentBlockCheck (getRawFrame 4) targetLengths[4]! (getNormalizedTarget 4) (familyProgram 4) rawFrame04Block0007=true := by decide +kernel
theorem rawFrame04Block0007_checked : blockCheck (getRawFrame 4) targetLengths[4]! (getNormalizedTarget 4) rawFrame04Block0007=true := adjacent_block_sound 4 (by decide) rawFrame04Block0007 rawFrame04Block0007_adjacent_checked
theorem rawFrame04Block0007_size_checked : (rawFrame04Block0007.size==256)=true := by decide +kernel
theorem rawFrame04Block0007_boundary_checked : decide (rawFrame04Block0006[rawFrame04Block0006.size-1]!.singletonWord < rawFrame04Block0007[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame04Block0007_checked

theorem rawFrame04Block0008_adjacent_checked : adjacentBlockCheck (getRawFrame 4) targetLengths[4]! (getNormalizedTarget 4) (familyProgram 4) rawFrame04Block0008=true := by decide +kernel
theorem rawFrame04Block0008_checked : blockCheck (getRawFrame 4) targetLengths[4]! (getNormalizedTarget 4) rawFrame04Block0008=true := adjacent_block_sound 4 (by decide) rawFrame04Block0008 rawFrame04Block0008_adjacent_checked
theorem rawFrame04Block0008_size_checked : (rawFrame04Block0008.size==256)=true := by decide +kernel
theorem rawFrame04Block0008_boundary_checked : decide (rawFrame04Block0007[rawFrame04Block0007.size-1]!.singletonWord < rawFrame04Block0008[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame04Block0008_checked

theorem rawFrame04Block0009_adjacent_checked : adjacentBlockCheck (getRawFrame 4) targetLengths[4]! (getNormalizedTarget 4) (familyProgram 4) rawFrame04Block0009=true := by decide +kernel
theorem rawFrame04Block0009_checked : blockCheck (getRawFrame 4) targetLengths[4]! (getNormalizedTarget 4) rawFrame04Block0009=true := adjacent_block_sound 4 (by decide) rawFrame04Block0009 rawFrame04Block0009_adjacent_checked
theorem rawFrame04Block0009_size_checked : (rawFrame04Block0009.size==256)=true := by decide +kernel
theorem rawFrame04Block0009_boundary_checked : decide (rawFrame04Block0008[rawFrame04Block0008.size-1]!.singletonWord < rawFrame04Block0009[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame04Block0009_checked

theorem rawFrame04Block0010_adjacent_checked : adjacentBlockCheck (getRawFrame 4) targetLengths[4]! (getNormalizedTarget 4) (familyProgram 4) rawFrame04Block0010=true := by decide +kernel
theorem rawFrame04Block0010_checked : blockCheck (getRawFrame 4) targetLengths[4]! (getNormalizedTarget 4) rawFrame04Block0010=true := adjacent_block_sound 4 (by decide) rawFrame04Block0010 rawFrame04Block0010_adjacent_checked
theorem rawFrame04Block0010_size_checked : (rawFrame04Block0010.size==256)=true := by decide +kernel
theorem rawFrame04Block0010_boundary_checked : decide (rawFrame04Block0009[rawFrame04Block0009.size-1]!.singletonWord < rawFrame04Block0010[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame04Block0010_checked

theorem rawFrame04Block0011_adjacent_checked : adjacentBlockCheck (getRawFrame 4) targetLengths[4]! (getNormalizedTarget 4) (familyProgram 4) rawFrame04Block0011=true := by decide +kernel
theorem rawFrame04Block0011_checked : blockCheck (getRawFrame 4) targetLengths[4]! (getNormalizedTarget 4) rawFrame04Block0011=true := adjacent_block_sound 4 (by decide) rawFrame04Block0011 rawFrame04Block0011_adjacent_checked
theorem rawFrame04Block0011_size_checked : (rawFrame04Block0011.size==256)=true := by decide +kernel
theorem rawFrame04Block0011_boundary_checked : decide (rawFrame04Block0010[rawFrame04Block0010.size-1]!.singletonWord < rawFrame04Block0011[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame04Block0011_checked

theorem rawFrame04Block0012_adjacent_checked : adjacentBlockCheck (getRawFrame 4) targetLengths[4]! (getNormalizedTarget 4) (familyProgram 4) rawFrame04Block0012=true := by decide +kernel
theorem rawFrame04Block0012_checked : blockCheck (getRawFrame 4) targetLengths[4]! (getNormalizedTarget 4) rawFrame04Block0012=true := adjacent_block_sound 4 (by decide) rawFrame04Block0012 rawFrame04Block0012_adjacent_checked
theorem rawFrame04Block0012_size_checked : (rawFrame04Block0012.size==256)=true := by decide +kernel
theorem rawFrame04Block0012_boundary_checked : decide (rawFrame04Block0011[rawFrame04Block0011.size-1]!.singletonWord < rawFrame04Block0012[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame04Block0012_checked

theorem rawFrame04Block0013_adjacent_checked : adjacentBlockCheck (getRawFrame 4) targetLengths[4]! (getNormalizedTarget 4) (familyProgram 4) rawFrame04Block0013=true := by decide +kernel
theorem rawFrame04Block0013_checked : blockCheck (getRawFrame 4) targetLengths[4]! (getNormalizedTarget 4) rawFrame04Block0013=true := adjacent_block_sound 4 (by decide) rawFrame04Block0013 rawFrame04Block0013_adjacent_checked
theorem rawFrame04Block0013_size_checked : (rawFrame04Block0013.size==256)=true := by decide +kernel
theorem rawFrame04Block0013_boundary_checked : decide (rawFrame04Block0012[rawFrame04Block0012.size-1]!.singletonWord < rawFrame04Block0013[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame04Block0013_checked

theorem rawFrame04Block0014_adjacent_checked : adjacentBlockCheck (getRawFrame 4) targetLengths[4]! (getNormalizedTarget 4) (familyProgram 4) rawFrame04Block0014=true := by decide +kernel
theorem rawFrame04Block0014_checked : blockCheck (getRawFrame 4) targetLengths[4]! (getNormalizedTarget 4) rawFrame04Block0014=true := adjacent_block_sound 4 (by decide) rawFrame04Block0014 rawFrame04Block0014_adjacent_checked
theorem rawFrame04Block0014_size_checked : (rawFrame04Block0014.size==256)=true := by decide +kernel
theorem rawFrame04Block0014_boundary_checked : decide (rawFrame04Block0013[rawFrame04Block0013.size-1]!.singletonWord < rawFrame04Block0014[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame04Block0014_checked

theorem rawFrame04Block0015_adjacent_checked : adjacentBlockCheck (getRawFrame 4) targetLengths[4]! (getNormalizedTarget 4) (familyProgram 4) rawFrame04Block0015=true := by decide +kernel
theorem rawFrame04Block0015_checked : blockCheck (getRawFrame 4) targetLengths[4]! (getNormalizedTarget 4) rawFrame04Block0015=true := adjacent_block_sound 4 (by decide) rawFrame04Block0015 rawFrame04Block0015_adjacent_checked
theorem rawFrame04Block0015_size_checked : (rawFrame04Block0015.size==256)=true := by decide +kernel
theorem rawFrame04Block0015_boundary_checked : decide (rawFrame04Block0014[rawFrame04Block0014.size-1]!.singletonWord < rawFrame04Block0015[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame04Block0015_checked

theorem rawFrame04Block0016_adjacent_checked : adjacentBlockCheck (getRawFrame 4) targetLengths[4]! (getNormalizedTarget 4) (familyProgram 4) rawFrame04Block0016=true := by decide +kernel
theorem rawFrame04Block0016_checked : blockCheck (getRawFrame 4) targetLengths[4]! (getNormalizedTarget 4) rawFrame04Block0016=true := adjacent_block_sound 4 (by decide) rawFrame04Block0016 rawFrame04Block0016_adjacent_checked
theorem rawFrame04Block0016_size_checked : (rawFrame04Block0016.size==256)=true := by decide +kernel
theorem rawFrame04Block0016_boundary_checked : decide (rawFrame04Block0015[rawFrame04Block0015.size-1]!.singletonWord < rawFrame04Block0016[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame04Block0016_checked

theorem rawFrame04Block0017_adjacent_checked : adjacentBlockCheck (getRawFrame 4) targetLengths[4]! (getNormalizedTarget 4) (familyProgram 4) rawFrame04Block0017=true := by decide +kernel
theorem rawFrame04Block0017_checked : blockCheck (getRawFrame 4) targetLengths[4]! (getNormalizedTarget 4) rawFrame04Block0017=true := adjacent_block_sound 4 (by decide) rawFrame04Block0017 rawFrame04Block0017_adjacent_checked
theorem rawFrame04Block0017_size_checked : (rawFrame04Block0017.size==256)=true := by decide +kernel
theorem rawFrame04Block0017_boundary_checked : decide (rawFrame04Block0016[rawFrame04Block0016.size-1]!.singletonWord < rawFrame04Block0017[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame04Block0017_checked

theorem rawFrame04Block0018_adjacent_checked : adjacentBlockCheck (getRawFrame 4) targetLengths[4]! (getNormalizedTarget 4) (familyProgram 4) rawFrame04Block0018=true := by decide +kernel
theorem rawFrame04Block0018_checked : blockCheck (getRawFrame 4) targetLengths[4]! (getNormalizedTarget 4) rawFrame04Block0018=true := adjacent_block_sound 4 (by decide) rawFrame04Block0018 rawFrame04Block0018_adjacent_checked
theorem rawFrame04Block0018_size_checked : (rawFrame04Block0018.size==237)=true := by decide +kernel
theorem rawFrame04Block0018_boundary_checked : decide (rawFrame04Block0017[rawFrame04Block0017.size-1]!.singletonWord < rawFrame04Block0018[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame04Block0018_checked

end TanukiP62.RawSyndromeCover.CertificateData
