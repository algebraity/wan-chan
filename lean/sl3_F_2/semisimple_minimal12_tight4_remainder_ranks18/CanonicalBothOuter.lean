import sl3_F_2.semisimple_minimal12_tight4_remainder_ranks18.CanonicalActualEight

namespace Sl3Rank.Sl3.Sem12TightFourActual
open Matrix Finset Bits
set_option maxHeartbeats 4000000

/-- The same eight original slots have both full outer column ranks at most
six. The mode swap changes no original slot and no middle factor. -/
theorem actual_canonical_tight4_original_both_outer_ranks_le_six {r : ℕ}
    (D : Decomp (Fin 8) (Fin 8) (Fin 8) r) (hD : D.eval=tau)
    (hl : subspaceLive D.b (radical tau (vec 8 64))=12)
    (hw : D.wt2 (vec 8 64)=4) :
    ∃ e : Fin 8 ≃ tightRemainder D,
      Matrix.rank (fun k t=>D.a (e t) k : Matrix (Fin 8) (Fin 8) F2)≤6 ∧
      Matrix.rank (fun k t=>D.c (e t) k : Matrix (Fin 8) (Fin 8) F2)≤6 := by
  obtain ⟨e,hc⟩:=actual_canonical_tight4_original_third_rank_le_six D hD hl hw
  let E:=D.swap12.swap23.swap12
  have hE : E.eval=tau := by
    simp only [E,Decomp.eval_swap12,Decomp.eval_swap23,hD,
      tau_isSymm.swap12_eq,tau_isSymm.swap23_eq]
  have ha : Matrix.rank (fun k t=>D.a (e t) k : Matrix (Fin 8) (Fin 8) F2)≤6 := by
    change Matrix.rank (fun k t=>E.c (e t) k : Matrix (Fin 8) (Fin 8) F2)≤6
    apply AltThree.Sem12TightFour.original_eight_full_third_rank_le_six
      E (tightRemainder E) e quotientRows reversedThirdRows
      (outside_remainder_projection_zero E hE hw)
    · rw [hE]
      exact actual_quotient_volume
    · intro u w
      rw [hE]
      exact tau_alt u w
  exact ⟨e,ha,hc⟩

end Sl3Rank.Sl3.Sem12TightFourActual
#print axioms Sl3Rank.Sl3.Sem12TightFourActual.actual_canonical_tight4_original_both_outer_ranks_le_six
