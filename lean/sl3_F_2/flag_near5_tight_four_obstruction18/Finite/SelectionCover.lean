import sl3_F_2.flag_near5_tight_four_obstruction18.Finite.Eligible
import sl3_F_2.flag_near5_tight_four_obstruction18.Finite.Selections
import sl3_F_2.flag_near5_tight_four_obstruction18.Finite.Choice
import sl3_F_2.flag_near5_tight_four_obstruction18.Finite.Reindex

namespace Sl3Rank.Sl3.FlagFour.Finite
open Sl3Rank.AltThree Sl3Rank.AltThree.Superspaces Bits Finset Module
set_option maxHeartbeats 3000000
set_option maxRecDepth 100000

/-- The complete source table covers every arbitrary nine-distinct-generator
rank-six product span containing Alt3. -/
theorem selection_cover (a c : Fin 9 → V3)
    (hAlt : altSpace≤productSpan a c) (hP : Module.finrank F2 (productSpan a c)=6)
    (ha : ∀ t,a t≠0) (hc : ∀ t,c t≠0)
    (hinj : Function.Injective fun t => productVector (a t) (c t)) :
    ∃ j : Fin 70,∃ k : Fin 6202,∃ L : List ℕ,
      (k.val,L)∈selections j ∧ L.length=9 ∧
      ∀ t,∃ m∈L,productVector (a t) (c t)=vec 9 m := by
  obtain ⟨idx,hidx,hlen,hcover⟩ := rank_six_nine_cover a c hAlt hP ha hc hinj
  have hr := Submodule.finrank_mono (productSpan_le_record a c (getRecord idx) hcover)
  rw [hP,← rankRows_eq] at hr
  obtain ⟨j,hj⟩ := getRecord_eligible idx hlen hr
  obtain ⟨L,hL,hprod⟩ := record_selection_sublist a c (getRecord idx) hidx hinj hcover
  have hLj : L∈(eligible j).points.sublistsLen 9 := by simpa only [hj] using hL
  rw [← selections_complete j] at hLj
  obtain ⟨pair,hpair,hpairL⟩ := List.mem_map.1 hLj
  refine ⟨j,⟨pair.1,selections_indices j pair hpair⟩,L,?_,List.length_of_sublistsLen hL,hprod⟩
  have heq : (pair.1,L)=pair := Prod.ext rfl hpairL.symm
  rw [heq]
  exact hpair


/-- The source list can be reached by one permutation of all whole terms. -/
theorem ordered_selection_cover (a c : Fin 9 → V3)
    (hAlt : altSpace≤productSpan a c) (hP : Module.finrank F2 (productSpan a c)=6)
    (ha : ∀ t,a t≠0) (hc : ∀ t,c t≠0)
    (hinj : Function.Injective fun t => productVector (a t) (c t)) :
    ∃ j : Fin 70,∃ k : Fin 6202,∃ L : List ℕ,∃ π : Equiv.Perm (Fin 9),
      (k.val,L)∈selections j ∧ L.length=9 ∧
      ∀ t,productVector (a (π t)) (c (π t))=vec 9 (L.getD t.val 0) := by
  obtain ⟨j,k,L,hmem,hlen,hcover⟩ := selection_cover a c hAlt hP ha hc hinj
  have hi (t : Fin 9) : ∃ i : Fin 9,productVector (a t) (c t)=vec 9 (L.getD i.val 0) := by
    obtain ⟨m,hm,he⟩ := hcover t
    obtain ⟨i,hil,hmi⟩ := List.getElem_of_mem hm
    have hi9 : i<9 := by omega
    refine ⟨⟨i,hi9⟩,?_⟩
    rw [List.getD_eq_getElem?_getD,List.getElem?_eq_getElem hil]
    simpa only [Option.getD_some,hmi] using he
  obtain ⟨π,hπ⟩ := reindex_products a c (fun i => L.getD i.val 0) hinj hi
  exact ⟨j,k,L,π,hmem,hlen,hπ⟩

end Sl3Rank.Sl3.FlagFour.Finite
#print axioms Sl3Rank.Sl3.FlagFour.Finite.selection_cover

#print axioms Sl3Rank.Sl3.FlagFour.Finite.ordered_selection_cover
