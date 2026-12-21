import sl3_F_2.flag_near5_exclusion18.OrdinaryMinorChain
import sl3_F_2.flag_near5_exclusion18.PackedTensorSeparators
namespace Sl3Rank.BinaryMinor
open Matrix Finset Bits CodeTightDomains
set_option maxHeartbeats 4000000

theorem bool_three_product (a b c : Bool) :
 (if a && b && c then (1:F2) else 0)=
 (if a then (1:F2) else 0)*((if b then (1:F2) else 0)*(if c then (1:F2) else 0)) := by
 cases a <;> cases b <;> cases c <;> decide +kernel

/-- Exact Boolean coefficient checks interpreted as the original ordinary
field generator rows. This changes no affine or rank premise. -/
def GeneratorRowsCodeGood {n : ℕ} (G : Fin n → SourceGenerator)
 (q : Fin 13 → ℕ) (target : ℕ) (rows rhs : List ℕ) : Prop :=
 rows.length=196 ∧ rhs.length=196 ∧ ∀ k : Fin 4,∀ i j : Fin 7,
 (∀ p,(rows.getD (49*k.val+7*i.val+j.val) 0).testBit p.val=
   ((q (G p).slot).testBit k.val && (G p).left.testBit i.val && (G p).right.testBit j.val)) ∧
 (rhs.getD (49*k.val+7*i.val+j.val) 0).testBit 0=target.testBit (49*k.val+7*i.val+j.val)
instance {n : ℕ} (G : Fin n → SourceGenerator) (q : Fin 13 → ℕ)
 (target : ℕ) (rows rhs : List ℕ) : Decidable (GeneratorRowsCodeGood G q target rows rhs) := by
 unfold GeneratorRowsCodeGood
 infer_instance

theorem generator_rows_good_of_code {n : ℕ} (G : Fin n → SourceGenerator)
 (q : Fin 13 → ℕ) (target : ℕ) (rows rhs : List ℕ)
 (h : GeneratorRowsCodeGood G q target rows rhs) :
 GeneratorRowsGood G (fun t => vec 4 (q t)) (literalTensor196 target) rows rhs := by
 refine ⟨h.1,h.2.1,?_⟩
 intro k i j
 constructor
 · intro p
   change (if (rows.getD (49*k.val+7*i.val+j.val) 0).testBit p.val then (1:F2) else 0)=_
   rw [(h.2.2 k i j).1 p]
   exact bool_three_product _ _ _
 · change (if (rhs.getD (49*k.val+7*i.val+j.val) 0).testBit 0 then (1:F2) else 0)=_
   rw [(h.2.2 k i j).2]
   rfl

/-- Entry labels are checked in the original source-variable space. -/
def SourceMinorStep.matchesCode {n : ℕ} (s : SourceMinorStep n)
 (G : Fin n → SourceGenerator) (labels : Fin s.count → SlotMinor) : Prop :=
 ∀ m r p,((s.readouts m r).mask).testBit p.val=
   if (G p).slot=(labels m).term then
   (G p).left.testBit (minorRowIndex (labels m) r).val &&
   (G p).right.testBit (minorColIndex (labels m) r).val else false
instance instDecidableSourceMinorStepMatchesCode {n : ℕ} (s : SourceMinorStep n) (G : Fin n → SourceGenerator)
 (labels : Fin s.count → SlotMinor) : Decidable (s.matchesCode G labels) := by
 unfold SourceMinorStep.matchesCode
 infer_instance

theorem SourceMinorStep.matches_of_code {n : ℕ} (s : SourceMinorStep n)
 (G : Fin n → SourceGenerator) (labels : Fin s.count → SlotMinor)
 (h : s.matchesCode G labels) : s.matches G labels := by
 intro m r p
 change (if ((s.readouts m r).mask).testBit p.val then (1:F2) else 0)=_
 rw [h m r p]
 by_cases hs : (G p).slot=(labels m).term
 · rw [if_pos hs,if_pos hs]
   change (if (G p).left.testBit (minorRowIndex (labels m) r).val &&
     (G p).right.testBit (minorColIndex (labels m) r).val then (1:F2) else 0)=_
   have hh := bool_three_product true ((G p).left.testBit (minorRowIndex (labels m) r).val)
     ((G p).right.testBit (minorColIndex (labels m) r).val)
   simpa only [Bool.true_and,ite_true,one_mul,vec,bitF] using hh
 · rw [if_neg hs,if_neg hs]
   rfl
/-- A literal index for each displayed basis pair removes existential search;
ordinary span coverage follows from the checked exact source labels. -/
theorem generator_coverage_of_grid {n : ℕ} (G : Fin n → SourceGenerator)
 (U V : Fin 13 → List ℕ)
 (index : (t : Fin 13) → Fin (U t).length → Fin (V t).length → Fin n)
 (h : ∀ t i j,(G (index t i j)).slot=t ∧
   (G (index t i j)).left=(U t).get i ∧ (G (index t i j)).right=(V t).get j) :
 ∀ t,∀ u∈U t,∀ v∈V t,∃ p,(G p).slot=t ∧ (G p).left=u ∧ (G p).right=v := by
 intro t u hu v hv
 obtain ⟨i,hi⟩ := List.mem_iff_get.1 hu
 obtain ⟨j,hj⟩ := List.mem_iff_get.1 hv
 exact ⟨index t i j,(h t i j).1,(h t i j).2.1.trans hi,(h t i j).2.2.trans hj⟩
end Sl3Rank.BinaryMinor
#print axioms Sl3Rank.BinaryMinor.generator_rows_good_of_code
#print axioms Sl3Rank.BinaryMinor.SourceMinorStep.matches_of_code

#print axioms Sl3Rank.BinaryMinor.generator_coverage_of_grid
