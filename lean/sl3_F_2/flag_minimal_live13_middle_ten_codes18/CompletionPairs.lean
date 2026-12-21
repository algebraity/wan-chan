import sl3_F_2.flag_minimal_live13_middle_ten_codes18.CompletionContext
import sl3_F_2.flag_near5_exclusion18.PairedWeights
namespace Sl3Rank.Sl3.FlagTenCodes
open Matrix Finset Bits BinaryMinor FlagFour FlagTen
set_option maxHeartbeats 4000000
set_option maxRecDepth 100000

/-- No common-line premise is needed: the five outside x-values are all one. -/
theorem canonical_first_paired_weights
    (T : Decomp (Fin 8) (Fin 8) (Fin 8) 18) (hT : T.eval=tau)
    (hl : subspaceLive T.b (radical tau (vec 8 1))=13) (y : Fin 8 → F2) :
    T.wt1 y+T.wt1 (vec 8 1+y)=2*(inside T.a (selected T) y).card+5 := by
  classical
  have hp := canonical_profile T hT hl
  have he := selected_eq_liveBlock T hT hp.1 hp.2.2.1
  have hz := selected_annihilate T hT hl
  have hi (t : Fin 18) (ht : t∈univ\selected T) : T.a t ⬝ᵥ vec 8 1=1 := by
    have hn : t∉liveBlock T (vec 8 1) := by
      rw [← he]
      exact (mem_sdiff.1 ht).2
    rcases F2.eq_zero_or_eq_one (T.a t ⬝ᵥ vec 8 1) with h0 | h1
    · exfalso
      apply hn
      simp only [liveBlock,activeSlots,mem_sdiff,mem_univ,mem_filter,true_and]
      exact fun h => by rw [h0] at h; exact zero_ne_one h
    · exact h1
  have hc : (univ\selected T).card=5 := by
    rw [card_sdiff,inter_univ,card_univ,selected_card T hl]
    rfl
  simpa only [Decomp.wt1,inside,hc] using
    selected_paired_weights T.a (selected T) (vec 8 1) y (fun t ht => (hz t ht).1) hi

theorem paired_geometry : ∀ q∈([33,49] : List ℕ),
    vec 7 q ᵥ* Q=vec 8 (2*q) ∧ vec 8 1+vec 8 (2*q)=vec 8 (2*q+1) ∧
    10≤rankRows 8 (List.ofFn (contrRows (2*q)))+
      rankRows 8 (List.ofFn (contrRows (2*q+1))) := by decide +kernel

theorem canonical_first_inside_ge_three
    (T : Decomp (Fin 8) (Fin 8) (Fin 8) 18) (hT : T.eval=tau)
    (hl : subspaceLive T.b (radical tau (vec 8 1))=13)
    (q : ℕ) (hq : q∈([33,49] : List ℕ)) :
    3≤(inside T.a (selected T) (vec 7 q ᵥ* Q)).card := by
  obtain ⟨he,hs,hfloor⟩ := paired_geometry q hq
  have h1 := T.rank_contract1_le_wt1 (vec 8 (2*q))
  have h2 := T.rank_contract1_le_wt1 (vec 8 (2*q+1))
  rw [hT,rank_contract1_vec] at h1 h2
  have hp := canonical_first_paired_weights T hT hl (vec 8 (2*q))
  rw [hs] at hp
  rw [he]
  omega

theorem CompletionAt.insideB_paired_ge_three {j : Fin 64} (C : CompletionAt j)
    (q : ℕ) (hq : q∈([33,49] : List ℕ)) : 3≤C.E.wt2 (vec 7 q) := by
  rw [selected_opposite_weight C.T C.E C.liveSet C.terms C.originB,C.liveSet_eq]
  exact canonical_first_inside_ge_three C.T C.actual C.live q hq

theorem CompletionAt.insideC_paired_ge_three {j : Fin 64} (C : CompletionAt j)
    (q : ℕ) (hq : q∈([33,49] : List ℕ)) : 3≤C.E.wt3 (vec 7 q) := by
  let T := C.T.swap12.swap23.swap12
  have hT : T.eval=tau := by
    simp only [T,Decomp.eval_swap12,Decomp.eval_swap23,C.actual,tau_isSymm.swap12_eq,tau_isSymm.swap23_eq]
  change 3≤C.E.swap23.wt2 (vec 7 q)
  rw [selected_opposite_weight T C.E.swap23 C.liveSet C.terms C.originC,C.liveSet_eq]
  exact canonical_first_inside_ge_three T hT C.live q hq
end Sl3Rank.Sl3.FlagTenCodes
#print axioms Sl3Rank.Sl3.FlagTenCodes.CompletionAt.insideB_paired_ge_three
#print axioms Sl3Rank.Sl3.FlagTenCodes.CompletionAt.insideC_paired_ge_three
