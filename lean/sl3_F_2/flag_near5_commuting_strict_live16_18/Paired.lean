import sl3_F_2.flag_near5_commuting_strict_live16_18.Strict
import sl3_F_2.flag_near5_commuting_strict_live16_18.Code

namespace Sl3Rank.Sl3.FlagStrict
open Matrix Finset Bits PC FlagFour FlagFour.Finite.Leaves
set_option maxHeartbeats 3600000
set_option maxRecDepth 100000

/-- Split the full point count into the common five-frame and its complement.
All thirteen complement quotient columns are retained, including zeros. -/
theorem quotient_paired_weights (D : Decomp (Fin 8) (Fin 8) (Fin 8) 18) (hD : D.eval=tau)
    (ha : D.wt1 (vec 8 1)=5) (hc : D.wt3 (vec 8 1)=5) :
    ∃ ell : Fin 8,∀ q : ℕ,∀ bit : Bool,
      D.wt1 (pairedVector q bit)=
        codeWeight (univ\activeSlots D.a (vec 8 1)) (fun t => quotientRows*ᵥ D.a t) q+
          contribution ell.val q bit := by
  classical
  let I := activeSlots D.a (vec 8 1)
  let J := univ\I
  have hIcard : I.card=5 := ha
  obtain ⟨s,hs⟩ := card_pos.1 (show 0<I.card by omega)
  obtain ⟨ell,hell,he⟩ := Sl3.exists_vec 3 (quotientRows*ᵥ D.a s)
  refine ⟨⟨ell,hell⟩,?_⟩
  intro q bit
  let F : Fin 18 → ℕ := fun t => if D.a t ⬝ᵥ pairedVector q bit=1 then 1 else 0
  have hsplit : (∑ t : Fin 18,F t)=(∑ t∈J,F t)+(∑ t∈I,F t) := by
    exact (sum_sdiff (f := F) (subset_univ I)).symm
  have hIsum : (∑ t∈I,F t)=contribution ell q bit := by
    have hv (t) (ht : t∈I) : D.a t ⬝ᵥ pairedVector q bit=
        vec 3 ell ⬝ᵥ vec 3 q+(if bit then 1 else 0) := by
      rw [paired_dot,(mem_filter.1 ht).2,← (quotient_common_on_I D hD ha hc s t hs ht).1,← he]
    unfold contribution
    by_cases hp : vec 3 ell ⬝ᵥ vec 3 q+(if bit then 1 else 0)=1
    · rw [if_pos hp]
      calc
        _ = ∑ _t∈I,1 := by apply sum_congr rfl;intro t ht;simp only [F,hv t ht,if_pos hp]
        _ = 5 := by simp only [sum_const,smul_eq_mul,Nat.mul_one];exact hIcard
    · rw [if_neg hp]
      apply sum_eq_zero
      intro t ht
      simp only [F,hv t ht,if_neg hp]
  have hJsum : (∑ t∈J,F t)=codeWeight J (fun t => quotientRows*ᵥ D.a t) q := by
    unfold codeWeight
    rw [card_eq_sum_ones,sum_filter]
    apply sum_congr rfl
    intro t ht
    have hx : D.a t ⬝ᵥ vec 8 1=0 := by
      have hn : D.a t ⬝ᵥ vec 8 1≠1 := by
        intro hone
        exact (mem_sdiff.1 ht).2 (mem_filter.2 ⟨mem_univ _,hone⟩)
      rcases F2.eq_zero_or_eq_one (D.a t ⬝ᵥ vec 8 1) with hh | hh
      · exact hh
      · exact False.elim (hn hh)
    simp only [F,paired_dot,hx,ite_self,add_zero]
  change (univ.filter fun t => D.a t ⬝ᵥ pairedVector q bit=1).card=_
  rw [card_eq_sum_ones,sum_filter]
  change (∑ t : Fin 18,F t)=_
  rw [hsplit,hIsum,hJsum]

theorem paired_nonzero_checked : ∀ (q : Fin 7) (bit : Bool),pairedVector (q.val+1) bit≠0 := by
  decide +kernel

/-- The actual canonical thirteen-slot quotient has at least eleven nonzero
columns in each near-five family. -/
theorem quotient_live_ge_eleven (D : Decomp (Fin 8) (Fin 8) (Fin 8) 18) (hD : D.eval=tau)
    (ha : D.wt1 (vec 8 1)=5) (hc : D.wt3 (vec 8 1)=5) :
    11≤codeLive (univ\activeSlots D.a (vec 8 1)) (fun t => quotientRows*ᵥ D.a t) := by
  obtain ⟨ell,hell⟩ := quotient_paired_weights D hD ha hc
  apply codeLive_ge_eleven _ _ ell
  intro q bit
  have hs := five_commuting_strict (by omega) D hD 1 (by decide +kernel) ha
    (pairedVector (q.val+1) bit) (pairedVector_mem _ _) (paired_nonzero_checked q bit)
  have hr : rankFloor (q.val+1) bit≤(tau.contract1 (pairedVector (q.val+1) bit)).rank := by
    rw [pairedVector_checked ⟨q.val+1,by omega⟩ bit,rank_contract1_vec]
    exact pairedFloor_checked ⟨q.val+1,by omega⟩ bit (Nat.zero_lt_succ q.val)
  rw [hell] at hs
  omega

/-- The five frame slots and eleven nonzero complement restrictions are
all radical-live, and their supports are disjoint. -/
theorem canonical_own_live_sixteen (D : Decomp (Fin 8) (Fin 8) (Fin 8) 18) (hD : D.eval=tau)
    (ha : D.wt1 (vec 8 1)=5) (hc : D.wt3 (vec 8 1)=5) :
    16≤subspaceLive D.a (radical tau (vec 8 1)) := by
  classical
  let I := activeSlots D.a (vec 8 1)
  let J := univ\I
  let Q := J.filter fun t => quotientRows*ᵥ D.a t≠0
  have hN : 11≤Q.card := quotient_live_ge_eleven D hD ha hc
  have hI : I.card=5 := ha
  have hd : Disjoint I Q := by
    apply disjoint_left.2
    intro t htI htQ
    exact (mem_sdiff.1 (mem_filter.1 htQ).1).2 htI
  have hsub : I∪Q⊆univ.filter (fun t => ¬∀ w∈radical tau (vec 8 1),D.a t ⬝ᵥ w=0) := by
    intro t ht
    refine mem_filter.2 ⟨mem_univ _,?_⟩
    intro hv
    rcases mem_union.1 ht with hi | hq
    · have hh := hv _ (self_mem_radical tau_isSymm tau_alt (vec 8 1))
      exact zero_ne_one (hh.symm.trans (mem_filter.1 hi).2)
    · exact (mem_filter.1 hq).2 (quotient_zero_of_vanish _ hv)
  have hh := card_le_card hsub
  rw [card_union_of_disjoint hd,hI] at hh
  change 5+Q.card≤subspaceLive D.a (radical tau (vec 8 1)) at hh
  omega

end Sl3Rank.Sl3.FlagStrict
#print axioms Sl3Rank.Sl3.FlagStrict.canonical_own_live_sixteen
