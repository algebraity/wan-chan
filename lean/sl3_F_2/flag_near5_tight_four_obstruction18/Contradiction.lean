import sl3_F_2.flag_near5_tight_four_obstruction18.PairedActual

namespace Sl3Rank.Sl3.FlagFour
open Matrix Finset Bits PC Finite.Leaves
set_option maxHeartbeats 3000000
set_option maxRecDepth 100000

theorem alt_tensor_swap23 : AltThree.tensor.swap23=AltThree.tensor := by decide +kernel

/-- An actual full decomposition cannot have FLAG profile (5,4,5) at the
canonical flag. No finite or paired-weight hypothesis remains uninstantiated. -/
theorem canonical_impossible (D : Decomp (Fin 8) (Fin 8) (Fin 8) 18) (hD : D.eval=tau)
    (ha : D.wt1 (vec 8 1)=5) (hb : D.wt2 (vec 8 1)=4) (hc : D.wt3 (vec 8 1)=5) : False := by
  let E := cubeDecomp D hD ha hb hc
  have hp := canonical_pair_spaces D hD ha hb hc
  have hr := canonical_ac_rank_and_distinct D hD ha hb hc
  have hf := canonical_paired_floors D hD ha hb hc
  have hAB : AltThree.altSpace≤AltThree.productSpan E.a E.b := by
    have he : (baDecomp D hD ha hb hc).swap23.eval=AltThree.tensor := by
      rw [Decomp.eval_swap23,baDecomp_eval D hD ha hb hc,alt_tensor_swap23]
    exact AltThree.tensor_alt_contained (baDecomp D hD ha hb hc).swap23 he
  have hn (t : Fin 9) := remaining_quotient_nonzero D hD ha hb hc
    (remainingEquiv D hD ha hb hc t) (remainingEquiv D hD ha hb hc t).2
  have hnz (t : Fin 9) : AltThree.productVector (E.a t) (E.c t)≠0 :=
    nonzero_product (hn t).1 (hn t).2.2
  have hz (i : Fin 9) (j : Fin 3) : ∑ t : Fin 9,AltThree.productVector (E.a t) (E.c t) i*E.b t j=0 := by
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
  exact nine_impossible E.a E.b E.c hp.1 hAB hp.2.2 hr.1
    (fun t => (hn t).1) (fun t => (hn t).2.2) hnz hr.2 hz hf.1 hf.2

end Sl3Rank.Sl3.FlagFour
#print axioms Sl3Rank.Sl3.FlagFour.canonical_impossible
