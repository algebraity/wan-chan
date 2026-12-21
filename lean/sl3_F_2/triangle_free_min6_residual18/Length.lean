import sl3_F_2.triangle_free_min6_residual18.Dimension

namespace Sl3Rank.TriangleFreeResidual
open Finset Matrix LowWeightDirections
set_option maxHeartbeats 1800000

theorem residual_length (f : Fin 18 → Fin 8 → F2) (c : Fin 8 → F2) (hc : weight f c=6) :
    Fintype.card {t : Fin 18 // f t ⬝ᵥ c=0}=12 := by
  classical
  rw [Fintype.card_subtype]
  have he : (univ.filter fun t : Fin 18 => ¬f t ⬝ᵥ c=0)=suppY f univ c := by
    ext t
    simp only [suppY,mem_filter,mem_univ,true_and]
    exact (by decide +kernel : ∀ b : F2,¬b=0 ↔ b=1) _
  have hh := card_filter_add_card_filter_not (s := (univ : Finset (Fin 18)))
    (fun t => f t ⬝ᵥ c=0)
  rw [he,card_univ,Fintype.card_fin] at hh
  change _+weight f c=18 at hh
  omega

/-- The canonical twelve-coordinate residual index set exists without a choice
of a physical GL8 normalization. -/
theorem residual_index_equiv (f : Fin 18 → Fin 8 → F2) (c : Fin 8 → F2) (hc : weight f c=6) :
    Nonempty (Fin 12 ≃ {t : Fin 18 // f t ⬝ᵥ c=0}) := by
  classical
  apply Fintype.card_eq.mp
  simp only [Fintype.card_fin,residual_length f c hc]

end Sl3Rank.TriangleFreeResidual
#print axioms Sl3Rank.TriangleFreeResidual.residual_index_equiv
