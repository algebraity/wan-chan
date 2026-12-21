import sl3_F_2.semisimple_minimal12_point_seven_eight_obstruction18.LineModeData

namespace Sl3Rank.Sl3.Sem12SevenEightLineModes
open Matrix Finset Bits MinimalLive Sem12ProfileCounts Sem12SevenEightProfiles
  Sem12SevenEightPointDomains Sem12SevenEightBaseDomains Sem12SevenEightFLAGLines
set_option maxHeartbeats 6000000
set_option maxRecDepth 100000

theorem all15_trigger_geometry_and_weights : ∀ (k : Fin 15) (j : Fin 3),
    triggerWeight k j≠0 →
      canonicalPoint (triggerLocalPoint k j)=vec 8 (literalFLAG (triggerPhysicalPoint k j)).x ∧
      countWeight (multiplicity (representativeProfiles14 (remainingProfile k)))
        (triggerLocalPoint k j)=triggerWeight k j ∧
      (triggerWeight k j=6 ∨ triggerWeight k j=7) := by
  decide +kernel

theorem original_selected_profile_point_evaluation {r : ℕ}
    (D : Decomp (Fin 8) (Fin 8) (Fin 8) r) (e : Fin 12 ↪ Fin r)
    (q : Fin 12 → Fin 15)
    (hq : ∀ t h,D.b (e t) ⬝ᵥSem12SlotMinors.canonicalW h=bitF ((q t).val+1) h.val)
    (t : Fin 12) (u : ℕ) :
    D.b (e t) ⬝ᵥcanonicalPoint u=vec 4 ((q t).val+1) ⬝ᵥvec 4 u := by
  rw [canonicalPoint,dotProduct_sum]
  simp only [dotProduct_smul,smul_eq_mul,hq]
  unfold dotProduct vec
  exact Finset.sum_congr rfl (fun h _=>mul_comm _ _)

abbrev OriginalCodePairAt (k : Fin 15) (j : Fin 3) (a c : Fin 8) : Prop :=
  (triggerWeight k j=0 → a=0 ∧ c=0) ∧
  (triggerWeight k j=6 → a≠0 ∧ c≠0) ∧
  (triggerWeight k j=7 → (a≠0 ∧ c=0) ∨ (a=0 ∧ c≠0))

abbrev OriginalLineRealizes (k : Fin 15) (code : Fin 3 → Fin 8)
    (f : Fin 12 → Fin 8 → F2) : Prop :=
  ∀ t j,triggerEnabled k t j=true → code j=0 ∨
    FlagSlack.rows (literalFLAG (triggerPhysicalPoint k j))*ᵥf t=0 ∨
    FlagSlack.rows (literalFLAG (triggerPhysicalPoint k j))*ᵥf t=vec 4 (code j).val

