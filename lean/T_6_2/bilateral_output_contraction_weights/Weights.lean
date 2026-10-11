import T_6_2.all_nonzero_contraction_packet.Packet
import T_6_2.canonical_socle_normalization.Core

open scoped BigOperators
namespace TanukiT62.BilateralOutputWeights
open UnitFirstForm
noncomputable section
set_option maxHeartbeats 0
set_option maxRecDepth 100000
set_option synthInstance.maxSize 100000

def outputMasks : Fin 16 → Fin 64 := ![33,35,37,39,41,43,45,47,48,50,53,55,57,59,60,62]
def inverseColumns : Fin 16 → Fin 5 → Nat := ![![1,16,8,4,2],![17,16,8,4,19],![9,16,8,13,18],![25,16,8,29,11],![21,16,29,20,31],![5,16,13,20,10],![29,16,21,9,7],![13,16,5,25,26],![31,15,7,3,1],![15,31,23,19,30],![23,7,15,28,25],![7,23,31,28,14],![27,11,24,23,13],![11,27,24,7,22],![19,3,24,12,21],![3,19,24,12,6]]

def hankel (m : Fin 16) : Matrix (Fin 5) (Fin 5) F2 := fun i j =>
  ∑ k : Fin 6, mask (outputMasks m) k * tensor i.castSucc j.castSucc k

def inverse (m : Fin 16) : Matrix (Fin 5) (Fin 5) F2 := fun i j =>
  if (inverseColumns m j).testBit i.val then 1 else 0

theorem inverse_checked : ∀ m : Fin 16, hankel m * inverse m = 1 := by
  intro m
  fin_cases m <;> decide +kernel

theorem rank_lower (m : Fin 16) : 5 ≤ (hankel m).rank := by
  calc
    5 = (1 : Matrix (Fin 5) (Fin 5) F2).rank := by simp
    _ = (hankel m * inverse m).rank := congrArg Matrix.rank (inverse_checked m).symm
    _ ≤ (hankel m).rank := Matrix.rank_mul_le_left _ _

