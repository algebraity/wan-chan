import T_7_2.rank_16_lower_bound.NumericMaps
import T_7_2.rank_16_lower_bound.Covectors
import T_7_2.rank_16_lower_bound.Induction

open scoped BigOperators
namespace TanukiT72.InternalRank16
noncomputable section
set_option maxHeartbeats 0
set_option maxRecDepth 100000

def decodedNode (a : InternalRank16Data.RawSupportNode) : SupportNode :=
  ⟨a.dimension, fun i => Contraction.mask (a.basis.getD i.val 0), a.bound⟩
def clippedCoordinates (n word : Nat) : Coordinates n :=
  coordinateMask ⟨word % 2 ^ n, Nat.mod_lt _ (Nat.two_pow_pos n)⟩

def EdgeEquations (parent child : SupportNode) (a : InternalRank16Data.RawIsotopy)
    (m : Fin (2 ^ parent.dimension - 1)) (words : Array Nat) : Prop :=
  ∀ j : Fin child.dimension,
    dot (positiveCovector parent.dimension m).val
      (clippedCoordinates parent.dimension (words.getD j.val 0)) = 0 ∧
    (arrayMatrix a.firstColumns).mulVec (child.basis j) =
      combination parent.basis (clippedCoordinates parent.dimension (words.getD j.val 0))

def coverOfEquations (parent child : SupportNode) (a : InternalRank16Data.RawIsotopy)
    (m : Fin (2 ^ parent.dimension - 1)) (words : Array Nat)
    (ha : IsotopyPreserved a) (he : EdgeEquations parent child a m words) :
    ChildCover parent child (positiveCovector parent.dimension m) where
  first := arrayMatrix a.firstColumns
  second := arrayMatrix a.secondColumns
  output := arrayMatrix a.outputColumns
  tensor_preserved := ha
  coordinates j := clippedCoordinates parent.dimension (words.getD j.val 0)
  coordinates_in_kernel j := (he j).1
  image_equation j := (he j).2

theorem numeric_average_rule {count : Nat} (nodes : Fin count → SupportNode) (i : Fin count)
    (children : Fin (2 ^ (nodes i).dimension - 1) → Fin count)
    (earlier : ∀ m, (children m).val < i.val)
    (covers : ∀ m, ChildCover (nodes i) (nodes (children m))
      (positiveCovector (nodes i).dimension m))
    (hb : (2 ^ (nodes i).dimension - 2) * ((nodes i).bound - 1) <
      ∑ m, (nodes (children m)).bound) : NodeRule nodes i := by
  let e := covectorEquiv (nodes i).dimension
  refine NodeRule.average (fun h => children (e.symm h))
    (fun h => earlier (e.symm h)) ?_ ?_
  · intro h
    have hh : positiveCovector (nodes i).dimension (e.symm h) = h := e.apply_symm_apply h
    have hc := covers (e.symm h)
    rw [hh] at hc
    exact hc
  · change (2 ^ (nodes i).dimension - 2) * ((nodes i).bound - 1) <
      ∑ h, (nodes (children ((covectorEquiv (nodes i).dimension).symm h))).bound
    rw [positive_covector_sum (nodes i).dimension (fun m => (nodes (children m)).bound)]
    exact hb

theorem numeric_injectivity_rule {count : Nat} (nodes : Fin count → SupportNode) (i : Fin count)
    (point : Coordinates (nodes i).dimension)
    (point_nonzero : combination (nodes i).basis point ≠ 0)
    (positive_bound : 0 < (nodes i).bound)
    (children : Fin (2 ^ (nodes i).dimension - 1) → Fin count)
    (earlier : ∀ m, dot (positiveCovector (nodes i).dimension m).val point = 1 →
      (children m).val < i.val)
    (covers : ∀ m, dot (positiveCovector (nodes i).dimension m).val point = 1 →
      ChildCover (nodes i) (nodes (children m)) (positiveCovector (nodes i).dimension m))
    (hb : ∀ m, dot (positiveCovector (nodes i).dimension m).val point = 1 →
      (nodes i).bound - 1 ≤ (nodes (children m)).bound) : NodeRule nodes i := by
  let e := covectorEquiv (nodes i).dimension
  have matchCovector (h : NonzeroCoordinates (nodes i).dimension) :
      positiveCovector (nodes i).dimension (e.symm h) = h := e.apply_symm_apply h
  refine NodeRule.injectivity point point_nonzero positive_bound
    (fun h => children (e.symm h.val)) ?_ ?_ ?_
  · intro h
    exact earlier (e.symm h.val) (by rw [matchCovector]; exact h.property)
  · intro h
    have hh := matchCovector h.val
    have hc := covers (e.symm h.val) (by rw [hh]; exact h.property)
    rwa [hh] at hc
  · intro h
    exact hb (e.symm h.val) (by rw [matchCovector]; exact h.property)

#print axioms coverOfEquations
#print axioms numeric_average_rule
#print axioms numeric_injectivity_rule
end
end TanukiT72.InternalRank16
