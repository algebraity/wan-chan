import sl3_F_2.semisimple_minimal12_point_seven_eight_obstruction18.FirstLinear

namespace Sl3Rank.Sl3.Sem12SevenEightSlots.LiteralFamily
open Matrix Finset Bits
set_option maxHeartbeats 4000000
set_option maxRecDepth 100000

structure CaseKey where
  linear : Bool
  profile : ℕ
  orientation : ℕ
  leaf : Option ℕ
  deriving DecidableEq

structure FullDomainMetadata where
  key : CaseKey
  profiles : Fin 12 → ℕ
  left : Fin 12 → Fin 7 → ℕ
  right : Fin 12 → Fin 7 → ℕ

def OrdinaryImpossible (m : FullDomainMetadata) : Prop :=
  ∀ af cf : Fin 12 → Fin 8 → F2,
    (∀ h i k,∑ t,vec 4 (m.profiles t) h*(af t i*cf t k)=
      restrictionTarget FirstLinear.canonicalW h i k) →
    (∀ t,af t∈Submodule.span F2 (Set.range fun j : Fin 7=>vec 8 (m.left t j))) →
    (∀ t,cf t∈Submodule.span F2 (Set.range fun j : Fin 7=>vec 8 (m.right t j))) → False

structure Certificate where
  metadata : FullDomainMetadata
  impossible : OrdinaryImpossible metadata

/-- A compiled ordinary full-domain certificate applies to exactly the
same full original selected factors. No extra actual coefficient premise. -/
theorem actual_original_impossible (m : FullDomainMetadata) (hm : OrdinaryImpossible m)
    {r : ℕ} (D : Decomp (Fin 8) (Fin 8) (Fin 8) r) (hD : D.eval=tau)
    (J : Finset (Fin r)) (e : Fin 12 ≃ J)
    (hout : ∀ t,t∉J → ∀ h : Fin 4,D.b t ⬝ᵥ FirstLinear.canonicalW h=0)
    (hq : ∀ t h,vec 4 (m.profiles t) h=D.b (e t) ⬝ᵥ FirstLinear.canonicalW h)
    (hA : ∀ t,D.a (e t)∈Submodule.span F2 (Set.range fun j : Fin 7=>vec 8 (m.left t j)))
    (hC : ∀ t,D.c (e t)∈Submodule.span F2 (Set.range fun j : Fin 7=>vec 8 (m.right t j))) : False := by
  apply hm (fun t=>D.a (e t)) (fun t=>D.c (e t)) ?_ hA hC
  intro h i k
  simp_rw [hq]
  exact original_selected_full_restriction_equations D hD FirstLinear.canonicalW J e hout h i k

theorem certificate_actual_original_impossible (c : Certificate)
    {r : ℕ} (D : Decomp (Fin 8) (Fin 8) (Fin 8) r) (hD : D.eval=tau)
    (J : Finset (Fin r)) (e : Fin 12 ≃ J)
    (hout : ∀ t,t∉J → ∀ h : Fin 4,D.b t ⬝ᵥ FirstLinear.canonicalW h=0)
    (hq : ∀ t h,vec 4 (c.metadata.profiles t) h=D.b (e t) ⬝ᵥ FirstLinear.canonicalW h)
    (hA : ∀ t,D.a (e t)∈Submodule.span F2 (Set.range fun j : Fin 7=>vec 8 (c.metadata.left t j)))
    (hC : ∀ t,D.c (e t)∈Submodule.span F2 (Set.range fun j : Fin 7=>vec 8 (c.metadata.right t j))) : False :=
  actual_original_impossible c.metadata c.impossible D hD J e hout hq hA hC

end Sl3Rank.Sl3.Sem12SevenEightSlots.LiteralFamily
#print axioms Sl3Rank.Sl3.Sem12SevenEightSlots.LiteralFamily.actual_original_impossible
#print axioms Sl3Rank.Sl3.Sem12SevenEightSlots.LiteralFamily.certificate_actual_original_impossible
