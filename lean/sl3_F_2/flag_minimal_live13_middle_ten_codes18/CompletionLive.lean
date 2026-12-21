import sl3_F_2.flag_minimal_live13_middle_ten_codes18.CompletionContext
import sl3_F_2.flag_near5_exclusion18.LiveCapacity
import sl3_F_2.flag_near5_commuting_strict_live16_18.Main
namespace Sl3Rank.Sl3.FlagTenCodes
open Matrix Finset Bits BinaryMinor
set_option maxHeartbeats 4000000
set_option maxRecDepth 100000

def oppositeRadicalProjection : Matrix (Fin 4) (Fin 7) F2 := R*L

theorem selected_projection_live_eq
    (T : Decomp (Fin 8) (Fin 8) (Fin 8) 18)
    (E : Decomp (Fin 4) (Fin 7) (Fin 7) 13) (S : Finset (Fin 18))
    (e : Fin 13 ≃ S) (f : Fin 18 → Fin 8 → F2)
    (origin : ∀ t,L*ᵥ E.b t=f (e t)) :
    matrixLive E.b oppositeRadicalProjection=(S.filter fun t => R*ᵥ f t≠0).card := by
  classical
  have he (t : Fin 13) : oppositeRadicalProjection*ᵥ E.b t=R*ᵥ f (e t) := by
    rw [oppositeRadicalProjection,← mulVec_mulVec,origin t]
  unfold matrixLive
  apply card_bij (fun t _ => (e t).val)
  · intro t ht
    exact mem_filter.2 ⟨(e t).property,(he t) ▸ (mem_filter.1 ht).2⟩
  · intro t ht v hv htv
    exact e.injective (Subtype.ext htv)
  · intro t ht
    let v : S := ⟨t,(mem_filter.1 ht).1⟩
    refine ⟨e.symm v,?_,?_⟩
    · refine mem_filter.2 ⟨mem_univ _,?_⟩
      rw [he,e.apply_symm_apply]
      exact (mem_filter.1 ht).2
    · exact congrArg Subtype.val (e.apply_symm_apply v)

theorem selected_first_live_ge_eleven
    (T : Decomp (Fin 8) (Fin 8) (Fin 8) 18) (hT : T.eval=tau)
    (hl : subspaceLive T.b (radical tau (vec 8 1))=13) :
    11≤((selected T).filter fun t => R*ᵥ T.a t≠0).card := by
  classical
  have ha := (canonical_profile T hT hl).1
  have hg := FlagStrict.five_own_live_sixteen (by omega) T hT 1 (by decide +kernel) ha
  have hcard : (selected T).card=13 := selected_card T hl
  have hc : (univ\selected T).card=5 := by
    rw [card_sdiff,inter_univ,card_univ,hcard]
    rfl
  have he : (univ.filter fun t : Fin 18 => R*ᵥ T.a t≠0).card=
      subspaceLive T.a (radical tau (vec 8 1)) := by
    unfold subspaceLive
    congr 1
    ext t
    simp only [mem_filter,mem_univ,true_and]
    exact not_congr (R_zero_iff _)
  have hs : (univ.filter fun t : Fin 18 => R*ᵥ T.a t≠0) ⊆
      ((selected T).filter fun t => R*ᵥ T.a t≠0)∪(univ\selected T) := by
    intro t ht
    by_cases h : t∈selected T
    · exact mem_union_left _ (mem_filter.2 ⟨h,(mem_filter.1 ht).2⟩)
    · exact mem_union_right _ (mem_sdiff.2 ⟨mem_univ _,h⟩)
  have hu := (card_le_card hs).trans (card_union_le _ _)
  rw [he,hc] at hu
  omega

theorem CompletionAt.insideB_live_ge_eleven {j : Fin 64} (C : CompletionAt j) :
    11≤matrixLive C.E.b oppositeRadicalProjection := by
  rw [selected_projection_live_eq C.T C.E C.liveSet C.terms C.T.a
    (fun t => (opposite_coordinates_origin C.T C.E (fun t => (C.terms t).val)
      C.originB C.originC C.annihilate t).1),C.liveSet_eq]
  exact selected_first_live_ge_eleven C.T C.actual C.live

theorem CompletionAt.insideC_live_ge_eleven {j : Fin 64} (C : CompletionAt j) :
    11≤matrixLive C.E.c oppositeRadicalProjection := by
  let T := C.T.swap12.swap23.swap12
  have hT : T.eval=tau := by
    simp only [T,Decomp.eval_swap12,Decomp.eval_swap23,C.actual,tau_isSymm.swap12_eq,tau_isSymm.swap23_eq]
  have hsel : selected T=selected C.T := rfl
  have hh := selected_first_live_ge_eleven T hT C.live
  change 11≤matrixLive C.E.swap23.b oppositeRadicalProjection
  rw [selected_projection_live_eq C.T C.E.swap23 C.liveSet C.terms C.T.c
    (fun t => (opposite_coordinates_origin C.T C.E (fun t => (C.terms t).val)
      C.originB C.originC C.annihilate t).2),C.liveSet_eq]
  exact hh
end Sl3Rank.Sl3.FlagTenCodes
#print axioms Sl3Rank.Sl3.FlagTenCodes.CompletionAt.insideB_live_ge_eleven
#print axioms Sl3Rank.Sl3.FlagTenCodes.CompletionAt.insideC_live_ge_eleven
