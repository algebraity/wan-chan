import sl3_F_2.code19_tight_domain_obstruction18.Domains
import sl3_F_2.code19_tight_domain_obstruction18.Pairs
import sl3_F_2.code19_tight_domain_obstruction18.Certificates

namespace Sl3Rank.CodeTightDomains.Code19
open Bits Matrix Finset
set_option maxHeartbeats 3000000
set_option maxRecDepth 100000

def deltaCoeff (j : Fin 56) (t : Fin 18) : F2 :=
  q t ⟨j.val/7,by omega⟩ * (v t ⬝ᵥ vec 8 (kernelRows.getD (j.val%7) 0))

theorem delta_rows_checked : ∀ j : Fin 56,vec 18 (deltaRows.getD j 0)=deltaCoeff j := by
  decide +kernel

theorem kernel_rows_checked : ∀ j : Fin 7,p ⬝ᵥ vec 8 (kernelRows.getD j 0)=0 := by
  decide +kernel

attribute [local irreducible] q v p pairDelta

theorem delta_equations {τ : Tensor3 (Fin 8) (Fin 8) (Fin 8)}
    (hS : τ.IsSymm) (hAlt : ∀ x z,τ.form x x z=0)
    (D : Decomp (Fin 8) (Fin 8) (Fin 8) 18) (hD : D.eval=τ)
    (hA : D.a=q) (hLow : ∀ y∈lowInputs,6≤(τ.contract1 (vec 8 y)).rank) :
    ∀ j,rowEquation (fun t => pairDelta p (D.b t) (D.c t)) (deltaRows.getD j 0) 0 := by
  classical
  intro j
  by_cases hj : j<56
  · let s : Fin 56 := ⟨j,hj⟩
    let z := vec 8 (kernelRows.getD (j%7) 0)
    have hz : p ⬝ᵥ z=0 := kernel_rows_checked ⟨j%7,by omega⟩
    have hf : τ.form (Pi.single (⟨j/7,by omega⟩ : Fin 8) 1) z z=0 := by
      rw [hS.form_swap12,hS.form_swap23];exact hAlt z _
    rw [← hD,D.form_eval,hA] at hf
    have hprod (t : Fin 18) : (D.b t ⬝ᵥ z)*(D.c t ⬝ᵥ z)=
        pairDelta p (D.b t) (D.c t)*(v t ⬝ᵥ z) := by
      obtain ⟨hb,hc,hb0,hc0,hbc⟩ := tight_domains hS hAlt D hD hA hLow t
      obtain ⟨hp,hv,hpv⟩ := domain_forms_distinct t
      exact plane_pair_diagonal p (v t) _ _ z hp hv hpv hb hc hb0 hc0 hbc hz
    unfold rowEquation
    change vec 18 (deltaRows.getD s 0) ⬝ᵥ (fun t => pairDelta p (D.b t) (D.c t))=0
    rw [delta_rows_checked]
    change (∑ t,deltaCoeff s t*pairDelta p (D.b t) (D.c t))=0
    simp only [dotProduct_single,mul_one] at hf
    calc
      (∑ t,deltaCoeff s t*pairDelta p (D.b t) (D.c t)) =
          ∑ t,q t ⟨j/7,by omega⟩*(D.b t ⬝ᵥ z)*(D.c t ⬝ᵥ z) := by
        apply Finset.sum_congr rfl
        intro t ht
        unfold deltaCoeff
        change q t ⟨j/7,by omega⟩*(v t ⬝ᵥ z)*pairDelta p (D.b t) (D.c t)=_
        conv_rhs => rw [mul_assoc,hprod]
        ring
      _ = 0 := hf
  · have hj' : deltaRows.length≤j := by have hl : deltaRows.length=56 := rfl;omega
    rw [List.getD_eq_getElem?_getD,List.getElem?_eq_none hj']
    simp [rowEquation,vec_zero,bitF]

end Sl3Rank.CodeTightDomains.Code19
#print axioms Sl3Rank.CodeTightDomains.Code19.delta_equations
