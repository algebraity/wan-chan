import P_6_2.heavy_syndrome_shape_cover.Checks
import P_6_2.thirteen_syndrome_normalization.ShapeRestrictions

namespace TanukiP62.HeavyShapeCover
open BooleanField ThirteenSyndrome OutputGraphBranchCover.BitMasks OutputGraphBranchCover.MaskSets
noncomputable section
set_option maxHeartbeats 0
set_option linter.constructorNameAsVariable false

theorem columns_check_sound (c : Array Nat) (h : columnsCheck c=true) :
    c.size=5 ∧ ∀ i : Fin 5,c[i.val]!<32 := by
  have hh : c.size=5 ∧ ∀ v ∈ c.toList,v<32 := by
    simpa only [columnsCheck,Bool.and_eq_true,beq_iff_eq,List.all_eq_true,decide_eq_true_eq] using h
  refine ⟨hh.1,?_⟩
  intro i
  have hi : i.val<c.size := by rw [hh.1];exact i.isLt
  have hm : c[i.val]! ∈ c.toList := by
    rw [getElem!_pos c i.val hi]
    exact Array.getElem_mem_toList hi
  exact hh.2 _ hm

theorem imageWord_mem (columns : Array Nat) (w u : Nat) :
    Nat.testBit (imageWord columns w) u=true ↔
      ∃ p : Point,Nat.testBit w p.val=true ∧ rawAction columns p.val=u := by
  change mem (childMask ((pointList w).map (rawAction columns))) u ↔ _
  rw [child_mem]
  simp only [List.mem_map,pointList,List.mem_filter,List.mem_range]
  constructor
  · rintro ⟨p,⟨hp,hw⟩,he⟩
    exact ⟨⟨p,hp⟩,hw,he⟩
  · rintro ⟨p,hp,he⟩
    exact ⟨p.val,⟨p.isLt,hp⟩,he⟩

theorem syndrome_mem_encode (w : Nat) (x : Syndrome) :
    x ∈ syndromeSet w ↔ Nat.testBit w (encode x).val=true := by
  rw [← decode_encode x,decoded_mem]
  rw [encode_decode]

/-- A checked actual bitset image is exactly the image under the constructed
finite-field equivalence, including every member and its multiplicity role. -/
theorem actual_image (columns inverse : Array Nat)
    (hl : inverseCheck columns inverse=true) (hr : inverseCheck inverse columns=true)
    (hc : ∀ i : Fin 5,columns[i.val]!<32) (source target : Nat)
    (him : imageWord columns source=target) :
    (syndromeSet source).image (linearEquiv columns inverse hl hr)=syndromeSet target := by
  classical
  let T := linearEquiv columns inverse hl hr
  ext y
  rw [Finset.mem_image,syndrome_mem_encode]
  constructor
  · rintro ⟨x,hx,rfl⟩
    have hxword := (syndrome_mem_encode source x).mp hx
    have henc : encode (T x)=wordAction columns hc (encode x) := by
      apply (show Function.Injective decode from pointEquiv.injective)
      rw [decode_encode,action_word,decode_encode]
      rfl
    change Nat.testBit target (encode (T x)).val=true
    rw [henc,← him]
    exact (imageWord_mem columns source _).mpr ⟨encode x,hxword,rfl⟩
  · intro hy
    rw [← him] at hy
    obtain ⟨p,hp,he⟩ := (imageWord_mem columns source _).mp hy
    refine ⟨decode p,(decoded_mem source p).mpr hp,?_⟩
    have hword : wordAction columns hc p=encode y := Fin.ext he
    change action columns (decode p)=y
    rw [← action_word columns hc p,hword,decode_encode]

theorem violation_check_false (m : Model) (r : RawHeavyShapeRecord)
    (he : syndromeSet r.heavyWord=heavy m) (h : violationCheck r=true) : False := by
  have hb : r.violationX<32 ∧ r.violationY<32 ∧ r.violationX≠r.violationY ∧
      Nat.testBit r.heavyWord r.violationX=true ∧ Nat.testBit r.heavyWord r.violationY=true ∧
      Nat.testBit r.heavyWord (r.violationX ^^^ r.violationY)=true := by
    simpa only [violationCheck,Bool.and_eq_true,decide_eq_true_eq,and_assoc] using h
  let p : Point := ⟨r.violationX,hb.1⟩
  let q : Point := ⟨r.violationY,hb.2.1⟩
  have hp : decode p ∈ heavy m := by rw [← he];exact (decoded_mem _ p).mpr hb.2.2.2.1
  have hq : decode q ∈ heavy m := by rw [← he];exact (decoded_mem _ q).mpr hb.2.2.2.2.1
  have hne : decode p≠decode q := by
    intro h
    apply hb.2.2.1
    exact congrArg Fin.val (pointEquiv.injective h)
  apply heavy_sumfree m _ _ hp hq hne
  rw [← decode_xor,← he]
  exact (decoded_mem _ (xor p q)).mpr hb.2.2.2.2.2

/-- All guard fields and actual two-sided inverse checks are extracted from
the Boolean finite predicate before the GL5 witness is used. -/
theorem transport_check_sound (marked : Bool) (k : Nat) (r : RawHeavyShapeRecord)
    (h : transportCheck marked k r=true) :
    r.family<14 ∧ familyMarked r.family=marked ∧ familyCardinality r.family=k ∧
      ∃ T : Syndrome ≃ₗ[F2] Syndrome,
        (syndromeSet r.heavyWord).image T=syndromeSet (familyHeavy r.family) ∧
        (marked=true → T (decodeNat r.mark)=decodeNat 1) := by
  have hb : r.family<14 ∧ familyMarked r.family=marked ∧ familyCardinality r.family=k ∧
      columnsCheck r.columns=true ∧ columnsCheck r.inverse=true ∧
      inverseCheck r.columns r.inverse=true ∧ inverseCheck r.inverse r.columns=true ∧
      imageWord r.columns r.heavyWord=familyHeavy r.family ∧
      (marked=true → rawAction r.columns r.mark=1) := by
    cases hm : marked <;>
      simpa [transportCheck,hm,Bool.and_eq_true,beq_iff_eq,and_assoc] using h
  obtain ⟨hfamily,hmark,hcard,hcols,hinv,hl,hr,himage,htriple⟩ := hb
  refine ⟨hfamily,hmark,hcard,linearEquiv r.columns r.inverse hl hr,?_,?_⟩
  · exact actual_image _ _ hl hr (columns_check_sound _ hcols).2 _ _ himage
  · intro hm
    change action r.columns (decodeNat r.mark)=decodeNat 1
    rw [← action_decodeNat,htriple hm]

#print axioms columns_check_sound
#print axioms actual_image
#print axioms violation_check_false
#print axioms transport_check_sound
end
end TanukiP62.HeavyShapeCover
