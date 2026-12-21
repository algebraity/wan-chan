import sl3_F_2.triangle_free_min6_residual18.MissingData

namespace Sl3Rank.TriangleFreeResidual.MissingTransport
open Finset Matrix Bits
set_option maxHeartbeats 3000000
set_option maxRecDepth 100000

theorem vector_add_self {n : ℕ} (v : Fin n → F2) : v+v=0 := by funext i;exact F2.add_self _

noncomputable def affineLift (r : Rec) (hr : Ready r) :
    (F2 × (Fin 4 → F2)) ≃ₗ[F2] (F2 × (Fin 4 → F2)) where
  toFun x := (x.1,matrix r*ᵥx.2+x.1•vec 4 r.translation)
  invFun y := (y.1,inverse r*ᵥ(y.2+y.1•vec 4 r.translation))
  left_inv x := by
    obtain ⟨_,_,_,_,_,hQP,_,_⟩ := hr
    apply Prod.ext
    · rfl
    · simp only
      rw [add_assoc,vector_add_self,add_zero,Matrix.mulVec_mulVec,hQP,Matrix.one_mulVec]
  right_inv y := by
    obtain ⟨_,_,_,_,_,_,hPQ,_⟩ := hr
    apply Prod.ext
    · rfl
    · simp only
      rw [Matrix.mulVec_mulVec,hPQ,Matrix.one_mulVec,add_assoc,vector_add_self,add_zero]
  map_add' x y := by
    apply Prod.ext
    · rfl
    · change matrix r*ᵥ(x.2+y.2)+(x.1+y.1)•vec 4 r.translation=
        (matrix r*ᵥx.2+x.1•vec 4 r.translation)+(matrix r*ᵥy.2+y.1•vec 4 r.translation)
      rw [Matrix.mulVec_add,add_smul]
      ac_rfl
  map_smul' a x := by
    apply Prod.ext
    · rfl
    · change matrix r*ᵥ(a•x.2)+(a*x.1)•vec 4 r.translation=
        a•(matrix r*ᵥx.2+x.1•vec 4 r.translation)
      rw [Matrix.mulVec_smul,smul_add,smul_smul]

noncomputable def split5 : (Fin 5 → F2) ≃ₗ[F2] (F2 × (Fin 4 → F2)) where
  toFun x := (x 0,AffineCoordinates.tail4 x)
  invFun p := Fin.cases p.1 p.2
  left_inv x := by funext j;exact Fin.cases rfl (fun _ => rfl) j
  right_inv p := rfl
  map_add' _ _ := rfl
  map_smul' _ _ := rfl

noncomputable def parityLift (r : Rec) (hr : Ready r) : (Fin 5 → F2) ≃ₗ[F2] (Fin 5 → F2) :=
  split5.trans ((affineLift r hr).trans split5.symm)

end Sl3Rank.TriangleFreeResidual.MissingTransport
#print axioms Sl3Rank.TriangleFreeResidual.MissingTransport.parityLift
