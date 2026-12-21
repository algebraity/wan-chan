import sl3_F_2.semisimple_minimal12_point6_count_cover18.CanonicalPoints
import sl3_F_2.semisimple_minimal12_point6_count_cover18.Main
import sl3_F_2.flag_near5_exclusion18.Main

namespace Sl3Rank.Sl3.Sem12ProfileCounts
open Matrix Finset Bits
open Sl3Rank.Sem12CountCover
set_option maxHeartbeats 10000000

theorem original_canonical_noFlag_counts {r : ℕ} (hr : r≤18)
    (D : Decomp (Fin 8) (Fin 8) (Fin 8) r) (hD : D.eval=tau)
    (e : Fin 12 ↪ Fin r) (q : Fin 12 → Fin 15)
    (hq : ∀ t h,D.b (e t) ⬝ᵥ Sem12SlotMinors.canonicalW h=bitF ((q t).val+1) h.val)
    (hout : ∀ j,j∉Set.range e → ∀ h,D.b j ⬝ᵥ Sem12SlotMinors.canonicalW h=0) :
    NoFlagFiveCounts (multiplicity q) := by
  have h0 := (FlagNoFive.all_weights_ne_five hr D hD 1 (by decide +kernel)).2.1
  have h1 := (FlagNoFive.all_weights_ne_five hr D hD 4 (by decide +kernel)).2.1
  have h2 := (FlagNoFive.all_weights_ne_five hr D hD 69 (by decide +kernel)).2.1
  have he0 : canonicalPoint 1=vec 8 1 := canonical_point_eq ⟨1,by decide⟩
  have he1 : canonicalPoint 2=vec 8 4 := canonical_point_eq ⟨2,by decide⟩
  have he2 : canonicalPoint 7=vec 8 69 := canonical_point_eq ⟨7,by decide⟩
  rw [← he0,original_point_weight_eq_histogram D e Sem12SlotMinors.canonicalW q hq hout
    1 (canonicalPoint 1) rfl,canonical_weight_00] at h0
  rw [← he1,original_point_weight_eq_histogram D e Sem12SlotMinors.canonicalW q hq hout
    2 (canonicalPoint 2) rfl,canonical_weight_01] at h1
  rw [← he2,original_point_weight_eq_histogram D e Sem12SlotMinors.canonicalW q hq hout
    7 (canonicalPoint 7) rfl,canonical_weight_06] at h2
  exact ⟨h0,h1,h2⟩

/-- The same original selected profile histogram of an actual completion
belongs to the literal268-row cover, with no externally supplied count premise. -/
theorem original_canonical_count_cover268 {r : ℕ} (hr : r≤18)
    (D : Decomp (Fin 8) (Fin 8) (Fin 8) r) (hD : D.eval=tau)
    (e : Fin 12 ↪ Fin r) (q : Fin 12 → Fin 15)
    (hq : ∀ t h,D.b (e t) ⬝ᵥ Sem12SlotMinors.canonicalW h=bitF ((q t).val+1) h.val)
    (hout : ∀ j,j∉Set.range e → ∀ h,D.b j ⬝ᵥ Sem12SlotMinors.canonicalW h=0)
    (hown : D.wt2 (canonicalPoint 4)=6) :
    List.ofFn (multiplicity q)∈literalCountRows268 :=
  necessary_noFlag_counts_cover268 (multiplicity q)
    (original_canonical_necessary_counts D hD e q hq hout hown)
    (original_canonical_noFlag_counts hr D hD e q hq hout)

/-- The profiles are extracted from the original factors themselves, including
all their repetitions and full lifts. The original outside factors remain. -/
theorem exists_original_canonical_count_cover268 {r : ℕ} (hr : r≤18)
    (D : Decomp (Fin 8) (Fin 8) (Fin 8) r) (hD : D.eval=tau)
    (e : Fin 12 ↪ Fin r)
    (hlive : ∀ t,(fun h => D.b (e t) ⬝ᵥ Sem12SlotMinors.canonicalW h)≠0)
    (hout : ∀ j,j∉Set.range e → ∀ h,D.b j ⬝ᵥ Sem12SlotMinors.canonicalW h=0)
    (hown : D.wt2 (canonicalPoint 4)=6) :
    ∃ q : Fin 12 → Fin 15,
      (∀ t h,D.b (e t) ⬝ᵥ Sem12SlotMinors.canonicalW h=bitF ((q t).val+1) h.val) ∧
      List.ofFn (multiplicity q)∈literalCountRows268 := by
  obtain ⟨q,hq⟩ := exists_original_profiles D e Sem12SlotMinors.canonicalW hlive
  exact ⟨q,hq,original_canonical_count_cover268 hr D hD e q hq hout hown⟩

end Sl3Rank.Sl3.Sem12ProfileCounts
#print axioms Sl3Rank.Sl3.Sem12ProfileCounts.original_canonical_noFlag_counts
#print axioms Sl3Rank.Sl3.Sem12ProfileCounts.original_canonical_count_cover268
#print axioms Sl3Rank.Sl3.Sem12ProfileCounts.exists_original_canonical_count_cover268
