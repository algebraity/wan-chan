import sl3_F_2.flag_minimal_live13_middle_ten_codes18.Multiplicity

namespace Sl3Rank.Sl3.FlagTenCodes
open Matrix Finset Bits
set_option maxHeartbeats 8000000
set_option maxRecDepth 100000

def incidenceFlags : Fin 16 → Fin 16 → Bool := ![![false,false,false,false,false,false,false,false,false,false,false,false,false,false,false,false],![false,true,false,true,false,true,false,true,false,true,false,true,false,true,false,true],![false,false,true,true,false,false,true,true,false,false,true,true,false,false,true,true],![false,true,true,false,false,true,true,false,false,true,true,false,false,true,true,false],![false,false,false,false,true,true,true,true,false,false,false,false,true,true,true,true],![false,true,false,true,true,false,true,false,false,true,false,true,true,false,true,false],![false,false,true,true,true,true,false,false,false,false,true,true,true,true,false,false],![false,true,true,false,true,false,false,true,false,true,true,false,true,false,false,true],![false,false,false,false,false,false,false,false,true,true,true,true,true,true,true,true],![false,true,false,true,false,true,false,true,true,false,true,false,true,false,true,false],![false,false,true,true,false,false,true,true,true,true,false,false,true,true,false,false],![false,true,true,false,false,true,true,false,true,false,false,true,true,false,false,true],![false,false,false,false,true,true,true,true,true,true,true,true,false,false,false,false],![false,true,false,true,true,false,true,false,true,false,true,false,false,true,false,true],![false,false,true,true,true,true,false,false,true,true,false,false,false,false,true,true],![false,true,true,false,true,false,false,true,true,false,false,true,false,true,true,false]]

theorem incidenceFlags_checked : ∀ u q : Fin 16,
    incidenceFlags u q=true ↔ vec 4 q.val ⬝ᵥ vec 4 u.val=1 := by decide +kernel

def incidence (c : Fin 16 → ℕ) (u : Fin 16) : ℕ :=
  ∑ q : Fin 16,if vec 4 q.val ⬝ᵥ vec 4 u.val=1 then c q else 0

theorem incidence_one (c : Fin 16 → ℕ) : incidence c 1=c 1+c 3+c 5+c 7+c 9+c 11+c 13+c 15 := by
  simp only [incidence,← incidenceFlags_checked]
  simp [incidenceFlags,Fin.sum_univ_succ]
  omega

theorem incidence_six (c : Fin 16 → ℕ) : incidence c 6=c 2+c 3+c 4+c 5+c 10+c 11+c 12+c 13 := by
  simp only [incidence,← incidenceFlags_checked]
  simp [incidenceFlags,Fin.sum_univ_succ]
  omega

theorem incidence_seven (c : Fin 16 → ℕ) : incidence c 7=c 1+c 2+c 4+c 7+c 9+c 10+c 12+c 15 := by
  simp only [incidence,← incidenceFlags_checked]
  simp [incidenceFlags,Fin.sum_univ_succ]
  omega

/-- Exact10/8/8 and thirteen nonzero columns force all three even columns
into beta2/4/10/12. Repeated columns are included. -/
theorem even_columns (c : Fin 16 → ℕ) (hz : c 0=0) (ht : ∑ q,c q=13)
    (h1 : incidence c 1=10) (h6 : incidence c 6=8) (h7 : incidence c 7=8) :
    c 6=0 ∧ c 8=0 ∧ c 14=0 ∧ c 2+c 4+c 10+c 12=3 ∧
      c 1+c 3+c 5+c 7+c 9+c 11+c 13+c 15=10 := by
  rw [incidence_one] at h1
  rw [incidence_six] at h6
  rw [incidence_seven] at h7
  simp only [Fin.sum_univ_succ] at ht
  norm_num at ht
  omega

/-- Four certified rank-ten capacities reduce the odd-pair totals to the
four complete ordered patterns. -/
theorem odd_pair_patterns (c : Fin 16 → ℕ) (hz : c 0=0) (ht : ∑ q,c q=13)
    (h1 : incidence c 1=10) (h6 : incidence c 6=8) (h7 : incidence c 7=8)
    (hcap1 : c 1+c 7≤3) (hcap2 : c 3+c 13≤3)
    (hcap3 : c 5+c 11≤3) (hcap4 : c 9+c 15≤3) :
    ((c 1+c 7=2 ∧ c 9+c 15=3) ∨ (c 1+c 7=3 ∧ c 9+c 15=2)) ∧
    ((c 3+c 13=2 ∧ c 5+c 11=3) ∨ (c 3+c 13=3 ∧ c 5+c 11=2)) := by
  have he := even_columns c hz ht h1 h6 h7
  rw [incidence_six] at h6
  omega

end Sl3Rank.Sl3.FlagTenCodes
#print axioms Sl3Rank.Sl3.FlagTenCodes.odd_pair_patterns
