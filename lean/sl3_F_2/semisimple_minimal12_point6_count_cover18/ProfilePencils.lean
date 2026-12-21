import sl3_F_2.semisimple_minimal12_point6_count_cover18.ProfileHistogram
import Sl3Rank.Pencil

namespace Sl3Rank.Sl3.Sem12ProfileCounts
open Matrix Finset Bits
set_option maxHeartbeats 4000000

def zeroTypeSet (v w : ℕ) : Finset (Fin 15) :=
  univ.filter fun j => vec 4 (j.val+1) ⬝ᵥ vec 4 v=0 ∧
    vec 4 (j.val+1) ⬝ᵥ vec 4 w=0

def liveTypeSet (v w : ℕ) : Finset (Fin 15) :=
  univ.filter fun j => vec 4 (j.val+1) ⬝ᵥ vec 4 v≠0 ∨
    vec 4 (j.val+1) ⬝ᵥ vec 4 w≠0

def zeroCount (n : Fin 15 → ℕ) (v w : ℕ) : ℕ := ∑ j∈zeroTypeSet v w,n j
def liveCount (n : Fin 15 → ℕ) (v w : ℕ) : ℕ := ∑ j∈liveTypeSet v w,n j

theorem weighted_count_three (n : ℕ) (a b : F2) :
    (if a=1 then n else 0)+(if b=1 then n else 0)+(if a+b=1 then n else 0)=
      if a≠0 ∨ b≠0 then 2*n else 0 := by
  rcases F2.eq_zero_or_eq_one a with rfl | rfl <;>
    rcases F2.eq_zero_or_eq_one b with rfl | rfl <;>
    simp [F2.add_self,Nat.two_mul]

theorem histogram_three_eq (n : Fin 15 → ℕ) (v w : ℕ) :
    countWeight n v+countWeight n w+countWeight n (v^^^w)=2*liveCount n v w := by
  classical
  simp only [countWeight,typeSet,liveCount,liveTypeSet,Finset.sum_filter]
  rw [← Finset.sum_add_distrib,← Finset.sum_add_distrib,Finset.mul_sum]
  apply Finset.sum_congr rfl
  intro j hj
  rw [vec_xor,dotProduct_add,weighted_count_three]
  split_ifs <;> simp

theorem zero_add_live (n : Fin 15 → ℕ) (v w : ℕ) :
    zeroCount n v w+liveCount n v w=∑ j,n j := by
  classical
  have hh := Finset.sum_filter_add_sum_filter_not univ
    (fun j : Fin 15 => vec 4 (j.val+1) ⬝ᵥ vec 4 v=0 ∧
      vec 4 (j.val+1) ⬝ᵥ vec 4 w=0) n
  simpa only [zeroCount,zeroTypeSet,liveCount,liveTypeSet,not_and_or] using hh

/-- Every intrinsic pencil lower bound gives a capacity bound on the very same
original twelve selected restrictions; no re-expression of the tensor is used. -/
theorem original_pencil_live_lower {r : ℕ}
    (D : Decomp (Fin 8) (Fin 8) (Fin 8) r) (e : Fin 12 ↪ Fin r)
    (W : Fin 4 → Fin 8 → F2) (q : Fin 12 → Fin 15)
    (hq : ∀ t h,D.b (e t) ⬝ᵥ W h=bitF ((q t).val+1) h.val)
    (hout : ∀ j,j∉Set.range e → ∀ h,D.b j ⬝ᵥ W h=0)
    (v w k : ℕ) (yv yw : Fin 8 → F2)
    (hv : yv=∑ h : Fin 4,vec 4 v h • W h)
    (hw : yw=∑ h : Fin 4,vec 4 w h • W h)
    (hk : k≤D.eval.rrank ⊤ (plane yv yw) ⊤) :
    k≤liveCount (multiplicity q) v w := by
  have hs : yv+yw=∑ h : Fin 4,vec 4 (v^^^w) h • W h := by
    rw [vec_xor]
    simp only [Pi.add_apply,add_smul,Finset.sum_add_distrib,← hv,← hw]
  have hsum := D.weight_sum_ge2 yv yw
  rw [original_point_weight_eq_histogram D e W q hq hout v yv hv,
    original_point_weight_eq_histogram D e W q hq hout w yw hw,
    original_point_weight_eq_histogram D e W q hq hout (v^^^w) (yv+yw) hs,
    histogram_three_eq] at hsum
  omega

/-- At most `12-k` original selected profiles annihilate the pencil when its
intrinsic tensor rank is at least `k`. Outside factors are kept explicitly. -/
theorem original_pencil_zero_upper {r : ℕ}
    (D : Decomp (Fin 8) (Fin 8) (Fin 8) r) (e : Fin 12 ↪ Fin r)
    (W : Fin 4 → Fin 8 → F2) (q : Fin 12 → Fin 15)
    (hq : ∀ t h,D.b (e t) ⬝ᵥ W h=bitF ((q t).val+1) h.val)
    (hout : ∀ j,j∉Set.range e → ∀ h,D.b j ⬝ᵥ W h=0)
    (v w k : ℕ) (yv yw : Fin 8 → F2)
    (hv : yv=∑ h : Fin 4,vec 4 v h • W h)
    (hw : yw=∑ h : Fin 4,vec 4 w h • W h)
    (hk : k≤D.eval.rrank ⊤ (plane yv yw) ⊤) :
    zeroCount (multiplicity q) v w≤12-k := by
  have hl := original_pencil_live_lower D e W q hq hout v w k yv yw hv hw hk
  have hp := zero_add_live (multiplicity q) v w
  have ht := total_multiplicity q
  omega

end Sl3Rank.Sl3.Sem12ProfileCounts
#print axioms Sl3Rank.Sl3.Sem12ProfileCounts.weighted_count_three
#print axioms Sl3Rank.Sl3.Sem12ProfileCounts.histogram_three_eq
#print axioms Sl3Rank.Sl3.Sem12ProfileCounts.zero_add_live
#print axioms Sl3Rank.Sl3.Sem12ProfileCounts.original_pencil_live_lower
#print axioms Sl3Rank.Sl3.Sem12ProfileCounts.original_pencil_zero_upper
