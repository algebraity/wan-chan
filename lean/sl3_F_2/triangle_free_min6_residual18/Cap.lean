import sl3_F_2.triangle_free_min6_residual18.Coordinates
import sl3_F_2.affine_cap12_query.Cap

namespace Sl3Rank.TriangleFreeResidual
open Finset Matrix LowWeightDirections
set_option maxHeartbeats 2400000

def parityPoints (H : (Fin 12 → F2) →ₗ[F2] (Fin 5 → F2)) : Finset (Fin 5 → F2) :=
  univ.image (checkColumn H)

theorem parityPoints_card (C : Submodule F2 (Fin 12 → F2))
    (hmin : ∀ x∈C,x≠0 → 4≤supportWeight x)
    (H : (Fin 12 → F2) →ₗ[F2] (Fin 5 → F2)) (hker : LinearMap.ker H=C) :
    (parityPoints H).card=12 := by
  unfold parityPoints
  rw [card_image_of_injective _ (check_columns_injective C hmin H hker),card_univ,Fintype.card_fin]

theorem parityPoints_zero (C : Submodule F2 (Fin 12 → F2))
    (hmin : ∀ x∈C,x≠0 → 4≤supportWeight x)
    (H : (Fin 12 → F2) →ₗ[F2] (Fin 5 → F2)) (hker : LinearMap.ker H=C) : 0∉parityPoints H := by
  intro hz
  obtain ⟨j,_,hj⟩ := mem_image.1 hz
  exact check_columns_nonzero C hmin H hker j hj

theorem parityPoints_sumFree (C : Submodule F2 (Fin 12 → F2))
    (hmin : ∀ x∈C,x≠0 → 4≤supportWeight x)
    (H : (Fin 12 → F2) →ₗ[F2] (Fin 5 → F2)) (hker : LinearMap.ker H=C) :
    Sat.AffineCap12.SumFree (parityPoints H) := by
  intro x hx y hy hxy hsum
  obtain ⟨i,_,rfl⟩ := mem_image.1 hx
  obtain ⟨j,_,rfl⟩ := mem_image.1 hy
  obtain ⟨k,_,hs⟩ := mem_image.1 hsum
  have hij : i≠j := by intro he;apply hxy;rw [he]
  have hik : i≠k := by
    intro he
    rw [← he] at hs
    have hh : checkColumn H j=0 := add_left_cancel (hs.symm.trans (add_zero _).symm)
    exact check_columns_nonzero C hmin H hker j hh
  have hjk : j≠k := by
    intro he
    rw [← he] at hs
    have hh : checkColumn H i=0 := add_right_cancel (hs.symm.trans (zero_add _).symm)
    exact check_columns_nonzero C hmin H hker i hh
  apply check_columns_no_triple C hmin H hker i j k hij hik hjk
  rw [← hs]
  funext q
  exact F2.add_self _

theorem canonical_residual_cap (f : Fin 18 → Fin 8 → F2)
    (hnz : ∀ t,f t≠0) (hmin : ∀ x : Fin 8 → F2,x≠0 → 6≤weight f x) (hno : NoSixTriple f) :
    ∃ (c : Fin 8 → F2) (e : Fin 12 ≃ {t : Fin 18 // f t ⬝ᵥ c=0})
      (H : (Fin 12 → F2) →ₗ[F2] (Fin 5 → F2)),
      weight f c=6 ∧ LinearMap.ker H=LinearMap.range (canonicalResidual f c e) ∧
      Function.Surjective H ∧ (parityPoints H).card=12 ∧ 0∉parityPoints H ∧
      Sat.AffineCap12.SumFree (parityPoints H) := by
  obtain ⟨c,hc0,hc⟩ := minimum_six_weight_six_exists f hnz hmin
  obtain ⟨e⟩ := residual_index_equiv f c hc
  let C := LinearMap.range (canonicalResidual f c e)
  have hdim := canonicalResidual_finrank f hmin c hc e
  have hdist := canonicalResidual_minimum f hmin hno c hc e
  obtain ⟨H,hker,hsurj⟩ := parity_check_exists C hdim
  exact ⟨c,e,H,hc,hker,hsurj,parityPoints_card C hdist H hker,
    parityPoints_zero C hdist H hker,parityPoints_sumFree C hdist H hker⟩

end Sl3Rank.TriangleFreeResidual
#print axioms Sl3Rank.TriangleFreeResidual.canonical_residual_cap
