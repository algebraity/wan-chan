"""Bounded proof declarations for the unchanged full base-domain data."""
import hashlib
from pathlib import Path
import generate_sem12_base_domain_extraction_lean as old

OLD_SHA='fddc884f675fc75ab848361bfe87cd1ad792fb70f31de563c2988c1bfa8275f3'
NAME=old.NAME
ROOT=old.ROOT

def export():
 assert hashlib.sha256(Path(old.__file__).read_bytes()).hexdigest()==OLD_SHA
 files,metadata=old.export()
 assert hashlib.sha256(files['BaseDomainData.lean'].encode()).hexdigest()=='3d68cb9b73cbb91cea1e7325dc27d1e9ee8fd8ad3740c05338f1e298e51f3a1f'
 text=f'''import sl3_F_2.{NAME}.BaseDomainData

namespace Sl3Rank.Sl3.Sem12SevenEightBaseDomains
open Matrix Finset Bits Sem12ProfileCounts Sem12SevenEightProfiles Sem12SevenEightPointDomains
set_option maxHeartbeats 60000000
set_option maxRecDepth 200000

'''
 for u in range(15):
  text+=f'''theorem actual_radical_basis_block{u:02d} : ∀ j : Fin 4,
    tau.contract1 (canonicalPoint {u+1})*ᵥvec 8 (actualRadicalBasis {u} j)=0 := by
  decide +kernel

'''
 text+='''theorem actual_radical_basis_valid (u : Fin 15) (j : Fin 4) :
    tau.contract1 (canonicalPoint (u.val+1))*ᵥvec 8 (actualRadicalBasis u j)=0 := by
  fin_cases u
'''
 for u in range(15):text+=f'  · exact actual_radical_basis_block{u:02d} j\n'
 text+='''
def boundedDomainId (block : ℕ) (j : Fin 10) : Fin 150 :=
  ⟨(10*block+j.val)%150,by omega⟩

'''
 for b in range(15):
  text+=f'''theorem full_domain_factorization_block{b:02d} : ∀ j : Fin 10,
    (1 : Matrix (Fin 8) (Fin 8) F2)=
      domainB (boundedDomainId {b} j)*domainL (boundedDomainId {b} j)+
      domainR (boundedDomainId {b} j)*domainC (boundedDomainId {b} j) := by
  decide +kernel

'''
 text+='''theorem all150_full_domain_factorizations (d : Fin 150) :
    (1 : Matrix (Fin 8) (Fin 8) F2)=domainB d*domainL d+domainR d*domainC d := by
  have hall : ∀ (block : Fin 15) (j : Fin 10),
      (1 : Matrix (Fin 8) (Fin 8) F2)=
        domainB (boundedDomainId block.val j)*domainL (boundedDomainId block.val j)+
        domainR (boundedDomainId block.val j)*domainC (boundedDomainId block.val j) := by
    intro block
    fin_cases block
'''
 for b in range(15):text+=f'    · exact full_domain_factorization_block{b:02d}\n'
 text+='''  let block : Fin 15:=⟨d.val/10,by have hd:=d.isLt;omega⟩
  let j : Fin 10:=⟨d.val%10,Nat.mod_lt _ (by decide)⟩
  have hd : boundedDomainId block.val j=d := by
    apply Fin.ext
    change (10*(d.val/10)+d.val%10)%150=d.val
    have he : 10*(d.val/10)+d.val%10=d.val := by omega
    rw [he,Nat.mod_eq_of_lt d.isLt]
  simpa only [hd] using hall block j

end Sl3Rank.Sl3.Sem12SevenEightBaseDomains
'''
 names=[f'actual_radical_basis_block{u:02d}'for u in range(15)]+['actual_radical_basis_valid']+[f'full_domain_factorization_block{b:02d}'for b in range(15)]+['all150_full_domain_factorizations']
 for name in names:text+='#print axioms Sl3Rank.Sl3.Sem12SevenEightBaseDomains.'+name+'\n'
 files['BaseDomainChecks.lean']=text
 return files,metadata
