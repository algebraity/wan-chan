import sl3_F_2.flag_middle_ten_minor_obstruction18.SourceCheck00
import sl3_F_2.flag_middle_ten_minor_obstruction18.SourceCheck01
import sl3_F_2.flag_middle_ten_minor_obstruction18.SourceCheck02
import sl3_F_2.flag_middle_ten_minor_obstruction18.SourceCheck03
import sl3_F_2.flag_middle_ten_minor_obstruction18.SourceCheck04
import sl3_F_2.flag_middle_ten_minor_obstruction18.SourceCheck05
import sl3_F_2.flag_middle_ten_minor_obstruction18.SourceCheck06
import sl3_F_2.flag_middle_ten_minor_obstruction18.SourceCheck07
import sl3_F_2.flag_middle_ten_minor_obstruction18.SourceCheck08
import sl3_F_2.flag_middle_ten_minor_obstruction18.SourceCheck09
import sl3_F_2.flag_middle_ten_minor_obstruction18.SourceCheck10
import sl3_F_2.flag_middle_ten_minor_obstruction18.SourceCheck11
import sl3_F_2.flag_middle_ten_minor_obstruction18.SourceCheck12
import sl3_F_2.flag_middle_ten_minor_obstruction18.SourceCheck13
import sl3_F_2.flag_middle_ten_minor_obstruction18.SourceCheck14
import sl3_F_2.flag_middle_ten_minor_obstruction18.SourceCheck15
import sl3_F_2.flag_middle_ten_minor_obstruction18.SourceCheck16
import sl3_F_2.flag_middle_ten_minor_obstruction18.SourceCheck17
import sl3_F_2.flag_middle_ten_minor_obstruction18.SourceCheck18
import sl3_F_2.flag_middle_ten_minor_obstruction18.SourceCheck19
import sl3_F_2.flag_middle_ten_minor_obstruction18.SourceCheck20
import sl3_F_2.flag_middle_ten_minor_obstruction18.SourceCheck21
import sl3_F_2.flag_middle_ten_minor_obstruction18.SourceCheck22
import sl3_F_2.flag_middle_ten_minor_obstruction18.SourceCheck23
import sl3_F_2.flag_middle_ten_minor_obstruction18.SourceCheck24
import sl3_F_2.flag_middle_ten_minor_obstruction18.SourceCheck25
import sl3_F_2.flag_middle_ten_minor_obstruction18.SourceCheck26
import sl3_F_2.flag_middle_ten_minor_obstruction18.SourceCheck27
import sl3_F_2.flag_middle_ten_minor_obstruction18.SourceCheck28
import sl3_F_2.flag_middle_ten_minor_obstruction18.SourceCheck29
import sl3_F_2.flag_middle_ten_minor_obstruction18.SourceCheck30
import sl3_F_2.flag_middle_ten_minor_obstruction18.SourceCheck31
import sl3_F_2.flag_middle_ten_minor_obstruction18.SourceCheck32
import sl3_F_2.flag_middle_ten_minor_obstruction18.OriginalRows
import sl3_F_2.flag_middle_ten_minor_obstruction18.Domains
namespace Sl3Rank.BinaryMinor.Rep3Chain
open Matrix Finset Bits Sl3 Sl3.FlagTenCodes CodeTightDomains
set_option maxHeartbeats 8000000
set_option maxRecDepth 100000

theorem all_step_checks3 (i : Fin 33) : (steps3 i).encodedGood
    (sourcePrefix originalRows3 stepAt3 i.val) (rhsPrefix originalRhs3 stepAt3 i.val) ∧
    (steps3 i).matches generators3 (labels3 i) := by
  fin_cases i
  · exact step_good_000
  · exact step_good_001
  · exact step_good_002
  · exact step_good_003
  · exact step_good_004
  · exact step_good_005
  · exact step_good_006
  · exact step_good_007
  · exact step_good_008
  · exact step_good_009
  · exact step_good_010
  · exact step_good_011
  · exact step_good_012
  · exact step_good_013
  · exact step_good_014
  · exact step_good_015
  · exact step_good_016
  · exact step_good_017
  · exact step_good_018
  · exact step_good_019
  · exact step_good_020
  · exact step_good_021
  · exact step_good_022
  · exact step_good_023
  · exact step_good_024
  · exact step_good_025
  · exact step_good_026
  · exact step_good_027
  · exact step_good_028
  · exact step_good_029
  · exact step_good_030
  · exact step_good_031
  · exact step_good_032

