import P_6_2.output_graph_raw_syndrome_cover_verification.RecordSoundness

namespace TanukiP62.RawSyndromeCover
open BooleanField ThirteenSyndrome HeavyShapeCover CertificateData OutputCodeObstruction
noncomputable section
set_option maxHeartbeats 0
set_option linter.constructorNameAsVariable false

/-- Exhaustive raw census plus actual witness meanings leaves a genuine
coordinate transport to a bounded normalized target for every canonical model. -/
theorem canonical_raw_cover (family : Nat) (hf : family<14) (m : Model)
    (hm : CanonicalModel family m) (targetCount : Nat) (target : Nat → Nat)
    (N : Nat) (get : Fin N → RawChoiceRecord)
    (ha : AcceptedFrame (getRawFrame family) targetCount target N get)
    (hmaps : ∀ i,i<(getRawFrame family).coordinateMaps.size →
      coordinateMapCheck (getRawFrame family) (getRawFrame family).coordinateMaps[i]! =true) :
    ∃ i : Nat,i<targetCount ∧ ∃ T : Syndrome ≃ₗ[F2] Syndrome,
      Histogram (rebase m T) (getRawFrame family) (target i) := by
  classical
  obtain ⟨idx,he⟩ := frame_exhaustive (getRawFrame family) targetCount target N get ha
    (singletonPoints m) (canonical_choice_domain family hf m hm)
  let r := get idx
  have hist := histogram_from_singletons family hf m hm r.singletonWord he
  have hr : recordCheck (getRawFrame family) targetCount target r=true := ha.checked idx
  by_cases hk0 : r.kind=0
  · have hb : domainCheck (getRawFrame family) r.singletonWord=true ∧
        transportCheck (getRawFrame family) targetCount target r=true := by
      simpa [recordCheck,hk0] using hr
    have ht : r.mapIndex<(getRawFrame family).coordinateMaps.size ∧ r.targetIndex<targetCount ∧
        imageWord (getRawFrame family).coordinateMaps[r.mapIndex]! r.singletonWord=target r.targetIndex := by
      simpa only [transportCheck,Bool.and_eq_true,decide_eq_true_eq,beq_iff_eq,and_assoc] using hb.2
    obtain ⟨T,hMass,hTriple,hImage⟩ := coordinate_map_sound (getRawFrame family) _ (hmaps r.mapIndex ht.1)
    have hi : (syndromeSet r.singletonWord).image T=syndromeSet (target r.targetIndex) := by
      rw [hImage,ht.2.2]
    exact ⟨r.targetIndex,ht.2.1,T,histogram_rebase m _ _ _ hist T hMass hi⟩
  · by_cases hk1 : r.kind=1
    · have hb : domainCheck (getRawFrame family) r.singletonWord=true ∧
          tripleCheck (getRawFrame family) r=true := by
        simpa [recordCheck,hk1] using hr
      exact False.elim (triple_check_false family hf m hm r hist hb.2)
    · by_cases hk2 : r.kind=2
      · have hb : domainCheck (getRawFrame family) r.singletonWord=true ∧
            trianglesCheck (getRawFrame family) r=true := by
          simpa [recordCheck,hk2] using hr
        obtain ⟨e,hcols⟩ := permutation_from_histogram m (getRawFrame family) r.singletonWord
          (literal_columns_length family hf _ hb.1) hist
        let n := permuteModel m e
        have hcolumns : ∀ i : Fin 13,column n i=BinaryMaps.decode 5
            (literalColumns (getRawFrame family) r.singletonWord).toArray[i.val]! := by
          intro i
          rw [column_permute,hcols i]
          rfl
        exact False.elim (triangles_check_false n (getRawFrame family) r hcolumns hb.2)
      · have hb : False := by
          simpa [recordCheck,hk0,hk1,hk2] using hr
        exact False.elim hb

#print axioms canonical_raw_cover
end
end TanukiP62.RawSyndromeCover
