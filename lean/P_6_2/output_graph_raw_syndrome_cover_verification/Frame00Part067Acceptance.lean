import P_6_2.output_graph_raw_syndrome_cover_verification.Frame00Part067
import P_6_2.output_graph_raw_syndrome_cover_verification.Frames
import P_6_2.output_graph_raw_syndrome_cover_verification.NormalizedTargets
import P_6_2.output_graph_raw_syndrome_cover_verification.Checks
import P_6_2.output_graph_raw_syndrome_cover_verification.AdjacentListEvaluation
import P_6_2.output_graph_raw_syndrome_cover_verification.Frame00Part066
namespace TanukiP62.RawSyndromeCover.CertificateData
open CoordinateSwapEvaluation
set_option maxHeartbeats 0
set_option maxRecDepth 100000

theorem rawFrame00Block2144_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block2144=true := by decide +kernel
theorem rawFrame00Block2144_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block2144=true := adjacent_block_sound 0 (by decide) rawFrame00Block2144 rawFrame00Block2144_adjacent_checked
theorem rawFrame00Block2144_size_checked : (rawFrame00Block2144.size==256)=true := by decide +kernel
theorem rawFrame00Block2144_boundary_checked : decide (rawFrame00Block2143[rawFrame00Block2143.size-1]!.singletonWord < rawFrame00Block2144[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block2144_checked

theorem rawFrame00Block2145_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block2145=true := by decide +kernel
theorem rawFrame00Block2145_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block2145=true := adjacent_block_sound 0 (by decide) rawFrame00Block2145 rawFrame00Block2145_adjacent_checked
theorem rawFrame00Block2145_size_checked : (rawFrame00Block2145.size==256)=true := by decide +kernel
theorem rawFrame00Block2145_boundary_checked : decide (rawFrame00Block2144[rawFrame00Block2144.size-1]!.singletonWord < rawFrame00Block2145[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block2145_checked

theorem rawFrame00Block2146_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block2146=true := by decide +kernel
theorem rawFrame00Block2146_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block2146=true := adjacent_block_sound 0 (by decide) rawFrame00Block2146 rawFrame00Block2146_adjacent_checked
theorem rawFrame00Block2146_size_checked : (rawFrame00Block2146.size==256)=true := by decide +kernel
theorem rawFrame00Block2146_boundary_checked : decide (rawFrame00Block2145[rawFrame00Block2145.size-1]!.singletonWord < rawFrame00Block2146[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block2146_checked

theorem rawFrame00Block2147_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block2147=true := by decide +kernel
theorem rawFrame00Block2147_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block2147=true := adjacent_block_sound 0 (by decide) rawFrame00Block2147 rawFrame00Block2147_adjacent_checked
theorem rawFrame00Block2147_size_checked : (rawFrame00Block2147.size==256)=true := by decide +kernel
theorem rawFrame00Block2147_boundary_checked : decide (rawFrame00Block2146[rawFrame00Block2146.size-1]!.singletonWord < rawFrame00Block2147[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block2147_checked

theorem rawFrame00Block2148_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block2148=true := by decide +kernel
theorem rawFrame00Block2148_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block2148=true := adjacent_block_sound 0 (by decide) rawFrame00Block2148 rawFrame00Block2148_adjacent_checked
theorem rawFrame00Block2148_size_checked : (rawFrame00Block2148.size==256)=true := by decide +kernel
theorem rawFrame00Block2148_boundary_checked : decide (rawFrame00Block2147[rawFrame00Block2147.size-1]!.singletonWord < rawFrame00Block2148[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block2148_checked

theorem rawFrame00Block2149_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block2149=true := by decide +kernel
theorem rawFrame00Block2149_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block2149=true := adjacent_block_sound 0 (by decide) rawFrame00Block2149 rawFrame00Block2149_adjacent_checked
theorem rawFrame00Block2149_size_checked : (rawFrame00Block2149.size==256)=true := by decide +kernel
theorem rawFrame00Block2149_boundary_checked : decide (rawFrame00Block2148[rawFrame00Block2148.size-1]!.singletonWord < rawFrame00Block2149[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block2149_checked

theorem rawFrame00Block2150_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block2150=true := by decide +kernel
theorem rawFrame00Block2150_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block2150=true := adjacent_block_sound 0 (by decide) rawFrame00Block2150 rawFrame00Block2150_adjacent_checked
theorem rawFrame00Block2150_size_checked : (rawFrame00Block2150.size==256)=true := by decide +kernel
theorem rawFrame00Block2150_boundary_checked : decide (rawFrame00Block2149[rawFrame00Block2149.size-1]!.singletonWord < rawFrame00Block2150[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block2150_checked

theorem rawFrame00Block2151_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block2151=true := by decide +kernel
theorem rawFrame00Block2151_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block2151=true := adjacent_block_sound 0 (by decide) rawFrame00Block2151 rawFrame00Block2151_adjacent_checked
theorem rawFrame00Block2151_size_checked : (rawFrame00Block2151.size==256)=true := by decide +kernel
theorem rawFrame00Block2151_boundary_checked : decide (rawFrame00Block2150[rawFrame00Block2150.size-1]!.singletonWord < rawFrame00Block2151[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block2151_checked

theorem rawFrame00Block2152_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block2152=true := by decide +kernel
theorem rawFrame00Block2152_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block2152=true := adjacent_block_sound 0 (by decide) rawFrame00Block2152 rawFrame00Block2152_adjacent_checked
theorem rawFrame00Block2152_size_checked : (rawFrame00Block2152.size==256)=true := by decide +kernel
theorem rawFrame00Block2152_boundary_checked : decide (rawFrame00Block2151[rawFrame00Block2151.size-1]!.singletonWord < rawFrame00Block2152[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block2152_checked

theorem rawFrame00Block2153_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block2153=true := by decide +kernel
theorem rawFrame00Block2153_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block2153=true := adjacent_block_sound 0 (by decide) rawFrame00Block2153 rawFrame00Block2153_adjacent_checked
theorem rawFrame00Block2153_size_checked : (rawFrame00Block2153.size==256)=true := by decide +kernel
theorem rawFrame00Block2153_boundary_checked : decide (rawFrame00Block2152[rawFrame00Block2152.size-1]!.singletonWord < rawFrame00Block2153[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block2153_checked

theorem rawFrame00Block2154_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block2154=true := by decide +kernel
theorem rawFrame00Block2154_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block2154=true := adjacent_block_sound 0 (by decide) rawFrame00Block2154 rawFrame00Block2154_adjacent_checked
theorem rawFrame00Block2154_size_checked : (rawFrame00Block2154.size==256)=true := by decide +kernel
theorem rawFrame00Block2154_boundary_checked : decide (rawFrame00Block2153[rawFrame00Block2153.size-1]!.singletonWord < rawFrame00Block2154[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block2154_checked

theorem rawFrame00Block2155_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block2155=true := by decide +kernel
theorem rawFrame00Block2155_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block2155=true := adjacent_block_sound 0 (by decide) rawFrame00Block2155 rawFrame00Block2155_adjacent_checked
theorem rawFrame00Block2155_size_checked : (rawFrame00Block2155.size==256)=true := by decide +kernel
theorem rawFrame00Block2155_boundary_checked : decide (rawFrame00Block2154[rawFrame00Block2154.size-1]!.singletonWord < rawFrame00Block2155[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block2155_checked

theorem rawFrame00Block2156_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block2156=true := by decide +kernel
theorem rawFrame00Block2156_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block2156=true := adjacent_block_sound 0 (by decide) rawFrame00Block2156 rawFrame00Block2156_adjacent_checked
theorem rawFrame00Block2156_size_checked : (rawFrame00Block2156.size==256)=true := by decide +kernel
theorem rawFrame00Block2156_boundary_checked : decide (rawFrame00Block2155[rawFrame00Block2155.size-1]!.singletonWord < rawFrame00Block2156[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block2156_checked

theorem rawFrame00Block2157_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block2157=true := by decide +kernel
theorem rawFrame00Block2157_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block2157=true := adjacent_block_sound 0 (by decide) rawFrame00Block2157 rawFrame00Block2157_adjacent_checked
theorem rawFrame00Block2157_size_checked : (rawFrame00Block2157.size==256)=true := by decide +kernel
theorem rawFrame00Block2157_boundary_checked : decide (rawFrame00Block2156[rawFrame00Block2156.size-1]!.singletonWord < rawFrame00Block2157[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block2157_checked

theorem rawFrame00Block2158_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block2158=true := by decide +kernel
theorem rawFrame00Block2158_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block2158=true := adjacent_block_sound 0 (by decide) rawFrame00Block2158 rawFrame00Block2158_adjacent_checked
theorem rawFrame00Block2158_size_checked : (rawFrame00Block2158.size==256)=true := by decide +kernel
theorem rawFrame00Block2158_boundary_checked : decide (rawFrame00Block2157[rawFrame00Block2157.size-1]!.singletonWord < rawFrame00Block2158[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block2158_checked

theorem rawFrame00Block2159_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block2159=true := by decide +kernel
theorem rawFrame00Block2159_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block2159=true := adjacent_block_sound 0 (by decide) rawFrame00Block2159 rawFrame00Block2159_adjacent_checked
theorem rawFrame00Block2159_size_checked : (rawFrame00Block2159.size==256)=true := by decide +kernel
theorem rawFrame00Block2159_boundary_checked : decide (rawFrame00Block2158[rawFrame00Block2158.size-1]!.singletonWord < rawFrame00Block2159[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block2159_checked

theorem rawFrame00Block2160_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block2160=true := by decide +kernel
theorem rawFrame00Block2160_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block2160=true := adjacent_block_sound 0 (by decide) rawFrame00Block2160 rawFrame00Block2160_adjacent_checked
theorem rawFrame00Block2160_size_checked : (rawFrame00Block2160.size==256)=true := by decide +kernel
theorem rawFrame00Block2160_boundary_checked : decide (rawFrame00Block2159[rawFrame00Block2159.size-1]!.singletonWord < rawFrame00Block2160[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block2160_checked

theorem rawFrame00Block2161_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block2161=true := by decide +kernel
theorem rawFrame00Block2161_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block2161=true := adjacent_block_sound 0 (by decide) rawFrame00Block2161 rawFrame00Block2161_adjacent_checked
theorem rawFrame00Block2161_size_checked : (rawFrame00Block2161.size==256)=true := by decide +kernel
theorem rawFrame00Block2161_boundary_checked : decide (rawFrame00Block2160[rawFrame00Block2160.size-1]!.singletonWord < rawFrame00Block2161[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block2161_checked

theorem rawFrame00Block2162_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block2162=true := by decide +kernel
theorem rawFrame00Block2162_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block2162=true := adjacent_block_sound 0 (by decide) rawFrame00Block2162 rawFrame00Block2162_adjacent_checked
theorem rawFrame00Block2162_size_checked : (rawFrame00Block2162.size==256)=true := by decide +kernel
theorem rawFrame00Block2162_boundary_checked : decide (rawFrame00Block2161[rawFrame00Block2161.size-1]!.singletonWord < rawFrame00Block2162[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block2162_checked

theorem rawFrame00Block2163_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block2163=true := by decide +kernel
theorem rawFrame00Block2163_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block2163=true := adjacent_block_sound 0 (by decide) rawFrame00Block2163 rawFrame00Block2163_adjacent_checked
theorem rawFrame00Block2163_size_checked : (rawFrame00Block2163.size==256)=true := by decide +kernel
theorem rawFrame00Block2163_boundary_checked : decide (rawFrame00Block2162[rawFrame00Block2162.size-1]!.singletonWord < rawFrame00Block2163[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block2163_checked

theorem rawFrame00Block2164_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block2164=true := by decide +kernel
theorem rawFrame00Block2164_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block2164=true := adjacent_block_sound 0 (by decide) rawFrame00Block2164 rawFrame00Block2164_adjacent_checked
theorem rawFrame00Block2164_size_checked : (rawFrame00Block2164.size==256)=true := by decide +kernel
theorem rawFrame00Block2164_boundary_checked : decide (rawFrame00Block2163[rawFrame00Block2163.size-1]!.singletonWord < rawFrame00Block2164[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block2164_checked

theorem rawFrame00Block2165_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block2165=true := by decide +kernel
theorem rawFrame00Block2165_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block2165=true := adjacent_block_sound 0 (by decide) rawFrame00Block2165 rawFrame00Block2165_adjacent_checked
theorem rawFrame00Block2165_size_checked : (rawFrame00Block2165.size==256)=true := by decide +kernel
theorem rawFrame00Block2165_boundary_checked : decide (rawFrame00Block2164[rawFrame00Block2164.size-1]!.singletonWord < rawFrame00Block2165[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block2165_checked

theorem rawFrame00Block2166_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block2166=true := by decide +kernel
theorem rawFrame00Block2166_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block2166=true := adjacent_block_sound 0 (by decide) rawFrame00Block2166 rawFrame00Block2166_adjacent_checked
theorem rawFrame00Block2166_size_checked : (rawFrame00Block2166.size==256)=true := by decide +kernel
theorem rawFrame00Block2166_boundary_checked : decide (rawFrame00Block2165[rawFrame00Block2165.size-1]!.singletonWord < rawFrame00Block2166[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block2166_checked

theorem rawFrame00Block2167_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block2167=true := by decide +kernel
theorem rawFrame00Block2167_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block2167=true := adjacent_block_sound 0 (by decide) rawFrame00Block2167 rawFrame00Block2167_adjacent_checked
theorem rawFrame00Block2167_size_checked : (rawFrame00Block2167.size==256)=true := by decide +kernel
theorem rawFrame00Block2167_boundary_checked : decide (rawFrame00Block2166[rawFrame00Block2166.size-1]!.singletonWord < rawFrame00Block2167[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block2167_checked

theorem rawFrame00Block2168_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block2168=true := by decide +kernel
theorem rawFrame00Block2168_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block2168=true := adjacent_block_sound 0 (by decide) rawFrame00Block2168 rawFrame00Block2168_adjacent_checked
theorem rawFrame00Block2168_size_checked : (rawFrame00Block2168.size==256)=true := by decide +kernel
theorem rawFrame00Block2168_boundary_checked : decide (rawFrame00Block2167[rawFrame00Block2167.size-1]!.singletonWord < rawFrame00Block2168[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block2168_checked

theorem rawFrame00Block2169_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block2169=true := by decide +kernel
theorem rawFrame00Block2169_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block2169=true := adjacent_block_sound 0 (by decide) rawFrame00Block2169 rawFrame00Block2169_adjacent_checked
theorem rawFrame00Block2169_size_checked : (rawFrame00Block2169.size==256)=true := by decide +kernel
theorem rawFrame00Block2169_boundary_checked : decide (rawFrame00Block2168[rawFrame00Block2168.size-1]!.singletonWord < rawFrame00Block2169[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block2169_checked

theorem rawFrame00Block2170_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block2170=true := by decide +kernel
theorem rawFrame00Block2170_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block2170=true := adjacent_block_sound 0 (by decide) rawFrame00Block2170 rawFrame00Block2170_adjacent_checked
theorem rawFrame00Block2170_size_checked : (rawFrame00Block2170.size==256)=true := by decide +kernel
theorem rawFrame00Block2170_boundary_checked : decide (rawFrame00Block2169[rawFrame00Block2169.size-1]!.singletonWord < rawFrame00Block2170[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block2170_checked

theorem rawFrame00Block2171_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block2171=true := by decide +kernel
theorem rawFrame00Block2171_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block2171=true := adjacent_block_sound 0 (by decide) rawFrame00Block2171 rawFrame00Block2171_adjacent_checked
theorem rawFrame00Block2171_size_checked : (rawFrame00Block2171.size==256)=true := by decide +kernel
theorem rawFrame00Block2171_boundary_checked : decide (rawFrame00Block2170[rawFrame00Block2170.size-1]!.singletonWord < rawFrame00Block2171[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block2171_checked

theorem rawFrame00Block2172_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block2172=true := by decide +kernel
theorem rawFrame00Block2172_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block2172=true := adjacent_block_sound 0 (by decide) rawFrame00Block2172 rawFrame00Block2172_adjacent_checked
theorem rawFrame00Block2172_size_checked : (rawFrame00Block2172.size==256)=true := by decide +kernel
theorem rawFrame00Block2172_boundary_checked : decide (rawFrame00Block2171[rawFrame00Block2171.size-1]!.singletonWord < rawFrame00Block2172[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block2172_checked

theorem rawFrame00Block2173_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block2173=true := by decide +kernel
theorem rawFrame00Block2173_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block2173=true := adjacent_block_sound 0 (by decide) rawFrame00Block2173 rawFrame00Block2173_adjacent_checked
theorem rawFrame00Block2173_size_checked : (rawFrame00Block2173.size==256)=true := by decide +kernel
theorem rawFrame00Block2173_boundary_checked : decide (rawFrame00Block2172[rawFrame00Block2172.size-1]!.singletonWord < rawFrame00Block2173[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block2173_checked

theorem rawFrame00Block2174_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block2174=true := by decide +kernel
theorem rawFrame00Block2174_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block2174=true := adjacent_block_sound 0 (by decide) rawFrame00Block2174 rawFrame00Block2174_adjacent_checked
theorem rawFrame00Block2174_size_checked : (rawFrame00Block2174.size==256)=true := by decide +kernel
theorem rawFrame00Block2174_boundary_checked : decide (rawFrame00Block2173[rawFrame00Block2173.size-1]!.singletonWord < rawFrame00Block2174[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block2174_checked

theorem rawFrame00Block2175_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block2175=true := by decide +kernel
theorem rawFrame00Block2175_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block2175=true := adjacent_block_sound 0 (by decide) rawFrame00Block2175 rawFrame00Block2175_adjacent_checked
theorem rawFrame00Block2175_size_checked : (rawFrame00Block2175.size==256)=true := by decide +kernel
theorem rawFrame00Block2175_boundary_checked : decide (rawFrame00Block2174[rawFrame00Block2174.size-1]!.singletonWord < rawFrame00Block2175[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block2175_checked

end TanukiP62.RawSyndromeCover.CertificateData
