import sl3_F_2.semisimple_minimal12_tight4_remainder_ranks18.CanonicalBothOuter
import sl3_F_2.semisimple_minimal12_point6_count_cover18.SemFrameNormalization

namespace Sl3Rank.Sl3.Sem12TightFourActual
open Matrix Finset Bits PC Sem12ProfileCounts
set_option maxHeartbeats 8000000
set_option maxRecDepth 200000

noncomputable def originalRemainderAt {r : ℕ}
    (D : Decomp (Fin 8) (Fin 8) (Fin 8) r) (x : ℕ) : Finset (Fin r) := by
  classical
  exact Sem12Actual.selected D x\univ.filter (fun t=>D.b t ⬝ᵥvec 8 x=1)

theorem full_factor_vanish_under_dual_map
    (A : Matrix (Fin 8) (Fin 8) F2) (v : Fin 8 → F2)
    (W : Submodule F2 (Fin 8 → F2)) :
    (∀ w∈W,(A*ᵥv) ⬝ᵥw=0) ↔
      ∀ w∈W.map (vecMulLin A),v ⬝ᵥw=0 := by
  have he (w : Fin 8 → F2) : (A*ᵥv) ⬝ᵥw=v ⬝ᵥ(w ᵥ*A) := by
    rw [dotProduct_comm,Matrix.dotProduct_mulVec,dotProduct_comm]
  constructor
  · intro h w hw
    obtain ⟨z,hz,rfl⟩:=Submodule.mem_map.1 hw
    change v ⬝ᵥ(z ᵥ*A)=0
    rw [←he]
    exact h z hz
  · intro h w hw
    rw [he]
    exact h _ (Submodule.mem_map.2 ⟨w,hw,rfl⟩)

theorem sem_frame_selected_original_slots {r : ℕ}
    (D : Decomp (Fin 8) (Fin 8) (Fin 8) r) (f : Fin 28) :
    Sem12Actual.selected (semFrameMap D f) 64=
      Sem12Actual.selected D (semFramePoint f) := by
  classical
  have hr:=radical_vecMul (semFrameMatrix f) (semFrameInverseMatrix f)
    (sem_frames_inverse f).1 (sem_frames_inverse f).2
    (map_autMat _ (sem_frames_autOK f)) (vec 8 64)
  rw [sem_frames_point] at hr
  ext t
  simp only [Sem12Actual.selected,Finset.mem_filter,Finset.mem_univ,true_and]
  change (¬∀ w∈radical tau (vec 8 64),(semFrameMatrix f*ᵥD.b t) ⬝ᵥw=0) ↔ _
  rw [full_factor_vanish_under_dual_map,←hr]

theorem sem_frame_original_remainder {r : ℕ}
    (D : Decomp (Fin 8) (Fin 8) (Fin 8) r) (f : Fin 28) :
    tightRemainder (semFrameMap D f)=originalRemainderAt D (semFramePoint f) := by
  classical
  have hk : tightActive (semFrameMap D f)=
      univ.filter (fun t=>D.b t ⬝ᵥvec 8 (semFramePoint f)=1) := by
    ext t
    simp only [tightActive,Finset.mem_filter,Finset.mem_univ,true_and]
    change (semFrameMatrix f*ᵥD.b t) ⬝ᵥvec 8 64=1 ↔ _
    have he : (semFrameMatrix f*ᵥD.b t) ⬝ᵥvec 8 64=
        D.b t ⬝ᵥvec 8 (semFramePoint f) := by
      rw [dotProduct_comm,Matrix.dotProduct_mulVec,sem_frames_point,dotProduct_comm]
    rw [he]
  rw [tightRemainder,originalRemainderAt,sem_frame_selected_original_slots,hk]

theorem full_original_column_rank_le_of_left_inverse {r k : ℕ}
    (v : Fin r → Fin 8 → F2) (e : Fin k → Fin r)
    (A B : Matrix (Fin 8) (Fin 8) F2) (hBA : B*A=1)
    (h : Matrix.rank (fun i t=>(A*ᵥv (e t)) i : Matrix (Fin 8) (Fin k) F2)≤6) :
    Matrix.rank (fun i t=>v (e t) i : Matrix (Fin 8) (Fin k) F2)≤6 := by
  let C : Matrix (Fin 8) (Fin k) F2:=fun i t=>v (e t) i
  have he : (fun i t=>(A*ᵥv (e t)) i : Matrix (Fin 8) (Fin k) F2)=A*C := rfl
  rw [he] at h
  have hi : C=B*(A*C) := by rw [←Matrix.mul_assoc,hBA,Matrix.one_mul]
  calc
    Matrix.rank C=Matrix.rank (B*(A*C)):=congrArg Matrix.rank hi
    _≤Matrix.rank (A*C):=Matrix.rank_mul_le_right _ _
    _≤6:=h

