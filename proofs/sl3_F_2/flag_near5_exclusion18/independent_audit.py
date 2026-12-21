"""Independent case-union and acyclic theorem-composition review; no leaf replay."""
from pathlib import Path
from itertools import product
import json,hashlib,time
P=Path(__file__).resolve().parent;ROOT=P.parents[2]
DATA='a4e1d00f8f50ad2153c04d8d8a98f7b5010d235378aa936757ec51939eb3061d'
VERIFY='7e17a1c657777074abfc4ec056ca75b584d6ff1dad62fee16c6f05a4b70a30ad'
EXPECTED=[('flag_middle_ten_minor_obstruction18',[3,27]),('flag_middle_ten_six_line_obstruction18',[5]),
 ('flag_middle_ten_more_six_line_obstructions18',[1,2,26]),('flag_middle_ten_final_near_lines18',[0,10]),('flag_middle_ten_static_ram_replacements18',[4,14])]
# Semantic theorem dependencies, distinguished from reusable code helpers and
# optional pins. Each edge is supported by the separately reviewed proof text.
DAG={
 'actual_FLAG_ranks_and_restriction13':[],
 'generic_minimal_live_pair_and_defect_lemmas':[],
 'certified_pencil_floors':[],
 'near5_profile':['actual_FLAG_ranks_and_restriction13','generic_minimal_live_pair_and_defect_lemmas'],
 'earlier_local_lower_ten_obstructions':['near5_profile','certified_pencil_floors'],
 'lower_ten':['near5_profile','earlier_local_lower_ten_obstructions'],
 'hand_upper_ten':['near5_profile'],
 'exact_ten':['lower_ten','hand_upper_ten'],
 'strict_commuting_live16':['near5_profile','lower_ten'],
 'cross_trigger':['near5_profile','lower_ten'],
 'double_ten':['near5_profile','cross_trigger','exact_ten'],
 'neighbor_no5':['near5_profile','exact_ten','double_ten'],
 'inside_capacity_floors':['strict_commuting_live16','neighbor_no5'],
 'first_code_cover':['near5_profile','exact_ten','neighbor_no5'],
 'FLAG6_lines':['actual_FLAG_ranks_and_restriction13','generic_minimal_live_pair_and_defect_lemmas'],
 'five_static_case_packages':['near5_profile','first_code_cover','inside_capacity_floors','FLAG6_lines'],
 'no_FLAG5':['near5_profile','first_code_cover','five_static_case_packages'],
 'FLAG_radical_live14':['actual_FLAG_ranks_and_restriction13','near5_profile','no_FLAG5']}
