"""Export forced-zero necessary minor consequences in the original300-vector.

Every affine free coordinate remains an actual original slot-product coordinate.
Each new equation is forced by checked ordinary minors and appended to the same
original coefficient system. No complete affine parameterization is assumed.
"""
import argparse,hashlib,importlib.util,json
from itertools import combinations
from pathlib import Path
ROOT=Path(__file__).resolve().parents[2]
BASE='semisimple_minimal12_point6_minor_obstruction18'
SOURCE=ROOT/'proofs/sl3_F_2'/BASE/'proof.py'
SOURCE_SHA='5dee5b74e214d19b9373fd0bfc6328f33ea51ec550fd07e1b697109f3f6cd983'


def export(case=(24,0,5)):
 assert hashlib.sha256(SOURCE.read_bytes()).hexdigest()==SOURCE_SHA
 spec=importlib.util.spec_from_file_location('frozen_forced_zero',SOURCE)
 proof=importlib.util.module_from_spec(spec);spec.loader.exec_module(proof)
 cs=[]
 for path in sorted(SOURCE.parent.glob('certificates_shard*.json')):cs+=json.loads(path.read_text())['cases']
 cert=next(c for c in cs if tuple(c['case'])==tuple(case))
 assert cert['leaf']=='ACTIVE_LINE_ZERO'and not cert['diagonal_all_six']and cert['rounds']
 proof.check_certificate(cert)
 profiles,bases,_,_=proof.layout(*case)
 initial=proof.coefficient_system(*case,False);rows=list(initial)
 (values,free_at),bad=proof.affine(rows,300);assert bad is None and free_at==cert['initial_free']
 pairs=list(combinations(range(5),2));stages=[]
 def make_stage(hint,target):
  hint=list(proof.bits(proof.decode_hint(hint)));labels=[];coords=[]
  for index in hint:
   t=index//100;i,j=pairs[(index%100)//10];k,l=pairs[index%10]
   labels.append((t,i,j,k,l));coords.append([25*t+5*a+b for a,b in [(i,k),(i,l),(j,k),(j,l)]])
  used=sorted(set(proof.bits(target>>1))|{v for cc in coords for p in cc for v in proof.bits(values[p]>>1)})
  compact_at=[free_at[v]for v in used]
  forms={p:(values[p]&1)|sum(((values[p]>>(v+1))&1)<<(i+1)for i,v in enumerate(used))for cc in coords for p in cc}
  target_form=(target&1)|sum(((target>>(v+1))&1)<<(i+1)for i,v in enumerate(used))
  target_row=sum(1<<free_at[v]for v in proof.bits(target>>1));target_rhs=target&1
  assert len(set(compact_at))==len(compact_at)and all(0<=v<300 for v in compact_at)
  piv={}
  for index,row in enumerate(rows):
   witness=1<<index
   while row:
    lead=row.bit_length()-1
    if lead in piv:
     old,old_w=piv[lead];row^=old;witness^=old_w
    else:piv[lead]=(row,witness);break
  refs={}
  for p,form in forms.items():
   scatter=sum(1<<compact_at[v]for v in proof.bits(form>>1))
   required=(1<<p)^scatter^((form&1)<<300);residual=required;witness=0
   while residual:
    old,old_w=piv[residual.bit_length()-1];residual^=old;witness^=old_w
   refs[p]=list(proof.bits(witness));assert proof.xor(rows[j]for j in refs[p])==required
  mixed={(i,j):len(used)+1+t for t,(i,j)in enumerate(combinations(range(1,len(used)+1),2))}
  poly=proof.xor(proof.product_poly(forms[cc[0]],forms[cc[3]],mixed)^proof.product_poly(forms[cc[1]],forms[cc[2]],mixed)for cc in coords)
  assert poly==target_form
  stages.append(dict(free_at=compact_at,forms=forms,refs=refs,labels=labels,coords=coords,
   target_row=target_row,target_rhs=target_rhs,target_form=target_form))
  rows.append(target_row|(target_rhs<<300))
 for rd in cert['rounds']:
  assert rd['parameter_count']==len(free_at)
  assert 'constant_one_hint'not in rd
  if True:
   for consequence in rd['linear_consequences']:make_stage(consequence['hint'],int(consequence['linear'],16))
   eq=[(int(c['linear'],16)>>1)|((int(c['linear'],16)&1)<<len(free_at))for c in rd['linear_consequences']]
   (subs,newfree),bad=proof.affine(eq,len(free_at));assert bad is None and newfree==rd['remaining_free']
   values=[proof.compose(v,subs)for v in values];free_at=[free_at[j]for j in newfree]
 assert proof.zero_side(values,case[0])==cert['zero_side']
 piv={}
 for index,row in enumerate(rows):
  witness=1<<index
  while row:
   lead=row.bit_length()-1
   if lead in piv:
    old,old_w=piv[lead];row^=old;witness^=old_w
   else:piv[lead]=(row,witness);break
 final_readouts=[]
 for t,profile in enumerate(profiles):
  these=[]
  for j in range(5):
   if profile&4:
    p=25*t+(5*j+4 if cert['zero_side']=='C'else 20+j)
    assert values[p]==0
    row=1<<p;witness=0
    while row:
     old,old_w=piv[row.bit_length()-1];row^=old;witness^=old_w
    refs=list(proof.bits(witness))
    assert proof.xor(rows[i]for i in refs)==1<<p
    these.append(refs)
   else:these.append([])
  final_readouts.append(these)
 arr=lambda xs:'!['+','.join(map(str,xs))+']';lst=lambda xs:'['+','.join(map(str,xs))+']'
 label='_'.join(map(str,case));leaf='forcedZero_'+label
 text=f'''import sl3_F_2.{BASE}.ForcedZeroChains
import sl3_F_2.{BASE}.CanonicalTarget

namespace Sl3Rank.Sl3.Sem12SlotMinors
open Matrix Finset Bits BinaryMinor CodeTightDomains
set_option maxHeartbeats 1200000000
set_option maxRecDepth 200000

'''
 names=[]
 for i,s in enumerate(stages):
  name=leaf+'_stage'+str(i);names.append(name)
  ats=arr(s['free_at'])if s['free_at']else'Fin.elim0'
  readouts=arr(arr('⟨'+str(1<<p)+','+str(s['forms'][p])+','+lst(s['refs'][p])+'⟩'for p in cc)for cc in s['coords'])
  labs=arr('⟨'+','.join(map(str,q))+'⟩'for q in s['labels'])
  text+=f'''def {name} : OriginalLabeledStep :=
  {{ step := {{
      free := {len(s['free_at'])}
      freeAt := {ats}
      count := {len(s['labels'])}
      readouts := {readouts}
      targetRow := {s['target_row']}
      targetRhs := {s['target_rhs']}
      targetForm := {s['target_form']} }}
    labels := {labs} }}

'''
 left=arr(arr(u)for u,v in bases);right=arr(arr(v)for u,v in bases)
 readouts=arr(arr(lst(refs)for refs in these)for these in final_readouts)
 transpose='true'if cert['zero_side']=='C'else'false'
 text+=f'''def {leaf}_stages : List OriginalLabeledStep := {lst(names)}

def {leaf} : OriginalForcedZeroChainTarget :=
  {{ profiles := {arr(profiles)},left := {left},right := {right},target := canonicalTargetCode,
    count := {len(stages)},stages := fun i => {leaf}_stages.getD i {names[-1]},
    transpose := {transpose},readouts := {readouts} }}

theorem {leaf}_good : {leaf}.good := by decide +kernel

theorem {leaf}_ordinary_impossible (af cf : Fin 12 → Fin 8 → F2)
    (hT : ∀ h i k,∑ t,vec 4 ({leaf}.profiles t) h*(af t i*cf t k)=
      restrictionTarget canonicalW h i k)
    (hA : ∀ t,af t∈Submodule.span F2 (Set.range fun j : Fin 5 => vec 8 ({leaf}.left t j)))
    (hC : ∀ t,cf t∈Submodule.span F2 (Set.range fun j : Fin 5 => vec 8 ({leaf}.right t j)))
    (hNonzero : ∀ t,af t≠0 ∧ cf t≠0)
    (hNA : ∀ t∈{leaf}.active,∀ j : Fin 5,j≠4 → ∀ z∈radical tau (vec 8 64),
      vec 8 ({leaf}.left t j) ⬝ᵥ z=0)
    (hNC : ∀ t∈{leaf}.active,∀ j : Fin 5,j≠4 → ∀ z∈radical tau (vec 8 64),
      vec 8 ({leaf}.right t j) ⬝ᵥ z=0)
    (hPositive : if {leaf}.transpose=true then ∃ t∈{leaf}.active,∃ z∈radical tau (vec 8 64),cf t ⬝ᵥ z≠0
      else ∃ t∈{leaf}.active,∃ z∈radical tau (vec 8 64),af t ⬝ᵥ z≠0) : False := by
  apply {leaf}.ordinary_impossible (W := radical tau (vec 8 64)) {leaf}_good af cf
  · intro h i k
    change _=literalTarget256 canonicalTargetCode h i k
    rw [← canonical_target_eq]
    exact hT h i k
  · exact hA
  · exact hC
  · exact hNonzero
  · exact hNA
  · exact hNC
  · exact hPositive

end Sl3Rank.Sl3.Sem12SlotMinors
#print axioms Sl3Rank.Sl3.Sem12SlotMinors.{leaf}_good
#print axioms Sl3Rank.Sl3.Sem12SlotMinors.{leaf}_ordinary_impossible
'''
 assert hashlib.sha256(SOURCE.read_bytes()).hexdigest()==SOURCE_SHA
 return {'ForcedZero'+label+'.lean':text}

if __name__=='__main__':
 ap=argparse.ArgumentParser();ap.add_argument('--output',type=Path,required=True)
 ap.add_argument('--case',default='24,0,5');args=ap.parse_args();args.output.mkdir(parents=True,exist_ok=True)
 for name,body in export(tuple(map(int,args.case.split(',')))).items():(args.output/name).write_text(body)