theorem actual_frame_tight4_same_original_both_outer_ranks_le_six {r : ℕ}
    (D : Decomp (Fin 8) (Fin 8) (Fin 8) r) (hD : D.eval=tau) (f : Fin 28)
    (hl : subspaceLive D.b (radical tau (vec 8 (semFramePoint f)))=12)
    (hw : D.wt2 (vec 8 (semFramePoint f))=4) :
    ∃ e : Fin 8 ≃ originalRemainderAt D (semFramePoint f),
      Matrix.rank (fun k t=>D.a (e t) k : Matrix (Fin 8) (Fin 8) F2)≤6 ∧
      Matrix.rank (fun k t=>D.c (e t) k : Matrix (Fin 8) (Fin 8) F2)≤6 := by
  have hE:=semFrameMap_actual D hD f
  have hEl : subspaceLive (semFrameMap D f).b (radical tau (vec 8 64))=12 := by
    rw [semFrameMap_live]
    exact hl
  have hEw : (semFrameMap D f).wt2 (vec 8 64)=4 := by
    rw [semFrameMap_own_weight]
    exact hw
  have hh:=actual_canonical_tight4_original_both_outer_ranks_le_six (semFrameMap D f) hE hEl hEw
  rw [sem_frame_original_remainder] at hh
  obtain ⟨e,ha,hc⟩:=hh
  refine ⟨e,?_,?_⟩
  · exact full_original_column_rank_le_of_left_inverse D.a (fun t=>(e t).val)
      (semFrameMatrix f) (semFrameInverseMatrix f) (sem_frames_inverse f).2 ha
  · exact full_original_column_rank_le_of_left_inverse D.c (fun t=>(e t).val)
      (semFrameMatrix f) (semFrameInverseMatrix f) (sem_frames_inverse f).2 hc

/-- Both full original outer matrices, on the SAME original eight-slot
remainder, have rank at most six at every actual SEM center. -/
theorem actual_all_SEM_tight4_same_original_both_outer_ranks_le_six {r : ℕ}
    (D : Decomp (Fin 8) (Fin 8) (Fin 8) r) (hD : D.eval=tau)
    (x : ℕ) (hx : x∈rank4) (hs : x∉flagsL)
    (hl : subspaceLive D.b (radical tau (vec 8 x))=12)
    (hw : D.wt2 (vec 8 x)=4) :
    ∃ e : Fin 8 ≃ originalRemainderAt D x,
      Matrix.rank (fun k t=>D.a (e t) k : Matrix (Fin 8) (Fin 8) F2)≤6 ∧
      Matrix.rank (fun k t=>D.c (e t) k : Matrix (Fin 8) (Fin 8) F2)≤6 := by
  have hb : ∀ y∈rank4,y<256 := by
    intro y hy
    exact of_decide_eq_true (List.all_eq_true.1
      (show rank4.all (fun y=>decide (y<256))=true by decide +kernel) y hy)
  obtain ⟨f,hf⟩:=sem_frame_cover ⟨x,hb x hx⟩ hx hs
  have hlf : subspaceLive D.b (radical tau (vec 8 (semFramePoint f)))=12 := by
    rw [hf]
    exact hl
  have hwf : D.wt2 (vec 8 (semFramePoint f))=4 := by rw [hf];exact hw
  have hh:=actual_frame_tight4_same_original_both_outer_ranks_le_six D hD f hlf hwf
  rw [hf] at hh
  exact hh

end Sl3Rank.Sl3.Sem12TightFourActual
#print axioms Sl3Rank.Sl3.Sem12TightFourActual.full_factor_vanish_under_dual_map
#print axioms Sl3Rank.Sl3.Sem12TightFourActual.sem_frame_selected_original_slots
#print axioms Sl3Rank.Sl3.Sem12TightFourActual.sem_frame_original_remainder
#print axioms Sl3Rank.Sl3.Sem12TightFourActual.full_original_column_rank_le_of_left_inverse
#print axioms Sl3Rank.Sl3.Sem12TightFourActual.actual_frame_tight4_same_original_both_outer_ranks_le_six
#print axioms Sl3Rank.Sl3.Sem12TightFourActual.actual_all_SEM_tight4_same_original_both_outer_ranks_le_six
