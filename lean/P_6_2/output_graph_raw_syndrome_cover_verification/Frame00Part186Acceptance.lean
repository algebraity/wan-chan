import P_6_2.output_graph_raw_syndrome_cover_verification.Frame00Part186
import P_6_2.output_graph_raw_syndrome_cover_verification.Frames
import P_6_2.output_graph_raw_syndrome_cover_verification.NormalizedTargets
import P_6_2.output_graph_raw_syndrome_cover_verification.Checks
import P_6_2.output_graph_raw_syndrome_cover_verification.AdjacentListEvaluation
import P_6_2.output_graph_raw_syndrome_cover_verification.Frame00Part185
namespace TanukiP62.RawSyndromeCover.CertificateData
open CoordinateSwapEvaluation
set_option maxHeartbeats 0
set_option maxRecDepth 100000

theorem rawFrame00Block5952_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block5952=true := by decide +kernel
theorem rawFrame00Block5952_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block5952=true := adjacent_block_sound 0 (by decide) rawFrame00Block5952 rawFrame00Block5952_adjacent_checked
theorem rawFrame00Block5952_size_checked : (rawFrame00Block5952.size==256)=true := by decide +kernel
theorem rawFrame00Block5952_boundary_checked : decide (rawFrame00Block5951[rawFrame00Block5951.size-1]!.singletonWord < rawFrame00Block5952[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block5952_checked

theorem rawFrame00Block5953_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block5953=true := by decide +kernel
theorem rawFrame00Block5953_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block5953=true := adjacent_block_sound 0 (by decide) rawFrame00Block5953 rawFrame00Block5953_adjacent_checked
theorem rawFrame00Block5953_size_checked : (rawFrame00Block5953.size==256)=true := by decide +kernel
theorem rawFrame00Block5953_boundary_checked : decide (rawFrame00Block5952[rawFrame00Block5952.size-1]!.singletonWord < rawFrame00Block5953[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block5953_checked

theorem rawFrame00Block5954_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block5954=true := by decide +kernel
theorem rawFrame00Block5954_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block5954=true := adjacent_block_sound 0 (by decide) rawFrame00Block5954 rawFrame00Block5954_adjacent_checked
theorem rawFrame00Block5954_size_checked : (rawFrame00Block5954.size==256)=true := by decide +kernel
theorem rawFrame00Block5954_boundary_checked : decide (rawFrame00Block5953[rawFrame00Block5953.size-1]!.singletonWord < rawFrame00Block5954[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block5954_checked

theorem rawFrame00Block5955_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block5955=true := by decide +kernel
theorem rawFrame00Block5955_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block5955=true := adjacent_block_sound 0 (by decide) rawFrame00Block5955 rawFrame00Block5955_adjacent_checked
theorem rawFrame00Block5955_size_checked : (rawFrame00Block5955.size==256)=true := by decide +kernel
theorem rawFrame00Block5955_boundary_checked : decide (rawFrame00Block5954[rawFrame00Block5954.size-1]!.singletonWord < rawFrame00Block5955[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block5955_checked

theorem rawFrame00Block5956_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block5956=true := by decide +kernel
theorem rawFrame00Block5956_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block5956=true := adjacent_block_sound 0 (by decide) rawFrame00Block5956 rawFrame00Block5956_adjacent_checked
theorem rawFrame00Block5956_size_checked : (rawFrame00Block5956.size==256)=true := by decide +kernel
theorem rawFrame00Block5956_boundary_checked : decide (rawFrame00Block5955[rawFrame00Block5955.size-1]!.singletonWord < rawFrame00Block5956[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block5956_checked

theorem rawFrame00Block5957_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block5957=true := by decide +kernel
theorem rawFrame00Block5957_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block5957=true := adjacent_block_sound 0 (by decide) rawFrame00Block5957 rawFrame00Block5957_adjacent_checked
theorem rawFrame00Block5957_size_checked : (rawFrame00Block5957.size==256)=true := by decide +kernel
theorem rawFrame00Block5957_boundary_checked : decide (rawFrame00Block5956[rawFrame00Block5956.size-1]!.singletonWord < rawFrame00Block5957[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block5957_checked

theorem rawFrame00Block5958_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block5958=true := by decide +kernel
theorem rawFrame00Block5958_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block5958=true := adjacent_block_sound 0 (by decide) rawFrame00Block5958 rawFrame00Block5958_adjacent_checked
theorem rawFrame00Block5958_size_checked : (rawFrame00Block5958.size==256)=true := by decide +kernel
theorem rawFrame00Block5958_boundary_checked : decide (rawFrame00Block5957[rawFrame00Block5957.size-1]!.singletonWord < rawFrame00Block5958[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block5958_checked

theorem rawFrame00Block5959_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block5959=true := by decide +kernel
theorem rawFrame00Block5959_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block5959=true := adjacent_block_sound 0 (by decide) rawFrame00Block5959 rawFrame00Block5959_adjacent_checked
theorem rawFrame00Block5959_size_checked : (rawFrame00Block5959.size==256)=true := by decide +kernel
theorem rawFrame00Block5959_boundary_checked : decide (rawFrame00Block5958[rawFrame00Block5958.size-1]!.singletonWord < rawFrame00Block5959[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block5959_checked

theorem rawFrame00Block5960_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block5960=true := by decide +kernel
theorem rawFrame00Block5960_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block5960=true := adjacent_block_sound 0 (by decide) rawFrame00Block5960 rawFrame00Block5960_adjacent_checked
theorem rawFrame00Block5960_size_checked : (rawFrame00Block5960.size==256)=true := by decide +kernel
theorem rawFrame00Block5960_boundary_checked : decide (rawFrame00Block5959[rawFrame00Block5959.size-1]!.singletonWord < rawFrame00Block5960[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block5960_checked

theorem rawFrame00Block5961_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block5961=true := by decide +kernel
theorem rawFrame00Block5961_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block5961=true := adjacent_block_sound 0 (by decide) rawFrame00Block5961 rawFrame00Block5961_adjacent_checked
theorem rawFrame00Block5961_size_checked : (rawFrame00Block5961.size==256)=true := by decide +kernel
theorem rawFrame00Block5961_boundary_checked : decide (rawFrame00Block5960[rawFrame00Block5960.size-1]!.singletonWord < rawFrame00Block5961[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block5961_checked

theorem rawFrame00Block5962_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block5962=true := by decide +kernel
theorem rawFrame00Block5962_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block5962=true := adjacent_block_sound 0 (by decide) rawFrame00Block5962 rawFrame00Block5962_adjacent_checked
theorem rawFrame00Block5962_size_checked : (rawFrame00Block5962.size==256)=true := by decide +kernel
theorem rawFrame00Block5962_boundary_checked : decide (rawFrame00Block5961[rawFrame00Block5961.size-1]!.singletonWord < rawFrame00Block5962[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block5962_checked

theorem rawFrame00Block5963_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block5963=true := by decide +kernel
theorem rawFrame00Block5963_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block5963=true := adjacent_block_sound 0 (by decide) rawFrame00Block5963 rawFrame00Block5963_adjacent_checked
theorem rawFrame00Block5963_size_checked : (rawFrame00Block5963.size==256)=true := by decide +kernel
theorem rawFrame00Block5963_boundary_checked : decide (rawFrame00Block5962[rawFrame00Block5962.size-1]!.singletonWord < rawFrame00Block5963[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block5963_checked

theorem rawFrame00Block5964_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block5964=true := by decide +kernel
theorem rawFrame00Block5964_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block5964=true := adjacent_block_sound 0 (by decide) rawFrame00Block5964 rawFrame00Block5964_adjacent_checked
theorem rawFrame00Block5964_size_checked : (rawFrame00Block5964.size==256)=true := by decide +kernel
theorem rawFrame00Block5964_boundary_checked : decide (rawFrame00Block5963[rawFrame00Block5963.size-1]!.singletonWord < rawFrame00Block5964[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block5964_checked

theorem rawFrame00Block5965_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block5965=true := by decide +kernel
theorem rawFrame00Block5965_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block5965=true := adjacent_block_sound 0 (by decide) rawFrame00Block5965 rawFrame00Block5965_adjacent_checked
theorem rawFrame00Block5965_size_checked : (rawFrame00Block5965.size==256)=true := by decide +kernel
theorem rawFrame00Block5965_boundary_checked : decide (rawFrame00Block5964[rawFrame00Block5964.size-1]!.singletonWord < rawFrame00Block5965[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block5965_checked

theorem rawFrame00Block5966_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block5966=true := by decide +kernel
theorem rawFrame00Block5966_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block5966=true := adjacent_block_sound 0 (by decide) rawFrame00Block5966 rawFrame00Block5966_adjacent_checked
theorem rawFrame00Block5966_size_checked : (rawFrame00Block5966.size==256)=true := by decide +kernel
theorem rawFrame00Block5966_boundary_checked : decide (rawFrame00Block5965[rawFrame00Block5965.size-1]!.singletonWord < rawFrame00Block5966[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block5966_checked

theorem rawFrame00Block5967_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block5967=true := by decide +kernel
theorem rawFrame00Block5967_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block5967=true := adjacent_block_sound 0 (by decide) rawFrame00Block5967 rawFrame00Block5967_adjacent_checked
theorem rawFrame00Block5967_size_checked : (rawFrame00Block5967.size==256)=true := by decide +kernel
theorem rawFrame00Block5967_boundary_checked : decide (rawFrame00Block5966[rawFrame00Block5966.size-1]!.singletonWord < rawFrame00Block5967[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block5967_checked

theorem rawFrame00Block5968_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block5968=true := by decide +kernel
theorem rawFrame00Block5968_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block5968=true := adjacent_block_sound 0 (by decide) rawFrame00Block5968 rawFrame00Block5968_adjacent_checked
theorem rawFrame00Block5968_size_checked : (rawFrame00Block5968.size==256)=true := by decide +kernel
theorem rawFrame00Block5968_boundary_checked : decide (rawFrame00Block5967[rawFrame00Block5967.size-1]!.singletonWord < rawFrame00Block5968[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block5968_checked

theorem rawFrame00Block5969_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block5969=true := by decide +kernel
theorem rawFrame00Block5969_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block5969=true := adjacent_block_sound 0 (by decide) rawFrame00Block5969 rawFrame00Block5969_adjacent_checked
theorem rawFrame00Block5969_size_checked : (rawFrame00Block5969.size==256)=true := by decide +kernel
theorem rawFrame00Block5969_boundary_checked : decide (rawFrame00Block5968[rawFrame00Block5968.size-1]!.singletonWord < rawFrame00Block5969[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block5969_checked

theorem rawFrame00Block5970_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block5970=true := by decide +kernel
theorem rawFrame00Block5970_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block5970=true := adjacent_block_sound 0 (by decide) rawFrame00Block5970 rawFrame00Block5970_adjacent_checked
theorem rawFrame00Block5970_size_checked : (rawFrame00Block5970.size==256)=true := by decide +kernel
theorem rawFrame00Block5970_boundary_checked : decide (rawFrame00Block5969[rawFrame00Block5969.size-1]!.singletonWord < rawFrame00Block5970[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block5970_checked

theorem rawFrame00Block5971_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block5971=true := by decide +kernel
theorem rawFrame00Block5971_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block5971=true := adjacent_block_sound 0 (by decide) rawFrame00Block5971 rawFrame00Block5971_adjacent_checked
theorem rawFrame00Block5971_size_checked : (rawFrame00Block5971.size==256)=true := by decide +kernel
theorem rawFrame00Block5971_boundary_checked : decide (rawFrame00Block5970[rawFrame00Block5970.size-1]!.singletonWord < rawFrame00Block5971[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block5971_checked

theorem rawFrame00Block5972_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block5972=true := by decide +kernel
theorem rawFrame00Block5972_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block5972=true := adjacent_block_sound 0 (by decide) rawFrame00Block5972 rawFrame00Block5972_adjacent_checked
theorem rawFrame00Block5972_size_checked : (rawFrame00Block5972.size==256)=true := by decide +kernel
theorem rawFrame00Block5972_boundary_checked : decide (rawFrame00Block5971[rawFrame00Block5971.size-1]!.singletonWord < rawFrame00Block5972[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block5972_checked

theorem rawFrame00Block5973_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block5973=true := by decide +kernel
theorem rawFrame00Block5973_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block5973=true := adjacent_block_sound 0 (by decide) rawFrame00Block5973 rawFrame00Block5973_adjacent_checked
theorem rawFrame00Block5973_size_checked : (rawFrame00Block5973.size==256)=true := by decide +kernel
theorem rawFrame00Block5973_boundary_checked : decide (rawFrame00Block5972[rawFrame00Block5972.size-1]!.singletonWord < rawFrame00Block5973[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block5973_checked

theorem rawFrame00Block5974_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block5974=true := by decide +kernel
theorem rawFrame00Block5974_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block5974=true := adjacent_block_sound 0 (by decide) rawFrame00Block5974 rawFrame00Block5974_adjacent_checked
theorem rawFrame00Block5974_size_checked : (rawFrame00Block5974.size==256)=true := by decide +kernel
theorem rawFrame00Block5974_boundary_checked : decide (rawFrame00Block5973[rawFrame00Block5973.size-1]!.singletonWord < rawFrame00Block5974[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block5974_checked

theorem rawFrame00Block5975_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block5975=true := by decide +kernel
theorem rawFrame00Block5975_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block5975=true := adjacent_block_sound 0 (by decide) rawFrame00Block5975 rawFrame00Block5975_adjacent_checked
theorem rawFrame00Block5975_size_checked : (rawFrame00Block5975.size==256)=true := by decide +kernel
theorem rawFrame00Block5975_boundary_checked : decide (rawFrame00Block5974[rawFrame00Block5974.size-1]!.singletonWord < rawFrame00Block5975[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block5975_checked

theorem rawFrame00Block5976_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block5976=true := by decide +kernel
theorem rawFrame00Block5976_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block5976=true := adjacent_block_sound 0 (by decide) rawFrame00Block5976 rawFrame00Block5976_adjacent_checked
theorem rawFrame00Block5976_size_checked : (rawFrame00Block5976.size==256)=true := by decide +kernel
theorem rawFrame00Block5976_boundary_checked : decide (rawFrame00Block5975[rawFrame00Block5975.size-1]!.singletonWord < rawFrame00Block5976[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block5976_checked

theorem rawFrame00Block5977_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block5977=true := by decide +kernel
theorem rawFrame00Block5977_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block5977=true := adjacent_block_sound 0 (by decide) rawFrame00Block5977 rawFrame00Block5977_adjacent_checked
theorem rawFrame00Block5977_size_checked : (rawFrame00Block5977.size==256)=true := by decide +kernel
theorem rawFrame00Block5977_boundary_checked : decide (rawFrame00Block5976[rawFrame00Block5976.size-1]!.singletonWord < rawFrame00Block5977[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block5977_checked

theorem rawFrame00Block5978_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block5978=true := by decide +kernel
theorem rawFrame00Block5978_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block5978=true := adjacent_block_sound 0 (by decide) rawFrame00Block5978 rawFrame00Block5978_adjacent_checked
theorem rawFrame00Block5978_size_checked : (rawFrame00Block5978.size==256)=true := by decide +kernel
theorem rawFrame00Block5978_boundary_checked : decide (rawFrame00Block5977[rawFrame00Block5977.size-1]!.singletonWord < rawFrame00Block5978[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block5978_checked

theorem rawFrame00Block5979_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block5979=true := by decide +kernel
theorem rawFrame00Block5979_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block5979=true := adjacent_block_sound 0 (by decide) rawFrame00Block5979 rawFrame00Block5979_adjacent_checked
theorem rawFrame00Block5979_size_checked : (rawFrame00Block5979.size==256)=true := by decide +kernel
theorem rawFrame00Block5979_boundary_checked : decide (rawFrame00Block5978[rawFrame00Block5978.size-1]!.singletonWord < rawFrame00Block5979[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block5979_checked

theorem rawFrame00Block5980_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block5980=true := by decide +kernel
theorem rawFrame00Block5980_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block5980=true := adjacent_block_sound 0 (by decide) rawFrame00Block5980 rawFrame00Block5980_adjacent_checked
theorem rawFrame00Block5980_size_checked : (rawFrame00Block5980.size==256)=true := by decide +kernel
theorem rawFrame00Block5980_boundary_checked : decide (rawFrame00Block5979[rawFrame00Block5979.size-1]!.singletonWord < rawFrame00Block5980[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block5980_checked

theorem rawFrame00Block5981_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block5981=true := by decide +kernel
theorem rawFrame00Block5981_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block5981=true := adjacent_block_sound 0 (by decide) rawFrame00Block5981 rawFrame00Block5981_adjacent_checked
theorem rawFrame00Block5981_size_checked : (rawFrame00Block5981.size==256)=true := by decide +kernel
theorem rawFrame00Block5981_boundary_checked : decide (rawFrame00Block5980[rawFrame00Block5980.size-1]!.singletonWord < rawFrame00Block5981[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block5981_checked

theorem rawFrame00Block5982_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block5982=true := by decide +kernel
theorem rawFrame00Block5982_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block5982=true := adjacent_block_sound 0 (by decide) rawFrame00Block5982 rawFrame00Block5982_adjacent_checked
theorem rawFrame00Block5982_size_checked : (rawFrame00Block5982.size==256)=true := by decide +kernel
theorem rawFrame00Block5982_boundary_checked : decide (rawFrame00Block5981[rawFrame00Block5981.size-1]!.singletonWord < rawFrame00Block5982[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block5982_checked

theorem rawFrame00Block5983_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block5983=true := by decide +kernel
theorem rawFrame00Block5983_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block5983=true := adjacent_block_sound 0 (by decide) rawFrame00Block5983 rawFrame00Block5983_adjacent_checked
theorem rawFrame00Block5983_size_checked : (rawFrame00Block5983.size==256)=true := by decide +kernel
theorem rawFrame00Block5983_boundary_checked : decide (rawFrame00Block5982[rawFrame00Block5982.size-1]!.singletonWord < rawFrame00Block5983[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block5983_checked

end TanukiP62.RawSyndromeCover.CertificateData
