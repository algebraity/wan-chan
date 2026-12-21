import Sl3Rank.LowerBound

namespace Sl3Rank.Sl3.Sem12CommonPoint
open Matrix Finset Bits
set_option maxHeartbeats 3500000

def firstSupport {r : ℕ} (D : Decomp (Fin 8) (Fin 8) (Fin 8) r) (y : Fin 8 → F2) : Finset (Fin r) :=
  univ.filter fun t => D.a t ⬝ᵥ y=1

def thirdSupport {r : ℕ} (D : Decomp (Fin 8) (Fin 8) (Fin 8) r) (y : Fin 8 → F2) : Finset (Fin r) :=
  univ.filter fun t => D.c t ⬝ᵥ y=1

def middleRSupport {r : ℕ} (D : Decomp (Fin 8) (Fin 8) (Fin 8) r)
    (R : Finset (Fin r)) (y : Fin 8 → F2) : Finset (Fin r) :=
  R.filter fun t => D.b t ⬝ᵥ y=1

/-- At a shared physical rank-four point, two opposite families supported
on the same six original slots must use all six slots if at least two
of those original middle columns evaluate nontrivially. -/
theorem original_common_point_first_support_six
    {r : ℕ} (D : Decomp (Fin 8) (Fin 8) (Fin 8) r) (hD : D.eval=tau)
    (R : Finset (Fin r)) (hR : R.card=6) (y : Fin 8 → F2)
    (hyRank : (tau.contract1 y).rank=4)
    (hA : firstSupport D y⊆R) (hC : thirdSupport D y⊆R)
    (hB : 2≤(middleRSupport D R y).card) : D.wt1 y=6 := by
  classical
  let A := firstSupport D y
  let C := thirdSupport D y
  let B := middleRSupport D R y
  have hAc : A.card=D.wt1 y := rfl
  have hCc : C.card=D.wt3 y := rfl
  have hAle : D.wt1 y≤6 := (Finset.card_le_card hA).trans_eq hR
  have hAfloor : 4≤D.wt1 y := by
    rw [← hyRank,← hD]
    exact D.rank_contract1_le_wt1 y
  let E := D.swap12.swap23.swap12
  have hE : E.eval=tau := by
    simp only [E,Decomp.eval_swap12,Decomp.eval_swap23,hD,tau_isSymm.swap12_eq,tau_isSymm.swap23_eq]
  have hCfloor : 4≤D.wt3 y := by
    change 4≤E.wt1 y
    rw [← hyRank,← hE]
    exact E.rank_contract1_le_wt1 y
  have hself : tau.contract1 y*ᵥy=0 := mem_radical.1 (self_mem_radical tau_isSymm tau_alt y)
  have hCbound (hzero : ∀ t∈A,D.c t ⬝ᵥ y=0) : D.wt3 y≤6-D.wt1 y := by
    have hsub : C⊆R\A := by
      intro t ht
      refine Finset.mem_sdiff.2 ⟨hC ht,?_⟩
      intro ha
      have h1 : D.c t ⬝ᵥ y=1 := (Finset.mem_filter.1 ht).2
      exact one_ne_zero (h1.symm.trans (hzero t ha))
    have hh := Finset.card_le_card hsub
    rw [Finset.card_sdiff_of_subset hA,hR,hAc,hCc] at hh
    exact hh
  have hA4 : D.wt1 y≠4 := by
    intro hfour
    have hzero : ∀ t∈A,D.c t ⬝ᵥ y=0 := by
      intro t ht
      exact (D.tight_slice y (by rw [hD];exact tau_isSymm.contract1_symm _)
        (by rw [hD,hyRank,hfour]) t (Finset.mem_filter.1 ht).2 y
        (by rw [hD];exact hself)).2
    have hh := hCbound hzero
    omega
  have hA5 : D.wt1 y≠5 := by
    intro hfive
    have hnear := D.near_tight_slice y (by rw [hD];exact tau_isSymm.contract1_symm _)
      (by rw [hD,hyRank,hfive])
    rcases hnear with hBzero | hCzero
    · have hsub : B⊆R\A := by
        intro t ht
        refine Finset.mem_sdiff.2 ⟨(Finset.mem_filter.1 ht).1,?_⟩
        intro ha
        have h1 : D.b t ⬝ᵥ y=1 := (Finset.mem_filter.1 ht).2
        have h0 := hBzero t (Finset.mem_filter.1 ha).2 y (by rw [hD];exact hself)
        exact one_ne_zero (h1.symm.trans h0)
      have hh := Finset.card_le_card hsub
      rw [Finset.card_sdiff_of_subset hA,hR,hAc] at hh
      change 2≤B.card at hB
      omega
    · have hh := hCbound (fun t ht => hCzero t (Finset.mem_filter.1 ht).2 y
        (by rw [hD];exact hself))
      omega
  omega

