"""Read-only geometry/controls replay; never mutate inherited proof data."""
from pathlib import Path
import hashlib, importlib.util, json, collections
HERE=Path(__file__).resolve().parent
ROOT=HERE.parents[2]
def sha(p):return hashlib.sha256(p.read_bytes()).hexdigest()
SOURCE=ROOT/'proofs/sl3_F_2/minimal_restriction_live18/data.json'
SOURCE_SHA='d75ef3d7ddc71e3e4bb907d574323cb3b58ce861449105fe154fba7b61ed9482'
s=importlib.util.spec_from_file_location('RadicalActual',ROOT/'proofs/sl3_F_2/minimal_restriction_live18/verify.py')
Q=importlib.util.module_from_spec(s);s.loader.exec_module(Q)
def main():
 assert sha(SOURCE)==SOURCE_SHA
 inherited=json.loads(SOURCE.read_text());directions=inherited['directions']
 assert len(directions)==255
 groups={}
 for rec in directions:
  x=rec['x'];rows=Q.contraction(x);d=Q.Q.rank(rows)
  wb=rec['radical_basis'];W=[y for y in range(256) if all(not Q.dot(row,y) for row in rows)]
  assert x in W and d==rec['slice_rank']
  assert wb==Q.Q.basis(W)
  rho=rec['restriction_rank_lower'];assert 19<rho+2*d
  if d==6:
   pencil=Q.P[tuple(y for y in W if y)]
   assert pencil['rank']==rho and pencil['witness']==rec['pencil_witness']
  key=(tuple(wb),rho)
  groups.setdefault(key,{'radical_basis':wb,'restriction_rank_lower':rho,'strict_live_threshold':rho+1,'directions':[]})['directions'].append(x)
 group_list=sorted(groups.values(),key=lambda q:(len(q['radical_basis']),q['radical_basis']))
 paths=[ROOT/'data/D19_F2.json']+sorted((ROOT/'results/sl3_F_2/upper_neighborhood_20261013/witnesses').glob('walk_r19_job*.json'))
 gram=[sum(Q.Q.tr(Q.Q.mul(a,b))<<j for j,b in enumerate(Q.Q.MAT)) for a in Q.Q.MAT]
 controls=[];counts=collections.Counter()
 for path in paths:
  terms=[]
  for term in json.loads(path.read_text())['terms']:
   c=Q.pack(term['c']);terms.append([Q.pack(term['a']),Q.pack(term['b']),sum(Q.dot(g,c)<<i for i,g in enumerate(gram))])
  assert len(terms)==19
  assert all(Q.T[i][j][k]==sum((a>>i&1)*(b>>j&1)*(c>>k&1) for a,b,c in terms)%2 for i in range(8) for j in range(8) for k in range(8))
  minima=collections.Counter();pairs=0
  for rec in directions:
   x=rec['x'];rho=rec['restriction_rank_lower'];d=rec['slice_rank'];wb=rec['radical_basis']
   wt=[sum(Q.dot(t[m],x) for t in terms) for m in range(3)]
   live=[sum(any(Q.dot(t[m],w) for w in wb) for t in terms) for m in range(3)]
   assert all(v>=d for v in wt) and all(v>=rho for v in live)
   for m,n in ((0,1),(0,2),(1,2)):
    assert live[m]>=rho+1 or live[n]>=rho+1
    pairs+=1
   minima[sum(v==rho for v in live)]+=1
   counts[(rec['type'],sum(v==rho for v in live))]+=1
  controls.append({'path':str(path.relative_to(ROOT)),'sha256':sha(path),'tensor_cells_checked':512,'pair_conditions_checked':pairs,'number_of_minimum_live_families_histogram':dict(minima)})
 out={'term_limit':19,'generic_condition':'r < rho + 2*d','pair_modes':[[0,1],[0,2],[1,2]],'inherited_source':str(SOURCE.relative_to(ROOT)),'inherited_source_sha256':SOURCE_SHA,'directions':directions,'radical_groups':group_list}
 (HERE/'data.json').write_text(json.dumps(out,indent=2)+'\n')
 report={'status':'GEOMETRY_AND_ALL_NINETEEN_TERM_PAIR_CONTROLS_VERIFIED','source_sha256':SOURCE_SHA,'data_sha256':sha(HERE/'data.json'),'verifier_sha256':sha(Path(__file__)),'direction_count':len(directions),'shared_radical_count':len(group_list),'shared_radical_types':dict(collections.Counter((len(q['radical_basis']),q['restriction_rank_lower']) for q in group_list)) if False else {str(k):v for k,v in collections.Counter((len(q['radical_basis']),q['restriction_rank_lower']) for q in group_list).items()},'controls':controls,'type_minimum_histogram':{str(k):v for k,v in counts.items()},'formal_admission_pending':True,'new_global_rank_bound':False}
 (HERE/'verification.json').write_text(json.dumps(report,indent=2)+'\n')
 print(json.dumps({k:v for k,v in report.items() if k!='controls'},indent=2))
if __name__=='__main__':main()
