import P_6_2.output_graph_raw_syndrome_cover_verification.FrameSemantics
import P_6_2.output_graph_raw_syndrome_cover_verification.Histograms

namespace TanukiP62.RawSyndromeCover
open BooleanField ThirteenSyndrome HeavyShapeCover CertificateData
noncomputable section
set_option maxHeartbeats 0
set_option linter.constructorNameAsVariable false

/-- The saved heavy multiplicity formula is the actual fiber multiplicity,
with the one-position singleton contribution kept separate. -/
theorem canonical_multiplicity (family : Nat) (hf : family<14) (m : Model)
    (h : CanonicalModel family m) (p : Point) :
    (positions m (decode p)).card=(getRawFrame family).heavyMass[p.val]!+
      (if decode p ∈ singletons m then 1 else 0) := by
  classical
  have fm := family_frame_fields family hf
  have hheavy : decode p ∈ heavy m ↔ Nat.testBit (familyHeavy family) p.val=true := by
    rw [h.heavy_exact]
    exact decoded_mem _ p
  cases hb : Nat.testBit (familyHeavy family) p.val with
  | false =>
    have hn : decode p ∉ heavy m := by intro hh;have hx := hheavy.mp hh;rw [hb] at hx;exact Bool.noConfusion hx
    have hsmall : (positions m (decode p)).card≤1 := by
      by_contra hc
      have hp : 0<(positions m (decode p)).card := by omega
      exact hn ((mem_heavy _ _).mpr ⟨(positions_positive_iff _ _).mp hp,by omega⟩)
    rw [fm.mass p,hb]
    simp only [Bool.false_eq_true,ite_false,zero_add]
    by_cases hs : decode p ∈ singletons m
    · rw [if_pos hs]
      exact (singleton_iff _ _).mp hs
    · rw [if_neg hs]
      have hh : (positions m (decode p)).card≠1 := by intro he;exact hs ((singleton_iff _ _).mpr he)
      omega
  | true =>
    have hh := hheavy.mpr hb
    have hl := ((mem_heavy _ _).mp hh).2
    have hu := multiplicity_at_most_three m (decode p)
    have hs : decode p ∉ singletons m := by
      intro hx
      have hc := (singleton_iff _ _).mp hx
      omega
    rw [if_neg hs,add_zero,fm.mass p,hb]
    cases hm : familyMarked family with
    | false =>
      have hn := h.noTriple hm (decode p)
      simp only [hm,Bool.false_and,Bool.false_eq_true,ite_false,ite_true]
      omega
    | true =>
      by_cases hp : p.val=1
      · have he : decode p=decodeNat 1 := by change decodeNat p.val=decodeNat 1;rw [hp]
        have hc := h.markedTriple hm
        rw [he]
        simpa [hm,hp] using hc
      · have hn : (positions m (decode p)).card≠3 := by
          intro hc
          have he := unique_triple_point m (decode p) (decodeNat 1) hc (h.markedTriple hm)
          have hd : decode p=decode (1 : Point) := he
          have he : p=(1 : Point) := pointEquiv.injective hd
          exact hp (congrArg Fin.val he)
        simp only [hm,Bool.true_and,beq_eq_false_iff_ne.mpr hp,Bool.false_eq_true,ite_false,ite_true]
        omega

def singletonPoints (m : Model) : Finset Point := (singletons m).image HeavyShapeCover.encode

theorem mem_singleton_points (m : Model) (p : Point) :
    p ∈ singletonPoints m ↔ decode p ∈ singletons m := by
  classical
  constructor
  · intro hp
    obtain ⟨q,hq,he⟩ := Finset.mem_image.mp hp
    rw [← he,decode_encode]
    exact hq
  · intro hp
    exact Finset.mem_image.mpr ⟨decode p,hp,encode_decode p⟩

theorem singleton_points_card (m : Model) : (singletonPoints m).card=(singletons m).card := by
  apply Finset.card_image_of_injective
  exact (show Function.Injective HeavyShapeCover.encode from pointEquiv.symm.injective)

private theorem range_sum (mass : Nat → Nat) :
    ((List.range 32).map mass).sum=∑ p : Point,mass p.val := by
  have he : (List.range 32).map mass=List.ofFn (fun p : Point => mass p.val) := by
    apply List.ext_getElem
    · simp
    · intro i hi hj
      simp only [List.getElem_map,List.getElem_range,List.getElem_ofFn]
  rw [he,List.sum_ofFn]

theorem all_fiber_sum (m : Model) : ∑ p : Point,(positions m (decode p)).card=13 := by
  classical
  have hs : (∑ p : Syndrome,(positions m p).card)=∑ p ∈ occupied m,(positions m p).card := by
    symm
    apply Finset.sum_subset (Finset.subset_univ _)
    intro p _ hp
    have hz : ¬0<(positions m p).card := by intro hh;exact hp ((positions_positive_iff m p).mp hh)
    omega
  have he := Fintype.sum_equiv pointEquiv (fun p : Point => (positions m (decode p)).card)
    (fun p : Syndrome => (positions m p).card) (by intro p;rfl)
  exact he.trans (hs.trans (fiber_sum m).symm)

