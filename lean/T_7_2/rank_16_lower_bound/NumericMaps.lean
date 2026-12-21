import T_7_2.rank_16_lower_bound.DataTypes
import T_7_2.rank_16_lower_bound.Transport

open scoped BigOperators
namespace TanukiT72.InternalRank16
noncomputable section
set_option maxHeartbeats 0
set_option maxRecDepth 100000

abbrev PackedMatrix := Fin 7 → Nat
def bitNat (m i : Nat) : Nat := if m.testBit i then 1 else 0
def unpack (a : PackedMatrix) : Matrix (Fin 7) (Fin 7) F2 :=
  fun p i => (bitNat (a i) p.val : F2)
def arrayMatrix (a : Array Nat) : Matrix (Fin 7) (Fin 7) F2 :=
  unpack (fun i => a.getD i.val 0)

def coefficientNat (p q h : PackedMatrix) (i j k : Fin 7) : Nat :=
  ∑ a : Fin 7, ∑ b : Fin 7,
    if hs : a.val + b.val < 7 then
      bitNat (p i) a.val * bitNat (q j) b.val *
        bitNat (h ⟨a.val + b.val, hs⟩) k.val
    else 0
def tensorNat (i j k : Fin 7) : Nat := if i.val + j.val = k.val then 1 else 0

theorem sparse_tensor_sum (h : Matrix (Fin 7) (Fin 7) F2) (a b k : Fin 7) :
    (∑ o : Fin 7, h k o * tensor a b o) =
      if hs : a.val + b.val < 7 then h k ⟨a.val + b.val, hs⟩ else 0 := by
  fin_cases a <;> fin_cases b <;> simp [tensor, Fin.sum_univ_succ]

theorem coefficientNat_cast (p q h : PackedMatrix) (i j k : Fin 7) :
    (coefficientNat p q h i j k : F2) =
      ∑ a : Fin 7, ∑ b : Fin 7, ∑ o : Fin 7,
        unpack p a i * unpack q b j * unpack h k o * tensor a b o := by
  unfold coefficientNat
  rw [Nat.cast_sum]
  apply Finset.sum_congr rfl
  intro a _
  rw [Nat.cast_sum]
  apply Finset.sum_congr rfl
  intro b _
  simp_rw [mul_assoc, ← Finset.mul_sum, sparse_tensor_sum]
  split_ifs <;> simp [unpack, Nat.cast_mul]

def isotopyCheck (a : InternalRank16Data.RawIsotopy) : Bool :=
  (List.finRange 7).all fun i => (List.finRange 7).all fun j =>
    (List.finRange 7).all fun k =>
      coefficientNat (fun x => a.firstColumns.getD x.val 0)
        (fun x => a.secondColumns.getD x.val 0) (fun x => a.outputColumns.getD x.val 0)
        i j k % 2 == tensorNat i j k

def IsotopyPreserved (a : InternalRank16Data.RawIsotopy) : Prop :=
  ∀ i j k : Fin 7,
    (∑ p : Fin 7, ∑ q : Fin 7, ∑ o : Fin 7,
      arrayMatrix a.firstColumns p i * arrayMatrix a.secondColumns q j *
        arrayMatrix a.outputColumns k o * tensor p q o) = tensor i j k

theorem isotopy_check_sound (a : InternalRank16Data.RawIsotopy)
    (h : isotopyCheck a = true) : IsotopyPreserved a := by
  intro i j k
  have hi := List.all_eq_true.mp h i (List.mem_finRange i)
  have hj := List.all_eq_true.mp hi j (List.mem_finRange j)
  have hk := List.all_eq_true.mp hj k (List.mem_finRange k)
  have he := beq_iff_eq.mp hk
  change (∑ p : Fin 7, ∑ q : Fin 7, ∑ o : Fin 7,
    unpack _ p i * unpack _ q j * unpack _ k o * tensor p q o) = _
  rw [← coefficientNat_cast, ← ZMod.natCast_mod _ 2, he]
  simp [tensorNat, tensor]

#print axioms coefficientNat_cast
#print axioms isotopy_check_sound
end
end TanukiT72.InternalRank16
