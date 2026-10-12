import P_6_2.output_graph_branch_cover_verification.ColorTranslationChecks
namespace TanukiP62.OutputGraphBranchCover.CommonMasks
open BitMasks
set_option maxHeartbeats 0
set_option maxRecDepth 100000

def translatedCertified (b : Fin 6) (a : Fin 2048) : Nat := translatedBlock b.val a.val

theorem checked_translations_valid (hc : translationsCheck=true) : ∀ b : Fin 6,
    TranslationValid (colorMasks[b.val]!) (translatedCertified b) := by
  intro b
  have hb := (List.all_eq_true.mp hc) b.val (List.mem_range.mpr b.isLt)
  have hrow (a : Fin 2048) := (List.all_eq_true.mp hb) a.val (List.mem_range.mpr a.isLt)
  constructor
  · have h := hrow 0
    simpa [translationRowCheck,translatedCertified] using h
  · intro a ha
    have hz : (a.val==0)=false := by
      apply Bool.eq_false_iff.mpr
      intro h
      exact ha (beq_iff_eq.mp h)
    have h := hrow a
    simp only [translationRowCheck,hz,Bool.false_eq_true,ite_false,beq_iff_eq] at h
    simpa only [translatedCertified,toggleNat,toggle,lowMask,highBit,parent] using h

theorem certified_translation_mem (b : Fin 6) (a v : Fin 2048) :
    mem (translatedCertified b a) v.val ↔ mem (colorMasks[b.val]!) (v.val ^^^ a.val) :=
  translation_valid_mem _ _ (checked_translations_valid translations_check b) a v

#print axioms checked_translations_valid
#print axioms certified_translation_mem
end TanukiP62.OutputGraphBranchCover.CommonMasks
