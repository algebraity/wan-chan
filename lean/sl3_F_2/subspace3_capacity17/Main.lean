import Sl3Rank.Sub3

namespace Sl3Rank.Sl3

open Sl3Rank.Sat Sl3Rank.Sat.TC PC

abbrev Sub3Rec := List Nat × Nat × Nat × List Nat × List (List Nat) × Nat

def sub3Ready (r : Sub3Rec) : Bool :=
  decide (2 ≤ r.2.1) && symOK ⟨3, r.2.2.1, r.2.1 - 1⟩ r.2.2.2.2.1 &&
    radOK ⟨3, r.2.2.1, r.2.1 - 1⟩ r.2.2.2.2.1 &&
    mapOK r.1 r.2.2.2.1 r.2.2.1 r.2.2.2.2.1

set_option maxRecDepth 100000 in
set_option maxHeartbeats 8000000 in
theorem sub3Ready_all : sub3Recs.all sub3Ready = true := by decide +kernel

theorem sub3Ready_facts {r : Sub3Rec} (hr : r ∈ sub3Recs) :
    2 ≤ r.2.1 ∧ symOK ⟨3, r.2.2.1, r.2.1 - 1⟩ r.2.2.2.2.1 = true ∧
    radOK ⟨3, r.2.2.1, r.2.1 - 1⟩ r.2.2.2.2.1 = true ∧
    mapOK r.1 r.2.2.2.1 r.2.2.1 r.2.2.2.2.1 = true := by
  have h := List.all_eq_true.1 sub3Ready_all r hr
  simpa only [sub3Ready, Bool.and_eq_true, decide_eq_true_eq, and_assoc] using h

/-- A refutation of the exact new TC-style CNF for a record proves its restriction bound. -/
theorem sub3_bound_of_unsat {r : Sub3Rec} (hr : r ∈ sub3Recs)
    (hu : (toCNF (encode ⟨3, r.2.2.1, r.2.1 - 1⟩ r.2.2.2.2.1)).Unsat) :
    r.2.1 ≤ tau.rrank (Submodule.span F2 (Set.range (rowsL 3 r.1))) ⊤ ⊤ := by
  obtain ⟨hR, hs, hr, hm⟩ := sub3Ready_facts hr
  exact le_rrank_span_of_unsat hR hs hr hm hu

end Sl3Rank.Sl3

#print axioms Sl3Rank.Sl3.sub3Ready_all
#print axioms Sl3Rank.Sl3.sub3_bound_of_unsat
