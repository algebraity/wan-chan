import Mathlib.Tactic

namespace Sl3Rank.Sem12CountCover
set_option maxHeartbeats 10000000

def NecessaryCounts (n : Fin 15 → ℕ) : Prop :=
  (n 3+n 4+n 5+n 6+n 11+n 12+n 13+n 14=6) ∧
  (n 0+n 1+n 2+n 7+n 8+n 9+n 10=6) ∧
  (4≤n 0+n 2+n 4+n 6+n 8+n 10+n 12+n 14) ∧
  (4≤n 1+n 2+n 5+n 6+n 9+n 10+n 13+n 14) ∧
  (6≤n 0+n 1+n 4+n 5+n 8+n 9+n 12+n 13) ∧
  (4≤n 3+n 4+n 5+n 6+n 11+n 12+n 13+n 14) ∧
  (6≤n 0+n 2+n 3+n 5+n 8+n 10+n 11+n 13) ∧
  (6≤n 1+n 2+n 3+n 4+n 9+n 10+n 11+n 12) ∧
  (4≤n 0+n 1+n 3+n 6+n 8+n 9+n 11+n 14) ∧
  (4≤n 7+n 8+n 9+n 10+n 11+n 12+n 13+n 14) ∧
  (4≤n 0+n 2+n 4+n 6+n 7+n 9+n 11+n 13) ∧
  (4≤n 1+n 2+n 5+n 6+n 7+n 8+n 11+n 12) ∧
  (6≤n 0+n 1+n 4+n 5+n 7+n 10+n 11+n 14) ∧
  (4≤n 3+n 4+n 5+n 6+n 7+n 8+n 9+n 10) ∧
  (4≤n 0+n 2+n 3+n 5+n 7+n 9+n 12+n 14) ∧
  (4≤n 1+n 2+n 3+n 4+n 7+n 8+n 13+n 14) ∧
  (6≤n 0+n 1+n 3+n 6+n 7+n 10+n 12+n 13) ∧
  (n 3+n 7+n 11≤4) ∧
  (n 1+n 7+n 9≤4) ∧
  (n 5+n 7+n 13≤4) ∧
  (n 1+n 3+n 5≤4) ∧
  (n 3+n 9+n 13≤4) ∧
  (n 1+n 11+n 13≤4) ∧
  (n 5+n 9+n 11≤4) ∧
  (n 0+n 7+n 8≤4) ∧
  (n 4+n 7+n 12≤4) ∧
  (n 0+n 3+n 4≤4) ∧
  (n 3+n 8+n 12≤4) ∧
  (n 0+n 11+n 12≤4) ∧
  (n 4+n 8+n 11≤4) ∧
  (n 2+n 7+n 10≤4) ∧
  (n 6+n 7+n 14≤2) ∧
  (n 2+n 3+n 6≤2) ∧
  (n 3+n 10+n 14≤4) ∧
  (n 2+n 11+n 14≤2) ∧
  (n 6+n 10+n 11≤4) ∧
  (n 0+n 1+n 2≤6) ∧
  (n 1+n 8+n 10≤6) ∧
  (n 0+n 9+n 10≤6) ∧
  (n 2+n 8+n 9≤4) ∧
  (n 1+n 4+n 6≤4) ∧
  (n 1+n 12+n 14≤4) ∧
  (n 4+n 9+n 14≤2) ∧
  (n 6+n 9+n 12≤2) ∧
  (n 0+n 5+n 6≤4) ∧
  (n 5+n 8+n 14≤2) ∧
  (n 0+n 13+n 14≤4) ∧
  (n 6+n 8+n 13≤2) ∧
  (n 2+n 4+n 5≤4) ∧
  (n 5+n 10+n 12≤4) ∧
  (n 4+n 10+n 13≤4) ∧
  (n 2+n 12+n 13≤4)

def PencilCounts (n : Fin 15 → ℕ) : Prop :=
  (n 3+n 4+n 5+n 6+n 11+n 12+n 13+n 14=6) ∧
  (n 0+n 1+n 2+n 7+n 8+n 9+n 10=6) ∧
  (n 3+n 7+n 11≤4) ∧
  (n 1+n 7+n 9≤4) ∧
  (n 5+n 7+n 13≤4) ∧
  (n 1+n 3+n 5≤4) ∧
  (n 3+n 9+n 13≤4) ∧
  (n 1+n 11+n 13≤4) ∧
  (n 5+n 9+n 11≤4) ∧
  (n 0+n 7+n 8≤4) ∧
  (n 4+n 7+n 12≤4) ∧
  (n 0+n 3+n 4≤4) ∧
  (n 3+n 8+n 12≤4) ∧
  (n 0+n 11+n 12≤4) ∧
  (n 4+n 8+n 11≤4) ∧
  (n 2+n 7+n 10≤4) ∧
  (n 6+n 7+n 14≤2) ∧
  (n 2+n 3+n 6≤2) ∧
  (n 3+n 10+n 14≤4) ∧
  (n 2+n 11+n 14≤2) ∧
  (n 6+n 10+n 11≤4) ∧
  (n 0+n 1+n 2≤6) ∧
  (n 1+n 8+n 10≤6) ∧
  (n 0+n 9+n 10≤6) ∧
  (n 2+n 8+n 9≤4) ∧
  (n 1+n 4+n 6≤4) ∧
  (n 1+n 12+n 14≤4) ∧
  (n 4+n 9+n 14≤2) ∧
  (n 6+n 9+n 12≤2) ∧
  (n 0+n 5+n 6≤4) ∧
  (n 5+n 8+n 14≤2) ∧
  (n 0+n 13+n 14≤4) ∧
  (n 6+n 8+n 13≤2) ∧
  (n 2+n 4+n 5≤4) ∧
  (n 5+n 10+n 12≤4) ∧
  (n 4+n 10+n 13≤4) ∧
  (n 2+n 12+n 13≤4)

