import sl3_F_2.triangle_free_min6_residual18.Binary

namespace Sl3Rank.TriangleFreeResidual
open Finset Matrix LowWeightDirections
set_option maxHeartbeats 1800000

theorem triangle_free_has_odd_word (f : Fin 18 → Fin 8 → F2)
    (hnz : ∀ t,f t≠0) (hmin : ∀ x : Fin 8 → F2,x≠0 → 6≤weight f x)
    (hno : NoSixTriple f) : ∃ x : Fin 8 → F2,weight f x%2=1 := by
  classical
  by_contra hn
  push_neg at hn
  have he : ∀ x : Fin 8 → F2,weight f x%2=0 := by
    intro x
    have hlt := Nat.mod_lt (weight f x) (by omega : 0<2)
    have hh := hn x
    omega
  have hlo := even_minimum_six_short_ge_thirty_six f hnz hmin he
  have hhi := triangle_free_short_le24 f hmin hno
  omega

theorem triangle_free_columns_injective (f : Fin 18 → Fin 8 → F2)
    (hnz : ∀ t,f t≠0) (hmin : ∀ x : Fin 8 → F2,x≠0 → 6≤weight f x)
    (hno : NoSixTriple f) : Function.Injective f := by
  intro s t he
  by_contra hne
  have hlo := repeated_minimum_six_short_ge_twenty_seven f hnz hmin s t hne he
  have hhi := triangle_free_short_le24 f hmin hno
  omega

/-- The complete moment/counting reduction before residual normalization. -/
theorem triangle_free_escape (f : Fin 18 → Fin 8 → F2)
    (hnz : ∀ t,f t≠0) (hmin : ∀ x : Fin 8 → F2,x≠0 → 6≤weight f x)
    (hno : NoSixTriple f) :
    16≤(shortDirections f).card ∧ (shortDirections f).card≤24 ∧ Function.Injective f ∧
      (∃ x : Fin 8 → F2,weight f x%2=1) ∧ (∃ x : Fin 8 → F2,x≠0 ∧ weight f x=6) :=
  ⟨minimum_six_short_ge_sixteen f hnz hmin,triangle_free_short_le24 f hmin hno,
    triangle_free_columns_injective f hnz hmin hno,triangle_free_has_odd_word f hnz hmin hno,
    minimum_six_weight_six_exists f hnz hmin⟩

end Sl3Rank.TriangleFreeResidual
#print axioms Sl3Rank.TriangleFreeResidual.triangle_free_escape
