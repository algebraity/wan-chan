import sl3_F_2.triangle_free_min6_blocked_lifts18.Main
import sl3_F_2.rank4_low_direction18.Normalize

namespace Sl3Rank.TriangleFreeEquivalence
open Sl3Rank.TriangleFreeLifts TriangleFreeResidual Matrix Finset
set_option maxHeartbeats 8000000
set_option maxRecDepth 100000

noncomputable def supportPermutation (p : Equiv.Perm (Fin 5)) : Equiv.Perm (Fin 6) :=
  (finSumFinEquiv : Fin 5 ⊕ Fin 1 ≃ Fin 6).symm.trans
    ((Equiv.sumCongr p (Equiv.refl (Fin 1))).trans finSumFinEquiv)

theorem supportPermutation_first (p : Equiv.Perm (Fin 5)) (i : Fin 5) :
    supportPermutation p i.castSucc=(p i).castSucc := by
  change finSumFinEquiv (Sum.map p id (finSumFinEquiv.symm i.castSucc))=(p i).castSucc
  rw [finSumFinEquiv_symm_apply_castSucc]
  rfl

theorem supportPermutation_last (p : Equiv.Perm (Fin 5)) : supportPermutation p (5 : Fin 6)=5 := by
  change finSumFinEquiv (Sum.map p id (finSumFinEquiv.symm (Fin.natAdd 5 (0 : Fin 1))))=Fin.natAdd 5 (0 : Fin 1)
  rw [finSumFinEquiv_symm_apply_natAdd]
  rfl

noncomputable def termPermutation {f : Fin 18 → Fin 8 → F2} (F : Frame f)
    (p : Equiv.Perm (Fin 5)) : Equiv.Perm (Fin 18) :=
  (finSumFinEquiv : Fin 6 ⊕ Fin 12 ≃ Fin 18).symm.trans
    ((Equiv.sumCongr (supportPermutation p) (Equiv.refl (Fin 12))).trans F.coordinates)

theorem term_first {f : Fin 18 → Fin 8 → F2} (F : Frame f)
    (p : Equiv.Perm (Fin 5)) (i : Fin 6) :
    termPermutation F p (Fin.castAdd 12 i)=(F.support (supportPermutation p i)).val := by
  change F.coordinates (Sum.map (supportPermutation p) id (finSumFinEquiv.symm (Fin.castAdd 12 i)))=_
  rw [finSumFinEquiv_symm_apply_castAdd]
  rfl

theorem term_outside {f : Fin 18 → Fin 8 → F2} (F : Frame f)
    (p : Equiv.Perm (Fin 5)) (i : Fin 12) :
    termPermutation F p (Fin.natAdd 6 i)=(F.outside (F.permutation i)).val := by
  change F.coordinates (Sum.map (supportPermutation p) id (finSumFinEquiv.symm (Fin.natAdd 6 i)))=_
  rw [finSumFinEquiv_symm_apply_natAdd]
  rfl

def firstColumn (q : Fin 7 → F2) : Fin 8 → F2 := Fin.cases 1 q

def columns (k : Fin 2) (q : Fin 5 → Fin 7 → F2) : Fin 18 → Fin 8 → F2 :=
  fun t => Fin.addCases
    (fun i : Fin 6 => Fin.addCases (fun j : Fin 5 => firstColumn (q j)) (fun _ : Fin 1 => firstColumn 0) i)
    (fun j : Fin 12 => Fin.cases 0 (fun i : Fin 7 => Canonical.generator k j i)) t

theorem dot_first (q : Fin 7 → F2) (x : Fin 8 → F2) :
    firstColumn q ⬝ᵥ x=x 0+q ⬝ᵥ (fun i => x i.succ) := by
  unfold firstColumn dotProduct
  rw [Fin.sum_univ_succ]
  simp

