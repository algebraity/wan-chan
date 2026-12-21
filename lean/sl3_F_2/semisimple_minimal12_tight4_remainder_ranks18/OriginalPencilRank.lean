import sl3_F_2.semisimple_minimal12_tight4_remainder_ranks18.MixedBlockRankThree

namespace Sl3Rank.OriginalPencilRank
open Matrix
set_option maxHeartbeats 2000000

variable {𝕜 : Type*} [Field 𝕜] {m n r k : ℕ}

def horizontal (N : Fin k → Matrix (Fin m) (Fin n) 𝕜) :
    Matrix (Fin m) (Fin k × Fin n) 𝕜 := fun i p => N p.1 i p.2

def vertical (N : Fin k → Matrix (Fin m) (Fin n) 𝕜) :
    Matrix (Fin k × Fin m) (Fin n) 𝕜 := fun p j => N p.1 p.2 j

/-- The whole stacked pencil factors through the same supplied first columns. -/
theorem horizontal_rank_le_original_first
    (a : Matrix (Fin m) (Fin r) 𝕜) (b : Fin r → Fin k → 𝕜)
    (c : Matrix (Fin n) (Fin r) 𝕜) (N : Fin k → Matrix (Fin m) (Fin n) 𝕜)
    (hN : ∀ u i j, N u i j=∑ t : Fin r, a i t*b t u*c j t) :
    (horizontal N).rank≤a.rank := by
  let H : Matrix (Fin r) (Fin k × Fin n) 𝕜 := fun t p => b t p.1*c p.2 t
  have hfactor : horizontal N=a*H := by
    ext i p
    change N p.1 i p.2=∑ t : Fin r, a i t*(b t p.1*c p.2 t)
    simpa only [mul_assoc] using hN p.1 i p.2
  rw [hfactor]
  exact Matrix.rank_mul_le_left _ _

/-- The other full stack factors through the same supplied third columns. -/
theorem vertical_rank_le_original_third
    (a : Matrix (Fin m) (Fin r) 𝕜) (b : Fin r → Fin k → 𝕜)
    (c : Matrix (Fin n) (Fin r) 𝕜) (N : Fin k → Matrix (Fin m) (Fin n) 𝕜)
    (hN : ∀ u i j, N u i j=∑ t : Fin r, a i t*b t u*c j t) :
    (vertical N).rank≤c.rank := by
  let V : Matrix (Fin k × Fin m) (Fin r) 𝕜 := fun p t => a p.2 t*b t p.1
  have hfactor : vertical N=V*cᵀ := by
    ext p j
    exact hN p.1 p.2 j
  rw [hfactor]
  exact (Matrix.rank_mul_le_right _ _).trans_eq (Matrix.rank_transpose c)

/-- Three original kernel rows and the alternating pair floor force exact5/3. -/
theorem original_eight_pair_and_kernel_ranks_exact
    (Z : Matrix (Fin 4) (Fin 8) 𝕜) (P : Matrix (Fin 8) (Fin 9) 𝕜)
    (hzero : Z*P=0) (hpair : 5≤P.rank) (hrows : 3≤Z.rank) :
    P.rank=5 ∧ Z.rank=3 := by
  have h := Matrix.rank_add_rank_le_card_of_mul_eq_zero hzero
  simp only [Fintype.card_fin] at h
  omega

end Sl3Rank.OriginalPencilRank
#print axioms Sl3Rank.OriginalPencilRank.horizontal_rank_le_original_first
#print axioms Sl3Rank.OriginalPencilRank.vertical_rank_le_original_third
#print axioms Sl3Rank.OriginalPencilRank.original_eight_pair_and_kernel_ranks_exact
