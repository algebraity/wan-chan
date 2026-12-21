import sl3_F_2.semisimple_minimal12_point_seven_eight_obstruction18.Finite14Normalization
import sl3_F_2.semisimple_minimal12_point6_count_cover18.PhysicalProfileNormalization

namespace Sl3Rank.Sl3.Sem12SevenEightProfiles
open Matrix Finset Bits Sem12ProfileCounts
open Sl3Rank.Sem12SevenEightArithmetic
set_option maxHeartbeats 160000000
set_option maxRecDepth 200000

theorem original_candidate_profile14_normalization {r : ℕ}
    (D : Decomp (Fin 8) (Fin 8) (Fin 8) r) (hD : D.eval=tau)
    (e : Fin 12 ↪ Fin r) (q : Fin 12 → Fin 15)
    (hq : ∀ t h,D.b (e t) ⬝ᵥ Sem12SlotMinors.canonicalW h=bitF ((q t).val+1) h.val)
    (hout : ∀ j,j∉Set.range e → ∀ h,D.b j ⬝ᵥ Sem12SlotMinors.canonicalW h=0)
    (hcounts : IsCountCandidate (multiplicity q)) :
    ∃ (a : Fin 12) (i : Fin 14) (ρ : Equiv.Perm (Fin r)),
      ((stabilizerMap D a).reindex ρ).eval=tau ∧
      (∀ j,j∉Set.range e → ρ j=j) ∧
      (∀ j,j∉Set.range e → ∀ h,
        ((stabilizerMap D a).reindex ρ).b j ⬝ᵥ Sem12SlotMinors.canonicalW h=0) ∧
      ∀ t h,((stabilizerMap D a).reindex ρ).b (e t) ⬝ᵥ Sem12SlotMinors.canonicalW h=
        bitF ((representativeProfiles14 i t).val+1) h.val := by
  classical
  obtain ⟨a,i,σ,hσ⟩:=finite_profile14_normalization q hcounts
  let ρ:=σ.viaFintypeEmbedding e
  have he (t : Fin 12) : ρ (e t)=e (σ t) :=
    Equiv.Perm.viaFintypeEmbedding_apply_image σ e t
  have ho (j : Fin r) (hj : j∉Set.range e) : ρ j=j :=
    Equiv.Perm.viaFintypeEmbedding_apply_notMem_range σ e hj
  refine ⟨a,i,ρ,?_,ho,?_,?_⟩
  · rw [Decomp.eval_reindex]
    exact stabilizerMap_actual D hD a
  · intro j hj h
    change (stabilizerMap D a).b (ρ j) ⬝ᵥ Sem12SlotMinors.canonicalW h=0
    rw [ho j hj]
    exact stabilizerMap_outside D e hout a j hj h
  · intro t h
    change (stabilizerMap D a).b (ρ (e t)) ⬝ᵥ Sem12SlotMinors.canonicalW h=_
    rw [he,stabilizerMap_profiles D e q hq,hσ]

end Sl3Rank.Sl3.Sem12SevenEightProfiles
#print axioms Sl3Rank.Sl3.Sem12SevenEightProfiles.original_candidate_profile14_normalization
