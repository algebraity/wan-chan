import sl3_F_2.triangle_free_min6_residual18.ResidualNormalization

namespace Sl3Rank.TriangleFreeResidual
open Finset Matrix LowWeightDirections MissingTransport
set_option maxHeartbeats 3000000
set_option maxRecDepth 100000

theorem normalized_kernel (C : Submodule F2 (Fin 12 → F2))
    (H : (Fin 12 → F2) →ₗ[F2] (Fin 5 → F2)) (hker : LinearMap.ker H=C)
    (E : (Fin 5 → F2) ≃ₗ[F2] (Fin 5 → F2)) (p : Equiv.Perm (Fin 12)) (k : Fin 2)
    (hmap : E.symm.toLinearMap.comp (H.comp (coordinateEquiv p).symm.toLinearMap)=Canonical.parityMap k) :
    C.map (coordinateEquiv p).toLinearMap=LinearMap.range (Canonical.generatorMap k) := by
  calc
    _ = C.comap (coordinateEquiv p).symm.toLinearMap :=
      Submodule.map_equiv_eq_comap_symm (coordinateEquiv p) C
    _ = (LinearMap.ker H).comap (coordinateEquiv p).symm.toLinearMap := by rw [hker]
    _ = LinearMap.ker (H.comp (coordinateEquiv p).symm.toLinearMap) := (LinearMap.ker_comp _ _).symm
    _ = LinearMap.ker (E.symm.toLinearMap.comp (H.comp (coordinateEquiv p).symm.toLinearMap)) := by
      symm
      rw [LinearMap.ker_comp,E.symm.ker,Submodule.comap_bot]
    _ = LinearMap.ker (Canonical.parityMap k) := congrArg LinearMap.ker hmap
    _ = _ := (Canonical.canonical_kernel k).symm

/-- Complete generic normalization of the triangle-free minimum-six residual
onto one of the two canonical seven-row generators. The only finite premise
is the exact affine-cap CNF refutation, separately retained and replayed. -/
theorem residual_two_types_of_cap_unsat (hu : (Sat.toCNF Sat.AffineCap12.encode).Unsat)
    (f : Fin 18 → Fin 8 → F2) (hnz : ∀ t,f t≠0)
    (hmin : ∀ x : Fin 8 → F2,x≠0 → 6≤weight f x) (hno : NoSixTriple f) :
    ∃ (c : Fin 8 → F2) (e : Fin 12 ≃ {t : Fin 18 // f t ⬝ᵥ c=0})
      (k : Fin 2) (p : Equiv.Perm (Fin 12)),weight f c=6 ∧
      LinearMap.range ((coordinateEquiv p).toLinearMap.comp (canonicalResidual f c e))=
        LinearMap.range (Canonical.generatorMap k) := by
  classical
  obtain ⟨c,e,H,hc,hker,hsurj,hcard,hzero,hfree⟩ := canonical_residual_cap f hnz hmin hno
  let C := LinearMap.range (canonicalResidual f c e)
  have hdist := canonicalResidual_minimum f hmin hno c hc e
  have hAffine := Sat.AffineCap12.affine_of_unsat hu (parityPoints H) hzero (by omega) hfree
  obtain ⟨k,E,p,hmap⟩ := residual_parity_normalization C hdist H hker hAffine
  refine ⟨c,e,k,p,hc,?_⟩
  rw [LinearMap.range_comp]
  exact normalized_kernel C H hker E p k hmap

end Sl3Rank.TriangleFreeResidual
#print axioms Sl3Rank.TriangleFreeResidual.residual_two_types_of_cap_unsat
