import sl3_F_2.flag_six_common_lines_capacity18.Main

namespace Sl3Rank.Sat.FlagSixCommonLinesContinuation
open TC SharedCounters Sl3Rank.Sl3 FlagSixCommonLinesCapacity
set_option maxHeartbeats 2800000
set_option maxRecDepth 100000
attribute [local irreducible] Inv

/-- The stage-fifteen prefix has an intended assignment for this very sorted
actual decomposition E, preserving the input extension and all 432 raw bits. -/
theorem sorted_inv_ext_raw (hcap : (toCNF AffineCap12.encode).Unsat)
    (hlifts : ∀ k : Fin 2,(toCNF (TriangleFreeLifts.encode k)).Unsat) (hmin : 18≤tau.rank)
    (E : Decomp (Fin 8) (Fin 8) (Fin 8) 18) (hE : E.eval=tau)
    (hsort : ∀ t,t+1<18 → keyNat (TC.bitsD (P := shape18) E t)≤
      keyNat (TC.bitsD (P := shape18) E (t+1))) :
    ∃ ch : ℕ → Bool,
      Inv (TC.envD (P := shape18) E ch) FlagSixCommonLinesCapacity.encode ∧
      Ext (TC.stInputs shape18) FlagSixCommonLinesCapacity.encode ∧
      (∀ t<18,∀ m<3,∀ i<8,
        Holds (TC.envD (P := shape18) E ch) FlagSixCommonLinesCapacity.encode
          (TC.fLit shape18 t m i) (TC.fbD (P := shape18) E t m i)) ∧
      (∀ k<432,Holds (TC.envD (P := shape18) E ch) FlagSixCommonLinesCapacity.encode
        ((k+1 : ℕ) : ℤ) (TC.envD (P := shape18) E (fun _ => false) k)) := by
  let old := TC.choiceOf (P := shape18) E tauTable
  let s := FlagNearFiveUpper10Capacity.encode
  obtain ⟨hi,he⟩ := FlagSixCommonLinesCapacity.prefix_spec hcap hlifts hmin E hE hsort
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
  obtain ⟨hf,hef⟩ := append_spec E ch lines marks hw hnew he' hiV
  have hExt : Ext (TC.stInputs shape18) FlagSixCommonLinesCapacity.encode := he'.trans hef
  refine ⟨ch,hf,hExt,?_,?_⟩
  · intro t ht m hm i hi
    have hd : shape18.dimOf m=8 := by interval_cases m <;> rfl
    exact TC.holds_fLit_ext (P := shape18) E ch hExt ht hm (by rw [hd];exact hi)
  · intro k hk
    have hh := (TC.holds_input shape18 (TC.envD (P := shape18) E ch)
      (v := k+1) (by omega) (by change k+1≤432;omega)).ext hExt
    simpa only [Nat.add_sub_cancel,InputRebase.env_raw_eq E (fun _ => false) ch k hk] using hh

/-- A shorter interface for later raw-only append stages. The same-E relation
is carried by envD E ch, rather than an unrelated existential SAT model. -/
theorem sorted_inv_ext (hcap : (toCNF AffineCap12.encode).Unsat)
    (hlifts : ∀ k : Fin 2,(toCNF (TriangleFreeLifts.encode k)).Unsat) (hmin : 18≤tau.rank)
    (E : Decomp (Fin 8) (Fin 8) (Fin 8) 18) (hE : E.eval=tau)
    (hsort : ∀ t,t+1<18 → keyNat (TC.bitsD (P := shape18) E t)≤
      keyNat (TC.bitsD (P := shape18) E (t+1))) :
    ∃ ch : ℕ → Bool,
      Inv (TC.envD (P := shape18) E ch) FlagSixCommonLinesCapacity.encode ∧
      Ext (TC.stInputs shape18) FlagSixCommonLinesCapacity.encode := by
  obtain ⟨ch,hi,he,_,_⟩ := sorted_inv_ext_raw hcap hlifts hmin E hE hsort
  exact ⟨ch,hi,he⟩

end Sl3Rank.Sat.FlagSixCommonLinesContinuation
#print axioms Sl3Rank.Sat.FlagSixCommonLinesContinuation.sorted_inv_ext_raw
