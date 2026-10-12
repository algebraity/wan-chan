import P_6_2.output_graph_raw_syndrome_cover_verification.Frame00Part069
import P_6_2.output_graph_raw_syndrome_cover_verification.Frames
import P_6_2.output_graph_raw_syndrome_cover_verification.NormalizedTargets
import P_6_2.output_graph_raw_syndrome_cover_verification.Checks
import P_6_2.output_graph_raw_syndrome_cover_verification.AdjacentListEvaluation
import P_6_2.output_graph_raw_syndrome_cover_verification.Frame00Part068
namespace TanukiP62.RawSyndromeCover.CertificateData
open CoordinateSwapEvaluation
set_option maxHeartbeats 0
set_option maxRecDepth 100000

theorem rawFrame00Block2208_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block2208=true := by decide +kernel
theorem rawFrame00Block2208_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block2208=true := adjacent_block_sound 0 (by decide) rawFrame00Block2208 rawFrame00Block2208_adjacent_checked
theorem rawFrame00Block2208_size_checked : (rawFrame00Block2208.size==256)=true := by decide +kernel
theorem rawFrame00Block2208_boundary_checked : decide (rawFrame00Block2207[rawFrame00Block2207.size-1]!.singletonWord < rawFrame00Block2208[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block2208_checked

theorem rawFrame00Block2209_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block2209=true := by decide +kernel
theorem rawFrame00Block2209_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block2209=true := adjacent_block_sound 0 (by decide) rawFrame00Block2209 rawFrame00Block2209_adjacent_checked
theorem rawFrame00Block2209_size_checked : (rawFrame00Block2209.size==256)=true := by decide +kernel
theorem rawFrame00Block2209_boundary_checked : decide (rawFrame00Block2208[rawFrame00Block2208.size-1]!.singletonWord < rawFrame00Block2209[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block2209_checked

theorem rawFrame00Block2210_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block2210=true := by decide +kernel
theorem rawFrame00Block2210_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block2210=true := adjacent_block_sound 0 (by decide) rawFrame00Block2210 rawFrame00Block2210_adjacent_checked
theorem rawFrame00Block2210_size_checked : (rawFrame00Block2210.size==256)=true := by decide +kernel
theorem rawFrame00Block2210_boundary_checked : decide (rawFrame00Block2209[rawFrame00Block2209.size-1]!.singletonWord < rawFrame00Block2210[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block2210_checked

theorem rawFrame00Block2211_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block2211=true := by decide +kernel
theorem rawFrame00Block2211_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block2211=true := adjacent_block_sound 0 (by decide) rawFrame00Block2211 rawFrame00Block2211_adjacent_checked
theorem rawFrame00Block2211_size_checked : (rawFrame00Block2211.size==256)=true := by decide +kernel
theorem rawFrame00Block2211_boundary_checked : decide (rawFrame00Block2210[rawFrame00Block2210.size-1]!.singletonWord < rawFrame00Block2211[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block2211_checked

theorem rawFrame00Block2212_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block2212=true := by decide +kernel
theorem rawFrame00Block2212_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block2212=true := adjacent_block_sound 0 (by decide) rawFrame00Block2212 rawFrame00Block2212_adjacent_checked
theorem rawFrame00Block2212_size_checked : (rawFrame00Block2212.size==256)=true := by decide +kernel
theorem rawFrame00Block2212_boundary_checked : decide (rawFrame00Block2211[rawFrame00Block2211.size-1]!.singletonWord < rawFrame00Block2212[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block2212_checked

theorem rawFrame00Block2213_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block2213=true := by decide +kernel
theorem rawFrame00Block2213_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block2213=true := adjacent_block_sound 0 (by decide) rawFrame00Block2213 rawFrame00Block2213_adjacent_checked
theorem rawFrame00Block2213_size_checked : (rawFrame00Block2213.size==256)=true := by decide +kernel
theorem rawFrame00Block2213_boundary_checked : decide (rawFrame00Block2212[rawFrame00Block2212.size-1]!.singletonWord < rawFrame00Block2213[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block2213_checked

theorem rawFrame00Block2214_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block2214=true := by decide +kernel
theorem rawFrame00Block2214_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block2214=true := adjacent_block_sound 0 (by decide) rawFrame00Block2214 rawFrame00Block2214_adjacent_checked
theorem rawFrame00Block2214_size_checked : (rawFrame00Block2214.size==256)=true := by decide +kernel
theorem rawFrame00Block2214_boundary_checked : decide (rawFrame00Block2213[rawFrame00Block2213.size-1]!.singletonWord < rawFrame00Block2214[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block2214_checked

theorem rawFrame00Block2215_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block2215=true := by decide +kernel
theorem rawFrame00Block2215_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block2215=true := adjacent_block_sound 0 (by decide) rawFrame00Block2215 rawFrame00Block2215_adjacent_checked
theorem rawFrame00Block2215_size_checked : (rawFrame00Block2215.size==256)=true := by decide +kernel
theorem rawFrame00Block2215_boundary_checked : decide (rawFrame00Block2214[rawFrame00Block2214.size-1]!.singletonWord < rawFrame00Block2215[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block2215_checked

theorem rawFrame00Block2216_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block2216=true := by decide +kernel
theorem rawFrame00Block2216_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block2216=true := adjacent_block_sound 0 (by decide) rawFrame00Block2216 rawFrame00Block2216_adjacent_checked
theorem rawFrame00Block2216_size_checked : (rawFrame00Block2216.size==256)=true := by decide +kernel
theorem rawFrame00Block2216_boundary_checked : decide (rawFrame00Block2215[rawFrame00Block2215.size-1]!.singletonWord < rawFrame00Block2216[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block2216_checked

theorem rawFrame00Block2217_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block2217=true := by decide +kernel
theorem rawFrame00Block2217_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block2217=true := adjacent_block_sound 0 (by decide) rawFrame00Block2217 rawFrame00Block2217_adjacent_checked
theorem rawFrame00Block2217_size_checked : (rawFrame00Block2217.size==256)=true := by decide +kernel
theorem rawFrame00Block2217_boundary_checked : decide (rawFrame00Block2216[rawFrame00Block2216.size-1]!.singletonWord < rawFrame00Block2217[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block2217_checked

theorem rawFrame00Block2218_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block2218=true := by decide +kernel
theorem rawFrame00Block2218_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block2218=true := adjacent_block_sound 0 (by decide) rawFrame00Block2218 rawFrame00Block2218_adjacent_checked
theorem rawFrame00Block2218_size_checked : (rawFrame00Block2218.size==256)=true := by decide +kernel
theorem rawFrame00Block2218_boundary_checked : decide (rawFrame00Block2217[rawFrame00Block2217.size-1]!.singletonWord < rawFrame00Block2218[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block2218_checked

theorem rawFrame00Block2219_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block2219=true := by decide +kernel
theorem rawFrame00Block2219_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block2219=true := adjacent_block_sound 0 (by decide) rawFrame00Block2219 rawFrame00Block2219_adjacent_checked
theorem rawFrame00Block2219_size_checked : (rawFrame00Block2219.size==256)=true := by decide +kernel
theorem rawFrame00Block2219_boundary_checked : decide (rawFrame00Block2218[rawFrame00Block2218.size-1]!.singletonWord < rawFrame00Block2219[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block2219_checked

theorem rawFrame00Block2220_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block2220=true := by decide +kernel
theorem rawFrame00Block2220_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block2220=true := adjacent_block_sound 0 (by decide) rawFrame00Block2220 rawFrame00Block2220_adjacent_checked
theorem rawFrame00Block2220_size_checked : (rawFrame00Block2220.size==256)=true := by decide +kernel
theorem rawFrame00Block2220_boundary_checked : decide (rawFrame00Block2219[rawFrame00Block2219.size-1]!.singletonWord < rawFrame00Block2220[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block2220_checked

theorem rawFrame00Block2221_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block2221=true := by decide +kernel
theorem rawFrame00Block2221_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block2221=true := adjacent_block_sound 0 (by decide) rawFrame00Block2221 rawFrame00Block2221_adjacent_checked
theorem rawFrame00Block2221_size_checked : (rawFrame00Block2221.size==256)=true := by decide +kernel
theorem rawFrame00Block2221_boundary_checked : decide (rawFrame00Block2220[rawFrame00Block2220.size-1]!.singletonWord < rawFrame00Block2221[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block2221_checked

theorem rawFrame00Block2222_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block2222=true := by decide +kernel
theorem rawFrame00Block2222_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block2222=true := adjacent_block_sound 0 (by decide) rawFrame00Block2222 rawFrame00Block2222_adjacent_checked
theorem rawFrame00Block2222_size_checked : (rawFrame00Block2222.size==256)=true := by decide +kernel
theorem rawFrame00Block2222_boundary_checked : decide (rawFrame00Block2221[rawFrame00Block2221.size-1]!.singletonWord < rawFrame00Block2222[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block2222_checked

theorem rawFrame00Block2223_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block2223=true := by decide +kernel
theorem rawFrame00Block2223_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block2223=true := adjacent_block_sound 0 (by decide) rawFrame00Block2223 rawFrame00Block2223_adjacent_checked
theorem rawFrame00Block2223_size_checked : (rawFrame00Block2223.size==256)=true := by decide +kernel
theorem rawFrame00Block2223_boundary_checked : decide (rawFrame00Block2222[rawFrame00Block2222.size-1]!.singletonWord < rawFrame00Block2223[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block2223_checked

theorem rawFrame00Block2224_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block2224=true := by decide +kernel
theorem rawFrame00Block2224_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block2224=true := adjacent_block_sound 0 (by decide) rawFrame00Block2224 rawFrame00Block2224_adjacent_checked
theorem rawFrame00Block2224_size_checked : (rawFrame00Block2224.size==256)=true := by decide +kernel
theorem rawFrame00Block2224_boundary_checked : decide (rawFrame00Block2223[rawFrame00Block2223.size-1]!.singletonWord < rawFrame00Block2224[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block2224_checked

theorem rawFrame00Block2225_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block2225=true := by decide +kernel
theorem rawFrame00Block2225_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block2225=true := adjacent_block_sound 0 (by decide) rawFrame00Block2225 rawFrame00Block2225_adjacent_checked
theorem rawFrame00Block2225_size_checked : (rawFrame00Block2225.size==256)=true := by decide +kernel
theorem rawFrame00Block2225_boundary_checked : decide (rawFrame00Block2224[rawFrame00Block2224.size-1]!.singletonWord < rawFrame00Block2225[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block2225_checked

theorem rawFrame00Block2226_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block2226=true := by decide +kernel
theorem rawFrame00Block2226_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block2226=true := adjacent_block_sound 0 (by decide) rawFrame00Block2226 rawFrame00Block2226_adjacent_checked
theorem rawFrame00Block2226_size_checked : (rawFrame00Block2226.size==256)=true := by decide +kernel
theorem rawFrame00Block2226_boundary_checked : decide (rawFrame00Block2225[rawFrame00Block2225.size-1]!.singletonWord < rawFrame00Block2226[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block2226_checked

theorem rawFrame00Block2227_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block2227=true := by decide +kernel
theorem rawFrame00Block2227_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block2227=true := adjacent_block_sound 0 (by decide) rawFrame00Block2227 rawFrame00Block2227_adjacent_checked
theorem rawFrame00Block2227_size_checked : (rawFrame00Block2227.size==256)=true := by decide +kernel
theorem rawFrame00Block2227_boundary_checked : decide (rawFrame00Block2226[rawFrame00Block2226.size-1]!.singletonWord < rawFrame00Block2227[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block2227_checked

theorem rawFrame00Block2228_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block2228=true := by decide +kernel
theorem rawFrame00Block2228_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block2228=true := adjacent_block_sound 0 (by decide) rawFrame00Block2228 rawFrame00Block2228_adjacent_checked
theorem rawFrame00Block2228_size_checked : (rawFrame00Block2228.size==256)=true := by decide +kernel
theorem rawFrame00Block2228_boundary_checked : decide (rawFrame00Block2227[rawFrame00Block2227.size-1]!.singletonWord < rawFrame00Block2228[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block2228_checked

theorem rawFrame00Block2229_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block2229=true := by decide +kernel
theorem rawFrame00Block2229_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block2229=true := adjacent_block_sound 0 (by decide) rawFrame00Block2229 rawFrame00Block2229_adjacent_checked
theorem rawFrame00Block2229_size_checked : (rawFrame00Block2229.size==256)=true := by decide +kernel
theorem rawFrame00Block2229_boundary_checked : decide (rawFrame00Block2228[rawFrame00Block2228.size-1]!.singletonWord < rawFrame00Block2229[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block2229_checked

theorem rawFrame00Block2230_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block2230=true := by decide +kernel
theorem rawFrame00Block2230_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block2230=true := adjacent_block_sound 0 (by decide) rawFrame00Block2230 rawFrame00Block2230_adjacent_checked
theorem rawFrame00Block2230_size_checked : (rawFrame00Block2230.size==256)=true := by decide +kernel
theorem rawFrame00Block2230_boundary_checked : decide (rawFrame00Block2229[rawFrame00Block2229.size-1]!.singletonWord < rawFrame00Block2230[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block2230_checked

theorem rawFrame00Block2231_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block2231=true := by decide +kernel
theorem rawFrame00Block2231_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block2231=true := adjacent_block_sound 0 (by decide) rawFrame00Block2231 rawFrame00Block2231_adjacent_checked
theorem rawFrame00Block2231_size_checked : (rawFrame00Block2231.size==256)=true := by decide +kernel
theorem rawFrame00Block2231_boundary_checked : decide (rawFrame00Block2230[rawFrame00Block2230.size-1]!.singletonWord < rawFrame00Block2231[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block2231_checked

theorem rawFrame00Block2232_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block2232=true := by decide +kernel
theorem rawFrame00Block2232_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block2232=true := adjacent_block_sound 0 (by decide) rawFrame00Block2232 rawFrame00Block2232_adjacent_checked
theorem rawFrame00Block2232_size_checked : (rawFrame00Block2232.size==256)=true := by decide +kernel
theorem rawFrame00Block2232_boundary_checked : decide (rawFrame00Block2231[rawFrame00Block2231.size-1]!.singletonWord < rawFrame00Block2232[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block2232_checked

theorem rawFrame00Block2233_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block2233=true := by decide +kernel
theorem rawFrame00Block2233_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block2233=true := adjacent_block_sound 0 (by decide) rawFrame00Block2233 rawFrame00Block2233_adjacent_checked
theorem rawFrame00Block2233_size_checked : (rawFrame00Block2233.size==256)=true := by decide +kernel
theorem rawFrame00Block2233_boundary_checked : decide (rawFrame00Block2232[rawFrame00Block2232.size-1]!.singletonWord < rawFrame00Block2233[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block2233_checked

theorem rawFrame00Block2234_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block2234=true := by decide +kernel
theorem rawFrame00Block2234_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block2234=true := adjacent_block_sound 0 (by decide) rawFrame00Block2234 rawFrame00Block2234_adjacent_checked
theorem rawFrame00Block2234_size_checked : (rawFrame00Block2234.size==256)=true := by decide +kernel
theorem rawFrame00Block2234_boundary_checked : decide (rawFrame00Block2233[rawFrame00Block2233.size-1]!.singletonWord < rawFrame00Block2234[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block2234_checked

theorem rawFrame00Block2235_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block2235=true := by decide +kernel
theorem rawFrame00Block2235_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block2235=true := adjacent_block_sound 0 (by decide) rawFrame00Block2235 rawFrame00Block2235_adjacent_checked
theorem rawFrame00Block2235_size_checked : (rawFrame00Block2235.size==256)=true := by decide +kernel
theorem rawFrame00Block2235_boundary_checked : decide (rawFrame00Block2234[rawFrame00Block2234.size-1]!.singletonWord < rawFrame00Block2235[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block2235_checked

theorem rawFrame00Block2236_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block2236=true := by decide +kernel
theorem rawFrame00Block2236_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block2236=true := adjacent_block_sound 0 (by decide) rawFrame00Block2236 rawFrame00Block2236_adjacent_checked
theorem rawFrame00Block2236_size_checked : (rawFrame00Block2236.size==256)=true := by decide +kernel
theorem rawFrame00Block2236_boundary_checked : decide (rawFrame00Block2235[rawFrame00Block2235.size-1]!.singletonWord < rawFrame00Block2236[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block2236_checked

theorem rawFrame00Block2237_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block2237=true := by decide +kernel
theorem rawFrame00Block2237_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block2237=true := adjacent_block_sound 0 (by decide) rawFrame00Block2237 rawFrame00Block2237_adjacent_checked
theorem rawFrame00Block2237_size_checked : (rawFrame00Block2237.size==256)=true := by decide +kernel
theorem rawFrame00Block2237_boundary_checked : decide (rawFrame00Block2236[rawFrame00Block2236.size-1]!.singletonWord < rawFrame00Block2237[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block2237_checked

theorem rawFrame00Block2238_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block2238=true := by decide +kernel
theorem rawFrame00Block2238_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block2238=true := adjacent_block_sound 0 (by decide) rawFrame00Block2238 rawFrame00Block2238_adjacent_checked
theorem rawFrame00Block2238_size_checked : (rawFrame00Block2238.size==256)=true := by decide +kernel
theorem rawFrame00Block2238_boundary_checked : decide (rawFrame00Block2237[rawFrame00Block2237.size-1]!.singletonWord < rawFrame00Block2238[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block2238_checked

theorem rawFrame00Block2239_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block2239=true := by decide +kernel
theorem rawFrame00Block2239_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block2239=true := adjacent_block_sound 0 (by decide) rawFrame00Block2239 rawFrame00Block2239_adjacent_checked
theorem rawFrame00Block2239_size_checked : (rawFrame00Block2239.size==256)=true := by decide +kernel
theorem rawFrame00Block2239_boundary_checked : decide (rawFrame00Block2238[rawFrame00Block2238.size-1]!.singletonWord < rawFrame00Block2239[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block2239_checked

end TanukiP62.RawSyndromeCover.CertificateData
