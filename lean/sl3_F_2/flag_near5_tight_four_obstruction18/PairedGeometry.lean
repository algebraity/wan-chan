import sl3_F_2.flag_near5_tight_four_obstruction18.Actual
import sl3_F_2.flag_near5_tight_four_obstruction18.Finite.Leaves.Main

namespace Sl3Rank.Sl3.FlagFour
open Matrix Finset Bits PC Finite.Leaves
set_option maxHeartbeats 2600000
set_option maxRecDepth 100000

def pairedCode (q : ℕ) (bit : Bool) : ℕ :=
  (if bit then 1 else 0)+2*(q%2)+32*((q/2)%2)+64*((q/4)%2)

def pairedVector (q : ℕ) (bit : Bool) : V8 :=
  quotientRowsᵀ*ᵥ vec 3 q+(if bit then vec 8 1 else 0)

theorem pairedVector_checked : ∀ (q : Fin 8) (bit : Bool),pairedVector q bit=vec 8 (pairedCode q bit) := by
  decide +kernel

theorem pairedFloor_checked : ∀ (q : Fin 8) (bit : Bool),0<q.val →
    rankFloor q.val bit≤rankRows 8 (List.ofFn (contrRows (pairedCode q.val bit))) := by
  decide +kernel

theorem paired_floor (D : Decomp (Fin 8) (Fin 8) (Fin 8) 18) (hD : D.eval=tau)
    (q : ℕ) (hq0 : 0<q) (hq : q<8) (bit : Bool) :
    rankFloor q bit≤D.wt1 (pairedVector q bit) := by
  have he := pairedVector_checked ⟨q,hq⟩ bit
  have hr : rankFloor q bit≤(tau.contract1 (pairedVector q bit)).rank := by
    rw [he,rank_contract1_vec]
    exact pairedFloor_checked ⟨q,hq⟩ bit hq0
  have hw := D.rank_contract1_le_wt1 (pairedVector q bit)
  rw [hD] at hw
  exact hr.trans hw

theorem pairedVector_mem (q : ℕ) (bit : Bool) : pairedVector q bit∈radical tau (vec 8 1) := by
  have hq : quotientRowsᵀ*ᵥ vec 3 q∈radical tau (vec 8 1) := by
    have he : quotientRowsᵀ*ᵥ vec 3 q=∑ i : Fin 3,(vec 3 q i) • quotientRows i := by
      funext j
      simp only [Matrix.mulVec,dotProduct,Matrix.transpose_apply,Finset.sum_apply,Pi.smul_apply,smul_eq_mul]
      apply Finset.sum_congr rfl
      intro i _
      ring
    rw [he]
    exact Submodule.sum_mem _ (fun i _ => Submodule.smul_mem _ _ (quotientRows_mem i))
  unfold pairedVector
  apply Submodule.add_mem _ hq
  cases bit
  · exact Submodule.zero_mem _
  · exact self_mem_radical tau_isSymm tau_alt _

theorem paired_dot (v : V8) (q : ℕ) (bit : Bool) :
    v ⬝ᵥ pairedVector q bit=(quotientRows*ᵥ v) ⬝ᵥ vec 3 q+
      (if bit then v ⬝ᵥ vec 8 1 else 0) := by
  unfold pairedVector
  rw [dotProduct_add]
  congr 1
  · rw [Matrix.dotProduct_mulVec]
    congr 1
    funext i
    change (∑ j,v j*quotientRows i j)=(∑ j,quotientRows i j*v j)
    apply Finset.sum_congr rfl
    intro j _
    ring
  · cases bit <;> simp

end Sl3Rank.Sl3.FlagFour
#print axioms Sl3Rank.Sl3.FlagFour.paired_floor
