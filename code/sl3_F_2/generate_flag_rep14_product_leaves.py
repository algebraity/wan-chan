"""Export the 64 frozen representative-14 product leaves for kernel checking.

Only exact source-row XORs and four substituted entry forms are exported.
No solver, native evaluation, or production metadata is used or modified.
"""
import argparse,hashlib,importlib.util,itertools,json
from pathlib import Path
ROOT=Path(__file__).resolve().parents[2]
PROOF=ROOT/'proofs/sl3_F_2/flag_middle_ten_static_ram_replacements18'
DATA_SHA=''

def main():
 ap=argparse.ArgumentParser();ap.add_argument('--out',type=Path,default=ROOT/'lean/sl3_F_2/flag_middle_ten_static_ram_replacements18');args=ap.parse_args();out=args.out;out.mkdir(parents=True,exist_ok=True)
 spec=importlib.util.spec_from_file_location('static_replacements_helper',PROOF/'verify.py');X=importlib.util.module_from_spec(spec);spec.loader.exec_module(X)
 data=json.loads((PROOF/'data.json').read_text());case=data['cases'][1];assert case['index']==14
 first=X.select(14);base=X.V.D.branch_domains(first,0);U=X.mode_table(first,base,'U');V=X.mode_table(first,base,'V');pairs=list(itertools.combinations(range(7),2));selected=[r for r in case['orientations'][0]['pair_leaves'] if r['kind']=='MINOR_CONTRADICTION'];assert len(selected)==64
 ln=lambda a:'['+','.join(map(str,a))+']'
 vec=lambda a:'!['+','.join(map(str,a))+']'
 sources=['import sl3_F_2.flag_near5_exclusion18.CoefficientLeaf\n\nnamespace Sl3Rank.BinaryMinor.Rep14Products\nopen Bits Matrix Finset CodeTightDomains\nset_option maxHeartbeats 16000000\nset_option maxRecDepth 100000\n']
 records=[]
 for number,leaf in enumerate(selected):
  dom=X.pairdom(U,V,leaf['U'],leaf['V']);labels,gs=X.V.generators(first,dom);cert=leaf['certificate'];sy=cert['affine_system'];nf=len(sy['free']);n=sy['n'];eq=X.V.equations(gs,X.TARGET);sub=X.V.check_system(eq,sy);es=X.V.entries(labels,sub);raw=X.V.entries(labels,[1]+[1<<i for i in range(1,n+1)])
  assert len(cert['rounds'])==1 and len(cert['rounds'][0]['linear_consequences'])==1
  hint=cert['rounds'][0]['linear_consequences'][0];mask=hint['minor_mask'];assert hint['row']==1 and mask.bit_count()==1
  idx=mask.bit_length()-1;t=idx//441;r=idx%441;i,j=pairs[r//21];k,l=pairs[r%21];entries=[7*i+k,7*i+l,7*j+k,7*j+l];forms=[es[t][p] for p in entries];readouts=[raw[t][p] for p in entries];refs=[]
  for full,form in zip(readouts,forms):
   r=full;h=0
   for pivot in sy['pivots']:
    if r>>pivot['pivot']&1:r^=pivot['row'];h^=pivot['source_mask']
   lifted=form&1
   for f,old in enumerate(sy['free']):
    if form>>(f+1)&1:lifted^=1<<old
   assert r==lifted and X.V.xors(eq,h)==full^lifted
   refs.append([q for q in range(196) if h>>q&1])
  name=f'leaf{number:03}'
  sources.append(f'''-- U choice {leaf['U']}, V choice {leaf['V']}; slot {t}, rows {i}/{j}, cols {k}/{l}.
def {name} : CoefficientLeaf := {{
  dimension := {n}
  free := {nf}
  rows := {ln([r>>1 for r in eq])}
  rhs := {ln([r&1 for r in eq])}
  freeAt := ({vec([q-1 for q in sy['free']])} : Fin {nf} → Fin {n})
  readoutMasks := {vec([r>>1 for r in readouts])}
  formMasks := {vec(forms)}
  references := {vec([ln(r) for r in refs])}
}}
''')
  records.append(dict(number=number,U=leaf['U'],V=leaf['V'],variables=n,free=nf,slot=t,minor_rows=[i,j],minor_cols=[k,l],original_minor_index=idx))
 sources.append('def leaves : Fin 64 → CoefficientLeaf := '+vec([f'leaf{i:03}' for i in range(64)])+'\nend Sl3Rank.BinaryMinor.Rep14Products\n')
 (out/'ProductData.lean').write_text('\n'.join(sources))
 for chunk in range(8):
  lines=['import sl3_F_2.flag_middle_ten_static_ram_replacements18.ProductData\n\nnamespace Sl3Rank.BinaryMinor.Rep14Products\nset_option maxHeartbeats 16000000\nset_option maxRecDepth 100000\n']
  lines += [f'theorem good{i:03} : leaf{i:03}.good := by decide +kernel' for i in range(8*chunk,8*chunk+8)]
  lines += ['end Sl3Rank.BinaryMinor.Rep14Products',f'#print axioms Sl3Rank.BinaryMinor.Rep14Products.good{8*chunk:03}']
  (out/f'ProductCheck{chunk:02}.lean').write_text('\n'.join(lines)+'\n')
 lines=['import sl3_F_2.flag_middle_ten_static_ram_replacements18.ProductCheck'+f'{i:02}' for i in range(8)]
 lines+=['\nnamespace Sl3Rank.BinaryMinor.Rep14Products\nopen Bits Matrix CodeTightDomains\nset_option maxHeartbeats 2400000\n\ntheorem all_good : ∀ i : Fin 64,(leaves i).good := by\n  intro i\n  fin_cases i']
 lines += [f'  · exact good{i:03}' for i in range(64)]
 lines += ['''
/-- All 64 product leaves, conditional only on their explicit original 196
coefficient equations and a necessary ordinary rank-one slot minor. -/
theorem all_coefficient_leaves_impossible (i : Fin 64) (v : Fin (leaves i).dimension → F2)
    (h : ∀ j,j<196 → rowEquation v ((leaves i).rows.getD j 0) ((leaves i).rhs.getD j 0))
    (hm : (vec (leaves i).dimension ((leaves i).readoutMasks 0) ⬝ᵥ v)*(vec (leaves i).dimension ((leaves i).readoutMasks 3) ⬝ᵥ v)+
      (vec (leaves i).dimension ((leaves i).readoutMasks 1) ⬝ᵥ v)*(vec (leaves i).dimension ((leaves i).readoutMasks 2) ⬝ᵥ v)=0) : False :=
  (leaves i).impossible (all_good i) v h hm

end Sl3Rank.BinaryMinor.Rep14Products
#print axioms Sl3Rank.BinaryMinor.Rep14Products.all_coefficient_leaves_impossible
''']
 (out/'Products.lean').write_text('\n'.join(lines))
 (out/'product_leaf_mapping.json').write_text(json.dumps(dict(source_data_sha256=hashlib.sha256((PROOF/'data.json').read_bytes()).hexdigest(),scope='64 product leaves only; 192 linear separators/domain/first-code composition pending',leaves=records),indent=2)+'\n')
 print('Exported',len(records),'product leaves to',out)
if __name__=='__main__':main()
