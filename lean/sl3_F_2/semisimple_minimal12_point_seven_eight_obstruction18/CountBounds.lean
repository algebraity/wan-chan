import sl3_F_2.semisimple_minimal12_point_upper8_18.CountArithmeticCore

namespace Sl3Rank.Sem12SevenEightArithmetic
open Sl3Rank.Sem12Upper8Arithmetic
set_option maxHeartbeats 12000000
set_option maxRecDepth 200000

def SevenEightCounts (n : Fin 15 → ℕ) : Prop :=
  (n 0+n 1+n 2+n 3+n 4+n 5+n 6+n 7+n 8+n 9+n 10+n 11+n 12+n 13+n 14=12) ∧
  (7≤n 3+n 4+n 5+n 6+n 11+n 12+n 13+n 14) ∧
  (n 3+n 4+n 5+n 6+n 11+n 12+n 13+n 14≤8) ∧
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

private theorem scalar_seven_special_bound (k s : ℕ) (hk : 7≤k) (hs : k+2*s≤12) :
    s≤2 := by omega

theorem seven_eight_special_small (n : Fin 15 → ℕ)
    (hk : 7≤n 3+n 4+n 5+n 6+n 11+n 12+n 13+n 14)
    (h0 : n 2+n 3+n 6≤2) (h1 : n 2+n 11+n 14≤2)
    (h2 : n 4+n 9+n 14≤2) (h3 : n 6+n 9+n 12≤2)
    (h4 : n 5+n 8+n 14≤2) (h5 : n 6+n 8+n 13≤2) :
    n 2+n 6+n 8+n 9+n 14≤2 := by
  have hs : (n 3+n 4+n 5+n 6+n 11+n 12+n 13+n 14)+
      2*(n 2+n 6+n 8+n 9+n 14)≤12 := by
    calc
      _ = ((n 2+n 3+n 6)+(n 2+n 11+n 14))+
          (((n 4+n 9+n 14)+(n 6+n 9+n 12))+((n 5+n 8+n 14)+(n 6+n 8+n 13))) := by ring
      _ ≤ (2+2)+((2+2)+(2+2)) :=
        Nat.add_le_add (Nat.add_le_add h0 h1)
          (Nat.add_le_add (Nat.add_le_add h2 h3) (Nat.add_le_add h4 h5))
      _ = 12 := by decide
  exact scalar_seven_special_bound _ _ hk hs

private theorem complementary_even_five (n : Fin 15 → ℕ)
    (ht : n 0+n 1+n 2+n 3+n 4+n 5+n 6+n 7+n 8+n 9+n 10+n 11+n 12+n 13+n 14=12)
    (hk : 7≤n 3+n 4+n 5+n 6+n 11+n 12+n 13+n 14) :
    n 0≤5 ∧ n 1≤5 ∧ n 10≤5 := by omega

#print axioms Sl3Rank.Sem12SevenEightArithmetic.seven_eight_special_small

theorem seven_eight_small_caps (n : Fin 15 → ℕ) (h : SevenEightCounts n) :
    n 0≤5 ∧ n 1≤5 ∧ n 7≤2 ∧ n 10≤5 ∧
    n 3≤2 ∧ n 4≤2 ∧ n 5≤2 ∧ n 11≤2 ∧ n 12≤2 ∧ n 13≤2 ∧
    n 2+n 6+n 8+n 9+n 14≤2 := by
  rcases h with ⟨h0,hlo,hhi,h2,h3,h4,h5,h6,h7,h8,h9,h10,h11,h12,h13,h14,h15,h16,h17,h18,h19,h20,h21,h22,h23,h24,h25,h26,h27,h28,h29,h30,h31,h32,h33,h34,h35,h36,h37,h38,h39,h40,h41,h42,h43,h44,h45,h46,h47,h48,h49,h50,h51,h52,h53,h54⟩
  have he : n 0≤5 ∧ n 1≤5 ∧ n 10≤5 := complementary_even_five n h0 hlo
  exact ⟨he.1,he.2.1,(each_le_triple h31).2.1,he.2.2,
    (each_le_triple h32).2.1,(each_le_triple h42).1,(each_le_triple h45).1,
    (each_le_triple h34).2.1,(each_le_triple h43).2.2,(each_le_triple h47).2.2,
    seven_eight_special_small n hlo h32 h34 h42 h43 h45 h47⟩

