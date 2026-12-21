import sl3_F_2.plane65_capacity12_18.Generic

namespace Sl3Rank
open Matrix Finset
set_option maxHeartbeats 1000000

theorem binary_eval_nonzero (u : Fin 2 → F2) (i : Fin 3) (h : binaryPointEval u i=1) : u≠0 := by
  intro he
  subst u
  fin_cases i <;> simp [binaryPointEval] at h

theorem binary_group_nonzero (f : Fin 18 → Fin 2 → F2) (S : Finset (Fin 18))
    (hS : 7≤S.card) (hL : 12≤binaryLive f) : ∃ t∈S,f t≠0 := by
  classical
  by_contra hn
  push Not at hn
  have hs : S⊆binaryZero f := fun t ht => mem_filter.2 ⟨mem_univ t,hn t ht⟩
  have hc := card_le_card hs
  have hz := binaryZero_card f
  omega

/-- In a twelve-live 8,8,8 binary profile each nonzero color occurs four times. -/
theorem binary_color_multiplicity (f : Fin 18 → Fin 2 → F2)
    (hL : binaryLive f=12) (hw : ∀ i,binaryWeight f i=8)
    (u : Fin 2 → F2) (hu : u≠0) : (univ.filter fun t => f t=u).card=4 := by
  classical
  obtain ⟨i,hi⟩ := binary_kernel_point u
  let S := univ.filter fun t => f t=u
  have hd : Disjoint S (binaryActive f i) := by
    rw [disjoint_left]
    intro t ht ha
    have he := (mem_filter.1 ht).2
    have hh := (mem_filter.1 ha).2
    rw [he,hi] at hh
    exact zero_ne_one hh
  have he : S∪binaryActive f i=univ.filter fun t => f t≠0 := by
    ext t
    simp only [S,binaryActive,mem_union,mem_filter,mem_univ,true_and]
    exact (by decide +kernel : ∀ (u v : Fin 2 → F2) (i : Fin 3),u≠0 →
      binaryPointEval u i=0 → ((v=u ∨ binaryPointEval v i=1) ↔ v≠0)) u (f t) i hu hi
  have hc := card_union_of_disjoint hd
  rw [he] at hc
  change binaryLive f=S.card+binaryWeight f i at hc
  have hh := hw i
  change S.card=4
  omega

/-- Six or more nonzero columns from such a profile have restriction rank two. -/
theorem binary_large_group_rank_two (f : Fin 18 → Fin 2 → F2) (S : Finset (Fin 18))
    (hS : 6≤S.card) (hL : binaryLive f=12) (hw : ∀ i,binaryWeight f i=8)
    (hn : ∀ t∈S,f t≠0) :
    2≤Matrix.rank (fun i (t : S) => f t i : Matrix (Fin 2) S F2) := by
  classical
  let B : Matrix (Fin 2) S F2 := fun i t => f t i
  by_contra hl
  change ¬2≤B.rank at hl
  obtain ⟨q,hq⟩ := card_pos.1 (show 0<S.card by omega)
  let s : S := ⟨q,hq⟩
  have hsame : ∀ t : S,f t=f q := by
    intro t
    exact binary_rank_one_columns_equal B (by omega) t s (hn t t.property) (hn q hq)
  have hsub : S⊆univ.filter fun t => f t=f q := by
    intro t ht
    exact mem_filter.2 ⟨mem_univ t,hsame ⟨t,ht⟩⟩
  have hc := card_le_card hsub
  have hm := binary_color_multiplicity f hL hw (f q) (hn q hq)
  omega

/-- Local rank-one opposite restrictions on every first-family active point
force one opposite tight direction when the first family is twelve-live. -/
theorem binary_tight_of_local_lines (a b : Fin 18 → Fin 2 → F2)
    (hA : binaryLive a=12) (hB : 12≤binaryLive b)
    (hf : ∀ i,6≤binaryWeight b i)
    (hlines : ∀ (i : Fin 3) (s t : Fin 18),binaryPointEval (a s) i=1 →
      binaryPointEval (a t) i=1 → b s≠0 → b t≠0 → b s=b t) :
    ∃ i,binaryWeight b i=6 := by
  classical
  let S := univ.filter fun t => a t≠0
  obtain ⟨q,hq,hbq⟩ := binary_group_nonzero b S (by change 7≤binaryLive a;omega) hB
  have haq : a q≠0 := (mem_filter.1 hq).2
  have hcommon : ∀ t,a t≠0 → b t≠0 → b t=b q := by
    intro t hat hbt
    obtain ⟨i,ht,hq⟩ := binary_shared_support (a t) (a q) hat haq
    exact hlines i t q ht hq hbt hbq
  obtain ⟨i,hi⟩ := binary_kernel_point (b q)
  have hsub : binaryActive b i⊆binaryZero a := by
    intro t ht
    have he := (mem_filter.1 ht).2
    have hbt := binary_eval_nonzero (b t) i he
    apply mem_filter.2
    refine ⟨mem_univ t,?_⟩
    by_contra hat
    rw [hcommon t hat hbt,hi] at he
    exact zero_ne_one he
  have hc := card_le_card hsub
  have hz := binaryZero_card a
  have hh := hf i
  change binaryWeight b i≤_ at hc
  exact ⟨i,by omega⟩

end Sl3Rank
#print axioms Sl3Rank.binary_large_group_rank_two
#print axioms Sl3Rank.binary_tight_of_local_lines
