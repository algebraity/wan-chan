import sl3_F_2.multiset_floor_chain.CoverDual
import sl3_F_2.terminal_fano_identity.Main

namespace Sl3Rank.Sl3
open Finset Matrix Bits
set_option maxHeartbeats 4000000
set_option maxRecDepth 100000

def uMatrixRows : List (List ℕ) := [[1,0,1,0,1,0,1],[0,1,1,0,0,1,1],[1,1,0,0,1,1,0],[0,0,0,1,1,1,1],[1,0,1,1,0,1,0],[0,1,1,1,1,0,0],[1,1,0,1,0,0,1],[1,1,1,0,1,1,1],[1,0,1,1,1,1,1],[1,1,1,1,1,0,1],[0,1,1,1,1,1,1],[1,1,1,1,0,1,1],[1,1,0,1,1,1,1],[1,1,1,1,1,1,0]]
def uMatrix (i : Fin 14) (j : Fin 7) : ℕ := (uMatrixRows.getD i []).getD j 0

def binaryPattern (a b c : F2) (p : ℕ) : Prop :=
  a = bitF p 0 ∧ b = bitF p 1 ∧ c = bitF p 2

def uPredicate (a b c : F2) (i : Fin 14) : Bool :=
  ([decide (a = 1),decide (b = 1),decide (a+b = 1),decide (c = 1),decide (a+c = 1),
    decide (b+c = 1),decide (a+b+c = 1),decide (a ≠ 0 ∨ b ≠ 0),decide (a ≠ 0 ∨ c ≠ 0),
    decide (a ≠ 0 ∨ b+c ≠ 0),decide (b ≠ 0 ∨ c ≠ 0),decide (b ≠ 0 ∨ a+c ≠ 0),
    decide (a+b ≠ 0 ∨ c ≠ 0),decide (a+b ≠ 0 ∨ a+c ≠ 0)] : List Bool).getD i false

instance (a b c : F2) (p : ℕ) : Decidable (binaryPattern a b c p) := by
  unfold binaryPattern; infer_instance

set_option maxRecDepth 100000 in
set_option maxHeartbeats 4000000 in
theorem u_row_identity (a b c : F2) (i : Fin 14) :
    (if uPredicate a b c i = true then 1 else 0) =
      ∑ j : Fin 7, uMatrix i j * (if binaryPattern a b c (j+1) then 1 else 0) := by
  fin_cases i <;> rcases F2.eq_zero_or_eq_one a with rfl | rfl <;>
    rcases F2.eq_zero_or_eq_one b with rfl | rfl <;>
    rcases F2.eq_zero_or_eq_one c with rfl | rfl <;> decide +kernel

theorem u_live_identity (a b c : F2) :
    (if a ≠ 0 ∨ b ≠ 0 ∨ c ≠ 0 then 1 else 0) =
      ∑ j : Fin 7, if binaryPattern a b c (j+1) then 1 else 0 := by
  rcases F2.eq_zero_or_eq_one a with rfl | rfl <;>
    rcases F2.eq_zero_or_eq_one b with rfl | rfl <;>
    rcases F2.eq_zero_or_eq_one c with rfl | rfl <;> decide +kernel

def uCount {r : ℕ} (f : Fin r → Fin 8 → F2) (x y z : Fin 8 → F2) (j : Fin 7) : ℕ :=
  (univ.filter fun t => binaryPattern (f t ⬝ᵥ x) (f t ⬝ᵥ y) (f t ⬝ᵥ z) (j+1)).card

def uMeasure {r : ℕ} (f : Fin r → Fin 8 → F2) (x y z : Fin 8 → F2) (i : Fin 14) : ℕ :=
  (univ.filter fun t => uPredicate (f t ⬝ᵥ x) (f t ⬝ᵥ y) (f t ⬝ᵥ z) i = true).card

theorem uMeasure_eq {r : ℕ} (f : Fin r → Fin 8 → F2) (x y z : Fin 8 → F2) (i : Fin 14) :
    uMeasure f x y z i = ∑ j, uMatrix i j * uCount f x y z j := by
  unfold uMeasure uCount
  simp only [card_filter,mul_sum]
  rw [sum_comm]
  exact sum_congr rfl fun t _ => u_row_identity _ _ _ _

theorem uCount_sum {r : ℕ} (f : Fin r → Fin 8 → F2) (x y z : Fin 8 → F2) :
    ∑ j, uCount f x y z j = live3F f x y z := by
  unfold uCount live3F
  simp only [card_filter]
  rw [sum_comm]
  exact sum_congr rfl fun t _ => (u_live_identity _ _ _).symm

def uActualRows {r : ℕ} (f : Fin r → Fin 8 → F2) (x y z : Fin 8 → F2) : List ℕ :=
  [wtF f x,wtF f y,wtF f (x+y),wtF f z,wtF f (x+z),wtF f (y+z),wtF f (x+y+z),
   liveF f x y,liveF f x z,liveF f x (y+z),liveF f y z,
   liveF f y (x+z),liveF f (x+y) z,liveF f (x+y) (x+z)]

theorem uMeasure_actualRows {r : ℕ} (f : Fin r → Fin 8 → F2)
    (x y z : Fin 8 → F2) (i : Fin 14) :
    uMeasure f x y z i = (uActualRows f x y z).getD i 0 := by
  unfold uMeasure uActualRows wtF liveF
  fin_cases i
  all_goals simp only [List.getD_cons_zero,List.getD_cons_succ]
  all_goals congr 1
  all_goals ext t
  all_goals simp [uPredicate,dotProduct_add]

/-- Fourteen actual point and plane bounds imply the certified3D live bound,
using actual nonnegative multiplicities, including zero/repeated restrictions. -/
theorem uCover_actual {r : ℕ} (f : Fin r → Fin 8 → F2) (x y z : Fin 8 → F2)
    (b lam : Fin 14 → ℤ) (den : ℤ) (bound : ℕ)
    (hden : 0 < den) (hlam : ∀ i, 0 ≤ lam i)
    (hcoeff : ∀ j, ∑ i, lam i * (uMatrix i j : ℤ) ≤ den)
    (hrhs : den * ((bound : ℤ) - 1) < ∑ i, lam i * b i)
    (hrows : ∀ i, b i ≤ (uMeasure f x y z i : ℤ)) :
    bound ≤ live3F f x y z := by
  have h := covering_dual_lower_bound (fun i j => (uMatrix i j : ℤ)) b lam den bound
    (uCount f x y z) hden hlam hcoeff hrhs (fun i => by
      have hi := hrows i
      rw [uMeasure_eq] at hi
      simpa only [Nat.cast_sum,Nat.cast_mul] using hi)
  rwa [uCount_sum] at h

end Sl3Rank.Sl3
#print axioms Sl3Rank.Sl3.uCover_actual
