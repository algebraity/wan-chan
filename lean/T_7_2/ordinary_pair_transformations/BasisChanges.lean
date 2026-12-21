import T_7_2.ordinary_pair_transformations.Compression
import Mathlib.LinearAlgebra.Basis.VectorSpace

open scoped BigOperators
namespace TanukiT72.PairTransformations
noncomputable section
set_option maxHeartbeats 0
set_option maxRecDepth 100000

def twoDet (S : Matrix (Fin 2) (Fin 2) F2) : F2 := S 0 0 * S 1 1 - S 0 1 * S 1 0

def gl2Matrix : Fin 6 → Matrix (Fin 2) (Fin 2) F2 :=
  ![!![1,0;0,1], !![0,1;1,0], !![1,1;0,1], !![1,0;1,1], !![0,1;1,1], !![1,1;1,0]]
def inverseIndex : Fin 6 → Fin 6 := ![0,1,2,3,5,4]

theorem two_det_eq_det (S : Matrix (Fin 2) (Fin 2) F2) : twoDet S = S.det :=
  (Matrix.det_fin_two S).symm

theorem gl2_exhaustive : ∀ S : Matrix (Fin 2) (Fin 2) F2,
    twoDet S ≠ 0 → ∃ n : Fin 6, S = gl2Matrix n := by decide

theorem invertible_two_by_two_classified (S : Matrix (Fin 2) (Fin 2) F2) (h : S.det ≠ 0) :
    ∃ n : Fin 6, S = gl2Matrix n :=
  gl2_exhaustive S (by rw [two_det_eq_det]; exact h)

theorem gl2_inverse_checks : ∀ n : Fin 6,
    gl2Matrix n * gl2Matrix (inverseIndex n) = 1 ∧
    gl2Matrix (inverseIndex n) * gl2Matrix n = 1 := by decide

theorem basis_change_identity
    (B C : Matrix (Fin 7) (Fin 2) F2) (S T : Matrix (Fin 2) (Fin 2) F2) (h : S * T = 1) :
    (B * S) * (C * T.transpose).transpose = B * C.transpose := by
  rw [Matrix.transpose_mul, Matrix.transpose_transpose, ← Matrix.mul_assoc]
  rw [Matrix.mul_assoc B S T, h, Matrix.mul_one]

def columnPairs (B C : Matrix (Fin 7) (Fin 2) F2) : List (Vec × Vec) :=
  [(fun i => B i 0, fun j => C j 0), (fun i => B i 1, fun j => C j 1)]

theorem column_pairs_matrix (B C : Matrix (Fin 7) (Fin 2) F2) :
    pairMatrix (columnPairs B C) = B * C.transpose := by
  ext i j
  simp [pairMatrix, columnPairs, Matrix.mul_apply, Matrix.transpose_apply, Fin.sum_univ_succ]

theorem two_column_basis_change (slot : Slot) (a : Vec)
    (B C : Matrix (Fin 7) (Fin 2) F2) (S T : Matrix (Fin 2) (Fin 2) F2) (h : S * T = 1) :
    Equivalent (fixedGroup slot a (columnPairs B C))
      (fixedGroup slot a (columnPairs (B*S) (C*T.transpose))) := by
  apply fixed_group_preserves
  rw [column_pairs_matrix, column_pairs_matrix, basis_change_identity B C S T h]

theorem two_sided_inverse : ∀ S T : Matrix (Fin 2) (Fin 2) F2,
    S*T = 1 → T*S = 1 := by decide

