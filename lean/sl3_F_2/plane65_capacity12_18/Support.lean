import sl3_F_2.plane65_capacity11_19.Basic

namespace Sl3Rank
open Finset
set_option maxHeartbeats 400000

theorem three_disjoint_sevens_impossible (A B C : Finset (Fin 18))
    (hA : A.card=7) (hB : B.card=7) (hC : C.card=7)
    (hAB : Disjoint A B) (hAC : Disjoint A C) (hBC : Disjoint B C) : False := by
  have h := card_le_univ (A∪B∪C)
  rw [card_union_of_disjoint (Finset.disjoint_union_left.mpr ⟨hAC,hBC⟩),
    card_union_of_disjoint hAB,hA,hB,hC,Fintype.card_fin] at h
  omega

/-- Two seven-slot near supports covering one eleven-live family must choose
different opposite zero sets. Equal cardinalities then separate both sets
from the first family's zero set. -/
theorem near_two_support_separation (ZA ZB ZC S T : Finset (Fin 18))
    (hZA : ZA.card=7) (hZB : ZB.card=7) (hZC : ZC.card=7)
    (hS : S.card=7) (hT : T.card=7) (hunion : S∪T=univ\ZA)
    (hcS : S⊆ZB ∨ S⊆ZC) (hcT : T⊆ZB ∨ T⊆ZC) :
    Disjoint ZA ZB ∧ Disjoint ZA ZC := by
  have hST : (S∪T).card=11 := by
    rw [hunion,card_sdiff_of_subset (subset_univ _),card_univ,Fintype.card_fin,hZA]
  have hdisjS : Disjoint ZA S := by
    rw [disjoint_left]
    intro t hza hs
    have ht : t∈univ\ZA := by rw [← hunion];exact mem_union_left T hs
    exact (mem_sdiff.1 ht).2 hza
  have hdisjT : Disjoint ZA T := by
    rw [disjoint_left]
    intro t hza ht
    have hh : t∈univ\ZA := by rw [← hunion];exact mem_union_right S ht
    exact (mem_sdiff.1 hh).2 hza
  rcases hcS with hsB | hsC <;> rcases hcT with htB | htC
  · have h := card_le_card (union_subset hsB htB)
    omega
  · have heS : S=ZB := eq_of_subset_of_card_le hsB (by omega)
    have heT : T=ZC := eq_of_subset_of_card_le htC (by omega)
    exact ⟨heS ▸ hdisjS,heT ▸ hdisjT⟩
  · have heS : S=ZC := eq_of_subset_of_card_le hsC (by omega)
    have heT : T=ZB := eq_of_subset_of_card_le htB (by omega)
    exact ⟨heT ▸ hdisjT,heS ▸ hdisjS⟩
  · have h := card_le_card (union_subset hsC htC)
    omega

theorem two_near_families_impossible (ZA ZB ZC S T U V : Finset (Fin 18))
    (hZA : ZA.card=7) (hZB : ZB.card=7) (hZC : ZC.card=7)
    (hS : S.card=7) (hT : T.card=7) (hU : U.card=7) (hV : V.card=7)
    (hST : S∪T=univ\ZA) (hUV : U∪V=univ\ZB)
    (hcS : S⊆ZB ∨ S⊆ZC) (hcT : T⊆ZB ∨ T⊆ZC)
    (hcU : U⊆ZA ∨ U⊆ZC) (hcV : V⊆ZA ∨ V⊆ZC) : False := by
  obtain ⟨hab,hac⟩ := near_two_support_separation ZA ZB ZC S T hZA hZB hZC hS hT hST hcS hcT
  obtain ⟨hba,hbc⟩ := near_two_support_separation ZB ZA ZC U V hZB hZA hZC hU hV hUV hcU hcV
  exact three_disjoint_sevens_impossible ZA ZB ZC hZA hZB hZC hab hac hbc

end Sl3Rank
#print axioms Sl3Rank.two_near_families_impossible
