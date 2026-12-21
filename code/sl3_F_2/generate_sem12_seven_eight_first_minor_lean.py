"""Export one physical-minor certificate on the unchanged original588 products."""
from pathlib import Path
from itertools import combinations,product
import hashlib,importlib.util,json
from generate_sem12_seven_eight_first_linear_lean import ROOT,NAME,INPUTS,sha,arr,fullbasis,export as linear_export

ALG=ROOT/'proofs/sl3_F_2'/NAME/'algebra.py'
ALG_SHA='6ab2254198a4355831f8e5360763f2afb557fc3e9d7f331dbe5bb5b7c4fef641'
QPOS=[0,1,2,3,4,5,7]

def bits(x):
 while x:
  b=x&-x;yield b.bit_length()-1;x^=b
def xor(xs):
 r=0
 for x in xs:r^=x
 return r
def lst(xs):return '['+','.join(map(str,xs))+']'
def mul(a,b,n):
 mixed={(i,j):n+1+k for k,(i,j)in enumerate(combinations(range(1,n+1),2))}
 out=(b if a&1 else 0)^(a if b&1 else 0)^((a&b)&1)
 for i in bits(a>>1):
  for j in bits(b>>1):out^=1<<(i+1 if i==j else mixed[min(i,j)+1,max(i,j)+1])
 return out

