import sl3_F_2.flag_near5_tight_four_obstruction18.Finite.Leaves.Checked
import sl3_F_2.flag_near5_tight_four_obstruction18.Finite.Leaves.Interpret
import sl3_F_2.flag_near5_tight_four_obstruction18.Finite.Leaves.Transport

namespace Sl3Rank.Sl3.FlagFour.Finite.Leaves
open Matrix Finset Bits Sl3Rank.AltThree
set_option maxHeartbeats 3000000
set_option maxRecDepth 100000

/-- Complete finite projected obstruction. Paired physical floors and all
three pair-space necessities remain explicit, with no catalogue premise. -/
theorem nine_impossible (a b c : Fin 9 → V3)
    (hAC : altSpace≤productSpan a c) (hAB : altSpace≤productSpan a b)
    (hBC : altSpace≤productSpan b c)
    (hrank : Module.finrank F2 (productSpan a c)=6)
    (ha : ∀ t,a t≠0) (hc : ∀ t,c t≠0)
    (hnz : ∀ t,productVector (a t) (c t)≠0)
    (hinj : Function.Injective fun t => productVector (a t) (c t))
    (hz : ∀ i : Fin 9,∀ j : Fin 3,∑ t : Fin 9,productVector (a t) (c t) i*b t j=0)
    (hfA : PairedFloors a) (hfC : PairedFloors c) : False := by
  obtain ⟨j,k,L,π,hmem,hlen,hprod⟩ := Finite.ordered_selection_cover a c hAC hrank ha hc hinj
  obtain ⟨p,hp⟩ := certificate_for j k.val L hmem
  have hAB' : altSpace≤productSpan (fun t => a (π t)) (fun t => b (π t)) := by
    rw [span_reindex]
    exact hAB
  have hBC' : altSpace≤productSpan (fun t => b (π t)) (fun t => c (π t)) := by
    rw [span_reindex]
    exact hBC
  have hz' (i : Fin 9) (j : Fin 3) :
      ∑ t : Fin 9,productVector (a (π t)) (c (π t)) i*b (π t) j=0 :=
    (Equiv.sum_comp π (fun t => productVector (a t) (c t) i*b t j)).trans (hz i j)
  exact certificate_impossible p L hp (fun t => a (π t)) (fun t => b (π t)) (fun t => c (π t))
    hprod (fun t => hnz (π t)) hAB' hBC' hz' (pairedFloors_reindex a π hfA) (pairedFloors_reindex c π hfC)

end Sl3Rank.Sl3.FlagFour.Finite.Leaves
#print axioms Sl3Rank.Sl3.FlagFour.Finite.Leaves.nine_impossible
