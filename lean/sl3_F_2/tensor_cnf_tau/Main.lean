import Sl3Rank.Sat.TensorCNFSound
import Sl3Rank.Sl3

namespace Sl3Rank.Sl3

open Sl3Rank.Sat Sl3Rank.Sat.TC

/-- Packed slice rows of the actual trace tensor in the existing basis. -/
def tauTable : List (List ℕ) := [[0, 0, 128, 16, 8, 0, 0, 4], [0, 0, 32, 0, 192, 4, 16, 16], [128, 32, 0, 0, 0, 2, 0, 1], [16, 0, 0, 0, 1, 64, 32, 0], [8, 192, 0, 1, 0, 0, 2, 2], [0, 4, 2, 64, 0, 0, 8, 0], [0, 16, 0, 32, 2, 8, 0, 0], [4, 16, 1, 0, 2, 0, 0, 0]]

/-- The shape with eight coordinates in all modes and any positive term count. -/
def tauShape (r : ℕ) : Shp := ⟨8, 8, r⟩

set_option maxRecDepth 100000 in
set_option maxHeartbeats 4000000 in
theorem tauTable_eq (r : ℕ) : sT (tauShape r) tauTable = tau := by
  change sT (tauShape 0) tauTable = tau
  funext i j k
  fin_cases i <;> fin_cases j <;> fin_cases k <;> decide +kernel

set_option maxRecDepth 100000 in
set_option maxHeartbeats 4000000 in
theorem tauTable_sym (r : ℕ) : symOK (tauShape r) tauTable = true := by
  change symOK (tauShape 0) tauTable = true
  decide +kernel

set_option maxRecDepth 100000 in
set_option maxHeartbeats 4000000 in
theorem tauTable_rad (r : ℕ) : radOK (tauShape r) tauTable = true := by
  change radOK (tauShape 0) tauTable = true
  decide +kernel

/-- Every exact decomposition of tau has a model of the complete generic encoder,
including tensor equations, term sorting, contraction floors, and tight/near radical cuts. -/
theorem tau_cnf_sat {r : ℕ} (hr : 0 < r)
    (D : Decomp (Fin 8) (Fin 8) (Fin 8) r) (hD : D.eval = tau) :
    ∃ σ : ℕ → Bool, (toCNF (encode (tauShape r) tauTable)).eval σ = true :=
  encode_sat (tauShape r) hr tauTable (tauTable_sym r) (tauTable_rad r) D
    (hD.trans (tauTable_eq r).symm)

/-- A checked refutation of this exact formula supplies the corresponding ordinary rank bound. -/
theorem rank_tau_ge_of_unsat {r : ℕ} (hr : 0 < r)
    (hunsat : (toCNF (encode (tauShape r) tauTable)).Unsat) : r + 1 ≤ tau.rank := by
  have h := lt_rank_of_unsat (tauShape r) hr tauTable (tauTable_sym r) (tauTable_rad r) hunsat
  rwa [tauTable_eq r] at h

end Sl3Rank.Sl3

#print axioms Sl3Rank.Sl3.tau_cnf_sat
#print axioms Sl3Rank.Sl3.rank_tau_ge_of_unsat