theorem small_bound_0 (n : Fin 15 → ℕ)
    (h0 : n 3+n 4+n 5+n 6+n 11+n 12+n 13+n 14=6)
    (h26 : n 0+n 3+n 4≤4)
    (h28 : n 0+n 11+n 12≤4)
    (h44 : n 0+n 5+n 6≤4)
    (h46 : n 0+n 13+n 14≤4) : n 0≤2 := by
  omega

theorem small_bound_1 (n : Fin 15 → ℕ)
    (h0 : n 3+n 4+n 5+n 6+n 11+n 12+n 13+n 14=6)
    (h20 : n 1+n 3+n 5≤4)
    (h22 : n 1+n 11+n 13≤4)
    (h40 : n 1+n 4+n 6≤4)
    (h41 : n 1+n 12+n 14≤4) : n 1≤2 := by
  omega

theorem small_bound_2 (n : Fin 15 → ℕ)
    (h0 : n 3+n 4+n 5+n 6+n 11+n 12+n 13+n 14=6)
    (h32 : n 2+n 3+n 6≤2)
    (h34 : n 2+n 11+n 14≤2)
    (h48 : n 2+n 4+n 5≤4)
    (h51 : n 2+n 12+n 13≤4) : n 2≤1 := by
  omega

theorem small_bound_3 (n : Fin 15 → ℕ)
    (h32 : n 2+n 3+n 6≤2) : n 3≤2 := by
  omega

theorem small_bound_4 (n : Fin 15 → ℕ)
    (h42 : n 4+n 9+n 14≤2) : n 4≤2 := by
  omega

theorem small_bound_5 (n : Fin 15 → ℕ)
    (h45 : n 5+n 8+n 14≤2) : n 5≤2 := by
  omega

theorem small_bound_6 (n : Fin 15 → ℕ)
    (h0 : n 3+n 4+n 5+n 6+n 11+n 12+n 13+n 14=6)
    (h1 : n 0+n 1+n 2+n 7+n 8+n 9+n 10=6)
    (h31 : n 6+n 7+n 14≤2)
    (h32 : n 2+n 3+n 6≤2)
    (h35 : n 6+n 10+n 11≤4)
    (h40 : n 1+n 4+n 6≤4)
    (h43 : n 6+n 9+n 12≤2)
    (h44 : n 0+n 5+n 6≤4)
    (h47 : n 6+n 8+n 13≤2) : n 6≤1 := by
  omega

theorem small_bound_7 (n : Fin 15 → ℕ)
    (h0 : n 3+n 4+n 5+n 6+n 11+n 12+n 13+n 14=6)
    (h17 : n 3+n 7+n 11≤4)
    (h19 : n 5+n 7+n 13≤4)
    (h25 : n 4+n 7+n 12≤4)
    (h31 : n 6+n 7+n 14≤2) : n 7≤2 := by
  omega

theorem small_bound_8 (n : Fin 15 → ℕ)
    (h0 : n 3+n 4+n 5+n 6+n 11+n 12+n 13+n 14=6)
    (h27 : n 3+n 8+n 12≤4)
    (h29 : n 4+n 8+n 11≤4)
    (h45 : n 5+n 8+n 14≤2)
    (h47 : n 6+n 8+n 13≤2) : n 8≤1 := by
  omega

theorem small_bound_9 (n : Fin 15 → ℕ)
    (h0 : n 3+n 4+n 5+n 6+n 11+n 12+n 13+n 14=6)
    (h21 : n 3+n 9+n 13≤4)
    (h23 : n 5+n 9+n 11≤4)
    (h42 : n 4+n 9+n 14≤2)
    (h43 : n 6+n 9+n 12≤2) : n 9≤1 := by
  omega

theorem small_bound_10 (n : Fin 15 → ℕ)
    (h0 : n 3+n 4+n 5+n 6+n 11+n 12+n 13+n 14=6)
    (h33 : n 3+n 10+n 14≤4)
    (h35 : n 6+n 10+n 11≤4)
    (h49 : n 5+n 10+n 12≤4)
    (h50 : n 4+n 10+n 13≤4) : n 10≤2 := by
  omega

