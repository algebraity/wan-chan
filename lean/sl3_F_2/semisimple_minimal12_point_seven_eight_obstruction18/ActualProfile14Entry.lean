import sl3_F_2.semisimple_minimal12_point_seven_eight_obstruction18.ActualCounts
import sl3_F_2.semisimple_minimal12_point_seven_eight_obstruction18.CountCoverMain
import sl3_F_2.semisimple_minimal12_point_seven_eight_obstruction18.Physical14Normalization
import sl3_F_2.semisimple_minimal12_point6_count_cover18.SemFrameNormalization

namespace Sl3Rank.Sl3.Sem12SevenEightProfiles
open Matrix Finset Bits PC Sem12ProfileCounts Sem12SevenEightActualCounts
open Sl3Rank.Sem12SevenEightArithmetic
set_option maxHeartbeats 16000000
set_option maxRecDepth 200000

/-- The candidate histogram is derived from the same original selected factors. -/
theorem original_canonical_seven_eight_profile14_normalization {r : ℕ} (hr : r≤18)
    (D : Decomp (Fin 8) (Fin 8) (Fin 8) r) (hD : D.eval=tau)
    (e : Fin 12 ↪ Fin r)
    (hlive : ∀ t,(fun h=>D.b (e t) ⬝ᵥSem12SlotMinors.canonicalW h)≠0)
    (hout : ∀ j,j∉Set.range e → ∀ h,D.b j ⬝ᵥSem12SlotMinors.canonicalW h=0)
    (hown : 7≤D.wt2 (canonicalPoint 4) ∧ D.wt2 (canonicalPoint 4)≤8) :
    ∃ (a : Fin 12) (i : Fin 14) (ρ : Equiv.Perm (Fin r)),
      ((stabilizerMap D a).reindex ρ).eval=tau ∧
      (∀ j,j∉Set.range e → ρ j=j) ∧
      (∀ j,j∉Set.range e → ∀ h,
        ((stabilizerMap D a).reindex ρ).b j ⬝ᵥSem12SlotMinors.canonicalW h=0) ∧
      ∀ t h,((stabilizerMap D a).reindex ρ).b (e t) ⬝ᵥSem12SlotMinors.canonicalW h=
        bitF ((representativeProfiles14 i t).val+1) h.val := by
  obtain ⟨q,hq⟩:=exists_original_profiles D e Sem12SlotMinors.canonicalW hlive
  have hcounts:=original_canonical_seven_eight_counts hr D hD e q hq hout hown
  exact original_candidate_profile14_normalization D hD e q hq hout
    (every_natural_seven_eight_count_is_candidate _ hcounts)

/-- All actual SEM centers enter the fourteen-profile family through one full
tensor frame and one stabilizer, with one permutation of whole original slots. -/
theorem original_any_SEM_point7_8_profile14_normalization {r : ℕ} (hr : r≤18)
    (D : Decomp (Fin 8) (Fin 8) (Fin 8) r) (hD : D.eval=tau)
    (x : ℕ) (hx : x∈rank4) (hs : x∉flagsL)
    (hl : subspaceLive D.b (radical tau (vec 8 x))=12)
    (hk : 7≤D.wt2 (vec 8 x) ∧ D.wt2 (vec 8 x)≤8) :
    ∃ (f : Fin 28) (a : Fin 12) (i : Fin 14) (e : Fin 12 ↪ Fin r)
      (ρ : Equiv.Perm (Fin r)),
      semFramePoint f=x ∧
      ((stabilizerMap (semFrameMap D f) a).reindex ρ).eval=tau ∧
      (∀ j,j∉Set.range e → ρ j=j) ∧
      (∀ j,j∉Set.range e → ∀ h,
        ((stabilizerMap (semFrameMap D f) a).reindex ρ).b j ⬝ᵥSem12SlotMinors.canonicalW h=0) ∧
      ∀ t h,((stabilizerMap (semFrameMap D f) a).reindex ρ).b (e t) ⬝ᵥSem12SlotMinors.canonicalW h=
        bitF ((representativeProfiles14 i t).val+1) h.val := by
  have hb : ∀ y∈rank4,y<256 := by
    intro y hy
    exact of_decide_eq_true (List.all_eq_true.1
      (show rank4.all (fun y=>decide (y<256))=true by decide +kernel) y hy)
  obtain ⟨f,hf⟩:=sem_frame_cover ⟨x,hb x hx⟩ hx hs
  let E:=semFrameMap D f
  have hE : E.eval=tau:=semFrameMap_actual D hD f
  have hEl : subspaceLive E.b (radical tau (vec 8 64))=12 := by
    rw [semFrameMap_live,hf]
    exact hl
  have hEk : 7≤E.wt2 (canonicalPoint 4) ∧ E.wt2 (canonicalPoint 4)≤8 := by
    have he : canonicalPoint 4=vec 8 64:=canonical_point_eq ⟨4,by decide⟩
    rw [he,semFrameMap_own_weight,hf]
    exact hk
  obtain ⟨e,helive,heout⟩:=canonical_live12_selected_embedding E hEl
  obtain ⟨a,i,ρ,hF,hρ,hout,hprof⟩:=
    original_canonical_seven_eight_profile14_normalization hr E hE e helive heout hEk
  exact ⟨f,a,i,e,ρ,hf,hF,hρ,hout,hprof⟩

end Sl3Rank.Sl3.Sem12SevenEightProfiles
#print axioms Sl3Rank.Sl3.Sem12SevenEightProfiles.original_canonical_seven_eight_profile14_normalization
#print axioms Sl3Rank.Sl3.Sem12SevenEightProfiles.original_any_SEM_point7_8_profile14_normalization
