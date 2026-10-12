import P_6_2.thirteen_syndrome_normalization.Transports

namespace TanukiP62.ThirteenSyndrome
open DistinctOutputProfile PrefixRefinedCode
noncomputable section
set_option maxHeartbeats 0
set_option linter.constructorNameAsVariable false

def singletons (m : Model) : Finset Syndrome := occupied m \ heavy m

theorem positions_positive_iff (m : Model) (p : Syndrome) :
    0<(positions m p).card ↔ p ∈ occupied m := by
  classical
  rw [Finset.card_pos,Finset.nonempty_iff_ne_empty]
  constructor
  · intro hn
    obtain ⟨i,hi⟩ := Finset.nonempty_iff_ne_empty.mpr hn
    exact (mem_occupied m p).mpr ⟨i,(mem_positions m p i).mp hi⟩
  · intro ho
    obtain ⟨i,hi⟩ := (mem_occupied m p).mp ho
    exact Finset.nonempty_iff_ne_empty.mp ⟨i,(mem_positions m p i).mpr hi⟩

theorem singleton_iff (m : Model) (p : Syndrome) :
    p ∈ singletons m ↔ (positions m p).card=1 := by
  classical
  change p ∈ occupied m \ heavy m ↔ _
  rw [Finset.mem_sdiff,mem_heavy]
  constructor
  · rintro ⟨ho,hn⟩
    have hp := (positions_positive_iff m p).mpr ho
    have hsmall : ¬2≤(positions m p).card := by intro hh;exact hn ⟨ho,hh⟩
    omega
  · intro hc
    constructor
    · exact (positions_positive_iff m p).mp (by omega)
    · rintro ⟨_,hh⟩
      omega

theorem fiber_sum (m : Model) :
    13=∑ p ∈ occupied m,(positions m p).card := by
  classical
  have h := Finset.card_eq_sum_card_image (column m) (Finset.univ : Finset (Fin 13))
  simpa only [occupied,positions,Finset.card_univ,Fintype.card_fin] using h

theorem singleton_cardinality (m : Model) :
    13=(∑ p ∈ heavy m,(positions m p).card)+(singletons m).card := by
  classical
  have hsub : heavy m⊆occupied m := by intro p hp;exact ((mem_heavy m p).mp hp).1
  have he : heavy m ∪ singletons m=occupied m := Finset.union_sdiff_of_subset hsub
  have hd : Disjoint (heavy m) (singletons m) := by
    apply Finset.disjoint_left.mpr
    intro p hp hs
    exact (Finset.mem_sdiff.mp hs).2 hp
  have hs : (∑ p ∈ singletons m,(positions m p).card)=(singletons m).card := by
    calc
      _ = ∑ p ∈ singletons m,1 := Finset.sum_congr rfl (by intro p hp;exact (singleton_iff m p).mp hp)
      _ = _ := by simp
  calc
    13 = ∑ p ∈ occupied m,(positions m p).card := fiber_sum m
    _ = ∑ p ∈ heavy m ∪ singletons m,(positions m p).card := congrArg (fun s : Finset Syndrome => ∑ p ∈ s,(positions m p).card) he.symm
    _ = (∑ p ∈ heavy m,(positions m p).card)+(∑ p ∈ singletons m,(positions m p).card) := Finset.sum_union hd
    _ = _ := by rw [hs]

#print axioms singleton_iff
#print axioms fiber_sum
#print axioms singleton_cardinality
end
end TanukiP62.ThirteenSyndrome
