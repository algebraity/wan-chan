import sl3_F_2.semisimple_minimal12_point6_minor_obstruction18.MinorChains
import sl3_F_2.semisimple_minimal12_point6_minor_obstruction18.ForcedZeroActiveLine
import sl3_F_2.semisimple_minimal12_point6_minor_obstruction18.CanonicalTarget

namespace Sl3Rank.Sl3.Sem12SlotMinors
open Matrix Finset Bits BinaryMinor CodeTightDomains
set_option maxHeartbeats 12000000
set_option maxRecDepth 200000

structure OriginalForcedZeroChainTarget where
  profiles : Fin 12 → ℕ
  left : Fin 12 → Fin 5 → ℕ
  right : Fin 12 → Fin 5 → ℕ
  target : ℕ
  count : ℕ
  stages : ℕ → OriginalLabeledStep
  transpose : Bool
  readouts : Fin 12 → Fin 5 → List ℕ

def OriginalForcedZeroChainTarget.steps (s : OriginalForcedZeroChainTarget) (i : ℕ) :=
  (s.stages i).step

def OriginalForcedZeroChainTarget.coordinate (s : OriginalForcedZeroChainTarget)
    (t : Fin 12) (j : Fin 5) : Fin 300 :=
  if s.transpose=true then slotIndex t j 4 else slotIndex t 4 j

def OriginalForcedZeroChainTarget.active (s : OriginalForcedZeroChainTarget) : Finset (Fin 12) :=
  univ.filter fun t => bitF (s.profiles t) 2=1

def OriginalForcedZeroChainTarget.good (s : OriginalForcedZeroChainTarget) : Prop :=
  (∀ i : Fin s.count,
    (s.steps i.val).encodedGood
      (sourcePrefix (packedSourceRows s.profiles s.left s.right) s.steps i.val)
      (rhsPrefix (packedSourceRhs s.target) s.steps i.val) ∧
    matchesOriginalSlots (s.steps i.val) (s.stages i.val).labels) ∧
  ∀ t : Fin 12,∀ j : Fin 5,bitF (s.profiles t) 2=1 →
    (s.readouts t j).all (fun i => decide (i<
      (sourcePrefix (packedSourceRows s.profiles s.left s.right) s.steps s.count).length))=true ∧
    xorRows (sourcePrefix (packedSourceRows s.profiles s.left s.right) s.steps s.count)
      (s.readouts t j)=2^(s.coordinate t j).val ∧
    xorRows (rhsPrefix (packedSourceRhs s.target) s.steps s.count) (s.readouts t j)=0

instance (s : OriginalForcedZeroChainTarget) : Decidable s.good := by
  unfold OriginalForcedZeroChainTarget.good OriginalForcedZeroChainTarget.steps
  infer_instance

/-- Necessary minor equations and final source-XOR readouts refer to one
unchanged original300-coordinate vector throughout every round. -/
theorem OriginalForcedZeroChainTarget.original_products_zero
    (s : OriginalForcedZeroChainTarget) (hg : s.good) (a c : Fin 12 → Fin 5 → F2)
    (hsource : SourceHolds (originalProducts a c)
      (packedSourceRows s.profiles s.left s.right) (packedSourceRhs s.target)) :
    ∀ t : Fin 12,∀ j : Fin 5,bitF (s.profiles t) 2=1 →
      originalProducts a c (s.coordinate t j)=0 := by
  have hlen : (packedSourceRows s.profiles s.left s.right).length=(packedSourceRhs s.target).length := by
    simp only [packedSourceRows,packedSourceRhs,List.length_ofFn]
  have hp:=original_slot_chain_sound a c
    (packedSourceRows s.profiles s.left s.right) (packedSourceRhs s.target) s.steps
    (fun i => (s.stages i).labels) hlen s.count hsource
    (fun i hi => (hg.1 ⟨i,hi⟩).1) (fun i hi => (hg.1 ⟨i,hi⟩).2)
  intro t j ht
  have hw:=hg.2 t j ht
  have hh:=combine_rows (originalProducts a c)
    (sourcePrefix (packedSourceRows s.profiles s.left s.right) s.steps s.count)
    (rhsPrefix (packedSourceRhs s.target) s.steps s.count) (s.readouts t j)
    (fun i hi => hp i (of_decide_eq_true (List.all_eq_true.1 hw.1 i hi)))
  rw [hw.2.1,hw.2.2] at hh
  have h0 : bitF 0 0=0 := by simp [bitF]
  simpa only [rowEquation,vec_two_pow_single,single_dotProduct,one_mul,h0] using hh

