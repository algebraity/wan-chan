import sl3_F_2.flag_near5_six_double_quotient18.DoubleMaps

namespace Sl3Rank.AltThree.FlagLine
open Matrix Finset Bits DoubleQuotient
set_option maxHeartbeats 2800000
set_option maxRecDepth 100000

def planeA (r : Fin 7) : V3 := quotient (r.val+1) 0
def planeC (r : Fin 7) : V3 := quotient (r.val+1) 1
def coordRows : List (ℕ × ℕ) := [(2,4),(1,4),(1,4),(1,2),(2,1),(1,2),(2,3)]

def coord (r : Fin 7) (i : Fin 2) : V3 := vec 3 (if i=0 then
  (coordRows.getD r.val (0,0)).1 else (coordRows.getD r.val (0,0)).2)

theorem plane_facts : ∀ r : Fin 7,planeA r≠0 ∧ planeC r≠0 ∧ planeA r≠planeC r := by decide +kernel

theorem plane_decompose_checked : ∀ r : Fin 7,∀ v : Fin 8,
    vec 3 (r.val+1) ⬝ᵥ vec 3 v.val=0 →
      vec 3 v.val=(coord r 0 ⬝ᵥ vec 3 v.val) • planeA r+(coord r 1 ⬝ᵥ vec 3 v.val) • planeC r := by decide +kernel

theorem plane_decompose (r : Fin 7) (v : V3) (hv : vec 3 (r.val+1) ⬝ᵥ v=0) :
    v=(coord r 0 ⬝ᵥ v) • planeA r+(coord r 1 ⬝ᵥ v) • planeC r := by
  obtain ⟨n,hn,he⟩ := Sl3.exists_vec 3 v
  rw [← he] at hv ⊢
  exact plane_decompose_checked r ⟨n,hn⟩ hv

end Sl3Rank.AltThree.FlagLine
#print axioms Sl3Rank.AltThree.FlagLine.plane_decompose
