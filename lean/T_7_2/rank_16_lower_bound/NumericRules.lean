import T_7_2.rank_16_lower_bound.NumericNodes

open scoped BigOperators
namespace TanukiT72.InternalRank16
noncomputable section
set_option maxHeartbeats 0
set_option maxRecDepth 100000

theorem numeric_average_rule_of_nonempty {count : Nat} (nodes : Fin count → SupportNode)
    (i : Fin count) (children : Fin (2 ^ (nodes i).dimension - 1) → Fin count)
    (earlier : ∀ m, (children m).val < i.val)
    (covers : ∀ m, Nonempty (ChildCover (nodes i) (nodes (children m))
      (positiveCovector (nodes i).dimension m)))
    (hb : (2 ^ (nodes i).dimension - 2) * ((nodes i).bound - 1) <
      ∑ m, (nodes (children m)).bound) : NodeRule nodes i :=
  numeric_average_rule nodes i children earlier (fun m => Classical.choice (covers m)) hb

theorem numeric_injectivity_rule_of_nonempty {count : Nat} (nodes : Fin count → SupportNode)
    (i : Fin count) (point : Coordinates (nodes i).dimension)
    (point_nonzero : combination (nodes i).basis point ≠ 0)
    (positive_bound : 0 < (nodes i).bound)
    (children : Fin (2 ^ (nodes i).dimension - 1) → Fin count)
    (earlier : ∀ m, dot (positiveCovector (nodes i).dimension m).val point = 1 →
      (children m).val < i.val)
    (covers : ∀ m, dot (positiveCovector (nodes i).dimension m).val point = 1 →
      Nonempty (ChildCover (nodes i) (nodes (children m))
        (positiveCovector (nodes i).dimension m)))
    (hb : ∀ m, dot (positiveCovector (nodes i).dimension m).val point = 1 →
      (nodes i).bound - 1 ≤ (nodes (children m)).bound) : NodeRule nodes i :=
  numeric_injectivity_rule nodes i point point_nonzero positive_bound children earlier
    (fun m h => Classical.choice (covers m h)) hb

#print axioms numeric_average_rule_of_nonempty
#print axioms numeric_injectivity_rule_of_nonempty
end
end TanukiT72.InternalRank16
