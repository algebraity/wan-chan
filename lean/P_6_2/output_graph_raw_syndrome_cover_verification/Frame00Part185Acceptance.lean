import P_6_2.output_graph_raw_syndrome_cover_verification.Frame00Part185
import P_6_2.output_graph_raw_syndrome_cover_verification.Frames
import P_6_2.output_graph_raw_syndrome_cover_verification.NormalizedTargets
import P_6_2.output_graph_raw_syndrome_cover_verification.Checks
import P_6_2.output_graph_raw_syndrome_cover_verification.AdjacentListEvaluation
import P_6_2.output_graph_raw_syndrome_cover_verification.Frame00Part184
namespace TanukiP62.RawSyndromeCover.CertificateData
open CoordinateSwapEvaluation
set_option maxHeartbeats 0
set_option maxRecDepth 100000

theorem rawFrame00Block5920_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block5920=true := by decide +kernel
theorem rawFrame00Block5920_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block5920=true := adjacent_block_sound 0 (by decide) rawFrame00Block5920 rawFrame00Block5920_adjacent_checked
theorem rawFrame00Block5920_size_checked : (rawFrame00Block5920.size==256)=true := by decide +kernel
theorem rawFrame00Block5920_boundary_checked : decide (rawFrame00Block5919[rawFrame00Block5919.size-1]!.singletonWord < rawFrame00Block5920[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block5920_checked

theorem rawFrame00Block5921_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block5921=true := by decide +kernel
theorem rawFrame00Block5921_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block5921=true := adjacent_block_sound 0 (by decide) rawFrame00Block5921 rawFrame00Block5921_adjacent_checked
theorem rawFrame00Block5921_size_checked : (rawFrame00Block5921.size==256)=true := by decide +kernel
theorem rawFrame00Block5921_boundary_checked : decide (rawFrame00Block5920[rawFrame00Block5920.size-1]!.singletonWord < rawFrame00Block5921[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block5921_checked

theorem rawFrame00Block5922_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block5922=true := by decide +kernel
theorem rawFrame00Block5922_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block5922=true := adjacent_block_sound 0 (by decide) rawFrame00Block5922 rawFrame00Block5922_adjacent_checked
theorem rawFrame00Block5922_size_checked : (rawFrame00Block5922.size==256)=true := by decide +kernel
theorem rawFrame00Block5922_boundary_checked : decide (rawFrame00Block5921[rawFrame00Block5921.size-1]!.singletonWord < rawFrame00Block5922[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block5922_checked

theorem rawFrame00Block5923_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block5923=true := by decide +kernel
theorem rawFrame00Block5923_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block5923=true := adjacent_block_sound 0 (by decide) rawFrame00Block5923 rawFrame00Block5923_adjacent_checked
theorem rawFrame00Block5923_size_checked : (rawFrame00Block5923.size==256)=true := by decide +kernel
theorem rawFrame00Block5923_boundary_checked : decide (rawFrame00Block5922[rawFrame00Block5922.size-1]!.singletonWord < rawFrame00Block5923[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block5923_checked

theorem rawFrame00Block5924_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block5924=true := by decide +kernel
theorem rawFrame00Block5924_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block5924=true := adjacent_block_sound 0 (by decide) rawFrame00Block5924 rawFrame00Block5924_adjacent_checked
theorem rawFrame00Block5924_size_checked : (rawFrame00Block5924.size==256)=true := by decide +kernel
theorem rawFrame00Block5924_boundary_checked : decide (rawFrame00Block5923[rawFrame00Block5923.size-1]!.singletonWord < rawFrame00Block5924[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block5924_checked

theorem rawFrame00Block5925_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block5925=true := by decide +kernel
theorem rawFrame00Block5925_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block5925=true := adjacent_block_sound 0 (by decide) rawFrame00Block5925 rawFrame00Block5925_adjacent_checked
theorem rawFrame00Block5925_size_checked : (rawFrame00Block5925.size==256)=true := by decide +kernel
theorem rawFrame00Block5925_boundary_checked : decide (rawFrame00Block5924[rawFrame00Block5924.size-1]!.singletonWord < rawFrame00Block5925[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block5925_checked

theorem rawFrame00Block5926_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block5926=true := by decide +kernel
theorem rawFrame00Block5926_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block5926=true := adjacent_block_sound 0 (by decide) rawFrame00Block5926 rawFrame00Block5926_adjacent_checked
theorem rawFrame00Block5926_size_checked : (rawFrame00Block5926.size==256)=true := by decide +kernel
theorem rawFrame00Block5926_boundary_checked : decide (rawFrame00Block5925[rawFrame00Block5925.size-1]!.singletonWord < rawFrame00Block5926[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block5926_checked

theorem rawFrame00Block5927_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block5927=true := by decide +kernel
theorem rawFrame00Block5927_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block5927=true := adjacent_block_sound 0 (by decide) rawFrame00Block5927 rawFrame00Block5927_adjacent_checked
theorem rawFrame00Block5927_size_checked : (rawFrame00Block5927.size==256)=true := by decide +kernel
theorem rawFrame00Block5927_boundary_checked : decide (rawFrame00Block5926[rawFrame00Block5926.size-1]!.singletonWord < rawFrame00Block5927[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block5927_checked

theorem rawFrame00Block5928_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block5928=true := by decide +kernel
theorem rawFrame00Block5928_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block5928=true := adjacent_block_sound 0 (by decide) rawFrame00Block5928 rawFrame00Block5928_adjacent_checked
theorem rawFrame00Block5928_size_checked : (rawFrame00Block5928.size==256)=true := by decide +kernel
theorem rawFrame00Block5928_boundary_checked : decide (rawFrame00Block5927[rawFrame00Block5927.size-1]!.singletonWord < rawFrame00Block5928[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block5928_checked

theorem rawFrame00Block5929_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block5929=true := by decide +kernel
theorem rawFrame00Block5929_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block5929=true := adjacent_block_sound 0 (by decide) rawFrame00Block5929 rawFrame00Block5929_adjacent_checked
theorem rawFrame00Block5929_size_checked : (rawFrame00Block5929.size==256)=true := by decide +kernel
theorem rawFrame00Block5929_boundary_checked : decide (rawFrame00Block5928[rawFrame00Block5928.size-1]!.singletonWord < rawFrame00Block5929[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block5929_checked

theorem rawFrame00Block5930_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block5930=true := by decide +kernel
theorem rawFrame00Block5930_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block5930=true := adjacent_block_sound 0 (by decide) rawFrame00Block5930 rawFrame00Block5930_adjacent_checked
theorem rawFrame00Block5930_size_checked : (rawFrame00Block5930.size==256)=true := by decide +kernel
theorem rawFrame00Block5930_boundary_checked : decide (rawFrame00Block5929[rawFrame00Block5929.size-1]!.singletonWord < rawFrame00Block5930[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block5930_checked

theorem rawFrame00Block5931_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block5931=true := by decide +kernel
theorem rawFrame00Block5931_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block5931=true := adjacent_block_sound 0 (by decide) rawFrame00Block5931 rawFrame00Block5931_adjacent_checked
theorem rawFrame00Block5931_size_checked : (rawFrame00Block5931.size==256)=true := by decide +kernel
theorem rawFrame00Block5931_boundary_checked : decide (rawFrame00Block5930[rawFrame00Block5930.size-1]!.singletonWord < rawFrame00Block5931[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block5931_checked

theorem rawFrame00Block5932_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block5932=true := by decide +kernel
theorem rawFrame00Block5932_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block5932=true := adjacent_block_sound 0 (by decide) rawFrame00Block5932 rawFrame00Block5932_adjacent_checked
theorem rawFrame00Block5932_size_checked : (rawFrame00Block5932.size==256)=true := by decide +kernel
theorem rawFrame00Block5932_boundary_checked : decide (rawFrame00Block5931[rawFrame00Block5931.size-1]!.singletonWord < rawFrame00Block5932[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block5932_checked

theorem rawFrame00Block5933_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block5933=true := by decide +kernel
theorem rawFrame00Block5933_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block5933=true := adjacent_block_sound 0 (by decide) rawFrame00Block5933 rawFrame00Block5933_adjacent_checked
theorem rawFrame00Block5933_size_checked : (rawFrame00Block5933.size==256)=true := by decide +kernel
theorem rawFrame00Block5933_boundary_checked : decide (rawFrame00Block5932[rawFrame00Block5932.size-1]!.singletonWord < rawFrame00Block5933[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block5933_checked

theorem rawFrame00Block5934_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block5934=true := by decide +kernel
theorem rawFrame00Block5934_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block5934=true := adjacent_block_sound 0 (by decide) rawFrame00Block5934 rawFrame00Block5934_adjacent_checked
theorem rawFrame00Block5934_size_checked : (rawFrame00Block5934.size==256)=true := by decide +kernel
theorem rawFrame00Block5934_boundary_checked : decide (rawFrame00Block5933[rawFrame00Block5933.size-1]!.singletonWord < rawFrame00Block5934[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block5934_checked

theorem rawFrame00Block5935_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block5935=true := by decide +kernel
theorem rawFrame00Block5935_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block5935=true := adjacent_block_sound 0 (by decide) rawFrame00Block5935 rawFrame00Block5935_adjacent_checked
theorem rawFrame00Block5935_size_checked : (rawFrame00Block5935.size==256)=true := by decide +kernel
theorem rawFrame00Block5935_boundary_checked : decide (rawFrame00Block5934[rawFrame00Block5934.size-1]!.singletonWord < rawFrame00Block5935[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block5935_checked

theorem rawFrame00Block5936_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block5936=true := by decide +kernel
theorem rawFrame00Block5936_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block5936=true := adjacent_block_sound 0 (by decide) rawFrame00Block5936 rawFrame00Block5936_adjacent_checked
theorem rawFrame00Block5936_size_checked : (rawFrame00Block5936.size==256)=true := by decide +kernel
theorem rawFrame00Block5936_boundary_checked : decide (rawFrame00Block5935[rawFrame00Block5935.size-1]!.singletonWord < rawFrame00Block5936[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block5936_checked

theorem rawFrame00Block5937_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block5937=true := by decide +kernel
theorem rawFrame00Block5937_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block5937=true := adjacent_block_sound 0 (by decide) rawFrame00Block5937 rawFrame00Block5937_adjacent_checked
theorem rawFrame00Block5937_size_checked : (rawFrame00Block5937.size==256)=true := by decide +kernel
theorem rawFrame00Block5937_boundary_checked : decide (rawFrame00Block5936[rawFrame00Block5936.size-1]!.singletonWord < rawFrame00Block5937[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block5937_checked

theorem rawFrame00Block5938_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block5938=true := by decide +kernel
theorem rawFrame00Block5938_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block5938=true := adjacent_block_sound 0 (by decide) rawFrame00Block5938 rawFrame00Block5938_adjacent_checked
theorem rawFrame00Block5938_size_checked : (rawFrame00Block5938.size==256)=true := by decide +kernel
theorem rawFrame00Block5938_boundary_checked : decide (rawFrame00Block5937[rawFrame00Block5937.size-1]!.singletonWord < rawFrame00Block5938[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block5938_checked

theorem rawFrame00Block5939_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block5939=true := by decide +kernel
theorem rawFrame00Block5939_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block5939=true := adjacent_block_sound 0 (by decide) rawFrame00Block5939 rawFrame00Block5939_adjacent_checked
theorem rawFrame00Block5939_size_checked : (rawFrame00Block5939.size==256)=true := by decide +kernel
theorem rawFrame00Block5939_boundary_checked : decide (rawFrame00Block5938[rawFrame00Block5938.size-1]!.singletonWord < rawFrame00Block5939[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block5939_checked

theorem rawFrame00Block5940_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block5940=true := by decide +kernel
theorem rawFrame00Block5940_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block5940=true := adjacent_block_sound 0 (by decide) rawFrame00Block5940 rawFrame00Block5940_adjacent_checked
theorem rawFrame00Block5940_size_checked : (rawFrame00Block5940.size==256)=true := by decide +kernel
theorem rawFrame00Block5940_boundary_checked : decide (rawFrame00Block5939[rawFrame00Block5939.size-1]!.singletonWord < rawFrame00Block5940[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block5940_checked

theorem rawFrame00Block5941_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block5941=true := by decide +kernel
theorem rawFrame00Block5941_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block5941=true := adjacent_block_sound 0 (by decide) rawFrame00Block5941 rawFrame00Block5941_adjacent_checked
theorem rawFrame00Block5941_size_checked : (rawFrame00Block5941.size==256)=true := by decide +kernel
theorem rawFrame00Block5941_boundary_checked : decide (rawFrame00Block5940[rawFrame00Block5940.size-1]!.singletonWord < rawFrame00Block5941[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block5941_checked

theorem rawFrame00Block5942_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block5942=true := by decide +kernel
theorem rawFrame00Block5942_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block5942=true := adjacent_block_sound 0 (by decide) rawFrame00Block5942 rawFrame00Block5942_adjacent_checked
theorem rawFrame00Block5942_size_checked : (rawFrame00Block5942.size==256)=true := by decide +kernel
theorem rawFrame00Block5942_boundary_checked : decide (rawFrame00Block5941[rawFrame00Block5941.size-1]!.singletonWord < rawFrame00Block5942[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block5942_checked

theorem rawFrame00Block5943_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block5943=true := by decide +kernel
theorem rawFrame00Block5943_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block5943=true := adjacent_block_sound 0 (by decide) rawFrame00Block5943 rawFrame00Block5943_adjacent_checked
theorem rawFrame00Block5943_size_checked : (rawFrame00Block5943.size==256)=true := by decide +kernel
theorem rawFrame00Block5943_boundary_checked : decide (rawFrame00Block5942[rawFrame00Block5942.size-1]!.singletonWord < rawFrame00Block5943[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block5943_checked

theorem rawFrame00Block5944_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block5944=true := by decide +kernel
theorem rawFrame00Block5944_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block5944=true := adjacent_block_sound 0 (by decide) rawFrame00Block5944 rawFrame00Block5944_adjacent_checked
theorem rawFrame00Block5944_size_checked : (rawFrame00Block5944.size==256)=true := by decide +kernel
theorem rawFrame00Block5944_boundary_checked : decide (rawFrame00Block5943[rawFrame00Block5943.size-1]!.singletonWord < rawFrame00Block5944[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block5944_checked

theorem rawFrame00Block5945_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block5945=true := by decide +kernel
theorem rawFrame00Block5945_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block5945=true := adjacent_block_sound 0 (by decide) rawFrame00Block5945 rawFrame00Block5945_adjacent_checked
theorem rawFrame00Block5945_size_checked : (rawFrame00Block5945.size==256)=true := by decide +kernel
theorem rawFrame00Block5945_boundary_checked : decide (rawFrame00Block5944[rawFrame00Block5944.size-1]!.singletonWord < rawFrame00Block5945[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block5945_checked

theorem rawFrame00Block5946_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block5946=true := by decide +kernel
theorem rawFrame00Block5946_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block5946=true := adjacent_block_sound 0 (by decide) rawFrame00Block5946 rawFrame00Block5946_adjacent_checked
theorem rawFrame00Block5946_size_checked : (rawFrame00Block5946.size==256)=true := by decide +kernel
theorem rawFrame00Block5946_boundary_checked : decide (rawFrame00Block5945[rawFrame00Block5945.size-1]!.singletonWord < rawFrame00Block5946[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block5946_checked

theorem rawFrame00Block5947_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block5947=true := by decide +kernel
theorem rawFrame00Block5947_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block5947=true := adjacent_block_sound 0 (by decide) rawFrame00Block5947 rawFrame00Block5947_adjacent_checked
theorem rawFrame00Block5947_size_checked : (rawFrame00Block5947.size==256)=true := by decide +kernel
theorem rawFrame00Block5947_boundary_checked : decide (rawFrame00Block5946[rawFrame00Block5946.size-1]!.singletonWord < rawFrame00Block5947[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block5947_checked

theorem rawFrame00Block5948_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block5948=true := by decide +kernel
theorem rawFrame00Block5948_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block5948=true := adjacent_block_sound 0 (by decide) rawFrame00Block5948 rawFrame00Block5948_adjacent_checked
theorem rawFrame00Block5948_size_checked : (rawFrame00Block5948.size==256)=true := by decide +kernel
theorem rawFrame00Block5948_boundary_checked : decide (rawFrame00Block5947[rawFrame00Block5947.size-1]!.singletonWord < rawFrame00Block5948[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block5948_checked

theorem rawFrame00Block5949_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block5949=true := by decide +kernel
theorem rawFrame00Block5949_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block5949=true := adjacent_block_sound 0 (by decide) rawFrame00Block5949 rawFrame00Block5949_adjacent_checked
theorem rawFrame00Block5949_size_checked : (rawFrame00Block5949.size==256)=true := by decide +kernel
theorem rawFrame00Block5949_boundary_checked : decide (rawFrame00Block5948[rawFrame00Block5948.size-1]!.singletonWord < rawFrame00Block5949[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block5949_checked

theorem rawFrame00Block5950_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block5950=true := by decide +kernel
theorem rawFrame00Block5950_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block5950=true := adjacent_block_sound 0 (by decide) rawFrame00Block5950 rawFrame00Block5950_adjacent_checked
theorem rawFrame00Block5950_size_checked : (rawFrame00Block5950.size==256)=true := by decide +kernel
theorem rawFrame00Block5950_boundary_checked : decide (rawFrame00Block5949[rawFrame00Block5949.size-1]!.singletonWord < rawFrame00Block5950[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block5950_checked

theorem rawFrame00Block5951_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block5951=true := by decide +kernel
theorem rawFrame00Block5951_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block5951=true := adjacent_block_sound 0 (by decide) rawFrame00Block5951 rawFrame00Block5951_adjacent_checked
theorem rawFrame00Block5951_size_checked : (rawFrame00Block5951.size==256)=true := by decide +kernel
theorem rawFrame00Block5951_boundary_checked : decide (rawFrame00Block5950[rawFrame00Block5950.size-1]!.singletonWord < rawFrame00Block5951[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block5951_checked

end TanukiP62.RawSyndromeCover.CertificateData
