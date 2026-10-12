import P_6_2.output_graph_raw_syndrome_cover_verification.Frame00Part125
import P_6_2.output_graph_raw_syndrome_cover_verification.Frames
import P_6_2.output_graph_raw_syndrome_cover_verification.NormalizedTargets
import P_6_2.output_graph_raw_syndrome_cover_verification.Checks
import P_6_2.output_graph_raw_syndrome_cover_verification.AdjacentListEvaluation
import P_6_2.output_graph_raw_syndrome_cover_verification.Frame00Part124
namespace TanukiP62.RawSyndromeCover.CertificateData
open CoordinateSwapEvaluation
set_option maxHeartbeats 0
set_option maxRecDepth 100000

theorem rawFrame00Block4000_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block4000=true := by decide +kernel
theorem rawFrame00Block4000_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block4000=true := adjacent_block_sound 0 (by decide) rawFrame00Block4000 rawFrame00Block4000_adjacent_checked
theorem rawFrame00Block4000_size_checked : (rawFrame00Block4000.size==256)=true := by decide +kernel
theorem rawFrame00Block4000_boundary_checked : decide (rawFrame00Block3999[rawFrame00Block3999.size-1]!.singletonWord < rawFrame00Block4000[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block4000_checked

theorem rawFrame00Block4001_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block4001=true := by decide +kernel
theorem rawFrame00Block4001_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block4001=true := adjacent_block_sound 0 (by decide) rawFrame00Block4001 rawFrame00Block4001_adjacent_checked
theorem rawFrame00Block4001_size_checked : (rawFrame00Block4001.size==256)=true := by decide +kernel
theorem rawFrame00Block4001_boundary_checked : decide (rawFrame00Block4000[rawFrame00Block4000.size-1]!.singletonWord < rawFrame00Block4001[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block4001_checked

theorem rawFrame00Block4002_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block4002=true := by decide +kernel
theorem rawFrame00Block4002_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block4002=true := adjacent_block_sound 0 (by decide) rawFrame00Block4002 rawFrame00Block4002_adjacent_checked
theorem rawFrame00Block4002_size_checked : (rawFrame00Block4002.size==256)=true := by decide +kernel
theorem rawFrame00Block4002_boundary_checked : decide (rawFrame00Block4001[rawFrame00Block4001.size-1]!.singletonWord < rawFrame00Block4002[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block4002_checked

theorem rawFrame00Block4003_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block4003=true := by decide +kernel
theorem rawFrame00Block4003_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block4003=true := adjacent_block_sound 0 (by decide) rawFrame00Block4003 rawFrame00Block4003_adjacent_checked
theorem rawFrame00Block4003_size_checked : (rawFrame00Block4003.size==256)=true := by decide +kernel
theorem rawFrame00Block4003_boundary_checked : decide (rawFrame00Block4002[rawFrame00Block4002.size-1]!.singletonWord < rawFrame00Block4003[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block4003_checked

theorem rawFrame00Block4004_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block4004=true := by decide +kernel
theorem rawFrame00Block4004_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block4004=true := adjacent_block_sound 0 (by decide) rawFrame00Block4004 rawFrame00Block4004_adjacent_checked
theorem rawFrame00Block4004_size_checked : (rawFrame00Block4004.size==256)=true := by decide +kernel
theorem rawFrame00Block4004_boundary_checked : decide (rawFrame00Block4003[rawFrame00Block4003.size-1]!.singletonWord < rawFrame00Block4004[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block4004_checked

theorem rawFrame00Block4005_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block4005=true := by decide +kernel
theorem rawFrame00Block4005_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block4005=true := adjacent_block_sound 0 (by decide) rawFrame00Block4005 rawFrame00Block4005_adjacent_checked
theorem rawFrame00Block4005_size_checked : (rawFrame00Block4005.size==256)=true := by decide +kernel
theorem rawFrame00Block4005_boundary_checked : decide (rawFrame00Block4004[rawFrame00Block4004.size-1]!.singletonWord < rawFrame00Block4005[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block4005_checked

theorem rawFrame00Block4006_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block4006=true := by decide +kernel
theorem rawFrame00Block4006_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block4006=true := adjacent_block_sound 0 (by decide) rawFrame00Block4006 rawFrame00Block4006_adjacent_checked
theorem rawFrame00Block4006_size_checked : (rawFrame00Block4006.size==256)=true := by decide +kernel
theorem rawFrame00Block4006_boundary_checked : decide (rawFrame00Block4005[rawFrame00Block4005.size-1]!.singletonWord < rawFrame00Block4006[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block4006_checked

theorem rawFrame00Block4007_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block4007=true := by decide +kernel
theorem rawFrame00Block4007_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block4007=true := adjacent_block_sound 0 (by decide) rawFrame00Block4007 rawFrame00Block4007_adjacent_checked
theorem rawFrame00Block4007_size_checked : (rawFrame00Block4007.size==256)=true := by decide +kernel
theorem rawFrame00Block4007_boundary_checked : decide (rawFrame00Block4006[rawFrame00Block4006.size-1]!.singletonWord < rawFrame00Block4007[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block4007_checked

theorem rawFrame00Block4008_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block4008=true := by decide +kernel
theorem rawFrame00Block4008_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block4008=true := adjacent_block_sound 0 (by decide) rawFrame00Block4008 rawFrame00Block4008_adjacent_checked
theorem rawFrame00Block4008_size_checked : (rawFrame00Block4008.size==256)=true := by decide +kernel
theorem rawFrame00Block4008_boundary_checked : decide (rawFrame00Block4007[rawFrame00Block4007.size-1]!.singletonWord < rawFrame00Block4008[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block4008_checked

theorem rawFrame00Block4009_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block4009=true := by decide +kernel
theorem rawFrame00Block4009_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block4009=true := adjacent_block_sound 0 (by decide) rawFrame00Block4009 rawFrame00Block4009_adjacent_checked
theorem rawFrame00Block4009_size_checked : (rawFrame00Block4009.size==256)=true := by decide +kernel
theorem rawFrame00Block4009_boundary_checked : decide (rawFrame00Block4008[rawFrame00Block4008.size-1]!.singletonWord < rawFrame00Block4009[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block4009_checked

theorem rawFrame00Block4010_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block4010=true := by decide +kernel
theorem rawFrame00Block4010_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block4010=true := adjacent_block_sound 0 (by decide) rawFrame00Block4010 rawFrame00Block4010_adjacent_checked
theorem rawFrame00Block4010_size_checked : (rawFrame00Block4010.size==256)=true := by decide +kernel
theorem rawFrame00Block4010_boundary_checked : decide (rawFrame00Block4009[rawFrame00Block4009.size-1]!.singletonWord < rawFrame00Block4010[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block4010_checked

theorem rawFrame00Block4011_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block4011=true := by decide +kernel
theorem rawFrame00Block4011_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block4011=true := adjacent_block_sound 0 (by decide) rawFrame00Block4011 rawFrame00Block4011_adjacent_checked
theorem rawFrame00Block4011_size_checked : (rawFrame00Block4011.size==256)=true := by decide +kernel
theorem rawFrame00Block4011_boundary_checked : decide (rawFrame00Block4010[rawFrame00Block4010.size-1]!.singletonWord < rawFrame00Block4011[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block4011_checked

theorem rawFrame00Block4012_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block4012=true := by decide +kernel
theorem rawFrame00Block4012_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block4012=true := adjacent_block_sound 0 (by decide) rawFrame00Block4012 rawFrame00Block4012_adjacent_checked
theorem rawFrame00Block4012_size_checked : (rawFrame00Block4012.size==256)=true := by decide +kernel
theorem rawFrame00Block4012_boundary_checked : decide (rawFrame00Block4011[rawFrame00Block4011.size-1]!.singletonWord < rawFrame00Block4012[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block4012_checked

theorem rawFrame00Block4013_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block4013=true := by decide +kernel
theorem rawFrame00Block4013_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block4013=true := adjacent_block_sound 0 (by decide) rawFrame00Block4013 rawFrame00Block4013_adjacent_checked
theorem rawFrame00Block4013_size_checked : (rawFrame00Block4013.size==256)=true := by decide +kernel
theorem rawFrame00Block4013_boundary_checked : decide (rawFrame00Block4012[rawFrame00Block4012.size-1]!.singletonWord < rawFrame00Block4013[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block4013_checked

theorem rawFrame00Block4014_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block4014=true := by decide +kernel
theorem rawFrame00Block4014_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block4014=true := adjacent_block_sound 0 (by decide) rawFrame00Block4014 rawFrame00Block4014_adjacent_checked
theorem rawFrame00Block4014_size_checked : (rawFrame00Block4014.size==256)=true := by decide +kernel
theorem rawFrame00Block4014_boundary_checked : decide (rawFrame00Block4013[rawFrame00Block4013.size-1]!.singletonWord < rawFrame00Block4014[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block4014_checked

theorem rawFrame00Block4015_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block4015=true := by decide +kernel
theorem rawFrame00Block4015_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block4015=true := adjacent_block_sound 0 (by decide) rawFrame00Block4015 rawFrame00Block4015_adjacent_checked
theorem rawFrame00Block4015_size_checked : (rawFrame00Block4015.size==256)=true := by decide +kernel
theorem rawFrame00Block4015_boundary_checked : decide (rawFrame00Block4014[rawFrame00Block4014.size-1]!.singletonWord < rawFrame00Block4015[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block4015_checked

theorem rawFrame00Block4016_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block4016=true := by decide +kernel
theorem rawFrame00Block4016_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block4016=true := adjacent_block_sound 0 (by decide) rawFrame00Block4016 rawFrame00Block4016_adjacent_checked
theorem rawFrame00Block4016_size_checked : (rawFrame00Block4016.size==256)=true := by decide +kernel
theorem rawFrame00Block4016_boundary_checked : decide (rawFrame00Block4015[rawFrame00Block4015.size-1]!.singletonWord < rawFrame00Block4016[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block4016_checked

theorem rawFrame00Block4017_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block4017=true := by decide +kernel
theorem rawFrame00Block4017_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block4017=true := adjacent_block_sound 0 (by decide) rawFrame00Block4017 rawFrame00Block4017_adjacent_checked
theorem rawFrame00Block4017_size_checked : (rawFrame00Block4017.size==256)=true := by decide +kernel
theorem rawFrame00Block4017_boundary_checked : decide (rawFrame00Block4016[rawFrame00Block4016.size-1]!.singletonWord < rawFrame00Block4017[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block4017_checked

theorem rawFrame00Block4018_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block4018=true := by decide +kernel
theorem rawFrame00Block4018_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block4018=true := adjacent_block_sound 0 (by decide) rawFrame00Block4018 rawFrame00Block4018_adjacent_checked
theorem rawFrame00Block4018_size_checked : (rawFrame00Block4018.size==256)=true := by decide +kernel
theorem rawFrame00Block4018_boundary_checked : decide (rawFrame00Block4017[rawFrame00Block4017.size-1]!.singletonWord < rawFrame00Block4018[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block4018_checked

theorem rawFrame00Block4019_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block4019=true := by decide +kernel
theorem rawFrame00Block4019_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block4019=true := adjacent_block_sound 0 (by decide) rawFrame00Block4019 rawFrame00Block4019_adjacent_checked
theorem rawFrame00Block4019_size_checked : (rawFrame00Block4019.size==256)=true := by decide +kernel
theorem rawFrame00Block4019_boundary_checked : decide (rawFrame00Block4018[rawFrame00Block4018.size-1]!.singletonWord < rawFrame00Block4019[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block4019_checked

theorem rawFrame00Block4020_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block4020=true := by decide +kernel
theorem rawFrame00Block4020_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block4020=true := adjacent_block_sound 0 (by decide) rawFrame00Block4020 rawFrame00Block4020_adjacent_checked
theorem rawFrame00Block4020_size_checked : (rawFrame00Block4020.size==256)=true := by decide +kernel
theorem rawFrame00Block4020_boundary_checked : decide (rawFrame00Block4019[rawFrame00Block4019.size-1]!.singletonWord < rawFrame00Block4020[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block4020_checked

theorem rawFrame00Block4021_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block4021=true := by decide +kernel
theorem rawFrame00Block4021_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block4021=true := adjacent_block_sound 0 (by decide) rawFrame00Block4021 rawFrame00Block4021_adjacent_checked
theorem rawFrame00Block4021_size_checked : (rawFrame00Block4021.size==256)=true := by decide +kernel
theorem rawFrame00Block4021_boundary_checked : decide (rawFrame00Block4020[rawFrame00Block4020.size-1]!.singletonWord < rawFrame00Block4021[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block4021_checked

theorem rawFrame00Block4022_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block4022=true := by decide +kernel
theorem rawFrame00Block4022_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block4022=true := adjacent_block_sound 0 (by decide) rawFrame00Block4022 rawFrame00Block4022_adjacent_checked
theorem rawFrame00Block4022_size_checked : (rawFrame00Block4022.size==256)=true := by decide +kernel
theorem rawFrame00Block4022_boundary_checked : decide (rawFrame00Block4021[rawFrame00Block4021.size-1]!.singletonWord < rawFrame00Block4022[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block4022_checked

theorem rawFrame00Block4023_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block4023=true := by decide +kernel
theorem rawFrame00Block4023_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block4023=true := adjacent_block_sound 0 (by decide) rawFrame00Block4023 rawFrame00Block4023_adjacent_checked
theorem rawFrame00Block4023_size_checked : (rawFrame00Block4023.size==256)=true := by decide +kernel
theorem rawFrame00Block4023_boundary_checked : decide (rawFrame00Block4022[rawFrame00Block4022.size-1]!.singletonWord < rawFrame00Block4023[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block4023_checked

theorem rawFrame00Block4024_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block4024=true := by decide +kernel
theorem rawFrame00Block4024_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block4024=true := adjacent_block_sound 0 (by decide) rawFrame00Block4024 rawFrame00Block4024_adjacent_checked
theorem rawFrame00Block4024_size_checked : (rawFrame00Block4024.size==256)=true := by decide +kernel
theorem rawFrame00Block4024_boundary_checked : decide (rawFrame00Block4023[rawFrame00Block4023.size-1]!.singletonWord < rawFrame00Block4024[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block4024_checked

theorem rawFrame00Block4025_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block4025=true := by decide +kernel
theorem rawFrame00Block4025_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block4025=true := adjacent_block_sound 0 (by decide) rawFrame00Block4025 rawFrame00Block4025_adjacent_checked
theorem rawFrame00Block4025_size_checked : (rawFrame00Block4025.size==256)=true := by decide +kernel
theorem rawFrame00Block4025_boundary_checked : decide (rawFrame00Block4024[rawFrame00Block4024.size-1]!.singletonWord < rawFrame00Block4025[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block4025_checked

theorem rawFrame00Block4026_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block4026=true := by decide +kernel
theorem rawFrame00Block4026_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block4026=true := adjacent_block_sound 0 (by decide) rawFrame00Block4026 rawFrame00Block4026_adjacent_checked
theorem rawFrame00Block4026_size_checked : (rawFrame00Block4026.size==256)=true := by decide +kernel
theorem rawFrame00Block4026_boundary_checked : decide (rawFrame00Block4025[rawFrame00Block4025.size-1]!.singletonWord < rawFrame00Block4026[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block4026_checked

theorem rawFrame00Block4027_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block4027=true := by decide +kernel
theorem rawFrame00Block4027_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block4027=true := adjacent_block_sound 0 (by decide) rawFrame00Block4027 rawFrame00Block4027_adjacent_checked
theorem rawFrame00Block4027_size_checked : (rawFrame00Block4027.size==256)=true := by decide +kernel
theorem rawFrame00Block4027_boundary_checked : decide (rawFrame00Block4026[rawFrame00Block4026.size-1]!.singletonWord < rawFrame00Block4027[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block4027_checked

theorem rawFrame00Block4028_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block4028=true := by decide +kernel
theorem rawFrame00Block4028_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block4028=true := adjacent_block_sound 0 (by decide) rawFrame00Block4028 rawFrame00Block4028_adjacent_checked
theorem rawFrame00Block4028_size_checked : (rawFrame00Block4028.size==256)=true := by decide +kernel
theorem rawFrame00Block4028_boundary_checked : decide (rawFrame00Block4027[rawFrame00Block4027.size-1]!.singletonWord < rawFrame00Block4028[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block4028_checked

theorem rawFrame00Block4029_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block4029=true := by decide +kernel
theorem rawFrame00Block4029_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block4029=true := adjacent_block_sound 0 (by decide) rawFrame00Block4029 rawFrame00Block4029_adjacent_checked
theorem rawFrame00Block4029_size_checked : (rawFrame00Block4029.size==256)=true := by decide +kernel
theorem rawFrame00Block4029_boundary_checked : decide (rawFrame00Block4028[rawFrame00Block4028.size-1]!.singletonWord < rawFrame00Block4029[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block4029_checked

theorem rawFrame00Block4030_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block4030=true := by decide +kernel
theorem rawFrame00Block4030_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block4030=true := adjacent_block_sound 0 (by decide) rawFrame00Block4030 rawFrame00Block4030_adjacent_checked
theorem rawFrame00Block4030_size_checked : (rawFrame00Block4030.size==256)=true := by decide +kernel
theorem rawFrame00Block4030_boundary_checked : decide (rawFrame00Block4029[rawFrame00Block4029.size-1]!.singletonWord < rawFrame00Block4030[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block4030_checked

theorem rawFrame00Block4031_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block4031=true := by decide +kernel
theorem rawFrame00Block4031_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block4031=true := adjacent_block_sound 0 (by decide) rawFrame00Block4031 rawFrame00Block4031_adjacent_checked
theorem rawFrame00Block4031_size_checked : (rawFrame00Block4031.size==256)=true := by decide +kernel
theorem rawFrame00Block4031_boundary_checked : decide (rawFrame00Block4030[rawFrame00Block4030.size-1]!.singletonWord < rawFrame00Block4031[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block4031_checked

end TanukiP62.RawSyndromeCover.CertificateData
