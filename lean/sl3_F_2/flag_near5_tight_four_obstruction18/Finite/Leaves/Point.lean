import sl3_F_2.flag_near5_tight_four_obstruction18.Finite.Leaves.Basic

namespace Sl3Rank.Sl3.FlagFour.Finite.Leaves
open Matrix Finset Bits Sl3Rank.AltThree
set_option maxHeartbeats 2000000

/-- A checked paired-floor hint contradicts the full pair floor, for every
possible common restriction on the five-slot frame. -/
theorem point_impossible (p : PointCertificate) (ms : List ℕ) (hp : p.good ms)
    (ha : PairedFloors (left ms)) (hc : PairedFloors (right ms)) : False := by
  have hf : PairedFloors (if p.first then left ms else right ms) := by
    cases h : p.first
    · simpa only [h,Bool.false_eq_true,if_false] using hc
    · simpa only [h,if_true] using ha
  obtain ⟨l,hl⟩ := hf
  have hh := hp.2 l
  have hf := hl _ hh.1 hh.2.1 (p.hints.getD l.val ⟨0,false⟩).bit
  omega

end Sl3Rank.Sl3.FlagFour.Finite.Leaves
#print axioms Sl3Rank.Sl3.FlagFour.Finite.Leaves.point_impossible
