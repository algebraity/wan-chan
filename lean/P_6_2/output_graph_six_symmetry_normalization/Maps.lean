import P_6_2.output_graph_six_symmetry_normalization.Data

open scoped BigOperators
namespace TanukiP62.OutputGraphSymmetry
open BooleanField
noncomputable section
set_option maxHeartbeats 0
set_option maxRecDepth 100000

def decodeNat (v : Nat) : Packed := fun i => value (Nat.testBit v i.val)

theorem decodeNat_xor (v w : Nat) : decodeNat (Nat.xor v w)=decodeNat v+decodeNat w := by
  funext i
  change value (Nat.testBit (v ^^^ w) i.val)=_
  rw [Nat.testBit_xor]
  exact xor_is_addition _ _

theorem decodeNat_fold (xs : List Nat) (v : Nat) :
    decodeNat (xs.foldl Nat.xor v)=decodeNat v+(xs.map decodeNat).sum := by
  induction xs generalizing v with
  | nil => simp
  | cons x xs ih =>
    rw [List.foldl_cons,ih,decodeNat_xor]
    simp [List.map_cons,List.sum_cons,add_assoc]

def rawAction (g : Fin 6) (v : Nat) : Nat :=
  (List.ofFn fun i : Fin 11 => if Nat.testBit v i.val then basisColumns g i else 0).foldl Nat.xor 0

private theorem fold_bounded (xs : List Nat) (v : Nat) (hv : v<2048)
    (hxs : ∀ x ∈ xs,x<2048) : xs.foldl Nat.xor v<2048 := by
  induction xs generalizing v with
  | nil => exact hv
  | cons x xs ih =>
    have hx : x<2048 := hxs x (by simp)
    have hxor : Nat.xor v x<2048 := by
      change v ^^^ x<2^11
      exact Nat.xor_lt_two_pow hv hx
    exact ih _ hxor (by intro y hy;exact hxs y (by simp [hy]))

theorem columns_bounded : ∀ (g : Fin 6) (i : Fin 11),basisColumns g i<2048 := by
  decide +kernel

theorem rawAction_bounded (g : Fin 6) (v : Nat) : rawAction g v<2048 := by
  apply fold_bounded _ _ (by decide)
  intro x hx
  obtain ⟨i,hi⟩ := List.mem_ofFn.mp hx
  subst x
  split_ifs
  · exact columns_bounded _ _
  · decide

def wordAction (g : Fin 6) (v : Word) : Word := ⟨rawAction g v.val,rawAction_bounded g v.val⟩

def matrix (g : Fin 6) : Matrix (Fin 11) (Fin 11) F2 :=
  fun i j => value (Nat.testBit (basisColumns g j) i.val)

def action (g : Fin 6) : Packed →ₗ[F2] Packed := (matrix g).mulVecLin

theorem action_word (g : Fin 6) (v : Word) :
    decode (wordAction g v)=action g (decode v) := by
  change decodeNat (rawAction g v.val)=_
  unfold rawAction
  rw [decodeNat_fold]
  have hz : decodeNat 0=0 := by funext i;simp [decodeNat,value]
  rw [hz,zero_add,List.map_ofFn,List.sum_ofFn]
  funext i
  change (∑ j : Fin 11,decodeNat (if Nat.testBit v.val j.val then basisColumns g j else 0) i)=_
  simp only [action,Matrix.mulVecLin_apply,Matrix.mulVec,decode,matrix,decodeNat]
  apply Finset.sum_congr rfl
  intro j _
  cases h : Nat.testBit v.val j.val <;> simp [decode,h,value]

/-- Composition is checked on actual field matrices, so it holds on every
packed field vector by linearity, without enumerating vector pairs. -/
theorem matrix_composition : ∀ g h : Fin 6,matrix (composition g h)=matrix g*matrix h := by
  intro g h
  ext i j
  revert g h i j
  unfold matrix composition basisColumns value
  decide +kernel

theorem matrix_identity : matrix 0=1 := by
  ext i j
  change matrix 0 i j=(if i=j then (1 : F2) else 0)
  revert i j
  unfold matrix basisColumns value
  decide +kernel

theorem inverse_indices : ∀ g : Fin 6,composition (inverse g) g=0 ∧ composition g (inverse g)=0 := by
  decide +kernel

theorem action_composition (g h : Fin 6) : action (composition g h)=(action g).comp (action h) := by
  unfold action
  rw [matrix_composition,Matrix.mulVecLin_mul]

