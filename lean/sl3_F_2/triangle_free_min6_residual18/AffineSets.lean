import sl3_F_2.triangle_free_min6_residual18.AffinePoints
import sl3_F_2.triangle_free_min6_residual18.MissingMain

namespace Sl3Rank.TriangleFreeResidual.MissingTransport
open Finset Matrix Bits AffineCoordinates
set_option maxHeartbeats 3000000
set_option maxRecDepth 100000

noncomputable def point4 (u : Fin 16) : Fin 5 → F2 := affinePoint (vec 4 u.val)
noncomputable def allAffine : Finset (Fin 5 → F2) := univ.image point4
noncomputable def pointsOfNat (s : Finset ℕ) : Finset (Fin 5 → F2) := s.image (fun n => affinePoint (vec 4 n))
noncomputable def representativePoints (kind : ℕ) : Finset (Fin 5 → F2) := pointsOfNat (representative kind).toFinset

theorem point4_injective : Function.Injective point4 := by
  exact (by decide +kernel : ∀ i j : Fin 16,point4 i=point4 j → i=j)

theorem allAffine_eq : allAffine=univ.filter fun x : Fin 5 → F2 => x 0=1 := by decide +kernel

theorem affinePoint_tail (x : Fin 5 → F2) (hx : x 0=1) : affinePoint (tail4 x)=x := by
  funext j
  exact Fin.cases hx.symm (fun _ => rfl) j

theorem coordinates_image (a : Fin 31) (S : Finset (Fin 5 → F2))
    (h : ∀ x∈S,vec 5 (a.val+1) ⬝ᵥ x=1) :
    (affineIndices a S).image point4=S.image (functionalCoordinates a) := by
  rw [affineIndices,Finset.image_image]
  apply image_congr
  intro x hx
  change affinePoint (vec 4 (index4 (tail4 (forward a*ᵥx))).val)=forward a*ᵥx
  rw [vec_index4]
  apply affinePoint_tail
  exact (first_coordinate a x).trans (h x hx)

theorem parityLift_allAffine (r : Rec) (hr : Ready r) :
    allAffine.image (parityLift r hr)=allAffine := by
  apply eq_of_subset_of_card_le
  · intro y hy
    obtain ⟨x,hx,rfl⟩ := mem_image.1 hy
    rw [allAffine_eq] at hx ⊢
    apply mem_filter.2
    refine ⟨mem_univ _,?_⟩
    change x 0=1
    exact (mem_filter.1 hx).2
  · rw [card_image_of_injective _ (parityLift r hr).injective]

theorem parityLift_representative (r : Rec) (hr : Ready r) :
    (representativePoints r.kind).image (parityLift r hr)=pointsOfNat r.missing.toFinset := by
  unfold representativePoints pointsOfNat
  rw [Finset.image_image]
  have he : (((representative r.kind).map (affineNat r)).toFinset).image
      (fun n => affinePoint (vec 4 n))=r.missing.toFinset.image (fun n => affinePoint (vec 4 n)) :=
    congrArg (fun s : Finset ℕ => s.image (fun n => affinePoint (vec 4 n))) hr.2.2.2.2.2.2.2
  have hm : ((representative r.kind).map (affineNat r)).toFinset=
      (representative r.kind).toFinset.image (affineNat r) := by
    ext n
    simp only [List.mem_toFinset,List.mem_map,mem_image]
  rw [hm,Finset.image_image] at he
  apply Eq.trans ?_ he
  apply image_congr
  intro x hx
  exact parityLift_point r hr x

theorem pointsOfNat_image (M : Finset (Fin 16)) : pointsOfNat (M.image Fin.val)=M.image point4 := by
  unfold pointsOfNat point4
  rw [Finset.image_image]
  rfl

end Sl3Rank.TriangleFreeResidual.MissingTransport
#print axioms Sl3Rank.TriangleFreeResidual.MissingTransport.parityLift_representative
