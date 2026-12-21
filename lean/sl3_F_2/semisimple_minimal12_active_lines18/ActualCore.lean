import sl3_F_2.semisimple_minimal12_point5_obstruction18.Main
import sl3_F_2.radical_live_pairs19.Pairs
import sl3_F_2.plane65_radical_defect19.Matrix

namespace Sl3Rank.Sl3.Sem12Active
open Matrix Finset Bits PC Sem12Actual Sem12Point5
set_option maxHeartbeats 3000000
abbrev V := Fin 8 → F2

def fullActive {r : ℕ} (D : Decomp (Fin 8) (Fin 8) (Fin 8) r)
    (f : Fin r → V) (x : ℕ) : Matrix (Fin 8) (pointActive D x) F2 := fun i t => f t i

noncomputable def restrictedActive {r : ℕ} (D : Decomp (Fin 8) (Fin 8) (Fin 8) r)
    (f : Fin r → V) (x : ℕ) :
    Matrix (Fin (Module.finrank F2 (radical tau (vec 8 x)))) (pointActive D x) F2 :=
  Tensor3.basisRows (radical tau (vec 8 x))*fullActive D f x

/-- Only the true intrinsic lower12 is used. This is a strict floor for
the two other full-completion live counts when the chosen family attains12. -/
theorem actual_live12_opposite_lives_ge_thirteen {r : ℕ} (hr : r≤18)
    (D : Decomp (Fin 8) (Fin 8) (Fin 8) r) (hD : D.eval=tau)
    (x : ℕ) (hx : x∈rank4) (hrank : (tau.contract1 (vec 8 x)).rank=4)
    (hl : subspaceLive D.b (radical tau (vec 8 x))=12) :
    13≤subspaceLive D.a (radical tau (vec 8 x)) ∧
    13≤subspaceLive D.c (radical tau (vec 8 x)) := by
  have hh := radical_live_all_pairs_strict tau_isSymm D hD (vec 8 x)
    (radical tau (vec 8 x)) le_rfl (self_mem_radical tau_isSymm tau_alt _)
    (rrank_radical_ge_12 x hx) (show 4≤(tau.contract1 (vec 8 x)).rank by rw [hrank])
    (show r<12+2*4 by omega)
  omega

theorem live_add_point_le_of_active_vanish {r : ℕ}
    (D : Decomp (Fin 8) (Fin 8) (Fin 8) r) (f : Fin r → V) (x : ℕ)
    (hvan : ∀ i,D.b i ⬝ᵥ vec 8 x=1 → ∀ w∈radical tau (vec 8 x),f i ⬝ᵥ w=0) :
    subspaceLive f (radical tau (vec 8 x))+D.wt2 (vec 8 x)≤r := by
  classical
  let L := univ.filter fun i => ¬∀ w∈radical tau (vec 8 x),f i ⬝ᵥ w=0
  have hdis : Disjoint L (pointActive D x) := by
    apply Finset.disjoint_left.2
    intro i hi hk
    exact (Finset.mem_filter.1 hi).2 (hvan i (Finset.mem_filter.1 hk).2)
  have hh := Finset.card_le_univ (L∪pointActive D x)
  rw [Finset.card_union_of_disjoint hdis] at hh
  have hL : L.card=subspaceLive f (radical tau (vec 8 x)) := rfl
  have hK : (pointActive D x).card=D.wt2 (vec 8 x) := rfl
  rwa [hL,hK,Fintype.card_fin] at hh

