import sl3_F_2.semisimple_minimal12_point_seven_eight_obstruction18.BaseDomainData

namespace Sl3Rank.Sl3.Sem12SevenEightBaseDomains
open Matrix Finset Bits Sem12ProfileCounts Sem12SevenEightProfiles Sem12SevenEightPointDomains
set_option maxHeartbeats 60000000
set_option maxRecDepth 200000

theorem actual_radical_basis_block00 : ∀ j : Fin 4,
    tau.contract1 (canonicalPoint 1)*ᵥvec 8 (actualRadicalBasis 0 j)=0 := by
  decide +kernel

theorem actual_radical_basis_block01 : ∀ j : Fin 4,
    tau.contract1 (canonicalPoint 2)*ᵥvec 8 (actualRadicalBasis 1 j)=0 := by
  decide +kernel

theorem actual_radical_basis_block02 : ∀ j : Fin 4,
    tau.contract1 (canonicalPoint 3)*ᵥvec 8 (actualRadicalBasis 2 j)=0 := by
  decide +kernel

theorem actual_radical_basis_block03 : ∀ j : Fin 4,
    tau.contract1 (canonicalPoint 4)*ᵥvec 8 (actualRadicalBasis 3 j)=0 := by
  decide +kernel

theorem actual_radical_basis_block04 : ∀ j : Fin 4,
    tau.contract1 (canonicalPoint 5)*ᵥvec 8 (actualRadicalBasis 4 j)=0 := by
  decide +kernel

theorem actual_radical_basis_block05 : ∀ j : Fin 4,
    tau.contract1 (canonicalPoint 6)*ᵥvec 8 (actualRadicalBasis 5 j)=0 := by
  decide +kernel

theorem actual_radical_basis_block06 : ∀ j : Fin 4,
    tau.contract1 (canonicalPoint 7)*ᵥvec 8 (actualRadicalBasis 6 j)=0 := by
  decide +kernel

theorem actual_radical_basis_block07 : ∀ j : Fin 4,
    tau.contract1 (canonicalPoint 8)*ᵥvec 8 (actualRadicalBasis 7 j)=0 := by
  decide +kernel

theorem actual_radical_basis_block08 : ∀ j : Fin 4,
    tau.contract1 (canonicalPoint 9)*ᵥvec 8 (actualRadicalBasis 8 j)=0 := by
  decide +kernel

theorem actual_radical_basis_block09 : ∀ j : Fin 4,
    tau.contract1 (canonicalPoint 10)*ᵥvec 8 (actualRadicalBasis 9 j)=0 := by
  decide +kernel

theorem actual_radical_basis_block10 : ∀ j : Fin 4,
    tau.contract1 (canonicalPoint 11)*ᵥvec 8 (actualRadicalBasis 10 j)=0 := by
  decide +kernel

theorem actual_radical_basis_block11 : ∀ j : Fin 4,
    tau.contract1 (canonicalPoint 12)*ᵥvec 8 (actualRadicalBasis 11 j)=0 := by
  decide +kernel

theorem actual_radical_basis_block12 : ∀ j : Fin 4,
    tau.contract1 (canonicalPoint 13)*ᵥvec 8 (actualRadicalBasis 12 j)=0 := by
  decide +kernel

theorem actual_radical_basis_block13 : ∀ j : Fin 4,
    tau.contract1 (canonicalPoint 14)*ᵥvec 8 (actualRadicalBasis 13 j)=0 := by
  decide +kernel

theorem actual_radical_basis_block14 : ∀ j : Fin 4,
    tau.contract1 (canonicalPoint 15)*ᵥvec 8 (actualRadicalBasis 14 j)=0 := by
  decide +kernel

theorem actual_radical_basis_valid (u : Fin 15) (j : Fin 4) :
    tau.contract1 (canonicalPoint (u.val+1))*ᵥvec 8 (actualRadicalBasis u j)=0 := by
  fin_cases u
  · exact actual_radical_basis_block00 j
  · exact actual_radical_basis_block01 j
  · exact actual_radical_basis_block02 j
  · exact actual_radical_basis_block03 j
  · exact actual_radical_basis_block04 j
  · exact actual_radical_basis_block05 j
  · exact actual_radical_basis_block06 j
  · exact actual_radical_basis_block07 j
  · exact actual_radical_basis_block08 j
  · exact actual_radical_basis_block09 j
  · exact actual_radical_basis_block10 j
  · exact actual_radical_basis_block11 j
  · exact actual_radical_basis_block12 j
  · exact actual_radical_basis_block13 j
  · exact actual_radical_basis_block14 j

def boundedDomainId (block : ℕ) (j : Fin 10) : Fin 150 :=
  ⟨(10*block+j.val)%150,by omega⟩

theorem full_domain_factorization_block00 : ∀ j : Fin 10,
    (1 : Matrix (Fin 8) (Fin 8) F2)=
      domainB (boundedDomainId 0 j)*domainL (boundedDomainId 0 j)+
      domainR (boundedDomainId 0 j)*domainC (boundedDomainId 0 j) := by
  decide +kernel

