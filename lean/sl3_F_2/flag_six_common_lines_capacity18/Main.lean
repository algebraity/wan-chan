import sl3_F_2.flag_six_common_lines_capacity18.Semantics
import sl3_F_2.flag_six_common_lines_capacity18.Prefix

namespace Sl3Rank.Sat.FlagSixCommonLinesCapacity
open TC SharedCounters Sl3Rank.Sl3
set_option maxHeartbeats 2800000
set_option maxRecDepth 100000
attribute [local irreducible] Inv

/-- The old prefix assignment is retained for the same sorted decomposition E.
All raw 432 factor bits stay fixed while fresh keys hold its actual line witnesses. -/
theorem encode_sat (hcap : (toCNF AffineCap12.encode).Unsat)
    (hlifts : ∀ k : Fin 2,(toCNF (TriangleFreeLifts.encode k)).Unsat) (hmin : 18≤tau.rank)
    (D : Decomp (Fin 8) (Fin 8) (Fin 8) 18) (hD : D.eval=tau) :
    ∃ σ : ℕ → Bool,(toCNF encode).eval σ=true := by
  let key : Fin 18 → ℕ := fun t => keyNat (TC.bitsD (P := shape18) D t)
  let π := Tuple.sort key
  let E := D.reindex π
  have hE : E.eval=tau := by rw [Decomp.eval_reindex,hD]
  have hmono := Tuple.monotone_sort key
  have hsort : ∀ t,t+1<18 → keyNat (TC.bitsD (P := shape18) E t)≤
      keyNat (TC.bitsD (P := shape18) E (t+1)) := by
    intro t ht
    rw [TC.bitsD_reindex (P := shape18) D π (show t<18 by omega),TC.bitsD_reindex (P := shape18) D π ht]
    exact hmono (show (⟨t,by omega⟩ : Fin 18)≤⟨t+1,ht⟩ from Fin.mk_le_mk.2 (by omega))
  let old := TC.choiceOf (P := shape18) E tauTable
  let s := FlagNearFiveUpper10Capacity.encode
  obtain ⟨hi,he⟩ := prefix_spec hcap hlifts hmin E hE hsort
  obtain ⟨lines,marks,hw⟩ := witnesses_exist E hE
  let ch := InputRebase.choices E old s (freshBits lines marks)
  have hnew : Inv (TC.envD (P := shape18) E ch) (InputRebase.rebase s) :=
    InputRebase.rebased_inv E old s (freshBits lines marks) hi he
  have hn : shape18.w*shape18.nT≤s.n := by
    have hinput : (TC.stInputs shape18).n=shape18.w*shape18.nT := by
      rw [← InputRebase.inputPrefix_eq]
      simp [InputRebase.inputPrefix,St.n]
    rw [← hinput]
    exact he.n_le
  have he' := InputRebase.ext_inputs shape18 s hn
  have hvals := retained_inputs E old s he lines marks
  have hiV : InputValues (TC.envD (P := shape18) E ch) (InputRebase.rebase s).n lines marks := by
    rw [InputRebase.n_eq]
    exact hvals
  have hf := (append_spec E ch lines marks hw hnew he' hiV).1
  exact ⟨_,sat_of_inv hf⟩

end Sl3Rank.Sat.FlagSixCommonLinesCapacity
#print axioms Sl3Rank.Sat.FlagSixCommonLinesCapacity.encode_sat
