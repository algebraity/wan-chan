"""Export the 76 flagged linear targets using their original 256 rows only."""
import argparse,hashlib,importlib.util,json,sys
from pathlib import Path
sys.dont_write_bytecode=True
ROOT=Path(__file__).resolve().parents[2]
NAME='semisimple_minimal12_point6_minor_obstruction18'
SOURCE=ROOT/'proofs/sl3_F_2'/NAME/'proof.py'
SOURCE_SHA='5dee5b74e214d19b9373fd0bfc6328f33ea51ec550fd07e1b697109f3f6cd983'


def sha(p):return hashlib.sha256(p.read_bytes()).hexdigest()


def export(case=(21,1,1)):
    assert sha(SOURCE)==SOURCE_SHA
    spec=importlib.util.spec_from_file_location('frozen_sem12_minor',SOURCE)
    proof=importlib.util.module_from_spec(spec);spec.loader.exec_module(proof)
    certificates=[]
    for p in sorted(SOURCE.parent.glob('certificates_shard*.json')):
        certificates.extend(json.loads(p.read_text())['cases'])
    certificate=next(c for c in certificates if tuple(c['case'])==tuple(case))
    assert certificate['leaf']=='LINEAR_TARGET' and certificate['diagonal_all_six']
    proof.check_certificate(certificate)
    profiles,bases,_,_=proof.layout(*case)
    equations=proof.coefficient_system(*case,False);assert len(equations)==256
    rows=[r&((1<<300)-1)for r in equations];rhs=[r>>300 for r in equations]
    refs=list(proof.bits(proof.decode_hint(certificate['hint'])))
    assert refs and all(j<256 for j in refs), 'No extra common-point row may be used'
    assert all(r in [0,1]for r in rhs)
    assert proof.xor(rows[j]for j in refs)==0 and proof.xor(rhs[j]for j in refs)==1
    target=proof.target256()
    canonical=f'''import sl3_F_2.{NAME}.ActualRestriction
import sl3_F_2.{NAME}.EncodedRows
import Sl3Rank.Finite

namespace Sl3Rank.Sl3.Sem12SlotMinors
open Matrix Finset Bits
set_option maxHeartbeats 12000000
set_option maxRecDepth 100000

def canonicalW : Fin 4 → Fin 8 → F2 := ![vec 8 1,vec 8 4,vec 8 64,vec 8 128]
def canonicalMiddleIndex : Fin 4 → Fin 8 := ![0,2,6,7]
def canonicalTargetCode : ℕ := {target}

theorem canonical_W_single : ∀ h : Fin 4,
    canonicalW h=Pi.single (canonicalMiddleIndex h) 1 := by decide +kernel

theorem canonical_target_table : ∀ h : Fin 4,∀ i k : Fin 8,
    bitF (tauTab i (canonicalMiddleIndex h)) k=
      bitF canonicalTargetCode (64*h.val+8*i.val+k.val) := by decide +kernel

theorem canonical_target_eq : restrictionTarget canonicalW=literalTarget256 canonicalTargetCode := by
  funext h i k
  change tau.form (Pi.single i 1) (canonicalW h) (Pi.single k 1)=_
  rw [canonical_W_single,Tensor3.form_single,tau_eq_tab]
  exact canonical_target_table h i k

end Sl3Rank.Sl3.Sem12SlotMinors
#print axioms Sl3Rank.Sl3.Sem12SlotMinors.canonical_W_single
#print axioms Sl3Rank.Sl3.Sem12SlotMinors.canonical_target_table
#print axioms Sl3Rank.Sl3.Sem12SlotMinors.canonical_target_eq
'''
    fmt=lambda xs:'['+','.join(map(str,xs))+']'
    arr=lambda xs:'!['+','.join(map(str,xs))+']'
    labels='_'.join(map(str,case));leaf='linearLeaf_'+labels
    left='!['+','.join(arr(u)for u,v in bases)+']'
    right='!['+','.join(arr(v)for u,v in bases)+']'
    text=f'''import sl3_F_2.{NAME}.LinearTargets
import sl3_F_2.{NAME}.CanonicalTarget

namespace Sl3Rank.Sl3.Sem12SlotMinors
open Matrix Finset Bits
set_option maxHeartbeats 80000000
set_option maxRecDepth 100000

def {leaf} : LinearTargetLeaf :=
  ⟨{arr(profiles)},
    {left},
    {right},
    canonicalTargetCode,
    {fmt(rows)},
    {fmt(rhs)},
    {fmt(refs)}⟩

theorem {leaf}_good : {leaf}.good := by decide +kernel

theorem {leaf}_ordinary_impossible (af cf : Fin 12 → Fin 8 → F2)
    (hT : ∀ h i k,∑ t,vec 4 ({leaf}.profiles t) h*(af t i*cf t k)=
      restrictionTarget canonicalW h i k)
    (hA : ∀ t,af t∈Submodule.span F2 (Set.range fun j : Fin 5 => vec 8 ({leaf}.left t j)))
    (hC : ∀ t,cf t∈Submodule.span F2 (Set.range fun j : Fin 5 => vec 8 ({leaf}.right t j))) : False := by
  apply {leaf}.ordinary_impossible {leaf}_good af cf
  · intro h i k
    change _=literalTarget256 canonicalTargetCode h i k
    rw [← canonical_target_eq]
    exact hT h i k
  · exact hA
  · exact hC

end Sl3Rank.Sl3.Sem12SlotMinors
#print axioms Sl3Rank.Sl3.Sem12SlotMinors.{leaf}_good
#print axioms Sl3Rank.Sl3.Sem12SlotMinors.{leaf}_ordinary_impossible
'''
    assert sha(SOURCE)==SOURCE_SHA
    return {'CanonicalTarget.lean':canonical,'LinearLeaf'+labels+'.lean':text}


if __name__=='__main__':
    ap=argparse.ArgumentParser();ap.add_argument('--output',type=Path,required=True)
    ap.add_argument('--case',default='21,1,1');args=ap.parse_args();args.output.mkdir(parents=True,exist_ok=True)
    for name,text in export(tuple(map(int,args.case.split(',')))).items():(args.output/name).write_text(text)
