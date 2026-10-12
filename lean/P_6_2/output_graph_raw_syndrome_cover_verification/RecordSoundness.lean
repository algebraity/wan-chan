import P_6_2.output_graph_raw_syndrome_cover_verification.CanonicalSingletons

namespace TanukiP62.RawSyndromeCover
open BooleanField ThirteenSyndrome HeavyShapeCover CertificateData OutputGraphBranchCover
noncomputable section
set_option maxHeartbeats 0
set_option linter.constructorNameAsVariable false

def Histogram (m : Model) (f : RawChoiceFrame) (w : Nat) : Prop :=
  ∀ p : Point,(positions m (decode p)).card=f.heavyMass[p.val]!+(if Nat.testBit w p.val then 1 else 0)

theorem histogram_from_singletons (family : Nat) (hf : family<14) (m : Model)
    (h : CanonicalModel family m) (w : Nat) (hs : pointSet w=singletonPoints m) :
    Histogram m (getRawFrame family) w := by
  classical
  intro p
  rw [canonical_multiplicity family hf m h]
  have he : Nat.testBit w p.val=true ↔ decode p ∈ singletons m := by
    rw [← mem_pointSet,hs,mem_singleton_points]
  by_cases hp : decode p ∈ singletons m
  · rw [if_pos hp,if_pos (he.mpr hp)]
  · rw [if_neg hp,if_neg (by intro hb;exact hp (he.mp hb))]

private theorem sum_add (xs : List Nat) (a b : Nat → Nat) :
    (xs.map (fun p => a p+b p)).sum=(xs.map a).sum+(xs.map b).sum := by
  induction xs with
  | nil => rfl
  | cons x xs ih => simp only [List.map_cons,List.sum_cons,ih];omega

private theorem sum_indicator (xs : List Nat) (f : Nat → Bool) :
    (xs.map (fun p => if f p then 1 else 0)).sum=(xs.filter f).length := by
  induction xs with
  | nil => rfl
  | cons x xs ih => cases h : f x <;> simp [h,ih,Nat.add_comm]

theorem literal_columns_length (family : Nat) (hf : family<14) (w : Nat)
    (h : domainCheck (getRawFrame family) w=true) : (literalColumns (getRawFrame family) w).length=13 := by
  have hb : w<2^32 ∧ w &&& (getRawFrame family).requiredWord=(getRawFrame family).requiredWord ∧
      (w &&& (getRawFrame family).availableWord) ||| (getRawFrame family).requiredWord=w ∧
      (pointList w).length=(getRawFrame family).singletonCount := by
    simpa only [domainCheck,Bool.and_eq_true,beq_iff_eq,decide_eq_true_eq,and_assoc] using h
  rw [literalColumns,List.length_flatMap]
  simp only [List.length_replicate]
  rw [sum_add,sum_indicator]
  change ((List.range 32).map (fun p => (getRawFrame family).heavyMass[p]!)).sum+(pointList w).length=13
  rw [hb.2.2.2,Nat.add_comm]
  exact (family_frame_fields family hf).singletonSum

theorem occupied_word_meaning (m : Model) (f : RawChoiceFrame) (w : Nat)
    (h : Histogram m f w) (p : Point) :
    Nat.testBit (occupiedWord f w) p.val=true ↔ decode p ∈ occupied m := by
  have hc : Nat.testBit (MaskSets.childMask ((List.range 32).filter (fun p => decide (0<f.heavyMass[p]!)))) p.val=true ↔
      0<f.heavyMass[p.val]! := by
    change BitMasks.mem _ p.val ↔ _
    rw [MaskSets.child_mem]
    simp only [List.mem_filter,List.mem_range,decide_eq_true_eq,p.isLt,true_and]
  rw [occupiedWord,Nat.testBit_or,Bool.or_eq_true,hc,← positions_positive_iff,h p]
  cases hb : Nat.testBit w p.val <;> simp [hb]

