import P_6_2.output_graph_raw_syndrome_cover_verification.Frame01Part067
import P_6_2.output_graph_raw_syndrome_cover_verification.Frames
import P_6_2.output_graph_raw_syndrome_cover_verification.NormalizedTargets
import P_6_2.output_graph_raw_syndrome_cover_verification.Checks
import P_6_2.output_graph_raw_syndrome_cover_verification.AdjacentListEvaluation
import P_6_2.output_graph_raw_syndrome_cover_verification.Frame01Part066
namespace TanukiP62.RawSyndromeCover.CertificateData
open CoordinateSwapEvaluation
set_option maxHeartbeats 0
set_option maxRecDepth 100000

theorem rawFrame01Block2144_adjacent_checked : adjacentBlockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) (familyProgram 1) rawFrame01Block2144=true := by decide +kernel
theorem rawFrame01Block2144_checked : blockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) rawFrame01Block2144=true := adjacent_block_sound 1 (by decide) rawFrame01Block2144 rawFrame01Block2144_adjacent_checked
theorem rawFrame01Block2144_size_checked : (rawFrame01Block2144.size==256)=true := by decide +kernel
theorem rawFrame01Block2144_boundary_checked : decide (rawFrame01Block2143[rawFrame01Block2143.size-1]!.singletonWord < rawFrame01Block2144[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame01Block2144_checked

theorem rawFrame01Block2145_adjacent_checked : adjacentBlockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) (familyProgram 1) rawFrame01Block2145=true := by decide +kernel
theorem rawFrame01Block2145_checked : blockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) rawFrame01Block2145=true := adjacent_block_sound 1 (by decide) rawFrame01Block2145 rawFrame01Block2145_adjacent_checked
theorem rawFrame01Block2145_size_checked : (rawFrame01Block2145.size==256)=true := by decide +kernel
theorem rawFrame01Block2145_boundary_checked : decide (rawFrame01Block2144[rawFrame01Block2144.size-1]!.singletonWord < rawFrame01Block2145[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame01Block2145_checked

theorem rawFrame01Block2146_adjacent_checked : adjacentBlockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) (familyProgram 1) rawFrame01Block2146=true := by decide +kernel
theorem rawFrame01Block2146_checked : blockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) rawFrame01Block2146=true := adjacent_block_sound 1 (by decide) rawFrame01Block2146 rawFrame01Block2146_adjacent_checked
theorem rawFrame01Block2146_size_checked : (rawFrame01Block2146.size==256)=true := by decide +kernel
theorem rawFrame01Block2146_boundary_checked : decide (rawFrame01Block2145[rawFrame01Block2145.size-1]!.singletonWord < rawFrame01Block2146[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame01Block2146_checked

theorem rawFrame01Block2147_adjacent_checked : adjacentBlockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) (familyProgram 1) rawFrame01Block2147=true := by decide +kernel
theorem rawFrame01Block2147_checked : blockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) rawFrame01Block2147=true := adjacent_block_sound 1 (by decide) rawFrame01Block2147 rawFrame01Block2147_adjacent_checked
theorem rawFrame01Block2147_size_checked : (rawFrame01Block2147.size==256)=true := by decide +kernel
theorem rawFrame01Block2147_boundary_checked : decide (rawFrame01Block2146[rawFrame01Block2146.size-1]!.singletonWord < rawFrame01Block2147[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame01Block2147_checked

theorem rawFrame01Block2148_adjacent_checked : adjacentBlockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) (familyProgram 1) rawFrame01Block2148=true := by decide +kernel
theorem rawFrame01Block2148_checked : blockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) rawFrame01Block2148=true := adjacent_block_sound 1 (by decide) rawFrame01Block2148 rawFrame01Block2148_adjacent_checked
theorem rawFrame01Block2148_size_checked : (rawFrame01Block2148.size==256)=true := by decide +kernel
theorem rawFrame01Block2148_boundary_checked : decide (rawFrame01Block2147[rawFrame01Block2147.size-1]!.singletonWord < rawFrame01Block2148[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame01Block2148_checked

theorem rawFrame01Block2149_adjacent_checked : adjacentBlockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) (familyProgram 1) rawFrame01Block2149=true := by decide +kernel
theorem rawFrame01Block2149_checked : blockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) rawFrame01Block2149=true := adjacent_block_sound 1 (by decide) rawFrame01Block2149 rawFrame01Block2149_adjacent_checked
theorem rawFrame01Block2149_size_checked : (rawFrame01Block2149.size==256)=true := by decide +kernel
theorem rawFrame01Block2149_boundary_checked : decide (rawFrame01Block2148[rawFrame01Block2148.size-1]!.singletonWord < rawFrame01Block2149[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame01Block2149_checked

theorem rawFrame01Block2150_adjacent_checked : adjacentBlockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) (familyProgram 1) rawFrame01Block2150=true := by decide +kernel
theorem rawFrame01Block2150_checked : blockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) rawFrame01Block2150=true := adjacent_block_sound 1 (by decide) rawFrame01Block2150 rawFrame01Block2150_adjacent_checked
theorem rawFrame01Block2150_size_checked : (rawFrame01Block2150.size==256)=true := by decide +kernel
theorem rawFrame01Block2150_boundary_checked : decide (rawFrame01Block2149[rawFrame01Block2149.size-1]!.singletonWord < rawFrame01Block2150[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame01Block2150_checked

theorem rawFrame01Block2151_adjacent_checked : adjacentBlockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) (familyProgram 1) rawFrame01Block2151=true := by decide +kernel
theorem rawFrame01Block2151_checked : blockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) rawFrame01Block2151=true := adjacent_block_sound 1 (by decide) rawFrame01Block2151 rawFrame01Block2151_adjacent_checked
theorem rawFrame01Block2151_size_checked : (rawFrame01Block2151.size==256)=true := by decide +kernel
theorem rawFrame01Block2151_boundary_checked : decide (rawFrame01Block2150[rawFrame01Block2150.size-1]!.singletonWord < rawFrame01Block2151[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame01Block2151_checked

theorem rawFrame01Block2152_adjacent_checked : adjacentBlockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) (familyProgram 1) rawFrame01Block2152=true := by decide +kernel
theorem rawFrame01Block2152_checked : blockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) rawFrame01Block2152=true := adjacent_block_sound 1 (by decide) rawFrame01Block2152 rawFrame01Block2152_adjacent_checked
theorem rawFrame01Block2152_size_checked : (rawFrame01Block2152.size==256)=true := by decide +kernel
theorem rawFrame01Block2152_boundary_checked : decide (rawFrame01Block2151[rawFrame01Block2151.size-1]!.singletonWord < rawFrame01Block2152[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame01Block2152_checked

theorem rawFrame01Block2153_adjacent_checked : adjacentBlockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) (familyProgram 1) rawFrame01Block2153=true := by decide +kernel
theorem rawFrame01Block2153_checked : blockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) rawFrame01Block2153=true := adjacent_block_sound 1 (by decide) rawFrame01Block2153 rawFrame01Block2153_adjacent_checked
theorem rawFrame01Block2153_size_checked : (rawFrame01Block2153.size==256)=true := by decide +kernel
theorem rawFrame01Block2153_boundary_checked : decide (rawFrame01Block2152[rawFrame01Block2152.size-1]!.singletonWord < rawFrame01Block2153[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame01Block2153_checked

theorem rawFrame01Block2154_adjacent_checked : adjacentBlockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) (familyProgram 1) rawFrame01Block2154=true := by decide +kernel
theorem rawFrame01Block2154_checked : blockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) rawFrame01Block2154=true := adjacent_block_sound 1 (by decide) rawFrame01Block2154 rawFrame01Block2154_adjacent_checked
theorem rawFrame01Block2154_size_checked : (rawFrame01Block2154.size==256)=true := by decide +kernel
theorem rawFrame01Block2154_boundary_checked : decide (rawFrame01Block2153[rawFrame01Block2153.size-1]!.singletonWord < rawFrame01Block2154[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame01Block2154_checked

theorem rawFrame01Block2155_adjacent_checked : adjacentBlockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) (familyProgram 1) rawFrame01Block2155=true := by decide +kernel
theorem rawFrame01Block2155_checked : blockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) rawFrame01Block2155=true := adjacent_block_sound 1 (by decide) rawFrame01Block2155 rawFrame01Block2155_adjacent_checked
theorem rawFrame01Block2155_size_checked : (rawFrame01Block2155.size==256)=true := by decide +kernel
theorem rawFrame01Block2155_boundary_checked : decide (rawFrame01Block2154[rawFrame01Block2154.size-1]!.singletonWord < rawFrame01Block2155[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame01Block2155_checked

theorem rawFrame01Block2156_adjacent_checked : adjacentBlockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) (familyProgram 1) rawFrame01Block2156=true := by decide +kernel
theorem rawFrame01Block2156_checked : blockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) rawFrame01Block2156=true := adjacent_block_sound 1 (by decide) rawFrame01Block2156 rawFrame01Block2156_adjacent_checked
theorem rawFrame01Block2156_size_checked : (rawFrame01Block2156.size==256)=true := by decide +kernel
theorem rawFrame01Block2156_boundary_checked : decide (rawFrame01Block2155[rawFrame01Block2155.size-1]!.singletonWord < rawFrame01Block2156[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame01Block2156_checked

theorem rawFrame01Block2157_adjacent_checked : adjacentBlockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) (familyProgram 1) rawFrame01Block2157=true := by decide +kernel
theorem rawFrame01Block2157_checked : blockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) rawFrame01Block2157=true := adjacent_block_sound 1 (by decide) rawFrame01Block2157 rawFrame01Block2157_adjacent_checked
theorem rawFrame01Block2157_size_checked : (rawFrame01Block2157.size==256)=true := by decide +kernel
theorem rawFrame01Block2157_boundary_checked : decide (rawFrame01Block2156[rawFrame01Block2156.size-1]!.singletonWord < rawFrame01Block2157[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame01Block2157_checked

theorem rawFrame01Block2158_adjacent_checked : adjacentBlockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) (familyProgram 1) rawFrame01Block2158=true := by decide +kernel
theorem rawFrame01Block2158_checked : blockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) rawFrame01Block2158=true := adjacent_block_sound 1 (by decide) rawFrame01Block2158 rawFrame01Block2158_adjacent_checked
theorem rawFrame01Block2158_size_checked : (rawFrame01Block2158.size==256)=true := by decide +kernel
theorem rawFrame01Block2158_boundary_checked : decide (rawFrame01Block2157[rawFrame01Block2157.size-1]!.singletonWord < rawFrame01Block2158[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame01Block2158_checked

theorem rawFrame01Block2159_adjacent_checked : adjacentBlockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) (familyProgram 1) rawFrame01Block2159=true := by decide +kernel
theorem rawFrame01Block2159_checked : blockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) rawFrame01Block2159=true := adjacent_block_sound 1 (by decide) rawFrame01Block2159 rawFrame01Block2159_adjacent_checked
theorem rawFrame01Block2159_size_checked : (rawFrame01Block2159.size==256)=true := by decide +kernel
theorem rawFrame01Block2159_boundary_checked : decide (rawFrame01Block2158[rawFrame01Block2158.size-1]!.singletonWord < rawFrame01Block2159[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame01Block2159_checked

theorem rawFrame01Block2160_adjacent_checked : adjacentBlockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) (familyProgram 1) rawFrame01Block2160=true := by decide +kernel
theorem rawFrame01Block2160_checked : blockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) rawFrame01Block2160=true := adjacent_block_sound 1 (by decide) rawFrame01Block2160 rawFrame01Block2160_adjacent_checked
theorem rawFrame01Block2160_size_checked : (rawFrame01Block2160.size==256)=true := by decide +kernel
theorem rawFrame01Block2160_boundary_checked : decide (rawFrame01Block2159[rawFrame01Block2159.size-1]!.singletonWord < rawFrame01Block2160[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame01Block2160_checked

theorem rawFrame01Block2161_adjacent_checked : adjacentBlockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) (familyProgram 1) rawFrame01Block2161=true := by decide +kernel
theorem rawFrame01Block2161_checked : blockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) rawFrame01Block2161=true := adjacent_block_sound 1 (by decide) rawFrame01Block2161 rawFrame01Block2161_adjacent_checked
theorem rawFrame01Block2161_size_checked : (rawFrame01Block2161.size==256)=true := by decide +kernel
theorem rawFrame01Block2161_boundary_checked : decide (rawFrame01Block2160[rawFrame01Block2160.size-1]!.singletonWord < rawFrame01Block2161[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame01Block2161_checked

theorem rawFrame01Block2162_adjacent_checked : adjacentBlockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) (familyProgram 1) rawFrame01Block2162=true := by decide +kernel
theorem rawFrame01Block2162_checked : blockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) rawFrame01Block2162=true := adjacent_block_sound 1 (by decide) rawFrame01Block2162 rawFrame01Block2162_adjacent_checked
theorem rawFrame01Block2162_size_checked : (rawFrame01Block2162.size==256)=true := by decide +kernel
theorem rawFrame01Block2162_boundary_checked : decide (rawFrame01Block2161[rawFrame01Block2161.size-1]!.singletonWord < rawFrame01Block2162[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame01Block2162_checked

theorem rawFrame01Block2163_adjacent_checked : adjacentBlockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) (familyProgram 1) rawFrame01Block2163=true := by decide +kernel
theorem rawFrame01Block2163_checked : blockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) rawFrame01Block2163=true := adjacent_block_sound 1 (by decide) rawFrame01Block2163 rawFrame01Block2163_adjacent_checked
theorem rawFrame01Block2163_size_checked : (rawFrame01Block2163.size==256)=true := by decide +kernel
theorem rawFrame01Block2163_boundary_checked : decide (rawFrame01Block2162[rawFrame01Block2162.size-1]!.singletonWord < rawFrame01Block2163[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame01Block2163_checked

theorem rawFrame01Block2164_adjacent_checked : adjacentBlockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) (familyProgram 1) rawFrame01Block2164=true := by decide +kernel
theorem rawFrame01Block2164_checked : blockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) rawFrame01Block2164=true := adjacent_block_sound 1 (by decide) rawFrame01Block2164 rawFrame01Block2164_adjacent_checked
theorem rawFrame01Block2164_size_checked : (rawFrame01Block2164.size==256)=true := by decide +kernel
theorem rawFrame01Block2164_boundary_checked : decide (rawFrame01Block2163[rawFrame01Block2163.size-1]!.singletonWord < rawFrame01Block2164[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame01Block2164_checked

theorem rawFrame01Block2165_adjacent_checked : adjacentBlockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) (familyProgram 1) rawFrame01Block2165=true := by decide +kernel
theorem rawFrame01Block2165_checked : blockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) rawFrame01Block2165=true := adjacent_block_sound 1 (by decide) rawFrame01Block2165 rawFrame01Block2165_adjacent_checked
theorem rawFrame01Block2165_size_checked : (rawFrame01Block2165.size==256)=true := by decide +kernel
theorem rawFrame01Block2165_boundary_checked : decide (rawFrame01Block2164[rawFrame01Block2164.size-1]!.singletonWord < rawFrame01Block2165[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame01Block2165_checked

theorem rawFrame01Block2166_adjacent_checked : adjacentBlockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) (familyProgram 1) rawFrame01Block2166=true := by decide +kernel
theorem rawFrame01Block2166_checked : blockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) rawFrame01Block2166=true := adjacent_block_sound 1 (by decide) rawFrame01Block2166 rawFrame01Block2166_adjacent_checked
theorem rawFrame01Block2166_size_checked : (rawFrame01Block2166.size==256)=true := by decide +kernel
theorem rawFrame01Block2166_boundary_checked : decide (rawFrame01Block2165[rawFrame01Block2165.size-1]!.singletonWord < rawFrame01Block2166[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame01Block2166_checked

theorem rawFrame01Block2167_adjacent_checked : adjacentBlockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) (familyProgram 1) rawFrame01Block2167=true := by decide +kernel
theorem rawFrame01Block2167_checked : blockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) rawFrame01Block2167=true := adjacent_block_sound 1 (by decide) rawFrame01Block2167 rawFrame01Block2167_adjacent_checked
theorem rawFrame01Block2167_size_checked : (rawFrame01Block2167.size==256)=true := by decide +kernel
theorem rawFrame01Block2167_boundary_checked : decide (rawFrame01Block2166[rawFrame01Block2166.size-1]!.singletonWord < rawFrame01Block2167[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame01Block2167_checked

theorem rawFrame01Block2168_adjacent_checked : adjacentBlockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) (familyProgram 1) rawFrame01Block2168=true := by decide +kernel
theorem rawFrame01Block2168_checked : blockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) rawFrame01Block2168=true := adjacent_block_sound 1 (by decide) rawFrame01Block2168 rawFrame01Block2168_adjacent_checked
theorem rawFrame01Block2168_size_checked : (rawFrame01Block2168.size==256)=true := by decide +kernel
theorem rawFrame01Block2168_boundary_checked : decide (rawFrame01Block2167[rawFrame01Block2167.size-1]!.singletonWord < rawFrame01Block2168[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame01Block2168_checked

theorem rawFrame01Block2169_adjacent_checked : adjacentBlockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) (familyProgram 1) rawFrame01Block2169=true := by decide +kernel
theorem rawFrame01Block2169_checked : blockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) rawFrame01Block2169=true := adjacent_block_sound 1 (by decide) rawFrame01Block2169 rawFrame01Block2169_adjacent_checked
theorem rawFrame01Block2169_size_checked : (rawFrame01Block2169.size==256)=true := by decide +kernel
theorem rawFrame01Block2169_boundary_checked : decide (rawFrame01Block2168[rawFrame01Block2168.size-1]!.singletonWord < rawFrame01Block2169[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame01Block2169_checked

theorem rawFrame01Block2170_adjacent_checked : adjacentBlockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) (familyProgram 1) rawFrame01Block2170=true := by decide +kernel
theorem rawFrame01Block2170_checked : blockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) rawFrame01Block2170=true := adjacent_block_sound 1 (by decide) rawFrame01Block2170 rawFrame01Block2170_adjacent_checked
theorem rawFrame01Block2170_size_checked : (rawFrame01Block2170.size==256)=true := by decide +kernel
theorem rawFrame01Block2170_boundary_checked : decide (rawFrame01Block2169[rawFrame01Block2169.size-1]!.singletonWord < rawFrame01Block2170[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame01Block2170_checked

theorem rawFrame01Block2171_adjacent_checked : adjacentBlockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) (familyProgram 1) rawFrame01Block2171=true := by decide +kernel
theorem rawFrame01Block2171_checked : blockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) rawFrame01Block2171=true := adjacent_block_sound 1 (by decide) rawFrame01Block2171 rawFrame01Block2171_adjacent_checked
theorem rawFrame01Block2171_size_checked : (rawFrame01Block2171.size==256)=true := by decide +kernel
theorem rawFrame01Block2171_boundary_checked : decide (rawFrame01Block2170[rawFrame01Block2170.size-1]!.singletonWord < rawFrame01Block2171[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame01Block2171_checked

theorem rawFrame01Block2172_adjacent_checked : adjacentBlockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) (familyProgram 1) rawFrame01Block2172=true := by decide +kernel
theorem rawFrame01Block2172_checked : blockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) rawFrame01Block2172=true := adjacent_block_sound 1 (by decide) rawFrame01Block2172 rawFrame01Block2172_adjacent_checked
theorem rawFrame01Block2172_size_checked : (rawFrame01Block2172.size==256)=true := by decide +kernel
theorem rawFrame01Block2172_boundary_checked : decide (rawFrame01Block2171[rawFrame01Block2171.size-1]!.singletonWord < rawFrame01Block2172[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame01Block2172_checked

theorem rawFrame01Block2173_adjacent_checked : adjacentBlockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) (familyProgram 1) rawFrame01Block2173=true := by decide +kernel
theorem rawFrame01Block2173_checked : blockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) rawFrame01Block2173=true := adjacent_block_sound 1 (by decide) rawFrame01Block2173 rawFrame01Block2173_adjacent_checked
theorem rawFrame01Block2173_size_checked : (rawFrame01Block2173.size==256)=true := by decide +kernel
theorem rawFrame01Block2173_boundary_checked : decide (rawFrame01Block2172[rawFrame01Block2172.size-1]!.singletonWord < rawFrame01Block2173[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame01Block2173_checked

theorem rawFrame01Block2174_adjacent_checked : adjacentBlockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) (familyProgram 1) rawFrame01Block2174=true := by decide +kernel
theorem rawFrame01Block2174_checked : blockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) rawFrame01Block2174=true := adjacent_block_sound 1 (by decide) rawFrame01Block2174 rawFrame01Block2174_adjacent_checked
theorem rawFrame01Block2174_size_checked : (rawFrame01Block2174.size==256)=true := by decide +kernel
theorem rawFrame01Block2174_boundary_checked : decide (rawFrame01Block2173[rawFrame01Block2173.size-1]!.singletonWord < rawFrame01Block2174[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame01Block2174_checked

theorem rawFrame01Block2175_adjacent_checked : adjacentBlockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) (familyProgram 1) rawFrame01Block2175=true := by decide +kernel
theorem rawFrame01Block2175_checked : blockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) rawFrame01Block2175=true := adjacent_block_sound 1 (by decide) rawFrame01Block2175 rawFrame01Block2175_adjacent_checked
theorem rawFrame01Block2175_size_checked : (rawFrame01Block2175.size==256)=true := by decide +kernel
theorem rawFrame01Block2175_boundary_checked : decide (rawFrame01Block2174[rawFrame01Block2174.size-1]!.singletonWord < rawFrame01Block2175[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame01Block2175_checked

end TanukiP62.RawSyndromeCover.CertificateData
