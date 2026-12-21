import T_7_2.rank_16_lower_bound.Injectivity

open scoped BigOperators
namespace TanukiT72.InternalRank16
noncomputable section
set_option maxHeartbeats 0
set_option maxRecDepth 100000

structure SupportNode where
  dimension : Nat
  basis : Fin dimension → Vec
  bound : Nat

def Proven (node : SupportNode) : Prop :=
  ∀ (r : Nat) (u v w : Fin r → Vec), coefficientExact u v w → node.bound ≤ basisSupport node.basis u

structure ChildCover (parent child : SupportNode) (h : NonzeroCoordinates parent.dimension) where
  first : Matrix (Fin 7) (Fin 7) F2
  second : Matrix (Fin 7) (Fin 7) F2
  output : Matrix (Fin 7) (Fin 7) F2
  tensor_preserved : ∀ i j k : Fin 7,
    (∑ p : Fin 7, ∑ q : Fin 7, ∑ o : Fin 7,
      first p i * second q j * output k o * tensor p q o) = tensor i j k
  coordinates : Fin child.dimension → Coordinates parent.dimension
  coordinates_in_kernel : ∀ j, dot h.val (coordinates j) = 0
  image_equation : ∀ j, first.mulVec (child.basis j) = combination parent.basis (coordinates j)

theorem child_lower {r : Nat} {parent child : SupportNode}
    {h : NonzeroCoordinates parent.dimension} (cover : ChildCover parent child h)
    (hp : Proven child) (u v w : Fin r → Vec) (he : coefficientExact u v w) :
    child.bound ≤ hyperplaneSupport (fun s => formCoordinates parent.basis (u s)) h := by
  have ht := transport_exact cover.first cover.second cover.output cover.tensor_preserved u v w he
  have hl := hp r _ _ _ ht
  exact hl.trans (edge_support_bound parent.basis child.basis cover.first h cover.coordinates
    cover.coordinates_in_kernel cover.image_equation u)

inductive NodeRule {count : Nat} (nodes : Fin count → SupportNode) (i : Fin count) : Prop where
  | leaf (hp : Proven (nodes i))
  | average
      (children : NonzeroCoordinates (nodes i).dimension → Fin count)
      (earlier : ∀ h, (children h).val < i.val)
      (covers : ∀ h, ChildCover (nodes i) (nodes (children h)) h)
      (bound_check : (2 ^ (nodes i).dimension - 2) * ((nodes i).bound - 1) <
        ∑ h, (nodes (children h)).bound)
  | injectivity
      (point : Coordinates (nodes i).dimension)
      (point_nonzero : combination (nodes i).basis point ≠ 0)
      (positive_bound : 0 < (nodes i).bound)
      (children : {h : NonzeroCoordinates (nodes i).dimension // dot h.val point = 1} → Fin count)
      (earlier : ∀ h, (children h).val < i.val)
      (covers : ∀ h, ChildCover (nodes i) (nodes (children h)) h.val)
      (bound_check : ∀ h, (nodes i).bound - 1 ≤ (nodes (children h)).bound)

theorem all_nodes_proven {count : Nat} (nodes : Fin count → SupportNode)
    (rules : ∀ i, NodeRule nodes i) : ∀ i, Proven (nodes i) := by
  have hall : ∀ k : Nat, ∀ hk : k < count, Proven (nodes ⟨k, hk⟩) := by
    intro k
    induction k using Nat.strong_induction_on with
    | h k ih =>
      intro hk
      cases rules ⟨k, hk⟩ with
      | leaf hp => exact hp
      | average children earlier covers bound_check =>
        intro r u v w he
        have hl : ∀ h, (nodes (children h)).bound ≤
            hyperplaneSupport (fun s => formCoordinates (nodes ⟨k, hk⟩).basis (u s)) h := by
          intro h
          exact child_lower (covers h) (ih (children h).val (earlier h) (children h).isLt) u v w he
        exact hyperplane_average _ (fun h => (nodes (children h)).bound) hl bound_check
      | injectivity point point_nonzero positive_bound children earlier covers bound_check =>
        intro r u v w he
        have hl : ∀ h : NonzeroCoordinates (nodes ⟨k, hk⟩).dimension, dot h.val point = 1 →
            (nodes ⟨k, hk⟩).bound - 1 ≤
              hyperplaneSupport (fun s => formCoordinates (nodes ⟨k, hk⟩).basis (u s)) h := by
          intro h hh
          let key : {h : NonzeroCoordinates (nodes ⟨k, hk⟩).dimension // dot h.val point = 1} := ⟨h, hh⟩
          exact (bound_check key).trans (child_lower (covers key)
            (ih (children key).val (earlier key) (children key).isLt) u v w he)
        have hs := injectivity_rule (nodes ⟨k, hk⟩).basis u v w he point point_nonzero hl
        have hb : (nodes ⟨k, hk⟩).bound - 1 + 1 = (nodes ⟨k, hk⟩).bound := by omega
        rwa [hb] at hs
  intro i
  exact hall i.val i.isLt

theorem support_le_length {r n : Nat} (B : Fin n → Vec) (u : Fin r → Vec) :
    basisSupport B u ≤ r := by
  exact (Fintype.card_le_of_injective
    (fun s : {s : Fin r // formCoordinates B (u s) ≠ 0} => s.val) Subtype.val_injective).trans
      (le_of_eq (Fintype.card_fin r))

#print axioms child_lower
#print axioms all_nodes_proven
#print axioms support_le_length
end
end TanukiT72.InternalRank16
