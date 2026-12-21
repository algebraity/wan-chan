import Mathlib.Data.List.Basic
import Mathlib.Data.Nat.Basic
import Mathlib.Tactic

namespace Sl3Rank.Sl3.Sem12FamilyCover
set_option maxHeartbeats 12000000
set_option maxRecDepth 200000

def packDigits (base : ℕ) : List ℕ → ℕ
  | []=>0
  | x::xs=>x+base*packDigits base xs

def packedDigit (base packed index : ℕ) : ℕ := packed/base^index%base

theorem packDigits_lookup (base : ℕ) (hb : 0<base) (xs : List ℕ)
    (hbound : ∀ x∈xs,x<base) (index : ℕ) :
    packedDigit base (packDigits base xs) index=xs.getD index 0 := by
  unfold packedDigit
  induction xs generalizing index with
  | nil => simp [packDigits]
  | cons x xs ih =>
    have hx : x<base:=hbound x (by simp)
    have hxs : ∀ y∈xs,y<base:=fun y hy=>hbound y (by simp only [List.mem_cons];exact Or.inr hy)
    cases index with
    | zero => simp [packDigits,Nat.add_mod,Nat.mod_eq_of_lt hx]
    | succ index =>
      change (x+base*packDigits base xs)/base^(index+1)%base=xs.getD index 0
      have hd : (x+base*packDigits base xs)/base=packDigits base xs := by
        rw [Nat.add_mul_div_left _ _ hb,Nat.div_eq_of_lt hx]
        simp
      rw [Nat.pow_succ,Nat.mul_comm (base^index) base,← Nat.div_div_eq_div_mul,hd]
      exact ih hxs index

end Sl3Rank.Sl3.Sem12FamilyCover
#print axioms Sl3Rank.Sl3.Sem12FamilyCover.packDigits_lookup
