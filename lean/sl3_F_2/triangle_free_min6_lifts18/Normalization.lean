import sl3_F_2.triangle_free_min6_lifts18.Forms

namespace Sl3Rank.TriangleFreeLifts
open Finset Matrix LowWeightDirections TriangleFreeResidual
set_option maxHeartbeats 3000000
set_option maxRecDepth 100000

structure Frame (f : Fin 18 → Fin 8 → F2) where
  c : Fin 8 → F2
  support : Fin 6 ≃ {t : Fin 18 // f t ⬝ᵥ c=1}
  outside : Fin 12 ≃ {t : Fin 18 // f t ⬝ᵥ c=0}
  kind : Fin 2
  permutation : Equiv.Perm (Fin 12)
  basis : (F2 × (Fin 7 → F2)) ≃ₗ[F2] (Fin 8 → F2)
  chosenWeight : weight f c=6
  chosenBasis : basis (1,0)=c
  last_zero : selectedForm f basis (support 5).val=0
  support_values : ∀ i s u,f (support i).val ⬝ᵥ basis (s,u)=
    s+selectedForm f basis (support i).val ⬝ᵥ u
  outside_values : ∀ j s u,f (outside (permutation j)).val ⬝ᵥ basis (s,u)=
    (Canonical.generatorMap kind u) j

theorem selectedForm_zero (f : Fin 18 → Fin 8 → F2)
    (E : (F2 × (Fin 7 → F2)) ≃ₗ[F2] (Fin 8 → F2)) (t : Fin 18)
    (h : ∀ u : Fin 7 → F2,f t ⬝ᵥ E (0,u)=0) : selectedForm f E t=0 := by
  funext j
  change f t ⬝ᵥ E (0,Pi.basisFun F2 (Fin 7) j)=0
  exact h _

/-- Full normalized lift frame before sorting the five nonzero support forms. -/
theorem frame_exists_of_cap_unsat (hu : (Sat.toCNF Sat.AffineCap12.encode).Unsat)
    (f : Fin 18 → Fin 8 → F2) (hnz : ∀ t,f t≠0)
    (hmin : ∀ x : Fin 8 → F2,x≠0 → 6≤weight f x) (hno : NoSixTriple f) : Nonempty (Frame f) := by
  classical
  obtain ⟨c,e,k,p,hc,hrange⟩ := residual_two_types_of_cap_unsat hu f hnz hmin hno
  obtain ⟨s⟩ := support_index_exists f c hc
  let R := (coordinateEquiv p).toLinearMap.comp (canonicalResidual f c e)
  let phi := dotForm (f (s 5).val)
  have hRc : R c=0 := by
    change coordinateEquiv p (canonicalResidual f c e c)=0
    rw [canonicalResidual_self,map_zero]
  have hPhi : phi c=1 := (s 5).property
  have hr : LinearMap.range (Canonical.generatorMap k)≤LinearMap.range R := by rw [hrange]
  obtain ⟨E,hR,hP,hE⟩ := normalized_basis_exists R (Canonical.generatorMap k)
    (Canonical.generator_injective k) phi c hr hRc hPhi
  refine ⟨⟨c,s,e,k,p,E,hc,hE,?_,?_,?_⟩⟩
  · apply selectedForm_zero
    intro u
    exact hP (0,u)
  · intro i a u
    exact support_eval f c E hE (s i).val (s i).property a u
  · intro j a u
    exact congrFun (hR (a,u)) j

end Sl3Rank.TriangleFreeLifts
#print axioms Sl3Rank.TriangleFreeLifts.frame_exists_of_cap_unsat
