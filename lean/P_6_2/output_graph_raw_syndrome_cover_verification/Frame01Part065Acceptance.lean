import P_6_2.output_graph_raw_syndrome_cover_verification.Frame01Part065
import P_6_2.output_graph_raw_syndrome_cover_verification.Frames
import P_6_2.output_graph_raw_syndrome_cover_verification.NormalizedTargets
import P_6_2.output_graph_raw_syndrome_cover_verification.Checks
import P_6_2.output_graph_raw_syndrome_cover_verification.AdjacentListEvaluation
import P_6_2.output_graph_raw_syndrome_cover_verification.Frame01Part064
namespace TanukiP62.RawSyndromeCover.CertificateData
open CoordinateSwapEvaluation
set_option maxHeartbeats 0
set_option maxRecDepth 100000

theorem rawFrame01Block2080_adjacent_checked : adjacentBlockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) (familyProgram 1) rawFrame01Block2080=true := by decide +kernel
theorem rawFrame01Block2080_checked : blockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) rawFrame01Block2080=true := adjacent_block_sound 1 (by decide) rawFrame01Block2080 rawFrame01Block2080_adjacent_checked
theorem rawFrame01Block2080_size_checked : (rawFrame01Block2080.size==256)=true := by decide +kernel
theorem rawFrame01Block2080_boundary_checked : decide (rawFrame01Block2079[rawFrame01Block2079.size-1]!.singletonWord < rawFrame01Block2080[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame01Block2080_checked

theorem rawFrame01Block2081_adjacent_checked : adjacentBlockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) (familyProgram 1) rawFrame01Block2081=true := by decide +kernel
theorem rawFrame01Block2081_checked : blockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) rawFrame01Block2081=true := adjacent_block_sound 1 (by decide) rawFrame01Block2081 rawFrame01Block2081_adjacent_checked
theorem rawFrame01Block2081_size_checked : (rawFrame01Block2081.size==256)=true := by decide +kernel
theorem rawFrame01Block2081_boundary_checked : decide (rawFrame01Block2080[rawFrame01Block2080.size-1]!.singletonWord < rawFrame01Block2081[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame01Block2081_checked

theorem rawFrame01Block2082_adjacent_checked : adjacentBlockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) (familyProgram 1) rawFrame01Block2082=true := by decide +kernel
theorem rawFrame01Block2082_checked : blockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) rawFrame01Block2082=true := adjacent_block_sound 1 (by decide) rawFrame01Block2082 rawFrame01Block2082_adjacent_checked
theorem rawFrame01Block2082_size_checked : (rawFrame01Block2082.size==256)=true := by decide +kernel
theorem rawFrame01Block2082_boundary_checked : decide (rawFrame01Block2081[rawFrame01Block2081.size-1]!.singletonWord < rawFrame01Block2082[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame01Block2082_checked

theorem rawFrame01Block2083_adjacent_checked : adjacentBlockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) (familyProgram 1) rawFrame01Block2083=true := by decide +kernel
theorem rawFrame01Block2083_checked : blockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) rawFrame01Block2083=true := adjacent_block_sound 1 (by decide) rawFrame01Block2083 rawFrame01Block2083_adjacent_checked
theorem rawFrame01Block2083_size_checked : (rawFrame01Block2083.size==256)=true := by decide +kernel
theorem rawFrame01Block2083_boundary_checked : decide (rawFrame01Block2082[rawFrame01Block2082.size-1]!.singletonWord < rawFrame01Block2083[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame01Block2083_checked

theorem rawFrame01Block2084_adjacent_checked : adjacentBlockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) (familyProgram 1) rawFrame01Block2084=true := by decide +kernel
theorem rawFrame01Block2084_checked : blockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) rawFrame01Block2084=true := adjacent_block_sound 1 (by decide) rawFrame01Block2084 rawFrame01Block2084_adjacent_checked
theorem rawFrame01Block2084_size_checked : (rawFrame01Block2084.size==256)=true := by decide +kernel
theorem rawFrame01Block2084_boundary_checked : decide (rawFrame01Block2083[rawFrame01Block2083.size-1]!.singletonWord < rawFrame01Block2084[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame01Block2084_checked

theorem rawFrame01Block2085_adjacent_checked : adjacentBlockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) (familyProgram 1) rawFrame01Block2085=true := by decide +kernel
theorem rawFrame01Block2085_checked : blockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) rawFrame01Block2085=true := adjacent_block_sound 1 (by decide) rawFrame01Block2085 rawFrame01Block2085_adjacent_checked
theorem rawFrame01Block2085_size_checked : (rawFrame01Block2085.size==256)=true := by decide +kernel
theorem rawFrame01Block2085_boundary_checked : decide (rawFrame01Block2084[rawFrame01Block2084.size-1]!.singletonWord < rawFrame01Block2085[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame01Block2085_checked

theorem rawFrame01Block2086_adjacent_checked : adjacentBlockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) (familyProgram 1) rawFrame01Block2086=true := by decide +kernel
theorem rawFrame01Block2086_checked : blockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) rawFrame01Block2086=true := adjacent_block_sound 1 (by decide) rawFrame01Block2086 rawFrame01Block2086_adjacent_checked
theorem rawFrame01Block2086_size_checked : (rawFrame01Block2086.size==256)=true := by decide +kernel
theorem rawFrame01Block2086_boundary_checked : decide (rawFrame01Block2085[rawFrame01Block2085.size-1]!.singletonWord < rawFrame01Block2086[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame01Block2086_checked

theorem rawFrame01Block2087_adjacent_checked : adjacentBlockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) (familyProgram 1) rawFrame01Block2087=true := by decide +kernel
theorem rawFrame01Block2087_checked : blockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) rawFrame01Block2087=true := adjacent_block_sound 1 (by decide) rawFrame01Block2087 rawFrame01Block2087_adjacent_checked
theorem rawFrame01Block2087_size_checked : (rawFrame01Block2087.size==256)=true := by decide +kernel
theorem rawFrame01Block2087_boundary_checked : decide (rawFrame01Block2086[rawFrame01Block2086.size-1]!.singletonWord < rawFrame01Block2087[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame01Block2087_checked

theorem rawFrame01Block2088_adjacent_checked : adjacentBlockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) (familyProgram 1) rawFrame01Block2088=true := by decide +kernel
theorem rawFrame01Block2088_checked : blockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) rawFrame01Block2088=true := adjacent_block_sound 1 (by decide) rawFrame01Block2088 rawFrame01Block2088_adjacent_checked
theorem rawFrame01Block2088_size_checked : (rawFrame01Block2088.size==256)=true := by decide +kernel
theorem rawFrame01Block2088_boundary_checked : decide (rawFrame01Block2087[rawFrame01Block2087.size-1]!.singletonWord < rawFrame01Block2088[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame01Block2088_checked

theorem rawFrame01Block2089_adjacent_checked : adjacentBlockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) (familyProgram 1) rawFrame01Block2089=true := by decide +kernel
theorem rawFrame01Block2089_checked : blockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) rawFrame01Block2089=true := adjacent_block_sound 1 (by decide) rawFrame01Block2089 rawFrame01Block2089_adjacent_checked
theorem rawFrame01Block2089_size_checked : (rawFrame01Block2089.size==256)=true := by decide +kernel
theorem rawFrame01Block2089_boundary_checked : decide (rawFrame01Block2088[rawFrame01Block2088.size-1]!.singletonWord < rawFrame01Block2089[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame01Block2089_checked

theorem rawFrame01Block2090_adjacent_checked : adjacentBlockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) (familyProgram 1) rawFrame01Block2090=true := by decide +kernel
theorem rawFrame01Block2090_checked : blockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) rawFrame01Block2090=true := adjacent_block_sound 1 (by decide) rawFrame01Block2090 rawFrame01Block2090_adjacent_checked
theorem rawFrame01Block2090_size_checked : (rawFrame01Block2090.size==256)=true := by decide +kernel
theorem rawFrame01Block2090_boundary_checked : decide (rawFrame01Block2089[rawFrame01Block2089.size-1]!.singletonWord < rawFrame01Block2090[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame01Block2090_checked

theorem rawFrame01Block2091_adjacent_checked : adjacentBlockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) (familyProgram 1) rawFrame01Block2091=true := by decide +kernel
theorem rawFrame01Block2091_checked : blockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) rawFrame01Block2091=true := adjacent_block_sound 1 (by decide) rawFrame01Block2091 rawFrame01Block2091_adjacent_checked
theorem rawFrame01Block2091_size_checked : (rawFrame01Block2091.size==256)=true := by decide +kernel
theorem rawFrame01Block2091_boundary_checked : decide (rawFrame01Block2090[rawFrame01Block2090.size-1]!.singletonWord < rawFrame01Block2091[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame01Block2091_checked

theorem rawFrame01Block2092_adjacent_checked : adjacentBlockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) (familyProgram 1) rawFrame01Block2092=true := by decide +kernel
theorem rawFrame01Block2092_checked : blockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) rawFrame01Block2092=true := adjacent_block_sound 1 (by decide) rawFrame01Block2092 rawFrame01Block2092_adjacent_checked
theorem rawFrame01Block2092_size_checked : (rawFrame01Block2092.size==256)=true := by decide +kernel
theorem rawFrame01Block2092_boundary_checked : decide (rawFrame01Block2091[rawFrame01Block2091.size-1]!.singletonWord < rawFrame01Block2092[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame01Block2092_checked

theorem rawFrame01Block2093_adjacent_checked : adjacentBlockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) (familyProgram 1) rawFrame01Block2093=true := by decide +kernel
theorem rawFrame01Block2093_checked : blockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) rawFrame01Block2093=true := adjacent_block_sound 1 (by decide) rawFrame01Block2093 rawFrame01Block2093_adjacent_checked
theorem rawFrame01Block2093_size_checked : (rawFrame01Block2093.size==256)=true := by decide +kernel
theorem rawFrame01Block2093_boundary_checked : decide (rawFrame01Block2092[rawFrame01Block2092.size-1]!.singletonWord < rawFrame01Block2093[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame01Block2093_checked

theorem rawFrame01Block2094_adjacent_checked : adjacentBlockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) (familyProgram 1) rawFrame01Block2094=true := by decide +kernel
theorem rawFrame01Block2094_checked : blockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) rawFrame01Block2094=true := adjacent_block_sound 1 (by decide) rawFrame01Block2094 rawFrame01Block2094_adjacent_checked
theorem rawFrame01Block2094_size_checked : (rawFrame01Block2094.size==256)=true := by decide +kernel
theorem rawFrame01Block2094_boundary_checked : decide (rawFrame01Block2093[rawFrame01Block2093.size-1]!.singletonWord < rawFrame01Block2094[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame01Block2094_checked

theorem rawFrame01Block2095_adjacent_checked : adjacentBlockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) (familyProgram 1) rawFrame01Block2095=true := by decide +kernel
theorem rawFrame01Block2095_checked : blockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) rawFrame01Block2095=true := adjacent_block_sound 1 (by decide) rawFrame01Block2095 rawFrame01Block2095_adjacent_checked
theorem rawFrame01Block2095_size_checked : (rawFrame01Block2095.size==256)=true := by decide +kernel
theorem rawFrame01Block2095_boundary_checked : decide (rawFrame01Block2094[rawFrame01Block2094.size-1]!.singletonWord < rawFrame01Block2095[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame01Block2095_checked

theorem rawFrame01Block2096_adjacent_checked : adjacentBlockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) (familyProgram 1) rawFrame01Block2096=true := by decide +kernel
theorem rawFrame01Block2096_checked : blockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) rawFrame01Block2096=true := adjacent_block_sound 1 (by decide) rawFrame01Block2096 rawFrame01Block2096_adjacent_checked
theorem rawFrame01Block2096_size_checked : (rawFrame01Block2096.size==256)=true := by decide +kernel
theorem rawFrame01Block2096_boundary_checked : decide (rawFrame01Block2095[rawFrame01Block2095.size-1]!.singletonWord < rawFrame01Block2096[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame01Block2096_checked

theorem rawFrame01Block2097_adjacent_checked : adjacentBlockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) (familyProgram 1) rawFrame01Block2097=true := by decide +kernel
theorem rawFrame01Block2097_checked : blockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) rawFrame01Block2097=true := adjacent_block_sound 1 (by decide) rawFrame01Block2097 rawFrame01Block2097_adjacent_checked
theorem rawFrame01Block2097_size_checked : (rawFrame01Block2097.size==256)=true := by decide +kernel
theorem rawFrame01Block2097_boundary_checked : decide (rawFrame01Block2096[rawFrame01Block2096.size-1]!.singletonWord < rawFrame01Block2097[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame01Block2097_checked

theorem rawFrame01Block2098_adjacent_checked : adjacentBlockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) (familyProgram 1) rawFrame01Block2098=true := by decide +kernel
theorem rawFrame01Block2098_checked : blockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) rawFrame01Block2098=true := adjacent_block_sound 1 (by decide) rawFrame01Block2098 rawFrame01Block2098_adjacent_checked
theorem rawFrame01Block2098_size_checked : (rawFrame01Block2098.size==256)=true := by decide +kernel
theorem rawFrame01Block2098_boundary_checked : decide (rawFrame01Block2097[rawFrame01Block2097.size-1]!.singletonWord < rawFrame01Block2098[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame01Block2098_checked

theorem rawFrame01Block2099_adjacent_checked : adjacentBlockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) (familyProgram 1) rawFrame01Block2099=true := by decide +kernel
theorem rawFrame01Block2099_checked : blockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) rawFrame01Block2099=true := adjacent_block_sound 1 (by decide) rawFrame01Block2099 rawFrame01Block2099_adjacent_checked
theorem rawFrame01Block2099_size_checked : (rawFrame01Block2099.size==256)=true := by decide +kernel
theorem rawFrame01Block2099_boundary_checked : decide (rawFrame01Block2098[rawFrame01Block2098.size-1]!.singletonWord < rawFrame01Block2099[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame01Block2099_checked

theorem rawFrame01Block2100_adjacent_checked : adjacentBlockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) (familyProgram 1) rawFrame01Block2100=true := by decide +kernel
theorem rawFrame01Block2100_checked : blockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) rawFrame01Block2100=true := adjacent_block_sound 1 (by decide) rawFrame01Block2100 rawFrame01Block2100_adjacent_checked
theorem rawFrame01Block2100_size_checked : (rawFrame01Block2100.size==256)=true := by decide +kernel
theorem rawFrame01Block2100_boundary_checked : decide (rawFrame01Block2099[rawFrame01Block2099.size-1]!.singletonWord < rawFrame01Block2100[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame01Block2100_checked

theorem rawFrame01Block2101_adjacent_checked : adjacentBlockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) (familyProgram 1) rawFrame01Block2101=true := by decide +kernel
theorem rawFrame01Block2101_checked : blockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) rawFrame01Block2101=true := adjacent_block_sound 1 (by decide) rawFrame01Block2101 rawFrame01Block2101_adjacent_checked
theorem rawFrame01Block2101_size_checked : (rawFrame01Block2101.size==256)=true := by decide +kernel
theorem rawFrame01Block2101_boundary_checked : decide (rawFrame01Block2100[rawFrame01Block2100.size-1]!.singletonWord < rawFrame01Block2101[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame01Block2101_checked

theorem rawFrame01Block2102_adjacent_checked : adjacentBlockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) (familyProgram 1) rawFrame01Block2102=true := by decide +kernel
theorem rawFrame01Block2102_checked : blockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) rawFrame01Block2102=true := adjacent_block_sound 1 (by decide) rawFrame01Block2102 rawFrame01Block2102_adjacent_checked
theorem rawFrame01Block2102_size_checked : (rawFrame01Block2102.size==256)=true := by decide +kernel
theorem rawFrame01Block2102_boundary_checked : decide (rawFrame01Block2101[rawFrame01Block2101.size-1]!.singletonWord < rawFrame01Block2102[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame01Block2102_checked

theorem rawFrame01Block2103_adjacent_checked : adjacentBlockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) (familyProgram 1) rawFrame01Block2103=true := by decide +kernel
theorem rawFrame01Block2103_checked : blockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) rawFrame01Block2103=true := adjacent_block_sound 1 (by decide) rawFrame01Block2103 rawFrame01Block2103_adjacent_checked
theorem rawFrame01Block2103_size_checked : (rawFrame01Block2103.size==256)=true := by decide +kernel
theorem rawFrame01Block2103_boundary_checked : decide (rawFrame01Block2102[rawFrame01Block2102.size-1]!.singletonWord < rawFrame01Block2103[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame01Block2103_checked

theorem rawFrame01Block2104_adjacent_checked : adjacentBlockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) (familyProgram 1) rawFrame01Block2104=true := by decide +kernel
theorem rawFrame01Block2104_checked : blockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) rawFrame01Block2104=true := adjacent_block_sound 1 (by decide) rawFrame01Block2104 rawFrame01Block2104_adjacent_checked
theorem rawFrame01Block2104_size_checked : (rawFrame01Block2104.size==256)=true := by decide +kernel
theorem rawFrame01Block2104_boundary_checked : decide (rawFrame01Block2103[rawFrame01Block2103.size-1]!.singletonWord < rawFrame01Block2104[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame01Block2104_checked

theorem rawFrame01Block2105_adjacent_checked : adjacentBlockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) (familyProgram 1) rawFrame01Block2105=true := by decide +kernel
theorem rawFrame01Block2105_checked : blockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) rawFrame01Block2105=true := adjacent_block_sound 1 (by decide) rawFrame01Block2105 rawFrame01Block2105_adjacent_checked
theorem rawFrame01Block2105_size_checked : (rawFrame01Block2105.size==256)=true := by decide +kernel
theorem rawFrame01Block2105_boundary_checked : decide (rawFrame01Block2104[rawFrame01Block2104.size-1]!.singletonWord < rawFrame01Block2105[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame01Block2105_checked

theorem rawFrame01Block2106_adjacent_checked : adjacentBlockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) (familyProgram 1) rawFrame01Block2106=true := by decide +kernel
theorem rawFrame01Block2106_checked : blockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) rawFrame01Block2106=true := adjacent_block_sound 1 (by decide) rawFrame01Block2106 rawFrame01Block2106_adjacent_checked
theorem rawFrame01Block2106_size_checked : (rawFrame01Block2106.size==256)=true := by decide +kernel
theorem rawFrame01Block2106_boundary_checked : decide (rawFrame01Block2105[rawFrame01Block2105.size-1]!.singletonWord < rawFrame01Block2106[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame01Block2106_checked

theorem rawFrame01Block2107_adjacent_checked : adjacentBlockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) (familyProgram 1) rawFrame01Block2107=true := by decide +kernel
theorem rawFrame01Block2107_checked : blockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) rawFrame01Block2107=true := adjacent_block_sound 1 (by decide) rawFrame01Block2107 rawFrame01Block2107_adjacent_checked
theorem rawFrame01Block2107_size_checked : (rawFrame01Block2107.size==256)=true := by decide +kernel
theorem rawFrame01Block2107_boundary_checked : decide (rawFrame01Block2106[rawFrame01Block2106.size-1]!.singletonWord < rawFrame01Block2107[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame01Block2107_checked

theorem rawFrame01Block2108_adjacent_checked : adjacentBlockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) (familyProgram 1) rawFrame01Block2108=true := by decide +kernel
theorem rawFrame01Block2108_checked : blockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) rawFrame01Block2108=true := adjacent_block_sound 1 (by decide) rawFrame01Block2108 rawFrame01Block2108_adjacent_checked
theorem rawFrame01Block2108_size_checked : (rawFrame01Block2108.size==256)=true := by decide +kernel
theorem rawFrame01Block2108_boundary_checked : decide (rawFrame01Block2107[rawFrame01Block2107.size-1]!.singletonWord < rawFrame01Block2108[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame01Block2108_checked

theorem rawFrame01Block2109_adjacent_checked : adjacentBlockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) (familyProgram 1) rawFrame01Block2109=true := by decide +kernel
theorem rawFrame01Block2109_checked : blockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) rawFrame01Block2109=true := adjacent_block_sound 1 (by decide) rawFrame01Block2109 rawFrame01Block2109_adjacent_checked
theorem rawFrame01Block2109_size_checked : (rawFrame01Block2109.size==256)=true := by decide +kernel
theorem rawFrame01Block2109_boundary_checked : decide (rawFrame01Block2108[rawFrame01Block2108.size-1]!.singletonWord < rawFrame01Block2109[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame01Block2109_checked

theorem rawFrame01Block2110_adjacent_checked : adjacentBlockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) (familyProgram 1) rawFrame01Block2110=true := by decide +kernel
theorem rawFrame01Block2110_checked : blockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) rawFrame01Block2110=true := adjacent_block_sound 1 (by decide) rawFrame01Block2110 rawFrame01Block2110_adjacent_checked
theorem rawFrame01Block2110_size_checked : (rawFrame01Block2110.size==256)=true := by decide +kernel
theorem rawFrame01Block2110_boundary_checked : decide (rawFrame01Block2109[rawFrame01Block2109.size-1]!.singletonWord < rawFrame01Block2110[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame01Block2110_checked

theorem rawFrame01Block2111_adjacent_checked : adjacentBlockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) (familyProgram 1) rawFrame01Block2111=true := by decide +kernel
theorem rawFrame01Block2111_checked : blockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) rawFrame01Block2111=true := adjacent_block_sound 1 (by decide) rawFrame01Block2111 rawFrame01Block2111_adjacent_checked
theorem rawFrame01Block2111_size_checked : (rawFrame01Block2111.size==256)=true := by decide +kernel
theorem rawFrame01Block2111_boundary_checked : decide (rawFrame01Block2110[rawFrame01Block2110.size-1]!.singletonWord < rawFrame01Block2111[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame01Block2111_checked

end TanukiP62.RawSyndromeCover.CertificateData
