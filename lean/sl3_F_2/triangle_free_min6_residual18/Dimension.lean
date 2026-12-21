import sl3_F_2.triangle_free_min6_residual18.Supports
import Mathlib.LinearAlgebra.FiniteDimensional.Lemmas

namespace Sl3Rank.TriangleFreeResidual
open Finset Matrix LowWeightDirections
set_option maxHeartbeats 2400000

noncomputable def residualMap (f : Fin 18 → Fin 8 → F2) (c : Fin 8 → F2) :
    (Fin 8 → F2) →ₗ[F2] ({t : Fin 18 // f t ⬝ᵥ c=0} → F2) where
  toFun x t := f t.val ⬝ᵥ x
  map_add' x y := by funext t;exact dotProduct_add _ _ _
  map_smul' a x := by funext t;exact dotProduct_smul _ _ _

theorem residualMap_self (f : Fin 18 → Fin 8 → F2) (c : Fin 8 → F2) :
    residualMap f c c=0 := by funext t;exact t.property

theorem residualMap_ker (f : Fin 18 → Fin 8 → F2)
    (hmin : ∀ x : Fin 8 → F2,x≠0 → 6≤weight f x) (c : Fin 8 → F2)
    (hc : weight f c=6) : LinearMap.ker (residualMap f c)=Submodule.span F2 {c} := by
  apply le_antisymm
  · intro x hx
    have hz : residualMap f c x=0 := hx
    have hh := residual_kernel_elements f hmin c hc x (fun t ht => congrFun hz ⟨t,ht⟩)
    rcases hh with h0 | h1
    · rw [h0];exact Submodule.zero_mem _
    · rw [h1];exact Submodule.subset_span (Set.mem_singleton c)
  · apply (Submodule.span_singleton_le_iff_mem c _).2
    exact residualMap_self f c

theorem residualMap_range_finrank (f : Fin 18 → Fin 8 → F2)
    (hmin : ∀ x : Fin 8 → F2,x≠0 → 6≤weight f x) (c : Fin 8 → F2)
    (hc : weight f c=6) : Module.finrank F2 (LinearMap.range (residualMap f c))=7 := by
  have hc0 : c≠0 := by intro hz;rw [hz,weight_zero] at hc;omega
  have hk : Module.finrank F2 (LinearMap.ker (residualMap f c))=1 := by
    rw [residualMap_ker f hmin c hc]
    exact finrank_span_singleton hc0
  have hh := LinearMap.finrank_range_add_finrank_ker (residualMap f c)
  rw [hk,Module.finrank_pi,Fintype.card_fin] at hh
  omega

theorem residual_minimum_four (f : Fin 18 → Fin 8 → F2)
    (hmin : ∀ x : Fin 8 → F2,x≠0 → 6≤weight f x) (hno : NoSixTriple f)
    (c : Fin 8 → F2) (hc : weight f c=6) (x : Fin 8 → F2) (hx0 : x≠0) (hxc : x≠c) :
    4≤residualWeight f c x := by
  have hsum : x+c≠0 := by
    intro hz
    apply hxc
    have hh := congrArg (fun z : Fin 8 → F2 => z+c) hz
    have hcc : c+c=0 := by funext i;exact F2.add_self _
    simpa only [add_assoc,hcc,add_zero,zero_add] using hh
  have h1 := hmin x hx0
  have h2 := hmin (x+c) hsum
  have he := residual_weight_sum f c x
  have hn := hno x c hxc
  rw [hc] at he
  by_contra hh
  have hwx : weight f x=6 := by omega
  have hwxc : weight f (x+c)=6 := by omega
  exact hn hwx hc hwxc

end Sl3Rank.TriangleFreeResidual
#print axioms Sl3Rank.TriangleFreeResidual.residualMap_range_finrank
#print axioms Sl3Rank.TriangleFreeResidual.residual_minimum_four