theorem action_identity : action 0=LinearMap.id := by
  unfold action
  rw [matrix_identity]
  ext x i
  simp

def symmetry (g : Fin 6) : Packed ≃ₗ[F2] Packed :=
  {action g with
    invFun := action (inverse g)
    left_inv := by
      intro x
      have h := congrArg (fun f : Packed →ₗ[F2] Packed => f x) (action_composition (inverse g) g)
      rw [(inverse_indices g).1,action_identity] at h
      exact h.symm
    right_inv := by
      intro x
      have h := congrArg (fun f : Packed →ₗ[F2] Packed => f x) (action_composition g (inverse g))
      rw [(inverse_indices g).2,action_identity] at h
      exact h.symm}

/-- A literal quotient action reads the bottom right eight by eight block. -/
def quotientMatrix (g : Fin 6) : Matrix (Fin 8) (Fin 8) F2 :=
  fun i j => matrix g ⟨i.val+3,by omega⟩ ⟨j.val+3,by omega⟩
def quotientAction (g : Fin 6) : DistinctOutputProfile.Coeff →ₗ[F2] DistinctOutputProfile.Coeff :=
  (quotientMatrix g).mulVecLin

theorem quotient_factor : ∀ g : Fin 6,quotient.comp (action g)=(quotientAction g).comp quotient := by
  intro g
  ext i j
  revert g i j
  unfold quotient quotientAction quotientMatrix action matrix basisColumns value
  decide +kernel

theorem quotient_matrix_composition : ∀ g h : Fin 6,
    quotientMatrix (composition g h)=quotientMatrix g*quotientMatrix h := by
  intro g h
  ext i j
  revert g h i j
  unfold quotientMatrix matrix composition basisColumns value
  decide +kernel

theorem quotient_matrix_identity : quotientMatrix 0=1 := by
  ext i j
  change quotientMatrix 0 i j=(if i=j then (1 : F2) else 0)
  revert i j
  unfold quotientMatrix matrix basisColumns value
  decide +kernel

theorem quotient_action_composition (g h : Fin 6) :
    quotientAction (composition g h)=(quotientAction g).comp (quotientAction h) := by
  unfold quotientAction
  rw [quotient_matrix_composition,Matrix.mulVecLin_mul]

theorem quotient_action_identity : quotientAction 0=LinearMap.id := by
  unfold quotientAction
  rw [quotient_matrix_identity,Matrix.mulVecLin_one]

def quotientSymmetry (g : Fin 6) :
    DistinctOutputProfile.Coeff ≃ₗ[F2] DistinctOutputProfile.Coeff :=
  {quotientAction g with
    invFun := quotientAction (inverse g)
    left_inv := by
      intro x
      have h := congrArg (fun f : DistinctOutputProfile.Coeff →ₗ[F2] DistinctOutputProfile.Coeff => f x)
        (quotient_action_composition (inverse g) g)
      rw [(inverse_indices g).1,quotient_action_identity] at h
      exact h.symm
    right_inv := by
      intro x
      have h := congrArg (fun f : DistinctOutputProfile.Coeff →ₗ[F2] DistinctOutputProfile.Coeff => f x)
        (quotient_action_composition g (inverse g))
      rw [(inverse_indices g).2,quotient_action_identity] at h
      exact h.symm}

theorem evaluation_preserved (g : Fin 6) (x : Packed) : Evaluation (action g x) ↔ Evaluation x := by
  have hf := congrArg (fun f : Packed →ₗ[F2] DistinctOutputProfile.Coeff => f x) (quotient_factor g)
  change quotient (action g x)=quotientAction g (quotient x) at hf
  unfold Evaluation
  rw [hf]
  change quotientSymmetry g (quotient x)=0 ↔ quotient x=0
  rw [← map_zero (quotientSymmetry g)]
  exact (quotientSymmetry g).injective.eq_iff

theorem encode_action (g : Fin 6) (x : Packed) : encode (action g x)=wordAction g (encode x) := by
  have h := action_word g (encode x)
  rw [decode_encode] at h
  have he := congrArg encode h
  simpa only [encode_decode] using he.symm

#print axioms quotient_matrix_composition
#print axioms quotient_action_identity
#print axioms evaluation_preserved
#print axioms encode_action

#print axioms columns_bounded
#print axioms action_word
#print axioms matrix_composition
#print axioms matrix_identity
#print axioms inverse_indices
#print axioms action_composition
#print axioms action_identity
#print axioms quotient_factor
end
end TanukiP62.OutputGraphSymmetry
