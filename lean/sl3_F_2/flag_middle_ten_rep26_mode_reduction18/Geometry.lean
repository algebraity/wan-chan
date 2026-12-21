import sl3_F_2.flag_middle_ten_rep26_mode_reduction18.DomainData
namespace Sl3Rank.BinaryMinor.Rep26
open Matrix Finset Bits Sl3 Sl3.FlagTenCodes Sl3.MinimalLive Sl3.FlagSlack
set_option maxHeartbeats 4000000
set_option maxRecDepth 100000

theorem raw_base_bounded (t : Fin 13) (z : ℕ) (hz : z∈rawBase t) : z<256 := by
 unfold rawBase at hz
 obtain ⟨p,hp,hz⟩ := List.mem_flatMap.1 hz
 split_ifs at hz with ha
 · exact ((tight_geometry p hp).2.2.2 z hz).1
 · simp at hz
theorem raw_mode_bounded (a b c : Fin 7) (t : Fin 13) (z : ℕ)
 (hz : z∈rawConstraints a b c t) : z<256 := by
 unfold rawConstraints at hz
 rcases List.mem_append.1 hz with hz | hz
 · exact raw_base_bounded t z hz
 · obtain ⟨f,hf,hz⟩ := List.mem_flatMap.1 hz
   split_ifs at hz with ha
   · exact (line_geometry f (choiceVector a b c f) z hz).1
   · simp at hz
end Sl3Rank.BinaryMinor.Rep26
