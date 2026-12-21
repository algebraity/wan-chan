import sl3_F_2.triangle_free_min6_residual18.Length

namespace Sl3Rank.TriangleFreeResidual
open Finset Matrix LowWeightDirections
set_option maxHeartbeats 1800000

def supportWeight {n : ℕ} (x : Fin n → F2) : ℕ := (univ.filter fun j => x j=1).card

/-- Any seven-dimensional length-twelve code admits a surjective five-row
parity check whose kernel is exactly that code. -/
theorem parity_check_exists (C : Submodule F2 (Fin 12 → F2))
    (hC : Module.finrank F2 C=7) :
    ∃ H : (Fin 12 → F2) →ₗ[F2] (Fin 5 → F2),LinearMap.ker H=C ∧ Function.Surjective H := by
  have hq : Module.finrank F2 ((Fin 12 → F2) ⧸ C)=5 := by
    have hh := C.finrank_quotient_add_finrank
    rw [hC,Module.finrank_pi,Fintype.card_fin] at hh
    omega
  let e : ((Fin 12 → F2) ⧸ C) ≃ₗ[F2] (Fin 5 → F2) :=
    LinearEquiv.ofFinrankEq _ _ (by rw [hq,Module.finrank_pi,Fintype.card_fin])
  refine ⟨e.toLinearMap.comp C.mkQ,?_,e.surjective.comp C.mkQ_surjective⟩
  rw [LinearMap.ker_comp,e.ker,Submodule.comap_bot,C.ker_mkQ]

def unitWord (j : Fin 12) : Fin 12 → F2 := fun k => if k=j then 1 else 0

def checkColumn (H : (Fin 12 → F2) →ₗ[F2] (Fin 5 → F2)) (j : Fin 12) : Fin 5 → F2 :=
  H (unitWord j)

theorem check_columns_nonzero (C : Submodule F2 (Fin 12 → F2))
    (hmin : ∀ x∈C,x≠0 → 4≤supportWeight x)
    (H : (Fin 12 → F2) →ₗ[F2] (Fin 5 → F2)) (hker : LinearMap.ker H=C) :
    ∀ j,checkColumn H j≠0 := by
  intro j hz
  have hmem : unitWord j∈C := by rw [← hker];exact hz
  have hn : unitWord j≠0 := by
    intro he
    have hh := congrFun he j
    simpa [unitWord] using hh
  have hh := hmin _ hmem hn
  have hw : supportWeight (unitWord j)=1 := by
    exact (by decide +kernel : ∀ j : Fin 12,supportWeight (unitWord j)=1) j
  omega

theorem check_columns_injective (C : Submodule F2 (Fin 12 → F2))
    (hmin : ∀ x∈C,x≠0 → 4≤supportWeight x)
    (H : (Fin 12 → F2) →ₗ[F2] (Fin 5 → F2)) (hker : LinearMap.ker H=C) :
    Function.Injective (checkColumn H) := by
  intro i j he
  by_contra hn
  have hmem : unitWord i+unitWord j∈C := by
    rw [← hker,LinearMap.mem_ker,H.map_add]
    change checkColumn H i+checkColumn H j=0
    rw [he]
    funext k
    exact F2.add_self _
  have hc := (by decide +kernel : ∀ i j : Fin 12,i≠j →
    supportWeight (unitWord i+unitWord j)=2 ∧
      unitWord i+unitWord j≠0) i j hn
  have hh := hmin _ hmem hc.2
  rw [hc.1] at hh
  omega

theorem check_columns_no_triple (C : Submodule F2 (Fin 12 → F2))
    (hmin : ∀ x∈C,x≠0 → 4≤supportWeight x)
    (H : (Fin 12 → F2) →ₗ[F2] (Fin 5 → F2)) (hker : LinearMap.ker H=C) :
    ∀ i j k : Fin 12,i≠j → i≠k → j≠k → checkColumn H i+checkColumn H j+checkColumn H k≠0 := by
  intro i j k hij hik hjk hz
  have hmem : unitWord i+unitWord j+unitWord k∈C := by
    rw [← hker,LinearMap.mem_ker,H.map_add,H.map_add]
    exact hz
  have hc := (by decide +kernel : ∀ i j k : Fin 12,i≠j → i≠k → j≠k →
    supportWeight (unitWord i+unitWord j+unitWord k)=3 ∧
      unitWord i+unitWord j+unitWord k≠0) i j k hij hik hjk
  have hh := hmin _ hmem hc.2
  rw [hc.1] at hh
  omega

end Sl3Rank.TriangleFreeResidual
#print axioms Sl3Rank.TriangleFreeResidual.parity_check_exists
#print axioms Sl3Rank.TriangleFreeResidual.check_columns_injective
