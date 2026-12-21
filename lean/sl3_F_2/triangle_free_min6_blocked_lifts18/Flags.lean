import sl3_F_2.triangle_free_min6_blocked_lifts18.Values

namespace Sl3Rank.Sat.TriangleFreeLifts
open Sl3Rank.TriangleFreeLifts Bits Matrix Finset
set_option maxHeartbeats 16000000
set_option maxRecDepth 100000

noncomputable def flagValue (k : Fin 2) (q : Fin 5 → Fin 7 → F2) (z : ℕ) : Bool :=
  if z=1 then true
  else if residualCount k (vec 7 (z/2))=4 then decide (countForms q (vec 7 (z/2))=if z%2=0 then 2 else 4)
  else if residualCount k (vec 7 (z/2))=6 ∧ z%2=0 then decide (countForms q (vec 7 (z/2))=0)
  else false

theorem input8_halves : ∀ z : Fin 256,input8 z.val=(if z.val%2=0 then 0 else 1,vec 7 (z.val/2)) := by decide +kernel

theorem residual_zero_iff : ∀ (k : Fin 2) (x : Fin 128),residualCount k (vec 7 x.val)=0 ↔ x.val=0 := by decide +kernel

theorem countForms_le (q : Fin 5 → Fin 7 → F2) (u : Fin 7 → F2) : countForms q u≤5 :=
  (card_le_card (filter_subset _ _)).trans (by simp)

theorem countForms_zero (q : Fin 5 → Fin 7 → F2) : countForms q 0=0 := by simp [countForms]

theorem flag_arithmetic : ∀ (r : Fin 13) (j : Fin 6) (s : Fin 2),r.val∈[4,6,8,10,12] →
    (if r.val=4 then decide (j.val=if s.val=0 then 2 else 4)
      else if r.val=6 ∧ s.val=0 then decide (j.val=0) else false)=
    decide ((if s.val=0 then r.val+j.val else r.val+6-j.val)=6) := by decide +kernel

theorem flagValue_weight (k : Fin 2) (q : Fin 5 → Fin 7 → F2) (z : ℕ) (hz : z<256) :
    flagValue k q z=decide (liftWeight k q z=6) := by
  have hi := input8_halves ⟨z,hz⟩
  have hc := countForms_le q (vec 7 (z/2))
  have hw := residual_weight_cases k (vec 7 (z/2))
  have hzero := residual_zero_iff k ⟨z/2,by omega⟩
  by_cases hz1 : z=1
  · subst z
    simp [flagValue,liftWeight,hi,vec_zero,residual_zero,countForms_zero,
      show (1 : F2)≠0 from by decide +kernel]
  by_cases hz0 : z=0
  · subst z
    simp [flagValue,liftWeight,hi,vec_zero,residual_zero,countForms_zero]
  have hr : residualCount k (vec 7 (z/2))∈[4,6,8,10,12] := by
    rcases hw with h0 | h4 | h6 | h8 | h10 | h12
    · have hx0 : z/2=0 := hzero.1 h0
      omega
    all_goals simp [*]
  have hrlt : residualCount k (vec 7 (z/2))<13 := by simp only [List.mem_cons,List.mem_singleton] at hr;omega
  have ht := flag_arithmetic ⟨residualCount k (vec 7 (z/2)),hrlt⟩
    ⟨countForms q (vec 7 (z/2)),by omega⟩ ⟨z%2,by omega⟩ hr
  by_cases hm : z%2=0
  · simpa [flagValue,liftWeight,hi,hz1,hm] using ht
  · simpa [flagValue,liftWeight,hi,hz1,hm,show (1 : F2)≠0 from by decide +kernel] using ht

end Sl3Rank.Sat.TriangleFreeLifts
#print axioms Sl3Rank.Sat.TriangleFreeLifts.flagValue_weight
