import Mathlib.Tactic

namespace Sl3Rank.Sem12Upper8Arithmetic
set_option maxHeartbeats 12000000
set_option maxRecDepth 200000

def HighWeightCounts (n : Fin 15 → ℕ) : Prop :=
  (n 0+n 1+n 2+n 3+n 4+n 5+n 6+n 7+n 8+n 9+n 10+n 11+n 12+n 13+n 14=12) ∧
  (9≤n 3+n 4+n 5+n 6+n 11+n 12+n 13+n 14) ∧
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
  (n 2+n 12+n 13≤4) ∧
  (n 0+n 2+n 4+n 6+n 8+n 10+n 12+n 14≠5) ∧
  (n 1+n 2+n 5+n 6+n 9+n 10+n 13+n 14≠5) ∧
  (n 0+n 1+n 3+n 6+n 8+n 9+n 11+n 14≠5)

theorem six_small_special_cases (a b c d e : ℕ) (h : a+b+c+d+e≤1) :
    (a=0 ∧ b=0 ∧ c=0 ∧ d=0 ∧ e=0) ∨
    (a=1 ∧ b=0 ∧ c=0 ∧ d=0 ∧ e=0) ∨
    (a=0 ∧ b=1 ∧ c=0 ∧ d=0 ∧ e=0) ∨
    (a=0 ∧ b=0 ∧ c=1 ∧ d=0 ∧ e=0) ∨
    (a=0 ∧ b=0 ∧ c=0 ∧ d=1 ∧ e=0) ∨
    (a=0 ∧ b=0 ∧ c=0 ∧ d=0 ∧ e=1) := by omega

theorem high_weight_special_small (n : Fin 15 → ℕ)
    (hk : 9≤n 3+n 4+n 5+n 6+n 11+n 12+n 13+n 14)
    (h0 : n 2+n 3+n 6≤2) (h1 : n 2+n 11+n 14≤2)
    (h2 : n 4+n 9+n 14≤2) (h3 : n 6+n 9+n 12≤2)
    (h4 : n 5+n 8+n 14≤2) (h5 : n 6+n 8+n 13≤2) :
    n 2+n 6+n 8+n 9+n 14≤1 := by omega

theorem each_le_triple {a b c k : ℕ} (h : a+b+c≤k) : a≤k ∧ b≤k ∧ c≤k := by omega

def oddCode (n : Fin 15 → ℕ) : ℕ := n 3+3*n 4+9*n 5+27*n 11+81*n 12+243*n 13

def oddDigit (o : Fin 729) (j : Fin 6) : ℕ := o.val/3^j.val%3

def specialDigit (s : Fin 6) (j : Fin 5) : ℕ := if s.val=j.val+1 then 1 else 0

def generatedCounts (s : Fin 6) (o : Fin 729) (a b : Fin 4) (c : Fin 3) : Fin 15 → ℕ :=
  ![a.val,b.val,specialDigit s 0,oddDigit o 0,oddDigit o 1,oddDigit o 2,specialDigit s 1,c.val,
    specialDigit s 2,specialDigit s 3,
    12-(a.val+b.val+c.val+(specialDigit s 0+specialDigit s 1+specialDigit s 2+specialDigit s 3+specialDigit s 4)+
      (oddDigit o 0+oddDigit o 1+oddDigit o 2+oddDigit o 3+oddDigit o 4+oddDigit o 5)),
    oddDigit o 3,oddDigit o 4,oddDigit o 5,specialDigit s 4]

theorem base3_six_digits (a b c d e f : ℕ)
    (ha : a≤2) (hb : b≤2) (hc : c≤2) (hd : d≤2) (he : e≤2) (hf : f≤2) :
    let v:=a+3*b+9*c+27*d+81*e+243*f
    v<729 ∧ v%3=a ∧ v/3%3=b ∧ v/9%3=c ∧ v/27%3=d ∧ v/81%3=e ∧ v/243%3=f := by
  dsimp
  omega

theorem complementary_even_three (n : Fin 15 → ℕ)
    (ht : n 0+n 1+n 2+n 3+n 4+n 5+n 6+n 7+n 8+n 9+n 10+n 11+n 12+n 13+n 14=12)
    (hk : 9≤n 3+n 4+n 5+n 6+n 11+n 12+n 13+n 14) :
    n 0≤3 ∧ n 1≤3 ∧ n 10≤3 := by omega

theorem high_weight_small_caps (n : Fin 15 → ℕ) (h : HighWeightCounts n) :
    n 0≤3 ∧ n 1≤3 ∧ n 7≤2 ∧ n 10≤3 ∧
    n 3≤2 ∧ n 4≤2 ∧ n 5≤2 ∧ n 11≤2 ∧ n 12≤2 ∧ n 13≤2 ∧
    n 2+n 6+n 8+n 9+n 14≤1 := by
  rcases h with ⟨h0,h1,h2,h3,h4,h5,h6,h7,h8,h9,h10,h11,h12,h13,h14,h15,h16,h17,h18,h19,h20,h21,h22,h23,h24,h25,h26,h27,h28,h29,h30,h31,h32,h33,h34,h35,h36,h37,h38,h39,h40,h41,h42,h43,h44,h45,h46,h47,h48,h49,h50,h51,h52,h53,h54⟩
  have he:=complementary_even_three n h0 h1
  exact ⟨he.1,he.2.1,(each_le_triple h31).2.1,he.2.2,
    (each_le_triple h32).2.1,(each_le_triple h42).1,(each_le_triple h45).1,
    (each_le_triple h34).2.1,(each_le_triple h43).2.2,(each_le_triple h47).2.2,
    high_weight_special_small n h1 h32 h34 h42 h43 h45 h47⟩

