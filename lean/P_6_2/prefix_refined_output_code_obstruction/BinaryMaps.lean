import P_6_2.prefix_refined_output_code_obstruction.Transport

open scoped BigOperators
namespace TanukiP62.OutputCodeObstruction.BinaryMaps
open BooleanField
noncomputable section
set_option maxHeartbeats 0

def decode (n v : Nat) : Fin n → F2 := fun i => value (Nat.testBit v i.val)
def unit (n : Nat) (i : Fin n) : Fin n → F2 := Pi.single i 1
def rawAction (n : Nat) (columns : Array Nat) (v : Nat) : Nat :=
  (List.ofFn fun i : Fin n => if Nat.testBit v i.val then columns[i.val]! else 0).foldl Nat.xor 0

def matrix (n m : Nat) (columns : Array Nat) : Matrix (Fin m) (Fin n) F2 :=
  fun i j => value (Nat.testBit columns[j.val]! i.val)
def action (n m : Nat) (columns : Array Nat) : (Fin n → F2) →ₗ[F2] (Fin m → F2) :=
  (matrix n m columns).mulVecLin

theorem decode_xor (n v w : Nat) : decode n (Nat.xor v w)=decode n v+decode n w := by
  funext i
  change value (Nat.testBit (v ^^^ w) i.val)=_
  rw [Nat.testBit_xor]
  exact xor_is_addition _ _

theorem decode_fold (n : Nat) (xs : List Nat) (v : Nat) :
    decode n (xs.foldl Nat.xor v)=decode n v+(xs.map (decode n)).sum := by
  induction xs generalizing v with
  | nil => simp
  | cons x xs ih =>
    rw [List.foldl_cons,ih,decode_xor]
    simp [List.map_cons,List.sum_cons,add_assoc]

theorem action_decode (n m : Nat) (columns : Array Nat) (v : Nat) :
    decode m (rawAction n columns v)=action n m columns (decode n v) := by
  unfold rawAction
  rw [decode_fold]
  have hz : decode m 0=0 := by funext i;simp [decode,value]
  rw [hz,zero_add,List.map_ofFn,List.sum_ofFn]
  funext i
  rw [Finset.sum_apply]
  change (∑ j : Fin n,decode m (if Nat.testBit v j.val then columns[j.val]! else 0) i)=_
  simp only [action,Matrix.mulVecLin_apply,Matrix.mulVec,matrix,decode]
  apply Finset.sum_congr rfl
  intro j _
  cases h : Nat.testBit v j.val <;> simp [h,value,decode]

theorem decode_basis (n : Nat) (i : Fin n) : decode n (2^i.val)=unit n i := by
  funext j
  by_cases hj : j=i
  · subst j
    simp [decode,unit,Pi.single_apply,value]
  · have hn : i.val≠j.val := by intro he;exact hj (Fin.ext he.symm)
    simp [decode,unit,Pi.single_apply,Ne.symm hj,Nat.testBit_two_pow_of_ne hn,value]

theorem action_basis (n m : Nat) (columns : Array Nat) (i : Fin n) :
    action n m columns (unit n i)=decode m columns[i.val]! := by
  funext j
  simp [action,Matrix.mulVecLin_apply,Matrix.mulVec,unit,Pi.single_apply,matrix,decode]

theorem coordinate_expansion (n : Nat) (q : Fin n → F2) : ∑ i : Fin n,q i • unit n i=q := by
  funext j
  simp [Finset.sum_apply,unit,Pi.single_apply]

theorem maps_equal_on_basis {n m : Nat} (F G : (Fin n → F2) →ₗ[F2] (Fin m → F2))
    (h : ∀ i,F (unit n i)=G (unit n i)) : F=G := by
  apply LinearMap.ext
  intro q
  conv_lhs => rw [← coordinate_expansion n q,map_sum]
  conv_rhs => rw [← coordinate_expansion n q,map_sum]
  apply Finset.sum_congr rfl
  intro i _
  rw [map_smul,map_smul,h i]

def inverseCheck (n : Nat) (columns inverse : Array Nat) : Bool :=
  (List.ofFn fun i : Fin n => rawAction n inverse columns[i.val]! == 2^i.val).all id

theorem inverse_check_sound (n : Nat) (columns inverse : Array Nat) (h : inverseCheck n columns inverse=true) :
    (action n n inverse).comp (action n n columns)=LinearMap.id := by
  apply maps_equal_on_basis
  intro i
  have hi : rawAction n inverse columns[i.val]! = 2^i.val := by
    have hs := List.all_eq_true.mp h
    exact beq_iff_eq.mp (hs _ (List.mem_ofFn.mpr ⟨i,rfl⟩))
  rw [LinearMap.comp_apply,action_basis,← action_decode,hi,decode_basis]
  rfl

def linearEquiv (n : Nat) (columns inverse : Array Nat)
    (hl : inverseCheck n columns inverse=true) (hr : inverseCheck n inverse columns=true) :
    (Fin n → F2) ≃ₗ[F2] (Fin n → F2) :=
  { action n n columns with
    invFun := action n n inverse
    left_inv := by intro q;exact congrArg (fun f : (Fin n → F2) →ₗ[F2] (Fin n → F2) => f q) (inverse_check_sound n columns inverse hl)
    right_inv := by intro q;exact congrArg (fun f : (Fin n → F2) →ₗ[F2] (Fin n → F2) => f q) (inverse_check_sound n inverse columns hr) }

#print axioms action_decode
#print axioms inverse_check_sound
#print axioms linearEquiv
end
end TanukiP62.OutputCodeObstruction.BinaryMaps
