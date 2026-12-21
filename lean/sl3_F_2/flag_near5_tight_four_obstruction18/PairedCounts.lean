import sl3_F_2.flag_near5_tight_four_obstruction18.PairedGeometry

namespace Sl3Rank.Sl3.FlagFour
open Matrix Finset Bits PC Finite.Leaves
set_option maxHeartbeats 3200000
set_option maxRecDepth 100000

/-- Bind physical point floors to the same nine projected slots while preserving
all repeated factors and the common five-slot radical restriction. -/
theorem family_paired_floors (D : Decomp (Fin 8) (Fin 8) (Fin 8) 18) (hD : D.eval=tau)
    (ha : D.wt1 (vec 8 1)=5) (hb : D.wt2 (vec 8 1)=4) (hc : D.wt3 (vec 8 1)=5)
    (f : Fin 18 → V8)
    (hI : ∀ t∈activeSlots D.a (vec 8 1),f t ⬝ᵥ vec 8 1=1)
    (hK : ∀ t∈activeSlots D.b (vec 8 1),∀ w∈radical tau (vec 8 1),f t ⬝ᵥ w=0)
    (hR : ∀ t∈remainingSlots D (vec 8 1),f t ⬝ᵥ vec 8 1=0)
    (hcommon : ∀ s∈activeSlots D.a (vec 8 1),∀ t∈activeSlots D.a (vec 8 1),
      quotientRows*ᵥ f s=quotientRows*ᵥ f t)
    (hfloor : ∀ q : ℕ,0<q → q<8 → ∀ bit : Bool,
      rankFloor q bit≤(univ.filter fun t => f t ⬝ᵥ pairedVector q bit=1).card) :
    PairedFloors (fun t => quotientRows*ᵥ f (remainingEquiv D hD ha hb hc t)) := by
  classical
  let I := activeSlots D.a (vec 8 1)
  let K := activeSlots D.b (vec 8 1)
  let R := remainingSlots D (vec 8 1)
  have hIcard : I.card=5 := ha
  have hIne : I.Nonempty := card_pos.1 (by omega)
  obtain ⟨s,hs⟩ := hIne
  obtain ⟨l,hl,he⟩ := Sl3.exists_vec 3 (quotientRows*ᵥ f s)
  have hl8 : l<8 := by simpa using hl
  refine ⟨⟨l,hl8⟩,?_⟩
  intro q hq0 hq bit
  let F : Fin 18 → ℕ := fun t => if f t ⬝ᵥ pairedVector q bit=1 then 1 else 0
  have hsplit : (∑ t : Fin 18,F t)=(∑ t∈R,F t)+(∑ t∈I,F t)+(∑ t∈K,F t) := by
    have hh := sum_sdiff (f := F) (subset_univ (I∪K))
    rw [sum_union (active_blocks_disjoint D hD 1 (by decide +kernel) ha hc)] at hh
    change (∑ t∈R,F t)+((∑ t∈I,F t)+(∑ t∈K,F t))=∑ t : Fin 18,F t at hh
    omega
  have hIsum : (∑ t∈I,F t)=contribution l q bit := by
    have hv (t) (ht : t∈I) : f t ⬝ᵥ pairedVector q bit=
        vec 3 l ⬝ᵥ vec 3 q+(if bit then 1 else 0) := by
      rw [paired_dot,hI t ht,← hcommon s hs t ht,← he]
    unfold contribution
    by_cases hp : vec 3 l ⬝ᵥ vec 3 q+(if bit then 1 else 0)=1
    · rw [if_pos hp]
      calc
        _ = ∑ _t∈I,1 := by apply sum_congr rfl;intro t ht;simp only [F,hv t ht,if_pos hp]
        _ = 5 := by simp only [sum_const,smul_eq_mul,Nat.mul_one];exact hIcard
    · rw [if_neg hp]
      apply sum_eq_zero
      intro t ht
      simp only [F,hv t ht,if_neg hp]
  have hKsum : (∑ t∈K,F t)=0 := by
    apply sum_eq_zero
    intro t ht
    simp only [F,hK t ht _ (pairedVector_mem q bit),zero_ne_one,if_false]
  have hRsum : (∑ t∈R,F t)=smallWeight
      (fun t => quotientRows*ᵥ f (remainingEquiv D hD ha hb hc t)) q := by
    rw [← sum_remaining D hD ha hb hc F]
    unfold smallWeight
    rw [card_eq_sum_ones,sum_filter]
    apply sum_congr rfl
    intro t ht
    have hr := hR (remainingEquiv D hD ha hb hc t) (remainingEquiv D hD ha hb hc t).2
    simp only [F,paired_dot,hr,ite_self,add_zero]
  have hfull : (univ.filter fun t => f t ⬝ᵥ pairedVector q bit=1).card=∑ t : Fin 18,F t := by
    rw [card_eq_sum_ones,sum_filter]
  have hh := hfloor q hq0 hq bit
  rw [hfull,hsplit,hIsum,hKsum,hRsum,Nat.add_zero] at hh
  exact hh

end Sl3Rank.Sl3.FlagFour
#print axioms Sl3Rank.Sl3.FlagFour.family_paired_floors
