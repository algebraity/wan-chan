import sl3_F_2.alternating_three_rankone_superspaces_F2.Basic

namespace Sl3Rank.AltThree.Superspaces
set_option maxHeartbeats 2000000

def sortThree (x y z : ℕ) : ℕ × ℕ × ℕ :=
  (min x (min y z),max (min x y) (min (max x y) z),max x (max y z))

theorem sortThree_facts (x y z : ℕ) (hx : 0<x) (hy : 0<y) (hz : 0<z)
    (hx64 : x<64) (hy64 : y<64) (hz64 : z<64)
    (hxy0 : x≠y) (hxz0 : x≠z) (hyz0 : y≠z) :
    let p := sortThree x y z
    0<p.1 ∧ p.1<p.2.1 ∧ p.2.1<p.2.2 ∧ p.2.2<64 ∧
      x∈[p.1,p.2.1,p.2.2] ∧ y∈[p.1,p.2.1,p.2.2] ∧ z∈[p.1,p.2.1,p.2.2] := by
  dsimp only [sortThree]
  by_cases hxy : x≤y <;> by_cases hyz : y≤z <;> by_cases hxz : x≤z
  all_goals try omega
  all_goals have hyx : y≤x ↔ ¬x≤y := by omega
  all_goals have hzy : z≤y ↔ ¬y≤z := by omega
  all_goals have hzx : z≤x ↔ ¬x≤z := by omega
  all_goals simp only [min_def,max_def,hxy,hyz,hxz,hyx,hzy,hzx,ite_true,ite_false,not_true_eq_false,not_false_eq_true]
  all_goals simp only [List.mem_cons,List.not_mem_nil,or_false,eq_self_iff_true,true_or,or_true]
  all_goals repeat' apply And.intro
  all_goals first | exact True.intro | omega

end Sl3Rank.AltThree.Superspaces
#print axioms Sl3Rank.AltThree.Superspaces.sortThree_facts
