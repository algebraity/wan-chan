import sl3_F_2.code20_tight_domain_obstruction18.MatrixData

namespace Sl3Rank.CodeTightDomains.Code20
open Bits Matrix Finset
set_option maxHeartbeats 3000000
set_option maxRecDepth 100000

attribute [local irreducible] q v p pairDelta selectedSecond regularSlot

/-- Diagonal zero supplies exactly the recorded regular16-column system for
any chosen exceptional planes. -/
theorem selected_diagonal_equations {τ : Tensor3 (Fin 8) (Fin 8) (Fin 8)}
    (hS : τ.IsSymm) (hAlt : ∀ x z,τ.form x x z=0)
    (D : Decomp (Fin 8) (Fin 8) (Fin 8) 18) (hD : D.eval=τ)
    (hA : D.a=q) (hLow : ∀ x∈lowInputs,6≤(τ.contract1 (vec 8 x)).rank)
    (v2 v5 : ℕ) (hv2 : v2∈planeReps) (hv5 : v5∈planeReps)
    (hPlanes : ∀ t,
      (D.b t=0 ∨ D.b t=p ∨ D.b t=selectedSecond v2 v5 t ∨ D.b t=p+selectedSecond v2 v5 t) ∧
      (D.c t=0 ∨ D.c t=p ∨ D.c t=selectedSecond v2 v5 t ∨ D.c t=p+selectedSecond v2 v5 t))
    (c : Fin 196) (hc2 : branchV2.getD c 0=v2) (hc5 : branchV5.getD c 0=v5)
    (hd2 : bitF (branchD2.getD c 0) 0=pairDelta p (D.b 2) (D.c 2))
    (hd5 : bitF (branchD5.getD c 0) 0=pairDelta p (D.b 5) (D.c 5)) :
    ∀ j,rowEquation (fun i => pairDelta p (D.b (regularSlot i)) (D.c (regularSlot i)))
      (regularRows.getD j 0) ((targetRhs (branchTarget.getD c 0)).getD j 0) := by
  classical
  intro j
  by_cases hj : j<56
  · let s : Fin 56 := ⟨j,hj⟩
    let z := rowVector s
    have hz : p ⬝ᵥ z=0 := kernel_rows_checked ⟨j%7,by omega⟩
    have hf : τ.form (Pi.single (rowCoord s) 1) z z=0 := by
      rw [hS.form_swap12,hS.form_swap23];exact hAlt z _
    rw [← hD,D.form_eval,hA] at hf
    simp only [dotProduct_single,mul_one] at hf
    have hprod (t : Fin 18) : (D.b t ⬝ᵥ z)*(D.c t ⬝ᵥ z)=
        pairDelta p (D.b t) (D.c t)*(selectedSecond v2 v5 t ⬝ᵥ z) := by
      obtain ⟨_,_,hb0,hc0,hbc⟩ := tight_domains hS hAlt D hD hA hLow t
      obtain ⟨hp,hv,hpv⟩ := selected_forms_distinct v2 v5 hv2 hv5 t
      exact plane_pair_diagonal p _ _ _ z hp hv hpv (hPlanes t).1 (hPlanes t).2 hb0 hc0 hbc hz
    have hsum : (∑ t,q t (rowCoord s)*(pairDelta p (D.b t) (D.c t)*
        (selectedSecond v2 v5 t ⬝ᵥ z)))=0 := by
      have he : (∑ t,q t (rowCoord s)*(pairDelta p (D.b t) (D.c t)*
          (selectedSecond v2 v5 t ⬝ᵥ z)))=
          ∑ t,q t (rowCoord s)*(D.b t ⬝ᵥ z)*(D.c t ⬝ᵥ z) := by
        apply Finset.sum_congr rfl
        intro t ht
        conv_rhs => rw [mul_assoc,hprod]
      exact he.trans hf
    rw [sum_split] at hsum
    unfold rowEquation
    rw [show j=s.val from rfl,regular_coefficients_checked,branch_target_checked,hc2,hc5,hd2,hd5]
    have hreg : (∑ i : Fin 16,q (regularSlot i) (rowCoord s)*
        (pairDelta p (D.b (regularSlot i)) (D.c (regularSlot i))*
        (selectedSecond v2 v5 (regularSlot i) ⬝ᵥ z)))=
        (fun i => q (regularSlot i) (rowCoord s)*(v (regularSlot i) ⬝ᵥ rowVector s)) ⬝ᵥ
          (fun i => pairDelta p (D.b (regularSlot i)) (D.c (regularSlot i))) := by
      change (∑ i,_)=(∑ i,_)
      apply Finset.sum_congr rfl
      intro i hi
      rw [selected_regular_checked]
      change q (regularSlot i) (rowCoord s)*(pairDelta p (D.b (regularSlot i)) (D.c (regularSlot i))*
        (v (regularSlot i) ⬝ᵥ z))=q (regularSlot i) (rowCoord s)*(v (regularSlot i) ⬝ᵥ z)*
          pairDelta p (D.b (regularSlot i)) (D.c (regularSlot i))
      ring
    rw [hreg] at hsum
    have he2 : selectedSecond v2 v5 2=vec 8 v2 := by rw [selectedSecond,if_pos rfl]
    have he5 : selectedSecond v2 v5 5=vec 8 v5 := by
      rw [selectedSecond,if_neg (show (5 : Fin 18)≠2 by decide),if_pos rfl]
    rw [he2,he5] at hsum
    have he : ∀ a b d : F2,a+b+d=0 → a=b+d := by decide +kernel
    exact he _ _ _ hsum
  · have hrows : regularRows.length=56 := rfl
    have hlen : (targetRhs (branchTarget.getD c 0)).length=56 := by simp [targetRhs]
    rw [List.getD_eq_getElem?_getD,List.getElem?_eq_none (by omega),
      List.getD_eq_getElem?_getD,List.getElem?_eq_none (by omega)]
    simp [rowEquation,vec_zero,bitF]

end Sl3Rank.CodeTightDomains.Code20
#print axioms Sl3Rank.CodeTightDomains.Code20.selected_diagonal_equations