theorem full_domain_factorization_block01 : ∀ j : Fin 10,
    (1 : Matrix (Fin 8) (Fin 8) F2)=
      domainB (boundedDomainId 1 j)*domainL (boundedDomainId 1 j)+
      domainR (boundedDomainId 1 j)*domainC (boundedDomainId 1 j) := by
  decide +kernel

theorem full_domain_factorization_block02 : ∀ j : Fin 10,
    (1 : Matrix (Fin 8) (Fin 8) F2)=
      domainB (boundedDomainId 2 j)*domainL (boundedDomainId 2 j)+
      domainR (boundedDomainId 2 j)*domainC (boundedDomainId 2 j) := by
  decide +kernel

theorem full_domain_factorization_block03 : ∀ j : Fin 10,
    (1 : Matrix (Fin 8) (Fin 8) F2)=
      domainB (boundedDomainId 3 j)*domainL (boundedDomainId 3 j)+
      domainR (boundedDomainId 3 j)*domainC (boundedDomainId 3 j) := by
  decide +kernel

theorem full_domain_factorization_block04 : ∀ j : Fin 10,
    (1 : Matrix (Fin 8) (Fin 8) F2)=
      domainB (boundedDomainId 4 j)*domainL (boundedDomainId 4 j)+
      domainR (boundedDomainId 4 j)*domainC (boundedDomainId 4 j) := by
  decide +kernel

theorem full_domain_factorization_block05 : ∀ j : Fin 10,
    (1 : Matrix (Fin 8) (Fin 8) F2)=
      domainB (boundedDomainId 5 j)*domainL (boundedDomainId 5 j)+
      domainR (boundedDomainId 5 j)*domainC (boundedDomainId 5 j) := by
  decide +kernel

theorem full_domain_factorization_block06 : ∀ j : Fin 10,
    (1 : Matrix (Fin 8) (Fin 8) F2)=
      domainB (boundedDomainId 6 j)*domainL (boundedDomainId 6 j)+
      domainR (boundedDomainId 6 j)*domainC (boundedDomainId 6 j) := by
  decide +kernel

theorem full_domain_factorization_block07 : ∀ j : Fin 10,
    (1 : Matrix (Fin 8) (Fin 8) F2)=
      domainB (boundedDomainId 7 j)*domainL (boundedDomainId 7 j)+
      domainR (boundedDomainId 7 j)*domainC (boundedDomainId 7 j) := by
  decide +kernel

theorem full_domain_factorization_block08 : ∀ j : Fin 10,
    (1 : Matrix (Fin 8) (Fin 8) F2)=
      domainB (boundedDomainId 8 j)*domainL (boundedDomainId 8 j)+
      domainR (boundedDomainId 8 j)*domainC (boundedDomainId 8 j) := by
  decide +kernel

theorem full_domain_factorization_block09 : ∀ j : Fin 10,
    (1 : Matrix (Fin 8) (Fin 8) F2)=
      domainB (boundedDomainId 9 j)*domainL (boundedDomainId 9 j)+
      domainR (boundedDomainId 9 j)*domainC (boundedDomainId 9 j) := by
  decide +kernel

theorem full_domain_factorization_block10 : ∀ j : Fin 10,
    (1 : Matrix (Fin 8) (Fin 8) F2)=
      domainB (boundedDomainId 10 j)*domainL (boundedDomainId 10 j)+
      domainR (boundedDomainId 10 j)*domainC (boundedDomainId 10 j) := by
  decide +kernel

theorem full_domain_factorization_block11 : ∀ j : Fin 10,
    (1 : Matrix (Fin 8) (Fin 8) F2)=
      domainB (boundedDomainId 11 j)*domainL (boundedDomainId 11 j)+
      domainR (boundedDomainId 11 j)*domainC (boundedDomainId 11 j) := by
  decide +kernel

theorem full_domain_factorization_block12 : ∀ j : Fin 10,
    (1 : Matrix (Fin 8) (Fin 8) F2)=
      domainB (boundedDomainId 12 j)*domainL (boundedDomainId 12 j)+
      domainR (boundedDomainId 12 j)*domainC (boundedDomainId 12 j) := by
  decide +kernel

theorem full_domain_factorization_block13 : ∀ j : Fin 10,
    (1 : Matrix (Fin 8) (Fin 8) F2)=
      domainB (boundedDomainId 13 j)*domainL (boundedDomainId 13 j)+
      domainR (boundedDomainId 13 j)*domainC (boundedDomainId 13 j) := by
  decide +kernel

theorem full_domain_factorization_block14 : ∀ j : Fin 10,
    (1 : Matrix (Fin 8) (Fin 8) F2)=
      domainB (boundedDomainId 14 j)*domainL (boundedDomainId 14 j)+
      domainR (boundedDomainId 14 j)*domainC (boundedDomainId 14 j) := by
  decide +kernel