theorem small_bound_11 (n : Fin 15 → ℕ)
    (h34 : n 2+n 11+n 14≤2) : n 11≤2 := by
  omega

theorem small_bound_12 (n : Fin 15 → ℕ)
    (h43 : n 6+n 9+n 12≤2) : n 12≤2 := by
  omega

theorem small_bound_13 (n : Fin 15 → ℕ)
    (h47 : n 6+n 8+n 13≤2) : n 13≤2 := by
  omega

theorem small_bound_14 (n : Fin 15 → ℕ)
    (h0 : n 3+n 4+n 5+n 6+n 11+n 12+n 13+n 14=6)
    (h1 : n 0+n 1+n 2+n 7+n 8+n 9+n 10=6)
    (h31 : n 6+n 7+n 14≤2)
    (h33 : n 3+n 10+n 14≤4)
    (h34 : n 2+n 11+n 14≤2)
    (h41 : n 1+n 12+n 14≤4)
    (h42 : n 4+n 9+n 14≤2)
    (h45 : n 5+n 8+n 14≤2)
    (h46 : n 0+n 13+n 14≤4) : n 14≤1 := by
  omega

theorem pencil_counts_small (n : Fin 15 → ℕ) (h : PencilCounts n) :
  n 0≤2 ∧ n 1≤2 ∧ n 2≤1 ∧ n 3≤2 ∧ n 4≤2 ∧ n 5≤2 ∧ n 6≤1 ∧ n 7≤2 ∧ n 8≤1 ∧ n 9≤1 ∧ n 10≤2 ∧ n 11≤2 ∧ n 12≤2 ∧ n 13≤2 ∧ n 14≤1 := by
  rcases h with ⟨h0,h1,h17,h18,h19,h20,h21,h22,h23,h24,h25,h26,h27,h28,h29,h30,h31,h32,h33,h34,h35,h36,h37,h38,h39,h40,h41,h42,h43,h44,h45,h46,h47,h48,h49,h50,h51⟩
  exact ⟨small_bound_0 n h0 h26 h28 h44 h46,
    small_bound_1 n h0 h20 h22 h40 h41,
    small_bound_2 n h0 h32 h34 h48 h51,
    small_bound_3 n h32,
    small_bound_4 n h42,
    small_bound_5 n h45,
    small_bound_6 n h0 h1 h31 h32 h35 h40 h43 h44 h47,
    small_bound_7 n h0 h17 h19 h25 h31,
    small_bound_8 n h0 h27 h29 h45 h47,
    small_bound_9 n h0 h21 h23 h42 h43,
    small_bound_10 n h0 h33 h35 h49 h50,
    small_bound_11 n h34,
    small_bound_12 n h43,
    small_bound_13 n h47,
    small_bound_14 n h0 h1 h31 h33 h34 h41 h42 h45 h46⟩

theorem necessary_counts_small (n : Fin 15 → ℕ) (h : NecessaryCounts n) :
  n 0≤2 ∧ n 1≤2 ∧ n 2≤1 ∧ n 3≤2 ∧ n 4≤2 ∧ n 5≤2 ∧ n 6≤1 ∧ n 7≤2 ∧ n 8≤1 ∧ n 9≤1 ∧ n 10≤2 ∧ n 11≤2 ∧ n 12≤2 ∧ n 13≤2 ∧ n 14≤1 := by
  rcases h with ⟨h0,h1,h2,h3,h4,h5,h6,h7,h8,h9,h10,h11,h12,h13,h14,h15,h16,h17,h18,h19,h20,h21,h22,h23,h24,h25,h26,h27,h28,h29,h30,h31,h32,h33,h34,h35,h36,h37,h38,h39,h40,h41,h42,h43,h44,h45,h46,h47,h48,h49,h50,h51⟩
  exact ⟨small_bound_0 n h0 h26 h28 h44 h46,
    small_bound_1 n h0 h20 h22 h40 h41,
    small_bound_2 n h0 h32 h34 h48 h51,
    small_bound_3 n h32,
    small_bound_4 n h42,
    small_bound_5 n h45,
    small_bound_6 n h0 h1 h31 h32 h35 h40 h43 h44 h47,
    small_bound_7 n h0 h17 h19 h25 h31,
    small_bound_8 n h0 h27 h29 h45 h47,
    small_bound_9 n h0 h21 h23 h42 h43,
    small_bound_10 n h0 h33 h35 h49 h50,
    small_bound_11 n h34,
    small_bound_12 n h43,
    small_bound_13 n h47,
    small_bound_14 n h0 h1 h31 h33 h34 h41 h42 h45 h46⟩

end Sl3Rank.Sem12CountCover
#print axioms Sl3Rank.Sem12CountCover.pencil_counts_small
#print axioms Sl3Rank.Sem12CountCover.necessary_counts_small