theorem original_common_point_both_supports_six
    {r : ℕ} (D : Decomp (Fin 8) (Fin 8) (Fin 8) r) (hD : D.eval=tau)
    (R : Finset (Fin r)) (hR : R.card=6) (y : Fin 8 → F2)
    (hyRank : (tau.contract1 y).rank=4)
    (hA : firstSupport D y⊆R) (hC : thirdSupport D y⊆R)
    (hB : 2≤(middleRSupport D R y).card) :
    firstSupport D y=R ∧ thirdSupport D y=R := by
  have ha := original_common_point_first_support_six D hD R hR y hyRank hA hC hB
  let E := D.swap12.swap23.swap12
  have hE : E.eval=tau := by
    simp only [E,Decomp.eval_swap12,Decomp.eval_swap23,hD,tau_isSymm.swap12_eq,tau_isSymm.swap23_eq]
  have hc := original_common_point_first_support_six E hE R hR y hyRank hC hA hB
  have hAc : (firstSupport D y).card=6 := ha
  have hCc : (thirdSupport D y).card=6 := hc
  exact ⟨Finset.eq_of_subset_of_card_le hA (by omega),
    Finset.eq_of_subset_of_card_le hC (by omega)⟩

/-- The common-point six-support conclusion forces an equality of full
original middle columns, retaining all eight coordinates. -/
theorem original_common_point_full_middle_sum_zero
    {r : ℕ} (D : Decomp (Fin 8) (Fin 8) (Fin 8) r) (hD : D.eval=tau)
    (R : Finset (Fin r)) (hR : R.card=6) (y : Fin 8 → F2)
    (hyRank : (tau.contract1 y).rank=4)
    (hA : firstSupport D y⊆R) (hC : thirdSupport D y⊆R)
    (hB : 2≤(middleRSupport D R y).card) : (∑ t∈R,D.b t)=0 := by
  classical
  obtain ⟨hAs,hCs⟩ := original_common_point_both_supports_six D hD R hR y hyRank hA hC hB
  funext j
  simp only [Finset.sum_apply,Pi.zero_apply]
  have hform := tau_alt y (Pi.single j 1)
  rw [← tau_isSymm.form_swap23,← hD,D.form_eval] at hform
  simp only [dotProduct_single,mul_one] at hform
  have hinside : (∑ t∈R,(D.a t ⬝ᵥ y)*D.b t j*(D.c t ⬝ᵥ y))=∑ t∈R,D.b t j := by
    apply Finset.sum_congr rfl
    intro t ht
    have ha := (Finset.mem_filter.1 (hAs.symm ▸ ht)).2
    have hc := (Finset.mem_filter.1 (hCs.symm ▸ ht)).2
    rw [ha,hc,one_mul,mul_one]
  have hdrop : (∑ t∈R,(D.a t ⬝ᵥ y)*D.b t j*(D.c t ⬝ᵥ y))=
      ∑ t : Fin r,(D.a t ⬝ᵥ y)*D.b t j*(D.c t ⬝ᵥ y) := by
    apply Finset.sum_subset (Finset.subset_univ R)
    intro t ht hn
    have hA0 : D.a t ⬝ᵥ y=0 := by
      apply (F2.eq_zero_or_eq_one _).resolve_right
      intro h1
      exact hn (hAs ▸ Finset.mem_filter.2 ⟨mem_univ _,h1⟩)
    rw [hA0,zero_mul,zero_mul]
  exact hinside.symm.trans (hdrop.trans hform)

end Sl3Rank.Sl3.Sem12CommonPoint
#print axioms Sl3Rank.Sl3.Sem12CommonPoint.original_common_point_first_support_six
#print axioms Sl3Rank.Sl3.Sem12CommonPoint.original_common_point_both_supports_six
#print axioms Sl3Rank.Sl3.Sem12CommonPoint.original_common_point_full_middle_sum_zero
