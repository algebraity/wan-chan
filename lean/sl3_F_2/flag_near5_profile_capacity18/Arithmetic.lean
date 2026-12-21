import sl3_F_2.flag_near5_profile_capacity18.CNF

namespace Sl3Rank.Sat.FlagNearFiveProfileCapacity
set_option maxHeartbeats 1000000

def boolGuards (a b c : ℕ) : List (List Bool) :=
  [[decide (a≤4),decide (6≤a),decide (b=5),decide (c=5)],
   [decide (b≤4),decide (6≤b),decide (a=5),decide (c=5)],
   [decide (c≤4),decide (6≤c),decide (a=5),decide (b=5)],
   [decide (a≤4),decide (6≤a),decide (b≤4),decide (6≤b),decide (c≤4),decide (6≤c)],
   [decide (b≤4),decide (6≤b),decide (c≤4),decide (6≤c),decide (a≤13)],
   [decide (a≤4),decide (6≤a),decide (c≤4),decide (6≤c),decide (b≤13)],
   [decide (a≤4),decide (6≤a),decide (b≤4),decide (6≤b),decide (c≤13)]]

theorem boolGuards_true (a b c : ℕ)
    (ha : a=5 → (b=5 ∧ c≠5 ∧ c≤13) ∨ (c=5 ∧ b≠5 ∧ b≤13))
    (hb : b=5 → (a=5 ∧ c≠5 ∧ c≤13) ∨ (c=5 ∧ a≠5 ∧ a≤13))
    (hc : c=5 → (a=5 ∧ b≠5 ∧ b≤13) ∨ (b=5 ∧ a≠5 ∧ a≤13)) :
    ∀ bs∈boolGuards a b c,bs.any id=true := by
  intro bs hbs
  simp only [boolGuards,List.mem_cons,List.not_mem_nil,or_false] at hbs
  rcases hbs with rfl | rfl | rfl | rfl | rfl | rfl | rfl
  all_goals simp only [List.any_cons,List.any_nil,id_eq,Bool.or_eq_true,decide_eq_true_eq,or_false]
  all_goals omega

end Sl3Rank.Sat.FlagNearFiveProfileCapacity
#print axioms Sl3Rank.Sat.FlagNearFiveProfileCapacity.boolGuards_true
