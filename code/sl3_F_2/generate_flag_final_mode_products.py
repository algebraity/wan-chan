#!/usr/bin/env python3
"""Preserve the 224 pair duals and 32 original ordinary single-minor leaves."""
from pathlib import Path
import argparse,json,hashlib,importlib.util,itertools
R=Path(__file__).resolve().parents[2];P=R/'proofs/sl3_F_2/flag_middle_ten_final_mode_reduction18'
ap=argparse.ArgumentParser();ap.add_argument('--output',type=Path,default=R/'lean/sl3_F_2/flag_middle_ten_final_mode_reduction18');out=ap.parse_args().output;out.mkdir(parents=True,exist_ok=True)
assert hashlib.sha256((P/'data.json').read_bytes()).hexdigest()=='d9aa88a8b48b65cc0970d0068ac704583e871f0ac5aa17552d5f88de72c130d6'
d=json.loads((P/'data.json').read_text())
for p,h in d['immutable_dependencies'].items():assert hashlib.sha256((R/p).read_bytes()).hexdigest()==h,p
Q=R/'proofs/sl3_F_2/flag_middle_ten_final_near_lines18';old=json.loads((Q/'data.json').read_text())
sp=importlib.util.spec_from_file_location('frozen_final_product_helper',Q/'verify.py');X=importlib.util.module_from_spec(sp);sp.loader.exec_module(X)
ln=lambda a:'['+','.join(map(str,a))+']';vec=lambda a:'!['+','.join(map(str,a))+']'
ns='Sl3Rank.BinaryMinor.FinalModes';head='''import sl3_F_2.flag_middle_ten_final_mode_reduction18.CaseData
import sl3_F_2.flag_near5_exclusion18.OrdinaryLeaf
namespace '''+ns+'''
open Bits Matrix Finset Sl3 Sl3.FlagTenCodes CodeTightDomains
set_option maxHeartbeats 64000000
set_option maxRecDepth 100000
'''
groups=[(0,26),(0,37),(10,13),(10,50)];uall=[];vall=[];seps=[];mins=[];records=[];texts=[]
pairs=list(itertools.combinations(range(7),2))
for g,(index,m)in enumerate(groups):
 first=X.select(index);case=next(c for c in old['cases']if c['index']==index);ori=case['orientations'][m]
 base=X.V.D.branch_domains(first,m);U=X.mode_table(first,base,'U');V=X.mode_table(first,base,'V')
 us=ori['U_survivors'];vs=ori['V_survivors'];uall.append(us);vall.append(vs)
 table={(r['U'],r['V']):r for r in ori['pair_leaves']};ss=[]
 for u in range(16):
  rr=[]
  for v in range(16):
   leaf=table[us[u%len(us)],vs[v%len(vs)]];rr.append(leaf.get('separator196',0))
  ss.append(rr)
 seps.append(ss)
 for leaf in ori['pair_leaves']:
  if leaf['kind']!='MINOR_CONTRADICTION':continue
  number=len(records);dom=X.pairdom(U,V,leaf['U'],leaf['V']);labels,gs=X.V.generators(first,dom)
  cert=leaf['certificate'];sy=cert['affine_system'];nf=len(sy['free']);n=sy['n'];eq=X.V.equations(gs,X.TARGET)
  sub=X.V.check_system(eq,sy);es=X.V.entries(labels,sub);raw=X.V.entries(labels,[1]+[1<<i for i in range(1,n+1)])
  assert len(cert['rounds'])==1 and len(cert['rounds'][0]['linear_consequences'])==1
  hint=cert['rounds'][0]['linear_consequences'][0];mask=hint['minor_mask'];assert hint['row']==1 and mask.bit_count()==1
  idx=mask.bit_length()-1;t=idx//441;r=idx%441;i,j=pairs[r//21];k,l=pairs[r%21]
  entries=[7*i+k,7*i+l,7*j+k,7*j+l];forms=[es[t][p]for p in entries];readouts=[raw[t][p]for p in entries];refs=[]
  for full,form in zip(readouts,forms):
   rr=full;h=0
   for pivot in sy['pivots']:
    if rr>>pivot['pivot']&1:rr^=pivot['row'];h^=pivot['source_mask']
   lifted=form&1
   for f,oldvar in enumerate(sy['free']):
    if form>>(f+1)&1:lifted^=1<<oldvar
   assert rr==lifted and X.V.xors(eq,h)==full^lifted
   refs.append([q for q in range(196)if h>>q&1])
  params=[(slot,b>>1,c>>1)for slot in range(13)for b,c in itertools.product(dom['U'][slot]['basis_covectors8'],dom['V'][slot]['basis_covectors8'])]
  assert len(params)==n
  texts.append(f'''-- Original representative {index}, near choice {m}, U {leaf['U']}, V {leaf['V']}.
def leaf{number:03} : CoefficientLeaf := {{
 dimension := {n}
 free := {nf}
 rows := {ln([r>>1 for r in eq])}
 rhs := {ln([r&1 for r in eq])}
 freeAt := ({vec([q-1 for q in sy['free']])} : Fin {nf} → Fin {n})
 readoutMasks := {vec([r>>1 for r in readouts])}
 formMasks := {vec(forms)}
 references := {vec([ln(r)for r in refs])}
}}
def source{number:03} : OrdinaryLeafWitness leaf{number:03} := {{
 generators := {vec(['⟨'+','.join(map(str,p))+'⟩'for p in params])}
 minorSlot := {t}
 minorRows := {vec([i,j])}
 minorCols := {vec([k,l])}
}}
''')
  records.append(dict(number=number,group=g,index=index,near=m,U=leaf['U'],V=leaf['V'],variables=n,free=nf,slot=t,minor_rows=[i,j],minor_cols=[k,l],original_minor_index=idx))
