import sl3_F_2.triangle_free_min6_residual18.CanonicalData

namespace Sl3Rank.TriangleFreeResidual.Canonical
open Finset Matrix Bits
set_option maxHeartbeats 2400000

def parityMap (k : Fin 2) := (parity k).mulVecLin
def generatorMap (k : Fin 2) := (generator k).mulVecLin

theorem generator_injective (k : Fin 2) : Function.Injective (generatorMap k) :=
  LinearMap.ker_eq_bot.1 (Matrix.ker_mulVecLin_eq_bot_iff.2 (generator_kernel k))

theorem parity_surjective (k : Fin 2) : Function.Surjective (parityMap k) := by
  intro y
  refine ⟨rightInverse k*ᵥy,?_⟩
  change parity k*ᵥ(rightInverse k*ᵥy)=y
  rw [Matrix.mulVec_mulVec,parity_section_one,Matrix.one_mulVec]

theorem generator_finrank (k : Fin 2) : Module.finrank F2 (LinearMap.range (generatorMap k))=7 := by
  rw [LinearMap.finrank_range_of_inj (generator_injective k),Module.finrank_pi,Fintype.card_fin]

theorem parity_kernel_finrank (k : Fin 2) : Module.finrank F2 (LinearMap.ker (parityMap k))=7 := by
  have hr : LinearMap.range (parityMap k)=⊤ := LinearMap.range_eq_top.2 (parity_surjective k)
  have hh := LinearMap.finrank_range_add_finrank_ker (parityMap k)
  rw [hr,finrank_top,Module.finrank_pi,Module.finrank_pi,Fintype.card_fin,Fintype.card_fin] at hh
  omega

theorem canonical_kernel (k : Fin 2) : LinearMap.range (generatorMap k)=LinearMap.ker (parityMap k) := by
  apply Submodule.eq_of_le_of_finrank_eq
  · intro x hx
    obtain ⟨u,rfl⟩ := hx
    change parity k*ᵥ(generator k*ᵥu)=0
    rw [Matrix.mulVec_mulVec,parity_generator_zero,Matrix.zero_mulVec]
  · rw [generator_finrank,parity_kernel_finrank]

end Sl3Rank.TriangleFreeResidual.Canonical
#print axioms Sl3Rank.TriangleFreeResidual.Canonical.canonical_kernel
