import P_6_2.output_graph_raw_syndrome_cover_verification.WordSwap

namespace TanukiP62.RawSyndromeCover.CoordinateSwapEvaluation
open HeavyShapeCover
set_option maxHeartbeats 0
set_option maxRecDepth 100000

structure SwapProgram where
  columns : Array Nat
  steps : List SwapStep
  deriving Inhabited, Repr

def programCheck (r : SwapProgram) : Bool :=
  (r.columns.size==5) && r.columns.toList.all (fun c => decide (c ∈ [1,2,4,8,16])) &&
  decide r.columns.toList.Nodup && decide (r.steps.length≤4) && r.steps.all stepCheck &&
  (List.range 32).all (fun p => decide (rawAction r.columns p < 32) &&
    (rawAction r.columns (sourceRun r.steps p)==p) && (sourceRun r.steps (rawAction r.columns p)==p))

theorem program_eval_image (r : SwapProgram) (h : programCheck r=true) (w : Nat) :
    evalWord r.steps w=imageWord r.columns w := by
  have hh : (r.columns.size=5 ∧ (∀ c ∈ r.columns.toList,c ∈ [1,2,4,8,16]) ∧
      r.columns.toList.Nodup ∧ r.steps.length≤4 ∧ (∀ s ∈ r.steps,stepCheck s=true)) ∧
      ∀ p ∈ List.range 32,rawAction r.columns p < 32 ∧
        rawAction r.columns (sourceRun r.steps p)=p ∧ sourceRun r.steps (rawAction r.columns p)=p := by
    simpa only [programCheck,Bool.and_eq_true,beq_iff_eq,decide_eq_true_eq,List.all_eq_true,and_assoc] using h
  have hs : ∀ s ∈ r.steps,StepFacts s := fun s hm => step_check_sound s (hh.1.2.2.2.2 s hm)
  apply eval_word_image r.columns r.steps hs
  · intro p hp;exact (hh.2 p (List.mem_range.mpr hp)).1
  · intro p hp;exact (hh.2 p (List.mem_range.mpr hp)).2.1
  · intro p hp;exact (hh.2 p (List.mem_range.mpr hp)).2.2

#print axioms program_eval_image
end TanukiP62.RawSyndromeCover.CoordinateSwapEvaluation
