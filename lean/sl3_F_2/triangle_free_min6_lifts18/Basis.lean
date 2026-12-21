import sl3_F_2.triangle_free_min6_lifts18.Section

namespace Sl3Rank.TriangleFreeLifts
open Finset Matrix
set_option maxHeartbeats 2400000
set_option maxRecDepth 100000

def joinLift (c : Fin 8 → F2) (L : (Fin 7 → F2) →ₗ[F2] (Fin 8 → F2)) :
    (F2 × (Fin 7 → F2)) →ₗ[F2] (Fin 8 → F2) :=
  (LinearMap.fst F2 F2 (Fin 7 → F2)).smulRight c+
    L.comp (LinearMap.snd F2 F2 (Fin 7 → F2))

theorem joinLift_apply (c : Fin 8 → F2) (L : (Fin 7 → F2) →ₗ[F2] (Fin 8 → F2))
    (p : F2 × (Fin 7 → F2)) : joinLift c L p=p.1•c+L p.2 := rfl

theorem joinLift_R
    (R : (Fin 8 → F2) →ₗ[F2] (Fin 12 → F2))
    (G : (Fin 7 → F2) →ₗ[F2] (Fin 12 → F2))
    (c : Fin 8 → F2) (L : (Fin 7 → F2) →ₗ[F2] (Fin 8 → F2))
    (hc : R c=0) (hL : R.comp L=G) (p : F2 × (Fin 7 → F2)) :
    R (joinLift c L p)=G p.2 := by
  rw [joinLift_apply,R.map_add,R.map_smul,hc,smul_zero,zero_add]
  exact congrArg (fun F : (Fin 7 → F2) →ₗ[F2] (Fin 12 → F2) => F p.2) hL

theorem joinLift_phi (phi : (Fin 8 → F2) →ₗ[F2] F2)
    (c : Fin 8 → F2) (L : (Fin 7 → F2) →ₗ[F2] (Fin 8 → F2))
    (hc : phi c=1) (hL : phi.comp L=0) (p : F2 × (Fin 7 → F2)) :
    phi (joinLift c L p)=p.1 := by
  rw [joinLift_apply,phi.map_add,phi.map_smul,hc,smul_eq_mul,mul_one]
  have hh := congrArg (fun F : (Fin 7 → F2) →ₗ[F2] F2 => F p.2) hL
  change phi (L p.2)=0 at hh
  rw [hh,add_zero]

theorem joinLift_injective
    (R : (Fin 8 → F2) →ₗ[F2] (Fin 12 → F2))
    (G : (Fin 7 → F2) →ₗ[F2] (Fin 12 → F2)) (hG : Function.Injective G)
    (phi : (Fin 8 → F2) →ₗ[F2] F2) (c : Fin 8 → F2)
    (L : (Fin 7 → F2) →ₗ[F2] (Fin 8 → F2))
    (hc : R c=0) (hphi : phi c=1) (hR : R.comp L=G) (hPhi : phi.comp L=0) :
    Function.Injective (joinLift c L) := by
  intro x y he
  apply Prod.ext
  · have hh := congrArg phi he
    simpa only [joinLift_phi phi c L hphi hPhi] using hh
  · apply hG
    have hh := congrArg R he
    simpa only [joinLift_R R G c L hc hR] using hh

/-- The eight chosen lift directions form a full input basis. -/
theorem normalized_basis_exists
    (R : (Fin 8 → F2) →ₗ[F2] (Fin 12 → F2))
    (G : (Fin 7 → F2) →ₗ[F2] (Fin 12 → F2)) (hG : Function.Injective G)
    (phi : (Fin 8 → F2) →ₗ[F2] F2) (c : Fin 8 → F2)
    (hrange : LinearMap.range G≤LinearMap.range R) (hc : R c=0) (hphi : phi c=1) :
    ∃ E : (F2 × (Fin 7 → F2)) ≃ₗ[F2] (Fin 8 → F2),
      (∀ p,R (E p)=G p.2) ∧ (∀ p,phi (E p)=p.1) ∧ E (1,0)=c := by
  obtain ⟨L,hR,hPhi⟩ := normalized_section_exists R G phi c hrange hc hphi
  have hbij : Function.Bijective (joinLift c L) :=
    (Fintype.bijective_iff_injective_and_card (joinLift c L)).2
      ⟨joinLift_injective R G hG phi c L hc hphi hR hPhi,by simp [Fintype.card_fun,ZMod.card]⟩
  let E := LinearEquiv.ofBijective (joinLift c L) hbij
  refine ⟨E,joinLift_R R G c L hc hR,joinLift_phi phi c L hphi hPhi,?_⟩
  change joinLift c L (1,0)=c
  rw [joinLift_apply,one_smul,map_zero,add_zero]

end Sl3Rank.TriangleFreeLifts
#print axioms Sl3Rank.TriangleFreeLifts.normalized_basis_exists
