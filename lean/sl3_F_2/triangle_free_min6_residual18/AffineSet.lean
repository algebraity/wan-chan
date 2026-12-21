import sl3_F_2.triangle_free_min6_residual18.AffineCoordinates

namespace Sl3Rank.TriangleFreeResidual.AffineCoordinates
open Finset Matrix Bits
set_option maxHeartbeats 2400000
set_option maxRecDepth 100000

theorem vector4_cover : ∀ x : Fin 4 → F2,∃ j : Fin 16,vec 4 j.val=x := by decide +kernel

noncomputable def index4 (x : Fin 4 → F2) : Fin 16 := Classical.choose (vector4_cover x)

theorem vec_index4 (x : Fin 4 → F2) : vec 4 (index4 x).val=x := Classical.choose_spec (vector4_cover x)

theorem index4_injective : Function.Injective index4 := by
  intro x y he
  have hh := congrArg (fun j : Fin 16 => vec 4 j.val) he
  simpa only [vec_index4] using hh

def tail4 (x : Fin 5 → F2) : Fin 4 → F2 := fun j => x j.succ

noncomputable def affineIndex (a : Fin 31) (x : Fin 5 → F2) : Fin 16 :=
  index4 (tail4 (forward a*ᵥx))

noncomputable def affineIndices (a : Fin 31) (S : Finset (Fin 5 → F2)) : Finset (Fin 16) :=
  S.image (affineIndex a)

theorem affineIndex_injOn (a : Fin 31) (S : Finset (Fin 5 → F2))
    (h : ∀ x∈S,vec 5 (a.val+1) ⬝ᵥ x=1) : Set.InjOn (affineIndex a) S := by
  intro x hx y hy he
  have ht : tail4 (forward a*ᵥx)=tail4 (forward a*ᵥy) := index4_injective he
  apply forward_injective a
  funext j
  refine Fin.cases ?_ (fun k => ?_) j
  · exact (first_coordinate a x).trans ((h x hx).trans ((h y hy).symm.trans (first_coordinate a y).symm))
  · exact congrFun ht k

theorem affineIndices_card (a : Fin 31) (S : Finset (Fin 5 → F2))
    (h : ∀ x∈S,vec 5 (a.val+1) ⬝ᵥ x=1) : (affineIndices a S).card=S.card :=
  card_image_of_injOn (affineIndex_injOn a S h)

theorem missing_four (a : Fin 31) (S : Finset (Fin 5 → F2))
    (h : ∀ x∈S,vec 5 (a.val+1) ⬝ᵥ x=1) (hc : S.card=12) :
    ((univ : Finset (Fin 16))\affineIndices a S).card=4 := by
  rw [card_sdiff_of_subset (subset_univ _),card_univ,Fintype.card_fin,affineIndices_card a S h,hc]

end Sl3Rank.TriangleFreeResidual.AffineCoordinates
#print axioms Sl3Rank.TriangleFreeResidual.AffineCoordinates.missing_four