def sha(p):return hashlib.sha256(p.read_bytes()).hexdigest()
def main():
 st=time.monotonic();assert sha(P/'data.json')==DATA and sha(P/'verify.py')==VERIFY
 d=json.loads((P/'data.json').read_text());assert d['verifier_sha256']==VERIFY
 assert d['formal_composition_pending'] is True and d['global_rank19_claim'] is False and d['solver_result_used_as_premise'] is False and d['sharp_ordinary_FLAG_restriction_rank13_preserved'] is True
 for name,pin in d['dependency_sha256'].items():assert sha(ROOT/name)==pin
 assert [(r['directory'],r['representatives']) for r in d['case_packages']]==EXPECTED
 C=json.loads((P.parent/'flag_minimal_live13_middle_ten_codes18/data.json').read_text());reps=[0,1,2,3,4,5,10,14,26,27]
 assert [r['representative'] for r in C['orbits']]==reps and [r['index'] for r in C['survivors']]==list(range(64))
 assert len({tuple(r['fixed_first']) for r in C['survivors']})==64
 orbit={r['representative']:r['cases'] for r in C['orbits']};seen=[];allcases=[];reports=[]
 for name,expected in EXPECTED:
  base=P.parent/name;data=json.loads((base/'data.json').read_text());receipt=json.loads((base/'independent_audit.json').read_text())
  cases=[(data['first_code_index'],data['fixed_first'])] if 'first_code_index' in data else [(r['index'],r['fixed_first']) for r in data['cases']]
  assert [r for r,f in cases]==expected
  for i,first in cases:assert first==C['survivors'][i]['fixed_first']
  assert 'PASS' in receipt['status'] and receipt['data_sha256']==sha(base/'data.json') and receipt['primary_verifier_sha256']==sha(base/'verify.py') and receipt['audit_sha256']==sha(base/'independent_audit.py')
  assert receipt['primary_verifier_imported'] is False and receipt['solver_calls']==0 and receipt['global_rank19_claim'] is False and receipt['formal_pending'] is True
  covered=[q for i in expected for q in orbit[i]];seen+=expected;allcases+=covered
  reports.append({'directory':name,'representatives':expected,'first_lists':sorted(covered),'independent_audit_sha256':receipt['audit_sha256']})
 assert sorted(seen)==reps and len(seen)==len(set(seen))==10
 assert sorted(allcases)==list(range(64)) and len(allcases)==len(set(allcases))==64
 # The existing full actual transports attach every list to its unique rep.
 ts=C['all64_case_transports'];assert len(ts)==64 and {r['case'] for r in ts}==set(range(64))
 for r in ts:assert r['representative'] in reps and r['case'] in orbit[r['representative']]
 # Check the older lower-ten and strict-point anchors transitively, without
 # rerunning or rewriting any previously frozen proof or audit receipt.
 extra={}
 for name in ('flag_near5_high_profile18','flag_near5_commuting_strict_live16_18','flag_near5_double_ten_residual18','flag_minimal_live13_middle_ten18'):
  jd=json.loads((P.parent/name/'data.json').read_text())
  for child,pins in jd['dependencies'].items():
   assert sha(P.parent/child/'data.json')==pins['data_sha256'] and sha(P.parent/child/'verify.py')==pins['source_sha256']
  extra[name]={'data_sha256':sha(P.parent/name/'data.json'),'source_sha256':sha(P.parent/name/'verify.py')}
 high=json.loads((P.parent/'flag_near5_high_profile18/data.json').read_text())
 assert high['remaining_middle_weights']==[10,11,12]
 hand=json.loads((P.parent/'flag_minimal_live13_middle_ten18/data.json').read_text())
 assert hand['new_upper10_uses_old_lower10'] is False and hand['exact10_composition_uses_reviewed_lower10'] is True
 assert [k for k in high['remaining_middle_weights'] if k<=10]==[10]
 profile=json.loads((P.parent/'flag_near5_live_profile18/data.json').read_text())
 primitive_paths={'minimal_restriction':P.parent/'minimal_restriction_live18/data.json','radical_live_pair':P.parent/'radical_live_pairs19/data.json','near5_frame_geometry':P.parent/'flag_near5_frames18/frames.json'}
 assert profile['dependencies']=={k:sha(path) for k,path in primitive_paths.items()}
 slack=json.loads((P.parent/'flag_slack_lines18/data.json').read_text());assert slack['source_sha256']==sha(primitive_paths['minimal_restriction'])
 assert sha(P.parent/'pencil_capacity18/data.json')=='478ab05cfd6bd458ef192d730794a195c9c095835d4f94ced2ec22f004d8c788'
 pending={k:set(v) for k,v in DAG.items()};order=[]
 while pending:
  ready=sorted(k for k,v in pending.items() if not v);assert ready,'Cycle or missing premise'
  order+=ready
  for k in ready:del pending[k]
  for deps in pending.values():deps.difference_update(ready)
 assert order.index('lower_ten')<order.index('exact_ten')<order.index('double_ten')<order.index('neighbor_no5')<order.index('first_code_cover')<order.index('no_FLAG5')
 assert order.index('strict_commuting_live16')<order.index('inside_capacity_floors') and order.index('FLAG6_lines')<order.index('five_static_case_packages')
 # Minimal13 gives two opposite active supports outside13 slots. Their
 # rank4 floor and previous tight4->opposite-live14 leave only weights5.
 minimal_profiles=[]
 for r,a,c in product(range(13,19),range(4,6),range(4,6)):
  if a<=r-13 and c<=r-13 and a!=4 and c!=4:minimal_profiles.append([r,a,c])
 assert minimal_profiles==[[18,5,5]]
 report={'status':'INDEPENDENT_ACYCLIC_FLAG_NEAR5_COMPOSITION_AND_EXACT64_UNION_PASS','data_sha256':DATA,'primary_manifest_sha256':VERIFY,'audit_sha256':sha(Path(__file__)),
  'case_packages':reports,'distinct_representatives':reps,'distinct_first_lists':64,'existing_actual_transports_attached':64,
  'semantic_dependency_DAG':DAG,'topological_order':order,'older_dependency_pins_checked':extra,'minimal13_opposite_profile':[18,5,5],
  'no_new_full_leaf_replay_claim':True,'all_five_existing_independent_static_receipts_checked':True,'solver_result_used_as_premise':False,
  'preserves_sharp_ordinary_C13':True,'binary_only':True,'formal_composition_pending':True,'production_admission_claim':False,'global_rank19_claim':False,'seconds':time.monotonic()-st}
 (P/'independent_audit.json').write_text(json.dumps(report,indent=2)+'\n');print(json.dumps(report,indent=2))
if __name__=='__main__':main()