theorem dot_outside (k : Fin 2) (j : Fin 12) (x : Fin 8 → F2) :
    (Fin.cases 0 (fun i : Fin 7 => Canonical.generator k j i)) ⬝ᵥ x=
      (Canonical.generatorMap k (fun i => x i.succ)) j := by
  unfold dotProduct
  rw [Fin.sum_univ_succ]
  simp only [Fin.cases_zero,zero_mul,zero_add,Fin.cases_succ]
  rfl

noncomputable def inputEquiv {f : Fin 18 → Fin 8 → F2} (F : Frame f) :
    (Fin 8 → F2) ≃ₗ[F2] (Fin 8 → F2) := split8.trans F.basis

theorem columns_dot {f : Fin 18 → Fin 8 → F2} (F : Frame f)
    (p : Equiv.Perm (Fin 5)) (t : Fin 18) (x : Fin 8 → F2) :
    f (termPermutation F p t) ⬝ᵥ inputEquiv F x=columns F.kind (F.forms ∘ p) t ⬝ᵥ x := by
  refine Fin.addCases (m := 6) (n := 12) (fun i => ?_) (fun j => ?_) t
  · rw [term_first F]
    refine Fin.addCases (m := 5) (n := 1) (fun j => ?_) (fun j => ?_) i
    · simp only [columns,Fin.addCases_left]
      rw [show Fin.castAdd 1 j=j.castSucc from by ext;rfl]
      change f (F.support (supportPermutation p j.castSucc)).val ⬝ᵥ F.basis (split8 x)=
        firstColumn (F.forms (p j)) ⬝ᵥ x
      rw [supportPermutation_first,F.support_values,dot_first]
      rfl
    · fin_cases j
      simp only [columns,Fin.addCases_left,Fin.addCases_right]
      change f (F.support (supportPermutation p (5 : Fin 6))).val ⬝ᵥ F.basis (split8 x)=firstColumn 0 ⬝ᵥ x
      rw [supportPermutation_last,F.support_values,F.last_zero,dot_first]
      simp only [zero_dotProduct,add_zero]
      rfl
  · rw [term_outside F]
    simp only [columns,Fin.addCases_right]
    change f (F.outside (F.permutation j)).val ⬝ᵥ F.basis (split8 x)=
      (Fin.cases 0 (fun i : Fin 7 => Canonical.generator F.kind j i)) ⬝ᵥ x
    rw [F.outside_values,dot_outside]
    rfl

noncomputable def pullbackMatrix (E : (Fin 8 → F2) ≃ₗ[F2] (Fin 8 → F2)) : Matrix (Fin 8) (Fin 8) F2 :=
  (LinearMap.toMatrix' E.toLinearMap)ᵀ

theorem pullback_inverse (E : (Fin 8 → F2) ≃ₗ[F2] (Fin 8 → F2)) :
    pullbackMatrix E*pullbackMatrix E.symm=1 := by
  unfold pullbackMatrix
  rw [← Matrix.transpose_mul,← LinearMap.toMatrix'_comp]
  have he : E.symm.toLinearMap.comp E.toLinearMap=LinearMap.id := by ext x;simp
  rw [he,LinearMap.toMatrix'_id,Matrix.transpose_one]

theorem pullback_eval (E : (Fin 8 → F2) ≃ₗ[F2] (Fin 8 → F2)) (a x : Fin 8 → F2) :
    (pullbackMatrix E*ᵥa) ⬝ᵥ x=a ⬝ᵥ E x := by
  rw [CodeNormalization.factor_map_eval]
  unfold pullbackMatrix
  rw [Matrix.vecMul_transpose,LinearMap.toMatrix'_mulVec]
  rfl

theorem columns_normalization {f : Fin 18 → Fin 8 → F2} (F : Frame f)
    (p : Equiv.Perm (Fin 5)) :
    ∀ t,pullbackMatrix (inputEquiv F)*ᵥf (termPermutation F p t)=columns F.kind (F.forms ∘ p) t := by
  intro t
  funext i
  have he := columns_dot F p t (Pi.single i 1)
  rw [← pullback_eval] at he
  simpa using he

end Sl3Rank.TriangleFreeEquivalence
#print axioms Sl3Rank.TriangleFreeEquivalence.columns_normalization