theorem canonical_singleton_card (family : Nat) (hf : family<14) (m : Model)
    (h : CanonicalModel family m) : (singletonPoints m).card=(getRawFrame family).singletonCount := by
  classical
  have he : (Finset.univ.filter (fun p : Point => decode p ∈ singletons m))=singletonPoints m := by
    ext p
    simp only [Finset.mem_filter,Finset.mem_univ,true_and,mem_singleton_points]
  have hs : (∑ p : Point,if decode p ∈ singletons m then 1 else 0)=(singletonPoints m).card := by
    rw [← Finset.sum_filter,he]
    simp
  have hc : (∑ p : Point,(positions m (decode p)).card)=
      (∑ p : Point,(getRawFrame family).heavyMass[p.val]!)+(singletonPoints m).card := by
    simp_rw [canonical_multiplicity family hf m h]
    rw [Finset.sum_add_distrib,hs]
  rw [all_fiber_sum,← range_sum] at hc
  have ht := (family_frame_fields family hf).singletonSum
  change 13=((List.range 32).map (fun p => (getRawFrame family).heavyMass[p]!)).sum+(singletonPoints m).card at hc
  omega

theorem canonical_required (family : Nat) (hf : family<14) (m : Model)
    (h : CanonicalModel family m) : pointSet (getRawFrame family).requiredWord⊆singletonPoints m := by
  intro p hp
  obtain ⟨j,hj,he⟩ := (family_frame_fields family hf).required p |>.mp ((mem_pointSet _ _).mp hp)
  apply (mem_singleton_points m p).mpr
  apply (singleton_iff m _).mpr
  have hd : decode p=coordinateUnit j := by
    change decodeNat p.val=coordinateUnit j
    rw [he]
    exact decode_basis j
  rw [hd]
  exact h.complement j hj

theorem canonical_excluded (family : Nat) (hf : family<14) (m : Model)
    (h : CanonicalModel family m) (p : Point) (hp : p ∈ singletonPoints m) :
    Nat.testBit (getRawFrame family).excludedWord p.val=false := by
  have hs := (mem_singleton_points m p).mp hp
  obtain ⟨ho,hnh⟩ := Finset.mem_sdiff.mp hs
  apply Bool.eq_false_iff.mpr
  intro he
  rcases (family_frame_fields family hf).excluded p |>.mp he with hh | ⟨a,b,hab,ha,hb,he⟩
  · apply hnh
    rw [h.heavy_exact]
    exact (decoded_mem _ p).mpr hh
  · have hea : decode a ∈ heavy m := by rw [h.heavy_exact];exact (decoded_mem _ a).mpr ha
    have heb : decode b ∈ heavy m := by rw [h.heavy_exact];exact (decoded_mem _ b).mpr hb
    have hne : decode a≠decode b := by
      intro heq
      have heq : a=b := pointEquiv.injective heq
      have hn := congrArg Fin.val heq
      omega
    have hpq : decode p=decode a+decode b := by
      change decodeNat p.val=decodeNat a.val+decodeNat b.val
      rw [he]
      exact decodeNat_xor _ _
    exact heavy_sum_absent m _ _ hea heb hne (hpq ▸ ho)

theorem canonical_available (family : Nat) (hf : family<14) (m : Model)
    (h : CanonicalModel family m) :
    singletonPoints m \ pointSet (getRawFrame family).requiredWord⊆pointSet (getRawFrame family).availableWord := by
  intro p hp
  obtain ⟨hs,hr⟩ := Finset.mem_sdiff.mp hp
  apply (mem_pointSet _ _).mpr
  apply ((family_frame_fields family hf).available p).mpr
  refine ⟨?_,?_,canonical_excluded family hf m h p hs⟩
  · intro hz
    have ho := (Finset.mem_sdiff.mp ((mem_singleton_points m p).mp hs)).1
    have hn := occupied_nonzero m _ ho
    apply hn
    change decodeNat p.val=0
    rw [hz]
    funext i
    simp [decodeNat,value]
  · apply Bool.eq_false_iff.mpr
    intro hx
    exact hr ((mem_pointSet _ _).mpr hx)

private theorem count_bits_card (w : Nat) : FrameFacts.countBits32 w=(pointSet w).card := point_list_card w

theorem canonical_choice_domain (family : Nat) (hf : family<14) (m : Model)
    (h : CanonicalModel family m) :
    singletonPoints m ∈ choiceDomain (pointSet (getRawFrame family).requiredWord)
      (pointSet (getRawFrame family).availableWord) (getRawFrame family).optionalCount := by
  apply choice_domain_member
  · exact canonical_required family hf m h
  · exact canonical_available family hf m h
  · rw [canonical_singleton_card family hf m h,(family_frame_fields family hf).singletonCard,count_bits_card]

#print axioms canonical_required
#print axioms canonical_excluded
#print axioms canonical_choice_domain
#print axioms mem_singleton_points
#print axioms canonical_singleton_card
#print axioms canonical_multiplicity
end
end TanukiP62.RawSyndromeCover
