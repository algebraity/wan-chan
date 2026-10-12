import P_6_2.output_graph_raw_syndrome_cover_verification.Frame00Part064
import P_6_2.output_graph_raw_syndrome_cover_verification.Frames
import P_6_2.output_graph_raw_syndrome_cover_verification.NormalizedTargets
import P_6_2.output_graph_raw_syndrome_cover_verification.Checks
import P_6_2.output_graph_raw_syndrome_cover_verification.AdjacentListEvaluation
import P_6_2.output_graph_raw_syndrome_cover_verification.Frame00Part063
namespace TanukiP62.RawSyndromeCover.CertificateData
open CoordinateSwapEvaluation
set_option maxHeartbeats 0
set_option maxRecDepth 100000

theorem rawFrame00Block2048_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block2048=true := by decide +kernel
theorem rawFrame00Block2048_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block2048=true := adjacent_block_sound 0 (by decide) rawFrame00Block2048 rawFrame00Block2048_adjacent_checked
theorem rawFrame00Block2048_size_checked : (rawFrame00Block2048.size==256)=true := by decide +kernel
theorem rawFrame00Block2048_boundary_checked : decide (rawFrame00Block2047[rawFrame00Block2047.size-1]!.singletonWord < rawFrame00Block2048[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block2048_checked

theorem rawFrame00Block2049_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block2049=true := by decide +kernel
theorem rawFrame00Block2049_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block2049=true := adjacent_block_sound 0 (by decide) rawFrame00Block2049 rawFrame00Block2049_adjacent_checked
theorem rawFrame00Block2049_size_checked : (rawFrame00Block2049.size==256)=true := by decide +kernel
theorem rawFrame00Block2049_boundary_checked : decide (rawFrame00Block2048[rawFrame00Block2048.size-1]!.singletonWord < rawFrame00Block2049[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block2049_checked

theorem rawFrame00Block2050_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block2050=true := by decide +kernel
theorem rawFrame00Block2050_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block2050=true := adjacent_block_sound 0 (by decide) rawFrame00Block2050 rawFrame00Block2050_adjacent_checked
theorem rawFrame00Block2050_size_checked : (rawFrame00Block2050.size==256)=true := by decide +kernel
theorem rawFrame00Block2050_boundary_checked : decide (rawFrame00Block2049[rawFrame00Block2049.size-1]!.singletonWord < rawFrame00Block2050[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block2050_checked

theorem rawFrame00Block2051_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block2051=true := by decide +kernel
theorem rawFrame00Block2051_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block2051=true := adjacent_block_sound 0 (by decide) rawFrame00Block2051 rawFrame00Block2051_adjacent_checked
theorem rawFrame00Block2051_size_checked : (rawFrame00Block2051.size==256)=true := by decide +kernel
theorem rawFrame00Block2051_boundary_checked : decide (rawFrame00Block2050[rawFrame00Block2050.size-1]!.singletonWord < rawFrame00Block2051[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block2051_checked

theorem rawFrame00Block2052_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block2052=true := by decide +kernel
theorem rawFrame00Block2052_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block2052=true := adjacent_block_sound 0 (by decide) rawFrame00Block2052 rawFrame00Block2052_adjacent_checked
theorem rawFrame00Block2052_size_checked : (rawFrame00Block2052.size==256)=true := by decide +kernel
theorem rawFrame00Block2052_boundary_checked : decide (rawFrame00Block2051[rawFrame00Block2051.size-1]!.singletonWord < rawFrame00Block2052[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block2052_checked

theorem rawFrame00Block2053_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block2053=true := by decide +kernel
theorem rawFrame00Block2053_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block2053=true := adjacent_block_sound 0 (by decide) rawFrame00Block2053 rawFrame00Block2053_adjacent_checked
theorem rawFrame00Block2053_size_checked : (rawFrame00Block2053.size==256)=true := by decide +kernel
theorem rawFrame00Block2053_boundary_checked : decide (rawFrame00Block2052[rawFrame00Block2052.size-1]!.singletonWord < rawFrame00Block2053[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block2053_checked

theorem rawFrame00Block2054_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block2054=true := by decide +kernel
theorem rawFrame00Block2054_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block2054=true := adjacent_block_sound 0 (by decide) rawFrame00Block2054 rawFrame00Block2054_adjacent_checked
theorem rawFrame00Block2054_size_checked : (rawFrame00Block2054.size==256)=true := by decide +kernel
theorem rawFrame00Block2054_boundary_checked : decide (rawFrame00Block2053[rawFrame00Block2053.size-1]!.singletonWord < rawFrame00Block2054[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block2054_checked

theorem rawFrame00Block2055_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block2055=true := by decide +kernel
theorem rawFrame00Block2055_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block2055=true := adjacent_block_sound 0 (by decide) rawFrame00Block2055 rawFrame00Block2055_adjacent_checked
theorem rawFrame00Block2055_size_checked : (rawFrame00Block2055.size==256)=true := by decide +kernel
theorem rawFrame00Block2055_boundary_checked : decide (rawFrame00Block2054[rawFrame00Block2054.size-1]!.singletonWord < rawFrame00Block2055[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block2055_checked

theorem rawFrame00Block2056_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block2056=true := by decide +kernel
theorem rawFrame00Block2056_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block2056=true := adjacent_block_sound 0 (by decide) rawFrame00Block2056 rawFrame00Block2056_adjacent_checked
theorem rawFrame00Block2056_size_checked : (rawFrame00Block2056.size==256)=true := by decide +kernel
theorem rawFrame00Block2056_boundary_checked : decide (rawFrame00Block2055[rawFrame00Block2055.size-1]!.singletonWord < rawFrame00Block2056[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block2056_checked

theorem rawFrame00Block2057_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block2057=true := by decide +kernel
theorem rawFrame00Block2057_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block2057=true := adjacent_block_sound 0 (by decide) rawFrame00Block2057 rawFrame00Block2057_adjacent_checked
theorem rawFrame00Block2057_size_checked : (rawFrame00Block2057.size==256)=true := by decide +kernel
theorem rawFrame00Block2057_boundary_checked : decide (rawFrame00Block2056[rawFrame00Block2056.size-1]!.singletonWord < rawFrame00Block2057[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block2057_checked

theorem rawFrame00Block2058_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block2058=true := by decide +kernel
theorem rawFrame00Block2058_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block2058=true := adjacent_block_sound 0 (by decide) rawFrame00Block2058 rawFrame00Block2058_adjacent_checked
theorem rawFrame00Block2058_size_checked : (rawFrame00Block2058.size==256)=true := by decide +kernel
theorem rawFrame00Block2058_boundary_checked : decide (rawFrame00Block2057[rawFrame00Block2057.size-1]!.singletonWord < rawFrame00Block2058[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block2058_checked

theorem rawFrame00Block2059_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block2059=true := by decide +kernel
theorem rawFrame00Block2059_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block2059=true := adjacent_block_sound 0 (by decide) rawFrame00Block2059 rawFrame00Block2059_adjacent_checked
theorem rawFrame00Block2059_size_checked : (rawFrame00Block2059.size==256)=true := by decide +kernel
theorem rawFrame00Block2059_boundary_checked : decide (rawFrame00Block2058[rawFrame00Block2058.size-1]!.singletonWord < rawFrame00Block2059[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block2059_checked

theorem rawFrame00Block2060_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block2060=true := by decide +kernel
theorem rawFrame00Block2060_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block2060=true := adjacent_block_sound 0 (by decide) rawFrame00Block2060 rawFrame00Block2060_adjacent_checked
theorem rawFrame00Block2060_size_checked : (rawFrame00Block2060.size==256)=true := by decide +kernel
theorem rawFrame00Block2060_boundary_checked : decide (rawFrame00Block2059[rawFrame00Block2059.size-1]!.singletonWord < rawFrame00Block2060[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block2060_checked

theorem rawFrame00Block2061_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block2061=true := by decide +kernel
theorem rawFrame00Block2061_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block2061=true := adjacent_block_sound 0 (by decide) rawFrame00Block2061 rawFrame00Block2061_adjacent_checked
theorem rawFrame00Block2061_size_checked : (rawFrame00Block2061.size==256)=true := by decide +kernel
theorem rawFrame00Block2061_boundary_checked : decide (rawFrame00Block2060[rawFrame00Block2060.size-1]!.singletonWord < rawFrame00Block2061[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block2061_checked

theorem rawFrame00Block2062_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block2062=true := by decide +kernel
theorem rawFrame00Block2062_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block2062=true := adjacent_block_sound 0 (by decide) rawFrame00Block2062 rawFrame00Block2062_adjacent_checked
theorem rawFrame00Block2062_size_checked : (rawFrame00Block2062.size==256)=true := by decide +kernel
theorem rawFrame00Block2062_boundary_checked : decide (rawFrame00Block2061[rawFrame00Block2061.size-1]!.singletonWord < rawFrame00Block2062[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block2062_checked

theorem rawFrame00Block2063_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block2063=true := by decide +kernel
theorem rawFrame00Block2063_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block2063=true := adjacent_block_sound 0 (by decide) rawFrame00Block2063 rawFrame00Block2063_adjacent_checked
theorem rawFrame00Block2063_size_checked : (rawFrame00Block2063.size==256)=true := by decide +kernel
theorem rawFrame00Block2063_boundary_checked : decide (rawFrame00Block2062[rawFrame00Block2062.size-1]!.singletonWord < rawFrame00Block2063[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block2063_checked

theorem rawFrame00Block2064_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block2064=true := by decide +kernel
theorem rawFrame00Block2064_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block2064=true := adjacent_block_sound 0 (by decide) rawFrame00Block2064 rawFrame00Block2064_adjacent_checked
theorem rawFrame00Block2064_size_checked : (rawFrame00Block2064.size==256)=true := by decide +kernel
theorem rawFrame00Block2064_boundary_checked : decide (rawFrame00Block2063[rawFrame00Block2063.size-1]!.singletonWord < rawFrame00Block2064[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block2064_checked

theorem rawFrame00Block2065_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block2065=true := by decide +kernel
theorem rawFrame00Block2065_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block2065=true := adjacent_block_sound 0 (by decide) rawFrame00Block2065 rawFrame00Block2065_adjacent_checked
theorem rawFrame00Block2065_size_checked : (rawFrame00Block2065.size==256)=true := by decide +kernel
theorem rawFrame00Block2065_boundary_checked : decide (rawFrame00Block2064[rawFrame00Block2064.size-1]!.singletonWord < rawFrame00Block2065[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block2065_checked

theorem rawFrame00Block2066_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block2066=true := by decide +kernel
theorem rawFrame00Block2066_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block2066=true := adjacent_block_sound 0 (by decide) rawFrame00Block2066 rawFrame00Block2066_adjacent_checked
theorem rawFrame00Block2066_size_checked : (rawFrame00Block2066.size==256)=true := by decide +kernel
theorem rawFrame00Block2066_boundary_checked : decide (rawFrame00Block2065[rawFrame00Block2065.size-1]!.singletonWord < rawFrame00Block2066[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block2066_checked

theorem rawFrame00Block2067_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block2067=true := by decide +kernel
theorem rawFrame00Block2067_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block2067=true := adjacent_block_sound 0 (by decide) rawFrame00Block2067 rawFrame00Block2067_adjacent_checked
theorem rawFrame00Block2067_size_checked : (rawFrame00Block2067.size==256)=true := by decide +kernel
theorem rawFrame00Block2067_boundary_checked : decide (rawFrame00Block2066[rawFrame00Block2066.size-1]!.singletonWord < rawFrame00Block2067[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block2067_checked

theorem rawFrame00Block2068_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block2068=true := by decide +kernel
theorem rawFrame00Block2068_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block2068=true := adjacent_block_sound 0 (by decide) rawFrame00Block2068 rawFrame00Block2068_adjacent_checked
theorem rawFrame00Block2068_size_checked : (rawFrame00Block2068.size==256)=true := by decide +kernel
theorem rawFrame00Block2068_boundary_checked : decide (rawFrame00Block2067[rawFrame00Block2067.size-1]!.singletonWord < rawFrame00Block2068[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block2068_checked

theorem rawFrame00Block2069_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block2069=true := by decide +kernel
theorem rawFrame00Block2069_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block2069=true := adjacent_block_sound 0 (by decide) rawFrame00Block2069 rawFrame00Block2069_adjacent_checked
theorem rawFrame00Block2069_size_checked : (rawFrame00Block2069.size==256)=true := by decide +kernel
theorem rawFrame00Block2069_boundary_checked : decide (rawFrame00Block2068[rawFrame00Block2068.size-1]!.singletonWord < rawFrame00Block2069[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block2069_checked

theorem rawFrame00Block2070_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block2070=true := by decide +kernel
theorem rawFrame00Block2070_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block2070=true := adjacent_block_sound 0 (by decide) rawFrame00Block2070 rawFrame00Block2070_adjacent_checked
theorem rawFrame00Block2070_size_checked : (rawFrame00Block2070.size==256)=true := by decide +kernel
theorem rawFrame00Block2070_boundary_checked : decide (rawFrame00Block2069[rawFrame00Block2069.size-1]!.singletonWord < rawFrame00Block2070[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block2070_checked

theorem rawFrame00Block2071_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block2071=true := by decide +kernel
theorem rawFrame00Block2071_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block2071=true := adjacent_block_sound 0 (by decide) rawFrame00Block2071 rawFrame00Block2071_adjacent_checked
theorem rawFrame00Block2071_size_checked : (rawFrame00Block2071.size==256)=true := by decide +kernel
theorem rawFrame00Block2071_boundary_checked : decide (rawFrame00Block2070[rawFrame00Block2070.size-1]!.singletonWord < rawFrame00Block2071[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block2071_checked

theorem rawFrame00Block2072_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block2072=true := by decide +kernel
theorem rawFrame00Block2072_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block2072=true := adjacent_block_sound 0 (by decide) rawFrame00Block2072 rawFrame00Block2072_adjacent_checked
theorem rawFrame00Block2072_size_checked : (rawFrame00Block2072.size==256)=true := by decide +kernel
theorem rawFrame00Block2072_boundary_checked : decide (rawFrame00Block2071[rawFrame00Block2071.size-1]!.singletonWord < rawFrame00Block2072[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block2072_checked

theorem rawFrame00Block2073_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block2073=true := by decide +kernel
theorem rawFrame00Block2073_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block2073=true := adjacent_block_sound 0 (by decide) rawFrame00Block2073 rawFrame00Block2073_adjacent_checked
theorem rawFrame00Block2073_size_checked : (rawFrame00Block2073.size==256)=true := by decide +kernel
theorem rawFrame00Block2073_boundary_checked : decide (rawFrame00Block2072[rawFrame00Block2072.size-1]!.singletonWord < rawFrame00Block2073[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block2073_checked

theorem rawFrame00Block2074_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block2074=true := by decide +kernel
theorem rawFrame00Block2074_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block2074=true := adjacent_block_sound 0 (by decide) rawFrame00Block2074 rawFrame00Block2074_adjacent_checked
theorem rawFrame00Block2074_size_checked : (rawFrame00Block2074.size==256)=true := by decide +kernel
theorem rawFrame00Block2074_boundary_checked : decide (rawFrame00Block2073[rawFrame00Block2073.size-1]!.singletonWord < rawFrame00Block2074[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block2074_checked

theorem rawFrame00Block2075_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block2075=true := by decide +kernel
theorem rawFrame00Block2075_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block2075=true := adjacent_block_sound 0 (by decide) rawFrame00Block2075 rawFrame00Block2075_adjacent_checked
theorem rawFrame00Block2075_size_checked : (rawFrame00Block2075.size==256)=true := by decide +kernel
theorem rawFrame00Block2075_boundary_checked : decide (rawFrame00Block2074[rawFrame00Block2074.size-1]!.singletonWord < rawFrame00Block2075[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block2075_checked

theorem rawFrame00Block2076_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block2076=true := by decide +kernel
theorem rawFrame00Block2076_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block2076=true := adjacent_block_sound 0 (by decide) rawFrame00Block2076 rawFrame00Block2076_adjacent_checked
theorem rawFrame00Block2076_size_checked : (rawFrame00Block2076.size==256)=true := by decide +kernel
theorem rawFrame00Block2076_boundary_checked : decide (rawFrame00Block2075[rawFrame00Block2075.size-1]!.singletonWord < rawFrame00Block2076[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block2076_checked

theorem rawFrame00Block2077_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block2077=true := by decide +kernel
theorem rawFrame00Block2077_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block2077=true := adjacent_block_sound 0 (by decide) rawFrame00Block2077 rawFrame00Block2077_adjacent_checked
theorem rawFrame00Block2077_size_checked : (rawFrame00Block2077.size==256)=true := by decide +kernel
theorem rawFrame00Block2077_boundary_checked : decide (rawFrame00Block2076[rawFrame00Block2076.size-1]!.singletonWord < rawFrame00Block2077[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block2077_checked

theorem rawFrame00Block2078_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block2078=true := by decide +kernel
theorem rawFrame00Block2078_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block2078=true := adjacent_block_sound 0 (by decide) rawFrame00Block2078 rawFrame00Block2078_adjacent_checked
theorem rawFrame00Block2078_size_checked : (rawFrame00Block2078.size==256)=true := by decide +kernel
theorem rawFrame00Block2078_boundary_checked : decide (rawFrame00Block2077[rawFrame00Block2077.size-1]!.singletonWord < rawFrame00Block2078[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block2078_checked

theorem rawFrame00Block2079_adjacent_checked : adjacentBlockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (familyProgram 0) rawFrame00Block2079=true := by decide +kernel
theorem rawFrame00Block2079_checked : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block2079=true := adjacent_block_sound 0 (by decide) rawFrame00Block2079 rawFrame00Block2079_adjacent_checked
theorem rawFrame00Block2079_size_checked : (rawFrame00Block2079.size==256)=true := by decide +kernel
theorem rawFrame00Block2079_boundary_checked : decide (rawFrame00Block2078[rawFrame00Block2078.size-1]!.singletonWord < rawFrame00Block2079[0]!.singletonWord)=true := by decide +kernel
#print axioms rawFrame00Block2079_checked

end TanukiP62.RawSyndromeCover.CertificateData
