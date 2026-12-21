import sl3_F_2.flag_middle_ten_final_mode_reduction18.Capacities
namespace Sl3Rank.BinaryMinor.FinalModes
open Matrix Finset Bits Sl3 Sl3.FlagTenCodes
set_option maxHeartbeats 4000000
set_option maxRecDepth 100000

theorem restriction_literal_target : tau.map R Q Q=literalTarget := by
 ext k i j
 exact (target196_checked k i j).symm

theorem actual_separator (c : Fin 2) (C : CompletionAt (caseIds c))
 (mask : ℕ) (U V : Fin 13 → List ℕ)
 (hb : ∀ t,C.E.b t∈spanL 7 (U t)) (hc : ∀ t,C.E.c t∈spanL 7 (V t))
 (hg : separatorGood c mask U V) : False := by
 apply two_mode_separator_impossible mask C.E literalTarget
   (C.restriction.trans restriction_literal_target) U V hb hc _ hg.1
 intro t u hu v hv
 rw [C.prescribed]
 exact of_decide_eq_true (List.all_eq_true.1 (List.all_eq_true.1 (hg.2 t) u hu) v hv)

/-- The finite table is interpreted on the same actual factors in both modes.
In a line separator the other mode retains its full base near domain. -/
theorem actual_mode_retained (c : Fin 2) (C : CompletionAt (caseIds c))
 (i : Fin 28) (hcase : (modeRecords i).caseIndex=c) (ch : Fin 3 → Fin 7)
 (hmem : ∀ t,(if (modeRecords i).side then C.E.b t else C.E.c t)∈
   spanL 7 (modeBasis i (ch 0) (ch 1) (ch 2) t))
 (hbaseB : ∀ t,C.E.b t∈spanL 7 (baseBasis c (modeRecords i).near true t))
 (hbaseC : ∀ t,C.E.c t∈spanL 7 (baseBasis c (modeRecords i).near false t))
 (hp : simple (modeRecords i).caseIndex (modeIndex i (ch 0) (ch 1) (ch 2))
     (modeWitness i (ch 0) (ch 1) (ch 2)) ∨
   modeSeparators i (ch 0) (ch 1) (ch 2)≠0 ∨ modeChoice (ch 0) (ch 1) (ch 2)∈retainedChoices i)
 (hs : modeSeparators i (ch 0) (ch 1) (ch 2)≠0 →
   separatorGood (modeRecords i).caseIndex (modeSeparators i (ch 0) (ch 1) (ch 2))
     (modeSepB i (ch 0) (ch 1) (ch 2)) (modeSepC i (ch 0) (ch 1) (ch 2))) :
 modeChoice (ch 0) (ch 1) (ch 2)∈retainedChoices i := by
 rcases hp with hsimple | hsep | hret
 · apply False.elim
   apply actual_simple_impossible c C (modeRecords i).side _ hmem
     (modeWitness i (ch 0) (ch 1) (ch 2))
   rwa [hcase] at hsimple
 · have hB : ∀ t,C.E.b t∈spanL 7 (modeSepB i (ch 0) (ch 1) (ch 2) t) := by
     intro t
     cases hside : (modeRecords i).side
     · simp only [modeSepB,hside,Bool.false_eq_true,↓reduceIte,hcase]
       exact hbaseB t
     · simp only [modeSepB,hside,↓reduceIte]
       have hh := hmem t
       simpa only [hside,↓reduceIte] using hh
   have hC : ∀ t,C.E.c t∈spanL 7 (modeSepC i (ch 0) (ch 1) (ch 2) t) := by
     intro t
     cases hside : (modeRecords i).side
     · simp only [modeSepC,hside,Bool.false_eq_true,↓reduceIte]
       have hh := hmem t
       simpa only [hside,Bool.false_eq_true,↓reduceIte] using hh
     · simp only [modeSepC,hside,↓reduceIte,hcase]
       exact hbaseC t
   have hg := hs hsep
   rw [hcase] at hg
   exact False.elim (actual_separator c C _ _ _ hB hC hg)
 · exact hret
end Sl3Rank.BinaryMinor.FinalModes
#print axioms Sl3Rank.BinaryMinor.FinalModes.actual_separator
#print axioms Sl3Rank.BinaryMinor.FinalModes.actual_mode_retained
