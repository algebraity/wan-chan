import sl3_F_2.semisimple_minimal12_tight4_remainder_ranks18.ProjectedVolume

namespace Sl3Rank.AltThree.Sem12TightFour
open Matrix Finset
set_option maxHeartbeats 4000000

def originalEight {r n : ℕ} (D : Decomp (Fin n) (Fin n) (Fin n) r)
    (R : Finset (Fin r)) (e : Fin 8 ≃ R) (Q : Matrix (Fin 3) (Fin n) F2) :
    Decomp (Fin 3) (Fin 3) (Fin n) 8 :=
  ⟨fun t=>Q*ᵥD.a (e t),fun t=>Q*ᵥD.b (e t),fun t=>D.c (e t)⟩

theorem original_eight_eval {r n : ℕ}
    (D : Decomp (Fin n) (Fin n) (Fin n) r)
    (R : Finset (Fin r)) (e : Fin 8 ≃ R) (Q : Matrix (Fin 3) (Fin n) F2)
    (hOutside : ∀ t,t∉R → Q*ᵥD.a t=0 ∨ Q*ᵥD.b t=0) :
    (originalEight D R e Q).eval=D.eval.map Q Q (1 : Matrix (Fin n) (Fin n) F2) := by
  classical
  rw [← Decomp.eval_map]
  funext i j k
  change (∑ t : Fin 8,(Q*ᵥD.a (e t)) i*(Q*ᵥD.b (e t)) j*D.c (e t) k)=
    ∑ t : Fin r,(Q*ᵥD.a t) i*(Q*ᵥD.b t) j*((1 : Matrix (Fin n) (Fin n) F2)*ᵥD.c t) k
  simp only [Matrix.one_mulVec]
  calc
    _=∑ t : R,(Q*ᵥD.a t) i*(Q*ᵥD.b t) j*D.c t k :=
      Fintype.sum_equiv e _ _ (fun _=>rfl)
    _=∑ t∈R,(Q*ᵥD.a t) i*(Q*ᵥD.b t) j*D.c t k :=
      Finset.sum_coe_sort R (fun t=>(Q*ᵥD.a t) i*(Q*ᵥD.b t) j*D.c t k)
    _=_ := by
      apply Finset.sum_subset (Finset.subset_univ R)
      intro t _ ht
      rcases hOutside t ht with ha | hb
      · rw [ha];simp
      · rw [hb];simp

/-- The full original third columns, with one whole-slot equivalence,
satisfy the rank bound once the actual projection is identified. -/
theorem original_eight_full_third_rank_le_six {r n : ℕ}
    (D : Decomp (Fin n) (Fin n) (Fin n) r)
    (R : Finset (Fin r)) (e : Fin 8 ≃ R)
    (Q L : Matrix (Fin 3) (Fin n) F2)
    (hOutside : ∀ t,t∉R → Q*ᵥD.a t=0 ∨ Q*ᵥD.b t=0)
    (hVolume : (D.eval.map Q Q L).swap23.swap12=AltThree.tensor)
    (hDiag : ∀ u w : Fin n → F2,D.eval.form u u w=0) :
    Matrix.rank (fun k t=>D.c (e t) k : Matrix (Fin n) (Fin 8) F2)≤6 := by
  let F:=originalEight D R e Q
  have hF : F.eval=D.eval.map Q Q (1 : Matrix (Fin n) (Fin n) F2) :=
    original_eight_eval D R e Q hOutside
  have hMap : (F.map (1 : Matrix (Fin 3) (Fin 3) F2)
      (1 : Matrix (Fin 3) (Fin 3) F2) L).eval=D.eval.map Q Q L := by
    rw [Decomp.eval_map,hF,Tensor3.map_map]
    simp only [Matrix.one_mul,Matrix.mul_one]
  have hV : ((F.map (1 : Matrix (Fin 3) (Fin 3) F2)
      (1 : Matrix (Fin 3) (Fin 3) F2) L).swap23.swap12).eval=AltThree.tensor := by
    rw [Decomp.eval_swap12,Decomp.eval_swap23,hMap]
    exact hVolume
  have hFD : ∀ z : V3,∀ w : Fin n → F2,F.eval.form z z w=0 := by
    intro z w
    rw [hF,Tensor3.form_map,Matrix.vecMul_one]
    exact hDiag _ _
  exact full_third_rank_le_six_of_projected_volume F L hV hFD

end Sl3Rank.AltThree.Sem12TightFour
#print axioms Sl3Rank.AltThree.Sem12TightFour.original_eight_eval
#print axioms Sl3Rank.AltThree.Sem12TightFour.original_eight_full_third_rank_le_six
