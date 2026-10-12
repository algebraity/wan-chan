import P_6_2.output_graph_raw_syndrome_cover_verification.Complete
import P_6_2.output_graph_branch_cover_verification.DirectTransportSoundness
import P_6_2.prefix_refined_output_code_obstruction.RepresentativeComplete
import P_6_2.prefix_refined_output_code_obstruction.RepresentativeAddressChecks

namespace TanukiP62.FinalCodeCover
open BooleanField DistinctOutputProfile ThirteenSyndrome HeavyShapeCover RawSyndromeCover
open RawSyndromeCover.CertificateData OutputGraphVerification OutputGraphObstruction OutputCodeObstruction
open OutputGraphBranchCover OutputGraphSymmetry
noncomputable section
set_option maxHeartbeats 0
set_option linter.constructorNameAsVariable false

/-- Every finite or case-weight premise is explicit. In particular a compact
address is never accepted as a substitute for the actual representative code. -/
structure Certificate where
  shapes : AcceptedShapes
  targetCount : Nat → Nat
  target : Nat → Nat → Nat
  rawLength : Nat → Nat
  rawGet : (f : Nat) → Fin (rawLength f) → RawChoiceRecord
  rawAccepted : ∀ f,f<14 → RawSyndromeCover.AcceptedFrame (getRawFrame f)
    (targetCount f) (target f) (rawLength f) (rawGet f)
  mapsAccepted : ∀ f,f<14 → ∀ i,i<(getRawFrame f).coordinateMaps.size →
    coordinateMapCheck (getRawFrame f) (getRawFrame f).coordinateMaps[i]! =true
  offset : Nat → Nat
  forward : Nat → RawDirectTransport
  inverse : Nat → RawDirectTransportInverse
  address : Nat → RawCodeAddress
  directAccepted : ∀ f,f<14 → ∀ i,i<targetCount f →
    directTransportCheck f (offset f+i) (getRawFrame f) (target f i)
      (forward (offset f+i)) (inverse (offset f+i))
      (address (forward (offset f+i)).representative)=true
  representative : Nat → RawRepresentativeCode
  domainInverse : Nat → RawDomainInverse
  representativeAccepted : ∀ j,j<2431 → representativeCheck (representative j) (domainInverse j)=true
  addressBound : ∀ j,j<2431 →
    (address j).familyIndex=(representative j).familyIndex ∧
    (address j).normalizedIndex=(representative j).normalizedIndex ∧
    (address j).singletonWord=(representative j).singletonWord
  representativeAddress : ∀ j,j<2431 → representativeAddressCheck j
    (getRawFrame (representative j).familyIndex) (targetCount (representative j).familyIndex)
    (target (representative j).familyIndex) (representative j)=true
  noTrueGraph : ∀ j,j<2431 → ¬∃ F : Coeff →ₗ[F2] Packed,Necessary
    (fun q => PrefixRefinedCode.naturalWeight (orderedGenerator (representative j) (decodeWord q))) F

theorem complete_code_cover (a : Certificate) (m : Model) :
    ∃ (e : Equiv.Perm (Fin 13)) (G : Coeff →ₗ[F2] Slots),
      (∀ q,slotPermutation e (G q) ∈ m.syndrome.ker) ∧ Function.Injective G ∧
      ¬∃ F : Coeff →ₗ[F2] Packed,Necessary
        (fun q => PrefixRefinedCode.naturalWeight (G (decodeWord q))) F := by
  classical
  obtain ⟨f,hf,n,hcanon,hphi,hker⟩ := canonical_model_exists a.shapes m
  obtain ⟨i,hi,U,histU⟩ := canonical_raw_cover f hf n hcanon (a.targetCount f) (a.target f)
    (a.rawLength f) (a.rawGet f) (a.rawAccepted f hf) (a.mapsAccepted f hf)
  let v := a.offset f+i
  let j := (a.forward v).representative
  let r := a.representative j
  have hdirect := a.directAccepted f hf i hi
  obtain ⟨hj,hiv,hfamily,T,hmass,htriple,himage⟩ := direct_transport_sound f v (getRawFrame f)
    (a.target f i) (a.forward v) (a.inverse v) (a.address j) hdirect
  have hab := a.addressBound j hj
  have hrf : r.familyIndex=f := hab.1.symm.trans hfamily
  have hrw : (a.address j).singletonWord=r.singletonWord := hab.2.2
  rw [hrw] at himage
  let n2 := rebase (rebase n U) T
  have hist : Histogram n2 (getRawFrame f) r.singletonWord := histogram_rebase (rebase n U)
    (getRawFrame f) (a.target f i) r.singletonWord histU T hmass himage
  have hr : representativeCheck r (a.domainInverse j)=true := a.representativeAccepted j hj
  have haddr := representative_address_sound j (getRawFrame r.familyIndex) (a.targetCount r.familyIndex)
    (a.target r.familyIndex) r (a.representativeAddress j hj)
  have hcolumns : r.syndromeColumns=(literalColumns (getRawFrame f) r.singletonWord).toArray := by
    rw [← hrf]
    exact haddr.2.2.2
  have harray : arrayCheck 13 32 r.syndromeColumns=true := by
    have hh := hr
    simp only [representativeCheck,Bool.and_eq_true,and_assoc] at hh
    exact hh.2.2.2.1
  have hsize := (array_check_sound 13 32 r.syndromeColumns harray).1
  rw [hcolumns] at hsize
  have hlen : (literalColumns (getRawFrame f) r.singletonWord).length=13 := by
    simpa only [List.size_toArray] using hsize
  obtain ⟨e,he⟩ := permutation_from_histogram n2 (getRawFrame f) r.singletonWord hlen hist
  have hcols : ∀ k : Fin 13,syndromeMap r (slotUnit k)=
      (LinearEquiv.refl F2 Syndrome) (column n2 (e k)) := by
    intro k
    change BinaryMaps.action 13 5 r.syndromeColumns (BinaryMaps.unit 13 k)=column n2 (e k)
    rw [BinaryMaps.action_basis,hcolumns]
    exact (he k).symm
  have hstruct := representative_structural_sound r (a.domainInverse j) hr
  have hmem := representative_kernel_membership n2 (LinearEquiv.refl F2 Syndrome)
    (syndromeMap r) e hcols (orderedGenerator r) hstruct.2.1
  have hker2 : n2.syndrome.ker=m.syndrome.ker :=
    (rebase_kernel (rebase n U) T).trans ((rebase_kernel n U).trans hker)
  refine ⟨e,orderedGenerator r,?_,hstruct.1,a.noTrueGraph j hj⟩
  intro q
  rw [← hker2]
  exact hmem q

/-- Complete finite acceptance eliminates the ordinary full polynomial
formula bound through the original full labelled model bridge. -/
theorem no_ordinary_bound (a : Certificate) : ¬OutputProfile.OrdinaryBound :=
  no_ordinary_bound_of_complete_code_cover (complete_code_cover a)

#print axioms complete_code_cover
#print axioms no_ordinary_bound
end
end TanukiP62.FinalCodeCover
