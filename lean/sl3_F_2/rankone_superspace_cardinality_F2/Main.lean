import sl3_F_2.alternating_three_rank5_F2.Main

namespace Sl3Rank.AltThree
open Matrix Bits Finset
set_option maxHeartbeats 1600000
set_option maxRecDepth 100000

noncomputable def rankOnePoints (P : Submodule F2 V9) : Finset V9 := by
  classical
  exact univ.filter fun w => w≠0 ∧ w∈P ∧ ∃ a b : V3,productVector a b=w

def transposeVector (v : V9) : V9 := fun i => v (Fin.ofNat 9 (3*(i.val%3)+i.val/3))

theorem transpose_product (a b : V3) : transposeVector (productVector a b)=productVector b a := by
  funext i
  fin_cases i <;> simp [transposeVector,productVector,mul_comm]

theorem rankOnePoints_facts (P : Submodule F2 V9) (v : V9) (hv : v∈rankOnePoints P) :
    v≠0 ∧ v∈P ∧ ∃ a b : V3,productVector a b=v := by
  classical
  exact (mem_filter.1 hv).2

theorem rankOnePoints_image_ne_zero (P : Submodule F2 V9) (v : V9) (hv : v∈rankOnePoints P) :
    sigma v≠0 := by
  obtain ⟨hv0,hvP,a,b,hab⟩ := rankOnePoints_facts P v hv
  intro hh
  rw [← hab] at hh
  exact hv0 (hab.symm.trans (product_zero_image a b hh))

theorem rankOnePoints_fibre_card_le_two (P : Submodule F2 V9) (z : V6) :
    ((rankOnePoints P).filter fun w => sigma w=z).card≤2 := by
  classical
  let C := (rankOnePoints P).filter fun w => sigma w=z
  change C.card≤2
  by_cases hne : C.Nonempty
  · obtain ⟨v,hv⟩ := hne
    obtain ⟨hvC,hvz⟩ := mem_filter.1 hv
    obtain ⟨hv0,hvP,a,b,hab⟩ := rankOnePoints_facts P v hvC
    have hsub : C⊆{v,transposeVector v} := by
      intro w hw
      obtain ⟨hwC,hwz⟩ := mem_filter.1 hw
      obtain ⟨hw0,hwP,c,d,hcd⟩ := rankOnePoints_facts P w hwC
      have heq : sigma (productVector c d)=sigma (productVector a b) := by rw [hcd,hab,hwz,hvz]
      rcases product_fibre c d a b heq with h1 | h2
      · exact mem_insert.2 (Or.inl (hcd.symm.trans (h1.trans hab)))
      · have ht : productVector b a=transposeVector v := by rw [← transpose_product,hab]
        exact mem_insert.2 (Or.inr (mem_singleton.2 (hcd.symm.trans (h2.trans ht))))
    have hc := card_le_card hsub
    have hp : ({v,transposeVector v} : Finset V9).card≤2 := by
      rcases card_pair_eq_one_or_two (a := v) (b := transposeVector v) with h | h <;> omega
    exact hc.trans hp
  · have hz : C=∅ := not_nonempty_iff_eq_empty.1 hne
    rw [hz];simp

/-- Any binary five-dimensional superspace of Alt3 has at most six
nonzero rank-one matrices, without an enumerated superspace catalogue. -/
theorem dimension_five_rankOnePoints_le_six (P : Submodule F2 V9) (hAlt : altSpace≤P)
    (hP : Module.finrank F2 P=5) : (rankOnePoints P).card≤6 := by
  classical
  let f := sigma.domRestrict P
  let U := LinearMap.range f
  have hk : LinearMap.ker f=altSpace.comap P.subtype := by
    change (LinearMap.ker sigma).comap P.subtype=altSpace.comap P.subtype
    rw [sigma_ker]
  have hkdim : Module.finrank F2 (LinearMap.ker f)=3 := by
    rw [hk,(Submodule.comapSubtypeEquivOfLe hAlt).finrank_eq,alt_dimension]
  have hnull := LinearMap.finrank_range_add_finrank_ker f
  have hUdim : Module.finrank F2 U=2 := by change Module.finrank F2 (LinearMap.range f)=2;omega
  have hUcard : Fintype.card U=4 := by
    rw [Module.card_eq_pow_finrank (K := F2) (V := U),hUdim]
    norm_num [F2,ZMod.card]
  let J : Finset V6 := (univ : Finset U).image Subtype.val
  have hJcard : J.card=4 := by
    change ((univ : Finset U).image Subtype.val).card=4
    rw [card_image_of_injective _ Subtype.val_injective,card_univ,hUcard]
  have hJzero : (0 : V6)∈J := mem_image.2 ⟨(0 : U),mem_univ _,rfl⟩
  have hJerase : (J.erase 0).card=3 := by rw [card_erase_of_mem hJzero,hJcard]
  have hsub : (rankOnePoints P).image sigma⊆J.erase 0 := by
    intro z hz
    obtain ⟨v,hv,rfl⟩ := mem_image.1 hz
    refine mem_erase.2 ⟨rankOnePoints_image_ne_zero P v hv,?_⟩
    have hvP := (rankOnePoints_facts P v hv).2.1
    have hu : sigma v∈U := ⟨⟨v,hvP⟩,rfl⟩
    exact mem_image.2 ⟨⟨sigma v,hu⟩,mem_univ _,rfl⟩
  have himcard : ((rankOnePoints P).image sigma).card≤3 := by
    have hh := card_le_card hsub
    rwa [hJerase] at hh
  calc
    (rankOnePoints P).card = ∑ z∈(rankOnePoints P).image sigma,
        ((rankOnePoints P).filter fun w => sigma w=z).card := card_eq_sum_card_image sigma _
    _ ≤ ∑ z∈(rankOnePoints P).image sigma,2 := sum_le_sum (fun z _ => rankOnePoints_fibre_card_le_two P z)
    _ ≤ 6 := by simp only [sum_const_nat];omega

end Sl3Rank.AltThree
#print axioms Sl3Rank.AltThree.dimension_five_rankOnePoints_le_six
