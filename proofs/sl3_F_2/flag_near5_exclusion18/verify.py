"""Dependency/case-union manifest only; full proof replays and Lean are separate."""
from pathlib import Path
import json,hashlib,time
HERE=Path(__file__).resolve().parent
ROOT=next(p for p in HERE.parents if (p/'lean/Sl3RankComp/PencilData.lean').is_file())
P=ROOT/'proofs/sl3_F_2'
def sha(p):return hashlib.sha256(p.read_bytes()).hexdigest()
def main():
 st=time.monotonic();d=json.loads((HERE/'data.json').read_text());assert d['verifier_sha256']==sha(HERE/'verify.py')
 for name,pin in d['dependency_sha256'].items():assert sha(ROOT/name)==pin,(name,pin)
 C=json.loads((P/'flag_minimal_live13_middle_ten_codes18/data.json').read_text());expected=[0,1,2,3,4,5,10,14,26,27];assert [o['representative'] for o in C['orbits']]==expected
 all_cases=[];seen=[];reports=[]
 for pkg in d['case_packages']:
  data=json.loads((P/pkg['directory']/'data.json').read_text())
  actual=[data['first_code_index']] if 'first_code_index' in data else [r['index'] for r in data['cases']]
  assert actual==pkg['representatives'];seen+=actual;covered=sorted(x for o in C['orbits'] if o['representative'] in actual for x in o['cases']);all_cases+=covered
  reports.append({'directory':pkg['directory'],'representatives':actual,'first_code_lists':covered})
 assert sorted(seen)==expected and len(seen)==len(set(seen));assert sorted(all_cases)==list(range(64)) and len(all_cases)==len(set(all_cases));assert d['formal_composition_pending'] and not d['global_rank19_claim'] and not d['solver_result_used_as_premise']
 out={'status':'COMPOSITION_DEPENDENCY_AND_CASE_UNION_MANIFEST_PASS','scope':'Manifest only; full linked proof replays and Lean theorem are separate','data_sha256':sha(HERE/'data.json'),'verifier_sha256':sha(HERE/'verify.py'),'representatives':expected,'complete_first_code_lists':64,'packages':reports,'proposed_conclusions':['No FLAG point weight five in any mode for ordinary length<=18','All FLAG radical live counts>=14 in every mode for ordinary length<=18'],'formal_composition_pending':True,'global_rank19_claim':False,'seconds':time.monotonic()-st}
 (HERE/'verification.json').write_text(json.dumps(out,indent=2)+'\n');print(json.dumps(out,indent=2))
if __name__=='__main__':main()
