import T_7_2.encoding_semantics.Gates
import Mathlib.Data.List.OfFn
import Mathlib.Tactic

namespace TanukiT72.AlternatingOutputCoupling
set_option maxHeartbeats 0

def EqCNF (a b e : Bool) : Bool :=
  Clause3 a b e && Clause3 a (!b) (!e) &&
  Clause3 (!a) b (!e) && Clause3 (!a) (!b) e

theorem eq_cnf_exact : ∀ a b e : Bool, EqCNF a b e = true ↔ e = decide (a = b) := by decide

def ListAndCNF (xs : List Bool) (out : Bool) : Bool :=
  xs.all (fun b => !out || b) && (out || xs.any (fun b => !b))
def ListOrCNF (xs : List Bool) (out : Bool) : Bool :=
  xs.all (fun b => !b || out) && (!out || xs.any id)

theorem any_not_all (xs : List Bool) : xs.any (fun b => !b) = !(xs.all id) := by
  induction xs with
  | nil => rfl
  | cons b xs ih => cases b <;> simp [ih]

theorem all_not_any (xs : List Bool) : xs.all (fun b => !b) = !(xs.any id) := by
  induction xs with
  | nil => rfl
  | cons b xs ih => cases b <;> simp [ih]

theorem list_and_cnf_exact (xs : List Bool) (out : Bool) :
    ListAndCNF xs out = true ↔ out = xs.all id := by
  cases out <;> simp [ListAndCNF, any_not_all]

theorem list_or_cnf_exact (xs : List Bool) (out : Bool) :
    ListOrCNF xs out = true ↔ out = xs.any id := by
  cases out <;> simp [ListOrCNF, all_not_any]

theorem ofFn_all_true {n : Nat} (f : Fin n → Bool) :
    (List.ofFn f).all id = true ↔ ∀ i : Fin n, f i = true := by
  rw [List.all_eq_true]
  constructor
  · intro h i
    exact h (f i) (List.mem_ofFn.mpr ⟨i,rfl⟩)
  · intro h b hb
    obtain ⟨i,rfl⟩ := List.mem_ofFn.mp hb
    exact h i

theorem ofFn_any_true {n : Nat} (f : Fin n → Bool) :
    (List.ofFn f).any id = true ↔ ∃ i : Fin n, f i = true := by
  rw [List.any_eq_true]
  constructor
  · rintro ⟨b,hb,ht⟩
    obtain ⟨i,rfl⟩ := List.mem_ofFn.mp hb
    exact ⟨i,ht⟩
  · rintro ⟨i,hi⟩
    exact ⟨f i,List.mem_ofFn.mpr ⟨i,rfl⟩,hi⟩

#print axioms eq_cnf_exact
#print axioms list_and_cnf_exact
#print axioms list_or_cnf_exact
#print axioms ofFn_all_true
#print axioms ofFn_any_true
end TanukiT72.AlternatingOutputCoupling
