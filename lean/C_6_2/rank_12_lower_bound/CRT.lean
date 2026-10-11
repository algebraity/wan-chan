import C_6_2.local_hyperplane_rank_8_direct.Native
import Mathlib.Tactic

open scoped BigOperators

namespace TanukiC62.DualNumbers
open LocalGeneric

noncomputable section
set_option maxHeartbeats 0
set_option maxRecDepth 10000

abbrev V2 := Vector 2

def mask (m : Nat) : V2 := fun i => if m.testBit i.val then 1 else 0

def columns : List (List Nat) := [[1,2],[2,0]]
def dTensor : Tensor 2 2 2 := fun i j k =>
  if (((columns[i.val]?).getD [])[j.val]?).getD 0 |>.testBit k.val then 1 else 0

theorem unit_one : matrix dTensor (mask 1) * matrix dTensor (mask 1) = 1 := by decide

theorem unit_three : matrix dTensor (mask 3) * matrix dTensor (mask 3) = 1 := by decide

def nilRows (_ : Fin 1) : Fin 2 := 1

def nilCols (_ : Fin 1) : Fin 2 := 0

theorem nil_minor :
    (matrix dTensor (mask 2)).submatrix nilRows nilCols *
      (1 : Matrix (Fin 1) (Fin 1) F2) = 1 := by decide

theorem rank_one : 2 ≤ (matrix dTensor (mask 1)).rank := by
  have h := Matrix.rank_mul_le_left (matrix dTensor (mask 1)) (matrix dTensor (mask 1))
  rw [unit_one] at h
  simpa using h

theorem rank_three : 2 ≤ (matrix dTensor (mask 3)).rank := by
  have h := Matrix.rank_mul_le_left (matrix dTensor (mask 3)) (matrix dTensor (mask 3))
  rw [unit_three] at h
  simpa using h

theorem rank_nil : 1 ≤ (matrix dTensor (mask 2)).rank :=
  minor_lower _ nilRows nilCols _ nil_minor

def indicator (u a : V2) : Nat := if evaluate u a = 1 then 1 else 0

theorem indicator_sum : ∀ u : V2,
    indicator u (mask 1) + indicator u (mask 2) + indicator u (mask 3) ≤ 2 := by decide

theorem card_as_sum {r : Nat} (p : Fin r → Prop) [DecidablePred p] :
    Fintype.card {s : Fin r // p s} = ∑ s : Fin r, if p s then 1 else 0 := by
  rw [Fintype.card_subtype, Finset.card_eq_sum_ones, Finset.sum_filter]

/-- Ordinary multiplication in F2 dual numbers requires at least three terms. -/
theorem formula_length_at_least_three {r : Nat} (u v w : Fin r → V2)
    (h : Exact dTensor u v w) : 3 ≤ r := by
  have h1 := rank_one.trans (active_rank_bound dTensor u v w h (mask 1))
  have h2 := rank_nil.trans (active_rank_bound dTensor u v w h (mask 2))
  have h3 := rank_three.trans (active_rank_bound dTensor u v w h (mask 3))
  simp only [card_as_sum] at h1 h2 h3
  change 2 ≤ ∑ s, indicator (u s) (mask 1) at h1
  change 1 ≤ ∑ s, indicator (u s) (mask 2) at h2
  change 2 ≤ ∑ s, indicator (u s) (mask 3) at h3
  have hsum :
      (∑ s, indicator (u s) (mask 1)) +
      (∑ s, indicator (u s) (mask 2)) +
      (∑ s, indicator (u s) (mask 3)) ≤ 2*r := by
    rw [← Finset.sum_add_distrib, ← Finset.sum_add_distrib]
    calc
      _ ≤ ∑ _s : Fin r, 2 := Finset.sum_le_sum (fun s _ => indicator_sum (u s))
      _ = _ := by simp [Nat.mul_comm]
  omega

#print axioms formula_length_at_least_three
end
end TanukiC62.DualNumbers

namespace TanukiC62.CRTCoordinates
open LocalGeneric

noncomputable section
set_option maxHeartbeats 0
set_option maxRecDepth 100000
set_option synthInstance.maxSize 100000

abbrev V6 := Vector 6

def forwardRows : List Nat := [63,42,45,54,10,40]
def inverseColumns : List Nat := [21,63,20,5,45,27]

def C : Matrix (Fin 6) (Fin 6) F2 := fun i j =>
  if ((forwardRows[i.val]?).getD 0).testBit j.val then 1 else 0

def D : Matrix (Fin 6) (Fin 6) F2 := fun i j =>
  if ((inverseColumns[j.val]?).getD 0).testBit i.val then 1 else 0

theorem C_mul_D : C * D = 1 := by decide

theorem D_mul_C : D * C = 1 := by decide

def forward (v : V6) : V6 := C.mulVec v

def inverse (v : V6) : V6 := D.mulVec v

theorem forward_inverse (v : V6) : forward (inverse v) = v := by
  change C.mulVec (D.mulVec v) = v
  rw [Matrix.mulVec_mulVec, C_mul_D, Matrix.one_mulVec]

theorem inverse_forward (v : V6) : inverse (forward v) = v := by
  change D.mulVec (C.mulVec v) = v
  rw [Matrix.mulVec_mulVec, D_mul_C, Matrix.one_mulVec]

def blockColumns : List (List Nat) :=
  [[1,2,0,0,0,0], [2,0,0,0,0,0], [0,0,4,8,16,32],
   [0,0,8,12,32,48], [0,0,16,32,0,0], [0,0,32,48,0,0]]

def blockTensor : Tensor 6 6 6 := fun i j k =>
  if (((blockColumns[i.val]?).getD [])[j.val]?).getD 0 |>.testBit k.val then 1 else 0

-- This is the exact coefficient identity for Φ(ab)=Φ(a)Φ(b) on basis pairs.
theorem forward_coefficients : ∀ i j k : Fin 6,
    (∑ t : Fin 6, C k t * tensor i j t) =
    ∑ p : Fin 6, ∑ q : Fin 6, C p i * C q j * blockTensor p q k := by decide

-- This is the inverse-coordinate version needed to transport a decomposition.
theorem inverse_coefficients : ∀ i j k : Fin 6,
    (∑ p : Fin 6, ∑ q : Fin 6, ∑ o : Fin 6,
      D p i * D q j * C k o * tensor p q o) = blockTensor i j k := by decide

def firstIndex (i : Fin 2) : Fin 6 := ⟨i.val, Nat.lt_trans i.isLt (by decide)⟩

def secondIndex (i : Fin 4) : Fin 6 := ⟨i.val+2, by omega⟩

theorem first_block : ∀ i j k : Fin 2,
    blockTensor (firstIndex i) (firstIndex j) (firstIndex k) = DualNumbers.dTensor i j k := by decide

theorem second_block : ∀ i j k : Fin 4,
    blockTensor (secondIndex i) (secondIndex j) (secondIndex k) = LocalB.bTensor i j k := by decide

#print axioms C_mul_D
#print axioms inverse_coefficients
#print axioms forward_inverse
end
end TanukiC62.CRTCoordinates
