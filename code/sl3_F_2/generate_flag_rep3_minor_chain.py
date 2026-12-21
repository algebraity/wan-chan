#!/usr/bin/env python3
"""Export necessary original-source minor consequences for full rep3."""
from pathlib import Path
import argparse,hashlib,json,importlib.util,itertools
R=Path(__file__).resolve().parents[2];P=R/'proofs/sl3_F_2/flag_middle_ten_minor_obstruction18';ap=argparse.ArgumentParser();ap.add_argument('--output',type=Path,default=R/'lean/sl3_F_2/flag_middle_ten_minor_obstruction18');args=ap.parse_args();out=args.output;out.mkdir(parents=True,exist_ok=True)
d=json.loads((P/'data.json').read_text());assert hashlib.sha256((P/'verify.py').read_bytes()).hexdigest()==d['verifier_sha256']=='91a2945ce51d6f06e8c5b7242ca2ed83e259afef536db245f4301a6800988c36'
for p,h in d['dependencies'].items():assert hashlib.sha256((R/p).read_bytes()).hexdigest()==h,p
sp=importlib.util.spec_from_file_location('frozen_rep3_helper',P/'verify.py');V=importlib.util.module_from_spec(sp);sp.loader.exec_module(V)
c=d['cases'][0];assert c['index']==3 and len(c['orientations'])==1;r=c['orientations'][0];first=V.C['survivors'][3]['fixed_first'];dom=V.D.branch_domains(first,0);assert not dom['near'];labels,gs=V.generators(first,dom);n=len(gs);assert n==263;eq=V.equations(gs,V.target());baseeq=eq.copy();sy=r['affine_system'];sub=V.check_system(eq,sy);es=V.entries(labels,sub);raw=V.entries(labels,[1]+[1<<i for i in range(1,n+1)]);freeAt=sy['free'];pairs=list(itertools.combinations(range(7),2));records=[]
for rnd,round in enumerate(r['rounds']):
 assert len(freeAt)==round['free'];sybase=V.row_system(eq,n);assert sybase['free']==freeAt;assert V.entries(labels,V.check_system(eq,sybase))==es
 prefix_len=len(eq)
 for hint in round['linear_consequences']:
  mrefs=[];minors=[];h=hint['minor_mask']
  while h:
   b=h&-h;idx=b.bit_length()-1;h^=b;t=idx//441;rr=idx%441;i,j=pairs[rr//21];k,l=pairs[rr%21];readouts=[]
   for pos in [7*i+k,7*i+l,7*j+k,7*j+l]:
    z=raw[t][pos];refs=0
    for p in sybase['pivots']:
     if z>>p['pivot']&1:z^=p['row'];refs^=p['source_mask']
    form=es[t][pos];lifted=form&1
    for v,orig in enumerate(freeAt):
     if form>>(v+1)&1:lifted^=1<<orig
    assert z==lifted and V.xors(eq,refs)==raw[t][pos]^lifted
    readouts.append(dict(mask=raw[t][pos]>>1,form=form,refs=[j for j in range(prefix_len)if refs>>j&1]))
   minors.append(dict(slot=t,rows=[i,j],cols=[k,l],readouts=readouts))
  row=hint['row'];target=0
  for j,orig in enumerate(freeAt):
   if row>>(j+1)&1:target^=1<<(orig-1)
  records.append(dict(number=len(records),round=rnd,freeAt=[j-1 for j in freeAt],source_prefix=len(eq),minors=minors,targetRow=target,targetRhs=row&1,targetForm=row))
  eq.append((target<<1)|(row&1))
 if 'substitution'in round:
  ss=round['substitution'];ns=V.check_system([h['row']for h in round['linear_consequences']],ss);es=[[V.xors(ns,e)for e in row]for row in es];freeAt=[freeAt[j-1]for j in ss['free']]
