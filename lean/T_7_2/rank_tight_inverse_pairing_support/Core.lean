import T_7_2.odd_output_rank_10.RankTight

open scoped BigOperators Matrix
namespace TanukiT72.InversePairingSupport
noncomputable section
set_option maxHeartbeats 0
set_option maxRecDepth 100000

def queryIndex : Fin 4 → Fin 7 := ![3,4,5,6]
def queryMask : Fin 4 → Nat := ![32,34,40,42]
def K (q : Fin 4) : Matrix (Fin 6) (Fin 6) F2 := AlternatingOutputCoupling.slice (queryIndex q)
def inverseRows : Fin 4 → Fin 6 → Nat :=
  ![![32,16,8,4,2,1],![32,16,8,4,34,17],![32,16,40,20,42,21],![32,16,40,20,10,5]]
def inverse (q : Fin 4) : Matrix (Fin 6) (Fin 6) F2 :=
  fun i j => if (inverseRows q i).testBit j.val then 1 else 0
theorem actual_query_masks : ∀ q : Fin 4,
    AlternatingOutputCoupling.queryMask (queryIndex q)=queryMask q := by decide +kernel
theorem actual_inverse_both : ∀ q : Fin 4, K q*inverse q=1 ∧ inverse q*K q=1 := by
  intro q
  fin_cases q <;> decide +kernel
theorem actual_rank (q : Fin 4) : (K q).rank=6 := by
  have hr := AlternatingOutputCoupling.actual_slice_rank (queryIndex q)
  fin_cases q <;> exact hr
def pairing (q : Fin 4) (u v : Residual.SmallVec) : F2 := v ⬝ᵥ (inverse q *ᵥ u)

def productCoefficient (degree : Nat) (u v : Residual.SmallVec) : F2 :=
  ∑ i : Fin 6, ∑ j : Fin 6, if i.val+j.val=degree then u i*v j else 0
def p5 (u v : Residual.SmallVec) : F2 :=
  u 0*v 5+u 1*v 4+u 2*v 3+u 3*v 2+u 4*v 1+u 5*v 0
def p7 (u v : Residual.SmallVec) : F2 := u 2*v 5+u 3*v 4+u 4*v 3+u 5*v 2
def p9 (u v : Residual.SmallVec) : F2 := u 4*v 5+u 5*v 4
theorem actual_product_features (u v : Residual.SmallVec) :
    productCoefficient 5 u v=p5 u v ∧ productCoefficient 7 u v=p7 u v ∧
    productCoefficient 9 u v=p9 u v := by
  simp [productCoefficient,p5,p7,p9,Fin.sum_univ_succ,add_assoc]
def featureMatrix (degree : Nat) : Matrix (Fin 6) (Fin 6) F2 :=
  fun i j => if i.val+j.val=degree then 1 else 0
theorem inverse_feature_matrices :
    inverse 0=featureMatrix 5 ∧ inverse 1=featureMatrix 5+featureMatrix 9 ∧
    inverse 2=featureMatrix 5+featureMatrix 7+featureMatrix 9 ∧
    inverse 3=featureMatrix 5+featureMatrix 7 := by decide +kernel
theorem feature_matrix_pairing (degree : Nat) (u v : Residual.SmallVec) :
    v ⬝ᵥ (featureMatrix degree *ᵥ u)=productCoefficient degree u v := by
  simp only [Matrix.mulVec,dotProduct,featureMatrix,productCoefficient,Finset.mul_sum]
  rw [Finset.sum_comm]
  apply Finset.sum_congr rfl
  intro i _
  apply Finset.sum_congr rfl
  intro j _
  by_cases h : i.val+j.val=degree
  · simp [h,Nat.add_comm,mul_comm]
  · simp [h,Nat.add_comm]
theorem actual_pairing_features (u v : Residual.SmallVec) :
    pairing 0 u v=p5 u v ∧ pairing 1 u v=p5 u v+p9 u v ∧
    pairing 2 u v=p5 u v+p7 u v+p9 u v ∧ pairing 3 u v=p5 u v+p7 u v := by
  obtain ⟨h0,h1,h2,h3⟩ := inverse_feature_matrices
  obtain ⟨p0,p1,p2⟩ := actual_product_features u v
  simp only [pairing,h0,h1,h2,h3,Matrix.add_mulVec,dotProduct_add,
    feature_matrix_pairing,p0,p1,p2]
  trivial

def Trigger {r : Nat} (q : Fin 4) (u v : Fin r → Residual.SmallVec) (w : Fin r → Vec) : Prop :=
  ∃ s : Fin r, TanukiT72.linearEval (AlternatingOutputCoupling.queryVector (queryIndex q)) (w s)=1 ∧
    pairing q (u s) (v s)=0
noncomputable instance triggerDecidable {r : Nat} (q : Fin 4)
    (u v : Fin r → Residual.SmallVec) (w : Fin r → Vec) : Decidable (Trigger q u v w) :=
  Classical.propDecidable _
theorem inverse_pairing_support {r : Nat} (q : Fin 4)
    (u v : Fin r → Residual.SmallVec) (w : Fin r → Vec) (h : Residual.coefficientExact u v w) :
    6+(if Trigger q u v w then 1 else 0)≤
      Fintype.card (AlternatingOutputCoupling.Active (queryIndex q) w) := by
  classical
  let B := AlternatingOutputCoupling.activeFirst (queryIndex q) u w
  let C := AlternatingOutputCoupling.activeSecond (queryIndex q) v w
  have hf : K q=B*C := AlternatingOutputCoupling.active_factorization (queryIndex q) u v w h
  have hl : 6 ≤ Fintype.card (AlternatingOutputCoupling.Active (queryIndex q) w) := by
    have hr := (Matrix.rank_mul_le_left B C).trans (Matrix.rank_le_card_width B)
    rw [← hf,actual_rank] at hr
    exact hr
  split_ifs with hg
  · by_contra hn
    have ht : Fintype.card (AlternatingOutputCoupling.Active (queryIndex q) w)=6 := by omega
    obtain ⟨s,hs,hp⟩ := hg
    have hr : (B*C).rank=Fintype.card (AlternatingOutputCoupling.Active (queryIndex q) w) := by
      rw [← hf,actual_rank,ht]
    have he : pairing q (u s) (v s)=1 := by
      exact OddOutputRankTen.invertible_pairing_eval B C (inverse q) hr
        (by rw [← hf]; exact (actual_inverse_both q).1) ⟨s,hs⟩
    rw [hp] at he
    exact zero_ne_one he
  · simpa using hl

#print axioms actual_inverse_both
#print axioms actual_rank
#print axioms actual_product_features
#print axioms actual_pairing_features
#print axioms inverse_pairing_support
end
end TanukiT72.InversePairingSupport
