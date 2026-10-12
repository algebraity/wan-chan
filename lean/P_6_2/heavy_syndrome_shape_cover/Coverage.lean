import P_6_2.heavy_syndrome_shape_cover.Soundness
import P_6_2.output_graph_raw_syndrome_cover_verification.Cover
import Mathlib.Order.Fin.Basic

namespace TanukiP62.HeavyShapeCover
open BooleanField ThirteenSyndrome OutputGraphBranchCover.MaskSets
noncomputable section
set_option maxHeartbeats 0
set_option linter.constructorNameAsVariable false

theorem point_list_card (w : Nat) : (pointList w).length=(pointSet w).card := by
  classical
  have he : (pointSet w).image Fin.val=(pointList w).toFinset := by
    ext p
    simp only [Finset.mem_image,mem_pointSet,List.mem_toFinset,pointList,
      List.mem_filter,List.mem_range]
    constructor
    · rintro ⟨q,hq,rfl⟩
      exact ⟨q.isLt,hq⟩
    · rintro ⟨hp,hw⟩
      exact ⟨⟨p,hp⟩,hw,rfl⟩
  have hn : (pointList w).Nodup := List.Nodup.filter _ List.nodup_range
  rw [← List.toFinset_card_of_nodup hn,← he,Finset.card_image_of_injective _ Fin.val_injective]

theorem point_set_injective {a b : Nat} (ha : a<2^32) (hb : b<2^32)
    (he : pointSet a=pointSet b) : a=b := by
  apply Nat.eq_of_testBit_eq
  intro i
  by_cases hi : i<32
  · have h := congrArg (fun s : Finset Point => (⟨i,hi⟩ : Point) ∈ s) he
    simp only [mem_pointSet] at h
    exact Bool.eq_iff_iff.mpr (Eq.to_iff h)
  · have hp : 2^32≤2^i := Nat.pow_le_pow_right (by decide) (by omega)
    rw [Nat.testBit_lt_two_pow (ha.trans_le hp),Nat.testBit_lt_two_pow (hb.trans_le hp)]

def heavySets (k : Nat) : Finset (Finset Point) :=
  ((Finset.univ : Finset Point).erase 0).powersetCard k

def shapeDomain (marked : Bool) (k : Nat) : Finset (Finset Point × Nat) :=
  (heavySets k).biUnion fun s =>
    if marked then s.image (fun p => (s,p.val)) else {(s,0)}

theorem heavy_sets_card (k : Nat) : (heavySets k).card=(31 : Nat).choose k := by
  rw [heavySets,Finset.card_powersetCard]
  have h : ((Finset.univ : Finset Point).erase 0).card=31 := by decide +kernel
  rw [h]

theorem shape_domain_card (marked : Bool) (k : Nat) :
    (shapeDomain marked k).card=((31 : Nat).choose k)*(if marked then k else 1) := by
  classical
  have hd : ∀ s ∈ heavySets k,∀ t ∈ heavySets k,s≠t →
      Disjoint (if marked then s.image (fun p => (s,p.val)) else {(s,0)})
        (if marked then t.image (fun p => (t,p.val)) else {(t,0)}) := by
    intro s hs t ht hne
    apply Finset.disjoint_left.mpr
    intro x hx hy
    cases marked <;> simp only [Bool.false_eq_true,ite_false,Finset.mem_singleton,
      ite_true,Finset.mem_image] at hx hy
    · exact hne (congrArg Prod.fst (hx.symm.trans hy))
    · obtain ⟨p,hp,he⟩ := hx
      obtain ⟨q,hq,hf⟩ := hy
      exact hne (congrArg Prod.fst (he.trans hf.symm))
  unfold shapeDomain
  rw [Finset.card_biUnion hd]
  have hf : ∀ s ∈ heavySets k,
      (if marked then s.image (fun p => (s,p.val)) else {(s,0)}).card=
        (if marked then k else 1) := by
    intro s hs
    have hc : s.card=k := (Finset.mem_powersetCard.mp hs).2
    cases marked
    · simp
    · simp only [ite_true]
      rw [Finset.card_image_of_injective _ (by intro a b h;exact Fin.val_injective (congrArg Prod.snd h)),hc]
  calc
    _ = ∑ _s ∈ heavySets k,(if marked then k else 1) := Finset.sum_congr rfl hf
    _ = (heavySets k).card*(if marked then k else 1) := by simp
    _ = _ := by rw [heavy_sets_card]

theorem domain_check_sound (marked : Bool) (k : Nat) (r : RawHeavyShapeRecord)
    (h : domainCheck marked k r=true) :
    r.heavyWord<2^32 ∧ (pointSet r.heavyWord,r.mark) ∈ shapeDomain marked k := by
  classical
  have hb : r.heavyWord<2^32 ∧ Nat.testBit r.heavyWord 0=false ∧
      (pointList r.heavyWord).length=k ∧
      (if marked then 0<r.mark ∧ r.mark<32 ∧ Nat.testBit r.heavyWord r.mark=true
        else r.mark=0) := by
    cases hm : marked <;>
      simpa [domainCheck,hm,Bool.and_eq_true,beq_iff_eq,and_assoc] using h
  refine ⟨hb.1,?_⟩
  have hs : pointSet r.heavyWord ∈ heavySets k := by
    apply Finset.mem_powersetCard.mpr
    refine ⟨?_,?_⟩
    · intro p hp
      apply Finset.mem_erase.mpr
      refine ⟨?_,Finset.mem_univ _⟩
      intro hz
      subst p
      have hp := (mem_pointSet _ _).mp hp
      change Nat.testBit r.heavyWord 0=true at hp
      rw [hb.2.1] at hp
      contradiction
    · rw [← point_list_card,hb.2.2.1]
  apply Finset.mem_biUnion.mpr
  refine ⟨pointSet r.heavyWord,hs,?_⟩
  cases hm : marked
  · simp only [hm,Bool.false_eq_true,ite_false,Finset.mem_singleton]
    have hz : r.mark=0 := by simpa [hm] using hb.2.2.2
    exact Prod.ext rfl hz
  · simp only [hm,ite_true]
    have hh : 0<r.mark ∧ r.mark<32 ∧ Nat.testBit r.heavyWord r.mark=true := by
      simpa [hm] using hb.2.2.2
    exact Finset.mem_image.mpr ⟨⟨r.mark,hh.2.1⟩,(mem_pointSet _ _).mpr hh.2.2,rfl⟩