assert len(records)==33 and records[-1]['targetRow']==0 and records[-1]['targetRhs']==1
ln=lambda a:'['+','.join(map(str,a))+']';vec=lambda a:'!['+','.join(map(str,a))+']'
s='''import sl3_F_2.flag_near5_exclusion18.OrdinaryMinorChain
import sl3_F_2.flag_near5_exclusion18.EncodedSourceStep
import sl3_F_2.flag_minimal_live13_middle_ten_codes18.CompletionContext
namespace Sl3Rank.BinaryMinor.Rep3Chain
open Matrix Finset Bits Sl3 Sl3.FlagTenCodes
set_option maxHeartbeats 64000000
set_option maxRecDepth 100000

def originalRows3 : List ℕ := '''+ln([e>>1 for e in baseeq])+'''\ndef originalRhs3 : List ℕ := '''+ln([e&1 for e in baseeq])+'''\ndef literalTarget196 : Tensor3 (Fin 4) (Fin 7) (Fin 7) := fun k i j => bitF target196 (49*k.val+7*i.val+j.val)
'''
params=[]
for t in range(13):
 for b,c in itertools.product(dom['U'][t]['basis_covectors8'],dom['V'][t]['basis_covectors8']):params.append((t,b>>1,c>>1))
s+='def generators3 : Fin 263 → SourceGenerator := '+vec(['⟨'+','.join(map(str,a))+'⟩'for a in params])+'\n'
for rec in records:
 i=rec['number'];f=len(rec['freeAt']);mm=rec['minors'];s+=f'''\ndef step{i:03} : SourceMinorStep 263 := {{
  free := {f}
  freeAt := {vec(rec['freeAt'])}
  count := {len(mm)}
  readouts := {vec([vec(['⟨'+str(a['mask'])+','+str(a['form'])+','+ln(a['refs'])+'⟩'for a in m['readouts']])for m in mm])}
  targetRow := {rec['targetRow']}
  targetRhs := {rec['targetRhs']}
  targetForm := {rec['targetForm']}
}}
def labels{i:03} : Fin {len(mm)} → SlotMinor := {vec(['⟨'+','.join(map(str,[m['slot']]+m['rows']+m['cols']))+'⟩'for m in mm])}
'''
s+='\ndef steps3 : Fin 33 → SourceMinorStep 263 := '+vec([f'step{i:03}'for i in range(33)])+'\n'
s+='''def stepAt3 (i : ℕ) : SourceMinorStep 263 := steps3 ⟨i%33,Nat.mod_lt _ (by decide)⟩
def labels3 (i : Fin 33) : Fin (steps3 i).count → SlotMinor := match i with
'''+''.join(f'  | ⟨{i},_⟩ => labels{i:03}\n'for i in range(33))+'  | ⟨n+33,h⟩ => False.elim (by omega)\n'
s+='end Sl3Rank.BinaryMinor.Rep3Chain\n';(out/'SourceData.lean').write_text(s)
for i in range(33):
 (out/f'SourceCheck{i:02}.lean').write_text(f'''import sl3_F_2.flag_middle_ten_minor_obstruction18.SourceData
namespace Sl3Rank.BinaryMinor.Rep3Chain
set_option maxHeartbeats 64000000
set_option maxRecDepth 100000
instance instDecidableRep3Matches{i:03} : Decidable (step{i:03}.matches generators3 labels{i:03}) :=
  instDecidableSourceMinorStepMatches step{i:03} generators3 labels{i:03}
theorem step_good_{i:03} : step{i:03}.encodedGood (sourcePrefix originalRows3 stepAt3 {i})
    (rhsPrefix originalRhs3 stepAt3 {i}) ∧ step{i:03}.matches generators3 labels{i:03} := by decide +kernel
end Sl3Rank.BinaryMinor.Rep3Chain
#print axioms Sl3Rank.BinaryMinor.Rep3Chain.step_good_{i:03}
''')
(out/'source_export_receipt.json').write_text(json.dumps(dict(original_variables=n,original_rows=196,source_consequences=33,rounds=[12,20,1],selected_minors=sum(len(r['minors'])for r in records),source_data_sha256=hashlib.sha256((P/'data.json').read_bytes()).hexdigest()),indent=2)+'\n');print(n,'variables;',len(records),'consequences;',sum(len(r['minors'])for r in records),'selected minors')
