import sl3_F_2.semisimple_minimal12_point6_minor_obstruction18.EncodedRows

namespace Sl3Rank.Sl3.Sem12SlotMinors
open Matrix Finset Bits BinaryMinor CodeTightDomains
set_option maxHeartbeats 4000000

/-- A necessary ordinary slot-minor consequence, with every readout recovered
from the original 300-vector by checked XORs of its full coefficient rows. -/
structure OriginalMinorTarget where
  profiles : Fin 12 → ℕ
  left : Fin 12 → Fin 5 → ℕ
  right : Fin 12 → Fin 5 → ℕ
  target : ℕ
  step : SourceMinorStep 300
  labels : Fin step.count → SlotMinor

def OriginalMinorTarget.good (s : OriginalMinorTarget) : Prop :=
  s.step.encodedGood (packedSourceRows s.profiles s.left s.right) (packedSourceRhs s.target) ∧
  matchesOriginalSlots s.step s.labels ∧ s.step.targetRow=0 ∧ s.step.targetRhs=1

instance (s : OriginalMinorTarget) : Decidable s.good := by
  unfold OriginalMinorTarget.good
  infer_instance

theorem OriginalMinorTarget.products_impossible (s : OriginalMinorTarget) (hg : s.good)
    (a c : Fin 12 → Fin 5 → F2)
    (hsource : SourceHolds (originalProducts a c) (packedSourceRows s.profiles s.left s.right)
      (packedSourceRhs s.target)) : False := by
  have hh := original_slot_step_consequence a c s.step s.labels
    (packedSourceRows s.profiles s.left s.right) (packedSourceRhs s.target) hg.2.1 hg.1 hsource
  rw [hg.2.2.1,hg.2.2.2] at hh
  have hn : ¬rowEquation (originalProducts a c) 0 1 := by simp [rowEquation,vec_zero,bitF]
  exact hn hh

theorem OriginalMinorTarget.ordinary_impossible (s : OriginalMinorTarget) (hg : s.good)
    (af cf : Fin 12 → Fin 8 → F2)
    (hT : ∀ h i k,∑ t,vec 4 (s.profiles t) h*(af t i*cf t k)=literalTarget256 s.target h i k)
    (hA : ∀ t,af t∈Submodule.span F2 (Set.range fun j : Fin 5 => vec 8 (s.left t j)))
    (hC : ∀ t,cf t∈Submodule.span F2 (Set.range fun j : Fin 5 => vec 8 (s.right t j))) : False := by
  classical
  choose a ha using fun t => (Submodule.mem_span_range_iff_exists_fun F2).1 (hA t)
  choose c hc using fun t => (Submodule.mem_span_range_iff_exists_fun F2).1 (hC t)
  have hsource := original_full_factors_source_holds (fun t => vec 4 (s.profiles t)) af cf
    (literalTarget256 s.target) hT (fun t j => vec 8 (s.left t j)) (fun t j => vec 8 (s.right t j))
    a c ha hc (packedSourceRows s.profiles s.left s.right) (packedSourceRhs s.target)
      (packed_full_rows_good s.profiles s.left s.right s.target)
  exact s.products_impossible hg a c hsource

end Sl3Rank.Sl3.Sem12SlotMinors
#print axioms Sl3Rank.Sl3.Sem12SlotMinors.OriginalMinorTarget.products_impossible
#print axioms Sl3Rank.Sl3.Sem12SlotMinors.OriginalMinorTarget.ordinary_impossible
