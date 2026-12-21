import sl3_F_2.code19_tight_domain_obstruction18.Affine
import sl3_F_2.code19_tight_domain_obstruction18.Delta

namespace Sl3Rank.CodeTightDomains.Code19
open Bits Matrix Finset
set_option maxHeartbeats 3000000
set_option maxRecDepth 100000
attribute [local irreducible] q v p

theorem switch_eval (D : Decomp (Fin 8) (Fin 8) (Fin 8) 18)
    (hA : D.a=q) (e : Fin 18 → F2)
    (hB : ∀ t,D.b t=v t+e t • p)
    (hC : ∀ t,D.c t=v t+(e t+1) • p) : D.eval=affineTensor e := by
  ext i j k
  change (∑ t,D.a t i*D.b t j*D.c t k)=
    (∑ t,q t i*v t j*(v t k+p k))+∑ t,e t*(q t i*(p j*v t k+v t j*p k))
  rw [← Finset.sum_add_distrib]
  apply Finset.sum_congr rfl
  intro t ht
  rw [hA,hB t,hC t]
  change q t i*(v t j+e t*p j)*(v t k+(e t+1)*p k)=_
  conv_lhs => rw [mul_assoc,switch_product]
  ring

#print axioms Sl3Rank.CodeTightDomains.Code19.switch_eval

def witnessRows : List ℕ := [0,0,0,0,0,192,160,96]
def witnessMatrix : Matrix (Fin 8) (Fin 8) F2 := ofRows 8 (fun i => witnessRows.getD i 0)

theorem first_candidate_contraction :
    (affineTensor (vec 18 49365)).contract1 (vec 8 31)=witnessMatrix := by decide +kernel

theorem second_candidate_contraction :
    (affineTensor (vec 18 212778)).contract1 (vec 8 31)=witnessMatrix := by decide +kernel

theorem witness_rank_le_two : witnessMatrix.rank≤2 := by
  rw [show witnessMatrix=ofRows 8 (fun i : Fin 8 => witnessRows.getD i 0) from rfl,rank_ofRows]
  decide +kernel

#print axioms Sl3Rank.CodeTightDomains.Code19.witness_rank_le_two

/-- Intrinsic obstruction: the fixed first code cannot occur for a symmetric
alternating tensor whose nonzero slices have rank at least four and whose
nineteen selected weight-six slices have rank at least six. -/
theorem impossible {τ : Tensor3 (Fin 8) (Fin 8) (Fin 8)}
    (hS : τ.IsSymm) (hAlt : ∀ x z,τ.form x x z=0)
    (D : Decomp (Fin 8) (Fin 8) (Fin 8) 18) (hD : D.eval=τ)
    (hA : D.a=q) (hLow : ∀ y∈lowInputs,6≤(τ.contract1 (vec 8 y)).rank)
    (hFloor : ∀ x : Fin 8 → F2,x≠0 → 4≤(τ.contract1 x).rank) : False := by
  classical
  let δ := fun t => pairDelta p (D.b t) (D.c t)
  have hδ := delta_two_cases δ (delta_equations hS hAlt D hD hA hLow)
  rcases hδ with hz | ho
  · have hpairs : ∀ t,D.b t=p ∨ D.c t=p := by
      intro t
      have hd : pairDelta p (D.b t) (D.c t)=0 := congrFun hz t
      unfold pairDelta at hd
      split_ifs at hd with hh
      · exact hh
      · exact False.elim (one_ne_zero hd)
    have hr := common_pair_contraction_rank_le_two D p (vec 8 31) hpairs
    rw [hD] at hr
    have hl := hFloor (vec 8 31) (Sl3.vec_ne_zero (by decide) (by decide))
    omega
  · have hs : ∀ t,∃ e : F2,D.b t=v t+e • p ∧ D.c t=v t+(e+1) • p := by
      intro t
      obtain ⟨hb,hc,hb0,hc0,hbc⟩ := tight_domains hS hAlt D hD hA hLow t
      obtain ⟨hp,hv,hpv⟩ := domain_forms_distinct t
      exact plane_pair_switch p (v t) _ _ hp hv hpv hb hc hb0 hc0 hbc (congrFun ho t)
    choose e hB hC using hs
    have he : τ=affineTensor e := hD.symm.trans (switch_eval D hA e hB hC)
    have hc := epsilon_two_cases_from_used e (affine_equations e (he ▸ hS) (he ▸ hAlt))
    have hr : (τ.contract1 (vec 8 31)).rank≤2 := by
      rw [he]
      rcases hc with rfl | rfl
      · rw [first_candidate_contraction];exact witness_rank_le_two
      · rw [second_candidate_contraction];exact witness_rank_le_two
    have hl := hFloor (vec 8 31) (Sl3.vec_ne_zero (by decide) (by decide))
    omega

end Sl3Rank.CodeTightDomains.Code19
#print axioms Sl3Rank.CodeTightDomains.Code19.impossible
