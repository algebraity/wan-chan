import sl3_F_2.semisimple_minimal12_point_seven_eight_obstruction18.CoefficientRows
import Sl3Rank.Sl3

namespace Sl3Rank.Sl3.Sem12SevenEightSlots
open Matrix Finset Bits BinaryMinor CodeTightDomains
set_option maxHeartbeats 4000000

def restrictionTarget (W : Fin 4 → Fin 8 → F2) : Tensor3 (Fin 4) (Fin 8) (Fin 8) :=
  fun h i k => tau.form (Pi.single i 1) (W h) (Pi.single k 1)

/-- Only the selected B restriction is used. All full original opposite
coordinates remain in the256 equations; every outside B contribution
vanishes at the displayed physical input vectors. -/
theorem original_selected_full_restriction_equations
    {r : ℕ} (D : Decomp (Fin 8) (Fin 8) (Fin 8) r) (hD : D.eval=tau)
    (W : Fin 4 → Fin 8 → F2) (J : Finset (Fin r)) (e : Fin 12 ≃ J)
    (hOutside : ∀ t,t∉J → ∀ h : Fin 4,D.b t ⬝ᵥ W h=0) :
    ∀ h : Fin 4,∀ i k : Fin 8,
      (∑ t : Fin 12,(D.b (e t) ⬝ᵥ W h)*(D.a (e t) i*D.c (e t) k))=
        restrictionTarget W h i k := by
  classical
  intro h i k
  have hsum : (∑ t : Fin 12,(D.b (e t) ⬝ᵥ W h)*(D.a (e t) i*D.c (e t) k))=
      ∑ t∈J,(D.b t ⬝ᵥ W h)*(D.a t i*D.c t k) := by
    calc
      _=∑ t : J,(D.b t ⬝ᵥ W h)*(D.a t i*D.c t k) :=
        Fintype.sum_equiv e _ _ (fun _ => rfl)
      _=_ := Finset.sum_coe_sort J (fun t => (D.b t ⬝ᵥ W h)*(D.a t i*D.c t k))
  rw [hsum]
  have hfull : (∑ t∈J,(D.b t ⬝ᵥ W h)*(D.a t i*D.c t k))=
      ∑ t : Fin r,(D.b t ⬝ᵥ W h)*(D.a t i*D.c t k) := by
    apply Finset.sum_subset (Finset.subset_univ J)
    intro t ht hn
    rw [hOutside t hn h,zero_mul]
  rw [hfull]
  have hf := D.form_eval (Pi.single i 1) (W h) (Pi.single k 1)
  rw [hD] at hf
  simp only [dotProduct_single,mul_one] at hf
  change _=tau.form (Pi.single i 1) (W h) (Pi.single k 1)
  rw [hf]
  apply Finset.sum_congr rfl
  intro t ht
  ring

/-- Full factor membership supplies original factor-coordinate vectors;
their products satisfy every checked literal coefficient source row.
No arbitrary affine matrix solution is promoted to an ordinary factor. -/
theorem original_selected_full_factor_source_coefficients
    {r : ℕ} (D : Decomp (Fin 8) (Fin 8) (Fin 8) r) (hD : D.eval=tau)
    (W : Fin 4 → Fin 8 → F2) (J : Finset (Fin r)) (e : Fin 12 ≃ J)
    (hOutside : ∀ t,t∉J → ∀ h : Fin 4,D.b t ⬝ᵥ W h=0)
    (U V : J → Fin 7 → Fin 8 → F2)
    (hA : ∀ t : J,D.a t∈Submodule.span F2 (Set.range (U t)))
    (hC : ∀ t : J,D.c t∈Submodule.span F2 (Set.range (V t)))
    (rows rhs : List ℕ)
    (hg : FullRowsGood (fun t h => D.b (e t) ⬝ᵥ W h)
      (fun t => U (e t)) (fun t => V (e t)) (restrictionTarget W) rows rhs) :
    ∃ a c : Fin 12 → Fin 7 → F2,
      (∀ t,∑ j,a t j • U (e t) j=D.a (e t)) ∧
      (∀ t,∑ j,c t j • V (e t) j=D.c (e t)) ∧
      SourceHolds (originalProducts a c) rows rhs := by
  classical
  have hA' (t : Fin 12) : ∃ v : Fin 7 → F2,∑ j,v j • U (e t) j=D.a (e t) :=
    (Submodule.mem_span_range_iff_exists_fun F2).1 (hA (e t))
  have hC' (t : Fin 12) : ∃ v : Fin 7 → F2,∑ j,v j • V (e t) j=D.c (e t) :=
    (Submodule.mem_span_range_iff_exists_fun F2).1 (hC (e t))
  choose a ha using hA'
  choose c hc using hC'
  refine ⟨a,c,ha,hc,?_⟩
  exact original_full_factors_source_holds (fun t h => D.b (e t) ⬝ᵥ W h)
    (fun t => D.a (e t)) (fun t => D.c (e t)) (restrictionTarget W)
    (original_selected_full_restriction_equations D hD W J e hOutside)
    (fun t => U (e t)) (fun t => V (e t)) a c ha hc rows rhs hg

end Sl3Rank.Sl3.Sem12SevenEightSlots
#print axioms Sl3Rank.Sl3.Sem12SevenEightSlots.original_selected_full_restriction_equations
#print axioms Sl3Rank.Sl3.Sem12SevenEightSlots.original_selected_full_factor_source_coefficients
