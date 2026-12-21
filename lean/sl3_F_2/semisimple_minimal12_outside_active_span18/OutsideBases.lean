import sl3_F_2.semisimple_minimal12_outside_active_span18.RankTradeoff
import sl3_F_2.semisimple_minimal12_active_lines18.FullRanks

namespace Sl3Rank.Sl3.Sem12OutsideActive
open Matrix Finset Bits PC Sem12Actual Sem12Point5 Sem12Active
set_option maxHeartbeats 3000000
abbrev V := Fin 8 → F2

def factorSpan {r : ℕ} (f : Fin r → V) (S : Finset (Fin r)) : Submodule F2 V :=
  Submodule.span F2 (Set.range fun i : S => f i)

theorem factorSpan_union {r : ℕ} (f : Fin r → V) (S T : Finset (Fin r)) :
    factorSpan f (S∪T)=factorSpan f S⊔factorSpan f T := by
  classical
  apply le_antisymm
  · apply Submodule.span_le.2
    rintro _ ⟨i,rfl⟩
    rcases Finset.mem_union.1 i.property with hi | hi
    · exact (show factorSpan f S≤factorSpan f S⊔factorSpan f T from le_sup_left)
        (Submodule.subset_span ⟨⟨i,hi⟩,rfl⟩)
    · exact (show factorSpan f T≤factorSpan f S⊔factorSpan f T from le_sup_right)
        (Submodule.subset_span ⟨⟨i,hi⟩,rfl⟩)
  · apply sup_le
    · apply Submodule.span_le.2
      rintro _ ⟨i,rfl⟩
      exact Submodule.subset_span ⟨⟨i,Finset.mem_union_left _ i.property⟩,rfl⟩
    · apply Submodule.span_le.2
      rintro _ ⟨i,rfl⟩
      exact Submodule.subset_span ⟨⟨i,Finset.mem_union_right _ i.property⟩,rfl⟩

/-- The actual rank-four image is contained in the span of the full
original outside first factors, from the complete third-mode contraction. -/
theorem actual_image_le_full_outside_first_span {r : ℕ}
    (D : Decomp (Fin 8) (Fin 8) (Fin 8) r) (hD : D.eval=tau)
    (x : ℕ) (hx : x∈rank4) (hl : subspaceLive D.b (radical tau (vec 8 x))=12) :
    LinearMap.range (tau.contract1 (vec 8 x)).mulVecLin≤factorSpan D.a (outside D x) := by
  classical
  have hc := actual_live12_selected_opposites_point_zero D hD x hx hl
  have he (w : V) : tau.contract1 (vec 8 x)*ᵥw=
      ∑ t,(D.b t ⬝ᵥ w*(D.c t ⬝ᵥ vec 8 x)) • D.a t := by
    funext i
    have hh := D.form_eval (Pi.single i 1) w (vec 8 x)
    rw [hD,tau_isSymm.form_rot,Tensor3.form,single_dotProduct,one_mul] at hh
    simp only [dotProduct_single,mul_one] at hh
    rw [hh]
    simp only [Finset.sum_apply,Pi.smul_apply,smul_eq_mul]
    apply Finset.sum_congr rfl
    intro t ht
    ring
  rintro _ ⟨w,rfl⟩
  change tau.contract1 (vec 8 x)*ᵥw∈_
  rw [he]
  apply Submodule.sum_mem
  intro t ht
  by_cases hj : t∈selected D x
  · rw [(hc t hj).2,mul_zero,zero_smul]
    exact Submodule.zero_mem _
  · apply Submodule.smul_mem
    exact Submodule.subset_span ⟨⟨t,Finset.mem_sdiff.2 ⟨mem_univ _,hj⟩⟩,rfl⟩

theorem actual_image_le_full_active_first_span {r : ℕ}
    (D : Decomp (Fin 8) (Fin 8) (Fin 8) r) (hD : D.eval=tau) (x : ℕ) :
    LinearMap.range (tau.contract1 (vec 8 x)).mulVecLin≤factorSpan D.a (pointActive D x) := by
  classical
  have hM := actual_original_active_factorization D hD x
  have hh : LinearMap.range (tau.contract1 (vec 8 x)).mulVecLin≤
      LinearMap.range (fullActive D D.a x).mulVecLin := by
    rw [hM,Matrix.mulVecLin_mul]
    exact LinearMap.range_comp_le_range _ _
  have hc : (fullActive D D.a x).col=(fun i : pointActive D x => D.a i) := by
    funext i j
    rfl
  rw [Matrix.range_mulVecLin (fullActive D D.a x),hc] at hh
  exact hh

