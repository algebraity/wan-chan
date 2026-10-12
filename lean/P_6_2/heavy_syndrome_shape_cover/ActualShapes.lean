import P_6_2.heavy_syndrome_shape_cover.ModelPoints

namespace TanukiP62.HeavyShapeCover
open BooleanField ThirteenSyndrome
noncomputable section
set_option maxHeartbeats 0
set_option linter.constructorNameAsVariable false

/-- Unmarked and marked streams are separately exhaustive. The marked stream
is applied only after the actual triple bound has reduced the heavy count
to four; the global five-class bound is not substituted for that fact. -/
structure AcceptedShapes where
  unmarkedLength : Nat → Nat
  unmarkedGet : (k : Nat) → Fin (unmarkedLength k) → RawHeavyShapeRecord
  unmarked : ∀ k,k≤5 → AcceptedFrame false k (unmarkedLength k) (unmarkedGet k)
  markedLength : Nat → Nat
  markedGet : (k : Nat) → Fin (markedLength k) → RawHeavyShapeRecord
  marked : ∀ k,k≤4 → AcceptedFrame true k (markedLength k) (markedGet k)

theorem actual_shape_cover (a : AcceptedShapes) (m : Model) :
    ∃ f : Nat,f<14 ∧ ∃ T : Syndrome ≃ₗ[F2] Syndrome,
      (heavy m).image T=syndromeSet (familyHeavy f) ∧
      (familyMarked f=false → ∀ p,(positions m p).card≠3) ∧
      (familyMarked f=true → ∃ p,(positions m p).card=3 ∧ T p=decodeNat 1) := by
  classical
  rcases Classical.em (∃ p,(positions m p).card=3) with ht | ht
  · obtain ⟨p,hp⟩ := ht
    have hb := at_most_four_heavy_with_triple m p hp
    have hmem := triple_point_heavy m p hp
    have hpm : encode p ∈ modelPoints m := by
      change encode p ∈ (heavy m).image encode
      exact Finset.mem_image.mpr ⟨p,hmem,rfl⟩
    obtain ⟨f,hf,hm,hk,T,hs,hmark⟩ := frame_shape_transport m true (heavy m).card
      (a.markedLength (heavy m).card) (a.markedGet (heavy m).card)
      (a.marked _ hb) (modelPoints m) (encode p).val (model_points_image m)
      (model_points_nonzero m) (model_points_card m) ⟨encode p,hpm,rfl⟩
    refine ⟨f,hf,T,hs,?_,?_⟩
    · intro hfalse
      rw [hm] at hfalse
      exact Bool.noConfusion hfalse
    · intro _
      refine ⟨p,hp,?_⟩
      have ht := hmark rfl
      change T (decode (encode p))=decodeNat 1 at ht
      rwa [decode_encode] at ht
  · obtain ⟨f,hf,hm,hk,T,hs,hmark⟩ := frame_shape_transport m false (heavy m).card
      (a.unmarkedLength (heavy m).card) (a.unmarkedGet (heavy m).card)
      (a.unmarked _ (at_most_five_heavy m)) (modelPoints m) 0 (model_points_image m)
      (model_points_nonzero m) (model_points_card m) rfl
    refine ⟨f,hf,T,hs,?_,?_⟩
    · intro _ p hp
      exact ht ⟨p,hp⟩
    · intro htrue
      rw [hm] at htrue
      exact Bool.noConfusion htrue

#print axioms actual_shape_cover

def familyRank (i : Nat) : Nat := (#[0,1,2,3,4,3,5,4,4,1,2,3,4,3] : Array Nat)[i]!

theorem family_facts : ∀ f : Fin 14,
    familyRank f.val≤5 ∧
      (∀ p : Point,Nat.testBit (familyHeavy f.val) p.val=true → p.val<2^(familyRank f.val)) ∧
      (∀ j : Fin 5,j.val<familyRank f.val → Nat.testBit (familyHeavy f.val) (2^j.val)=true) := by
  unfold familyRank familyHeavy
  decide +kernel

private theorem coordinate_expansion (z : Syndrome) :
    ∑ i : Fin 5,z i • coordinateUnit i=z := by
  funext j
  simp [Finset.sum_apply,coordinateUnit,Pi.single_apply]

theorem low_decode_span (r p : Nat) (hr : r≤5) (hp : p<2^r) :
    decodeNat p ∈ Submodule.span F2
      (Set.range (fun i : Fin r => coordinateUnit (initialIndex hr i))) := by
  classical
  rw [← coordinate_expansion (decodeNat p)]
  apply Submodule.sum_mem
  intro i _
  by_cases hi : i.val<r
  · apply Submodule.smul_mem
    apply Submodule.subset_span
    refine ⟨⟨i.val,hi⟩,?_⟩
    congr 1
  · have hb : Nat.testBit p i.val=false := Nat.testBit_lt_two_pow
      (hp.trans_le (Nat.pow_le_pow_right (by decide) (by omega)))
    have hz : decodeNat p i=0 := by simp [decodeNat,hb,value]
    rw [hz,zero_smul]
    exact Submodule.zero_mem _

/-- Each finite shape contains its initial coordinate units and lies in
their span. Actual occupied singletons extend that prescribed basis. -/
theorem actual_complement_units (m : Model) (f : Nat) (hf : f<14)
    (hs : heavy m=syndromeSet (familyHeavy f)) :
    ∃ V : Syndrome ≃ₗ[F2] Syndrome,
      (∀ p ∈ heavy m,V p=p) ∧
      (∀ j : Fin 5,familyRank f≤j.val →
        (positions (rebase m V) (coordinateUnit j)).card=1) := by
  classical
  obtain ⟨hr,hbound,hunits⟩ := family_facts ⟨f,hf⟩
  apply normalize_complement_units m (familyRank f) hr
  · intro i
    have hi : (initialIndex hr i).val<familyRank f := i.isLt
    have hmem : coordinateUnit (initialIndex hr i) ∈ heavy m := by
      rw [hs]
      have hb := hunits (initialIndex hr i) hi
      have hdecode := decode_basis (initialIndex hr i)
      change decodeNat (2^(initialIndex hr i).val)=coordinateUnit (initialIndex hr i) at hdecode
      rw [← hdecode]
      let p : Point := ⟨2^(initialIndex hr i).val,
        Nat.pow_lt_pow_right (by decide) (initialIndex hr i).isLt⟩
      exact (decoded_mem _ p).mpr hb
    exact ((mem_heavy m _).mp hmem).1
  · intro x hx
    change x ∈ heavy m at hx
    rw [hs,syndrome_mem_encode] at hx
    have hb := hbound (encode x) hx
    rw [← decode_encode x]
    exact low_decode_span _ _ hr hb

#print axioms actual_shape_cover
#print axioms family_facts
#print axioms low_decode_span
#print axioms actual_complement_units
end
end TanukiP62.HeavyShapeCover
