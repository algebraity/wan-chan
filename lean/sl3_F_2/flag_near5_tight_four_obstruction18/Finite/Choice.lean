import sl3_F_2.flag_near5_tight_four_obstruction18.Finite.EligibleBasic

namespace Sl3Rank.Sl3.FlagFour.Finite
open Sl3Rank.AltThree Sl3Rank.AltThree.Superspaces Bits Finset
set_option maxHeartbeats 2400000
set_option maxRecDepth 100000

/-- A nine-distinct-generator cover selects a genuine nine-sublist of the
record, preserving its point order. -/
theorem record_selection_sublist (a c : Fin 9 → V3) (p : SpaceRec)
    (hp : p.ready=true)
    (hinj : Function.Injective fun t => productVector (a t) (c t))
    (hcover : ∀ t,∃ m∈p.points,productVector (a t) (c t)=vec 9 m) :
    ∃ L : List ℕ,L∈p.points.sublistsLen 9 ∧
      ∀ t,∃ m∈L,productVector (a t) (c t)=vec 9 m := by
  classical
  let f : Fin 9 → ℕ := fun t => Classical.choose (hcover t)
  have hf (t : Fin 9) : f t∈p.points ∧ productVector (a t) (c t)=vec 9 (f t) :=
    Classical.choose_spec (hcover t)
  have hi : Function.Injective f := by
    intro t u h
    apply hinj
    change productVector (a t) (c t)=productVector (a u) (c u)
    rw [(hf t).2,(hf u).2,h]
  let S := univ.image f
  have hS : S⊆p.points.toFinset := by
    intro m hm
    obtain ⟨t,_,rfl⟩ := mem_image.1 hm
    exact List.mem_toFinset.2 (hf t).1
  have hScard : S.card=9 := by rw [card_image_of_injective _ hi,card_univ,Fintype.card_fin]
  let L := p.points.filter fun m => decide (m∈S)
  have hLset : L.toFinset=S := by
    ext m
    simp only [L,List.mem_toFinset,List.mem_filter,decide_eq_true_eq]
    constructor
    · exact And.right
    · intro hm
      exact ⟨List.mem_toFinset.1 (hS hm),hm⟩
  have hn : L.Nodup := (p.good_of_ready hp).2.2.1.filter _
  have hlen : L.length=9 := by rw [← List.toFinset_card_of_nodup hn,hLset,hScard]
  refine ⟨L,List.mem_sublistsLen.2 ⟨List.filter_sublist,hlen⟩,?_⟩
  intro t
  refine ⟨f t,?_,(hf t).2⟩
  have hft : f t∈S := mem_image_of_mem f (mem_univ t)
  exact List.mem_filter.2 ⟨(hf t).1,by simpa only [decide_eq_true_eq] using hft⟩

end Sl3Rank.Sl3.FlagFour.Finite
#print axioms Sl3Rank.Sl3.FlagFour.Finite.record_selection_sublist