theorem stepAt3_eq (i : Fin 33) : stepAt3 i.val=steps3 i := by
  unfold stepAt3
  exact congrArg steps3 (Fin.ext (Nat.mod_eq_of_lt i.isLt))

theorem literal_target3 : tau.map R Q Q=literalTarget196 := by
  ext k i j
  exact (target196_checked k i j).symm

theorem last_step3 : (steps3 32).targetRow=0 ∧ (steps3 32).targetRhs=1 := by decide +kernel

/-- Full actual rep3 contradiction through33 certified minor consequences
on one coefficient vector constructed from the given ordinary factors. -/
theorem actual_rep3_impossible (C : CompletionAt 3) : False := by
  obtain ⟨hb,hc⟩ := actual_domains3 C
  obtain ⟨v,hv⟩ := actual_source_coefficients C.E basis3 basis3 generators3 hb hc (by
    intro t u hu w hw
    exact of_decide_eq_true (List.all_eq_true.1 (List.all_eq_true.1
      (source_generator_coverage3 t) u hu) w hw))
  have hs := actual_original_source_holds C.E generators3 v hv
    (fun t => vec 4 (firstCodes 3 t).val) (funext C.prescribed) literalTarget196
    (C.restriction.trans literal_target3) originalRows3 originalRhs3 original_rows_good3
  have hg (i : ℕ) (hi : i<33) : (stepAt3 i).good
      (sourcePrefix originalRows3 stepAt3 i) (rhsPrefix originalRhs3 stepAt3 i) := by
    let j : Fin 33 := ⟨i,hi⟩
    have he : stepAt3 i=steps3 j := stepAt3_eq j
    have hh := (steps3 j).good_of_encoded _ _ (all_step_checks3 j).1
    simpa only [he] using hh
  have hm (i : ℕ) (hi : i<33) : ∀ m : Fin (stepAt3 i).count,
      (vec 263 ((stepAt3 i).readouts m 0).mask ⬝ᵥ v)*(vec 263 ((stepAt3 i).readouts m 3).mask ⬝ᵥ v)+
      (vec 263 ((stepAt3 i).readouts m 1).mask ⬝ᵥ v)*(vec 263 ((stepAt3 i).readouts m 2).mask ⬝ᵥ v)=0 := by
    let j : Fin 33 := ⟨i,hi⟩
    have he : stepAt3 i=steps3 j := stepAt3_eq j
    have hh := (steps3 j).ordinary_minors generators3 (labels3 j) (all_step_checks3 j).2 C.E v hv
    rw [he]
    exact hh
  have hlen : originalRows3.length=originalRhs3.length :=
    original_rows_good3.1.trans original_rows_good3.2.1.symm
  have hp := source_chain_sound originalRows3 originalRhs3 stepAt3 hlen 32 v hs
    (fun i hi => hg i (by omega)) (fun i hi => hm i (by omega))
  have hf := (stepAt3 32).sound _ _ (hg 32 (by omega)) v hp (hm 32 (by omega))
  have he32 : stepAt3 32=steps3 (32 : Fin 33) := stepAt3_eq (32 : Fin 33)
  rw [he32] at hf
  unfold rowEquation at hf
  rw [last_step3.1,last_step3.2,vec_zero,zero_dotProduct] at hf
  have hone : bitF 1 0=1 := by decide +kernel
  rw [hone] at hf
  exact zero_ne_one hf
end Sl3Rank.BinaryMinor.Rep3Chain
#print axioms Sl3Rank.BinaryMinor.Rep3Chain.actual_rep3_impossible