theorem all150_full_domain_factorizations (d : Fin 150) :
    (1 : Matrix (Fin 8) (Fin 8) F2)=domainB d*domainL d+domainR d*domainC d := by
  have hall : ∀ (block : Fin 15) (j : Fin 10),
      (1 : Matrix (Fin 8) (Fin 8) F2)=
        domainB (boundedDomainId block.val j)*domainL (boundedDomainId block.val j)+
        domainR (boundedDomainId block.val j)*domainC (boundedDomainId block.val j) := by
    intro block
    fin_cases block
    · exact full_domain_factorization_block00
    · exact full_domain_factorization_block01
    · exact full_domain_factorization_block02
    · exact full_domain_factorization_block03
    · exact full_domain_factorization_block04
    · exact full_domain_factorization_block05
    · exact full_domain_factorization_block06
    · exact full_domain_factorization_block07
    · exact full_domain_factorization_block08
    · exact full_domain_factorization_block09
    · exact full_domain_factorization_block10
    · exact full_domain_factorization_block11
    · exact full_domain_factorization_block12
    · exact full_domain_factorization_block13
    · exact full_domain_factorization_block14
  let block : Fin 15:=⟨d.val/10,by have hd:=d.isLt;omega⟩
  let j : Fin 10:=⟨d.val%10,Nat.mod_lt _ (by decide)⟩
  have hd : boundedDomainId block.val j=d := by
    apply Fin.ext
    change (10*(d.val/10)+d.val%10)%150=d.val
    have he : 10*(d.val/10)+d.val%10=d.val := by omega
    rw [he,Nat.mod_eq_of_lt d.isLt]
  simpa only [hd] using hall block j

end Sl3Rank.Sl3.Sem12SevenEightBaseDomains
#print axioms Sl3Rank.Sl3.Sem12SevenEightBaseDomains.actual_radical_basis_block00
#print axioms Sl3Rank.Sl3.Sem12SevenEightBaseDomains.actual_radical_basis_block01
#print axioms Sl3Rank.Sl3.Sem12SevenEightBaseDomains.actual_radical_basis_block02
#print axioms Sl3Rank.Sl3.Sem12SevenEightBaseDomains.actual_radical_basis_block03
#print axioms Sl3Rank.Sl3.Sem12SevenEightBaseDomains.actual_radical_basis_block04
#print axioms Sl3Rank.Sl3.Sem12SevenEightBaseDomains.actual_radical_basis_block05
#print axioms Sl3Rank.Sl3.Sem12SevenEightBaseDomains.actual_radical_basis_block06
#print axioms Sl3Rank.Sl3.Sem12SevenEightBaseDomains.actual_radical_basis_block07
#print axioms Sl3Rank.Sl3.Sem12SevenEightBaseDomains.actual_radical_basis_block08
#print axioms Sl3Rank.Sl3.Sem12SevenEightBaseDomains.actual_radical_basis_block09
#print axioms Sl3Rank.Sl3.Sem12SevenEightBaseDomains.actual_radical_basis_block10
#print axioms Sl3Rank.Sl3.Sem12SevenEightBaseDomains.actual_radical_basis_block11
#print axioms Sl3Rank.Sl3.Sem12SevenEightBaseDomains.actual_radical_basis_block12
#print axioms Sl3Rank.Sl3.Sem12SevenEightBaseDomains.actual_radical_basis_block13
#print axioms Sl3Rank.Sl3.Sem12SevenEightBaseDomains.actual_radical_basis_block14
#print axioms Sl3Rank.Sl3.Sem12SevenEightBaseDomains.actual_radical_basis_valid
#print axioms Sl3Rank.Sl3.Sem12SevenEightBaseDomains.full_domain_factorization_block00
#print axioms Sl3Rank.Sl3.Sem12SevenEightBaseDomains.full_domain_factorization_block01
#print axioms Sl3Rank.Sl3.Sem12SevenEightBaseDomains.full_domain_factorization_block02
#print axioms Sl3Rank.Sl3.Sem12SevenEightBaseDomains.full_domain_factorization_block03
#print axioms Sl3Rank.Sl3.Sem12SevenEightBaseDomains.full_domain_factorization_block04
#print axioms Sl3Rank.Sl3.Sem12SevenEightBaseDomains.full_domain_factorization_block05
#print axioms Sl3Rank.Sl3.Sem12SevenEightBaseDomains.full_domain_factorization_block06
#print axioms Sl3Rank.Sl3.Sem12SevenEightBaseDomains.full_domain_factorization_block07
#print axioms Sl3Rank.Sl3.Sem12SevenEightBaseDomains.full_domain_factorization_block08
#print axioms Sl3Rank.Sl3.Sem12SevenEightBaseDomains.full_domain_factorization_block09
#print axioms Sl3Rank.Sl3.Sem12SevenEightBaseDomains.full_domain_factorization_block10
#print axioms Sl3Rank.Sl3.Sem12SevenEightBaseDomains.full_domain_factorization_block11
#print axioms Sl3Rank.Sl3.Sem12SevenEightBaseDomains.full_domain_factorization_block12
#print axioms Sl3Rank.Sl3.Sem12SevenEightBaseDomains.full_domain_factorization_block13
#print axioms Sl3Rank.Sl3.Sem12SevenEightBaseDomains.full_domain_factorization_block14
#print axioms Sl3Rank.Sl3.Sem12SevenEightBaseDomains.all150_full_domain_factorizations