#print axioms Sl3Rank.Sem12SevenEightArithmetic.seven_eight_small_caps

def specialDigit (s : Fin 21) (j : Fin 5) : ℕ :=
  (![![0,0,0,0,0],![0,0,0,0,1],![0,0,0,1,0],![0,0,1,0,0],![0,1,0,0,0],![1,0,0,0,0],![0,0,0,0,2],![0,0,0,1,1],![0,0,0,2,0],![0,0,1,0,1],![0,0,1,1,0],![0,0,2,0,0],![0,1,0,0,1],![0,1,0,1,0],![0,1,1,0,0],![0,2,0,0,0],![1,0,0,0,1],![1,0,0,1,0],![1,0,1,0,0],![1,1,0,0,0],![2,0,0,0,0]] s) j

theorem special_digits_cover (a b c d e : ℕ) (h : a+b+c+d+e≤2) :
    ∃ s : Fin 21,a=specialDigit s 0 ∧ b=specialDigit s 1 ∧ c=specialDigit s 2 ∧
      d=specialDigit s 3 ∧ e=specialDigit s 4 := by
  have hcase_a : a=0 ∨ a=1 ∨ a=2 := by omega
  rcases hcase_a with hcase_a0 | hcase_a1 | hcase_a2
  · subst a
    have hcase_b : b=0 ∨ b=1 ∨ b=2 := by omega
    rcases hcase_b with hcase_b0 | hcase_b1 | hcase_b2
    · subst b
      have hcase_c : c=0 ∨ c=1 ∨ c=2 := by omega
      rcases hcase_c with hcase_c0 | hcase_c1 | hcase_c2
      · subst c
        have hcase_d : d=0 ∨ d=1 ∨ d=2 := by omega
        rcases hcase_d with hcase_d0 | hcase_d1 | hcase_d2
        · subst d
          have hcase_e : e=0 ∨ e=1 ∨ e=2 := by omega
          rcases hcase_e with hcase_e0 | hcase_e1 | hcase_e2
          · subst e
            exact ⟨0,by decide +kernel⟩
          · subst e
            exact ⟨1,by decide +kernel⟩
          · subst e
            exact ⟨6,by decide +kernel⟩
        · subst d
          have hcase_e : e=0 ∨ e=1 := by omega
          rcases hcase_e with hcase_e0 | hcase_e1
          · subst e
            exact ⟨2,by decide +kernel⟩
          · subst e
            exact ⟨7,by decide +kernel⟩
        · subst d
          have hcase_e : e=0 := by omega
          subst e
          exact ⟨8,by decide +kernel⟩
      · subst c
        have hcase_d : d=0 ∨ d=1 := by omega
        rcases hcase_d with hcase_d0 | hcase_d1
        · subst d
          have hcase_e : e=0 ∨ e=1 := by omega
          rcases hcase_e with hcase_e0 | hcase_e1
          · subst e
            exact ⟨3,by decide +kernel⟩
          · subst e
            exact ⟨9,by decide +kernel⟩
        · subst d
          have hcase_e : e=0 := by omega
          subst e
          exact ⟨10,by decide +kernel⟩
      · subst c
        have hcase_d : d=0 := by omega
        subst d
        have hcase_e : e=0 := by omega
        subst e
        exact ⟨11,by decide +kernel⟩
    · subst b
      have hcase_c : c=0 ∨ c=1 := by omega
      rcases hcase_c with hcase_c0 | hcase_c1
      · subst c
        have hcase_d : d=0 ∨ d=1 := by omega
        rcases hcase_d with hcase_d0 | hcase_d1
        · subst d
          have hcase_e : e=0 ∨ e=1 := by omega
          rcases hcase_e with hcase_e0 | hcase_e1
          · subst e
            exact ⟨4,by decide +kernel⟩
          · subst e
            exact ⟨12,by decide +kernel⟩
        · subst d
          have hcase_e : e=0 := by omega
          subst e
          exact ⟨13,by decide +kernel⟩
      · subst c
        have hcase_d : d=0 := by omega
        subst d
        have hcase_e : e=0 := by omega
        subst e
        exact ⟨14,by decide +kernel⟩
    · subst b
      have hcase_c : c=0 := by omega
      subst c
      have hcase_d : d=0 := by omega
      subst d
      have hcase_e : e=0 := by omega
      subst e
      exact ⟨15,by decide +kernel⟩
  · subst a
    have hcase_b : b=0 ∨ b=1 := by omega
    rcases hcase_b with hcase_b0 | hcase_b1
    · subst b
      have hcase_c : c=0 ∨ c=1 := by omega
      rcases hcase_c with hcase_c0 | hcase_c1
      · subst c
        have hcase_d : d=0 ∨ d=1 := by omega
        rcases hcase_d with hcase_d0 | hcase_d1
        · subst d
          have hcase_e : e=0 ∨ e=1 := by omega
          rcases hcase_e with hcase_e0 | hcase_e1
          · subst e
            exact ⟨5,by decide +kernel⟩
          · subst e
            exact ⟨16,by decide +kernel⟩
        · subst d
          have hcase_e : e=0 := by omega
          subst e
          exact ⟨17,by decide +kernel⟩
      · subst c
        have hcase_d : d=0 := by omega
        subst d
        have hcase_e : e=0 := by omega
        subst e
        exact ⟨18,by decide +kernel⟩
    · subst b
      have hcase_c : c=0 := by omega
      subst c
      have hcase_d : d=0 := by omega
      subst d
      have hcase_e : e=0 := by omega
      subst e
      exact ⟨19,by decide +kernel⟩
  · subst a
    have hcase_b : b=0 := by omega
    subst b
    have hcase_c : c=0 := by omega
    subst c
    have hcase_d : d=0 := by omega
    subst d
    have hcase_e : e=0 := by omega
    subst e
    exact ⟨20,by decide +kernel⟩

