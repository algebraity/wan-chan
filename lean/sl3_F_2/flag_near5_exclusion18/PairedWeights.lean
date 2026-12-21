import Sl3Rank.Finite
namespace Sl3Rank.BinaryMinor
open Matrix Finset Bits
set_option maxHeartbeats 4000000
set_option maxRecDepth 100000

/-- A selected zero-on-x family has equal inside weights at y and x+y;
the complementary one-on-x slots each contribute exactly one to the pair. -/
theorem selected_paired_weights {r n : ℕ} (g : Fin r → Fin n → F2)
    (S : Finset (Fin r)) (x y : Fin n → F2)
    (hS : ∀ t∈S,g t ⬝ᵥ x=0) (hI : ∀ t∈univ\S,g t ⬝ᵥ x=1) :
    (univ.filter fun t => g t ⬝ᵥ y=1).card+
      (univ.filter fun t => g t ⬝ᵥ (x+y)=1).card=
      2*(S.filter fun t => g t ⬝ᵥ y=1).card+(univ\S).card := by
  classical
  let F (t : Fin r) : ℕ := (if g t ⬝ᵥ y=1 then 1 else 0)+
    (if g t ⬝ᵥ (x+y)=1 then 1 else 0)
  have hsplit : (∑ t : Fin r,F t)=(∑ t∈S,F t)+(∑ t∈univ\S,F t) := by
    have hh := sum_sdiff (f := F) (subset_univ S)
    omega
  have hs : (∑ t∈S,F t)=2*(S.filter fun t => g t ⬝ᵥ y=1).card := by
    rw [card_eq_sum_ones,sum_filter,mul_sum]
    apply sum_congr rfl
    intro t ht
    simp only [F,dotProduct_add,hS t ht,zero_add]
    omega
  have hf : ∀ b : F2,(if b=1 then (1 : ℕ) else 0)+
      (if 1+b=1 then 1 else 0)=1 := by decide +kernel
  have hi : (∑ t∈univ\S,F t)=(univ\S).card := by
    calc
      _ = ∑ _t∈univ\S,1 := by
        apply sum_congr rfl
        intro t ht
        simpa only [F,dotProduct_add,hI t ht] using hf (g t ⬝ᵥ y)
      _ = _ := by simp
  have hp : (univ.filter fun t => g t ⬝ᵥ y=1).card+
      (univ.filter fun t => g t ⬝ᵥ (x+y)=1).card=∑ t : Fin r,F t := by
    rw [card_eq_sum_ones,card_eq_sum_ones,sum_filter,sum_filter,← sum_add_distrib]
  rw [hp,hsplit,hs,hi]
end Sl3Rank.BinaryMinor
#print axioms Sl3Rank.BinaryMinor.selected_paired_weights
