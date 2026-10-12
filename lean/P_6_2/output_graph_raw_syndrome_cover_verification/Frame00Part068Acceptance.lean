import P_6_2.output_graph_raw_syndrome_cover_verification.Frame00Part068
import P_6_2.output_graph_raw_syndrome_cover_verification.Frames
import P_6_2.output_graph_raw_syndrome_cover_verification.NormalizedTargets
import P_6_2.output_graph_raw_syndrome_cover_verification.Checks
import P_6_2.output_graph_raw_syndrome_cover_verification.AdjacentListEvaluation
import P_6_2.output_graph_raw_syndrome_cover_verification.Frame00Part067
namespace TanukiP62.RawSyndromeCover.CertificateData
open CoordinateSwapEvaluation
set_option maxHeartbeats 0
set_option maxRecDepth 100000

theorem rawFrame00Block2176_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block2176=true := by decide +kernel
theorem rawFrame00Block2176_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block2176=true := adjacent_block_sound 0 (by decide) rawFrame00Block2176 rawFrame00Block2176_adjacent_checked
theorem rawFrame00Block2176_size_checked : (rawFrame00Block2176.size==256)=true := by decide +kernel
theorem rawFrame00Block2176_boundary_checked : decide (rawFrame00Block2175[rawFrame00Block2175.size-1]!.singletonWord < rawFrame00Block2176[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block2176_checked

theorem rawFrame00Block2177_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block2177=true := by decide +kernel
theorem rawFrame00Block2177_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block2177=true := adjacent_block_sound 0 (by decide) rawFrame00Block2177 rawFrame00Block2177_adjacent_checked
theorem rawFrame00Block2177_size_checked : (rawFrame00Block2177.size==256)=true := by decide +kernel
theorem rawFrame00Block2177_boundary_checked : decide (rawFrame00Block2176[rawFrame00Block2176.size-1]!.singletonWord < rawFrame00Block2177[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block2177_checked

theorem rawFrame00Block2178_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block2178=true := by decide +kernel
theorem rawFrame00Block2178_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block2178=true := adjacent_block_sound 0 (by decide) rawFrame00Block2178 rawFrame00Block2178_adjacent_checked
theorem rawFrame00Block2178_size_checked : (rawFrame00Block2178.size==256)=true := by decide +kernel
theorem rawFrame00Block2178_boundary_checked : decide (rawFrame00Block2177[rawFrame00Block2177.size-1]!.singletonWord < rawFrame00Block2178[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block2178_checked

theorem rawFrame00Block2179_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block2179=true := by decide +kernel
theorem rawFrame00Block2179_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block2179=true := adjacent_block_sound 0 (by decide) rawFrame00Block2179 rawFrame00Block2179_adjacent_checked
theorem rawFrame00Block2179_size_checked : (rawFrame00Block2179.size==256)=true := by decide +kernel
theorem rawFrame00Block2179_boundary_checked : decide (rawFrame00Block2178[rawFrame00Block2178.size-1]!.singletonWord < rawFrame00Block2179[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block2179_checked

theorem rawFrame00Block2180_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block2180=true := by decide +kernel
theorem rawFrame00Block2180_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block2180=true := adjacent_block_sound 0 (by decide) rawFrame00Block2180 rawFrame00Block2180_adjacent_checked
theorem rawFrame00Block2180_size_checked : (rawFrame00Block2180.size==256)=true := by decide +kernel
theorem rawFrame00Block2180_boundary_checked : decide (rawFrame00Block2179[rawFrame00Block2179.size-1]!.singletonWord < rawFrame00Block2180[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block2180_checked

theorem rawFrame00Block2181_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block2181=true := by decide +kernel
theorem rawFrame00Block2181_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block2181=true := adjacent_block_sound 0 (by decide) rawFrame00Block2181 rawFrame00Block2181_adjacent_checked
theorem rawFrame00Block2181_size_checked : (rawFrame00Block2181.size==256)=true := by decide +kernel
theorem rawFrame00Block2181_boundary_checked : decide (rawFrame00Block2180[rawFrame00Block2180.size-1]!.singletonWord < rawFrame00Block2181[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block2181_checked

theorem rawFrame00Block2182_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block2182=true := by decide +kernel
theorem rawFrame00Block2182_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block2182=true := adjacent_block_sound 0 (by decide) rawFrame00Block2182 rawFrame00Block2182_adjacent_checked
theorem rawFrame00Block2182_size_checked : (rawFrame00Block2182.size==256)=true := by decide +kernel
theorem rawFrame00Block2182_boundary_checked : decide (rawFrame00Block2181[rawFrame00Block2181.size-1]!.singletonWord < rawFrame00Block2182[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block2182_checked

theorem rawFrame00Block2183_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block2183=true := by decide +kernel
theorem rawFrame00Block2183_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block2183=true := adjacent_block_sound 0 (by decide) rawFrame00Block2183 rawFrame00Block2183_adjacent_checked
theorem rawFrame00Block2183_size_checked : (rawFrame00Block2183.size==256)=true := by decide +kernel
theorem rawFrame00Block2183_boundary_checked : decide (rawFrame00Block2182[rawFrame00Block2182.size-1]!.singletonWord < rawFrame00Block2183[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block2183_checked

theorem rawFrame00Block2184_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block2184=true := by decide +kernel
theorem rawFrame00Block2184_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block2184=true := adjacent_block_sound 0 (by decide) rawFrame00Block2184 rawFrame00Block2184_adjacent_checked
theorem rawFrame00Block2184_size_checked : (rawFrame00Block2184.size==256)=true := by decide +kernel
theorem rawFrame00Block2184_boundary_checked : decide (rawFrame00Block2183[rawFrame00Block2183.size-1]!.singletonWord < rawFrame00Block2184[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block2184_checked

theorem rawFrame00Block2185_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block2185=true := by decide +kernel
theorem rawFrame00Block2185_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block2185=true := adjacent_block_sound 0 (by decide) rawFrame00Block2185 rawFrame00Block2185_adjacent_checked
theorem rawFrame00Block2185_size_checked : (rawFrame00Block2185.size==256)=true := by decide +kernel
theorem rawFrame00Block2185_boundary_checked : decide (rawFrame00Block2184[rawFrame00Block2184.size-1]!.singletonWord < rawFrame00Block2185[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block2185_checked

theorem rawFrame00Block2186_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block2186=true := by decide +kernel
theorem rawFrame00Block2186_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block2186=true := adjacent_block_sound 0 (by decide) rawFrame00Block2186 rawFrame00Block2186_adjacent_checked
theorem rawFrame00Block2186_size_checked : (rawFrame00Block2186.size==256)=true := by decide +kernel
theorem rawFrame00Block2186_boundary_checked : decide (rawFrame00Block2185[rawFrame00Block2185.size-1]!.singletonWord < rawFrame00Block2186[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block2186_checked

theorem rawFrame00Block2187_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block2187=true := by decide +kernel
theorem rawFrame00Block2187_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block2187=true := adjacent_block_sound 0 (by decide) rawFrame00Block2187 rawFrame00Block2187_adjacent_checked
theorem rawFrame00Block2187_size_checked : (rawFrame00Block2187.size==256)=true := by decide +kernel
theorem rawFrame00Block2187_boundary_checked : decide (rawFrame00Block2186[rawFrame00Block2186.size-1]!.singletonWord < rawFrame00Block2187[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block2187_checked

theorem rawFrame00Block2188_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block2188=true := by decide +kernel
theorem rawFrame00Block2188_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block2188=true := adjacent_block_sound 0 (by decide) rawFrame00Block2188 rawFrame00Block2188_adjacent_checked
theorem rawFrame00Block2188_size_checked : (rawFrame00Block2188.size==256)=true := by decide +kernel
theorem rawFrame00Block2188_boundary_checked : decide (rawFrame00Block2187[rawFrame00Block2187.size-1]!.singletonWord < rawFrame00Block2188[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block2188_checked

theorem rawFrame00Block2189_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block2189=true := by decide +kernel
theorem rawFrame00Block2189_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block2189=true := adjacent_block_sound 0 (by decide) rawFrame00Block2189 rawFrame00Block2189_adjacent_checked
theorem rawFrame00Block2189_size_checked : (rawFrame00Block2189.size==256)=true := by decide +kernel
theorem rawFrame00Block2189_boundary_checked : decide (rawFrame00Block2188[rawFrame00Block2188.size-1]!.singletonWord < rawFrame00Block2189[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block2189_checked

theorem rawFrame00Block2190_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block2190=true := by decide +kernel
theorem rawFrame00Block2190_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block2190=true := adjacent_block_sound 0 (by decide) rawFrame00Block2190 rawFrame00Block2190_adjacent_checked
theorem rawFrame00Block2190_size_checked : (rawFrame00Block2190.size==256)=true := by decide +kernel
theorem rawFrame00Block2190_boundary_checked : decide (rawFrame00Block2189[rawFrame00Block2189.size-1]!.singletonWord < rawFrame00Block2190[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block2190_checked

theorem rawFrame00Block2191_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block2191=true := by decide +kernel
theorem rawFrame00Block2191_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block2191=true := adjacent_block_sound 0 (by decide) rawFrame00Block2191 rawFrame00Block2191_adjacent_checked
theorem rawFrame00Block2191_size_checked : (rawFrame00Block2191.size==256)=true := by decide +kernel
theorem rawFrame00Block2191_boundary_checked : decide (rawFrame00Block2190[rawFrame00Block2190.size-1]!.singletonWord < rawFrame00Block2191[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block2191_checked

theorem rawFrame00Block2192_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block2192=true := by decide +kernel
theorem rawFrame00Block2192_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block2192=true := adjacent_block_sound 0 (by decide) rawFrame00Block2192 rawFrame00Block2192_adjacent_checked
theorem rawFrame00Block2192_size_checked : (rawFrame00Block2192.size==256)=true := by decide +kernel
theorem rawFrame00Block2192_boundary_checked : decide (rawFrame00Block2191[rawFrame00Block2191.size-1]!.singletonWord < rawFrame00Block2192[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block2192_checked

theorem rawFrame00Block2193_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block2193=true := by decide +kernel
theorem rawFrame00Block2193_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block2193=true := adjacent_block_sound 0 (by decide) rawFrame00Block2193 rawFrame00Block2193_adjacent_checked
theorem rawFrame00Block2193_size_checked : (rawFrame00Block2193.size==256)=true := by decide +kernel
theorem rawFrame00Block2193_boundary_checked : decide (rawFrame00Block2192[rawFrame00Block2192.size-1]!.singletonWord < rawFrame00Block2193[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block2193_checked

theorem rawFrame00Block2194_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block2194=true := by decide +kernel
theorem rawFrame00Block2194_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block2194=true := adjacent_block_sound 0 (by decide) rawFrame00Block2194 rawFrame00Block2194_adjacent_checked
theorem rawFrame00Block2194_size_checked : (rawFrame00Block2194.size==256)=true := by decide +kernel
theorem rawFrame00Block2194_boundary_checked : decide (rawFrame00Block2193[rawFrame00Block2193.size-1]!.singletonWord < rawFrame00Block2194[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block2194_checked

theorem rawFrame00Block2195_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block2195=true := by decide +kernel
theorem rawFrame00Block2195_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block2195=true := adjacent_block_sound 0 (by decide) rawFrame00Block2195 rawFrame00Block2195_adjacent_checked
theorem rawFrame00Block2195_size_checked : (rawFrame00Block2195.size==256)=true := by decide +kernel
theorem rawFrame00Block2195_boundary_checked : decide (rawFrame00Block2194[rawFrame00Block2194.size-1]!.singletonWord < rawFrame00Block2195[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block2195_checked

theorem rawFrame00Block2196_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block2196=true := by decide +kernel
theorem rawFrame00Block2196_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block2196=true := adjacent_block_sound 0 (by decide) rawFrame00Block2196 rawFrame00Block2196_adjacent_checked
theorem rawFrame00Block2196_size_checked : (rawFrame00Block2196.size==256)=true := by decide +kernel
theorem rawFrame00Block2196_boundary_checked : decide (rawFrame00Block2195[rawFrame00Block2195.size-1]!.singletonWord < rawFrame00Block2196[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block2196_checked

theorem rawFrame00Block2197_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block2197=true := by decide +kernel
theorem rawFrame00Block2197_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block2197=true := adjacent_block_sound 0 (by decide) rawFrame00Block2197 rawFrame00Block2197_adjacent_checked
theorem rawFrame00Block2197_size_checked : (rawFrame00Block2197.size==256)=true := by decide +kernel
theorem rawFrame00Block2197_boundary_checked : decide (rawFrame00Block2196[rawFrame00Block2196.size-1]!.singletonWord < rawFrame00Block2197[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block2197_checked

theorem rawFrame00Block2198_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block2198=true := by decide +kernel
theorem rawFrame00Block2198_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block2198=true := adjacent_block_sound 0 (by decide) rawFrame00Block2198 rawFrame00Block2198_adjacent_checked
theorem rawFrame00Block2198_size_checked : (rawFrame00Block2198.size==256)=true := by decide +kernel
theorem rawFrame00Block2198_boundary_checked : decide (rawFrame00Block2197[rawFrame00Block2197.size-1]!.singletonWord < rawFrame00Block2198[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block2198_checked

theorem rawFrame00Block2199_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block2199=true := by decide +kernel
theorem rawFrame00Block2199_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block2199=true := adjacent_block_sound 0 (by decide) rawFrame00Block2199 rawFrame00Block2199_adjacent_checked
theorem rawFrame00Block2199_size_checked : (rawFrame00Block2199.size==256)=true := by decide +kernel
theorem rawFrame00Block2199_boundary_checked : decide (rawFrame00Block2198[rawFrame00Block2198.size-1]!.singletonWord < rawFrame00Block2199[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block2199_checked

theorem rawFrame00Block2200_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block2200=true := by decide +kernel
theorem rawFrame00Block2200_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block2200=true := adjacent_block_sound 0 (by decide) rawFrame00Block2200 rawFrame00Block2200_adjacent_checked
theorem rawFrame00Block2200_size_checked : (rawFrame00Block2200.size==256)=true := by decide +kernel
theorem rawFrame00Block2200_boundary_checked : decide (rawFrame00Block2199[rawFrame00Block2199.size-1]!.singletonWord < rawFrame00Block2200[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block2200_checked

theorem rawFrame00Block2201_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block2201=true := by decide +kernel
theorem rawFrame00Block2201_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block2201=true := adjacent_block_sound 0 (by decide) rawFrame00Block2201 rawFrame00Block2201_adjacent_checked
theorem rawFrame00Block2201_size_checked : (rawFrame00Block2201.size==256)=true := by decide +kernel
theorem rawFrame00Block2201_boundary_checked : decide (rawFrame00Block2200[rawFrame00Block2200.size-1]!.singletonWord < rawFrame00Block2201[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block2201_checked

theorem rawFrame00Block2202_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block2202=true := by decide +kernel
theorem rawFrame00Block2202_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block2202=true := adjacent_block_sound 0 (by decide) rawFrame00Block2202 rawFrame00Block2202_adjacent_checked
theorem rawFrame00Block2202_size_checked : (rawFrame00Block2202.size==256)=true := by decide +kernel
theorem rawFrame00Block2202_boundary_checked : decide (rawFrame00Block2201[rawFrame00Block2201.size-1]!.singletonWord < rawFrame00Block2202[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block2202_checked

theorem rawFrame00Block2203_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block2203=true := by decide +kernel
theorem rawFrame00Block2203_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block2203=true := adjacent_block_sound 0 (by decide) rawFrame00Block2203 rawFrame00Block2203_adjacent_checked
theorem rawFrame00Block2203_size_checked : (rawFrame00Block2203.size==256)=true := by decide +kernel
theorem rawFrame00Block2203_boundary_checked : decide (rawFrame00Block2202[rawFrame00Block2202.size-1]!.singletonWord < rawFrame00Block2203[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block2203_checked

theorem rawFrame00Block2204_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block2204=true := by decide +kernel
theorem rawFrame00Block2204_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block2204=true := adjacent_block_sound 0 (by decide) rawFrame00Block2204 rawFrame00Block2204_adjacent_checked
theorem rawFrame00Block2204_size_checked : (rawFrame00Block2204.size==256)=true := by decide +kernel
theorem rawFrame00Block2204_boundary_checked : decide (rawFrame00Block2203[rawFrame00Block2203.size-1]!.singletonWord < rawFrame00Block2204[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block2204_checked

theorem rawFrame00Block2205_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block2205=true := by decide +kernel
theorem rawFrame00Block2205_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block2205=true := adjacent_block_sound 0 (by decide) rawFrame00Block2205 rawFrame00Block2205_adjacent_checked
theorem rawFrame00Block2205_size_checked : (rawFrame00Block2205.size==256)=true := by decide +kernel
theorem rawFrame00Block2205_boundary_checked : decide (rawFrame00Block2204[rawFrame00Block2204.size-1]!.singletonWord < rawFrame00Block2205[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block2205_checked

theorem rawFrame00Block2206_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block2206=true := by decide +kernel
theorem rawFrame00Block2206_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block2206=true := adjacent_block_sound 0 (by decide) rawFrame00Block2206 rawFrame00Block2206_adjacent_checked
theorem rawFrame00Block2206_size_checked : (rawFrame00Block2206.size==256)=true := by decide +kernel
theorem rawFrame00Block2206_boundary_checked : decide (rawFrame00Block2205[rawFrame00Block2205.size-1]!.singletonWord < rawFrame00Block2206[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block2206_checked

theorem rawFrame00Block2207_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block2207=true := by decide +kernel
theorem rawFrame00Block2207_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block2207=true := adjacent_block_sound 0 (by decide) rawFrame00Block2207 rawFrame00Block2207_adjacent_checked
theorem rawFrame00Block2207_size_checked : (rawFrame00Block2207.size==256)=true := by decide +kernel
theorem rawFrame00Block2207_boundary_checked : decide (rawFrame00Block2206[rawFrame00Block2206.size-1]!.singletonWord < rawFrame00Block2207[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block2207_checked

end TanukiP62.RawSyndromeCover.CertificateData
