import P_6_2.thirteen_syndrome_normalization.Classes
import Mathlib.Data.Finset.Powerset

open scoped BigOperators
namespace TanukiP62.ThirteenSyndrome
open DistinctOutputProfile PrefixRefinedCode
noncomputable section
set_option maxHeartbeats 0
set_option linter.constructorNameAsVariable false

theorem indicator_pair (i j : Fin 13) (h : i≠j) : indicator {i,j}=pair i j := by
  funext s
  by_cases hi : s=i <;> by_cases hj : s=j <;> simp_all [indicator,pair,slotUnit,Pi.single_apply]

private theorem pair_family_disjoint (m : Model) :
    (heavy m : Set Syndrome).PairwiseDisjoint (fun p => (positions m p).powersetCard 2) := by
  classical
  intro p _ q _ hn
  apply Finset.disjoint_left.mpr
  intro t hp hq
  have hp' := Finset.mem_powersetCard.mp hp
  have hq' := Finset.mem_powersetCard.mp hq
  obtain ⟨i,hi⟩ := Finset.card_pos.mp (by omega : 0<t.card)
  apply hn
  exact ((mem_positions m p i).mp (hp'.1 hi)).symm.trans
    ((mem_positions m q i).mp (hq'.1 hi))

def pairSupports (m : Model) : Finset (Finset (Fin 13)) := by
  classical
  exact (heavy m).biUnion (fun p => (positions m p).powersetCard 2)

theorem pairSupports_weight_kernel (m : Model) (t : Finset (Fin 13))
    (ht : t ∈ pairSupports m) : t.card=2 ∧ indicator t ∈ m.syndrome.ker := by
  classical
  simp only [pairSupports,Finset.mem_biUnion] at ht
  obtain ⟨p,_,hp⟩ := ht
  simp only [Finset.mem_powersetCard] at hp
  obtain ⟨hs,hc⟩ := hp
  refine ⟨hc,?_⟩
  obtain ⟨i,j,hij,rfl⟩ := Finset.card_eq_two.mp hc
  rw [indicator_pair i j hij]
  apply pair_kernel m i j
  exact ((mem_positions m p i).mp (hs (by simp))).trans
    ((mem_positions m p j).mp (hs (by simp))).symm

theorem weight_two_support_collection_bound (m : Model) (s : Finset (Finset (Fin 13)))
    (h : ∀ t ∈ s,t.card=2 ∧ indicator t ∈ m.syndrome.ker) : s.card≤6 := by
  classical
  let f : s → m.syndrome.ker := fun t => ⟨indicator t.val,(h t.val t.property).2⟩
  have hi : Function.Injective f := by
    intro t u he
    exact Subtype.ext (indicator_injective (congrArg Subtype.val he))
  have hw : ∀ z ∈ s.attach.image f,z≠0 ∧ naturalWeight z≤2 := by
    intro z hz
    obtain ⟨t,_,he⟩ := Finset.mem_image.mp hz
    rw [← he]
    have hh : naturalWeight (f t : Slots)=2 := by
      change naturalWeight (indicator t.val)=2
      rw [indicator_weight]
      exact (h t.val t.property).1
    refine ⟨?_,hh.le⟩
    intro he
    rw [he] at hh
    simp [naturalWeight] at hh
  have hb := weight_two_collection_bound m (s.attach.image f) hw
  rw [Finset.card_image_of_injective _ hi,Finset.card_attach] at hb
  exact hb

theorem pairSupports_bound (m : Model) : (pairSupports m).card≤6 :=
  weight_two_support_collection_bound m (pairSupports m) (pairSupports_weight_kernel m)

theorem pairSupports_card (m : Model) :
    (pairSupports m).card=∑ p ∈ heavy m,Nat.choose (positions m p).card 2 := by
  classical
  rw [pairSupports,Finset.card_biUnion (pair_family_disjoint m)]
  apply Finset.sum_congr rfl
  intro p _
  exact Finset.card_powersetCard _ _

theorem triple_point_heavy (m : Model) (p : Syndrome) (hp : (positions m p).card=3) : p ∈ heavy m := by
  classical
  obtain ⟨i,hi⟩ := Finset.card_pos.mp (by omega : 0<(positions m p).card)
  exact (mem_heavy m p).mpr ⟨(mem_occupied m p).mpr ⟨i,(mem_positions m p i).mp hi⟩,by omega⟩

/-- A triple class contributes three distinct pair words, so at most three
other doubled classes remain. This is the marked-family size bound. -/
theorem at_most_four_heavy_with_triple (m : Model) (p : Syndrome)
    (hp : (positions m p).card=3) : (heavy m).card≤4 := by
  classical
  have hmem := triple_point_heavy m p hp
  have hsum : (∑ q ∈ (heavy m).erase p,Nat.choose (positions m q).card 2)≥((heavy m).erase p).card := by
    calc
      _ ≥ ∑ q ∈ (heavy m).erase p,1 := by
        apply Finset.sum_le_sum
        intro q hq
        have hheavy := (Finset.mem_erase.mp hq).2
        have hlo := ((mem_heavy m q).mp hheavy).2
        have hup := multiplicity_at_most_three m q
        have hc : (positions m q).card=2 ∨ (positions m q).card=3 := by omega
        rcases hc with hc|hc <;> rw [hc] <;> decide
      _ = _ := by simp
  have hbound := pairSupports_bound m
  rw [pairSupports_card,← Finset.sum_erase_add _ _ hmem,hp] at hbound
  have hcard := Finset.card_erase_of_mem hmem
  have hpos : 0<(heavy m).card := Finset.card_pos.mpr ⟨p,hmem⟩
  norm_num at hbound
  omega

#print axioms pairSupports_bound
#print axioms pairSupports_card
#print axioms at_most_four_heavy_with_triple
end
end TanukiP62.ThirteenSyndrome
