import sl3_F_2.semisimple_minimal12_point_seven_eight_obstruction18.LineModeLookupMain
import sl3_F_2.semisimple_minimal12_point_seven_eight_obstruction18.LineModeXorControls
import sl3_F_2.semisimple_minimal12_point_seven_eight_obstruction18.ActualLineModeChoices

namespace Sl3Rank.Sl3.Sem12SevenEightLineModes
open Matrix Finset Bits MinimalLive Sem12ProfileCounts Sem12SevenEightProfiles
  Sem12SevenEightPointDomains Sem12SevenEightBaseDomains

theorem actual_original_selected_mode_viable {r : ℕ} (hr : r≤18)
    (D : Decomp (Fin 8) (Fin 8) (Fin 8) r) (hD : D.eval=tau)
    (e : Fin 12 ↪ Fin r) (k : Fin 15)
    (hq : ∀ t h,D.b (e t) ⬝ᵥSem12SlotMinors.canonicalW h=
      bitF ((representativeProfiles14 (remainingProfile k) t).val+1) h.val)
    (hout : ∀ j,j∉Set.range e → ∀ h,D.b j ⬝ᵥSem12SlotMinors.canonicalW h=0)
    (hm : ∀ t,D.a (e t)∈fullBaseSpan (remainingProfile k) (remainingNearChoice k) true t ∧
      D.c (e t)∈fullBaseSpan (remainingProfile k) (remainingNearChoice k) false t)
    (n : Fin 5670) (hn : modeCase n=k) (hc : ModeRowConsequences n)
    (hlines : OriginalLineRealizes k (modeCode n)
      (fun t=>if modeSide n then D.a (e t) else D.c (e t))) :
    modeKind n=2 ∧ ∀ t,
      (if modeSide n then D.a (e t) else D.c (e t))∈lineFullSpan (modeDomainId n t) := by
  have hraw (t : Fin 12) : ∀ row∈modeRawRows n t,
      (if modeSide n then D.a (e t) else D.c (e t)) ⬝ᵥvec 8 row=0 := by
    apply original_full_mode_raw_rows_zero
    · rw [hn]
      cases hs : modeSide n
      · simpa only [hs,Bool.false_eq_true,ite_false] using (hm t).2
      · simpa only [hs,ite_true] using (hm t).1
    · intro j ht
      have ht' : triggerEnabled k t j=true := by simpa only [hn] using ht
      simpa only [hn] using hlines t j ht'
  have hl:=canonical_profiles_live12 D e (representativeProfiles14 (remainingProfile k)) hq hout
  have hnonzero:=(original_selected_base_conditions D hD e
    (representativeProfiles14 (remainingProfile k)) hq hout).full_nonzero
  have hnotzero : modeKind n≠0 := by
    intro hz
    have hv:=original_full_mode_zero_of_row_consequences n hc hz
      (if modeSide n then D.a (e (modeZeroSlot n)) else D.c (e (modeZeroSlot n)))
      (hraw (modeZeroSlot n))
    cases hs : modeSide n
    · exact (hnonzero (modeZeroSlot n)).2 (by simpa only [hs,Bool.false_eq_true,ite_false] using hv)
    · exact (hnonzero (modeZeroSlot n)).1 (by simpa only [hs,ite_true] using hv)
  have hnotone : modeKind n≠1 := by
    intro ho
    exact original_full_mode_capacity_of_row_consequences hr D hD hl e n hc ho hraw
  have hkind : modeKind n=2 := by
    have hh:=all5670_mode_kind_bounded n
    omega
  exact ⟨hkind,fun t=>original_full_mode_domain_of_row_consequences n hc hkind t _ (hraw t)⟩

