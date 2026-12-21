import sl3_F_2.flag_minimal_live13_middle_ten_codes18.CoverBasic
namespace Sl3Rank.Sl3.FlagTenCodes
open Matrix Finset Bits
set_option maxHeartbeats 2000000
set_option maxRecDepth 100000

theorem four_capacities (c : Fin 16 → ℕ) (hz : c 0=0) (ht : ∑ q,c q=13)
    (h1 : incidence c 1=10) (h6 : incidence c 6=8) (h7 : incidence c 7=8)
    (hp : ∀ p∈coverPencils,zeroCount c p≤13-p.bound) :
    c 1+c 7≤3 ∧ c 3+c 13≤3 ∧ c 5+c 11≤3 ∧ c 9+c 15≤3 := by
  have he := even_columns c hz ht h1 h6 h7
  have hc1 := hp ⟨6,8,14,34,64,98,10,13695,[1,6,7]⟩ (by decide +kernel)
  have hc2 := hp ⟨7,11,12,35,67,96,10,13519,[3,13,14]⟩ (by decide +kernel)
  have hc3 := hp ⟨7,10,13,35,66,97,10,13558,[5,11,14]⟩ (by decide +kernel)
  have hc4 := hp ⟨6,9,15,34,65,99,10,13509,[6,9,15]⟩ (by decide +kernel)
  simp [zeroCount] at hc1 hc2 hc3 hc4
  omega
end Sl3Rank.Sl3.FlagTenCodes
#print axioms Sl3Rank.Sl3.FlagTenCodes.four_capacities
