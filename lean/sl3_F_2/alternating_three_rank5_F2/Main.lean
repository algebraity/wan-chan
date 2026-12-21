import sl3_F_2.alternating_three_rank5_F2.Dimension

namespace Sl3Rank.AltThree
open Matrix Bits Finset
set_option maxHeartbeats 1500000
set_option maxRecDepth 100000

def sliceCodes : Fin 3 → ℕ := ![10,68,160]
def tensor : Tensor3 (Fin 3) (Fin 3) (Fin 3) := fun i j k => bitF (sliceCodes i) (3*j.val+k.val)
def sliceVector (T : Tensor3 (Fin 3) (Fin 3) (Fin 3)) (i : Fin 3) : V9 :=
  fun p => T i (Fin.ofNat 3 (p.val/3)) (Fin.ofNat 3 (p.val%3))

theorem slice_tensor : ∀ i : Fin 3,sliceVector tensor i=vec 9 (sliceCodes i) := by decide +kernel

theorem slice_eval_mem {r : ℕ} (D : Decomp (Fin 3) (Fin 3) (Fin 3) r) (i : Fin 3) :
    sliceVector D.eval i∈productSpan D.b D.c := by
  have he : sliceVector D.eval i=∑ t,D.a t i • productVector (D.b t) (D.c t) := by
    funext p
    simp only [sliceVector,Decomp.eval,Finset.sum_apply,Pi.smul_apply,smul_eq_mul,productVector]
    apply Finset.sum_congr rfl
    intro t _
    ring
  rw [he]
  apply Submodule.sum_mem
  intro t _
  exact Submodule.smul_mem _ _ (Submodule.subset_span ⟨t,rfl⟩)

theorem tensor_alt_contained {r : ℕ} (D : Decomp (Fin 3) (Fin 3) (Fin 3) r) (hD : D.eval=tensor) :
    altSpace≤productSpan D.b D.c := by
  apply spanL_le_iff.2
  intro m hm
  simp only [altCodes,List.mem_cons,List.not_mem_nil,or_false] at hm
  rcases hm with rfl | rfl | rfl
  · rw [← show sliceCodes 0=10 by rfl,← slice_tensor,← hD]
    exact slice_eval_mem D 0
  · rw [← show sliceCodes 1=68 by rfl,← slice_tensor,← hD]
    exact slice_eval_mem D 1
  · rw [← show sliceCodes 2=160 by rfl,← slice_tensor,← hD]
    exact slice_eval_mem D 2

theorem decomposition_length_ge_five {r : ℕ} (D : Decomp (Fin 3) (Fin 3) (Fin 3) r)
    (hD : D.eval=tensor) : 5≤r := by
  have hf := productSpan_dim_ge_five D.b D.c (tensor_alt_contained D hD)
  have hh := finrank_range_le_card (R := F2) (fun t => productVector (D.b t) (D.c t))
  change Module.finrank F2 (productSpan D.b D.c)≤Fintype.card (Fin r) at hh
  simpa only [Fintype.card_fin] using hf.trans hh

theorem rank_ge_five : 5≤tensor.rank := by
  obtain ⟨D,hD⟩ := Tensor3.hasRankLE_rank tensor
  exact decomposition_length_ge_five D hD

def upper : Decomp (Fin 3) (Fin 3) (Fin 3) 5 :=
  ⟨fun t => vec 3 (([2,5,4,3,7] : List ℕ).getD t.val 0),
   fun t => vec 3 (([1,6,2,5,4] : List ℕ).getD t.val 0),
   fun t => vec 3 (([6,1,5,2,3] : List ℕ).getD t.val 0)⟩

theorem upper_eval : upper.eval=tensor := by decide +kernel

theorem rank_eq_five : tensor.rank=5 :=
  le_antisymm (Tensor3.rank_le_of_hasRankLE ⟨upper,upper_eval⟩) rank_ge_five

end Sl3Rank.AltThree
#print axioms Sl3Rank.AltThree.rank_eq_five
