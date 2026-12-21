"""Agent2 independent packed-matrix supports of the FLAG weight8 argument."""
from pathlib import Path
import json,hashlib,time,itertools,importlib.util
P=Path(__file__).resolve().parent;B=P.parent
sha=lambda p:hashlib.sha256(p.read_bytes()).hexdigest()
def span(xs):
 s={0}
 for x in xs:s|={y^x for y in list(s)}
 return s
def dot(a,b):return (a&b).bit_count()%2
def mat(a,c):return sum((a>>i&1)*(c>>j&1)<<(3*i+j) for i,j in itertools.product(range(3),repeat=2))
def sigma(m):return sum((m>>(3*i+i)&1)<<i for i in range(3))|sum(((m>>(3*i+j)&1)^(m>>(3*j+i)&1))<<(3+k) for k,(i,j) in enumerate(itertools.combinations(range(3),2)))
def app(H,x):
 y=0
 for i,h in enumerate(H):
  if x>>i&1:y^=h
 return y
def main():
 st=time.monotonic();files=[P/'data.json',P/'verify.py'];pins=[sha(p) for p in files];D=json.loads(files[0].read_text());S=span([10,68,160]);Ps=sorted({tuple(sorted(span(t))) for t in itertools.combinations(range(1,8),2)});assert D['planes']==[list(p) for p in Ps]
 assert D['dependencies']=={n:{'data_sha256':sha(B/n/'data.json'),'source_sha256':sha(B/n/'verify.py')} for n in D['dependencies']}
 assert [(tuple(r['P']),tuple(r['Q'])) for r in D['all_ordered_plane_intersections']]==list(itertools.product(Ps,repeat=2))
 for r in D['all_ordered_plane_intersections']:
  block=span(mat(a,c) for a,c in itertools.product(r['P'],r['Q']));inter=block&S;assert len(block)==16 and sorted(inter)==r['alternating_intersection'] and len(inter)==(2 if r['P']==r['Q'] else 1)
 for r in D['all_shared_plane_formal_preimages']:
  H=set(r['P']);K=span(mat(a,c) for a,c in itertools.product(H,H));images={sigma(m) for m in K};assert sorted(images)==r['quadratic_image'] and len(images)==8
  E=span(list(S)+list(K));assert len(E)==64 and E=={m for m in range(512) if sigma(m) in images}
  points=[{'a':a,'c':c,'matrix':mat(a,c)} for a,c in itertools.product(range(1,8),repeat=2) if sigma(mat(a,c)) in images];assert points==r['rankone_preimages'] and {(r['a'],r['c']) for r in points}==set(itertools.product(H-{0},repeat=2));assert span(p['matrix'] for p in points)==K and not S<=K
 ap=B/'cross_mode_rank4_18/verify.py';sp=importlib.util.spec_from_file_location('actual',ap);A=importlib.util.module_from_spec(sp);sp.loader.exec_module(A)
 def ranktype(x):
  rows=[sum(sum((x>>i&1)*A.T[i][j][k] for i in range(8))%2<<k for k in range(8)) for j in range(8)];X=A.actual(x);flag=len(span([(X>>(3*i))&7 for i in range(3)]))==2 and A.mul(X,X)==0;return len(span(rows)).bit_length()-1,'FLAG' if flag else 'OTHER'
 for r in D['canonical_paired_input_floors']:
  v=r['quotient_input'];ys=[app([2,32,64],v),app([2,32,64],v)^1];rt=[ranktype(y) for y in ys];assert r['physical_inputs']==ys and r['ranks']==[p[0] for p in rt] and r['types']==[p[1] for p in rt]
 allowed=[r['quotient_input'] for r in D['canonical_paired_input_floors'] if sum(r['ranks'])<=8];assert allowed==D['allowed_plane_annihilators']==[1,2]
 pairchecks=0
 for r in D['all_actual_FLAG_radical_pair_types']:
  for p in r['pairs']:
   rt=[ranktype(y) for y in p['inputs']];assert p['ranks']==[q[0] for q in rt] and p['types']==[q[1] for q in rt]
   if sum(p['ranks'])<=8:assert p['ranks']==[4,4] and p['types']==['FLAG','FLAG']
   pairchecks+=1
 assert pairchecks==147 and len(D['all_actual_FLAG_radical_pair_types'])==21
 for r in D['opposite_paired_weights']:
  j,e=r['R_weight'],r['I_line_value'];assert r['weights']==[j+5*e,j+5*(1-e)] and min(r['weights'])<=5
 assert [r['R_weight'] for r in D['opposite_paired_weights']]==[j for j in range(6) for _ in range(2)]
 assert pins==[sha(p) for p in files]
 out={'status':'ANALYTIC_INDEPENDENT_FLAG_NEAR5_EIGHT_PASS','primary_data_sha256':pins[0],'primary_source_sha256':pins[1],'ordered_plane_intersections':49,'shared_plane_formal_preimages':7,'all_actual_FLAG_point_pairs':147,'scalar_pair_cases':12,'classifier_free_dimension_argument_reviewed':True,'zero_R_opposite_factors_permitted':True,'primary_artifacts_unchanged':True,'global_rank19_claim':False,'seconds':time.monotonic()-st};(P/'analytic_independent_audit.json').write_text(json.dumps(out,indent=2)+'\n');print(json.dumps(out,indent=2))
if __name__=='__main__':main()
