import sl3_F_2.triangle_free_min6_lifts18.Projective

namespace Sl3Rank.TriangleFreeLifts
open Finset Matrix LowWeightDirections TriangleFreeResidual
set_option maxHeartbeats 2400000
set_option maxRecDepth 100000

variable {f : Fin 18 → Fin 8 → F2}

def Frame.slot (F : Frame f) : Fin 6 ⊕ Fin 12 → Fin 18 :=
  Sum.elim (fun i => (F.support i).val) (fun j => (F.outside (F.permutation j)).val)

theorem Frame.slot_injective (F : Frame f) : Function.Injective F.slot := by
  intro x y he
  rcases x with i | i <;> rcases y with j | j
  · exact congrArg Sum.inl (F.support.injective (Subtype.ext he))
  · have hh := congrArg (fun t : Fin 18 => f t ⬝ᵥ F.c) he
    change f (F.support i).val ⬝ᵥ F.c=f (F.outside (F.permutation j)).val ⬝ᵥ F.c at hh
    rw [(F.support i).property,(F.outside (F.permutation j)).property] at hh
    exact False.elim ((by decide : (1 : F2)≠0) hh)
  · have hh := congrArg (fun t : Fin 18 => f t ⬝ᵥ F.c) he
    change f (F.outside (F.permutation i)).val ⬝ᵥ F.c=f (F.support j).val ⬝ᵥ F.c at hh
    rw [(F.outside (F.permutation i)).property,(F.support j).property] at hh
    exact False.elim ((by decide : (0 : F2)≠1) hh)
  · exact congrArg Sum.inr (F.permutation.injective (F.outside.injective (Subtype.ext he)))

noncomputable def Frame.coordinates (F : Frame f) : Fin 6 ⊕ Fin 12 ≃ Fin 18 :=
  Equiv.ofBijective F.slot ((Fintype.bijective_iff_injective_and_card F.slot).2 ⟨F.slot_injective,by simp⟩)

theorem Frame.coordinate_support (F : Frame f) (i : Fin 6) : F.coordinates (Sum.inl i)=(F.support i).val := rfl

theorem Frame.coordinate_outside (F : Frame f) (j : Fin 12) : F.coordinates (Sum.inr j)=(F.outside (F.permutation j)).val := rfl

theorem Frame.weight_blocks (F : Frame f) (x : Fin 8 → F2) :
    weight f x=(univ.filter fun i : Fin 6 => f (F.support i).val ⬝ᵥ x=1).card+
      (univ.filter fun j : Fin 12 => f (F.outside (F.permutation j)).val ⬝ᵥ x=1).card := by
  simp only [weight,suppY,card_filter]
  rw [← Equiv.sum_comp F.coordinates,Fintype.sum_sum_type]
  rfl

end Sl3Rank.TriangleFreeLifts
#print axioms Sl3Rank.TriangleFreeLifts.Frame.weight_blocks
