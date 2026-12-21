import sl3_F_2.triangle_free_min6_lifts18.Basis

namespace Sl3Rank.TriangleFreeLifts
open Finset Matrix LowWeightDirections TriangleFreeResidual
set_option maxHeartbeats 2400000
set_option maxRecDepth 100000

def dotForm {n : ℕ} (v : Fin n → F2) : (Fin n → F2) →ₗ[F2] F2 where
  toFun x := v ⬝ᵥ x
  map_add' x y := dotProduct_add _ _ _
  map_smul' a x := dotProduct_smul _ _ _

noncomputable def formVector {n : ℕ} (L : (Fin n → F2) →ₗ[F2] F2) : Fin n → F2 :=
  fun j => L (Pi.basisFun F2 (Fin n) j)

theorem dotForm_formVector {n : ℕ} (L : (Fin n → F2) →ₗ[F2] F2) : dotForm (formVector L)=L := by
  apply (Pi.basisFun F2 (Fin n)).ext
  intro j
  change formVector L ⬝ᵥ (Pi.basisFun F2 (Fin n) j)=L (Pi.basisFun F2 (Fin n) j)
  rw [Pi.basisFun_apply,dotProduct_single,mul_one]
  simp only [formVector,Pi.basisFun_apply]

theorem support_index_exists (f : Fin 18 → Fin 8 → F2) (c : Fin 8 → F2) (hc : weight f c=6) :
    Nonempty (Fin 6 ≃ {t : Fin 18 // f t ⬝ᵥ c=1}) := by
  classical
  apply Fintype.card_eq.mp
  rw [Fintype.card_fin,Fintype.card_subtype]
  exact hc.symm

def inr7 : (Fin 7 → F2) →ₗ[F2] (F2 × (Fin 7 → F2)) := LinearMap.inr F2 F2 (Fin 7 → F2)

noncomputable def selectedForm (f : Fin 18 → Fin 8 → F2)
    (E : (F2 × (Fin 7 → F2)) ≃ₗ[F2] (Fin 8 → F2)) (t : Fin 18) : Fin 7 → F2 :=
  formVector ((dotForm (f t)).comp (E.toLinearMap.comp inr7))

theorem selectedForm_eval (f : Fin 18 → Fin 8 → F2)
    (E : (F2 × (Fin 7 → F2)) ≃ₗ[F2] (Fin 8 → F2)) (t : Fin 18) (u : Fin 7 → F2) :
    selectedForm f E t ⬝ᵥ u=f t ⬝ᵥ E (0,u) :=
  congrArg (fun L : (Fin 7 → F2) →ₗ[F2] F2 => L u)
    (dotForm_formVector ((dotForm (f t)).comp (E.toLinearMap.comp inr7)))

theorem support_eval (f : Fin 18 → Fin 8 → F2) (c : Fin 8 → F2)
    (E : (F2 × (Fin 7 → F2)) ≃ₗ[F2] (Fin 8 → F2)) (hc : E (1,0)=c)
    (t : Fin 18) (ht : f t ⬝ᵥ c=1) (s : F2) (u : Fin 7 → F2) :
    f t ⬝ᵥ E (s,u)=s+selectedForm f E t ⬝ᵥ u := by
  have hp : (s,u)=s•(1,0)+((0,u) : F2 × (Fin 7 → F2)) := by ext <;> simp
  rw [hp,E.map_add,E.map_smul,hc,dotProduct_add,dotProduct_smul,ht,smul_eq_mul,mul_one,selectedForm_eval]

end Sl3Rank.TriangleFreeLifts
#print axioms Sl3Rank.TriangleFreeLifts.support_eval
