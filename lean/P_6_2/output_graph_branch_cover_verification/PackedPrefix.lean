import P_6_2.output_graph_branch_cover_verification.Domain

open scoped BigOperators
namespace TanukiP62.OutputGraphBranchCover
open BooleanField DistinctOutputProfile OutputGraphSymmetry
noncomputable section
set_option maxHeartbeats 0
set_option maxRecDepth 100000

/-- The literal packed eleven-bit image at an arbitrary prefix position. -/
def prefixImageNat (p i : Nat) : Nat := (p >>> (11*i))%2048

def prefixImage (p : Nat) (i : Fin 8) : Word :=
  ⟨prefixImageNat p i.val,Nat.mod_lt _ (by decide)⟩

def prefixImages (p : Nat) : Fin 8 → Packed := fun i => decode (prefixImage p i)

/-- The executable prefix XOR reads exactly the fixed coordinates below depth. -/
def prefixSpanNat (p depth q : Nat) : Nat :=
  (List.ofFn fun i : Fin 8 =>
    if i.val<depth ∧ Nat.testBit q i.val=true then prefixImageNat p i.val else 0).foldl Nat.xor 0

private theorem xor_fold_bounded (xs : List Nat) (v : Nat) (hv : v<2048)
    (hxs : ∀ x ∈ xs,x<2048) : xs.foldl Nat.xor v<2048 := by
  induction xs generalizing v with
  | nil => exact hv
  | cons x xs ih =>
    have hx : x<2048 := hxs x (by simp)
    have hxor : Nat.xor v x<2048 := by
      change v ^^^ x<2^11
      exact Nat.xor_lt_two_pow hv hx
    exact ih _ hxor (by intro y hy;exact hxs y (by simp [hy]))

theorem prefixSpanNat_bounded (p depth q : Nat) : prefixSpanNat p depth q<2048 := by
  apply xor_fold_bounded _ _ (by decide)
  intro x hx
  obtain ⟨i,hi⟩ := List.mem_ofFn.mp hx
  subst x
  split_ifs
  · exact Nat.mod_lt _ (by decide)
  · decide

def prefixSpanWord (p depth q : Nat) : Word :=
  ⟨prefixSpanNat p depth q,prefixSpanNat_bounded p depth q⟩

theorem prefixSpan_binding (p : Nat) (depth : Fin 8) (q : Fin 256) :
    decode (prefixSpanWord p depth.val q.val)=prefixSum (prefixImages p) depth q := by
  change decodeNat (prefixSpanNat p depth.val q.val)=_
  unfold prefixSpanNat
  rw [decodeNat_fold]
  have hz : decodeNat 0=0 := by funext j;simp [decodeNat,value]
  rw [hz,zero_add,List.map_ofFn,List.sum_ofFn]
  unfold prefixSum
  apply Finset.sum_congr rfl
  intro i _
  funext j
  by_cases hi : i.val<depth.val
  · have hif : i<depth := hi
    cases hbit : Nat.testBit q.val i.val
    · simp [hi,hif,hbit,decodeNat,value,decodeWord]
    · simp [hi,hif,hbit,decodeWord,value,prefixImages,prefixImage,decodeNat,decode]
  · have hif : ¬i<depth := hi
    simp [hi,hif,decodeNat,value]

def quotientWord (v : Word) : Fin 256 := ⟨v.val/8,by have := v.isLt;omega⟩

theorem quotient_decode (v : Word) : quotient (decode v)=decodeWord (quotientWord v) := by
  funext i
  change value (Nat.testBit v.val (i.val+3))=value (Nat.testBit (v.val/8) i.val)
  exact congrArg value (Nat.testBit_div_two_pow (n := 3) v.val i.val).symm

theorem quotient_words_equal_iff (v w : Word) :
    quotient (decode v)=quotient (decode w) ↔ v.val/8=w.val/8 := by
  rw [quotient_decode,quotient_decode]
  constructor
  · intro h
    have he := congrArg encodeWord h
    rw [DistinctOutputProfile.encode_decode,DistinctOutputProfile.encode_decode] at he
    exact congrArg Fin.val he
  · intro h
    have he : quotientWord v=quotientWord w := Fin.ext h
    rw [he]

#print axioms prefixSpanNat_bounded
#print axioms prefixSpan_binding
#print axioms quotient_decode
#print axioms quotient_words_equal_iff
end
end TanukiP62.OutputGraphBranchCover
