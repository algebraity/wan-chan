import C_6_2.local_hyperplane_rank_8_direct.Generic
import Mathlib.Tactic

open scoped BigOperators

namespace TanukiC62.LocalB

open LocalGeneric

noncomputable section
set_option maxHeartbeats 0
set_option maxRecDepth 100000

abbrev V2 := Vector 2
abbrev V3 := Vector 3
abbrev V4 := Vector 4

def mask {n : Nat} (m : Nat) : Vector n := fun i => if m.testBit i.val then 1 else 0

def bColumns : List (List Nat) := [[1,2,4,8],[2,3,8,12],[4,8,0,0],[8,12,0,0]]

def bTensor : Tensor 4 4 4 := fun i j k =>
  if (((bColumns[i.val]?).getD [])[j.val]?).getD 0 |>.testBit k.val then 1 else 0

def hIndex (i : Fin 3) : Fin 4 :=
  ⟨([0,1,3][i.val]?).getD 0 % 4, Nat.mod_lt _ (by decide)⟩

def hTensor : Tensor 3 4 4 := fun i j k => bTensor (hIndex i) j k

def bMultiply (a b : V4) : V4 := fun k =>
  ∑ i : Fin 4, ∑ j : Fin 4, a i * b j * bTensor i j k

def hRho : Fin 8 → Nat := ![0,4,4,4,2,4,4,4]

def hInverseMasks : List Nat := [0, 1, 3, 2, 0, 9, 15, 6]

def hInverse (a : Fin 8) : Matrix (Fin 4) (Fin 4) F2 :=
  matrix bTensor (mask ((hInverseMasks[a.val]?).getD 0))

theorem h_unit_inverse : ∀ a : Fin 8, a ≠ 0 → a ≠ 4 →
    matrix hTensor (mask a.val) * hInverse a = 1 := by decide

def nilRows (i : Fin 2) : Fin 4 := ⟨i.val+2, by omega⟩
def nilCols (i : Fin 2) : Fin 4 := ⟨i.val, Nat.lt_trans i.isLt (by decide)⟩
def nilInverse : Matrix (Fin 2) (Fin 2) F2 := fun i j =>
  if (([3,1][i.val]?).getD 0).testBit j.val then 1 else 0

theorem h_nil_minor :
    (matrix hTensor (mask 4)).submatrix nilRows nilCols * nilInverse = 1 := by decide

theorem h_rho_units : ∀ a : Fin 8, a ≠ 0 → a ≠ 4 → hRho a = 4 := by decide

/-- All seven nonzero H contractions have their actual-field rank lower bounds. -/
theorem h_rank_lower (a : Fin 8) : hRho a ≤ (matrix hTensor (mask a.val)).rank := by
  by_cases hz : a = 0
  · simp [hz, hRho]
  by_cases hn : a = 4
  · subst a
    have hb := minor_lower (matrix hTensor (mask 4)) nilRows nilCols nilInverse h_nil_minor
    simpa [hRho] using hb
  · have hb := Matrix.rank_mul_le_left (matrix hTensor (mask a.val)) (hInverse a)
    rw [h_unit_inverse a hz hn] at hb
    rw [h_rho_units a hz hn]
    simpa using hb

def units : List Nat := [1, 2, 3, 5, 6, 7, 9, 10, 11, 13, 14, 15]

def unitInverses : List Nat := [1, 3, 2, 5, 11, 14, 9, 15, 6, 13, 7, 10]

def unitMatrix (i : Fin 12) : Matrix (Fin 4) (Fin 4) F2 :=
  matrix bTensor (mask ((units[i.val]?).getD 0))

def unitInverse (i : Fin 12) : Matrix (Fin 4) (Fin 4) F2 :=
  matrix bTensor (mask ((unitInverses[i.val]?).getD 0))

theorem unit_inverse : ∀ i : Fin 12, unitMatrix i * unitInverse i = 1 ∧
    unitInverse i * unitMatrix i = 1 := by decide

def normalizeUnits : List Nat := [1,5,9,13,3,11,15,7,2,14,6,10]

def normalizeMatrix (h : Fin 12) : Matrix (Fin 4) (Fin 4) F2 :=
  matrix bTensor (mask ((normalizeUnits[h.val]?).getD 0))

theorem normalize_covector : ∀ h : Fin 12,
    (normalizeMatrix h).transpose.mulVec (mask (h.val+4)) = (mask 4 : V4) := by decide

/-- Both directions of ordinary coefficient representation use actual field masks. -/
theorem masks4_surjective : ∀ u : V4, ∃ m : Fin 16, mask m.val = u := by decide

theorem masks3_surjective : ∀ u : V3, ∃ m : Fin 8, mask m.val = u := by decide

#print axioms h_rank_lower
#print axioms normalize_covector
#print axioms masks4_surjective

end

end TanukiC62.LocalB
