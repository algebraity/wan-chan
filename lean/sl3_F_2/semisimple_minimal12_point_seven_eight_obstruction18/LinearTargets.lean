import sl3_F_2.semisimple_minimal12_point_seven_eight_obstruction18.PhysicalMinorChains

namespace Sl3Rank.Sl3.Sem12SevenEightSlots
open Matrix Finset Bits BinaryMinor CodeTightDomains
set_option maxHeartbeats 6000000

structure OriginalLinearTarget where
  profiles : Fin 12 → ℕ
  left : Fin 12 → Fin 7 → ℕ
  right : Fin 12 → Fin 7 → ℕ
  target : ℕ
  references : List ℕ

def OriginalLinearTarget.good (s : OriginalLinearTarget) : Prop :=
  s.references.all (fun j => decide (j<256))=true ∧
  xorRows (packedSourceRows s.profiles s.left s.right) s.references=0 ∧
  xorRows (packedSourceRhs s.target) s.references=1

instance (s : OriginalLinearTarget) : Decidable s.good := by
  unfold OriginalLinearTarget.good
  infer_instance

theorem OriginalLinearTarget.products_impossible (s : OriginalLinearTarget) (hg : s.good)
    (a c : Fin 12 → Fin 7 → F2)
    (hsource : SourceHolds (originalProducts a c) (packedSourceRows s.profiles s.left s.right)
      (packedSourceRhs s.target)) : False := by
  have he := combine_rows (originalProducts a c)
    (packedSourceRows s.profiles s.left s.right) (packedSourceRhs s.target) s.references
    (by
      intro j hj
      apply hsource j
      have hl := of_decide_eq_true (List.all_eq_true.1 hg.1 j hj)
      simpa only [packedSourceRows,List.length_ofFn] using hl)
  rw [hg.2.1,hg.2.2] at he
  have hn : ¬rowEquation (originalProducts a c) 0 1 := by
    simp [rowEquation,vec_zero,bitF]
  exact hn he

theorem OriginalLinearTarget.ordinary_impossible (s : OriginalLinearTarget) (hg : s.good)
    (af cf : Fin 12 → Fin 8 → F2)
    (hT : ∀ h i k,∑ t,vec 4 (s.profiles t) h*(af t i*cf t k)=literalTarget256 s.target h i k)
    (hA : ∀ t,af t∈Submodule.span F2 (Set.range fun j : Fin 7 => vec 8 (s.left t j)))
    (hC : ∀ t,cf t∈Submodule.span F2 (Set.range fun j : Fin 7 => vec 8 (s.right t j))) : False := by
  classical
  choose a ha using fun t => (Submodule.mem_span_range_iff_exists_fun F2).1 (hA t)
  choose c hc using fun t => (Submodule.mem_span_range_iff_exists_fun F2).1 (hC t)
  have hs := original_full_factors_source_holds (fun t => vec 4 (s.profiles t)) af cf
    (literalTarget256 s.target) hT (fun t j => vec 8 (s.left t j)) (fun t j => vec 8 (s.right t j))
    a c ha hc (packedSourceRows s.profiles s.left s.right) (packedSourceRhs s.target)
    (packed_full_rows_good s.profiles s.left s.right s.target)
  exact s.products_impossible hg a c hs

end Sl3Rank.Sl3.Sem12SevenEightSlots
#print axioms Sl3Rank.Sl3.Sem12SevenEightSlots.OriginalLinearTarget.products_impossible
#print axioms Sl3Rank.Sl3.Sem12SevenEightSlots.OriginalLinearTarget.ordinary_impossible
