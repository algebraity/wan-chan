import sl3_F_2.flag_minimal_live13_middle_ten_codes18.ActualSorted
import sl3_F_2.flag_minimal_live13_middle_ten_codes18.Orbit
import sl3_F_2.flag_minimal_live13_middle_ten_codes18.TransportOrigin
namespace Sl3Rank.Sl3.FlagTenCodes
open Matrix Finset Bits
set_option maxHeartbeats 4000000
set_option maxRecDepth 100000

/-- Complete actual canonical ten-representative cover. The automorphism acts
on the full actual eighteen-term decomposition; all three restriction factors
come from the same selected whole terms of that transformed decomposition. -/
theorem actual_ten_representatives
    (D : Decomp (Fin 8) (Fin 8) (Fin 8) 18) (hD : D.eval=tau)
    (hl : subspaceLive D.b (radical tau (vec 8 1))=13) :
    ∃ (j : Fin 64),j∈([0,1,2,3,4,5,10,14,26,27] : List (Fin 64)) ∧
    ∃ (s : Fin 16) (T : Decomp (Fin 8) (Fin 8) (Fin 8) 18)
      (F : Decomp (Fin 4) (Fin 7) (Fin 7) 13),
      T=D.map (stabilizerG s) (stabilizerG s) (stabilizerG s) ∧ T.eval=tau ∧
      subspaceLive T.b (radical tau (vec 8 1))=13 ∧
      F.eval=tau.map R Q Q ∧ (∀ t,F.a t=vec 4 (firstCodes j t).val) ∧
      selected T=selected D ∧ ∃ e : Fin 13 ≃ selected D,∀ t,
        F.a t=R*ᵥ T.b (e t) ∧ F.b t=Q*ᵥ T.a (e t) ∧ F.c t=Q*ᵥ T.c (e t) ∧
        T.a (e t) ⬝ᵥ vec 8 1=0 ∧ T.c (e t) ⬝ᵥ vec 8 1=0 := by
  classical
  obtain ⟨i,E,hE,hfirst,e,he⟩ := actual_sixty_four_first_lists D hD hl
  let s := orbitAut i
  let T := D.map (stabilizerG s) (stabilizerG s) (stabilizerG s)
  obtain ⟨F,hF,hFfirst,hFeq⟩ := ten_representative_restriction E i hE hfirst
  have hT : T.eval=tau := by rw [Decomp.eval_map,hD,stabilizerG_target s]
  refine ⟨orbitRep i,orbit_representatives_checked i,s,T,F,rfl,hT,
    stabilizer_live s D hl,hF,hFfirst,stabilizer_selected_eq s D,?_⟩
  rw [hFeq]
  exact mapped_restriction_origin D E s (orbitOrder i) e he

end Sl3Rank.Sl3.FlagTenCodes
#print axioms Sl3Rank.Sl3.FlagTenCodes.actual_ten_representatives