theorem actual_sem_point6_first_outside_basis {r : ℕ} (hr : r≤18)
    (D : Decomp (Fin 8) (Fin 8) (Fin 8) r) (hD : D.eval=tau)
    (x : ℕ) (hx : x∈rank4) (hs : x∉flagsL)
    (hl : subspaceLive D.b (radical tau (vec 8 x))=12) (hk : D.wt2 (vec 8 x)=6) :
    (outside D x).card=6 ∧
    LinearIndependent F2 (fun i : outside D x => D.a i) ∧
    Module.finrank F2 (factorSpan D.a (outside D x))=6 ∧
    Module.finrank F2 (factorSpan D.a (outsideActive D x))=7 ∧
    factorSpan D.a (outside D x)⊓factorSpan D.a (pointActive D x)=
      LinearMap.range (tau.contract1 (vec 8 x)).mulVecLin := by
  classical
  let S : Submodule F2 V := factorSpan D.a (outside D x)
  let T : Submodule F2 V := factorSpan D.a (pointActive D x)
  let I := LinearMap.range (tau.contract1 (vec 8 x)).mulVecLin
  have hIS : I≤S := actual_image_le_full_outside_first_span D hD x hx hl
  have hIT : I≤T := actual_image_le_full_active_first_span D hD x
  have hI : Module.finrank F2 I=4 := actual_sem_slice_rank_four x hx hs
  have hInf : 4≤Module.finrank F2 (S⊓T : Submodule F2 V) := by
    rw [← hI]
    exact Submodule.finrank_mono (le_inf hIS hIT)
  have hT : Module.finrank F2 T=5 := by
    have hh := (actual_sem_point6_active_both_full_rank_five hr D hD x hx hs hl hk).1
    have hc : (fullActive D D.a x).col=(fun i : pointActive D x => D.a i) := by
      funext i j
      rfl
    have he := (Matrix.rank_eq_finrank_span_cols (fullActive D D.a x)).trans
      (congrArg (fun f : pointActive D x → V => Module.finrank F2 (Submodule.span F2 (Set.range f))) hc)
    exact he.symm.trans hh
  have hUnion : factorSpan D.a (outsideActive D x)=S⊔T := factorSpan_union _ _ _
  have hSup : 7≤Module.finrank F2 (S⊔T : Submodule F2 V) := by
    rw [← hUnion]
    exact (actual_sem_outside_active_both_full_spans_ge_seven D hD x hx hs hl (by omega)).1
  have hcard := (actual_live12_original_partition hr D x hl).2.2.1
  have hSle : Module.finrank F2 S≤(outside D x).card := by
    change (Set.range (fun i : outside D x => D.a i)).finrank F2≤_
    simpa only [Fintype.card_coe] using
      (finrank_range_le_card (R := F2) (fun i : outside D x => D.a i))
  have hdim := Submodule.finrank_sup_add_finrank_inf_eq S T
  have hS : Module.finrank F2 S=6 := by omega
  have hSupEq : Module.finrank F2 (S⊔T : Submodule F2 V)=7 := by omega
  have hInfEq : Module.finrank F2 (S⊓T : Submodule F2 V)=4 := by omega
  have hcardEq : (outside D x).card=6 := by omega
  have hLI : LinearIndependent F2 (fun i : outside D x => D.a i) := by
    apply linearIndependent_iff_card_eq_finrank_span.2
    rw [Fintype.card_coe,hcardEq]
    exact hS.symm
  have hEq : I=S⊓T := Submodule.eq_of_le_of_finrank_eq (le_inf hIS hIT) (hI.trans hInfEq.symm)
  exact ⟨hcardEq,hLI,hS,by rw [hUnion];exact hSupEq,hEq.symm⟩

theorem actual_sem_point6_both_outside_independent {r : ℕ} (hr : r≤18)
    (D : Decomp (Fin 8) (Fin 8) (Fin 8) r) (hD : D.eval=tau)
    (x : ℕ) (hx : x∈rank4) (hs : x∉flagsL)
    (hl : subspaceLive D.b (radical tau (vec 8 x))=12) (hk : D.wt2 (vec 8 x)=6) :
    (outside D x).card=6 ∧
    LinearIndependent F2 (fun i : outside D x => D.a i) ∧
    LinearIndependent F2 (fun i : outside D x => D.c i) := by
  have ha := actual_sem_point6_first_outside_basis hr D hD x hx hs hl hk
  let E := D.swap12.swap23.swap12
  have hE : E.eval=tau := by
    simp only [E,Decomp.eval_swap12,Decomp.eval_swap23,hD,
      tau_isSymm.swap12_eq,tau_isSymm.swap23_eq]
  have hc := actual_sem_point6_first_outside_basis hr E hE x hx hs hl hk
  exact ⟨ha.1,ha.2.1,hc.2.1⟩

theorem actual_sem_point6_forces_length_eighteen {r : ℕ} (hr : r≤18)
    (D : Decomp (Fin 8) (Fin 8) (Fin 8) r) (hD : D.eval=tau)
    (x : ℕ) (hx : x∈rank4) (hs : x∉flagsL)
    (hl : subspaceLive D.b (radical tau (vec 8 x))=12) (hk : D.wt2 (vec 8 x)=6) :
    r=18 := by
  have hc := (actual_sem_point6_both_outside_independent hr D hD x hx hs hl hk).1
  have hp := (actual_live12_original_partition hr D x hl).2.1
  omega

end Sl3Rank.Sl3.Sem12OutsideActive
#print axioms Sl3Rank.Sl3.Sem12OutsideActive.factorSpan_union
#print axioms Sl3Rank.Sl3.Sem12OutsideActive.actual_image_le_full_outside_first_span
#print axioms Sl3Rank.Sl3.Sem12OutsideActive.actual_image_le_full_active_first_span
#print axioms Sl3Rank.Sl3.Sem12OutsideActive.actual_sem_point6_first_outside_basis
#print axioms Sl3Rank.Sl3.Sem12OutsideActive.actual_sem_point6_both_outside_independent
#print axioms Sl3Rank.Sl3.Sem12OutsideActive.actual_sem_point6_forces_length_eighteen
