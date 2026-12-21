import sl3_F_2.alternating_three_rankone_superspaces_F2.Basic
import sl3_F_2.rankone_superspace_cardinality_F2.Main

namespace Sl3Rank.AltThree.FiveSpaces
open Matrix Bits Finset Superspaces
set_option maxHeartbeats 10000000
set_option maxRecDepth 100000

def symCode (m : ℕ) : ℕ := packBits 6 fun i =>
  if i=0 then m.testBit 0 else if i=1 then m.testBit 4 else if i=2 then m.testBit 8
  else if i=3 then xor (m.testBit 1) (m.testBit 3)
  else if i=4 then xor (m.testBit 2) (m.testBit 6)
  else xor (m.testBit 5) (m.testBit 7)

def pairs : List (ℕ × ℕ) := ((List.range 8).filter fun a => decide (0<a)).flatMap fun a =>
  ((List.range 8).filter fun b => decide (0<b)).map fun b => (a,b)

def pairPoints (x y : ℕ) : List ℕ :=
  ((pairs.filter fun p => decide (symCode (productCode p.1 p.2)∈[x,y,x^^^y])).map fun p => productCode p.1 p.2)

def typePoints (m : ℕ) : List ℕ :=
  ((List.range 8).filter fun a => decide (0<a ∧ a≠m)).map fun a => productCode a (a^^^m)

def PairResult (x y : ℕ) : Prop :=
  rankRows 9 (pairPoints x y)≤4 ∨ ∃ m : Fin 7,pairPoints x y=typePoints (m.val+1)
instance (x y : ℕ) : Decidable (PairResult x y) := by unfold PairResult;infer_instance

theorem sigma_code_checked : ∀ a b : Fin 8,
    vec 6 (symCode (productCode a.val b.val))=sigma (productVector (vec 3 a.val) (vec 3 b.val)) := by
  decide +kernel

theorem symCode_bound : ∀ a b : Fin 8,symCode (productCode a.val b.val)<64 := by decide +kernel

theorem xor_vec_checked : ∀ x y : Fin 64,vec 6 (x.val^^^y.val)=vec 6 x.val+vec 6 y.val := by
  decide +kernel

end Sl3Rank.AltThree.FiveSpaces
