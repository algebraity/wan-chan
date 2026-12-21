import sl3_F_2.flag_near5_lower10_capacity18.CNF

namespace Sl3Rank.Sat.FlagNearFiveLower10Capacity
set_option maxHeartbeats 1000000

def boolGuards (a b c : ℕ) : List (List Bool) :=
  [[decide (b≤4),decide (6≤b),decide (c≤4),decide (6≤c),decide (10≤a)],
   [decide (a≤4),decide (6≤a),decide (c≤4),decide (6≤c),decide (10≤b)],
   [decide (a≤4),decide (6≤a),decide (b≤4),decide (6≤b),decide (10≤c)]]

theorem boolGuards_true (a b c : ℕ) (ha : b=5 → c=5 → 10≤a)
    (hb : a=5 → c=5 → 10≤b) (hc : a=5 → b=5 → 10≤c) :
    ∀ bs∈boolGuards a b c,bs.any id=true := by
  intro bs hbs
  simp only [boolGuards,List.mem_cons,List.not_mem_nil,or_false] at hbs
  rcases hbs with rfl | rfl | rfl
  all_goals simp only [List.any_cons,List.any_nil,id_eq,Bool.or_eq_true,decide_eq_true_eq]
  all_goals omega

end Sl3Rank.Sat.FlagNearFiveLower10Capacity
#print axioms Sl3Rank.Sat.FlagNearFiveLower10Capacity.boolGuards_true
