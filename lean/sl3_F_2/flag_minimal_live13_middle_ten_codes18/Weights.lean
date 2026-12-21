import sl3_F_2.flag_minimal_live13_middle_ten_codes18.Coordinates

namespace Sl3Rank.Sl3.FlagTenCodes
open Matrix Finset Bits
set_option maxHeartbeats 3200000
set_option maxRecDepth 100000

/-- Removing the five selected-inactive whole terms preserves every selected
point weight on the radical, including repeats. -/
theorem extracted_weight (D : Decomp (Fin 8) (Fin 8) (Fin 8) 18)
    (E : Decomp (Fin 4) (Fin 7) (Fin 7) 13) (e : Fin 13 ≃ selected D)
    (ha : ∀ t,E.a t=R*ᵥ D.b (e t)) (q : Fin 4 → F2) :
    E.wt1 q=D.wt2 (q ᵥ* R) := by
  classical
  have hd (t : Fin 18) : (R*ᵥ D.b t) ⬝ᵥ q=D.b t ⬝ᵥ(q ᵥ* R) := by
    calc
      _ = q ⬝ᵥ (R*ᵥ D.b t) := dotProduct_comm _ _
      _ = (q ᵥ* R) ⬝ᵥ D.b t := dotProduct_mulVec _ _ _
      _ = _ := dotProduct_comm _ _
  unfold Decomp.wt1 Decomp.wt2
  apply card_bij (fun t _ => (e t).val)
  · intro t ht
    refine mem_filter.2 ⟨mem_univ _,?_⟩
    have hh := (mem_filter.1 ht).2
    rw [ha t,hd] at hh
    exact hh
  · intro i hi j hj hij
    exact e.injective (Subtype.ext hij)
  · intro t ht
    have hactive := (mem_filter.1 ht).2
    have hselected : t∈selected D := by
      refine mem_filter.2 ⟨mem_univ _,?_⟩
      intro hz
      rw [← hd t,hz,zero_dotProduct] at hactive
      exact zero_ne_one hactive
    let v : selected D := ⟨t,hselected⟩
    refine ⟨e.symm v,?_,?_⟩
    · refine mem_filter.2 ⟨mem_univ _,?_⟩
      rw [ha,e.apply_symm_apply]
      change (R*ᵥ D.b t) ⬝ᵥ q=1
      rw [hd]
      exact hactive
    · exact congrArg Subtype.val (e.apply_symm_apply v)

def physical : Fin 16 → ℕ := ![0,1,2,3,32,33,34,35,64,65,66,67,96,97,98,99]

theorem physical_checked : ∀ q : Fin 16,vec 4 q.val ᵥ* R=vec 8 (physical q) := by decide +kernel

theorem extracted_mask_weight (D : Decomp (Fin 8) (Fin 8) (Fin 8) 18)
    (E : Decomp (Fin 4) (Fin 7) (Fin 7) 13) (e : Fin 13 ≃ selected D)
    (ha : ∀ t,E.a t=R*ᵥ D.b (e t)) (q : Fin 16) :
    E.wt1 (vec 4 q.val)=D.wt2 (vec 8 (physical q)) := by
  rw [extracted_weight D E e ha,physical_checked]

end Sl3Rank.Sl3.FlagTenCodes
#print axioms Sl3Rank.Sl3.FlagTenCodes.extracted_mask_weight
