import sl3_F_2.semisimple_minimal12_point6_minor_obstruction18.EncodedRows
import sl3_F_2.semisimple_minimal12_point6_minor_obstruction18.MinorChains

namespace Sl3Rank.Sl3.Sem12SlotMinors
open Matrix Finset Bits BinaryMinor CodeTightDomains
set_option maxHeartbeats 4000000

structure LinearTargetLeaf where
  profiles : Fin 12 → ℕ
  left : Fin 12 → Fin 5 → ℕ
  right : Fin 12 → Fin 5 → ℕ
  target : ℕ
  rows : List ℕ
  rhs : List ℕ
  references : List ℕ

def LinearTargetLeaf.good (s : LinearTargetLeaf) : Prop :=
  s.references.all (fun j => decide (j<256))=true ∧
  s.references.all (fun j => decide (
    s.rows.getD j 0=(packedSourceRows s.profiles s.left s.right).getD j 0 ∧
    s.rhs.getD j 0=(packedSourceRhs s.target).getD j 0))=true ∧
  xorRows s.rows s.references=0 ∧ xorRows s.rhs s.references=1

instance linearTargetCompatibleDecidableGood (s : LinearTargetLeaf) : Decidable s.good := by
  unfold LinearTargetLeaf.good
  infer_instance

theorem LinearTargetLeaf.source_impossible (s : LinearTargetLeaf) (hg : s.good)
    (v : Fin 300 → F2)
    (hsource : SourceHolds v (packedSourceRows s.profiles s.left s.right) (packedSourceRhs s.target)) : False := by
  have hrefs : ∀ j∈s.references,rowEquation v (s.rows.getD j 0) (s.rhs.getD j 0) := by
    intro j hj
    have hbound : j<256 := of_decide_eq_true (List.all_eq_true.1 hg.1 j hj)
    have heq := of_decide_eq_true (List.all_eq_true.1 hg.2.1 j hj)
    rw [heq.1,heq.2]
    exact hsource j (by simpa only [packedSourceRows,List.length_ofFn] using hbound)
  have hh := combine_rows v s.rows s.rhs s.references hrefs
  rw [hg.2.2.1,hg.2.2.2] at hh
  have hn : ¬rowEquation v 0 1 := by simp [rowEquation,vec_zero,bitF]
  exact hn hh

/-- A closed linear-target certificate excludes every ordinary full
factor solution in the literal domains, retaining every factor lift. -/
theorem LinearTargetLeaf.ordinary_impossible (s : LinearTargetLeaf) (hg : s.good)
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
  exact s.source_impossible hg (originalProducts a c) hsource

end Sl3Rank.Sl3.Sem12SlotMinors
#print axioms Sl3Rank.Sl3.Sem12SlotMinors.LinearTargetLeaf.source_impossible
#print axioms Sl3Rank.Sl3.Sem12SlotMinors.LinearTargetLeaf.ordinary_impossible
