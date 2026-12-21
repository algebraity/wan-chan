import sl3_F_2.semisimple_minimal12_six_completion_query18.ActiveProfiles

namespace Sl3Rank.Sl3.Sem12CompletionCover
open Matrix Finset Bits PC Sem12Actual Sem12Point5 Sem12Active Sem12RemainderActual
open Sem12RemainderDomains Sem12NineRemainderDomains
set_option maxHeartbeats 3000000
set_option maxRecDepth 100000

def fullProfile (i : Fin 28) (a : ℕ) : ℕ :=
  packBits 4 (fun j => if j<4 then bitDot a ((imageContexts i).Wbasis.getD j 0) else false)

theorem bitDot_eq_of_dot_eq (a b z : ℕ)
    (h : vec 8 a ⬝ᵥ vec 8 z=vec 8 b ⬝ᵥ vec 8 z) : bitDot a z=bitDot b z := by
  have hh := (bitDot_correct a z).trans (h.trans (bitDot_correct b z).symm)
  cases ha : bitDot a z <;> cases hb : bitDot b z <;>
    simp_all [Sat.bF]

theorem fullProfile_eq_of_equal_on_radical (i : Fin 28) (a b : ℕ)
    (hW : ∀ j : Fin 4,kernel8 (semContexts i).x ((imageContexts i).Wbasis.getD j.val 0)=true)
    (h : ∀ z∈radical tau (vec 8 (semContexts i).x),vec 8 a ⬝ᵥ z=vec 8 b ⬝ᵥ z) :
    fullProfile i a=fullProfile i b := by
  unfold fullProfile
  congr 1
  funext j
  split_ifs with hj
  · apply bitDot_eq_of_dot_eq
    exact h _ (kernel8_sound _ _ (hW ⟨j,hj⟩))
  · rfl

theorem fullProfile_zero (i : Fin 28) : fullProfile i 0=0 := by
  unfold fullProfile
  have hz (z : ℕ) : bitDot 0 z=false := (bitDot_false_iff _ _).2 (by rw [vec_zero,zero_dotProduct])
  have hf : (fun j => if j<4 then bitDot 0 ((imageContexts i).Wbasis.getD j 0) else false)=
      (fun _ => false) := by
    funext j
    split_ifs <;> simp only [hz]
  rw [hf]
  decide +kernel

structure CoupledRecord where
  line : ℕ
  domain : Fin 9
  activeBasis5 : List ℕ

def CoupledCover (i : Fin 28) (p : Fin 27 → CoupledRecord) : Prop :=
  ∀ a : Fin 256,bitDot a.val (semContexts i).x=false →
    (∃ j : Fin 16,bitDot a.val ((semContexts i).codes j)=true) →
    ∀ k : Fin 9,bitDot a.val (nineContexts i k).y=false →
      ∃ q : Fin 27,(p q).domain=k ∧ (p q).line=fullProfile i a.val

def CoupledMembership (i : Fin 28) (p : Fin 27 → CoupledRecord) : Prop :=
  ∀ q : Fin 27,∀ b : Fin 256,fullProfile i b.val=0 ∨ fullProfile i b.val=(p q).line →
    reduce (echelon 8 (p q).activeBasis5) b.val=0

/-- Every original full active column, including an arbitrary Ann(W)
lift of a zero or common profile, belongs to the literal active domain. -/
theorem original_active_columns_in_full_domain
    {r : ℕ} (D : Decomp (Fin 8) (Fin 8) (Fin 8) r) (i : Fin 28)
    (t0 : pointActive D (semContexts i).x) (a : ℕ) (hae : vec 8 a=D.a t0)
    (hprofiles : ∀ t : pointActive D (semContexts i).x,
      (∀ z∈radical tau (vec 8 (semContexts i).x),D.a t ⬝ᵥ z=0) ∨
      (∀ z∈radical tau (vec 8 (semContexts i).x),D.a t ⬝ᵥ z=D.a t0 ⬝ᵥ z))
    (p : Fin 27 → CoupledRecord)
    (hW : ∀ j : Fin 4,kernel8 (semContexts i).x ((imageContexts i).Wbasis.getD j.val 0)=true)
    (hmem : CoupledMembership i p) (q : Fin 27) (hline : (p q).line=fullProfile i a) :
    ∀ t : pointActive D (semContexts i).x,D.a t∈spanL 8 (p q).activeBasis5 := by
  intro t
  obtain ⟨b,hb,hbe⟩ := exists_vec 8 (D.a t)
  have hb256 : b<256 := by norm_num at hb;exact hb
  have hprofile : fullProfile i b=0 ∨ fullProfile i b=(p q).line := by
    rcases hprofiles t with hz | he
    · left
      rw [← fullProfile_zero i]
      apply fullProfile_eq_of_equal_on_radical i b 0 hW
      intro z hzW
      rw [hbe,vec_zero,zero_dotProduct]
      exact hz z hzW
    · right
      rw [hline]
      apply fullProfile_eq_of_equal_on_radical i b a hW
      intro z hzW
      rw [hbe,hae]
      exact he z hzW
  rw [← hbe]
  exact vec_mem_spanL_of_reduce_zero _ b (hmem q ⟨b,hb256⟩ hprofile)

end Sl3Rank.Sl3.Sem12CompletionCover
#print axioms Sl3Rank.Sl3.Sem12CompletionCover.bitDot_eq_of_dot_eq
#print axioms Sl3Rank.Sl3.Sem12CompletionCover.fullProfile_eq_of_equal_on_radical
#print axioms Sl3Rank.Sl3.Sem12CompletionCover.fullProfile_zero
#print axioms Sl3Rank.Sl3.Sem12CompletionCover.original_active_columns_in_full_domain
