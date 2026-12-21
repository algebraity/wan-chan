import sl3_F_2.triangle_free_min6_equivalence18.Main
import sl3_F_2.minimal_factors18.Main
import Sl3Rank.LowerBound

namespace Sl3Rank.Sl3.Rank4LowDirection
open Matrix Finset Bits LowWeightDirections TriangleFreeResidual
set_option maxHeartbeats 3000000
set_option maxRecDepth 100000

variable (D : Decomp (Fin 8) (Fin 8) (Fin 8) 18)

def HighRank4 : Prop := ∀ z∈rank4,7≤D.wt1 (vec 8 z)

theorem weight_eq : weight D.a= D.wt1 := by rfl

theorem weight_zero : D.wt1 0=0 := by simp [Decomp.wt1]

theorem minimum_six (hD : D.eval=tau) (hHigh : HighRank4 D) :
    ∀ x : Fin 8 → F2,x≠0 → 6≤weight D.a x := by
  intro x hx
  obtain ⟨z,hz,he⟩ := exists_vec 8 x
  have hz0 : z≠0 := by intro hh;rw [hh,vec_zero] at he;exact hx he.symm
  have hweight := D.rank_contract1_le_wt1 (vec 8 z)
  rw [hD] at hweight
  rw [weight_eq,← he]
  by_cases hrank : z∈rank4
  · exact (by omega : 6≤7).trans (hHigh z hrank)
  · exact (rank_contract_ge_six z hz hz0 hrank).trans hweight

theorem tight_six_rank (hHigh : HighRank4 D) :
    ∀ x,D.wt1 x=6 → 6≤(tau.contract1 x).rank := by
  intro x hx6
  obtain ⟨z,hz,he⟩ := exists_vec 8 x
  have hz0 : z≠0 := by
    intro hh
    rw [hh,vec_zero] at he
    rw [← he,weight_zero] at hx6
    omega
  have hnrank : z∉rank4 := by
    intro hr
    have hh := hHigh z hr
    rw [he,hx6] at hh
    omega
  rw [← he]
  exact rank_contract_ge_six z hz hz0 hnrank

theorem factors_nonzero (hLower : 18≤tau.rank) (hD : D.eval=tau) : ∀ t,D.a t≠0 := by
  intro t
  exact rawFam_ne_zero18 hLower D hD 0 t

end Sl3Rank.Sl3.Rank4LowDirection
#print axioms Sl3Rank.Sl3.Rank4LowDirection.minimum_six
#print axioms Sl3Rank.Sl3.Rank4LowDirection.tight_six_rank
#print axioms Sl3Rank.Sl3.Rank4LowDirection.factors_nonzero
