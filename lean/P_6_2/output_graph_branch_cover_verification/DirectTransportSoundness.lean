import P_6_2.output_graph_branch_cover_verification.DirectTransportChecks

namespace TanukiP62.OutputGraphBranchCover
open BooleanField ThirteenSyndrome HeavyShapeCover RawSyndromeCover OutputGraphVerification OutputGraphObstruction
noncomputable section
set_option maxHeartbeats 0

/-- Finite acceptance is interpreted as the actual syndrome GL5 map,
including every heavy multiplicity and the exact singleton image. -/
theorem direct_transport_sound (family vertex : Nat) (f : RawChoiceFrame) (sourceWord : Nat)
    (r : RawDirectTransport) (inverse : RawDirectTransportInverse) (target : RawCodeAddress)
    (h : directTransportCheck family vertex f sourceWord r inverse target=true) :
    r.representative<2431 ∧ inverse.normalizedIndex=vertex ∧ target.familyIndex=family ∧
      ∃ T : Syndrome ≃ₗ[F2] Syndrome,
        (∀ p,actualMass f (T p)=actualMass f p) ∧
        T (decodeNat f.tripleMask)=decodeNat f.tripleMask ∧
        (syndromeSet sourceWord).image T=syndromeSet target.singletonWord := by
  have hh : family<14 ∧ sourceWord<2^32 ∧ r.representative<2431 ∧
      inverse.normalizedIndex=vertex ∧ target.familyIndex=family ∧ target.singletonWord<2^32 ∧
      columnsCheck r.columns=true ∧ columnsCheck inverse.columns=true ∧
      inverseCheck r.columns inverse.columns=true ∧ inverseCheck inverse.columns r.columns=true ∧
      (List.ofFn fun p : Point => f.heavyMass[rawAction r.columns p.val]! == f.heavyMass[p.val]!).all id=true ∧
      rawAction r.columns f.tripleMask=f.tripleMask ∧ imageWord r.columns sourceWord=target.singletonWord := by
    simpa only [directTransportCheck,Bool.and_eq_true,beq_iff_eq,decide_eq_true_eq,and_assoc] using h
  obtain ⟨hf,hs,hr,hi,hfa,htw,hc,hic,hl,hright,hm,htr,hw⟩ := hh
  let T := linearEquiv r.columns inverse.columns hl hright
  have hbound := (columns_check_sound r.columns hc).2
  refine ⟨hr,hi,hfa,T,?_,?_,?_⟩
  · intro p
    have he : encode (T p)=wordAction r.columns hbound (encode p) := by
      apply (show Function.Injective decode from pointEquiv.injective)
      rw [decode_encode,action_word,decode_encode]
      rfl
    change f.heavyMass[(encode (T p)).val]! = f.heavyMass[(encode p).val]!
    rw [he]
    have hh := List.all_eq_true.mp hm _ (List.mem_ofFn.mpr ⟨encode p,rfl⟩)
    exact beq_iff_eq.mp hh
  · change action r.columns (decodeNat f.tripleMask)=decodeNat f.tripleMask
    rw [← action_decodeNat,htr]
  · exact actual_image r.columns inverse.columns hl hright hbound sourceWord target.singletonWord hw

#print axioms direct_transport_sound
end
end TanukiP62.OutputGraphBranchCover
