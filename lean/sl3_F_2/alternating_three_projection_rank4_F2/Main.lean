import sl3_F_2.alternating_three_projection_rank4_F2.Records
import Sl3Rank.Sat.BuilderSpecs

namespace Sl3Rank.AltThree.ProjectionTwo
open Matrix Bits Finset Sat
set_option maxHeartbeats 1800000
set_option maxRecDepth 100000

theorem slice_eval_mem {r : ℕ} (D : Decomp (Fin 3) (Fin 2) (Fin 3) r) (i : Fin 3) :
    slice D.eval i∈productSpan D.b D.c := by
  have hh : slice D.eval i=∑ t,D.a t i • product (D.b t) (D.c t) := by
    funext j
    simp only [slice,Decomp.eval,Finset.sum_apply,Pi.smul_apply,smul_eq_mul,product]
    apply Finset.sum_congr rfl
    intro t _
    ring
  rw [hh]
  apply Submodule.sum_mem
  intro t _
  exact Submodule.smul_mem _ _ (Submodule.subset_span ⟨t,rfl⟩)

theorem Rec.decomposition_length_ge_four {r : ℕ} (p : Rec) (hp : p.good)
    (D : Decomp (Fin 3) (Fin 2) (Fin 3) r) (hD : D.eval=projectedTensor p.a p.b) : 4≤r := by
  classical
  let S := spanL 6 p.slices
  let Q := productSpan D.b D.c
  let R := spanL 6 p.rankone
  have hSdim : Module.finrank F2 S=3 := by
    change Module.finrank F2 (spanL 6 p.slices)=3
    rw [← rankRows_eq]
    exact hp.2.2.2.2.1
  have hRdim : Module.finrank F2 R≤2 := by
    change Module.finrank F2 (spanL 6 p.rankone)≤2
    rw [← rankRows_eq]
    exact hp.2.2.2.2.2.1
  have hSQ : S≤Q := by
    apply spanL_le_iff.2
    intro m hm
    obtain ⟨i,hi⟩ := List.mem_iff_get.1 hm
    have hi3 : i.val<3 := by simpa only [hp.2.2.2.1] using i.isLt
    have hs := hp.2.2.2.2.2.2.2.1 (⟨i.val,hi3⟩ : Fin 3)
    have hget : p.slices.getD i.val 0=m := by
      rw [getD_of_lt p.slices 0 i.isLt]
      simpa only [List.get_eq_getElem] using hi
    rw [hget,← hD] at hs
    rw [← hs]
    exact slice_eval_mem D ⟨i.val,hi3⟩
  have hQdim : Module.finrank F2 Q≤r := by
    have hh := finrank_range_le_card (R := F2) (M := V6) (fun t : Fin r => product (D.b t) (D.c t))
    change Module.finrank F2 Q≤Fintype.card (Fin r) at hh
    simp only [Fintype.card_fin] at hh
    exact hh
  by_contra hn
  have heq : S=Q := Submodule.eq_of_le_of_finrank_le hSQ (by
    change Module.finrank F2 Q≤Module.finrank F2 S
    omega)
  have hQR : Q≤R := by
    apply Submodule.span_le.2
    rintro v ⟨t,rfl⟩
    apply p.rankone_mem hp
    change product (D.b t) (D.c t)∈S
    rw [heq]
    exact Submodule.subset_span ⟨t,rfl⟩
  have hd := Submodule.finrank_mono (hSQ.trans hQR)
  omega

theorem decomposition_length_ge_four {r : ℕ} (a b : ℕ) (ha0 : 0<a) (ha : a<8)
    (hb0 : 0<b) (hb : b<8) (hab : a≠b) (D : Decomp (Fin 3) (Fin 2) (Fin 3) r)
    (hD : D.eval=projectedTensor a b) : 4≤r := by
  have hh := records_cover ⟨a,ha⟩ ⟨b,hb⟩ ha0 hb0 hab
  obtain ⟨p,hp,heq⟩ := List.any_eq_true.1 hh
  have heq := of_decide_eq_true heq
  exact p.decomposition_length_ge_four (p.good_of_ready (List.all_eq_true.1 records_ready p hp))
    D (by simpa only [heq.1,heq.2] using hD)

theorem rank_ge_four (a b : ℕ) (ha0 : 0<a) (ha : a<8) (hb0 : 0<b) (hb : b<8) (hab : a≠b) :
    4≤(projectedTensor a b).rank := by
  obtain ⟨D,hD⟩ := Tensor3.hasRankLE_rank (projectedTensor a b)
  exact decomposition_length_ge_four a b ha0 ha hb0 hb hab D hD

/-- An explicit four-term positive control for the canonical two-row projection. -/
def canonicalUpper : Decomp (Fin 3) (Fin 2) (Fin 3) 4 :=
  ⟨fun t => vec 3 (([1,1,2,4] : List ℕ).getD t.val 0),
   fun t => vec 2 (([1,2,1,2] : List ℕ).getD t.val 0),
   fun t => vec 3 (([2,1,4,4] : List ℕ).getD t.val 0)⟩

theorem canonicalUpper_eval : canonicalUpper.eval=projectedTensor 1 2 := by decide +kernel

theorem canonical_rank_eq_four : (projectedTensor 1 2).rank=4 :=
  le_antisymm (Tensor3.rank_le_of_hasRankLE ⟨canonicalUpper,canonicalUpper_eval⟩)
    (rank_ge_four 1 2 (by omega) (by omega) (by omega) (by omega) (by omega))

end Sl3Rank.AltThree.ProjectionTwo
#print axioms Sl3Rank.AltThree.ProjectionTwo.rank_ge_four

#print axioms Sl3Rank.AltThree.ProjectionTwo.canonical_rank_eq_four
