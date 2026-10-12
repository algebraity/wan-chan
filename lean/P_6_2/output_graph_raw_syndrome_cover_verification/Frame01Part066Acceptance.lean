import P_6_2.output_graph_raw_syndrome_cover_verification.Frame01Part066
import P_6_2.output_graph_raw_syndrome_cover_verification.Frames
import P_6_2.output_graph_raw_syndrome_cover_verification.NormalizedTargets
import P_6_2.output_graph_raw_syndrome_cover_verification.Checks
import P_6_2.output_graph_raw_syndrome_cover_verification.AdjacentListEvaluation
import P_6_2.output_graph_raw_syndrome_cover_verification.Frame01Part065
namespace TanukiP62.RawSyndromeCover.CertificateData
open CoordinateSwapEvaluation
set_option maxHeartbeats 0
set_option maxRecDepth 100000

theorem rawFrame01Block2112_adjacent_checked : adjacentBlockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) (familyProgram 1) rawFrame01Block2112=true := by decide +kernel
theorem rawFrame01Block2112_checked : blockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) rawFrame01Block2112=true := adjacent_block_sound 1 (by decide) rawFrame01Block2112 rawFrame01Block2112_adjacent_checked
theorem rawFrame01Block2112_size_checked : (rawFrame01Block2112.size==256)=true := by decide +kernel
theorem rawFrame01Block2112_boundary_checked : decide (rawFrame01Block2111[rawFrame01Block2111.size-1]!.singletonWord < rawFrame01Block2112[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame01Block2112_checked

theorem rawFrame01Block2113_adjacent_checked : adjacentBlockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) (familyProgram 1) rawFrame01Block2113=true := by decide +kernel
theorem rawFrame01Block2113_checked : blockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) rawFrame01Block2113=true := adjacent_block_sound 1 (by decide) rawFrame01Block2113 rawFrame01Block2113_adjacent_checked
theorem rawFrame01Block2113_size_checked : (rawFrame01Block2113.size==256)=true := by decide +kernel
theorem rawFrame01Block2113_boundary_checked : decide (rawFrame01Block2112[rawFrame01Block2112.size-1]!.singletonWord < rawFrame01Block2113[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame01Block2113_checked

theorem rawFrame01Block2114_adjacent_checked : adjacentBlockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) (familyProgram 1) rawFrame01Block2114=true := by decide +kernel
theorem rawFrame01Block2114_checked : blockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) rawFrame01Block2114=true := adjacent_block_sound 1 (by decide) rawFrame01Block2114 rawFrame01Block2114_adjacent_checked
theorem rawFrame01Block2114_size_checked : (rawFrame01Block2114.size==256)=true := by decide +kernel
theorem rawFrame01Block2114_boundary_checked : decide (rawFrame01Block2113[rawFrame01Block2113.size-1]!.singletonWord < rawFrame01Block2114[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame01Block2114_checked

theorem rawFrame01Block2115_adjacent_checked : adjacentBlockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) (familyProgram 1) rawFrame01Block2115=true := by decide +kernel
theorem rawFrame01Block2115_checked : blockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) rawFrame01Block2115=true := adjacent_block_sound 1 (by decide) rawFrame01Block2115 rawFrame01Block2115_adjacent_checked
theorem rawFrame01Block2115_size_checked : (rawFrame01Block2115.size==256)=true := by decide +kernel
theorem rawFrame01Block2115_boundary_checked : decide (rawFrame01Block2114[rawFrame01Block2114.size-1]!.singletonWord < rawFrame01Block2115[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame01Block2115_checked

theorem rawFrame01Block2116_adjacent_checked : adjacentBlockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) (familyProgram 1) rawFrame01Block2116=true := by decide +kernel
theorem rawFrame01Block2116_checked : blockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) rawFrame01Block2116=true := adjacent_block_sound 1 (by decide) rawFrame01Block2116 rawFrame01Block2116_adjacent_checked
theorem rawFrame01Block2116_size_checked : (rawFrame01Block2116.size==256)=true := by decide +kernel
theorem rawFrame01Block2116_boundary_checked : decide (rawFrame01Block2115[rawFrame01Block2115.size-1]!.singletonWord < rawFrame01Block2116[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame01Block2116_checked

theorem rawFrame01Block2117_adjacent_checked : adjacentBlockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) (familyProgram 1) rawFrame01Block2117=true := by decide +kernel
theorem rawFrame01Block2117_checked : blockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) rawFrame01Block2117=true := adjacent_block_sound 1 (by decide) rawFrame01Block2117 rawFrame01Block2117_adjacent_checked
theorem rawFrame01Block2117_size_checked : (rawFrame01Block2117.size==256)=true := by decide +kernel
theorem rawFrame01Block2117_boundary_checked : decide (rawFrame01Block2116[rawFrame01Block2116.size-1]!.singletonWord < rawFrame01Block2117[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame01Block2117_checked

theorem rawFrame01Block2118_adjacent_checked : adjacentBlockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) (familyProgram 1) rawFrame01Block2118=true := by decide +kernel
theorem rawFrame01Block2118_checked : blockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) rawFrame01Block2118=true := adjacent_block_sound 1 (by decide) rawFrame01Block2118 rawFrame01Block2118_adjacent_checked
theorem rawFrame01Block2118_size_checked : (rawFrame01Block2118.size==256)=true := by decide +kernel
theorem rawFrame01Block2118_boundary_checked : decide (rawFrame01Block2117[rawFrame01Block2117.size-1]!.singletonWord < rawFrame01Block2118[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame01Block2118_checked

theorem rawFrame01Block2119_adjacent_checked : adjacentBlockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) (familyProgram 1) rawFrame01Block2119=true := by decide +kernel
theorem rawFrame01Block2119_checked : blockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) rawFrame01Block2119=true := adjacent_block_sound 1 (by decide) rawFrame01Block2119 rawFrame01Block2119_adjacent_checked
theorem rawFrame01Block2119_size_checked : (rawFrame01Block2119.size==256)=true := by decide +kernel
theorem rawFrame01Block2119_boundary_checked : decide (rawFrame01Block2118[rawFrame01Block2118.size-1]!.singletonWord < rawFrame01Block2119[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame01Block2119_checked

theorem rawFrame01Block2120_adjacent_checked : adjacentBlockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) (familyProgram 1) rawFrame01Block2120=true := by decide +kernel
theorem rawFrame01Block2120_checked : blockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) rawFrame01Block2120=true := adjacent_block_sound 1 (by decide) rawFrame01Block2120 rawFrame01Block2120_adjacent_checked
theorem rawFrame01Block2120_size_checked : (rawFrame01Block2120.size==256)=true := by decide +kernel
theorem rawFrame01Block2120_boundary_checked : decide (rawFrame01Block2119[rawFrame01Block2119.size-1]!.singletonWord < rawFrame01Block2120[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame01Block2120_checked

theorem rawFrame01Block2121_adjacent_checked : adjacentBlockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) (familyProgram 1) rawFrame01Block2121=true := by decide +kernel
theorem rawFrame01Block2121_checked : blockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) rawFrame01Block2121=true := adjacent_block_sound 1 (by decide) rawFrame01Block2121 rawFrame01Block2121_adjacent_checked
theorem rawFrame01Block2121_size_checked : (rawFrame01Block2121.size==256)=true := by decide +kernel
theorem rawFrame01Block2121_boundary_checked : decide (rawFrame01Block2120[rawFrame01Block2120.size-1]!.singletonWord < rawFrame01Block2121[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame01Block2121_checked

theorem rawFrame01Block2122_adjacent_checked : adjacentBlockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) (familyProgram 1) rawFrame01Block2122=true := by decide +kernel
theorem rawFrame01Block2122_checked : blockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) rawFrame01Block2122=true := adjacent_block_sound 1 (by decide) rawFrame01Block2122 rawFrame01Block2122_adjacent_checked
theorem rawFrame01Block2122_size_checked : (rawFrame01Block2122.size==256)=true := by decide +kernel
theorem rawFrame01Block2122_boundary_checked : decide (rawFrame01Block2121[rawFrame01Block2121.size-1]!.singletonWord < rawFrame01Block2122[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame01Block2122_checked

theorem rawFrame01Block2123_adjacent_checked : adjacentBlockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) (familyProgram 1) rawFrame01Block2123=true := by decide +kernel
theorem rawFrame01Block2123_checked : blockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) rawFrame01Block2123=true := adjacent_block_sound 1 (by decide) rawFrame01Block2123 rawFrame01Block2123_adjacent_checked
theorem rawFrame01Block2123_size_checked : (rawFrame01Block2123.size==256)=true := by decide +kernel
theorem rawFrame01Block2123_boundary_checked : decide (rawFrame01Block2122[rawFrame01Block2122.size-1]!.singletonWord < rawFrame01Block2123[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame01Block2123_checked

theorem rawFrame01Block2124_adjacent_checked : adjacentBlockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) (familyProgram 1) rawFrame01Block2124=true := by decide +kernel
theorem rawFrame01Block2124_checked : blockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) rawFrame01Block2124=true := adjacent_block_sound 1 (by decide) rawFrame01Block2124 rawFrame01Block2124_adjacent_checked
theorem rawFrame01Block2124_size_checked : (rawFrame01Block2124.size==256)=true := by decide +kernel
theorem rawFrame01Block2124_boundary_checked : decide (rawFrame01Block2123[rawFrame01Block2123.size-1]!.singletonWord < rawFrame01Block2124[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame01Block2124_checked

theorem rawFrame01Block2125_adjacent_checked : adjacentBlockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) (familyProgram 1) rawFrame01Block2125=true := by decide +kernel
theorem rawFrame01Block2125_checked : blockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) rawFrame01Block2125=true := adjacent_block_sound 1 (by decide) rawFrame01Block2125 rawFrame01Block2125_adjacent_checked
theorem rawFrame01Block2125_size_checked : (rawFrame01Block2125.size==256)=true := by decide +kernel
theorem rawFrame01Block2125_boundary_checked : decide (rawFrame01Block2124[rawFrame01Block2124.size-1]!.singletonWord < rawFrame01Block2125[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame01Block2125_checked

theorem rawFrame01Block2126_adjacent_checked : adjacentBlockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) (familyProgram 1) rawFrame01Block2126=true := by decide +kernel
theorem rawFrame01Block2126_checked : blockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) rawFrame01Block2126=true := adjacent_block_sound 1 (by decide) rawFrame01Block2126 rawFrame01Block2126_adjacent_checked
theorem rawFrame01Block2126_size_checked : (rawFrame01Block2126.size==256)=true := by decide +kernel
theorem rawFrame01Block2126_boundary_checked : decide (rawFrame01Block2125[rawFrame01Block2125.size-1]!.singletonWord < rawFrame01Block2126[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame01Block2126_checked

theorem rawFrame01Block2127_adjacent_checked : adjacentBlockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) (familyProgram 1) rawFrame01Block2127=true := by decide +kernel
theorem rawFrame01Block2127_checked : blockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) rawFrame01Block2127=true := adjacent_block_sound 1 (by decide) rawFrame01Block2127 rawFrame01Block2127_adjacent_checked
theorem rawFrame01Block2127_size_checked : (rawFrame01Block2127.size==256)=true := by decide +kernel
theorem rawFrame01Block2127_boundary_checked : decide (rawFrame01Block2126[rawFrame01Block2126.size-1]!.singletonWord < rawFrame01Block2127[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame01Block2127_checked

theorem rawFrame01Block2128_adjacent_checked : adjacentBlockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) (familyProgram 1) rawFrame01Block2128=true := by decide +kernel
theorem rawFrame01Block2128_checked : blockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) rawFrame01Block2128=true := adjacent_block_sound 1 (by decide) rawFrame01Block2128 rawFrame01Block2128_adjacent_checked
theorem rawFrame01Block2128_size_checked : (rawFrame01Block2128.size==256)=true := by decide +kernel
theorem rawFrame01Block2128_boundary_checked : decide (rawFrame01Block2127[rawFrame01Block2127.size-1]!.singletonWord < rawFrame01Block2128[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame01Block2128_checked

theorem rawFrame01Block2129_adjacent_checked : adjacentBlockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) (familyProgram 1) rawFrame01Block2129=true := by decide +kernel
theorem rawFrame01Block2129_checked : blockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) rawFrame01Block2129=true := adjacent_block_sound 1 (by decide) rawFrame01Block2129 rawFrame01Block2129_adjacent_checked
theorem rawFrame01Block2129_size_checked : (rawFrame01Block2129.size==256)=true := by decide +kernel
theorem rawFrame01Block2129_boundary_checked : decide (rawFrame01Block2128[rawFrame01Block2128.size-1]!.singletonWord < rawFrame01Block2129[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame01Block2129_checked

theorem rawFrame01Block2130_adjacent_checked : adjacentBlockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) (familyProgram 1) rawFrame01Block2130=true := by decide +kernel
theorem rawFrame01Block2130_checked : blockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) rawFrame01Block2130=true := adjacent_block_sound 1 (by decide) rawFrame01Block2130 rawFrame01Block2130_adjacent_checked
theorem rawFrame01Block2130_size_checked : (rawFrame01Block2130.size==256)=true := by decide +kernel
theorem rawFrame01Block2130_boundary_checked : decide (rawFrame01Block2129[rawFrame01Block2129.size-1]!.singletonWord < rawFrame01Block2130[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame01Block2130_checked

theorem rawFrame01Block2131_adjacent_checked : adjacentBlockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) (familyProgram 1) rawFrame01Block2131=true := by decide +kernel
theorem rawFrame01Block2131_checked : blockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) rawFrame01Block2131=true := adjacent_block_sound 1 (by decide) rawFrame01Block2131 rawFrame01Block2131_adjacent_checked
theorem rawFrame01Block2131_size_checked : (rawFrame01Block2131.size==256)=true := by decide +kernel
theorem rawFrame01Block2131_boundary_checked : decide (rawFrame01Block2130[rawFrame01Block2130.size-1]!.singletonWord < rawFrame01Block2131[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame01Block2131_checked

theorem rawFrame01Block2132_adjacent_checked : adjacentBlockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) (familyProgram 1) rawFrame01Block2132=true := by decide +kernel
theorem rawFrame01Block2132_checked : blockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) rawFrame01Block2132=true := adjacent_block_sound 1 (by decide) rawFrame01Block2132 rawFrame01Block2132_adjacent_checked
theorem rawFrame01Block2132_size_checked : (rawFrame01Block2132.size==256)=true := by decide +kernel
theorem rawFrame01Block2132_boundary_checked : decide (rawFrame01Block2131[rawFrame01Block2131.size-1]!.singletonWord < rawFrame01Block2132[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame01Block2132_checked

theorem rawFrame01Block2133_adjacent_checked : adjacentBlockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) (familyProgram 1) rawFrame01Block2133=true := by decide +kernel
theorem rawFrame01Block2133_checked : blockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) rawFrame01Block2133=true := adjacent_block_sound 1 (by decide) rawFrame01Block2133 rawFrame01Block2133_adjacent_checked
theorem rawFrame01Block2133_size_checked : (rawFrame01Block2133.size==256)=true := by decide +kernel
theorem rawFrame01Block2133_boundary_checked : decide (rawFrame01Block2132[rawFrame01Block2132.size-1]!.singletonWord < rawFrame01Block2133[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame01Block2133_checked

theorem rawFrame01Block2134_adjacent_checked : adjacentBlockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) (familyProgram 1) rawFrame01Block2134=true := by decide +kernel
theorem rawFrame01Block2134_checked : blockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) rawFrame01Block2134=true := adjacent_block_sound 1 (by decide) rawFrame01Block2134 rawFrame01Block2134_adjacent_checked
theorem rawFrame01Block2134_size_checked : (rawFrame01Block2134.size==256)=true := by decide +kernel
theorem rawFrame01Block2134_boundary_checked : decide (rawFrame01Block2133[rawFrame01Block2133.size-1]!.singletonWord < rawFrame01Block2134[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame01Block2134_checked

theorem rawFrame01Block2135_adjacent_checked : adjacentBlockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) (familyProgram 1) rawFrame01Block2135=true := by decide +kernel
theorem rawFrame01Block2135_checked : blockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) rawFrame01Block2135=true := adjacent_block_sound 1 (by decide) rawFrame01Block2135 rawFrame01Block2135_adjacent_checked
theorem rawFrame01Block2135_size_checked : (rawFrame01Block2135.size==256)=true := by decide +kernel
theorem rawFrame01Block2135_boundary_checked : decide (rawFrame01Block2134[rawFrame01Block2134.size-1]!.singletonWord < rawFrame01Block2135[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame01Block2135_checked

theorem rawFrame01Block2136_adjacent_checked : adjacentBlockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) (familyProgram 1) rawFrame01Block2136=true := by decide +kernel
theorem rawFrame01Block2136_checked : blockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) rawFrame01Block2136=true := adjacent_block_sound 1 (by decide) rawFrame01Block2136 rawFrame01Block2136_adjacent_checked
theorem rawFrame01Block2136_size_checked : (rawFrame01Block2136.size==256)=true := by decide +kernel
theorem rawFrame01Block2136_boundary_checked : decide (rawFrame01Block2135[rawFrame01Block2135.size-1]!.singletonWord < rawFrame01Block2136[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame01Block2136_checked

theorem rawFrame01Block2137_adjacent_checked : adjacentBlockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) (familyProgram 1) rawFrame01Block2137=true := by decide +kernel
theorem rawFrame01Block2137_checked : blockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) rawFrame01Block2137=true := adjacent_block_sound 1 (by decide) rawFrame01Block2137 rawFrame01Block2137_adjacent_checked
theorem rawFrame01Block2137_size_checked : (rawFrame01Block2137.size==256)=true := by decide +kernel
theorem rawFrame01Block2137_boundary_checked : decide (rawFrame01Block2136[rawFrame01Block2136.size-1]!.singletonWord < rawFrame01Block2137[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame01Block2137_checked

theorem rawFrame01Block2138_adjacent_checked : adjacentBlockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) (familyProgram 1) rawFrame01Block2138=true := by decide +kernel
theorem rawFrame01Block2138_checked : blockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) rawFrame01Block2138=true := adjacent_block_sound 1 (by decide) rawFrame01Block2138 rawFrame01Block2138_adjacent_checked
theorem rawFrame01Block2138_size_checked : (rawFrame01Block2138.size==256)=true := by decide +kernel
theorem rawFrame01Block2138_boundary_checked : decide (rawFrame01Block2137[rawFrame01Block2137.size-1]!.singletonWord < rawFrame01Block2138[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame01Block2138_checked

theorem rawFrame01Block2139_adjacent_checked : adjacentBlockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) (familyProgram 1) rawFrame01Block2139=true := by decide +kernel
theorem rawFrame01Block2139_checked : blockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) rawFrame01Block2139=true := adjacent_block_sound 1 (by decide) rawFrame01Block2139 rawFrame01Block2139_adjacent_checked
theorem rawFrame01Block2139_size_checked : (rawFrame01Block2139.size==256)=true := by decide +kernel
theorem rawFrame01Block2139_boundary_checked : decide (rawFrame01Block2138[rawFrame01Block2138.size-1]!.singletonWord < rawFrame01Block2139[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame01Block2139_checked

theorem rawFrame01Block2140_adjacent_checked : adjacentBlockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) (familyProgram 1) rawFrame01Block2140=true := by decide +kernel
theorem rawFrame01Block2140_checked : blockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) rawFrame01Block2140=true := adjacent_block_sound 1 (by decide) rawFrame01Block2140 rawFrame01Block2140_adjacent_checked
theorem rawFrame01Block2140_size_checked : (rawFrame01Block2140.size==256)=true := by decide +kernel
theorem rawFrame01Block2140_boundary_checked : decide (rawFrame01Block2139[rawFrame01Block2139.size-1]!.singletonWord < rawFrame01Block2140[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame01Block2140_checked

theorem rawFrame01Block2141_adjacent_checked : adjacentBlockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) (familyProgram 1) rawFrame01Block2141=true := by decide +kernel
theorem rawFrame01Block2141_checked : blockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) rawFrame01Block2141=true := adjacent_block_sound 1 (by decide) rawFrame01Block2141 rawFrame01Block2141_adjacent_checked
theorem rawFrame01Block2141_size_checked : (rawFrame01Block2141.size==256)=true := by decide +kernel
theorem rawFrame01Block2141_boundary_checked : decide (rawFrame01Block2140[rawFrame01Block2140.size-1]!.singletonWord < rawFrame01Block2141[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame01Block2141_checked

theorem rawFrame01Block2142_adjacent_checked : adjacentBlockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) (familyProgram 1) rawFrame01Block2142=true := by decide +kernel
theorem rawFrame01Block2142_checked : blockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) rawFrame01Block2142=true := adjacent_block_sound 1 (by decide) rawFrame01Block2142 rawFrame01Block2142_adjacent_checked
theorem rawFrame01Block2142_size_checked : (rawFrame01Block2142.size==256)=true := by decide +kernel
theorem rawFrame01Block2142_boundary_checked : decide (rawFrame01Block2141[rawFrame01Block2141.size-1]!.singletonWord < rawFrame01Block2142[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame01Block2142_checked

theorem rawFrame01Block2143_adjacent_checked : adjacentBlockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) (familyProgram 1) rawFrame01Block2143=true := by decide +kernel
theorem rawFrame01Block2143_checked : blockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) rawFrame01Block2143=true := adjacent_block_sound 1 (by decide) rawFrame01Block2143 rawFrame01Block2143_adjacent_checked
theorem rawFrame01Block2143_size_checked : (rawFrame01Block2143.size==256)=true := by decide +kernel
theorem rawFrame01Block2143_boundary_checked : decide (rawFrame01Block2142[rawFrame01Block2142.size-1]!.singletonWord < rawFrame01Block2143[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame01Block2143_checked

end TanukiP62.RawSyndromeCover.CertificateData
