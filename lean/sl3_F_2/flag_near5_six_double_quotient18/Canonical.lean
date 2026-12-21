import sl3_F_2.flag_near5_six_double_quotient18.ActualQuotients
import sl3_F_2.flag_near5_six_double_quotient18.SevenImpossible

namespace Sl3Rank.Sl3.FlagSix
open Matrix Finset Bits PC FlagFour AltThree AltThree.DoubleQuotient
set_option maxHeartbeats 3500000
set_option maxRecDepth 100000

/-- The full actual FLAG (5,6,5) branch has no ordinary eighteen-term
completion. The two quotient containments and every factor restriction are
instantiated from the same actual decomposition. -/
theorem canonical_impossible (D : Decomp (Fin 8) (Fin 8) (Fin 8) 18) (hD : D.eval=tau)
    (ha : D.wt1 (vec 8 1)=5) (hb : D.wt2 (vec 8 1)=6) (hc : D.wt3 (vec 8 1)=5) : False := by
  obtain ⟨α,γ,hnα,hnγ,hA,hC⟩ := canonical_lines D hD ha hb hc
  let a := aR D hD ha hb hc
  let b := bR D hD ha hb hc
  let c := cR D hD ha hb hc
  let d := middleK D FlagFour.quotientRows
  have hr := augmented_rank_five D hD ha hb hc α γ hA hC
  have hs := (augmented_slices D hD ha hb hc α γ hA hC).2
  have hz (i : Fin 9) (j : Fin 3) : ∑ t : Fin 8,
      productVector (extendSeven a α t) (extendSeven c γ t) i*extendSeven b d t j=0 := by
    have hh := congrArg (fun T => T j (Fin.ofNat 3 (i.val/3)) (Fin.ofNat 3 (i.val%3))) hs
    change (∑ t : Fin 8,extendSeven b d t j*extendSeven a α t (Fin.ofNat 3 (i.val/3))*
      extendSeven c γ t (Fin.ofNat 3 (i.val%3)))=0 at hh
    calc
      _ = ∑ t : Fin 8,extendSeven b d t j*extendSeven a α t (Fin.ofNat 3 (i.val/3))*
          extendSeven c γ t (Fin.ofNat 3 (i.val%3)) := by
        apply sum_congr rfl
        intro t _
        change (_ * _)*_= _ * _ * _
        ring
      _ = 0 := hh
  apply seven_impossible a b c α γ d hnα hnγ (bR_nonzero D hD ha hb hc) hr.1 hr.2 hz
  · intro u v hline
    exact actual_quotient_containment D hD ha hb hc D.a α (full_ab_alt_space D hD) hA
      (u.val+1) (v.val+1) hline
  · intro u v hline
    exact actual_quotient_containment D hD ha hb hc D.c γ (full_cb_alt_space D hD) hC
      (u.val+1) (v.val+1) hline

end Sl3Rank.Sl3.FlagSix
#print axioms Sl3Rank.Sl3.FlagSix.canonical_impossible
