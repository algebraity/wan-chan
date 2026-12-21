import sl3_F_2.affine_cap12_query.Points

namespace Sl3Rank.TriangleFreeResidual.AffineCoordinates
open Finset Matrix Bits
set_option maxHeartbeats 3000000
set_option maxRecDepth 100000

def rows : List (List ℕ × List ℕ) := [([1, 2, 4, 8, 16],[1, 2, 4, 8, 16]),([2, 1, 4, 8, 16],[2, 1, 4, 8, 16]),([3, 1, 4, 8, 16],[2, 3, 4, 8, 16]),([4, 1, 2, 8, 16],[2, 4, 1, 8, 16]),([5, 1, 2, 8, 16],[2, 4, 3, 8, 16]),([6, 1, 2, 8, 16],[2, 4, 5, 8, 16]),([7, 1, 2, 8, 16],[2, 4, 7, 8, 16]),([8, 1, 2, 4, 16],[2, 4, 8, 1, 16]),([9, 1, 2, 4, 16],[2, 4, 8, 3, 16]),([10, 1, 2, 4, 16],[2, 4, 8, 5, 16]),([11, 1, 2, 4, 16],[2, 4, 8, 7, 16]),([12, 1, 2, 4, 16],[2, 4, 8, 9, 16]),([13, 1, 2, 4, 16],[2, 4, 8, 11, 16]),([14, 1, 2, 4, 16],[2, 4, 8, 13, 16]),([15, 1, 2, 4, 16],[2, 4, 8, 15, 16]),([16, 1, 2, 4, 8],[2, 4, 8, 16, 1]),([17, 1, 2, 4, 8],[2, 4, 8, 16, 3]),([18, 1, 2, 4, 8],[2, 4, 8, 16, 5]),([19, 1, 2, 4, 8],[2, 4, 8, 16, 7]),([20, 1, 2, 4, 8],[2, 4, 8, 16, 9]),([21, 1, 2, 4, 8],[2, 4, 8, 16, 11]),([22, 1, 2, 4, 8],[2, 4, 8, 16, 13]),([23, 1, 2, 4, 8],[2, 4, 8, 16, 15]),([24, 1, 2, 4, 8],[2, 4, 8, 16, 17]),([25, 1, 2, 4, 8],[2, 4, 8, 16, 19]),([26, 1, 2, 4, 8],[2, 4, 8, 16, 21]),([27, 1, 2, 4, 8],[2, 4, 8, 16, 23]),([28, 1, 2, 4, 8],[2, 4, 8, 16, 25]),([29, 1, 2, 4, 8],[2, 4, 8, 16, 27]),([30, 1, 2, 4, 8],[2, 4, 8, 16, 29]),([31, 1, 2, 4, 8],[2, 4, 8, 16, 31])]

def forward (a : Fin 31) : Matrix (Fin 5) (Fin 5) F2 :=
  fun i j => bitF ((rows.getD a.val ([],[])).1.getD i.val 0) j.val

def inverse (a : Fin 31) : Matrix (Fin 5) (Fin 5) F2 :=
  fun i j => bitF ((rows.getD a.val ([],[])).2.getD i.val 0) j.val

theorem inverse_forward : ∀ a : Fin 31,inverse a*forward a=1 := by decide +kernel

theorem forward_inverse : ∀ a : Fin 31,forward a*inverse a=1 := by decide +kernel

theorem first_row : ∀ (a : Fin 31) (j : Fin 5),forward a 0 j=vec 5 (a.val+1) j := by decide +kernel

theorem first_coordinate (a : Fin 31) (x : Fin 5 → F2) :
    (forward a*ᵥx) 0=vec 5 (a.val+1) ⬝ᵥ x := by
  unfold mulVec dotProduct
  apply sum_congr rfl
  intro j _
  exact congrArg (fun z : F2 => z*x j) (first_row a j)

theorem forward_injective (a : Fin 31) : Function.Injective (fun x : Fin 5 → F2 => forward a*ᵥx) := by
  intro x y he
  have hh := congrArg (fun v => inverse a*ᵥv) he
  rw [Matrix.mulVec_mulVec,Matrix.mulVec_mulVec,inverse_forward,Matrix.one_mulVec,Matrix.one_mulVec] at hh
  exact hh

end Sl3Rank.TriangleFreeResidual.AffineCoordinates
#print axioms Sl3Rank.TriangleFreeResidual.AffineCoordinates.forward_injective
