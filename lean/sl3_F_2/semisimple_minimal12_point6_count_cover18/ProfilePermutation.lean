import sl3_F_2.semisimple_minimal12_point6_count_cover18.ProfileHistogram
import Mathlib.Logic.Equiv.Fintype

namespace Sl3Rank.Sl3.Sem12ProfileCounts
open Matrix Finset Bits
set_option maxHeartbeats 4000000

/-- Equality of all fifteen multiplicities identifies the actual ordered
twelve-profile families up to one permutation of their original slots. -/
theorem exists_profile_permutation (q p : Fin 12 → Fin 15)
    (h : ∀ j,multiplicity q j=multiplicity p j) :
    ∃ σ : Equiv.Perm (Fin 12),∀ t,q (σ t)=p t := by
  classical
  have hc (j : Fin 15) : Fintype.card {t : Fin 12 // p t=j}=
      Fintype.card {t : Fin 12 // q t=j} := by
    simpa only [Fintype.card_subtype,multiplicity] using (h j).symm
  let E : ∀ j : Fin 15,{t : Fin 12 // p t=j}≃{t : Fin 12 // q t=j} :=
    fun j => Fintype.equivOfCardEq (hc j)
  exact ⟨Equiv.ofFiberEquiv E,Equiv.ofFiberEquiv_map E⟩

/-- Extend the selected permutation to the entire original family, fixing
every outside original slot and preserving all three full factor columns. -/
theorem exists_original_profile_reindex {r : ℕ}
    (D : Decomp (Fin 8) (Fin 8) (Fin 8) r) (e : Fin 12 ↪ Fin r)
    (W : Fin 4 → Fin 8 → F2) (q p : Fin 12 → Fin 15)
    (hq : ∀ t h,D.b (e t) ⬝ᵥ W h=bitF ((q t).val+1) h.val)
    (hm : ∀ j,multiplicity q j=multiplicity p j) :
    ∃ ρ : Equiv.Perm (Fin r),
      (D.reindex ρ).eval=D.eval ∧
      (∀ j,j∉Set.range e → ρ j=j) ∧
      (∀ j,j∉Set.range e → (D.reindex ρ).a j=D.a j ∧
        (D.reindex ρ).b j=D.b j ∧ (D.reindex ρ).c j=D.c j) ∧
      ∀ t h,(D.reindex ρ).b (e t) ⬝ᵥ W h=bitF ((p t).val+1) h.val := by
  classical
  obtain ⟨σ,hσ⟩ := exists_profile_permutation q p hm
  let ρ := σ.viaFintypeEmbedding e
  have he (t : Fin 12) : ρ (e t)=e (σ t) :=
    Equiv.Perm.viaFintypeEmbedding_apply_image σ e t
  have ho (j : Fin r) (hj : j∉Set.range e) : ρ j=j :=
    Equiv.Perm.viaFintypeEmbedding_apply_notMem_range σ e hj
  refine ⟨ρ,D.eval_reindex ρ,ho,?_,?_⟩
  · intro j hj
    simp [Decomp.reindex,ho j hj]
  · intro t h
    change D.b (ρ (e t)) ⬝ᵥ W h=_
    rw [he,hq,hσ]

end Sl3Rank.Sl3.Sem12ProfileCounts
#print axioms Sl3Rank.Sl3.Sem12ProfileCounts.exists_profile_permutation
#print axioms Sl3Rank.Sl3.Sem12ProfileCounts.exists_original_profile_reindex