theorem residual_entries (u v w : Fin 13 → Vec) (he : coefficientExact u v w)
    (hu0 : u 0 = mask 32) (hv1 : v 1 = mask 32)
    (m : Fin 16) (i j : Fin 5) :
    hankel m i j = ∑ s : Fin 11,
      linearEval (w s.succ.succ) (mask (outputMasks m)) *
        u s.succ.succ i.castSucc * v s.succ.succ j.castSucc := by
  have hh : ∀ k : Fin 6, tensor i.castSucc j.castSucc k =
      ∑ s : Fin 11, u s.succ.succ i.castSucc * v s.succ.succ j.castSucc * w s.succ.succ k := by
    intro k
    have ht := he i.castSucc j.castSucc k
    rw [Fin.sum_univ_succ,Fin.sum_univ_succ] at ht
    have hv1' : v (0 : Fin 12).succ = mask 32 := hv1
    have hi : i.castSucc ≠ (5 : Fin 6) := by intro h; have hv := congrArg Fin.val h; simp at hv; omega
    have hj : j.castSucc ≠ (5 : Fin 6) := by intro h; have hv := congrArg Fin.val h; simp at hv; omega
    rw [hu0,hv1',CanonicalSocle.mask32_low _ hi,CanonicalSocle.mask32_low _ hj] at ht
    simpa only [zero_mul,mul_zero,zero_add] using ht.symm
  simp only [hankel,hh,Finset.mul_sum,linearEval,Finset.sum_mul]
  rw [Finset.sum_comm]
  apply Finset.sum_congr rfl
  intro s _
  apply Finset.sum_congr rfl
  intro k _
  ac_rfl

theorem scalar_rank_bound {n r : Nat} (A : Matrix (Fin n) (Fin n) F2)
    (q : Fin r → F2) (u v : Fin r → Fin n → F2)
    (h : ∀ i j, A i j = ∑ s : Fin r, q s * u s i * v s j) :
    A.rank ≤ Fintype.card {s : Fin r // q s = 1} := by
  classical
  let S := {s : Fin r // q s = 1}
  let C : Matrix (Fin n) S F2 := fun i s => u s.val i
  let B : Matrix S (Fin n) F2 := fun s j => v s.val j
  have hf : A = C * B := by
    ext i j
    rw [h,Matrix.mul_apply]
    have he : ∀ s : Fin r, q s * u s i * v s j = if q s = 1 then u s i * v s j else 0 := by
      intro s
      rcases Contraction.zero_or_one (q s) with hz | ho
      · simp [hz]
      · simp [ho]
    simp_rw [he]
    rw [← Finset.sum_filter,← Finset.sum_subtype_eq_sum_filter]
    simp [C,B,S]
  rw [hf]
  exact (Matrix.rank_mul_le_left C B).trans (Matrix.rank_le_card_width C)

theorem residual_weights (u v w : Fin 13 → Vec) (he : coefficientExact u v w)
    (hu0 : u 0 = mask 32) (hv1 : v 1 = mask 32) (m : Fin 16) :
    5 ≤ Fintype.card {s : Fin 11 //
      linearEval (w s.succ.succ) (mask (outputMasks m)) = 1} :=
  (rank_lower m).trans (scalar_rank_bound _ _ _ _ (residual_entries u v w he hu0 hv1 m))

theorem nonzero_masks : ∀ m : Fin 16, outputMasks m ≠ 0 := by decide

def outputIndex (m : Fin 16) : Fin 63 :=
  ⟨(outputMasks m).val-1, by have hh := (outputMasks m).isLt; omega⟩

theorem outputIndex_correct : ∀ m : Fin 16,
    AllContractionWeights.inputMask (outputIndex m) = outputMasks m := by decide

def residualFlags (a b c : Fin 13 → Fin 64) (m : Fin 16) : Fin 11 → Bool :=
  fun s => AllContractionPacket.flags a b c 2 (outputIndex m) s.succ.succ

theorem residual_true_card (a b c : Fin 13 → Fin 64) (m : Fin 16) :
    (SubsetCardinality.trueSet (residualFlags a b c m)).card =
      Fintype.card {s : Fin 11 // linearEval (mask (c s.succ.succ)) (mask (outputMasks m)) = 1} := by
  rw [Fintype.card_subtype]
  congr 1
  ext s
  simp only [SubsetCardinality.trueSet,Finset.mem_filter,Finset.mem_univ,true_and]
  change AllContractionEvaluation.parity (AllContractionEvaluation.wordBits (c s.succ.succ))
    (AllContractionWeights.inputMask (outputIndex m)) = true ↔ _
  rw [outputIndex_correct]
  exact AllContractionEvaluation.parity_exact _ _

theorem residual_clauses (a b c : Fin 13 → Fin 64)
    (he : coefficientExact (fun s => mask (a s)) (fun s => mask (b s)) (fun s => mask (c s)))
    (ha0 : a 0 = 32) (hb1 : b 1 = 32) (m : Fin 16) :
    SubsetCardinality.allSubsetClauses (residualFlags a b c m) 7 := by
  have hu0 : mask (a 0) = mask 32 := congrArg mask ha0
  have hv1 : mask (b 1) = mask 32 := congrArg mask hb1
  have hl := residual_weights _ _ _ he hu0 hv1 m
  rw [← residual_true_card a b c m] at hl
  rw [SubsetCardinality.clauses_iff_false_card]
  have hp := SubsetCardinality.true_false_partition (residualFlags a b c m)
  omega

/-- Existing exact all63 XOR outputs suffice: no new evaluation variable is needed. -/
theorem packet_sound (a b c : Fin 13 → Fin 64)
    (he : coefficientExact (fun s => mask (a s)) (fun s => mask (b s)) (fun s => mask (c s)))
    (ha0 : a 0 = 32) (hb1 : b 1 = 32)
    (out : Fin 3 → Fin 63 → Fin 13 → Bool)
    (aux : Fin 3 → Fin 63 → Fin 13 → List Bool)
    (hg : ∀ slot m s, SelectedXor.SelectedChain (AllContractionPacket.inputs a b c slot m s)
      (aux slot m s) (out slot m s)) :
    ∀ m : Fin 16, SubsetCardinality.allSubsetClauses
      (fun s : Fin 11 => out 2 (outputIndex m) s.succ.succ) 7 := by
  have hout : out = AllContractionPacket.flags a b c := by
    funext slot m s
    exact SelectedXor.selected_sound _ _ _ (hg slot m s)
  rw [hout]
  exact residual_clauses a b c he ha0 hb1

#print axioms inverse_checked
#print axioms residual_entries
#print axioms scalar_rank_bound
#print axioms residual_weights
#print axioms residual_clauses
#print axioms packet_sound
end
end TanukiT62.BilateralOutputWeights
