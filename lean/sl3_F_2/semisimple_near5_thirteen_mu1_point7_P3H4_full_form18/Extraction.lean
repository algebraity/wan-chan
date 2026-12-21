import sl3_F_2.minimal_restriction_live18.Strict
import Sl3Rank.LowerBound

namespace Sl3Rank.Sl3.SemP3H4Extraction
open Matrix Finset Bits
set_option maxHeartbeats 2400000

noncomputable def active {r : ℕ} (f : Fin r → Fin 8 → F2) (x : Fin 8 → F2) : Finset (Fin r) := by
  classical
  exact univ.filter fun t => f t ⬝ᵥ x=1

noncomputable def zeroOn {r : ℕ} (f : Fin r → Fin 8 → F2) (W : Submodule F2 (Fin 8 → F2)) : Finset (Fin r) := by
  classical
  exact univ.filter fun t => ∀ w∈W,f t ⬝ᵥ w=0

theorem zero_card_add_live {r : ℕ} (f : Fin r → Fin 8 → F2) (W : Submodule F2 (Fin 8 → F2)) :
    (zeroOn f W).card+subspaceLive f W=r := by
  classical
  simpa only [zeroOn,subspaceLive,Finset.card_univ,Fintype.card_fin] using
    (Finset.card_filter_add_card_filter_not (s := (univ : Finset (Fin r)))
      (p := fun t => ∀ w∈W,f t ⬝ᵥ w=0))

/-- The original disjoint active and live slots force length eighteen.
This is a completion support count, not an intrinsic restriction bound. -/
theorem length_eighteen_of_zero_side {r : ℕ} (hr : r≤18)
    (D : Decomp (Fin 8) (Fin 8) (Fin 8) r) (x : Fin 8 → F2)
    (W : Submodule F2 (Fin 8 → F2)) (ha : D.wt1 x=5)
    (hfloor : 13≤subspaceLive D.b W)
    (hzero : ∀ t,D.a t ⬝ᵥ x=1 → ∀ w∈W,D.b t ⬝ᵥ w=0) : r=18 := by
  classical
  have hsub : active D.a x⊆zeroOn D.b W := by
    intro t ht
    exact Finset.mem_filter.2 ⟨mem_univ _,hzero t (Finset.mem_filter.1 ht).2⟩
  have hcard : (active D.a x).card=5 := ha
  have hz := zero_card_add_live D.b W
  have hle := Finset.card_le_card hsub
  omega

/-- Actual rank4 near-tightness and the two completion floors force
length eighteen before any point-seven normal-form classification. -/
theorem actual_near_five_length_eighteen {r : ℕ} (hr : r≤18)
    (D : Decomp (Fin 8) (Fin 8) (Fin 8) r) (hD : D.eval=tau)
    (x : Fin 8 → F2) (hrank : (tau.contract1 x).rank=4) (ha : D.wt1 x=5)
    (hfloorB : 13≤subspaceLive D.b (radical tau x))
    (hfloorC : 13≤subspaceLive D.c (radical tau x)) : r=18 := by
  have hnear := D.near_tight_slice x (by rw [hD];exact tau_isSymm.contract1_symm x)
    (by rw [hD,ha,hrank])
  rcases hnear with hb | hc
  · exact length_eighteen_of_zero_side hr D x (radical tau x) ha hfloorB
      (fun t ht w hw => hb t ht w (by rw [hD];exact mem_radical.1 hw))
  · exact length_eighteen_of_zero_side hr D.swap23 x (radical tau x) ha hfloorC
      (fun t ht w hw => hc t ht w (by rw [hD];exact mem_radical.1 hw))

/-- Completion-level live floor and an actual zero side identify exactly
which original five slots vanish on W. No restriction rank13 premise is used. -/
theorem exact_five_original_zero_slots
    (D : Decomp (Fin 8) (Fin 8) (Fin 8) 18) (x : Fin 8 → F2)
    (W : Submodule F2 (Fin 8 → F2)) (ha : D.wt1 x=5)
    (hfloor : 13≤subspaceLive D.b W)
    (hzero : ∀ t,D.a t ⬝ᵥ x=1 → ∀ w∈W,D.b t ⬝ᵥ w=0) :
    active D.a x=zeroOn D.b W ∧ subspaceLive D.b W=13 ∧ (zeroOn D.b W).card=5 := by
  classical
  have hsub : active D.a x⊆zeroOn D.b W := by
    intro t ht
    exact Finset.mem_filter.2 ⟨mem_univ _,hzero t (Finset.mem_filter.1 ht).2⟩
  have hcard : (active D.a x).card=5 := ha
  have hz := zero_card_add_live D.b W
  have hle := Finset.card_le_card hsub
  have hzc : (zeroOn D.b W).card=5 := by omega
  have hl : subspaceLive D.b W=13 := by omega
  exact ⟨Finset.eq_of_subset_of_card_le hsub (by omega),hl,hzc⟩

