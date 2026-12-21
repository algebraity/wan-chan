import sl3_F_2.semisimple_minimal12_point_seven_eight_obstruction18.PhysicalSlots

namespace Sl3Rank.Sl3.Sem12SevenEightSlots
open Matrix Finset Bits BinaryMinor CodeTightDomains
set_option maxHeartbeats 6000000

structure OriginalPhysicalLabeledStep where
  step : SourceMinorStep 588
  labels : Fin step.count → PhysicalSlotMinor

/-- Every stage appends a necessary equation in the unchanged original
five-hundred-eighty-eight coordinate source. The final stage proves zero equals one. -/
structure OriginalPhysicalMinorChainTarget where
  profiles : Fin 12 → ℕ
  left : Fin 12 → Fin 7 → ℕ
  right : Fin 12 → Fin 7 → ℕ
  target : ℕ
  prefixCount : ℕ
  stages : ℕ → OriginalPhysicalLabeledStep

def OriginalPhysicalMinorChainTarget.steps (s : OriginalPhysicalMinorChainTarget) (i : ℕ) : SourceMinorStep 588 :=
  (s.stages i).step

def OriginalPhysicalMinorChainTarget.good (s : OriginalPhysicalMinorChainTarget) : Prop :=
  (∀ i : Fin (s.prefixCount+1),
    (s.steps i.val).encodedGood
      (sourcePrefix (packedSourceRows s.profiles s.left s.right) s.steps i.val)
      (rhsPrefix (packedSourceRhs s.target) s.steps i.val) ∧
    matchesOriginalPhysicalSlots s.left s.right (s.steps i.val) (s.stages i.val).labels) ∧
  (s.steps s.prefixCount).targetRow=0 ∧ (s.steps s.prefixCount).targetRhs=1

instance (s : OriginalPhysicalMinorChainTarget) : Decidable s.good := by
  unfold OriginalPhysicalMinorChainTarget.good OriginalPhysicalMinorChainTarget.steps
  infer_instance

theorem OriginalPhysicalMinorChainTarget.products_impossible (s : OriginalPhysicalMinorChainTarget)
    (hg : s.good) (a c : Fin 12 → Fin 7 → F2)
    (hsource : SourceHolds (originalProducts a c) (packedSourceRows s.profiles s.left s.right)
      (packedSourceRhs s.target)) : False := by
  have hlen : (packedSourceRows s.profiles s.left s.right).length=
      (packedSourceRhs s.target).length := by
    simp only [packedSourceRows,packedSourceRhs,List.length_ofFn]
  have hp := physical_slot_chain_sound a c s.left s.right (packedSourceRows s.profiles s.left s.right)
    (packedSourceRhs s.target) s.steps (fun i => (s.stages i).labels) hlen s.prefixCount hsource
    (fun i hi => (hg.1 ⟨i,by omega⟩).1) (fun i hi => (hg.1 ⟨i,by omega⟩).2)
  have hf := hg.1 ⟨s.prefixCount,by omega⟩
  have hh := physical_slot_step_consequence a c s.left s.right (s.steps s.prefixCount)
    (s.stages s.prefixCount).labels _ _ hf.2 hf.1 hp
  rw [hg.2.1,hg.2.2] at hh
  have hn : ¬rowEquation (originalProducts a c) 0 1 := by simp [rowEquation,vec_zero,bitF]
  exact hn hh

theorem OriginalPhysicalMinorChainTarget.ordinary_impossible (s : OriginalPhysicalMinorChainTarget)
    (hg : s.good) (af cf : Fin 12 → Fin 8 → F2)
    (hT : ∀ h i k,∑ t,vec 4 (s.profiles t) h*(af t i*cf t k)=literalTarget256 s.target h i k)
    (hA : ∀ t,af t∈Submodule.span F2 (Set.range fun j : Fin 7 => vec 8 (s.left t j)))
    (hC : ∀ t,cf t∈Submodule.span F2 (Set.range fun j : Fin 7 => vec 8 (s.right t j))) : False := by
  classical
  choose a ha using fun t => (Submodule.mem_span_range_iff_exists_fun F2).1 (hA t)
  choose c hc using fun t => (Submodule.mem_span_range_iff_exists_fun F2).1 (hC t)
  have hsource := original_full_factors_source_holds (fun t => vec 4 (s.profiles t)) af cf
    (literalTarget256 s.target) hT (fun t j => vec 8 (s.left t j)) (fun t j => vec 8 (s.right t j))
    a c ha hc (packedSourceRows s.profiles s.left s.right) (packedSourceRhs s.target)
      (packed_full_rows_good s.profiles s.left s.right s.target)
  exact s.products_impossible hg a c hsource

end Sl3Rank.Sl3.Sem12SevenEightSlots
#print axioms Sl3Rank.Sl3.Sem12SevenEightSlots.OriginalPhysicalMinorChainTarget.products_impossible
#print axioms Sl3Rank.Sl3.Sem12SevenEightSlots.OriginalPhysicalMinorChainTarget.ordinary_impossible
