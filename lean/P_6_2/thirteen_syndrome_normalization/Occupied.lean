import P_6_2.thirteen_syndrome_normalization.Multiplicity

namespace TanukiP62.ThirteenSyndrome
open DistinctOutputProfile PrefixRefinedCode
noncomputable section
set_option maxHeartbeats 0
set_option maxRecDepth 100000

/-- A literal strengthening of the checked coset count, using its four
explicit points rather than a cardinality calculation in the code layer. -/
theorem forbidden_b2_coset : ∀ (i j : Fin 6),i≠j → ∀ x : LabelWord,
    ¬ (x ∈ b3 ∧ xorWord x (b2Points i) ∈ b3 ∧ xorWord x (b2Points j) ∈ b3 ∧
      xorWord (xorWord x (b2Points i)) (b2Points j) ∈ b3) := by
  decide +kernel

theorem separated_b3_indices : ∀ i j : Fin 26,b3Points i ∉ linePlane →
    xorWord (b3Points i) (b3Points j) ∈ uniqueLine → False := by
  decide +kernel

theorem separated_b3 (x y : LabelWord) (hx : x ∈ b3) (hy : y ∈ b3)
    (ho : x ∉ linePlane) (hd : xorWord x y ∈ uniqueLine) : False := by
  obtain ⟨i,_,hi⟩ := Finset.mem_image.mp hx
  obtain ⟨j,_,hj⟩ := Finset.mem_image.mp hy
  subst x y
  exact separated_b3_indices i j ho hd

/-- A weight-three affine four-point coset cannot have two distinct
weight-two direction labels. All original slot supports are retained. -/
theorem no_affine_four_low_three (m : Model) (z a b : m.syndrome.ker)
    (ha : a≠0) (hb : b≠0) (hab : a≠b)
    (hwa : naturalWeight a≤2) (hwb : naturalWeight b≤2)
    (hthree : ∀ c ∈ ({z,z+a,z+b,z+a+b} : Finset m.syndrome.ker),
      c≠0 ∧ naturalWeight c≤3) : False := by
  classical
  have hla := label_in_b2 m a ha hwa
  have hlb := label_in_b2 m b hb hwb
  obtain ⟨i,_,hi⟩ := Finset.mem_image.mp hla
  obtain ⟨j,_,hj⟩ := Finset.mem_image.mp hlb
  have hij : i≠j := by
    intro h
    apply hab
    apply label_word_injective m
    exact hi.symm.trans (h ▸ hj)
  have hno := forbidden_b2_coset i j hij (labelWord m z)
  rw [hi,hj] at hno
  have hc (c : m.syndrome.ker) (h : c ∈ ({z,z+a,z+b,z+a+b} : Finset m.syndrome.ker)) :
      labelWord m c ∈ b3 := label_in_b3 m c (hthree c h).1 (hthree c h).2
  apply hno
  refine ⟨hc z (by simp),?_,?_,?_⟩
  · simpa only [label_word_add] using hc (z+a) (by simp)
  · simpa only [label_word_add] using hc (z+b) (by simp)
  · simpa only [label_word_add] using hc (z+a+b) (by simp)

/-- Any finite collection of distinct weight-two words has size at most six.
A triple contributes three of these words and each disjoint double one. -/
theorem weight_two_collection_bound (m : Model) (s : Finset m.syndrome.ker)
    (h : ∀ z ∈ s,z≠0 ∧ naturalWeight z≤2) : s.card≤6 := by
  classical
  have hs : s.image (labelWord m) ⊆ b2 := by
    intro q hq
    obtain ⟨z,hz,he⟩ := Finset.mem_image.mp hq
    rw [← he]
    exact label_in_b2 m z (h z hz).1 (h z hz).2
  have hc := Finset.card_le_card hs
  rw [Finset.card_image_of_injective _ (label_word_injective m),b2_card] at hc
  exact hc

#print axioms forbidden_b2_coset
#print axioms separated_b3
#print axioms no_affine_four_low_three
#print axioms weight_two_collection_bound
end
end TanukiP62.ThirteenSyndrome
