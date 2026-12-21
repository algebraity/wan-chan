import sl3_F_2.flag_minimal_live13_middle_ten_codes18.ActualCover
import sl3_F_2.flag_minimal_live13_middle_ten_codes18.Reindex
namespace Sl3Rank.Sl3.FlagTenCodes
open Matrix Finset Bits
set_option maxHeartbeats 4000000
set_option maxRecDepth 100000

/-- Actual canonical cover by sixty-four ordered first lists. A permutation
of whole terms is derived from histogram equality, including repeated factors. -/
theorem actual_sixty_four_first_lists
    (D : Decomp (Fin 8) (Fin 8) (Fin 8) 18) (hD : D.eval=tau)
    (hl : subspaceLive D.b (radical tau (vec 8 1))=13) :
    ∃ (i : Fin 64) (E : Decomp (Fin 4) (Fin 7) (Fin 7) 13),
      E.eval=tau.map R Q Q ∧ (∀ t,E.a t=vec 4 (firstCodes i t).val) ∧
      ∃ e : Fin 13 ≃ selected D,∀ t,
        E.a t=R*ᵥ D.b (e t) ∧ E.b t=Q*ᵥ D.a (e t) ∧ E.c t=Q*ᵥ D.c (e t) ∧
        D.a (e t) ⬝ᵥ vec 8 1=0 ∧ D.c (e t) ⬝ᵥ vec 8 1=0 := by
  obtain ⟨E,hE,hn,⟨i,hi⟩,e,he⟩ := actual_sixty_four_histograms D hD hl
  obtain ⟨p,hp⟩ := whole_term_permutation_of_histogram E i hi
  refine ⟨i,E.reindex p,?_,hp,p.trans e,?_⟩
  · rw [Decomp.eval_reindex,hE]
  · intro t
    exact he (p t)
end Sl3Rank.Sl3.FlagTenCodes
#print axioms Sl3Rank.Sl3.FlagTenCodes.actual_sixty_four_first_lists
