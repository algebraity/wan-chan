import C_6_2.local_hyperplane_rank_8_direct.LowerBound
import C_6_2.rank_12_lower_bound.Wrapper

namespace TanukiC62.LocalRankNine
open LocalGeneric LocalB
noncomputable section

/-- Unconditional ordinary rank lower bound for the native four-dimensional local algebra. -/
theorem at_least_nine {r : Nat} (u v w : Fin r → V4)
    (h : Exact bTensor u v w) : 9 ≤ r := by
  by_contra hn
  have hr : r ≤ 8 := by omega
  exact no_b_at_most_eight HyperplaneCertificate.no_h_seven hr u v w h

#print axioms at_least_nine
end
end TanukiC62.LocalRankNine