#print axioms Sl3Rank.Sem12SevenEightArithmetic.special_digits_cover

def generatedCounts (s : Fin 21) (o : Fin 729) (a b : Fin 6) (c : Fin 3) : Fin 15 → ℕ :=
  ![a.val,b.val,specialDigit s 0,oddDigit o 0,oddDigit o 1,oddDigit o 2,specialDigit s 1,c.val,
    specialDigit s 2,specialDigit s 3,
    12-(a.val+b.val+c.val+(specialDigit s 0+specialDigit s 1+specialDigit s 2+specialDigit s 3+specialDigit s 4)+
      (oddDigit o 0+oddDigit o 1+oddDigit o 2+oddDigit o 3+oddDigit o 4+oddDigit o 5)),
    oddDigit o 3,oddDigit o 4,oddDigit o 5,specialDigit s 4]

theorem all_seven_eight_counts_have_bounded_parameters (n : Fin 15 → ℕ) (h : SevenEightCounts n) :
    ∃ (s : Fin 21) (o : Fin 729) (a b : Fin 6) (c : Fin 3),n=generatedCounts s o a b c := by
  rcases seven_eight_small_caps n h with ⟨he0,he1,he7,he10,h3,h4,h5,h11,h12,h13,hsp⟩
  obtain ⟨s,hs0,hs1,hs2,hs3,hs4⟩:=special_digits_cover (n 2) (n 6) (n 8) (n 9) (n 14) hsp
  rcases base3_six_digits (n 3) (n 4) (n 5) (n 11) (n 12) (n 13) h3 h4 h5 h11 h12 h13 with
    ⟨h729,hd0,hd1,hd2,hd3,hd4,hd5⟩
  let o : Fin 729:=⟨oddCode n,h729⟩
  let a : Fin 6:=⟨n 0,by omega⟩
  let b : Fin 6:=⟨n 1,by omega⟩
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

instance sevenEightCountsDecidable (n : Fin 15 → ℕ) : Decidable (SevenEightCounts n) := by
  unfold SevenEightCounts
  infer_instance

end Sl3Rank.Sem12SevenEightArithmetic
#print axioms Sl3Rank.Sem12SevenEightArithmetic.all_seven_eight_counts_have_bounded_parameters
