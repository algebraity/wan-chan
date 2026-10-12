import P_6_2.prefix_refined_output_code_obstruction.RepresentativeChecks

namespace TanukiP62.OutputCodeObstruction
open BooleanField DistinctOutputProfile ThirteenSyndrome OutputGraphSymmetry OutputGraphObstruction
noncomputable section
set_option maxHeartbeats 0
set_option linter.constructorNameAsVariable false

theorem array_check_sound (n bound : Nat) (a : Array Nat) (h : arrayCheck n bound a=true) :
    a.size=n ∧ ∀ i : Fin n,a[i.val]!<bound := by
  have hh : a.size=n ∧ ∀ v ∈ a.toList,v<bound := by
    simpa only [arrayCheck,Bool.and_eq_true,beq_iff_eq,List.all_eq_true,decide_eq_true_eq] using h
  refine ⟨hh.1,?_⟩
  intro i
  have hi : i.val<a.size := by rw [hh.1];exact i.isLt
  have hm : a[i.val]! ∈ a.toList := by
    rw [getElem!_pos a i.val hi]
    exact Array.getElem_mem_toList hi
  exact hh.2 _ hm

def generator (r : RawRepresentativeCode) : Coeff →ₗ[F2] Slots :=
  BinaryMaps.action 8 13 r.kernelGenerators
def syndromeMap (r : RawRepresentativeCode) : Slots →ₗ[F2] Syndrome :=
  BinaryMaps.action 13 5 r.syndromeColumns
def domainMap (r : RawRepresentativeCode) : Coeff →ₗ[F2] Coeff :=
  BinaryMaps.action 8 8 r.domainBasis

def generatorProjection (r : RawRepresentativeCode) (h : ∀ i : Fin 8,r.kernelMinorRows[i.val]!<13) :
    Slots →ₗ[F2] Coeff where
  toFun z := fun i => z ⟨r.kernelMinorRows[i.val]!,h i⟩
  map_add' _ _ := rfl
  map_smul' _ _ := rfl

theorem generator_minor_sound (r : RawRepresentativeCode) (h : generatorMinorCheck r=true) :
    Function.Injective (generator r) := by
  have hh : arrayCheck 8 13 r.kernelMinorRows=true ∧
      (List.ofFn fun i : Fin 8 => (List.ofFn fun j : Fin 8 =>
        Nat.testBit r.kernelGenerators[j.val]! r.kernelMinorRows[i.val]! == decide (j=i)).all id).all id=true := by
    simpa only [generatorMinorCheck,Bool.and_eq_true] using h
  let P := generatorProjection r (array_check_sound _ _ _ hh.1).2
  have hc : P.comp (generator r)=LinearMap.id := by
    apply BinaryMaps.maps_equal_on_basis
    intro j
    funext i
    have hrow := List.all_eq_true.mp hh.2 _ (List.mem_ofFn.mpr ⟨i,rfl⟩)
    have hentry := List.all_eq_true.mp hrow _ (List.mem_ofFn.mpr ⟨j,rfl⟩)
    have hb : Nat.testBit r.kernelGenerators[j.val]! r.kernelMinorRows[i.val]! = decide (j=i) := beq_iff_eq.mp hentry
    change generator r (BinaryMaps.unit 8 j) ⟨r.kernelMinorRows[i.val]!,_⟩ = BinaryMaps.unit 8 j i
    rw [generator,BinaryMaps.action_basis]
    simp [BinaryMaps.decode,hb,BinaryMaps.unit,value,Pi.single_apply,eq_comm]
  intro q s he
  have hq := congrArg (fun f : Coeff →ₗ[F2] Coeff => f q) hc
  have hs := congrArg (fun f : Coeff →ₗ[F2] Coeff => f s) hc
  change P (generator r q)=q at hq
  change P (generator r s)=s at hs
  exact hq.symm.trans ((congrArg P he).trans hs)

theorem zero_syndrome_sound (r : RawRepresentativeCode) (h : zeroSyndromeCheck r=true) :
    (syndromeMap r).comp (generator r)=0 := by
  apply BinaryMaps.maps_equal_on_basis
  intro i
  have hs := List.all_eq_true.mp h _ (List.mem_ofFn.mpr ⟨i,rfl⟩)
  have hz : BinaryMaps.rawAction 13 r.syndromeColumns r.kernelGenerators[i.val]! = 0 := beq_iff_eq.mp hs
  change BinaryMaps.action 13 5 r.syndromeColumns (BinaryMaps.action 8 13 r.kernelGenerators (BinaryMaps.unit 8 i))=0
  rw [BinaryMaps.action_basis,← BinaryMaps.action_decode,hz]
  funext j
  simp [BinaryMaps.decode,value]

