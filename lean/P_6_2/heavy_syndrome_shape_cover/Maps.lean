import P_6_2.heavy_syndrome_shape_cover.Words

open scoped BigOperators
namespace TanukiP62.HeavyShapeCover
open BooleanField ThirteenSyndrome
noncomputable section
set_option maxHeartbeats 0
set_option maxRecDepth 100000

def rawAction (columns : Array Nat) (v : Nat) : Nat :=
  (List.ofFn fun i : Fin 5 => if Nat.testBit v i.val then columns[i.val]! else 0).foldl Nat.xor 0

def matrix (columns : Array Nat) : Matrix (Fin 5) (Fin 5) F2 :=
  fun i j => value (Nat.testBit columns[j.val]! i.val)

def action (columns : Array Nat) : Syndrome →ₗ[F2] Syndrome := (matrix columns).mulVecLin

theorem action_decodeNat (columns : Array Nat) (v : Nat) :
    decodeNat (rawAction columns v)=action columns (decodeNat v) := by
  unfold rawAction
  rw [decodeNat_fold]
  have hz : decodeNat 0=0 := by funext i;simp [decodeNat,value]
  rw [hz,zero_add,List.map_ofFn,List.sum_ofFn]
  funext i
  change (∑ j : Fin 5,decodeNat (if Nat.testBit v j.val then columns[j.val]! else 0) i)=_
  simp only [action,Matrix.mulVecLin_apply,Matrix.mulVec,matrix,decodeNat]
  apply Finset.sum_congr rfl
  intro j _
  cases h : Nat.testBit v j.val <;> simp [h,value,decodeNat]

def syndromeUnit (i : Fin 5) : Syndrome := Pi.single i 1

theorem decode_basis : ∀ i : Fin 5,decodeNat (2^i.val)=syndromeUnit i := by
  unfold decodeNat syndromeUnit value
  decide +kernel

theorem action_basis (columns : Array Nat) (i : Fin 5) :
    action columns (syndromeUnit i)=decodeNat columns[i.val]! := by
  funext j
  simp [action,Matrix.mulVecLin_apply,Matrix.mulVec,syndromeUnit,Pi.single_apply,matrix,decodeNat]

private theorem coordinate_expansion (q : Syndrome) :
    ∑ i : Fin 5,q i • syndromeUnit i=q := by
  funext j
  simp [Finset.sum_apply,syndromeUnit,Pi.single_apply]

theorem composition_of_basis (columns inverse : Array Nat)
    (h : ∀ i : Fin 5,rawAction inverse columns[i.val]! =2^i.val) :
    (action inverse).comp (action columns)=LinearMap.id := by
  have hb (i : Fin 5) : action inverse (action columns (syndromeUnit i))=syndromeUnit i := by
    rw [action_basis,← action_decodeNat,h i,decode_basis]
  apply LinearMap.ext
  intro q
  change action inverse (action columns q)=q
  have hh : action inverse (action columns q)=q := by
    conv_rhs => rw [← coordinate_expansion q]
    conv_lhs => rw [← coordinate_expansion q]
    rw [map_sum,map_sum]
    apply Finset.sum_congr rfl
    intro i _
    rw [map_smul,map_smul,hb]
  exact hh

def inverseCheck (columns inverse : Array Nat) : Bool :=
  (List.ofFn fun i : Fin 5 => rawAction inverse columns[i.val]! == 2^i.val).all id

theorem inverse_check_sound (columns inverse : Array Nat) (h : inverseCheck columns inverse=true) :
    (action inverse).comp (action columns)=LinearMap.id := by
  apply composition_of_basis
  intro i
  have hs : ∀ b ∈ (List.ofFn fun i : Fin 5 => rawAction inverse columns[i.val]! == 2^i.val),b=true :=
    List.all_eq_true.mp h
  have hi := hs _ (List.mem_ofFn.mpr ⟨i,rfl⟩)
  exact (beq_iff_eq.mp hi)

/-- Explicit forward and inverse columns construct an actual GL5 map. -/
def linearEquiv (columns inverse : Array Nat)
    (hleft : inverseCheck columns inverse=true) (hright : inverseCheck inverse columns=true) :
    Syndrome ≃ₗ[F2] Syndrome :=
  {action columns with
    invFun := action inverse
    left_inv := by
      intro x
      have h := congrArg (fun f : Syndrome →ₗ[F2] Syndrome => f x) (inverse_check_sound columns inverse hleft)
      exact h
    right_inv := by
      intro x
      have h := congrArg (fun f : Syndrome →ₗ[F2] Syndrome => f x) (inverse_check_sound inverse columns hright)
      exact h}

private theorem fold_bounded (xs : List Nat) (v : Nat) (hv : v<32)
    (hxs : ∀ x ∈ xs,x<32) : xs.foldl Nat.xor v<32 := by
  induction xs generalizing v with
  | nil => exact hv
  | cons x xs ih =>
    have hx : x<32 := hxs x (by simp)
    have hxor : Nat.xor v x<32 := by
      change v ^^^ x<2^5
      exact Nat.xor_lt_two_pow hv hx
    exact ih _ hxor (by intro y hy;exact hxs y (by simp [hy]))

theorem rawAction_bounded (columns : Array Nat) (hc : ∀ i : Fin 5,columns[i.val]!<32)
    (v : Nat) : rawAction columns v<32 := by
  apply fold_bounded _ _ (by decide)
  intro x hx
  obtain ⟨i,hi⟩ := List.mem_ofFn.mp hx
  subst x
  split_ifs
  · exact hc _
  · decide

def wordAction (columns : Array Nat) (hc : ∀ i : Fin 5,columns[i.val]!<32) (v : Point) : Point :=
  ⟨rawAction columns v.val,rawAction_bounded columns hc v.val⟩

theorem action_word (columns : Array Nat) (hc : ∀ i : Fin 5,columns[i.val]!<32) (v : Point) :
    decode (wordAction columns hc v)=action columns (decode v) := action_decodeNat _ _

#print axioms action_decodeNat
#print axioms composition_of_basis
#print axioms inverse_check_sound
#print axioms linearEquiv
#print axioms action_word
end
end TanukiP62.HeavyShapeCover