/-- The ordinary rank4 near-tight matrix theorem chooses a full original
opposite zero side. Its selected live13 count follows from the completion
floors, not from the intrinsic rank of the SEM radical restriction. -/
theorem actual_near_five_orientations
    (D : Decomp (Fin 8) (Fin 8) (Fin 8) 18) (hD : D.eval=tau)
    (x : Fin 8 → F2) (hrank : (tau.contract1 x).rank=4) (ha : D.wt1 x=5)
    (hfloorB : 13≤subspaceLive D.b (radical tau x))
    (hfloorC : 13≤subspaceLive D.c (radical tau x)) :
    ((∀ t,D.a t ⬝ᵥ x=1 → ∀ w∈radical tau x,D.b t ⬝ᵥ w=0) ∧
      active D.a x=zeroOn D.b (radical tau x) ∧ subspaceLive D.b (radical tau x)=13) ∨
    ((∀ t,D.a t ⬝ᵥ x=1 → ∀ w∈radical tau x,D.c t ⬝ᵥ w=0) ∧
      active D.a x=zeroOn D.c (radical tau x) ∧ subspaceLive D.c (radical tau x)=13) := by
  have hnear := D.near_tight_slice x (by rw [hD];exact tau_isSymm.contract1_symm x)
    (by rw [hD,ha,hrank])
  rcases hnear with hb | hc
  · have hz : ∀ t,D.a t ⬝ᵥ x=1 → ∀ w∈radical tau x,D.b t ⬝ᵥ w=0 := by
      intro t ht w hw
      exact hb t ht w (by rw [hD];exact mem_radical.1 hw)
    have he := exact_five_original_zero_slots D x (radical tau x) ha hfloorB hz
    exact Or.inl ⟨hz,he.1,he.2.1⟩
  · have hz : ∀ t,D.a t ⬝ᵥ x=1 → ∀ w∈radical tau x,D.c t ⬝ᵥ w=0 := by
      intro t ht w hw
      exact hc t ht w (by rw [hD];exact mem_radical.1 hw)
    have he := exact_five_original_zero_slots D.swap23 x (radical tau x) ha hfloorC hz
    exact Or.inr ⟨hz,he.1,he.2.1⟩

noncomputable def outsideP (D : Decomp (Fin 8) (Fin 8) (Fin 8) 18) (x : Fin 8 → F2) : Finset (Fin 18) := by
  classical
  exact (active D.a x).filter fun t => D.c t ⬝ᵥ x=1

noncomputable def outsideL (D : Decomp (Fin 8) (Fin 8) (Fin 8) 18) (x : Fin 8 → F2) : Finset (Fin 18) := by
  classical
  exact (active D.a x).filter fun t => D.c t ⬝ᵥ x≠1

noncomputable def insideH (D : Decomp (Fin 8) (Fin 8) (Fin 8) 18) (x : Fin 8 → F2) : Finset (Fin 18) := by
  classical
  exact (univ\active D.a x).filter fun t => D.c t ⬝ᵥ x=1

noncomputable def insideG (D : Decomp (Fin 8) (Fin 8) (Fin 8) 18) (x : Fin 8 → F2) : Finset (Fin 18) := by
  classical
  exact (univ\active D.a x).filter fun t => D.c t ⬝ᵥ x≠1

/-- Every original slot belongs to the actual I/H/G support partition. -/
theorem original_IHG_cover (D : Decomp (Fin 8) (Fin 8) (Fin 8) 18) (x : Fin 8 → F2) :
    ∀ t,t∈active D.a x ∨ t∈insideH D x ∨ t∈insideG D x := by
  classical
  intro t
  by_cases hi : t∈active D.a x
  · exact Or.inl hi
  · right
    by_cases hc : D.c t ⬝ᵥ x=1
    · exact Or.inl (Finset.mem_filter.2 ⟨Finset.mem_sdiff.2 ⟨mem_univ _,hi⟩,hc⟩)
    · exact Or.inr (Finset.mem_filter.2 ⟨Finset.mem_sdiff.2 ⟨mem_univ _,hi⟩,hc⟩)

