import sl3_F_2.alternating_three_rankone_superspaces_F2.TripleCover
import sl3_F_2.alternating_three_rankone_superspaces_F2.EncodedBasis

namespace Sl3Rank.AltThree.Superspaces
open Matrix Bits Finset Module
set_option maxHeartbeats 2600000
set_option maxRecDepth 100000

/-- The finite sorted-triple cover applies to every binary three-space,
without a catalogue premise. -/
theorem three_space_index (H : Submodule F2 V6) (hH : Module.finrank F2 H=3) :
    ∃ idx : ℕ,(getRecord idx).ready=true ∧
      ∀ z∈(getRecord idx).annihilators,H≤LinearMap.ker (ProjectionTwo.dotMap (vec 6 z)) := by
  obtain ⟨f,hpos,hinj,hspan⟩ := encoded_basis H hH
  have hxy : (f 0).val≠(f 1).val := by
    intro he
    have hh := hinj (Fin.ext he)
    exact (by decide : (0 : Fin 3)≠1) hh
  have hxz : (f 0).val≠(f 2).val := by
    intro he
    have hh := hinj (Fin.ext he)
    exact (by decide : (0 : Fin 3)≠2) hh
  have hyz : (f 1).val≠(f 2).val := by
    intro he
    have hh := hinj (Fin.ext he)
    exact (by decide : (1 : Fin 3)≠2) hh
  let p := sortThree (f 0).val (f 1).val (f 2).val
  have hp := sortThree_facts _ _ _ (hpos 0) (hpos 1) (hpos 2)
    (f 0).isLt (f 1).isLt (f 2).isLt hxy hxz hyz
  change 0<p.1 ∧ p.1<p.2.1 ∧ p.2.1<p.2.2 ∧ p.2.2<64 ∧
    (f 0).val∈[p.1,p.2.1,p.2.2] ∧ (f 1).val∈[p.1,p.2.1,p.2.2] ∧ (f 2).val∈[p.1,p.2.1,p.2.2] at hp
  let a : Fin 64 := ⟨p.1,by omega⟩
  let b : Fin 64 := ⟨p.2.1,by omega⟩
  let c : Fin 64 := ⟨p.2.2,hp.2.2.2.1⟩
  let idx := lookup a b.val c.val
  refine ⟨idx,getRecord_ready idx,?_⟩
  intro z hz
  have hc := basis_triple_cover a b c hp.1 hp.2.1 hp.2.2.1 z hz
  apply hspan
  intro i
  have hm : (f i).val∈[p.1,p.2.1,p.2.2] := by
    fin_cases i
    · exact hp.2.2.2.2.1
    · exact hp.2.2.2.2.2.1
    · exact hp.2.2.2.2.2.2
  change vec 6 z ⬝ᵥ vec 6 (f i).val=0
  simp only [List.mem_cons,List.not_mem_nil,or_false] at hm
  rcases hm with he | he | he
  · rw [he];exact hc.1
  · rw [he];exact hc.2.1
  · rw [he];exact hc.2.2

/-- A six-dimensional product span containing Alt3 is covered by one of the
checked quotient records. Every supplied nonzero product appears in its list. -/
theorem rank_six_cover {r : ℕ} (a c : Fin r → V3)
    (hAlt : altSpace≤productSpan a c) (hP : Module.finrank F2 (productSpan a c)=6)
    (ha : ∀ t,a t≠0) (hc : ∀ t,c t≠0) :
    ∃ idx : ℕ,(getRecord idx).ready=true ∧
      ∀ t,∃ m∈(getRecord idx).points,productVector (a t) (c t)=vec 9 m := by
  let P := productSpan a c
  let q := sigma.domRestrict P
  let H := LinearMap.range q
  have hk : LinearMap.ker q=altSpace.comap P.subtype := by
    change (LinearMap.ker sigma).comap P.subtype=altSpace.comap P.subtype
    rw [sigma_ker]
  have hk3 : Module.finrank F2 (LinearMap.ker q)=3 := by
    rw [hk,(Submodule.comapSubtypeEquivOfLe hAlt).finrank_eq,alt_dimension]
  have hnull := LinearMap.finrank_range_add_finrank_ker q
  have hH : Module.finrank F2 H=3 := by
    change Module.finrank F2 H+Module.finrank F2 (LinearMap.ker q)=Module.finrank F2 P at hnull
    change Module.finrank F2 P=6 at hP
    omega
  obtain ⟨idx,hidx,hann⟩ := three_space_index H hH
  refine ⟨idx,hidx,?_⟩
  intro t
  apply (getRecord idx).product_mem ((getRecord idx).good_of_ready hidx) (a t) (c t) (ha t) (hc t)
  intro z hz
  exact hann z hz ⟨⟨productVector (a t) (c t),Submodule.subset_span ⟨t,rfl⟩⟩,rfl⟩

end Sl3Rank.AltThree.Superspaces
#print axioms Sl3Rank.AltThree.Superspaces.three_space_index
#print axioms Sl3Rank.AltThree.Superspaces.rank_six_cover
