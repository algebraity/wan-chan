import sl3_F_2.semisimple_minimal12_point_seven_eight_obstruction18.LineViablePairDefs

namespace Sl3Rank.Sl3.Sem12SevenEightLineModes
open Matrix Finset Bits

/-- Every compatible viable original side-mode pair has one checked old
full certificate; all metadata equalities keep the same side labels. -/
theorem compatible_viable_pair_verified_of_finite_inputs
    (haddress : ∀ n,ViableSideAddressCheck n)
    (hdispatch : ∀ k a c,ViablePairDispatchCheck k a c)
    (happs : ∀ i,VerifiedLineApplication i) (k : Fin 15) (na nc : Fin 5670)
    (hka : modeCase na=k) (hkc : modeCase nc=k)
    (hsa : modeSide na=true) (hsc : modeSide nc=false)
    (ha : modeKind na=2) (hc : modeKind nc=2)
    (hp : ∀ j,OriginalCodePairAt k j (modeCode na j) (modeCode nc j)) :
    ∃ cert : Sem12SevenEightSlots.LiteralFamily.Certificate,
      FullLineMetadataMatches k na nc cert.metadata := by
  obtain ⟨hpa,hta⟩:=haddress na ha
  obtain ⟨hpc,htc⟩:=haddress nc hc
  rw [hka,hsa] at hta
  rw [hkc,hsc] at htc
  let a : Fin 13:=⟨viablePosition na,hpa⟩
  let c : Fin 13:=⟨viablePosition nc,hpc⟩
  have hea : (⟨viableSideAddress k true a.val%5670,by omega⟩ : Fin 5670)=na := by
    apply Fin.ext
    change viableSideAddress k true (viablePosition na)%5670=na.val
    rw [hta,Nat.mod_eq_of_lt na.isLt]
  have hec : (⟨viableSideAddress k false c.val%5670,by omega⟩ : Fin 5670)=nc := by
    apply Fin.ext
    change viableSideAddress k false (viablePosition nc)%5670=nc.val
    rw [htc,Nat.mod_eq_of_lt nc.isLt]
  have hva : viableSideAddress k true a.val<5670 := by
    change viableSideAddress k true (viablePosition na)<5670
    rw [hta]
    exact na.isLt
  have hvc : viableSideAddress k false c.val<5670 := by
    change viableSideAddress k false (viablePosition nc)<5670
    rw [htc]
    exact nc.isLt
  have hpcodes : ∀ j,OriginalCodePairAt k j
      (modeCode ⟨viableSideAddress k true a.val%5670,by omega⟩ j)
      (modeCode ⟨viableSideAddress k false c.val%5670,by omega⟩ j) := by
    simpa only [hea,hec] using hp
  obtain ⟨_,hik,hia,hic⟩:=hdispatch k a c hva hvc hpcodes
  obtain ⟨cert,hmatch⟩:=happs ⟨pairDispatchIndex k a c%266,by omega⟩
  refine ⟨cert,?_⟩
  simpa only [hik,hia,hic,hea,hec] using hmatch


end Sl3Rank.Sl3.Sem12SevenEightLineModes
#print axioms Sl3Rank.Sl3.Sem12SevenEightLineModes.compatible_viable_pair_verified_of_finite_inputs
