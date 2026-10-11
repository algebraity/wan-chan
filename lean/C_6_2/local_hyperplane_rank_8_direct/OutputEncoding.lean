import C_6_2.local_hyperplane_rank_8_direct.Data

namespace TanukiC62.HyperplaneCertificate
open LocalGeneric LocalB
noncomputable section
set_option maxHeartbeats 0
set_option maxRecDepth 100000

def encodeFree (a b c : Fin 16) : Fin 4096 := ⟨a.val+16*b.val+256*c.val, by omega⟩

theorem free_encoding : ∀ a b c : Fin 16,
    freeColumn (encodeFree a b c) 0 = a ∧
    freeColumn (encodeFree a b c) 1 = b ∧
    freeColumn (encodeFree a b c) 2 = c := by decide

theorem position_partition : ∀ (p : Fin 7) (s : Fin 7),
    (∃ i : Fin 4, normalizedIndex p i = s) ∨ (∃ i : Fin 3, freeIndex p i = s) := by decide

theorem output_normalized (p : Fin 7) (f : Fin 4096) (i r : Fin 4) :
    output p f r (normalizedIndex p i) = (1 : Matrix (Fin 4) (Fin 4) F2) r i := by
  fin_cases p <;> fin_cases i <;> fin_cases r <;>
    simp [output, outputMask, normalizedIndex, normalizedData, mask, Matrix.one_apply] <;> decide

theorem output_free (p : Fin 7) (f : Fin 4096) (i : Fin 3) (r : Fin 4) :
    output p f r (freeIndex p i) = mask (freeColumn f i).val r := by
  fin_cases p <;> fin_cases i <;>
    simp [output, outputMask, normalizedIndex, normalizedData, freeIndex, freeData]

theorem output_encoding (p : Fin 7) (V : Matrix (Fin 4) (Fin 7) F2)
    (h : V.submatrix id (normalizedIndex p) = 1) :
    ∃ f : Fin 4096, V = output p f := by
  obtain ⟨a, ha⟩ := masks4_surjective (fun r => V r (freeIndex p 0))
  obtain ⟨b, hb⟩ := masks4_surjective (fun r => V r (freeIndex p 1))
  obtain ⟨c, hc⟩ := masks4_surjective (fun r => V r (freeIndex p 2))
  refine ⟨encodeFree a b c, ?_⟩
  ext r s
  rcases position_partition p s with ⟨i, rfl⟩ | ⟨i, rfl⟩
  · have he := congrArg (fun X : Matrix (Fin 4) (Fin 4) F2 => X r i) h
    simpa [output_normalized] using he
  · rw [output_free]
    fin_cases i
    · change V r (freeIndex p 0) = (mask (freeColumn (encodeFree a b c) 0).val : V4) r
      rw [(free_encoding a b c).1]
      exact (congrFun ha r).symm
    · change V r (freeIndex p 1) = (mask (freeColumn (encodeFree a b c) 1).val : V4) r
      rw [(free_encoding a b c).2.1]
      exact (congrFun hb r).symm
    · change V r (freeIndex p 2) = (mask (freeColumn (encodeFree a b c) 2).val : V4) r
      rw [(free_encoding a b c).2.2]
      exact (congrFun hc r).symm

#print axioms output_encoding
end
end TanukiC62.HyperplaneCertificate