theorem restrictedActive_rank_pos {r : ℕ} (hr : r≤18)
    (D : Decomp (Fin 8) (Fin 8) (Fin 8) r) (f : Fin r → V) (x : ℕ)
    (hl : 13≤subspaceLive f (radical tau (vec 8 x))) (hk : 6≤D.wt2 (vec 8 x)) :
    1≤(restrictedActive D f x).rank := by
  classical
  by_contra hn
  have h0 : (restrictedActive D f x).rank=0 := by omega
  have hbot : LinearMap.range (restrictedActive D f x).mulVecLin=⊥ :=
    Submodule.finrank_eq_zero.1 h0
  have hvan : ∀ i,D.b i ⬝ᵥ vec 8 x=1 → ∀ w∈radical tau (vec 8 x),f i ⬝ᵥ w=0 := by
    intro i hi
    apply (basisRows_mulVec_zero_iff _ _).1
    let k : pointActive D x := ⟨i,Finset.mem_filter.2 ⟨mem_univ _,hi⟩⟩
    have hc : restrictedActive D f x*ᵥPi.single k 1=0 := by
      apply (Submodule.mem_bot F2).1
      rw [← hbot]
      exact ⟨Pi.single k 1,rfl⟩
    have he : Tensor3.basisRows (radical tau (vec 8 x))*ᵥf i=
        restrictedActive D f x*ᵥPi.single k 1 := by
      rw [restrictedActive,← Matrix.mulVec_mulVec,Matrix.mulVec_single_one]
      rfl
    exact he.trans hc
  have hh := live_add_point_le_of_active_vanish D f x hvan
  omega

theorem actual_active_radical_defect {r : ℕ}
    (D : Decomp (Fin 8) (Fin 8) (Fin 8) r) (hD : D.eval=tau) (x : ℕ) :
    (tau.contract1 (vec 8 x)).rank+
      (restrictedActive D D.a x).rank+(restrictedActive D D.c x).rank≤D.wt2 (vec 8 x) := by
  classical
  let B := fullActive D D.a x
  let C := fullActive D D.c x
  let Q := Tensor3.basisRows (radical tau (vec 8 x))
  have hE : D.swap12.eval=tau := by rw [Decomp.eval_swap12,hD,tau_isSymm.swap12_eq]
  have hM : tau.contract1 (vec 8 x)=B*Cᵀ := by
    rw [← hE,D.swap12.contract1_eval_active]
    change (∑ t∈pointActive D x,Matrix.vecMulVec (D.a t) (D.c t))=B*Cᵀ
    rw [← Finset.sum_coe_sort]
    exact (colMat_mul_transpose (fun t : pointActive D x => D.a t)
      (fun t : pointActive D x => D.c t)).symm
  have hz := basisRows_radical tau_isSymm (vec 8 x) (radical tau (vec 8 x)) le_rfl
  have hh := matrix_radical_defect B C Q (by rw [← hM];exact hz.1) (by rw [← hM];exact hz.2)
  rw [← hM] at hh
  have hK : Fintype.card (pointActive D x)=D.wt2 (vec 8 x) := by
    rw [Fintype.card_coe]
    rfl
  change (tau.contract1 (vec 8 x)).rank+(restrictedActive D D.a x).rank+
    (restrictedActive D D.c x).rank≤Fintype.card (pointActive D x) at hh
  rwa [hK] at hh

/-- At six original selected point-active slots, both actual opposite
radical restriction ranks are one, without any line or normal-form premise. -/
theorem actual_live12_point6_active_both_rank_one {r : ℕ} (hr : r≤18)
    (D : Decomp (Fin 8) (Fin 8) (Fin 8) r) (hD : D.eval=tau)
    (x : ℕ) (hx : x∈rank4) (hrank : (tau.contract1 (vec 8 x)).rank=4)
    (hl : subspaceLive D.b (radical tau (vec 8 x))=12) (hk : D.wt2 (vec 8 x)=6) :
    (restrictedActive D D.a x).rank=1 ∧ (restrictedActive D D.c x).rank=1 := by
  have hf := actual_live12_opposite_lives_ge_thirteen hr D hD x hx hrank hl
  have ha := restrictedActive_rank_pos hr D D.a x hf.1 (by omega)
  have hc := restrictedActive_rank_pos hr D D.c x hf.2 (by omega)
  have hd := actual_active_radical_defect D hD x
  rw [hrank,hk] at hd
  omega