theorem domain_inverse_sound (r : RawRepresentativeCode) (inverse : RawDomainInverse)
    (h : domainInverseCheck r inverse=true) : Function.Injective (domainMap r) := by
  have hh : inverse.caseIndex=r.caseIndex ∧ arrayCheck 8 256 r.domainBasis=true ∧
      arrayCheck 8 256 inverse.columns=true ∧ BinaryMaps.inverseCheck 8 r.domainBasis inverse.columns=true ∧
      BinaryMaps.inverseCheck 8 inverse.columns r.domainBasis=true := by
    simpa only [domainInverseCheck,Bool.and_eq_true,beq_iff_eq,and_assoc] using h
  exact (BinaryMaps.linearEquiv 8 r.domainBasis inverse.columns hh.2.2.2.1 hh.2.2.2.2).injective

theorem word_weight_card (n w : Nat) : wordWeight n w=
    (Finset.univ.filter (fun p : Fin n => Nat.testBit w p.val=true)).card := by
  classical
  let s : Finset (Fin n) := Finset.univ.filter (fun p => Nat.testBit w p.val=true)
  have he : s.image Fin.val=(((List.range n).filter (fun p => Nat.testBit w p)).toFinset) := by
    ext p
    simp only [s,Finset.mem_image,Finset.mem_filter,Finset.mem_univ,true_and,
      List.mem_toFinset,List.mem_filter,List.mem_range]
    constructor
    · rintro ⟨q,hq,rfl⟩
      exact ⟨q.isLt,hq⟩
    · rintro ⟨hp,hw⟩
      exact ⟨⟨p,hp⟩,hw,rfl⟩
  have hn : ((List.range n).filter (fun p => Nat.testBit w p)).Nodup := List.Nodup.filter _ List.nodup_range
  change ((List.range n).filter (fun p => Nat.testBit w p)).length=s.card
  rw [← List.toFinset_card_of_nodup hn,← he,Finset.card_image_of_injective _ Fin.val_injective]

theorem natural_word_weight (w : Nat) :
    PrefixRefinedCode.naturalWeight (BinaryMaps.decode 13 w)=wordWeight 13 w := by
  rw [word_weight_card]
  apply congrArg Finset.card
  ext i
  simp only [PrefixRefinedCode.naturalWeight,Finset.mem_filter,Finset.mem_univ,true_and,BinaryMaps.decode]
  cases h : Nat.testBit w i.val <;> simp [h,value]

theorem ordered_weights_sound (r : RawRepresentativeCode) (h : orderedWeightsCheck r=true)
    (q : Fin 256) : r.orderedWeights[q.val]! =
      PrefixRefinedCode.naturalWeight ((generator r).comp (domainMap r) (decodeWord q)) := by
  have hh : arrayCheck 256 256 r.originalPoints=true ∧ arrayCheck 256 14 r.orderedWeights=true ∧
      (List.ofFn fun q : Fin 256 =>
        (r.originalPoints[q.val]! == BinaryMaps.rawAction 8 r.domainBasis q.val) &&
        (r.orderedWeights[q.val]! == wordWeight 13
          (BinaryMaps.rawAction 8 r.kernelGenerators (BinaryMaps.rawAction 8 r.domainBasis q.val)))).all id=true := by
    simpa only [orderedWeightsCheck,Bool.and_eq_true,and_assoc] using h
  have hi := List.all_eq_true.mp hh.2.2 _ (List.mem_ofFn.mpr ⟨q,rfl⟩)
  dsimp only [id] at hi
  simp only [Bool.and_eq_true,beq_iff_eq] at hi
  rw [hi.2]
  change wordWeight 13 (BinaryMaps.rawAction 8 r.kernelGenerators (BinaryMaps.rawAction 8 r.domainBasis q.val))=
    PrefixRefinedCode.naturalWeight (BinaryMaps.action 8 13 r.kernelGenerators (BinaryMaps.action 8 8 r.domainBasis (BinaryMaps.decode 8 q.val)))
  rw [← BinaryMaps.action_decode,← BinaryMaps.action_decode,natural_word_weight]

#print axioms generator_minor_sound
#print axioms zero_syndrome_sound
#print axioms domain_inverse_sound
#print axioms ordered_weights_sound
end
end TanukiP62.OutputCodeObstruction
