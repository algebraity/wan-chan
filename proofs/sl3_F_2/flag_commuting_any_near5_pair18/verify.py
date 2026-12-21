"""Cross-mode commuting FLAG near-five exclusion and complete finite cover."""
from pathlib import Path
from itertools import combinations,product
import importlib.util,json,hashlib,time
P=Path(__file__).resolve().parent
DATA='c2dc05f8471262def6e3e195e4729bf5ccaf33d6c0f017191aef1bb675b5630d'
GP=P.parent/'rank4_segre_geometry_F2/verify.py'
s=importlib.util.spec_from_file_location('actual',GP);G=importlib.util.module_from_spec(s);s.loader.exec_module(G)
def sha(p):return hashlib.sha256(p.read_bytes()).hexdigest()
def compute():
 flags=sorted(x for x in range(1,256) if G.mul(G.matrix(x),G.matrix(x))==[[0]*3 for _ in range(3)])
 assert len(flags)==21
 edges=[list(pair) for pair in combinations(flags,2) if G.mul(G.matrix(pair[0]),G.matrix(pair[1]))==G.mul(G.matrix(pair[1]),G.matrix(pair[0]))]
 assert len(edges)==42 and all((a^b) in flags for a,b in edges)
 cliques=[]
 for u in range(1,8):
  points=[]
  for v in range(1,8):
   if (u&v).bit_count()%2:continue
   m=[[(u>>i&1)*(v>>j&1) for j in range(3)] for i in range(3)]
   points.append(G.coordinates(m))
  assert len(points)==3;cliques.append({'u':u,'points':sorted(points)})
 assert sorted(x for r in cliques for x in r['points'])==flags
 assert all(sorted((a,b)) in edges for r in cliques for a,b in combinations(r['points'],2))
 fivepairs=list(combinations(range(3),2))
 profiles=[{'x_five_families':list(a),'y_five_families':list(b),'common_family':min(set(a)&set(b))} for a,b in product(fivepairs,repeat=2)]
 triggered=[]
 for a,b in product(range(3),repeat=2):
  for aa in set(range(3))-{a}:
   for bb in set(range(3))-{b}:
    triggered.append({'x_mode':a,'y_mode':b,'x_other_five':aa,'y_other_five':bb,'common_family':min({a,aa}&{b,bb})})
 guards=[{'x':x,'y':y,'x_mode':a,'y_mode':b} for x,y in edges for a,b in product(range(3),repeat=2)]
 return {'scope':'Any two commuting actual FLAG inputs cannot both carry any pointweight5 trigger, in any modes; full18 binary only',
  'dependencies':{n:{'data_sha256':sha(P.parent/n/'data.json'),'source_sha256':sha(P.parent/n/'verify.py')} for n in ('flag_near5_live_profile18','flag_minimal_live13_middle_ten18','flag_near5_cross_trigger18','flag_near5_double_ten_residual18')},
  'actual_geometry_source_sha256':sha(GP),'all21_FLAG_inputs':flags,'all42_unordered_commuting_pairs':edges,'seven_disjoint_FLAG_cliques':cliques,
  'all9_two_family_profile_pairs':profiles,'all36_individual_trigger_assignments':triggered,'all378_prospective_mode_pair_guards':guards,
  'global_FLAG5_location_upper':7,'global_any_minimal13_FLAG_location_upper':7,'production_admitted':False,'formal_pending':True,'global_rank19_claim':False}
def main():
 st=time.monotonic();assert sha(P/'data.json')==DATA
 assert sha(GP)=='452a627e44b705946038d8876c4fad843a0cc03eff8893b9068c86600de18053'
 d=json.loads((P/'data.json').read_text());assert d==compute()
 assert len(d['all378_prospective_mode_pair_guards'])==378
 out={'status':'CROSS_MODE_ANY_COMMUTING_FLAG5_PAIR_EXCLUSION_SUPPORT_PASS','data_sha256':DATA,'source_sha256':sha(Path(__file__)),
  'actual_FLAG_inputs':21,'complete_commuting_edges':42,'two_family_profile_pairs':9,'individual_trigger_assignments':36,
  'prospective_point_pair_guards':378,'prospective_radical_pair_guards':378,'disjoint_FLAG_cliques':7,'any_trigger_locations_upper':7,
  'solver_calls':0,'formal_pending':True,'global_rank19_claim':False,'seconds':time.monotonic()-st}
 (P/'verification.json').write_text(json.dumps(out,indent=2)+'\n');print(json.dumps(out,indent=2))
if __name__=='__main__':main()
