import P_6_2.output_graph_six_symmetry_normalization.Maps

open scoped BigOperators
namespace TanukiP62.OutputGraphBranchCover
open DistinctOutputProfile OutputGraphSymmetry
noncomputable section
set_option maxHeartbeats 0
set_option maxRecDepth 100000

def unit (d : Fin 8) : Coeff := Pi.single d 1

theorem unit_word_bound : ∀ d : Fin 8,2^d.val<256 := by decide +kernel

def unitWord (d : Fin 8) : Fin 256 := ⟨2^d.val,unit_word_bound d⟩

theorem decode_unit : ∀ d : Fin 8,decodeWord (unitWord d)=unit d := by
  unfold decodeWord unitWord unit BooleanField.value
  decide +kernel

def Low (d : Fin 8) (q : Fin 256) : Prop := q.val<2^d.val
instance (d : Fin 8) (q : Fin 256) : Decidable (Low d q) := by unfold Low;infer_instance

theorem low_zero : ∀ (d : Fin 8) (q : Fin 256),Low d q →
    ∀ i : Fin 8,d.val ≤ i.val → decodeWord q i=0 := by
  unfold Low decodeWord BooleanField.value
  decide +kernel

def nextWord (d : Fin 8) (q : Fin 256) (h : Low d q) : Fin 256 :=
  ⟨2^d.val+q.val,by
    have hh : ∀ d : Fin 8,2*2^d.val≤256 := by decide +kernel
    have hb := hh d
    unfold Low at h
    omega⟩

theorem decode_next : ∀ (d : Fin 8) (q : Fin 256) (h : Low d q),
    decodeWord (nextWord d q h)=unit d+decodeWord q := by
  unfold decodeWord nextWord Low unit BooleanField.value
  decide +kernel

/-- The prefix sum uses only already fixed basis images. -/
def prefixSum (images : Fin 8 → Packed) (d : Fin 8) (q : Fin 256) : Packed :=
  ∑ i : Fin 8,if i.val<d.val then decodeWord q i • images i else 0

theorem coordinate_expansion (q : Coeff) : ∑ i : Fin 8,q i • unit i=q := by
  funext j
  simp [unit,Finset.sum_apply,Pi.single_apply]

theorem partial_linear (F : Coeff →ₗ[F2] Packed) (images : Fin 8 → Packed)
    (d : Fin 8) (q : Fin 256) (hq : Low d q)
    (he : ∀ i : Fin 8,i.val<d.val → images i=F (unit i)) :
    prefixSum images d q=F (decodeWord q) := by
  unfold prefixSum
  conv_rhs => rw [← coordinate_expansion (decodeWord q),map_sum]
  apply Finset.sum_congr rfl
  intro i _
  by_cases hi : i.val<d.val
  · rw [ite_eq_left hi,he i hi,map_smul]
  · rw [ite_eq_right hi,low_zero d q hq i (by omega),zero_smul,map_zero]

#print axioms decode_unit
#print axioms low_zero
#print axioms decode_next
#print axioms coordinate_expansion
#print axioms partial_linear
end
end TanukiP62.OutputGraphBranchCover