theorem triple_check_false (family : Nat) (hf : family<14) (m : Model)
    (hm : CanonicalModel family m) (r : RawChoiceRecord)
    (hist : Histogram m (getRawFrame family) r.singletonWord)
    (h : tripleCheck (getRawFrame family) r=true) : False := by
  have hh : 0<(getRawFrame family).tripleMask ∧ (getRawFrame family).tripleMask<32 ∧
      0<r.violationPoint ∧ r.violationPoint<32 ∧ r.violationPoint≠(getRawFrame family).tripleMask ∧
      Nat.testBit (occupiedWord (getRawFrame family) r.singletonWord) r.violationPoint=true ∧
      Nat.testBit (occupiedWord (getRawFrame family) r.singletonWord) (r.violationPoint ^^^ (getRawFrame family).tripleMask)=true := by
    simpa only [tripleCheck,Bool.and_eq_true,decide_eq_true_eq,and_assoc] using h
  obtain ⟨htpos,htbound,hqpos,hqbound,hne,hq,hsum⟩ := hh
  have ht := (family_frame_fields family hf).triple
  have hmarked : familyMarked family=true := by
    cases hb : familyMarked family
    · rw [hb] at ht
      simp only [Bool.false_eq_true,ite_false] at ht
      omega
    · rfl
  rw [hmarked] at ht
  simp only [ite_true] at ht
  let q : Point := ⟨r.violationPoint,hqbound⟩
  let t : Point := ⟨(getRawFrame family).tripleMask,htbound⟩
  have hc : (positions m (decode t)).card=3 := by
    change (positions m (decodeNat (getRawFrame family).tripleMask)).card=3
    rw [ht]
    exact hm.markedTriple hmarked
  have hocc : decode q ∈ occupied m := (occupied_word_meaning m _ _ hist q).mp hq
  have hsumocc : decode q+decode t ∈ occupied m := by
    rw [← decode_xor]
    exact (occupied_word_meaning m _ _ hist (HeavyShapeCover.xor q t)).mp hsum
  have hneq : decode t≠decode q := by
    intro he
    have he := congrArg Fin.val (pointEquiv.injective he)
    exact hne he.symm
  apply triple_sum_absent m (decode t) (decode q) hc hocc hneq
  simpa only [add_comm] using hsumocc

theorem histogram_rebase (m : Model) (f : RawChoiceFrame) (w u : Nat)
    (hist : Histogram m f w) (T : Syndrome ≃ₗ[F2] Syndrome)
    (hmass : ∀ p,actualMass f (T p)=actualMass f p)
    (hs : (syndromeSet w).image T=syndromeSet u) : Histogram (rebase m T) f u := by
  classical
  intro p
  let q : Point := encode (T.symm (decode p))
  have he : T (decode q)=decode p := by rw [decode_encode,T.apply_symm_apply]
  have hmem : decode p ∈ syndromeSet u ↔ decode q ∈ syndromeSet w := by
    rw [← hs]
    constructor
    · intro hp
      obtain ⟨z,hz,hze⟩ := Finset.mem_image.mp hp
      have heq : z=decode q := T.injective (hze.trans he.symm)
      rwa [← heq]
    · intro hq
      exact Finset.mem_image.mpr ⟨decode q,hq,he⟩
  have hbits : Nat.testBit u p.val=Nat.testBit w q.val := by
    apply Bool.eq_iff_iff.mpr
    rw [← decoded_mem,← decoded_mem]
    exact hmem
  have hmassq : f.heavyMass[p.val]! =f.heavyMass[q.val]! := by
    have hh := hmass (decode q)
    rw [he] at hh
    simpa only [actualMass,encode_decode] using hh
  rw [← he,positions_rebase,hist q]
  rw [hbits,hmassq]

#print axioms histogram_from_singletons
#print axioms literal_columns_length
#print axioms triple_check_false
#print axioms histogram_rebase
end
end TanukiP62.RawSyndromeCover
