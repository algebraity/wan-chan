import sl3_F_2.flag_near5_exclusion18.SpanCapacity
namespace Sl3Rank.BinaryMinor
open Matrix Finset Bits
set_option maxHeartbeats 4000000

/-- A binary coefficient functional in the fixed first/row/column flattening. -/
def tensorFunctional (mask : ℕ) (T : Tensor3 (Fin 4) (Fin 7) (Fin 7)) : F2 :=
  ∑ j : Fin 7,∑ i : Fin 7,∑ k : Fin 4,
    bitF mask (49*k.val+7*i.val+j.val)*T k i j

def separatorRow (mask : ℕ) (a : Fin 4 → F2) (j : Fin 7) : Fin 7 → F2 :=
  fun i => ∑ k : Fin 4,bitF mask (49*k.val+7*i.val+j.val)*a k

theorem tensorFunctional_eval (mask : ℕ) (E : Decomp (Fin 4) (Fin 7) (Fin 7) 13) :
    tensorFunctional mask E.eval=
      ∑ t : Fin 13,∑ j : Fin 7,(E.b t ⬝ᵥ separatorRow mask (E.a t) j)*E.c t j := by
  unfold tensorFunctional Decomp.eval
  simp_rw [Finset.mul_sum]
  calc
    _ = ∑ j : Fin 7,∑ i : Fin 7,∑ t : Fin 13,∑ k : Fin 4,
        bitF mask (49*k.val+7*i.val+j.val)*(E.a t k*E.b t i*E.c t j) := by
      apply sum_congr rfl
      intro j _
      apply sum_congr rfl
      intro i _
      exact sum_comm
    _ = ∑ j : Fin 7,∑ t : Fin 13,∑ i : Fin 7,∑ k : Fin 4,
        bitF mask (49*k.val+7*i.val+j.val)*(E.a t k*E.b t i*E.c t j) := by
      apply sum_congr rfl
      intro j _
      exact sum_comm
    _ = ∑ t : Fin 13,∑ j : Fin 7,∑ i : Fin 7,∑ k : Fin 4,
        bitF mask (49*k.val+7*i.val+j.val)*(E.a t k*E.b t i*E.c t j) := sum_comm
    _ = _ := by
      apply sum_congr rfl
      intro t _
      apply sum_congr rfl
      intro j _
      simp only [dotProduct,separatorRow,Finset.sum_mul,Finset.mul_sum]
      apply sum_congr rfl
      intro i _
      apply sum_congr rfl
      intro k _
      ring

/-- A one-mode separator excludes ordinary factors in the displayed spans,
while the other factor family is completely unrestricted. -/
theorem one_mode_separator_impossible (mask : ℕ)
    (E : Decomp (Fin 4) (Fin 7) (Fin 7) 13)
    (T : Tensor3 (Fin 4) (Fin 7) (Fin 7)) (he : E.eval=T)
    (B : Fin 13 → List ℕ) (hmem : ∀ t,E.b t∈spanL 7 (B t))
    (hsep : ∀ t,∀ b∈B t,∀ j,vec 7 b ⬝ᵥ separatorRow mask (E.a t) j=0)
    (ht : tensorFunctional mask T=1) : False := by
  have hz : tensorFunctional mask E.eval=0 := by
    rw [tensorFunctional_eval]
    apply sum_eq_zero
    intro t _
    apply sum_eq_zero
    intro j _
    rw [dot_zero_of_mem_spanL (B t) (separatorRow mask (E.a t) j) (E.b t)
      (fun b hb => hsep t b hb j) (hmem t),zero_mul]
  rw [he,ht] at hz
  exact one_ne_zero hz
end Sl3Rank.BinaryMinor
#print axioms Sl3Rank.BinaryMinor.one_mode_separator_impossible