theorem special_digits_cover (a b c d e : ℕ) (h : a+b+c+d+e≤1) :
    ∃ s : Fin 6,a=specialDigit s 0 ∧ b=specialDigit s 1 ∧ c=specialDigit s 2 ∧
      d=specialDigit s 3 ∧ e=specialDigit s 4 := by
  rcases six_small_special_cases a b c d e h with he | he | he | he | he | he
  · refine ⟨0,?_⟩
    simpa [specialDigit] using he
  · refine ⟨1,?_⟩
    simpa [specialDigit] using he
  · refine ⟨2,?_⟩
    simpa [specialDigit] using he
  · refine ⟨3,?_⟩
    simpa [specialDigit] using he
  · refine ⟨4,?_⟩
    simpa [specialDigit] using he
  · refine ⟨5,?_⟩
    simpa [specialDigit] using he

theorem all_high_counts_have_bounded_parameters (n : Fin 15 → ℕ) (h : HighWeightCounts n) :
    ∃ (s : Fin 6) (o : Fin 729) (a b : Fin 4) (c : Fin 3),n=generatedCounts s o a b c := by
  rcases high_weight_small_caps n h with ⟨he0,he1,he7,he10,h3,h4,h5,h11,h12,h13,hsp⟩
  obtain ⟨s,hs0,hs1,hs2,hs3,hs4⟩:=special_digits_cover (n 2) (n 6) (n 8) (n 9) (n 14) hsp
  rcases base3_six_digits (n 3) (n 4) (n 5) (n 11) (n 12) (n 13) h3 h4 h5 h11 h12 h13 with
    ⟨h729,hd0,hd1,hd2,hd3,hd4,hd5⟩
  let o : Fin 729:=⟨oddCode n,h729⟩
  let a : Fin 4:=⟨n 0,by omega⟩
  let b : Fin 4:=⟨n 1,by omega⟩
  let c : Fin 3:=⟨n 7,by omega⟩
  have ho0 : oddDigit o 0=n 3 := by
    change (n 3+3*n 4+9*n 5+27*n 11+81*n 12+243*n 13)/1%3=n 3
    simpa using hd0
  have ho1 : oddDigit o 1=n 4 := by
    change (n 3+3*n 4+9*n 5+27*n 11+81*n 12+243*n 13)/3%3=n 4
    simpa using hd1
  have ho2 : oddDigit o 2=n 5 := by
    change (n 3+3*n 4+9*n 5+27*n 11+81*n 12+243*n 13)/9%3=n 5
    simpa using hd2
  have ho3 : oddDigit o 3=n 11 := by
    change (n 3+3*n 4+9*n 5+27*n 11+81*n 12+243*n 13)/27%3=n 11
    simpa using hd3
  have ho4 : oddDigit o 4=n 12 := by
    change (n 3+3*n 4+9*n 5+27*n 11+81*n 12+243*n 13)/81%3=n 12
    simpa using hd4
  have ho5 : oddDigit o 5=n 13 := by
    change (n 3+3*n 4+9*n 5+27*n 11+81*n 12+243*n 13)/243%3=n 13
    simpa using hd5
  refine ⟨s,o,a,b,c,?_⟩
  funext i
  fin_cases i
  · rfl
  · rfl
  · exact hs0
  · exact ho0.symm
  · exact ho1.symm
  · exact ho2.symm
  · exact hs1
  · rfl
  · exact hs2
  · exact hs3
  · change n 10=12-(n 0+n 1+n 7+
      (specialDigit s 0+specialDigit s 1+specialDigit s 2+specialDigit s 3+specialDigit s 4)+
      (oddDigit o 0+oddDigit o 1+oddDigit o 2+oddDigit o 3+oddDigit o 4+oddDigit o 5))
    rw [← hs0,← hs1,← hs2,← hs3,← hs4,ho0,ho1,ho2,ho3,ho4,ho5]
    have ht:=h.1
    omega
  · exact ho3.symm
  · exact ho4.symm
  · exact ho5.symm
  · exact hs4

def uniqueCounts : Fin 15 → ℕ := ![0,0,0,2,2,2,0,0,0,0,0,2,2,2,0]

instance highWeightCountsDecidable (n : Fin 15 → ℕ) : Decidable (HighWeightCounts n) := by
  unfold HighWeightCounts
  infer_instance

def boundedOddIndex (block : ℕ) (j : Fin 32) : Fin 729 :=
  ⟨(32*block+j.val)%729,Nat.mod_lt _ (by decide)⟩

end Sl3Rank.Sem12Upper8Arithmetic
#print axioms Sl3Rank.Sem12Upper8Arithmetic.high_weight_special_small
#print axioms Sl3Rank.Sem12Upper8Arithmetic.base3_six_digits
#print axioms Sl3Rank.Sem12Upper8Arithmetic.high_weight_small_caps
#print axioms Sl3Rank.Sem12Upper8Arithmetic.special_digits_cover
#print axioms Sl3Rank.Sem12Upper8Arithmetic.all_high_counts_have_bounded_parameters