/-- All original numerical/base/line conditions yield viable side modes.
The sole remaining finite control premise is displayed explicitly. -/
theorem actual_original_remaining15_viable_line_modes {r : ℕ} (hr : r≤18)
    (D : Decomp (Fin 8) (Fin 8) (Fin 8) r) (hD : D.eval=tau)
    (e : Fin 12 ↪ Fin r) (k : Fin 15)
    (hq : ∀ t h,D.b (e t) ⬝ᵥSem12SlotMinors.canonicalW h=
      bitF ((representativeProfiles14 (remainingProfile k) t).val+1) h.val)
    (hout : ∀ j,j∉Set.range e → ∀ h,D.b j ⬝ᵥSem12SlotMinors.canonicalW h=0)
    (hm : ∀ t,D.a (e t)∈fullBaseSpan (remainingProfile k) (remainingNearChoice k) true t ∧
      D.c (e t)∈fullBaseSpan (remainingProfile k) (remainingNearChoice k) false t)
    (hcontrols : ∀ n,ModeRowConsequences n) :
    ∃ na nc : Fin 5670,modeCase na=k ∧ modeCase nc=k ∧
      modeSide na=true ∧ modeSide nc=false ∧ modeKind na=2 ∧ modeKind nc=2 ∧
      (∀ j,OriginalCodePairAt k j (modeCode na j) (modeCode nc j)) ∧
      ∀ t,D.a (e t)∈lineFullSpan (modeDomainId na t) ∧
        D.c (e t)∈lineFullSpan (modeDomainId nc t) := by
  obtain ⟨a,c,hpairs,hA,hC⟩:=actual_original_FLAG_mode_code_choices hr D hD e k hq hout
  have ha : SingleCodeAdmissible k a := by
    intro j
    exact ⟨fun hz=>((hpairs j).1 hz).1,fun h6=>((hpairs j).2.1 h6).1⟩
  have hc : SingleCodeAdmissible k c := by
    intro j
    exact ⟨fun hz=>((hpairs j).1 hz).2,fun h6=>((hpairs j).2.1 h6).2⟩
  let na:=originalModeIndex k true a
  let nc:=originalModeIndex k false c
  have hna : modeCase na=k ∧ modeSide na=true ∧ ∀ j,modeCode na j=a j :=
    all15_side_mode_addressing k true a ha
  have hnc : modeCase nc=k ∧ modeSide nc=false ∧ ∀ j,modeCode nc j=c j :=
    all15_side_mode_addressing k false c hc
  have hAR : OriginalLineRealizes k (modeCode na)
      (fun t=>if modeSide na then D.a (e t) else D.c (e t)) := by
    intro t j ht
    simpa only [hna.2.1,hna.2.2 j,ite_true] using hA t j ht
  have hCR : OriginalLineRealizes k (modeCode nc)
      (fun t=>if modeSide nc then D.a (e t) else D.c (e t)) := by
    intro t j ht
    simpa only [hnc.2.1,hnc.2.2 j,Bool.false_eq_true,ite_false] using hC t j ht
  obtain ⟨hka,hma⟩:=actual_original_selected_mode_viable hr D hD e k hq hout hm
    na hna.1 (hcontrols na) hAR
  obtain ⟨hkc,hmc⟩:=actual_original_selected_mode_viable hr D hD e k hq hout hm
    nc hnc.1 (hcontrols nc) hCR
  refine ⟨na,nc,hna.1,hnc.1,hna.2.1,hnc.2.1,hka,hkc,?_,?_⟩
  · intro j
    simpa only [hna.2.2 j,hnc.2.2 j] using hpairs j
  · intro t
    exact ⟨by simpa only [hna.2.1,ite_true] using hma t,
      by simpa only [hnc.2.1,Bool.false_eq_true,ite_false] using hmc t⟩

end Sl3Rank.Sl3.Sem12SevenEightLineModes
#print axioms Sl3Rank.Sl3.Sem12SevenEightLineModes.actual_original_selected_mode_viable
#print axioms Sl3Rank.Sl3.Sem12SevenEightLineModes.actual_original_remaining15_viable_line_modes