/-- Weight seven chooses one proved line and leaves the opposite side free.
This is a weakening of every original decomposition, even if both sides
happen to be lines. Weight six retains both original nonzero line codes. -/
theorem actual_original_FLAG_mode_code_choices {r : ℕ} (hr : r≤18)
    (D : Decomp (Fin 8) (Fin 8) (Fin 8) r) (hD : D.eval=tau)
    (e : Fin 12 ↪ Fin r) (k : Fin 15)
    (hq : ∀ t h,D.b (e t) ⬝ᵥSem12SlotMinors.canonicalW h=
      bitF ((representativeProfiles14 (remainingProfile k) t).val+1) h.val)
    (hout : ∀ j,j∉Set.range e → ∀ h,D.b j ⬝ᵥSem12SlotMinors.canonicalW h=0) :
    ∃ a c : Fin 3 → Fin 8,
      (∀ j,OriginalCodePairAt k j (a j) (c j)) ∧
      OriginalLineRealizes k a (fun t=>D.a (e t)) ∧
      OriginalLineRealizes k c (fun t=>D.c (e t)) := by
  classical
  have hl:=canonical_profiles_live12 D e (representativeProfiles14 (remainingProfile k)) hq hout
  have hchoose (j : Fin 3) : ∃ a c : Fin 8,
      OriginalCodePairAt k j a c ∧
      (∀ t,triggerEnabled k t j=true → a=0 ∨
        FlagSlack.rows (literalFLAG (triggerPhysicalPoint k j))*ᵥD.a (e t)=0 ∨
        FlagSlack.rows (literalFLAG (triggerPhysicalPoint k j))*ᵥD.a (e t)=vec 4 a.val) ∧
      (∀ t,triggerEnabled k t j=true → c=0 ∨
        FlagSlack.rows (literalFLAG (triggerPhysicalPoint k j))*ᵥD.c (e t)=0 ∨
        FlagSlack.rows (literalFLAG (triggerPhysicalPoint k j))*ᵥD.c (e t)=vec 4 c.val) := by
    by_cases hz : triggerWeight k j=0
    · refine ⟨0,0,?_,fun _ _=>Or.inl rfl,fun _ _=>Or.inl rfl⟩
      refine ⟨fun _=>⟨rfl,rfl⟩,?_,?_⟩
      · intro h6;omega
      · intro h7;omega
    · obtain ⟨hp,hcount,h67⟩:=all15_trigger_geometry_and_weights k j hz
      have hw : D.wt2 (vec 8 (literalFLAG (triggerPhysicalPoint k j)).x)=triggerWeight k j := by
        rw [← hp]
        exact (original_point_weight_eq_histogram D e Sem12SlotMinors.canonicalW
          (representativeProfiles14 (remainingProfile k)) hq hout
          (triggerLocalPoint k j) (canonicalPoint (triggerLocalPoint k j)) rfl).trans hcount
      have hactive (t : Fin 12) (ht : triggerEnabled k t j=true) :
          e t∈FlagSlack.active D.swap12 (vec 8 (literalFLAG (triggerPhysicalPoint k j)).x) := by
        have ht':=of_decide_eq_true ht
        apply Finset.mem_filter.2 ⟨Finset.mem_univ _,?_⟩
        change D.b (e t) ⬝ᵥvec 8 (literalFLAG (triggerPhysicalPoint k j)).x=1
        rw [← hp,original_selected_profile_point_evaluation D e _ hq]
        exact ht'.2
      rcases h67 with h6|h7
      · obtain ⟨a,c,hA,hC,_,_⟩:=actual_sem12_literal_FLAG_six_lines hr D hD hl
          (triggerPhysicalPoint k j) (hw.trans h6)
        let aa : Fin 8:=⟨a.val+1,by omega⟩
        let cc : Fin 8:=⟨c.val+1,by omega⟩
        have ha : aa≠0 := by
          intro hh
          have hv:=congrArg Fin.val hh
          change a.val+1=0 at hv
          omega
        have hc : cc≠0 := by
          intro hh
          have hv:=congrArg Fin.val hh
          change c.val+1=0 at hv
          omega
        refine ⟨aa,cc,?_,?_,?_⟩
        · refine ⟨?_,fun _=>⟨ha,hc⟩,?_⟩
          · intro h0;omega
          · intro h7;omega
        · intro t ht;exact Or.inr (hA (e t) (hactive t ht))
        · intro t ht;exact Or.inr (hC (e t) (hactive t ht))
      · obtain ⟨hh,_,_⟩:=actual_sem12_literal_FLAG_seven_line hr D hD hl
          (triggerPhysicalPoint k j) (hw.trans h7)
        rcases hh with ⟨a,hA⟩|⟨c,hC⟩
        · let aa : Fin 8:=⟨a.val+1,by omega⟩
          have ha : aa≠0 := by
            intro hh
            have hv:=congrArg Fin.val hh
            change a.val+1=0 at hv
            omega
          refine ⟨aa,0,?_,?_,fun _ _=>Or.inl rfl⟩
          · refine ⟨?_,?_,fun _=>Or.inl ⟨ha,rfl⟩⟩
            · intro h0;omega
            · intro h6;omega
          · intro t ht;exact Or.inr (hA (e t) (hactive t ht))
        · let cc : Fin 8:=⟨c.val+1,by omega⟩
          have hc : cc≠0 := by
            intro hh
            have hv:=congrArg Fin.val hh
            change c.val+1=0 at hv
            omega
          refine ⟨0,cc,?_,fun _ _=>Or.inl rfl,?_⟩
          · refine ⟨?_,?_,fun _=>Or.inr ⟨rfl,hc⟩⟩
            · intro h0;omega
            · intro h6;omega
          · intro t ht;exact Or.inr (hC (e t) (hactive t ht))
  choose a c hp hA hC using hchoose
  exact ⟨a,c,hp,fun t j ht=>hA j t ht,fun t j ht=>hC j t ht⟩

end Sl3Rank.Sl3.Sem12SevenEightLineModes
#print axioms Sl3Rank.Sl3.Sem12SevenEightLineModes.all15_trigger_geometry_and_weights
#print axioms Sl3Rank.Sl3.Sem12SevenEightLineModes.original_selected_profile_point_evaluation
#print axioms Sl3Rank.Sl3.Sem12SevenEightLineModes.actual_original_FLAG_mode_code_choices
