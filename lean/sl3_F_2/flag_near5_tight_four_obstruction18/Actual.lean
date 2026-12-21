import sl3_F_2.flag_near5_tight_four_obstruction18.Reduced
import sl3_F_2.flag_near5_tight_four_obstruction18.FactorSpan

namespace Sl3Rank.Sl3.FlagFour
open Matrix Finset Bits PC
set_option maxHeartbeats 2600000
set_option maxRecDepth 100000

/-- Every actual full (5,4,5) completion supplies all three required Alt3
pair spaces on exactly the same nine projected slots. -/
theorem canonical_pair_spaces (D : Decomp (Fin 8) (Fin 8) (Fin 8) 18) (hD : D.eval=tau)
    (ha : D.wt1 (vec 8 1)=5) (hb : D.wt2 (vec 8 1)=4) (hc : D.wt3 (vec 8 1)=5) :
    AltThree.altSpace≤AltThree.productSpan (cubeDecomp D hD ha hb hc).a (cubeDecomp D hD ha hb hc).c ∧
    AltThree.altSpace≤AltThree.productSpan (cubeDecomp D hD ha hb hc).b (cubeDecomp D hD ha hb hc).a ∧
    AltThree.altSpace≤AltThree.productSpan (cubeDecomp D hD ha hb hc).b (cubeDecomp D hD ha hb hc).c := by
  exact ⟨AltThree.tensor_alt_contained (acDecomp D hD ha hb hc) (acDecomp_eval D hD ha hb hc),
    AltThree.tensor_alt_contained (baDecomp D hD ha hb hc) (baDecomp_eval D hD ha hb hc),
    AltThree.tensor_alt_contained (bcDecomp D hD ha hb hc) (bcDecomp_eval D hD ha hb hc)⟩

/-- The AC source map of an actual completion has rank six and nine distinct
nonzero columns. These are derived necessities, not assumptions. -/
theorem canonical_ac_rank_and_distinct (D : Decomp (Fin 8) (Fin 8) (Fin 8) 18) (hD : D.eval=tau)
    (ha : D.wt1 (vec 8 1)=5) (hb : D.wt2 (vec 8 1)=4) (hc : D.wt3 (vec 8 1)=5) :
    Module.finrank F2 (AltThree.productSpan (cubeDecomp D hD ha hb hc).a (cubeDecomp D hD ha hb hc).c)=6 ∧
    Function.Injective (fun t => AltThree.productVector
      ((cubeDecomp D hD ha hb hc).a t) ((cubeDecomp D hD ha hb hc).c t)) := by
  let E := cubeDecomp D hD ha hb hc
  have hspaces := canonical_pair_spaces D hD ha hb hc
  have hnz (t : Fin 9) : AltThree.productVector (E.a t) (E.c t)≠0 := by
    have hh := remaining_quotient_nonzero D hD ha hb hc (remainingEquiv D hD ha hb hc t)
      (remainingEquiv D hD ha hb hc t).2
    exact nonzero_product hh.1 hh.2.2
  have hB : Module.finrank F2 (Submodule.span F2 (Set.range E.b))=3 :=
    first_factor_span_three E.b E.a hspaces.2.1
  have hz : ∀ i j,∑ t : Fin 9,AltThree.productVector (E.a t) (E.c t) i*E.b t j=0 := by
    intro i j
    have hh := congrArg (fun T => T (Fin.ofNat 3 (i.val/3)) j (Fin.ofNat 3 (i.val%3)))
      (cubeDecomp_eval D hD ha hb hc)
    change (∑ t : Fin 9,E.a t (Fin.ofNat 3 (i.val/3))*E.b t j*E.c t (Fin.ofNat 3 (i.val%3)))=0 at hh
    calc
      _ = ∑ t : Fin 9,E.a t (Fin.ofNat 3 (i.val/3))*E.b t j*E.c t (Fin.ofNat 3 (i.val%3)) := by
        apply sum_congr rfl
        intro t _
        change (E.a t (Fin.ofNat 3 (i.val/3))*E.c t (Fin.ofNat 3 (i.val%3)))*E.b t j=_
        ring
      _ = 0 := hh
  exact AltThree.GroupProjection.pair_rank_six_and_injective E.a E.b E.c hnz hspaces.1 hspaces.2.1 hB hz

end Sl3Rank.Sl3.FlagFour
#print axioms Sl3Rank.Sl3.FlagFour.canonical_pair_spaces
#print axioms Sl3Rank.Sl3.FlagFour.canonical_ac_rank_and_distinct