assert len(records)==32
s=head+'\n'.join(texts)
s+='def leaves : Fin 32 → CoefficientLeaf := '+vec([f'leaf{i:03}'for i in range(32)])+'\n'
s+='def sources (i : Fin 32) : OrdinaryLeafWitness (leaves i) :=\n match i with\n'+''.join(f' | ⟨{i},_⟩ => source{i:03}\n'for i in range(32))+' | ⟨n+32,h⟩ => False.elim (by omega)\n'
s+='def leafGroups : Fin 32 → Fin 4 := '+vec([r['group']for r in records])+'\n'
s+='def leafChoicesU : Fin 32 → Fin 343 := '+vec([r['U']for r in records])+'\n'
s+='def leafChoicesV : Fin 32 → Fin 343 := '+vec([r['V']for r in records])+'\n'
s+='def pairCountU : Fin 4 → ℕ := '+vec([len(us)for us in uall])+'\n'
s+='def pairCountV : Fin 4 → ℕ := '+vec([len(vs)for vs in vall])+'\n'
s+='def pairChoicesU : Fin 4 → Fin 16 → Fin 343 := '+vec([vec([us[i%len(us)]for i in range(16)])for us in uall])+'\n'
s+='def pairChoicesV : Fin 4 → Fin 16 → Fin 343 := '+vec([vec([vs[i%len(vs)]for i in range(16)])for vs in vall])+'\n'
s+='def pairSeparators : Fin 4 → Fin 16 → Fin 16 → ℕ := '+vec([vec([vec(row)for row in tab])for tab in seps])+'\n'
s+='''theorem pair_geometry : ∀ g : Fin 4,
 (modeRecords (pairGroups g).U).caseIndex=(pairGroups g).caseIndex ∧
 (modeRecords (pairGroups g).V).caseIndex=(pairGroups g).caseIndex ∧
 (modeRecords (pairGroups g).U).near=(pairGroups g).near ∧
 (modeRecords (pairGroups g).V).near=(pairGroups g).near ∧
 (modeRecords (pairGroups g).U).side=true ∧ (modeRecords (pairGroups g).V).side=false := by decide +kernel
theorem retained_lookup : ∀ g : Fin 4,∀ side : Bool,∀ a b c : Fin 7,
 modeChoice a b c∈retainedChoices (if side then (pairGroups g).U else (pairGroups g).V) →
 ∃ i : Fin 16,i.val<(if side then pairCountU g else pairCountV g) ∧
 (if side then pairChoicesU g i else pairChoicesV g i).val=modeChoice a b c := by decide +kernel
theorem decode_mode_choice (a b c : Fin 7) :
 decodeChoice ⟨modeChoice a b c,by unfold modeChoice;omega⟩=choiceVector a b c := by
 revert a b c;decide +kernel
theorem pair_partition : ∀ g : Fin 4,∀ u v : Fin 16,u.val<pairCountU g → v.val<pairCountV g →
 pairSeparators g u v≠0 ∨ ∃ k : Fin 32,leafGroups k=g ∧
 leafChoicesU k=pairChoicesU g u ∧ leafChoicesV k=pairChoicesV g v := by decide +kernel
end '''+ns+'\n';(out/'ProductData.lean').write_text(s)
im='import sl3_F_2.flag_middle_ten_final_mode_reduction18.ProductData\nnamespace '+ns+'\nopen Matrix Finset Bits Sl3 Sl3.FlagTenCodes\nset_option maxHeartbeats 64000000\nset_option maxRecDepth 100000\n'
for k in range(8):
 s=im+''.join(f'theorem leaf_good_{i:03} : leaf{i:03}.good := by decide +kernel\n'for i in range(4*k,4*k+4))+'end '+ns+'\n'
 s+=''.join('#print axioms '+ns+f'.leaf_good_{i:03}\n'for i in range(4*k,4*k+4));(out/f'ProductCheck{k:02}.lean').write_text(s)
for r in records:
 i=r['number'];s=im+f'''theorem source_good_{i:03} : source{i:03}.good
 (pairBasis {r['group']} true {r['U']}) (pairBasis {r['group']} false {r['V']})
 (fun t => vec 4 (firstCodes 0 t).val) literalTarget := by decide +kernel
end {ns}
#print axioms {ns}.source_good_{i:03}
''';(out/f'OrdinarySourceCheck{i:02}.lean').write_text(s)
for g in range(4):
 for u in range(len(uall[g])):
  s=im+f'''theorem pair_separator_{g}_{u:02} : ∀ v : Fin 16,v.val<pairCountV {g} →
 pairSeparators {g} {u} v≠0 → separatorGood (pairGroups {g}).caseIndex (pairSeparators {g} {u} v)
 (pairBasis {g} true (pairChoicesU {g} {u})) (pairBasis {g} false (pairChoicesV {g} v)) := by decide +kernel
end {ns}
#print axioms {ns}.pair_separator_{g}_{u:02}
''';(out/f'PairSeparator{g}_{u:02}.lean').write_text(s)
(out/'product_leaf_mapping.json').write_text(json.dumps(dict(source_data_sha256=hashlib.sha256((Q/'data.json').read_bytes()).hexdigest(),leaves=records,scope='Original 32 representative0 ordinary single-minor leaves; exact sources retained.'),indent=2)+'\n')
print('32original single-minor leaves,32ordinary source witnesses,224pair duals')
