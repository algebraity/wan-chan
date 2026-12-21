import sl3_F_2.flag_near5_cross_trigger18.Blocks

namespace Sl3Rank.Sl3.FlagCross
open Matrix Finset Bits PC FlagFour
set_option maxHeartbeats 2400000
set_option maxRecDepth 100000

/-- Exact switched and sum profiles for arbitrary actual r<=18.
There are no independent normalizations or full-lift restrictions. -/
theorem cross_trigger_profiles {r : ℕ} (hr : r≤18)
    (D : Decomp (Fin 8) (Fin 8) (Fin 8) r) (hD : D.eval=tau)
    (x y : ℕ) (hx : x∈flagsL) (hy : y∈flagsL) (hxy : x≠y)
    (hyW : vec 8 y∈radical tau (vec 8 x))
    (ha : D.wt1 (vec 8 x)=5) (hc : D.wt3 (vec 8 x)=5) (hay : D.wt1 (vec 8 y)=5) :
    D.wt2 (vec 8 x)=10 ∧ D.wt2 (vec 8 y)=5 ∧ D.wt3 (vec 8 y)=10 ∧
      D.wt1 (vec 8 (x ^^^ y))=10 ∧ D.wt2 (vec 8 (x ^^^ y))=5 ∧ D.wt3 (vec 8 (x ^^^ y))=5 := by
  have hl := middle_live_thirteen hr D hD x hx ha hc
  have he := length_eighteen hr D hD x hx ha hl
  subst r
  have hk := FlagHighProfile.two_fives_middle_eq_ten hr D hD x hx ha hc
  have hyprof := switched_profile D hD x y hx hy hxy hyW ha hc hay
  have hzprof := cross_sum_profile D hD x y hx hy hxy hyW ha hc hay
  rw [vec_xor]
  exact ⟨hk,hyprof.1,hyprof.2,hzprof⟩

end Sl3Rank.Sl3.FlagCross
#print axioms Sl3Rank.Sl3.FlagCross.cross_trigger_profiles
