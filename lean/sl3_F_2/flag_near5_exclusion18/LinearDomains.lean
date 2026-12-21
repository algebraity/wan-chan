import sl3_F_2.flag_near5_exclusion18.OrdinaryGenerators
import Sl3Rank.Finite
namespace Sl3Rank.BinaryMinor
open Matrix Finset Bits
set_option maxHeartbeats 2000000
set_option maxRecDepth 100000

structure LinearDomain7 where
  equations : List ℕ
  basisMasks : List ℕ

def LinearDomain7.holds (d : LinearDomain7) (v : Fin 7 → F2) : Prop :=
  ∀ z∈d.equations,vec 7 z ⬝ᵥ v=0

def LinearDomain7.good (d : LinearDomain7) : Prop :=
  ∀ v : Fin 128,d.holds (vec 7 v.val) → reduce (echelon 7 d.basisMasks) v.val=0
instance (d : LinearDomain7) : Decidable d.good := by
  unfold LinearDomain7.good LinearDomain7.holds
  infer_instance

theorem echelon_spanL_general (n : ℕ) (B : List ℕ) :
    spanL n ((echelon n B).map Prod.snd)=spanL n B := by
  have h := (echelon_good_span n B [] ⟨by simp,List.Pairwise.nil⟩).2
  simpa only [echelon,List.map_nil,List.append_nil] using h

theorem vec_mem_span_of_reduce_zero (n : ℕ) (B : List ℕ) (v : ℕ)
    (h : reduce (echelon n B) v=0) : vec n v∈spanL n B := by
  have hm := reduce_sub_mem n (echelon n B) v
  rw [h,vec_zero,zero_sub,echelon_spanL_general] at hm
  exact (Submodule.neg_mem_iff _).1 hm

/-- Finite domain completeness proves membership of every actual vector;
it is not a basis-membership assumption on the ordinary factors. -/
theorem LinearDomain7.mem_of_good (d : LinearDomain7) (hd : d.good)
    (v : Fin 7 → F2) (hv : d.holds v) : v∈spanL 7 d.basisMasks := by
  obtain ⟨m,hm,heq⟩ := Sl3.exists_vec 7 v
  rw [← heq]
  apply vec_mem_span_of_reduce_zero
  exact hd ⟨m,hm⟩ (heq ▸ hv)
end Sl3Rank.BinaryMinor
#print axioms Sl3Rank.BinaryMinor.LinearDomain7.mem_of_good
