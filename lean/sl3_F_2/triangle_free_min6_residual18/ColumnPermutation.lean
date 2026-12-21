import sl3_F_2.triangle_free_min6_residual18.Coordinates

namespace Sl3Rank.TriangleFreeResidual
open Finset
set_option maxHeartbeats 2400000

/-- Equal unordered point sets of two injective coordinate lists give an
explicitly quantified coordinate permutation. No matrix rank is assumed. -/
theorem column_permutation {α : Type*} [DecidableEq α] (f g : Fin 12 → α)
    (hf : Function.Injective f) (hg : Function.Injective g)
    (hsets : univ.image f=univ.image g) : ∃ e : Equiv.Perm (Fin 12),∀ j,f (e j)=g j := by
  classical
  have hex (j : Fin 12) : ∃ i,f i=g j := by
    have hm : g j∈univ.image f := by rw [hsets];exact mem_image.2 ⟨j,mem_univ _,rfl⟩
    obtain ⟨i,_,hi⟩ := mem_image.1 hm
    exact ⟨i,hi⟩
  let p : Fin 12 → Fin 12 := fun j => Classical.choose (hex j)
  have hp (j : Fin 12) : f (p j)=g j := Classical.choose_spec (hex j)
  have hinj : Function.Injective p := by
    intro i j he
    apply hg
    rw [← hp i,← hp j,he]
  let e : Equiv.Perm (Fin 12) := Equiv.ofBijective p
    ((Fintype.bijective_iff_injective_and_card p).2 ⟨hinj,rfl⟩)
  exact ⟨e,hp⟩

end Sl3Rank.TriangleFreeResidual
#print axioms Sl3Rank.TriangleFreeResidual.column_permutation
