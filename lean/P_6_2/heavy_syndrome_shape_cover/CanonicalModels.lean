import P_6_2.heavy_syndrome_shape_cover.ActualShapes
import P_6_2.thirteen_syndrome_normalization.SingletonFibers

namespace TanukiP62.HeavyShapeCover
open BooleanField ThirteenSyndrome
noncomputable section
set_option maxHeartbeats 0
set_option linter.constructorNameAsVariable false

structure CanonicalModel (f : Nat) (m : Model) : Prop where
  heavy_exact : heavy m=syndromeSet (familyHeavy f)
  noTriple : familyMarked f=false → ∀ p,(positions m p).card≠3
  markedTriple : familyMarked f=true → (positions m (decodeNat 1)).card=3
  complement : ∀ j : Fin 5,familyRank f≤j.val → (positions m (coordinateUnit j)).card=1

theorem no_triple_rebase (m : Model) (T : Syndrome ≃ₗ[F2] Syndrome)
    (h : ∀ p,(positions m p).card≠3) : ∀ p,(positions (rebase m T) p).card≠3 := by
  intro p
  have he : p=T (T.symm p) := (T.apply_symm_apply p).symm
  rw [he,positions_rebase]
  exact h _

theorem heavy_fixed_image (m : Model) (T : Syndrome ≃ₗ[F2] Syndrome)
    (h : ∀ p ∈ heavy m,T p=p) : (heavy m).image T=heavy m := by
  classical
  ext p
  constructor
  · intro hp
    obtain ⟨q,hq,he⟩ := Finset.mem_image.mp hp
    rw [← he,h q hq]
    exact hq
  · intro hp
    exact Finset.mem_image.mpr ⟨p,hp,h p hp⟩

/-- Actual shape transport followed by a basis extension yields a canonical
family on the same thirteen positions and the same labelled code. -/
theorem canonical_model_exists (a : AcceptedShapes) (m : Model) :
    ∃ f : Nat,f<14 ∧ ∃ n : Model,
      CanonicalModel f n ∧ n.phi=m.phi ∧ n.syndrome.ker=m.syndrome.ker := by
  classical
  obtain ⟨f,hf,T,hs,hn,ht⟩ := actual_shape_cover a m
  let m1 := rebase m T
  have hh : heavy m1=syndromeSet (familyHeavy f) := (heavy_rebase m T).trans hs
  have hn1 : familyMarked f=false → ∀ p,(positions m1 p).card≠3 := by
    intro hfalse
    exact no_triple_rebase m T (hn hfalse)
  have ht1 : familyMarked f=true → (positions m1 (decodeNat 1)).card=3 := by
    intro htrue
    obtain ⟨p,hp,he⟩ := ht htrue
    rw [← he,positions_rebase]
    exact hp
  obtain ⟨V,hfix,hunits⟩ := actual_complement_units m1 f hf hh
  let n := rebase m1 V
  refine ⟨f,hf,n,⟨?_,?_,?_,hunits⟩,rfl,?_⟩
  · exact (heavy_rebase m1 V).trans ((heavy_fixed_image m1 V hfix).trans hh)
  · intro hfalse
    exact no_triple_rebase m1 V (hn1 hfalse)
  · intro htrue
    have hc := ht1 htrue
    have hp : decodeNat 1 ∈ heavy m1 := triple_point_heavy m1 _ hc
    have he := hfix _ hp
    change (positions (rebase m1 V) (decodeNat 1)).card=3
    rw [← he,positions_rebase]
    exact hc
  · exact (rebase_kernel m1 V).trans (rebase_kernel m T)

#print axioms canonical_model_exists
end
end TanukiP62.HeavyShapeCover
