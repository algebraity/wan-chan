import sl3_F_2.flag_near5_nine_obstruction18.Main
import sl3_F_2.flag_near5_six_double_quotient18.Main
import sl3_F_2.flag_near5_line_block18.Main
import sl3_F_2.flag_near5_eight_obstruction18.Main
import sl3_F_2.flag_near5_tight_four_obstruction18.Main
import sl3_F_2.flag_minimal_live13_middle_ten18.Main

namespace Sl3Rank.Sl3.FlagHighProfile
open Matrix Finset Bits PC FlagFour
set_option maxHeartbeats 3200000
set_option maxRecDepth 100000

/-- Two FLAG weights five force the remaining weight at least ten.
Every excluded value is proved from the same actual decomposition. -/
theorem two_fives_middle_ge_ten {r : ℕ} (hr : r≤18)
    (D : Decomp (Fin 8) (Fin 8) (Fin 8) r) (hD : D.eval=tau)
    (x : ℕ) (hx : x∈flagsL) (ha : D.wt1 (vec 8 x)=5) (hc : D.wt3 (vec 8 x)=5) :
    10≤D.wt2 (vec 8 x) := by
  have h12 : D.swap12.eval=tau := by rw [Decomp.eval_swap12,hD,tau_isSymm.swap12_eq]
  have hf := FlagFive.point_floor D.swap12 x h12 hx
  change 4≤D.wt2 (vec 8 x) at hf
  have hl := middle_live_thirteen hr D hD x hx ha hc
  have h5 := (FlagFive.minimal_second_profile hr D hD x hx hl).2.2.1
  have h4 : D.wt2 (vec 8 x)≠4 := fun h => FlagFour.flag_impossible hr D hD x hx ha h hc
  have h6 : D.wt2 (vec 8 x)≠6 := fun h => FlagSix.flag_impossible hr D hD x hx ha h hc
  have h7 : D.wt2 (vec 8 x)≠7 := fun h => FlagLine.flag_impossible hr D hD x hx ha h hc
  have h8 : D.wt2 (vec 8 x)≠8 := fun h => FlagEight.flag_impossible hr D hD x hx ha h hc
  have h9 : D.wt2 (vec 8 x)≠9 := fun h => FlagNine.flag_impossible hr D hD x hx ha h hc
  omega

/-- Composing the independent lower-ten and upper-ten implications gives
exact middle weight ten. No restriction-rank-fourteen claim is used. -/
theorem two_fives_middle_eq_ten {r : ℕ} (hr : r≤18)
    (D : Decomp (Fin 8) (Fin 8) (Fin 8) r) (hD : D.eval=tau)
    (x : ℕ) (hx : x∈flagsL) (ha : D.wt1 (vec 8 x)=5) (hc : D.wt3 (vec 8 x)=5) :
    D.wt2 (vec 8 x)=10 := by
  have hlo := two_fives_middle_ge_ten hr D hD x hx ha hc
  have hhi := FlagTen.two_fives_middle_upper_le18 hr D hD x hx ha hc
  omega

/-- Public three-mode lower-ten implication for the 63 positive raw guards. -/
theorem all_two_fives_lower {r : ℕ} (hr : r≤18)
    (D : Decomp (Fin 8) (Fin 8) (Fin 8) r) (hD : D.eval=tau) (x : ℕ) (hx : x∈flagsL) :
    (D.wt2 (vec 8 x)=5 → D.wt3 (vec 8 x)=5 → 10≤D.wt1 (vec 8 x)) ∧
    (D.wt1 (vec 8 x)=5 → D.wt3 (vec 8 x)=5 → 10≤D.wt2 (vec 8 x)) ∧
    (D.wt1 (vec 8 x)=5 → D.wt2 (vec 8 x)=5 → 10≤D.wt3 (vec 8 x)) := by
  have h12 : D.swap12.eval=tau := by rw [Decomp.eval_swap12,hD,tau_isSymm.swap12_eq]
  have h23 : D.swap23.eval=tau := by rw [Decomp.eval_swap23,hD,tau_isSymm.swap23_eq]
  exact ⟨fun hb hc => two_fives_middle_ge_ten hr D.swap12 h12 x hx hb hc,
    fun ha hc => two_fives_middle_ge_ten hr D hD x hx ha hc,
    fun ha hb => two_fives_middle_ge_ten hr D.swap23 h23 x hx ha hb⟩

/-- A minimum-live second family has exact point weight ten. -/
theorem minimal_second_eq_ten {r : ℕ} (hr : r≤18)
    (D : Decomp (Fin 8) (Fin 8) (Fin 8) r) (hD : D.eval=tau)
    (x : ℕ) (hx : x∈flagsL) (hl : subspaceLive D.b (radical tau (vec 8 x))=13) :
    D.wt1 (vec 8 x)=5 ∧ D.wt2 (vec 8 x)=10 ∧ D.wt3 (vec 8 x)=5 := by
  obtain ⟨ha,hc⟩ := FlagFive.minimal_second_weights D x hr hD hx hl
  exact ⟨ha,two_fives_middle_eq_ten hr D hD x hx ha hc,hc⟩

/-- Every FLAG point five belongs to a permutation of the exact profile (5,10,5). -/
theorem five_profile_exact_ten {r : ℕ} (hr : r≤18)
    (D : Decomp (Fin 8) (Fin 8) (Fin 8) r) (hD : D.eval=tau)
    (x : ℕ) (hx : x∈flagsL) (ha : D.wt1 (vec 8 x)=5) :
    (D.wt2 (vec 8 x)=5 ∧ D.wt3 (vec 8 x)=10) ∨
    (D.wt2 (vec 8 x)=10 ∧ D.wt3 (vec 8 x)=5) := by
  rcases FlagFive.five_profile hr D hD x hx ha with ⟨hb,_,_⟩ | ⟨hc,_,_⟩
  · have h23 : D.swap23.eval=tau := by rw [Decomp.eval_swap23,hD,tau_isSymm.swap23_eq]
    exact Or.inl ⟨hb,two_fives_middle_eq_ten hr D.swap23 h23 x hx ha hb⟩
  · exact Or.inr ⟨two_fives_middle_eq_ten hr D hD x hx ha hc,hc⟩

end Sl3Rank.Sl3.FlagHighProfile
#print axioms Sl3Rank.Sl3.FlagHighProfile.two_fives_middle_ge_ten
#print axioms Sl3Rank.Sl3.FlagHighProfile.two_fives_middle_eq_ten
#print axioms Sl3Rank.Sl3.FlagHighProfile.all_two_fives_lower
#print axioms Sl3Rank.Sl3.FlagHighProfile.minimal_second_eq_ten
#print axioms Sl3Rank.Sl3.FlagHighProfile.five_profile_exact_ten
