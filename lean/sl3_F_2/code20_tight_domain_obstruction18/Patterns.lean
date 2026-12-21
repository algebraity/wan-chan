import sl3_F_2.code20_tight_domain_obstruction18.Matrices

namespace Sl3Rank.CodeTightDomains.Code20
open Bits Matrix Finset
set_option maxHeartbeats 1800000
set_option maxRecDepth 100000

theorem slot_cover_checked : ∀ t : Fin 18,(∃ i : Fin 16,regularSlot i=t) ∨ t=2 ∨ t=5 := by decide +kernel

theorem all_slot_zero (d : Fin 18 → F2) (hr : ∀ i,d (regularSlot i)=0) (h2 : d 2=0) (h5 : d 5=0) : d=0 := by
  funext t
  rcases slot_cover_checked t with ⟨i,rfl⟩ | rfl | rfl
  · exact hr i
  · exact h2
  · exact h5

theorem all_slot_one (d : Fin 18 → F2) (hr : ∀ i,d (regularSlot i)=1) (h2 : d 2=1) (h5 : d 5=1) : d=1 := by
  funext t
  rcases slot_cover_checked t with ⟨i,rfl⟩ | rfl | rfl
  · exact hr i
  · exact h2
  · exact h5

theorem fixed_forms_distinct : ∀ t : Fin 18,p≠0 ∧ v t≠0 ∧ p≠v t := by decide +kernel

attribute [local irreducible] q v p pairDelta selectedSecond regularSlot

/-- The complete196-case diagonal cover leaves a common-parity pair pattern
or the unique fixed binary-plane pattern with both exceptional generators172. -/
theorem pair_patterns {τ : Tensor3 (Fin 8) (Fin 8) (Fin 8)}
    (hS : τ.IsSymm) (hAlt : ∀ x z,τ.form x x z=0)
    (D : Decomp (Fin 8) (Fin 8) (Fin 8) 18) (hD : D.eval=τ)
    (hA : D.a=q) (hLow : ∀ x∈lowInputs,6≤(τ.contract1 (vec 8 x)).rank) :
    (∀ t,D.b t=p ∨ D.c t=p) ∨
    ((∀ t,(D.b t=0 ∨ D.b t=p ∨ D.b t=v t ∨ D.b t=p+v t) ∧
      (D.c t=0 ∨ D.c t=p ∨ D.c t=v t ∨ D.c t=p+v t)) ∧
      ∀ t,pairDelta p (D.b t) (D.c t)=1) := by
  classical
  obtain ⟨v2,hv2,v5,hv5,hPlanes⟩ := chosen_plane_domains hS hAlt D hD hA hLow
  let δ := fun t => pairDelta p (D.b t) (D.c t)
  obtain ⟨c,hc2,hc5,hd2,hd5⟩ := branch_cover v2 hv2 v5 hv5 (δ 2) (δ 5)
  have hsys := selected_diagonal_equations hS hAlt D hD hA hLow v2 v5 hv2 hv5 hPlanes c hc2 hc5 hd2 hd5
  have hc := branch_solution c (fun i => δ (regularSlot i)) hsys
  rcases hc with ⟨hreg,h2,h5⟩ | ⟨hreg,hv2c,hv5c,h2,h5⟩
  · have hdzero : δ=0 := all_slot_zero δ (fun i => congrFun hreg i)
      (by rw [← hd2,h2];rfl) (by rw [← hd5,h5];rfl)
    left
    intro t
    have hh : pairDelta p (D.b t) (D.c t)=0 := congrFun hdzero t
    unfold pairDelta at hh
    split_ifs at hh with hp
    · exact hp
    · exact False.elim (one_ne_zero hh)
  · have he2 : v2=172 := hc2.symm.trans hv2c
    have he5 : v5=172 := hc5.symm.trans hv5c
    subst v2;subst v5
    have hdone : δ=1 := all_slot_one δ (fun i => congrFun hreg i)
      (by rw [← hd2,h2];rfl) (by rw [← hd5,h5];rfl)
    right
    rw [hv2c,hv5c,selected_second_checked] at hPlanes
    exact ⟨hPlanes,fun t => congrFun hdone t⟩

end Sl3Rank.CodeTightDomains.Code20
#print axioms Sl3Rank.CodeTightDomains.Code20.pair_patterns
