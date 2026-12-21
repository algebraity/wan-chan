#!/usr/bin/env python3
"""Export actual ordinary-factor realizations of the64 frozen product leaves."""
from pathlib import Path
import argparse,json,hashlib,importlib.util,itertools
R=Path(__file__).resolve().parents[2];ap=argparse.ArgumentParser();ap.add_argument('--output',type=Path,default=R/'lean/sl3_F_2/flag_middle_ten_static_ram_replacements18');ns=ap.parse_args();out=ns.output;out.mkdir(parents=True,exist_ok=True)
p=R/'proofs/sl3_F_2/flag_middle_ten_static_ram_replacements18/data.json';assert hashlib.sha256(p.read_bytes()).hexdigest()=='668ef6a86dcc755cf425c54b6b0fc5e6fe2b37335ed2a4316ea952b4ec08ace9';d=json.loads(p.read_text())
for path,digest in d['dependencies'].items():assert hashlib.sha256((R/path).read_bytes()).hexdigest()==digest,path
sp=importlib.util.spec_from_file_location('rep14_source_helper',p.parent/'verify.py');X=importlib.util.module_from_spec(sp);sp.loader.exec_module(X)
case=d['cases'][1];first=X.select(14);base=X.V.D.branch_domains(first,0);U=X.mode_table(first,base,'U');V=X.mode_table(first,base,'V');leaves=[c for c in case['orientations'][0]['pair_leaves'] if c['kind']=='MINOR_CONTRADICTION'];mapping=json.loads((R/'lean/sl3_F_2/flag_middle_ten_static_ram_replacements18/product_leaf_mapping.json').read_text())['leaves'];assert len(leaves)==len(mapping)==64
vec=lambda xs:'!['+','.join(map(str,xs))+']'
s='''import sl3_F_2.flag_middle_ten_static_ram_replacements18.ProductData
import sl3_F_2.flag_middle_ten_static_ram_replacements18.ModeSeparatorData
import sl3_F_2.flag_near5_exclusion18.OrdinaryLeaf
namespace Sl3Rank.BinaryMinor.Rep14Sources
open Matrix Finset Bits Sl3 Sl3.FlagTenCodes Rep14Products Rep14Domains
set_option maxHeartbeats 64000000
set_option maxRecDepth 100000
'''
for i,(leaf,rec) in enumerate(zip(leaves,mapping)):
 assert rec['number']==i and (rec['U'],rec['V'])==(leaf['U'],leaf['V'])
 dom=X.pairdom(U,V,leaf['U'],leaf['V']);labels,gs=X.V.generators(first,dom);params=[]
 for t in range(13):
  for b,c in itertools.product(dom['U'][t]['basis_covectors8'],dom['V'][t]['basis_covectors8']):params.append((t,b>>1,c>>1))
 assert len(params)==leaf['certificate']['affine_system']['n']==rec['variables']
 s+=f'''\ndef source{i:03} : OrdinaryLeafWitness leaf{i:03} := {{
  generators := {vec(['⟨'+','.join(map(str,p))+'⟩' for p in params])}
  minorSlot := {rec['slot']}
  minorRows := {vec(rec['minor_rows'])}
  minorCols := {vec(rec['minor_cols'])}
}}
'''
s+='\ndef sourceChoicesU14 : Fin 64 → Fin 343 := '+vec([c['U'] for c in leaves])+'\ndef sourceChoicesV14 : Fin 64 → Fin 343 := '+vec([c['V'] for c in leaves])+'\n'
s+='''def sources14 (i : Fin 64) : OrdinaryLeafWitness (leaves i) :=
  match i with
'''+''.join(f'  | ⟨{i},_⟩ => source{i:03}\n' for i in range(64))+'  | ⟨n+64,h⟩ => False.elim (by omega)\n'
s+='end Sl3Rank.BinaryMinor.Rep14Sources\n';(out/'OrdinarySourceData.lean').write_text(s)
for i,leaf in enumerate(leaves):
 (out/f'OrdinarySourceCheck{i:02}.lean').write_text(f'''import sl3_F_2.flag_middle_ten_static_ram_replacements18.OrdinarySourceData
namespace Sl3Rank.BinaryMinor.Rep14Sources
open Matrix Finset Bits Sl3 Sl3.FlagTenCodes Rep14Products Rep14Domains
set_option maxHeartbeats 64000000
set_option maxRecDepth 100000
theorem actual_source_good_{i:03} : source{i:03}.good
    (fun t => (domains14 (slotDomain14 {leaf['U']} t)).basisMasks)
    (fun t => (domains14 (slotDomain14 {leaf['V']} t)).basisMasks)
    (fun t => vec 4 (firstCodes 14 t).val) literalTarget196 := by decide +kernel
end Sl3Rank.BinaryMinor.Rep14Sources
#print axioms Sl3Rank.BinaryMinor.Rep14Sources.actual_source_good_{i:03}
''')
print('64 ordinary-factor source realizations;64 kernel checks;maxvars',max(r['variables'] for r in mapping))
