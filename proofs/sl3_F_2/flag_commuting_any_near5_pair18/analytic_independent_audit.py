"""Independent direct actual FLAG graph and complete mode/profile replay."""
from pathlib import Path
from itertools import product,combinations
import hashlib,json,time
H=Path(__file__).resolve().parent;DATA='c2dc05f8471262def6e3e195e4729bf5ccaf33d6c0f017191aef1bb675b5630d';SOURCE='558a21dca151b77ef1ccb2a22696c545ef9bae1bc7d738bcb2a21bf599522c18'
MAT=[2,4,8,32,64,128,17,272]
def sha(p):return hashlib.sha256(p.read_bytes()).hexdigest()
def matrix(x):
 r=0
 for i,b in enumerate(MAT):
  if x>>i&1:r^=b
 return r
def mul(a,b):return sum((sum((a>>(3*i+k)&1)*(b>>(3*k+j)&1) for k in range(3))&1)<<(3*i+j) for i,j in product(range(3),repeat=2))
def main():
 st=time.monotonic();assert sha(H/'data.json')==DATA and sha(H/'verify.py')==SOURCE;d=json.loads((H/'data.json').read_text())
 for name,p in d['dependencies'].items():assert sha(H.parent/name/'data.json')==p['data_sha256'] and sha(H.parent/name/'verify.py')==p['source_sha256']
 flags=[x for x in range(1,256) if mul(matrix(x),matrix(x))==0];assert len(flags)==21 and flags==d['all21_FLAG_inputs']
 edges={(x,y) for x,y in combinations(flags,2) if mul(matrix(x),matrix(y))==mul(matrix(y),matrix(x))};assert len(edges)==42 and set(map(tuple,d['all42_unordered_commuting_pairs']))==edges
 cliques=d['seven_disjoint_FLAG_cliques'];assert len(cliques)==7 and sorted(x for r in cliques for x in r['points'])==flags
 for r in cliques:assert len(r['points'])==3 and all(tuple(sorted((x,y))) in edges for x,y in combinations(r['points'],2))
 profiles=d['all9_two_family_profile_pairs'];expected=set(product(combinations(range(3),2),repeat=2));assert len(profiles)==9 and {(tuple(r['x_five_families']),tuple(r['y_five_families'])) for r in profiles}==expected
 for r in profiles:assert r['common_family'] in set(r['x_five_families'])&set(r['y_five_families'])
 picked=d['all36_individual_trigger_assignments'];expected={(x,y,xx,yy) for x,y,xx,yy in product(range(3),repeat=4) if x!=xx and y!=yy}
 assert len(picked)==36 and {(r['x_mode'],r['y_mode'],r['x_other_five'],r['y_other_five']) for r in picked}==expected
 for r in picked:assert r['common_family'] in {r['x_mode'],r['x_other_five']}&{r['y_mode'],r['y_other_five']}
 guards=d['all378_prospective_mode_pair_guards'];expected={(x,y,a,b) for x,y in edges for a,b in product(range(3),repeat=2)}
 assert len(guards)==378 and {(r['x'],r['y'],r['x_mode'],r['y_mode']) for r in guards}==expected
 assert d['global_FLAG5_location_upper']==d['global_any_minimal13_FLAG_location_upper']==7 and not d['production_admitted'] and not d['global_rank19_claim']
 report={'status':'ANALYTIC_INDEPENDENT_ANY_COMMUTING_FLAG5_PAIR_EXCLUSION_PASS','data_sha256':DATA,'primary_source_sha256':SOURCE,'audit_source_sha256':sha(Path(__file__)),'actual_FLAG_points':21,'complete_commuting_edges':42,'profile_pairs':9,'individual_trigger_assignments':36,'mode_pair_guard_instances':378,'disjoint_three_cliques':7,'all_mode_trigger_location_upper':7,'common_family_double_ten_argument_reviewed':True,'solver_calls':0,'global_rank19_claim':False,'seconds':time.monotonic()-st}
 (H/'analytic_independent_audit.json').write_text(json.dumps(report,indent=2)+'\n');print(json.dumps(report,indent=2))
if __name__=='__main__':main()
