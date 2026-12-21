import sl3_F_2.flag_slack_lines18.Lines

namespace Sl3Rank.Sl3.FlagSlack
open Matrix Finset Bits MinimalLive
set_option maxHeartbeats 2800000
set_option maxRecDepth 100000

noncomputable def scalar {r : ℕ} (L : Matrix (Fin 4) (Fin 8) F2)
    (f : Fin r → Fin 8 → F2) (t : Fin r) : F2 := by
  classical
  exact if L*ᵥ f t=0 then 0 else 1

theorem active_outer_zero {r : ℕ} (p : FlagRec) (hp : p∈flagRecords)
    (D : Decomp (Fin 8) (Fin 8) (Fin 8) r) (hD : D.eval=tau) :
    (∑ t∈active D (vec 8 p.x),vecMulVec (rows p*ᵥ D.b t) (rows p*ᵥ D.c t))=0 := by
  classical
  let S := active D (vec 8 p.x)
  let L := rows p
  have hM : (∑ t∈S,vecMulVec (D.b t) (D.c t))=tau.contract1 (vec 8 p.x) := by
    rw [← hD,Decomp.contract1_eval_active]
    rfl
  have hr := (rows_radical p hp).2
  have hB : L*columnMatrix S D.b=columnMatrix S (fun t => L*ᵥ D.b t) := by rfl
  have hC : L*columnMatrix S D.c=columnMatrix S (fun t => L*ᵥ D.c t) := by rfl
  have hprod : (L*columnMatrix S D.b)*(L*columnMatrix S D.c)ᵀ=0 := by
    rw [Matrix.transpose_mul,Matrix.mul_assoc,← Matrix.mul_assoc (columnMatrix S D.b)
      (columnMatrix S D.c)ᵀ Lᵀ,columnMatrix_mul_transpose,hM,hr,Matrix.mul_zero]
  rw [hB,hC,columnMatrix_mul_transpose] at hprod
  exact hprod

/-- Restricting the zero active outer sum to one nonzero coordinate of each
common line proves even intersection of the two nonzero supports. -/
theorem scalar_parity {r : ℕ} (L : Matrix (Fin 4) (Fin 8) F2)
    (b c : Fin r → Fin 8 → F2) (S : Finset (Fin r)) (u v : Fin 4 → F2)
    (hu : u≠0) (hv : v≠0)
    (hB : ∀ t∈S,L*ᵥ b t=0 ∨ L*ᵥ b t=u)
    (hC : ∀ t∈S,L*ᵥ c t=0 ∨ L*ᵥ c t=v)
    (hz : (∑ t∈S,vecMulVec (L*ᵥ b t) (L*ᵥ c t))=0) :
    ∑ t∈S,scalar L b t*scalar L c t=0 := by
  classical
  obtain ⟨i,hi⟩ : ∃ i,u i=1 := by
    by_contra hn
    push Not at hn
    apply hu
    funext i
    exact (F2.eq_zero_or_eq_one (u i)).resolve_right (hn i)
  obtain ⟨j,hj⟩ : ∃ j,v j=1 := by
    by_contra hn
    push Not at hn
    apply hv
    funext j
    exact (F2.eq_zero_or_eq_one (v j)).resolve_right (hn j)
  have hb (t) (ht : t∈S) : (L*ᵥ b t) i=scalar L b t := by
    by_cases h0 : L*ᵥ b t=0
    · simp [h0,scalar]
    · have he := (hB t ht).resolve_left h0
      rw [he,hi]
      simp [scalar,h0]
  have hc (t) (ht : t∈S) : (L*ᵥ c t) j=scalar L c t := by
    by_cases h0 : L*ᵥ c t=0
    · simp [h0,scalar]
    · have he := (hC t ht).resolve_left h0
      rw [he,hj]
      simp [scalar,h0]
  have he := congrArg (fun M : Matrix (Fin 4) (Fin 4) F2 => M i j) hz
  simp only [Matrix.sum_apply,Matrix.vecMulVec_apply,Matrix.zero_apply] at he
  calc
    _ = ∑ t∈S,(L*ᵥ b t) i*(L*ᵥ c t) j := by
      apply sum_congr rfl
      intro t ht
      rw [hb t ht,hc t ht]
    _ = 0 := he

end Sl3Rank.Sl3.FlagSlack
#print axioms Sl3Rank.Sl3.FlagSlack.scalar_parity
