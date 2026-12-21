import sl3_F_2.alternating_three_rank5_F2.Main

namespace Sl3Rank.DoubleTen
open Matrix Finset Bits
set_option maxHeartbeats 3200000
set_option maxRecDepth 100000

abbrev T4 := Tensor3 (Fin 4) (Fin 4) (Fin 4)

def flatten (T : T4) : Matrix (Fin 4) (Fin 16) F2 :=
  fun i p => T i (Fin.ofNat 4 (p.val/4)) (Fin.ofNat 4 (p.val%4))

/-- Every ordinary r-term decomposition has every mode flattening rank<=r. -/
theorem flatten_eval_rank_le {r : ℕ} (D : Decomp (Fin 4) (Fin 4) (Fin 4) r) :
    (flatten D.eval).rank≤r := by
  let A : Matrix (Fin 4) (Fin r) F2 := fun i t => D.a t i
  let B : Matrix (Fin r) (Fin 16) F2 := fun t p =>
    D.b t (Fin.ofNat 4 (p.val/4))*D.c t (Fin.ofNat 4 (p.val%4))
  have he : flatten D.eval=A*B := by
    ext i p
    simp only [flatten,Decomp.eval,Matrix.mul_apply,A,B]
    apply sum_congr rfl
    intro t _
    ring
  rw [he]
  exact (Matrix.rank_mul_le_left A B).trans (by simpa using Matrix.rank_le_card_width A)

def permute (T : T4) (m : Fin 3) : T4 :=
  if m.val=0 then T else if m.val=1 then T.swap12 else T.swap23.swap12

def permuteD {r : ℕ} (D : Decomp (Fin 4) (Fin 4) (Fin 4) r) (m : Fin 3) :
    Decomp (Fin 4) (Fin 4) (Fin 4) r :=
  if m.val=0 then D else if m.val=1 then D.swap12 else D.swap23.swap12

theorem permuteD_eval {r : ℕ} (D : Decomp (Fin 4) (Fin 4) (Fin 4) r) (m : Fin 3) :
    (permuteD D m).eval=permute D.eval m := by
  fin_cases m <;> simp [permuteD,permute,Decomp.eval_swap12,Decomp.eval_swap23]

end Sl3Rank.DoubleTen
#print axioms Sl3Rank.DoubleTen.flatten_eval_rank_le
