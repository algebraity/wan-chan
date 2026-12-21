import sl3_F_2.plane65_radical_defect19.FiniteSum
import Sl3Rank.Pencil

namespace Sl3Rank
open Matrix Finset
set_option maxHeartbeats 800000

def binaryPairMatrix (u v : Fin 2 → F2) : Matrix (Fin 2) (Fin 2) F2 :=
  fun i j => if j=0 then u i else v i

theorem binary_distinct_pair_det (u v : Fin 2 → F2) (hu : u≠0) (hv : v≠0) (hne : u≠v) :
    u 0*v 1-v 0*u 1≠0 := by
  revert hu hv hne
  exact (by decide +kernel : ∀ (u v : Fin 2 → F2),u≠0 → v≠0 → u≠v → u 0*v 1-v 0*u 1≠0) u v

/-- A binary rank-one two-row matrix has one common nonzero column. -/
theorem binary_rank_one_columns_equal {t : Type*} [Fintype t]
    (B : Matrix (Fin 2) t F2) (hrank : B.rank≤1) (s q : t)
    (hs : (fun i => B i s)≠0) (hq : (fun i => B i q)≠0) :
    (fun i => B i s)=(fun i => B i q) := by
  classical
  by_contra hne
  let P := binaryPairMatrix (fun i => B i s) (fun i => B i q)
  have hd : P.det≠0 := by
    rw [Matrix.det_fin_two]
    exact binary_distinct_pair_det _ _ hs hq hne
  have hp : P.rank=2 := by simpa only [Fintype.card_fin] using Matrix.rank_of_det_ne_zero hd
  have hsub : P.rank≤B.rank := Matrix.rank_submatrix_le B id (fun i : Fin 2 => if i=0 then s else q)
  omega

def binaryPointEval (u : Fin 2 → F2) (i : Fin 3) : F2 :=
  if i=0 then u 0 else if i=1 then u 1 else u 0+u 1

theorem binary_shared_support (u v : Fin 2 → F2) (hu : u≠0) (hv : v≠0) :
    ∃ i : Fin 3,binaryPointEval u i=1 ∧ binaryPointEval v i=1 := by
  revert hu hv
  exact (by decide +kernel : ∀ (u v : Fin 2 → F2),u≠0 → v≠0 →
    ∃ i : Fin 3,binaryPointEval u i=1 ∧ binaryPointEval v i=1) u v

theorem binary_kernel_point (u : Fin 2 → F2) : ∃ i : Fin 3,binaryPointEval u i=0 := by
  exact (by decide +kernel : ∀ u : Fin 2 → F2,∃ i : Fin 3,binaryPointEval u i=0) u

theorem binary_outer_nonzero (u v : Fin 2 → F2) (hu : u≠0) (hv : v≠0) :
    vecMulVec u v≠0 := by
  revert hu hv
  exact (by decide +kernel : ∀ (u v : Fin 2 → F2),u≠0 → v≠0 →vecMulVec u v≠0) u v

theorem binary_five_outer_nonzero (u v : Fin 2 → F2) (hu : u≠0) (hv : v≠0) :
    (∑ _ : Fin 5,vecMulVec u v)≠0 := by
  revert hu hv
  exact (by decide +kernel : ∀ (u v : Fin 2 → F2),u≠0 → v≠0 →
    (∑ _ : Fin 5,vecMulVec u v)≠0) u v

theorem matrix_rank_positive_column {n t : Type*} [Fintype n] [Fintype t] [DecidableEq t]
    (B : Matrix n t F2) (s : t) (hs : (fun i => B i s)≠0) : 1≤B.rank := by
  by_contra hn
  have hzero : Module.finrank F2 (LinearMap.range B.mulVecLin)=0 := by
    change B.rank=0
    omega
  have hrange := Submodule.finrank_eq_zero.1 hzero
  have hlin : B.mulVecLin=0 := LinearMap.range_eq_bot.1 hrange
  have hc : B.mulVecLin (Pi.single s 1)=(fun i => B i s) := by
    ext i
    simp [Matrix.mulVecLin_apply,Matrix.mulVec,dotProduct,Pi.single_apply]
  have hh := congrArg (fun f : (t → F2) →ₗ[F2] (n → F2) => f (Pi.single s 1)) hlin
  rw [hc] at hh
  exact hs hh

theorem binary_five_rank_one_product_nonzero
    (B C : Matrix (Fin 2) (Fin 5) F2) (hB : B.rank≤1) (hC : C.rank≤1)
    (hBn : ∀ s,(fun i => B i s)≠0) (hCn : ∀ s,(fun i => C i s)≠0) : B*Cᵀ≠0 := by
  have hb : ∀ s,(fun i => B i s)=(fun i => B i 0) :=
    fun s => binary_rank_one_columns_equal B hB s 0 (hBn s) (hBn 0)
  have hc : ∀ s,(fun i => C i s)=(fun i => C i 0) :=
    fun s => binary_rank_one_columns_equal C hC s 0 (hCn s) (hCn 0)
  have hp : B*Cᵀ=∑ _ : Fin 5,vecMulVec (fun i => B i 0) (fun i => C i 0) := by
    ext i j
    simp only [Matrix.mul_apply,Matrix.transpose_apply,Matrix.sum_apply,Matrix.vecMulVec_apply]
    apply sum_congr rfl
    intro s _
    rw [congrFun (hb s) i,congrFun (hc s) j]
  rw [hp]
  exact binary_five_outer_nonzero _ _ (hBn 0) (hCn 0)

/-- Five terms whose two restricted factor families are all nonzero cannot
have two-sided radical annihilation and matrix rank at least3. -/
theorem five_nonzero_radical_columns_impossible {n : Type*} [Fintype n] [DecidableEq n]
    (B C : Matrix n (Fin 5) F2) (L : Matrix (Fin 2) n F2)
    (hleft : L*(B*Cᵀ)=0) (hright : (B*Cᵀ)*Lᵀ=0)
    (hB : ∀ s,(fun i => (L*B) i s)≠0) (hC : ∀ s,(fun i => (L*C) i s)≠0)
    (hN : 3≤(B*Cᵀ).rank) : False := by
  have hdef := matrix_radical_defect B C L hleft hright
  simp only [Fintype.card_fin] at hdef
  have hb := matrix_rank_positive_column (L*B) 0 (hB 0)
  have hc := matrix_rank_positive_column (L*C) 0 (hC 0)
  have hrB : (L*B).rank≤1 := by omega
  have hrC : (L*C).rank≤1 := by omega
  have hp : (L*B)*(L*C)ᵀ=0 := by
    rw [Matrix.transpose_mul,Matrix.mul_assoc,← Matrix.mul_assoc B Cᵀ Lᵀ,hright,Matrix.mul_zero]
  exact binary_five_rank_one_product_nonzero (L*B) (L*C) hrB hrC hB hC hp

end Sl3Rank
#print axioms Sl3Rank.binary_rank_one_columns_equal
#print axioms Sl3Rank.binary_shared_support
#print axioms Sl3Rank.binary_five_outer_nonzero
#print axioms Sl3Rank.five_nonzero_radical_columns_impossible