def export():
 for p,h in INPUTS.items():assert sha(ROOT/p)==h,p
 assert sha(ALG)==ALG_SHA
 spec=importlib.util.spec_from_file_location('seven_eight_frozen_algebra',ALG);L=importlib.util.module_from_spec(spec);spec.loader.exec_module(L)
 _,shared=linear_export();target=shared['actual_target256']
 d=json.loads((ROOT/'proofs/sl3_F_2'/NAME/'data.json').read_text())
 ci,oi,li=2,1,0;c=d['cases'][ci];o=c['orientations'][oi];leaf=o['leaves'][li];cert=leaf['leaf'];assert cert['kind']=='MINOR'
 aa=o['modes'][0][leaf['modes'][0]]['domains'];cc=o['modes'][1][leaf['modes'][1]]['domains']
 first=c['first'];left,right=[[fullbasis(m)for m in ds]for ds in [aa,cc]]
 labels=[];gs=[];source_at=[]
 for t,q in enumerate(first):
  na=len([v for v in left[t]if v]);nc=len([v for v in right[t]if v])
  for j,k in product(range(na),range(nc)):
   a=sum((left[t][j]>>p&1)<<i for i,p in enumerate(QPOS));b=sum((right[t][k]>>p&1)<<i for i,p in enumerate(QPOS));m=L.mat(a,b)
   labels.append([t,m]);gs.append(sum(m<<(49*h)for h in range(4)if q>>h&1));source_at.append(49*t+7*j+k)
 old_target=sum((target>>(64*h+8*QPOS[i]+QPOS[k])&1)<<(49*h+7*i+k)for h in range(4)for i in range(7)for k in range(7))
 eq=L.equations(gs,old_target);sy=cert['affine_system'];assert sy['n']==len(gs)
 sub=L.check_system(eq,sy);es=L.entries(labels,sub);free_at=[source_at[p-1]for p in sy['free']]
 initial=[sum(1<<(49*t+7*j+k)for t in range(12)for j in range(7)for k in range(7)if(first[t]>>h&1)and(left[t][j]>>i&1)and(right[t][k]>>l&1))for h in range(4)for i in range(8)for l in range(8)]
 rhs=[target>>i&1 for i in range(256)];rows=[r|(b<<588)for r,b in zip(initial,rhs)]
 pairs=list(combinations(range(7),2));stages=[]
 def stage(consequence):
  selected=list(bits(consequence['minor_mask']));physical=[];forms=[];masks=[]
  for p in selected:
   t=p//441;i,j=pairs[(p%441)//21];k,l=pairs[p%21]
   physical.append((t,QPOS[i],QPOS[j],QPOS[k],QPOS[l]))
   forms.append([es[t][7*a+b]for a,b in [(i,k),(i,l),(j,k),(j,l)]])
   masks.append([sum(1<<(49*t+7*u+v)for u in range(7)for v in range(7)if(left[t][u]>>QPOS[a]&1)and(right[t][v]>>QPOS[b]&1))for a,b in [(i,k),(i,l),(j,k),(j,l)]])
  target_form=consequence['row'];used=sorted(set(bits(target_form>>1))|{i for fs in forms for f in fs for i in bits(f>>1)})
  compact_at=[free_at[i]for i in used]
  compact=lambda f:(f&1)|sum(((f>>(i+1))&1)<<(j+1)for j,i in enumerate(used))
  forms=[[compact(f)for f in fs]for fs in forms];target_form=compact(target_form)
  assert xor(mul(fs[0],fs[3],len(used))^mul(fs[1],fs[2],len(used))for fs in forms)==target_form
  piv={}
  for i,r in enumerate(rows):
   witness=1<<i
   while r:
    p=r.bit_length()-1
    if p in piv:r^=piv[p][0];witness^=piv[p][1]
    else:piv[p]=(r,witness);break
  refs=[]
  for ms,fs in zip(masks,forms):
   rr=[]
   for mask,f in zip(ms,fs):
    residual=mask^xor(1<<compact_at[i]for i in bits(f>>1))^((f&1)<<588);witness=0
    original=residual
    while residual:
     row,ww=piv[residual.bit_length()-1];residual^=row;witness^=ww
    rs=list(bits(witness));assert xor(rows[i]for i in rs)==original;rr.append(rs)
   refs.append(rr)
  target_row=xor(1<<compact_at[i]for i in bits(target_form>>1));target_rhs=target_form&1
  stages.append(dict(free_at=compact_at,masks=masks,forms=forms,refs=refs,labels=physical,target_row=target_row,target_rhs=target_rhs,target_form=target_form))
  rows.append(target_row|(target_rhs<<588))
 for ri,rd in enumerate(cert['rounds']):
  assert rd['free']==len(free_at)
  ms=L.minors(es,len(free_at))
  for consequence in rd['linear_consequences']:
   assert L.xors(ms,consequence['minor_mask'])==consequence['row'];stage(consequence)
  if any(r['row']==1 for r in rd['linear_consequences']):assert ri==len(cert['rounds'])-1;break
  equations=[r['row']for r in rd['linear_consequences']];ss=rd['substitution'];sb=L.check_system(equations,ss)
  es=[[L.xors(sb,f)for f in e]for e in es];free_at=[free_at[p-1]for p in ss['free']]
 assert stages[-1]['target_row']==0 and stages[-1]['target_rhs']==1
 text=f'''import sl3_F_2.{NAME}.PhysicalMinorChains
import sl3_F_2.{NAME}.FirstLinear

namespace Sl3Rank.Sl3.Sem12SevenEightSlots.FirstMinor
open Matrix Finset Bits BinaryMinor CodeTightDomains
set_option maxHeartbeats 900000000
set_option maxRecDepth 200000

'''
 names=[]
 for i,s in enumerate(stages):
  name='stage'+str(i);names.append(name)
  readouts=arr(arr('⟨'+str(m)+','+str(f)+','+lst(r)+'⟩'for m,f,r in zip(ms,fs,rs))for ms,fs,rs in zip(s['masks'],s['forms'],s['refs']))
  text+=f'''def {name} : OriginalPhysicalLabeledStep where
  step := {{
    free := {len(s['free_at'])}
    freeAt := {arr(s['free_at'])if s['free_at']else'Fin.elim0'}
    count := {len(s['labels'])}
    readouts := {readouts}
    targetRow := {s['target_row']}
    targetRhs := {s['target_rhs']}
    targetForm := {s['target_form']} }}
  labels := {arr('⟨'+','.join(map(str,label))+'⟩'for label in s['labels'])}

'''
 text+=f'''def stages : List OriginalPhysicalLabeledStep := {lst(names)}
def checkedTarget : OriginalPhysicalMinorChainTarget where
  profiles := {arr(first)}
  left := {arr(arr(bs)for bs in left)}
  right := {arr(arr(bs)for bs in right)}
  target := {target}
  prefixCount := {len(stages)-1}
  stages := fun i => stages.getD i {names[-1]}

def literalSourceRows : List ℕ := {lst(initial)}
def literalSourceRhs : List ℕ := {lst(rhs)}
def packedRowAt (n : Fin 256) : ℕ :=
  let z := tensorIndex.symm n
  packedCoefficientRow checkedTarget.profiles checkedTarget.left checkedTarget.right z.1 z.2.1 z.2.2
def rowsBlockMatch (b : Fin 8) : Prop := ∀ j : Fin 32,
  let n : Fin 256 := ⟨32*b.val+j.val,by omega⟩
  literalSourceRows.getD n.val 0=packedRowAt n
instance (b : Fin 8) : Decidable (rowsBlockMatch b) := by unfold rowsBlockMatch;infer_instance
'''
 for b in range(8):text+=f'''theorem checkedRowsBlock{b} : rowsBlockMatch {b} := by decide +kernel
'''
 text+='''theorem rowsBlockMatch_all (b : Fin 8) : rowsBlockMatch b := by
  fin_cases b
'''+''.join('  · exact checkedRowsBlock'+str(b)+'\n'for b in range(8))+'''
theorem literalSourceRows_at (n : Fin 256) : literalSourceRows.getD n.val 0=packedRowAt n := by
  let b : Fin 8 := ⟨n.val/32,by omega⟩
  let j : Fin 32 := ⟨n.val%32,by omega⟩
  have h := rowsBlockMatch_all b j
  have hn : (⟨32*b.val+j.val,by omega⟩ : Fin 256)=n := by
    apply Fin.ext
    dsimp [b,j]
    omega
  change literalSourceRows.getD (⟨32*b.val+j.val,by omega⟩ : Fin 256).val 0=
    packedRowAt ⟨32*b.val+j.val,by omega⟩ at h
  rw [hn] at h
  exact h
theorem literalSourceRows_eq : literalSourceRows=
    packedSourceRows checkedTarget.profiles checkedTarget.left checkedTarget.right := by
  have hlen : literalSourceRows.length=256 := by decide +kernel
  apply List.ext_getElem
  · simp only [packedSourceRows,List.length_ofFn,hlen]
  · intro n hn hn'
    have hn256 : n<256 := by simpa only [packedSourceRows,List.length_ofFn] using hn'
    have h := literalSourceRows_at ⟨n,hn256⟩
    have hget : (packedSourceRows checkedTarget.profiles checkedTarget.left checkedTarget.right).getD n 0=
        packedRowAt ⟨n,hn256⟩ := by
      unfold packedSourceRows packedRowAt
      exact getD_ofFn_fin _ ⟨n,hn256⟩
    rw [← hget] at h
    simpa only [List.getD_eq_getElem?_getD,List.getElem?_eq_getElem hn,
      List.getElem?_eq_getElem hn',Option.getD_some] using h
theorem literalSourceRhs_eq : literalSourceRhs=packedSourceRhs checkedTarget.target := by decide +kernel
'''
 text+=f'''def targetRows : List ℕ := {lst(s['target_row']for s in stages)}
def targetRhs : List ℕ := {lst(s['target_rhs']for s in stages)}
def directRows (i : ℕ) := literalSourceRows++targetRows.take i
def directRhs (i : ℕ) := literalSourceRhs++targetRhs.take i
'''
 for i in range(len(stages)):
  text+=f'''theorem checkedStage{i} : stage{i}.step.encodedGood (directRows {i}) (directRhs {i}) ∧
    matchesOriginalPhysicalSlots checkedTarget.left checkedTarget.right stage{i}.step stage{i}.labels := by
  decide +kernel
'''
 text+='''theorem checkedTarget_good : checkedTarget.good := by
  unfold OriginalPhysicalMinorChainTarget.good
  rw [← literalSourceRows_eq,← literalSourceRhs_eq]
  constructor
  · intro i
    fin_cases i
'''+''.join('    · exact checkedStage'+str(i)+'\n'for i in range(len(stages)))+'''  · decide +kernel

theorem checkedTarget_ordinary_impossible (af cf : Fin 12 → Fin 8 → F2)
    (hT : ∀ h i k,∑ t,vec 4 (checkedTarget.profiles t) h*(af t i*cf t k)=
      restrictionTarget FirstLinear.canonicalW h i k)
    (hA : ∀ t,af t∈Submodule.span F2 (Set.range fun j : Fin 7 => vec 8 (checkedTarget.left t j)))
    (hC : ∀ t,cf t∈Submodule.span F2 (Set.range fun j : Fin 7 => vec 8 (checkedTarget.right t j))) : False := by
  apply checkedTarget.ordinary_impossible checkedTarget_good af cf ?_ hA hC
  intro h i k
  change _=literalTarget256 FirstLinear.checkedTarget.target h i k
  rw [FirstLinear.checkedTarget_matches_actual]
  exact hT h i k

end Sl3Rank.Sl3.Sem12SevenEightSlots.FirstMinor
'''
 for n in ['checkedRowsBlock'+str(b)for b in range(8)]+['literalSourceRows_eq','literalSourceRhs_eq']+['checkedStage'+str(i)for i in range(len(stages))]+['checkedTarget_good','checkedTarget_ordinary_impossible']:
  text+='#print axioms Sl3Rank.Sl3.Sem12SevenEightSlots.FirstMinor.'+n+'\n'
 return text,dict(case=ci,orientation=oi,leaf=li,modes=leaf['modes'],stages=len(stages),minors=sum(len(s['labels'])for s in stages),readouts=4*sum(len(s['labels'])for s in stages),source_dimension=588,initial_rows=256,original_ragged_coefficients=len(gs),profiles=first,left_full_bases=left,right_full_bases=right)

if __name__=='__main__':
 text,meta=export();p=ROOT/'lean/sl3_F_2'/NAME/'FirstMinor.lean'
 if p.exists():assert p.read_text()==text
 else:p.write_text(text)
 print(json.dumps(dict(source=str(p.relative_to(ROOT)),sha256=sha(p),**{k:v for k,v in meta.items()if k not in['profiles','left_full_bases','right_full_bases']})))