/-- The kernel-evaluated rows are consumed through a small generic interface;
no global literal array or unchecked enumeration algorithm is assumed. -/
structure AcceptedFrame (marked : Bool) (k N : Nat) (get : Fin N → RawHeavyShapeRecord) : Prop where
  checked : ∀ i,recordCheck marked k (get i)=true
  strict : StrictMono (fun i => recordKey marked (get i))
  cardinality : N=((31 : Nat).choose k)*(if marked then k else 1)

theorem frame_exhaustive (marked : Bool) (k N : Nat) (get : Fin N → RawHeavyShapeRecord)
    (h : AcceptedFrame marked k N get) :
    ∀ x ∈ shapeDomain marked k,∃ i,(pointSet (get i).heavyWord,(get i).mark)=x := by
  classical
  have hd i : domainCheck marked k (get i)=true := by
    have hh := h.checked i
    simp only [recordCheck,Bool.and_eq_true] at hh
    exact hh.1
  apply RawSyndromeCover.exhaustive_function _ N (fun i => (pointSet (get i).heavyWord,(get i).mark))
  · intro i j he
    have hw : (get i).heavyWord=(get j).heavyWord := point_set_injective
      (domain_check_sound _ _ _ (hd i)).1 (domain_check_sound _ _ _ (hd j)).1 (congrArg Prod.fst he)
    have hm := congrArg Prod.snd he
    change (get i).mark=(get j).mark at hm
    apply h.strict.injective
    simp only [recordKey,hw,hm]
  · intro i
    exact (domain_check_sound _ _ _ (hd i)).2
  · rw [shape_domain_card]
    exact h.cardinality

theorem shape_domain_member (marked : Bool) (k : Nat) (s : Finset Point) (p : Nat)
    (hz : (0 : Point) ∉ s) (hk : s.card=k)
    (hp : if marked then ∃ q ∈ s,q.val=p else p=0) :
    (s,p) ∈ shapeDomain marked k := by
  classical
  apply Finset.mem_biUnion.mpr
  refine ⟨s,Finset.mem_powersetCard.mpr ⟨?_,hk⟩,?_⟩
  · intro q hq
    exact Finset.mem_erase.mpr ⟨fun h => hz (h ▸ hq),Finset.mem_univ q⟩
  · cases hm : marked
    · have h : p=0 := by simpa [hm] using hp
      simp [h]
    · obtain ⟨q,hq,he⟩ := (show ∃ q ∈ s,q.val=p by simpa [hm] using hp)
      exact Finset.mem_image.mpr ⟨q,hq,Prod.ext rfl he⟩

/-- Exhaustiveness plus an actual model excludes every saved line-violation
row and leaves a genuine invertible map to one of the fourteen shapes. -/
theorem frame_shape_transport (m : Model) (marked : Bool) (k N : Nat)
    (get : Fin N → RawHeavyShapeRecord) (h : AcceptedFrame marked k N get)
    (s : Finset Point) (p : Nat) (hs : s.image decode=heavy m)
    (hz : (0 : Point) ∉ s) (hk : s.card=k)
    (hp : if marked then ∃ q ∈ s,q.val=p else p=0) :
    ∃ f : Nat,f<14 ∧ familyMarked f=marked ∧ familyCardinality f=k ∧
      ∃ T : Syndrome ≃ₗ[F2] Syndrome,
        (heavy m).image T=syndromeSet (familyHeavy f) ∧
        (marked=true → T (decodeNat p)=decodeNat 1) := by
  classical
  obtain ⟨i,he⟩ := frame_exhaustive marked k N get h (s,p)
    (shape_domain_member marked k s p hz hk hp)
  have hset : pointSet (get i).heavyWord=s := congrArg Prod.fst he
  have hew : syndromeSet (get i).heavyWord=heavy m := by
    change (pointSet (get i).heavyWord).image decode=heavy m
    rw [hset,hs]
  have hem : (get i).mark=p := congrArg Prod.snd he
  have hw := h.checked i
  simp only [recordCheck,Bool.and_eq_true] at hw
  by_cases hzero : (get i).kind==0
  · have hv : violationCheck (get i)=true := by simpa [hzero] using hw.2
    exact False.elim (violation_check_false m (get i) hew hv)
  · have hc : transportCheck marked k (get i)=true := by
      by_cases hone : (get i).kind==1
      · simpa [hzero,hone] using hw.2
      · simp [hzero,hone] at hw
    obtain ⟨hf,hm,hk,T,ht,hp⟩ := transport_check_sound marked k (get i) hc
    refine ⟨(get i).family,hf,hm,hk,T,?_,?_⟩
    · rwa [hew] at ht
    · rwa [hem] at hp

#print axioms point_list_card
#print axioms point_set_injective
#print axioms shape_domain_card
#print axioms domain_check_sound
#print axioms frame_exhaustive
#print axioms shape_domain_member
#print axioms frame_shape_transport
end
end TanukiP62.HeavyShapeCover
