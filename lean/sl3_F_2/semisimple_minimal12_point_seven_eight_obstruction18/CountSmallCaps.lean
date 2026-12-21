import sl3_F_2.semisimple_minimal12_point_seven_eight_obstruction18.CountBounds

namespace Sl3Rank.Sem12SevenEightArithmetic
open Sl3Rank.Sem12Upper8Arithmetic
set_option maxHeartbeats 900000000
set_option maxRecDepth 200000

private theorem scalar_four_cap
    (x k : ℕ) (hk : 7≤k) (hx : 4*x+k≤16) : x≤2 := by omega

private theorem scalar_four_small_cap
    (x k : ℕ) (hk : 7≤k) (hx : 4*x+k≤14) : x≤1 := by omega

private theorem four_pencils_integer_cap
    (z a b c d e f g h : ℕ) (hlo : 7≤a+b+c+d+e+f+g+h)
    (h0 : z+a+b≤4) (h1 : z+c+d≤4) (h2 : z+e+f≤4) (h3 : z+g+h≤4) :
    z≤2 := by
  have hs : 4*z+(a+b+c+d+e+f+g+h)≤16 := by
    calc
      _ = ((z+a+b)+(z+c+d))+((z+e+f)+(z+g+h)) := by ring
      _ ≤ (4+4)+(4+4) := Nat.add_le_add (Nat.add_le_add h0 h1) (Nat.add_le_add h2 h3)
      _ = 16 := by decide
  exact scalar_four_cap z _ hlo hs

private theorem four_pencils_integer_small_cap
    (z a b c d e f g h : ℕ) (hlo : 7≤a+b+c+d+e+f+g+h)
    (h0 : z+a+b≤4) (h1 : z+c+d≤4) (h2 : z+e+f≤4) (h3 : z+g+h≤2) :
    z≤1 := by
  have hs : 4*z+(a+b+c+d+e+f+g+h)≤14 := by
    calc
      _ = ((z+a+b)+(z+c+d))+((z+e+f)+(z+g+h)) := by ring
      _ ≤ (4+4)+(4+2) := Nat.add_le_add (Nat.add_le_add h0 h1) (Nat.add_le_add h2 h3)
      _ = 14 := by decide
  exact scalar_four_small_cap z _ hlo hs

theorem seven_eight_tight_small_caps (n : Fin 15 → ℕ) (h : SevenEightCounts n) :
    n 0≤2 ∧ n 1≤2 ∧ n 7≤1 ∧ n 10≤2 := by
  rcases h with ⟨h0,hlo,hhi,h2,h3,h4,h5,h6,h7,h8,h9,h10,h11,h12,h13,h14,h15,h16,h17,h18,h19,h20,h21,h22,h23,h24,h25,h26,h27,h28,h29,h30,h31,h32,h33,h34,h35,h36,h37,h38,h39,h40,h41,h42,h43,h44,h45,h46,h47,h48,h49,h50,h51,h52,h53,h54⟩
  have he0 : n 0≤2 := four_pencils_integer_cap (n 0) (n 3) (n 4) (n 11) (n 12)
    (n 5) (n 6) (n 13) (n 14) (by omega) h26 h28 h44 h46
  have he1 : n 1≤2 := four_pencils_integer_cap (n 1) (n 3) (n 5) (n 11) (n 13)
    (n 4) (n 6) (n 12) (n 14) (by omega) h20 h22 h40 h41
  have he7 : n 7≤1 := four_pencils_integer_small_cap (n 7) (n 3) (n 11) (n 5) (n 13)
    (n 4) (n 12) (n 6) (n 14) (by omega) (by omega) (by omega) (by omega) (by omega)
  have he10 : n 10≤2 := four_pencils_integer_cap (n 10) (n 3) (n 14) (n 6) (n 11)
    (n 5) (n 12) (n 4) (n 13) (by omega) (by omega) (by omega) (by omega) (by omega)
  exact ⟨he0,he1,he7,he10⟩

def smallGeneratedCounts (s : Fin 21) (o : Fin 729) (a b : Fin 3) (c : Fin 2) :
    Fin 15 → ℕ :=
  generatedCounts s o ⟨a.val,by omega⟩ ⟨b.val,by omega⟩ ⟨c.val,by omega⟩

theorem all_natural_seven_eight_counts_have_small_parameters (n : Fin 15 → ℕ)
    (h : SevenEightCounts n) :
    ∃ (s : Fin 21) (o : Fin 729) (a b : Fin 3) (c : Fin 2),
      n=smallGeneratedCounts s o a b c := by
  obtain ⟨s,o,a,b,c,hn⟩:=all_seven_eight_counts_have_bounded_parameters n h
  obtain ⟨ha,hb,hc,hd⟩:=seven_eight_tight_small_caps n h
  have ha0 : n 0=a.val := by simpa [generatedCounts] using congrFun hn 0
  have hb1 : n 1=b.val := by simpa [generatedCounts] using congrFun hn 1
  have hc7 : n 7=c.val := by simpa [generatedCounts] using congrFun hn 7
  refine ⟨s,o,⟨a.val,by omega⟩,⟨b.val,by omega⟩,⟨c.val,by omega⟩,?_⟩
  simpa [smallGeneratedCounts] using hn

end Sl3Rank.Sem12SevenEightArithmetic
#print axioms Sl3Rank.Sem12SevenEightArithmetic.seven_eight_tight_small_caps
#print axioms Sl3Rank.Sem12SevenEightArithmetic.all_natural_seven_eight_counts_have_small_parameters