/-- Point weights five/seven and the three original outside active slots
force exact original I5/P3/L2/H4/G9 counts. -/
theorem original_P3_H4_G9_counts
    (D : Decomp (Fin 8) (Fin 8) (Fin 8) 18) (x : Fin 8 → F2)
    (ha : D.wt1 x=5) (hc : D.wt3 x=7) (hp : (outsideP D x).card=3) :
    (active D.a x).card=5 ∧ (outsideP D x).card=3 ∧ (outsideL D x).card=2 ∧
    (insideH D x).card=4 ∧ (insideG D x).card=9 := by
  classical
  have hi : (active D.a x).card=5 := ha
  have hpl := Finset.card_filter_add_card_filter_not (s := active D.a x) (p := fun t => D.c t ⬝ᵥ x=1)
  change (outsideP D x).card+(outsideL D x).card=(active D.a x).card at hpl
  have hsplit := Finset.card_filter_add_card_filter_not (s := active D.c x) (p := fun t => t∈active D.a x)
  have hpf : (active D.c x).filter (fun t => t∈active D.a x)=outsideP D x := by
    ext t
    simp only [active,outsideP,Finset.mem_filter]
    tauto
  have hhf : (active D.c x).filter (fun t => t∉active D.a x)=insideH D x := by
    ext t
    simp only [active,insideH,Finset.mem_filter,Finset.mem_sdiff,Finset.mem_univ,true_and]
    tauto
  rw [hpf,hhf] at hsplit
  have hcc : (active D.c x).card=7 := hc
  have hgh := Finset.card_filter_add_card_filter_not (s := (univ\active D.a x))
    (p := fun t => D.c t ⬝ᵥ x=1)
  change (insideH D x).card+(insideG D x).card=(univ\active D.a x).card at hgh
  have hout : (univ\active D.a x).card=13 := by
    rw [Finset.card_sdiff_of_subset (Finset.subset_univ _),Finset.card_univ,Fintype.card_fin,hi]
  exact ⟨hi,hp,by omega,by omega,by omega⟩

/-- The extracted selected H/G slots retain their original full factors,
first/third point zeros and nonzero full B restrictions on W. -/
theorem original_IHG_factor_facts
    (D : Decomp (Fin 8) (Fin 8) (Fin 8) 18) (x : Fin 8 → F2)
    (W : Submodule F2 (Fin 8 → F2)) (ha : D.wt1 x=5)
    (hfloor : 13≤subspaceLive D.b W)
    (hzero : ∀ t,D.a t ⬝ᵥ x=1 → ∀ w∈W,D.b t ⬝ᵥ w=0) :
    (∀ t∈active D.a x,D.a t ⬝ᵥ x=1 ∧ ∀ w∈W,D.b t ⬝ᵥ w=0) ∧
    (∀ t∈insideH D x,D.a t ⬝ᵥ x=0 ∧ D.c t ⬝ᵥ x=1 ∧ ¬∀ w∈W,D.b t ⬝ᵥ w=0) ∧
    (∀ t∈insideG D x,D.a t ⬝ᵥ x=0 ∧ D.c t ⬝ᵥ x=0 ∧ ¬∀ w∈W,D.b t ⬝ᵥ w=0) := by
  classical
  have he := (exact_five_original_zero_slots D x W ha hfloor hzero).1
  have houtside : ∀ t,t∉active D.a x → D.a t ⬝ᵥ x=0 ∧ ¬∀ w∈W,D.b t ⬝ᵥ w=0 := by
    intro t ht
    have hane : D.a t ⬝ᵥ x≠1 := by
      intro h1
      exact ht (Finset.mem_filter.2 ⟨mem_univ _,h1⟩)
    have haz : D.a t ⬝ᵥ x=0 := (F2.eq_zero_or_eq_one _).resolve_right hane
    refine ⟨haz,?_⟩
    intro hb
    apply ht
    rw [he]
    exact Finset.mem_filter.2 ⟨mem_univ _,hb⟩
  refine ⟨?_,?_,?_⟩
  · intro t ht
    have h1 := (Finset.mem_filter.1 ht).2
    exact ⟨h1,hzero t h1⟩
  · intro t ht
    obtain ⟨htout,hc⟩ := Finset.mem_filter.1 ht
    have hn := (Finset.mem_sdiff.1 htout).2
    exact ⟨(houtside t hn).1,hc,(houtside t hn).2⟩
  · intro t ht
    obtain ⟨htout,hc⟩ := Finset.mem_filter.1 ht
    have hn := (Finset.mem_sdiff.1 htout).2
    exact ⟨(houtside t hn).1,(F2.eq_zero_or_eq_one _).resolve_right hc,(houtside t hn).2⟩

end Sl3Rank.Sl3.SemP3H4Extraction
#print axioms Sl3Rank.Sl3.SemP3H4Extraction.zero_card_add_live
#print axioms Sl3Rank.Sl3.SemP3H4Extraction.exact_five_original_zero_slots
#print axioms Sl3Rank.Sl3.SemP3H4Extraction.actual_near_five_orientations

#print axioms Sl3Rank.Sl3.SemP3H4Extraction.original_IHG_cover
#print axioms Sl3Rank.Sl3.SemP3H4Extraction.original_P3_H4_G9_counts
#print axioms Sl3Rank.Sl3.SemP3H4Extraction.original_IHG_factor_facts

#print axioms Sl3Rank.Sl3.SemP3H4Extraction.length_eighteen_of_zero_side
#print axioms Sl3Rank.Sl3.SemP3H4Extraction.actual_near_five_length_eighteen
