import sl3_F_2.minimal_factors17.Main
import sl3_F_2.floor8_nonzero17.Local
import sl3_F_2.floor8_nonzero17.Checks0
import sl3_F_2.floor8_nonzero17.Checks1
import sl3_F_2.floor8_nonzero17.Checks2
import sl3_F_2.floor8_nonzero17.Checks3

namespace Sl3Rank.Sl3

open PC

/-- Both exact no-distinctness certificates pass in all 42 regular-nilpotent directions. -/
theorem nonzero_checks_rn : ∀ z ∈ regNilL,
    floor8Check z 6 2 6 (witsOf z) nonzeroCert6.1 nonzeroCert6.2 = true ∧
    floor8Check z 7 2 6 (witsOf z) nonzeroCert7.1 nonzeroCert7.2 = true := by
  intro z hz
  simp only [regNilL, List.mem_cons, List.not_mem_nil, or_false] at hz
  rcases hz with rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl
  · exact nonzero_chk_6
  · exact nonzero_chk_9
  · exact nonzero_chk_11
  · exact nonzero_chk_14
  · exact nonzero_chk_17
  · exact nonzero_chk_23
  · exact nonzero_chk_24
  · exact nonzero_chk_28
  · exact nonzero_chk_34
  · exact nonzero_chk_35
  · exact nonzero_chk_36
  · exact nonzero_chk_45
  · exact nonzero_chk_49
  · exact nonzero_chk_52
  · exact nonzero_chk_58
  · exact nonzero_chk_71
  · exact nonzero_chk_77
  · exact nonzero_chk_85
  · exact nonzero_chk_91
  · exact nonzero_chk_101
  · exact nonzero_chk_110
  · exact nonzero_chk_118
  · exact nonzero_chk_121
  · exact nonzero_chk_127
  · exact nonzero_chk_155
  · exact nonzero_chk_157
  · exact nonzero_chk_167
  · exact nonzero_chk_169
  · exact nonzero_chk_170
  · exact nonzero_chk_172
  · exact nonzero_chk_182
  · exact nonzero_chk_184
  · exact nonzero_chk_191
  · exact nonzero_chk_211
  · exact nonzero_chk_214
  · exact nonzero_chk_218
  · exact nonzero_chk_221
  · exact nonzero_chk_231
  · exact nonzero_chk_238
  · exact nonzero_chk_242
  · exact nonzero_chk_249
  · exact nonzero_chk_255

/-- Every regular-nilpotent direction has weight at least 8 in every family of every
17-term bracket decomposition; no distinctness or other undeclared premise is used. -/
theorem floor8_regular17_unconditional (D : Decomp (Fin 8) (Fin 8) (Fin 8) 17)
    (hD : D.eval = T) (m : Fin 3) :
    ∀ z ∈ regNilL, 8 ≤ cwWt D m (Bits.vec 8 z) := by
  intro z hz
  obtain ⟨hz1, hz2, hz3⟩ := dir_facts (Or.inl hz)
  have hc := nonzero_checks_rn z hz
  have hR : ∀ y, tau.rrank (plane (Bits.vec 8 z) y) ⊤ ⊤ ≤
      liveF (famT D m) (Bits.vec 8 z) y := rrank_le_live D hD m _
  have hF := flv_le D hD m 6 (flag_floor D hD m)
  have hnz := famT_ne_zero D m (rawFam_ne_zero17 D hD m)
  have h6 := floor8_local_relaxed (famT D m) z 6 2 6 _ nonzeroCert6.1 nonzeroCert6.2
    hz1 hz2 hR hF (by omega) (fun _ => hnz) (fun h => by omega) hc.1
  have h7 := floor8_local_relaxed (famT D m) z 7 2 6 _ nonzeroCert7.1 nonzeroCert7.2
    hz1 hz2 hR hF (by omega) (fun _ => hnz) (fun h => by omega) hc.2
  have hge := (rank_contract_ge_six z hz1 hz2 hz3).trans (rank_le_cwWt D hD m _)
  rw [cwWt_eq] at hge ⊢
  omega

/-- The weight-8 floor holds at all 66 regular-nilpotent or order-7 directions. -/
theorem floor8_all17 (D : Decomp (Fin 8) (Fin 8) (Fin 8) 17)
    (hD : D.eval = T) (m : Fin 3) :
    ∀ z ∈ regNilL ++ order7L, 8 ≤ cwWt D m (Bits.vec 8 z) := by
  intro z hz
  rcases List.mem_append.1 hz with hr | ho
  · exact floor8_regular17_unconditional D hD m z hr
  · exact floor8_order7 D hD m z ho

end Sl3Rank.Sl3