theorem column_left_inverse (B : Matrix (Fin 7) (Fin 2) F2)
    (hB : LinearIndependent F2 B.col) :
    ∃ L : Matrix (Fin 2) (Fin 7) F2, L*B = 1 := by
  have he : B.mulVecLin = Fintype.linearCombination F2 B.col := by
    apply LinearMap.ext
    intro v
    funext i
    simp only [Matrix.mulVecLin_apply, Matrix.mulVec, dotProduct,
      Fintype.linearCombination_apply, Finset.sum_apply, Pi.smul_apply,
      smul_eq_mul, Matrix.col_apply]
    apply Finset.sum_congr rfl
    intro j _
    exact mul_comm _ _
  have hi : Function.Injective B.mulVecLin := by
    rw [he]
    exact hB.fintypeLinearCombination_injective
  obtain ⟨g, hg⟩ := LinearMap.exists_leftInverse_of_injective B.mulVecLin
    (LinearMap.ker_eq_bot.mpr hi)
  refine ⟨LinearMap.toMatrix' g, ?_⟩
  have h := congrArg (fun f : (Fin 2 → F2) →ₗ[F2] (Fin 2 → F2) => LinearMap.toMatrix' f) hg
  have hm : LinearMap.toMatrix' B.mulVecLin = B := by
    ext i j
    simp [LinearMap.toMatrix'_apply, Matrix.mulVecLin_apply, Matrix.mulVec_single_one,
      Matrix.col_apply]
  simpa only [LinearMap.toMatrix'_comp, LinearMap.toMatrix'_id, hm] using h

theorem unique_two_column_factorization
    (B C P Q : Matrix (Fin 7) (Fin 2) F2)
    (hB : LinearIndependent F2 B.col) (hC : LinearIndependent F2 C.col)
    (hM : B*C.transpose = P*Q.transpose) :
    ∃ S T : Matrix (Fin 2) (Fin 2) F2,
      S*T = 1 ∧ T*S = 1 ∧ S.det ≠ 0 ∧ P = B*S ∧ Q = C*T.transpose ∧
      ∀ S' : Matrix (Fin 2) (Fin 2) F2, P = B*S' → S' = S := by
  obtain ⟨L, hL⟩ := column_left_inverse B hB
  obtain ⟨R, hR⟩ := column_left_inverse C hC
  have hRt : C.transpose * R.transpose = 1 := by
    simpa only [Matrix.transpose_mul, Matrix.transpose_one] using congrArg Matrix.transpose hR
  let S := L*P
  let T := Q.transpose*R.transpose
  have hST : S*T = 1 := by
    calc
      S*T = L*((P*Q.transpose)*R.transpose) := by simp only [S, T, Matrix.mul_assoc]
      _ = L*((B*C.transpose)*R.transpose) := by rw [← hM]
      _ = (L*B)*(C.transpose*R.transpose) := by simp only [Matrix.mul_assoc]
      _ = 1 := by rw [hL, hRt]; simp
  have hTS := two_sided_inverse S T hST
  have hdet : S.det ≠ 0 := by
    have hd := congrArg Matrix.det hST
    rw [Matrix.det_mul, Matrix.det_one] at hd
    intro hz
    rw [hz, zero_mul] at hd
    exact zero_ne_one hd
  have hBP : B = P*T := by
    calc
      B = (B*C.transpose)*R.transpose := by rw [Matrix.mul_assoc, hRt, Matrix.mul_one]
      _ = (P*Q.transpose)*R.transpose := by rw [hM]
      _ = P*T := Matrix.mul_assoc P Q.transpose R.transpose
  have hP : P = B*S := by
    calc
      P = P*(T*S) := by rw [hTS, Matrix.mul_one]
      _ = (P*T)*S := (Matrix.mul_assoc P T S).symm
      _ = B*S := by rw [← hBP]
  have hCeq : C.transpose = S*Q.transpose := by
    calc
      C.transpose = (L*B)*C.transpose := by rw [hL, Matrix.one_mul]
      _ = L*(B*C.transpose) := Matrix.mul_assoc _ _ _
      _ = L*(P*Q.transpose) := by rw [hM]
      _ = S*Q.transpose := (Matrix.mul_assoc L P Q.transpose).symm
  have hQt : Q.transpose = T*C.transpose := by
    calc
      Q.transpose = (T*S)*Q.transpose := by rw [hTS, Matrix.one_mul]
      _ = T*(S*Q.transpose) := Matrix.mul_assoc _ _ _
      _ = T*C.transpose := by rw [← hCeq]
  have hQ : Q = C*T.transpose := by
    simpa only [Matrix.transpose_transpose, Matrix.transpose_mul] using congrArg Matrix.transpose hQt
  refine ⟨S,T,hST,hTS,hdet,hP,hQ,?_⟩
  intro S' hp
  calc
    S' = (L*B)*S' := by rw [hL, Matrix.one_mul]
    _ = L*(B*S') := Matrix.mul_assoc _ _ _
    _ = L*P := by rw [← hp]
    _ = S := rfl

theorem every_two_column_factorization
    (B C P Q : Matrix (Fin 7) (Fin 2) F2)
    (hB : LinearIndependent F2 B.col) (hC : LinearIndependent F2 C.col)
    (hM : B*C.transpose = P*Q.transpose) :
    ∃ n : Fin 6, P = B*gl2Matrix n ∧ Q = C*(gl2Matrix (inverseIndex n)).transpose := by
  obtain ⟨S,T,hST,hTS,hdet,hP,hQ,_⟩ := unique_two_column_factorization B C P Q hB hC hM
  obtain ⟨n, hn⟩ := invertible_two_by_two_classified S hdet
  have hi := (gl2_inverse_checks n).1
  have hT : T = gl2Matrix (inverseIndex n) := by
    calc
      T = T*(S*gl2Matrix (inverseIndex n)) := by rw [hn, hi, Matrix.mul_one]
      _ = (T*S)*gl2Matrix (inverseIndex n) := (Matrix.mul_assoc T S _).symm
      _ = gl2Matrix (inverseIndex n) := by rw [hTS, Matrix.one_mul]
  exact ⟨n, by simpa only [hn] using hP, by simpa only [hT] using hQ⟩

def columnTerm (slot : Slot) (a b c : Vec) : Term :=
  match slot.val with
  | 0 => ⟨a,b,c⟩
  | 1 => ⟨b,a,c⟩
  | _ => ⟨b,c,a⟩
def columnPair (slot : Slot) (a : Vec) (B C : Matrix (Fin 7) (Fin 2) F2) : Term × Term :=
  (columnTerm slot a (B.col 0) (C.col 0), columnTerm slot a (B.col 1) (C.col 1))
def nativePairList (slot : Slot) (n : Fin 6) (p : Term × Term) : List Term :=
  match n.val with
  | 0 => [p.1,p.2]
  | 1 => [p.2,p.1]
  | 2 => [(flip slot p.1 p.2).1, (flip slot p.1 p.2).2]
  | 3 => [(reverseFlip slot p.1 p.2).1, (reverseFlip slot p.1 p.2).2]
  | 4 => [(reverseFlip slot p.1 p.2).2, (reverseFlip slot p.1 p.2).1]
  | _ => [(flip slot p.1 p.2).2, (flip slot p.1 p.2).1]

theorem gl2_changes_are_native (slot : Slot) (n : Fin 6) (a : Vec)
    (B C : Matrix (Fin 7) (Fin 2) F2) :
    fixedGroup slot a (columnPairs (B*gl2Matrix n) (C*(gl2Matrix (inverseIndex n)).transpose)) =
      nativePairList slot n (columnPair slot a B C) := by
  fin_cases slot <;> fin_cases n <;>
    simp [fixedGroup, columnPairs, nativePairList, columnPair, columnTerm,
      gl2Matrix, inverseIndex, flip, reverseFlip, flipFirst, flipSecond, flipOutput,
      Matrix.mul_apply, Matrix.transpose_apply, Matrix.col_apply, Fin.sum_univ_succ,
      Term.mk.injEq, funext_iff, Pi.add_apply, add_comm]

theorem complete_two_term_replacements (slot : Slot) (a : Vec)
    (B C P Q : Matrix (Fin 7) (Fin 2) F2)
    (hB : LinearIndependent F2 B.col) (hC : LinearIndependent F2 C.col)
    (hM : B*C.transpose = P*Q.transpose) :
    ∃ n : Fin 6, fixedGroup slot a (columnPairs P Q) = nativePairList slot n (columnPair slot a B C) := by
  obtain ⟨n,hP,hQ⟩ := every_two_column_factorization B C P Q hB hC hM
  exact ⟨n, by rw [hP,hQ]; exact gl2_changes_are_native slot n a B C⟩

#print axioms invertible_two_by_two_classified
#print axioms gl2_inverse_checks
#print axioms basis_change_identity
#print axioms two_column_basis_change
#print axioms unique_two_column_factorization
#print axioms complete_two_term_replacements
end
end TanukiT72.PairTransformations
