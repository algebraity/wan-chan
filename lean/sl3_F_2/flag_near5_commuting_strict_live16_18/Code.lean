import sl3_F_2.flag_near5_commuting_strict_live16_18.Scalar

namespace Sl3Rank.Sl3.FlagStrict
open Matrix Finset Bits PC FlagFour
set_option maxHeartbeats 6000000
set_option maxRecDepth 100000

abbrev V3 := Fin 3 → F2

def codeWeight {ι : Type*} [DecidableEq ι] (J : Finset ι) (f : ι → V3) (q : ℕ) : ℕ :=
  (J.filter fun t => f t ⬝ᵥ vec 3 q=1).card

def codeLive {ι : Type*} [DecidableEq ι] (J : Finset ι) (f : ι → V3) : ℕ :=
  (J.filter fun t => f t≠0).card

theorem bit_indicator (v : F2) : (if v=1 then (1 : F2) else 0)=v := by
  rcases F2.eq_zero_or_eq_one v with rfl | rfl <;> decide

theorem codeWeight_cast {ι : Type*} [DecidableEq ι] (J : Finset ι) (f : ι → V3) (q : ℕ) :
    (codeWeight J f q : F2)=(∑ t∈J,f t) ⬝ᵥ vec 3 q := by
  unfold codeWeight
  rw [card_eq_sum_ones,sum_filter,Nat.cast_sum]
  simp only [Nat.cast_ite,Nat.cast_one,Nat.cast_zero,bit_indicator]
  exact (sum_dotProduct J f (vec 3 q)).symm

theorem word_count_checked : ∀ p : Fin 8,
    (∑ q : Fin 7,if vec 3 p.val ⬝ᵥ vec 3 (q.val+1)=1 then (1 : ℕ) else 0)=
      if vec 3 p.val=0 then 0 else 4 := by decide +kernel

theorem codeWeight_sum {ι : Type*} [DecidableEq ι] (J : Finset ι) (f : ι → V3) :
    (∑ q : Fin 7,codeWeight J f (q.val+1))=4*codeLive J f := by
  classical
  have hlocal (t : ι) : (∑ q : Fin 7,if f t ⬝ᵥ vec 3 (q.val+1)=1 then (1 : ℕ) else 0)=
      if f t=0 then 0 else 4 := by
    obtain ⟨p,hp,he⟩ := Sl3.exists_vec 3 (f t)
    rw [← he]
    exact word_count_checked ⟨p,hp⟩
  unfold codeWeight codeLive
  simp_rw [card_eq_sum_ones,sum_filter]
  rw [sum_comm]
  simp_rw [hlocal]
  rw [mul_sum]
  apply sum_congr rfl
  intro t ht
  by_cases hf : f t=0 <;> simp [hf]

/-- A common quotient line and all strict paired floors force at least eleven
nonzero quotient columns; zero and repeated columns remain allowed. -/
theorem codeLive_ge_eleven {ι : Type*} [DecidableEq ι] (J : Finset ι) (f : ι → V3)
    (ell : Fin 8)
    (hf : ∀ q : Fin 7,∀ bit : Bool,
      FlagFour.Finite.Leaves.rankFloor (q.val+1) bit+1≤
        codeWeight J f (q.val+1)+FlagFour.Finite.Leaves.contribution ell.val (q.val+1) bit) :
    11≤codeLive J f := by
  classical
  obtain ⟨p,hp,he⟩ := Sl3.exists_vec 3 (∑ t∈J,f t)
  have hpar (q : Fin 7) : codeWeight J f (q.val+1)%2=parityBit p (q.val+1) := by
    have hh := congrArg ZMod.val (codeWeight_cast J f (q.val+1))
    rw [← he,ZMod.val_natCast] at hh
    exact hh
  have hh := quotient_sum_ge_fortytwo ell ⟨p,hp⟩ (fun q => codeWeight J f (q.val+1)) hpar hf
  rw [codeWeight_sum] at hh
  omega

end Sl3Rank.Sl3.FlagStrict
#print axioms Sl3Rank.Sl3.FlagStrict.codeLive_ge_eleven