/-- A checked forced-zero leaf uses full opposite factors and an actual
positive original active restriction. Full-coordinate lifts remain arbitrary. -/
theorem OriginalForcedZeroChainTarget.ordinary_impossible
    (s : OriginalForcedZeroChainTarget) (hg : s.good)
    (af cf : Fin 12 → Fin 8 → F2)
    (hT : ∀ h i k,∑ t,vec 4 (s.profiles t) h*(af t i*cf t k)=literalTarget256 s.target h i k)
    (hA : ∀ t,af t∈Submodule.span F2 (Set.range fun j : Fin 5 => vec 8 (s.left t j)))
    (hC : ∀ t,cf t∈Submodule.span F2 (Set.range fun j : Fin 5 => vec 8 (s.right t j)))
    (hNonzero : ∀ t,af t≠0 ∧ cf t≠0) (W : Submodule F2 (Fin 8 → F2))
    (hNA : ∀ t∈s.active,∀ j : Fin 5,j≠4 → ∀ z∈W,vec 8 (s.left t j) ⬝ᵥ z=0)
    (hNC : ∀ t∈s.active,∀ j : Fin 5,j≠4 → ∀ z∈W,vec 8 (s.right t j) ⬝ᵥ z=0)
    (hPositive : if s.transpose=true then ∃ t∈s.active,∃ z∈W,cf t ⬝ᵥ z≠0
      else ∃ t∈s.active,∃ z∈W,af t ⬝ᵥ z≠0) : False := by
  classical
  choose a ha using fun t => (Submodule.mem_span_range_iff_exists_fun F2).1 (hA t)
  choose c hc using fun t => (Submodule.mem_span_range_iff_exists_fun F2).1 (hC t)
  have hsource:=original_full_factors_source_holds (fun t => vec 4 (s.profiles t)) af cf
    (literalTarget256 s.target) hT (fun t j => vec 8 (s.left t j))
    (fun t j => vec 8 (s.right t j)) a c ha hc
    (packedSourceRows s.profiles s.left s.right) (packedSourceRhs s.target)
    (packed_full_rows_good s.profiles s.left s.right s.target)
  have hz:=s.original_products_zero hg a c hsource
  by_cases hs : s.transpose=true
  · rw [if_pos hs] at hPositive
    apply forced_zero_original_active_line_impossible s.active cf af
      (fun t j => vec 8 (s.right t j)) (fun t j => vec 8 (s.left t j)) c a hc ha W hNC
      (fun t ht => (hNonzero t).1) hPositive
    intro t ht j
    have hh:=hz t j (Finset.mem_filter.1 ht).2
    simp only [OriginalForcedZeroChainTarget.coordinate,if_pos hs,originalProducts_slotIndex] at hh
    rw [mul_comm]
    exact hh
  · rw [if_neg hs] at hPositive
    apply forced_zero_original_active_line_impossible s.active af cf
      (fun t j => vec 8 (s.left t j)) (fun t j => vec 8 (s.right t j)) a c ha hc W hNA
      (fun t ht => (hNonzero t).2) hPositive
    intro t ht j
    simpa only [OriginalForcedZeroChainTarget.coordinate,if_neg hs,originalProducts_slotIndex] using
      hz t j (Finset.mem_filter.1 ht).2

end Sl3Rank.Sl3.Sem12SlotMinors
#print axioms Sl3Rank.Sl3.Sem12SlotMinors.OriginalForcedZeroChainTarget.original_products_zero
#print axioms Sl3Rank.Sl3.Sem12SlotMinors.OriginalForcedZeroChainTarget.ordinary_impossible