theorem actual_sem_slice_rank_four (x : ℕ) (hx : x∈rank4) (hs : x∉flagsL) :
    (tau.contract1 (vec 8 x)).rank=4 := by
  have hb : ∀ y∈rank4,y<256 := by
    intro y hy
    exact of_decide_eq_true (List.all_eq_true.1
      (show rank4.all (fun y => decide (y<256))=true by decide) y hy)
  obtain ⟨i,hi⟩ := actual_sem_contexts_cover ⟨x,hb x hx⟩ hx hs
  change (semContexts i).x=x at hi
  rw [← hi,rank_contract1_vec]
  exact (sem_contexts_ready i).1.2

theorem actual_sem_live12_opposite_lives_ge_thirteen {r : ℕ} (hr : r≤18)
    (D : Decomp (Fin 8) (Fin 8) (Fin 8) r) (hD : D.eval=tau)
    (x : ℕ) (hx : x∈rank4) (hs : x∉flagsL)
    (hl : subspaceLive D.b (radical tau (vec 8 x))=12) :
    13≤subspaceLive D.a (radical tau (vec 8 x)) ∧
    13≤subspaceLive D.c (radical tau (vec 8 x)) :=
  actual_live12_opposite_lives_ge_thirteen hr D hD x hx (actual_sem_slice_rank_four x hx hs) hl

theorem actual_sem_point6_active_both_rank_one {r : ℕ} (hr : r≤18)
    (D : Decomp (Fin 8) (Fin 8) (Fin 8) r) (hD : D.eval=tau)
    (x : ℕ) (hx : x∈rank4) (hs : x∉flagsL)
    (hl : subspaceLive D.b (radical tau (vec 8 x))=12) (hk : D.wt2 (vec 8 x)=6) :
    (restrictedActive D D.a x).rank=1 ∧ (restrictedActive D D.c x).rank=1 :=
  actual_live12_point6_active_both_rank_one hr D hD x hx (actual_sem_slice_rank_four x hx hs) hl hk

theorem actual_sem_point7_one_active_rank_one {r : ℕ} (hr : r≤18)
    (D : Decomp (Fin 8) (Fin 8) (Fin 8) r) (hD : D.eval=tau)
    (x : ℕ) (hx : x∈rank4) (hs : x∉flagsL)
    (hl : subspaceLive D.b (radical tau (vec 8 x))=12) (hk : D.wt2 (vec 8 x)=7) :
    (restrictedActive D D.a x).rank=1 ∨ (restrictedActive D D.c x).rank=1 := by
  have hf := actual_sem_live12_opposite_lives_ge_thirteen hr D hD x hx hs hl
  have ha := restrictedActive_rank_pos hr D D.a x hf.1 (by omega)
  have hc := restrictedActive_rank_pos hr D D.c x hf.2 (by omega)
  have hd := actual_active_radical_defect D hD x
  rw [actual_sem_slice_rank_four x hx hs,hk] at hd
  omega

end Sl3Rank.Sl3.Sem12Active
#print axioms Sl3Rank.Sl3.Sem12Active.actual_live12_opposite_lives_ge_thirteen
#print axioms Sl3Rank.Sl3.Sem12Active.live_add_point_le_of_active_vanish
#print axioms Sl3Rank.Sl3.Sem12Active.restrictedActive_rank_pos
#print axioms Sl3Rank.Sl3.Sem12Active.actual_active_radical_defect
#print axioms Sl3Rank.Sl3.Sem12Active.actual_live12_point6_active_both_rank_one
#print axioms Sl3Rank.Sl3.Sem12Active.actual_sem_slice_rank_four
#print axioms Sl3Rank.Sl3.Sem12Active.actual_sem_live12_opposite_lives_ge_thirteen
#print axioms Sl3Rank.Sl3.Sem12Active.actual_sem_point6_active_both_rank_one
#print axioms Sl3Rank.Sl3.Sem12Active.actual_sem_point7_one_active_rank_one
