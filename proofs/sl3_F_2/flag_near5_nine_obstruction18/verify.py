"""Finite supports for the rank-two/point-floor FLAG nine-weight proof."""
from pathlib import Path
import json,itertools,hashlib,importlib.util,time
P=Path(__file__).resolve().parent;B=P.parent
sha=lambda p:hashlib.sha256(p.read_bytes()).hexdigest()
def span(xs):
 s={0}
 for x in xs:s|={y^x for y in list(s)}
 return s
def dot(a,b):return (a&b).bit_count()%2
def mat(a,c):return sum((a>>i&1)*(c>>j&1)<<(3*i+j) for i,j in itertools.product(range(3),repeat=2))
def evaluate(M,v):return sum(sum((M>>(3*i+j)&1)*(v>>j&1) for j in range(3))%2<<i for i in range(3))
def main():
 st=time.monotonic();D=json.loads((P/'data.json').read_text());assert D['dependencies']=={n:{'data_sha256':sha(B/n/'data.json'),'source_sha256':sha(B/n/'verify.py')} for n in D['dependencies']}
 S=span([10,68,160]);Ps=sorted({tuple(sorted(span(t))) for t in itertools.combinations(range(1,8),2)});assert [r['plane'] for r in D['plane_alternating_intersections']]==[list(p) for p in Ps]
 for r in D['plane_alternating_intersections']:
  H=set(r['plane']);v=r['annihilator'];assert {v}=={v for v in range(1,8) if all(not dot(v,h) for h in H)}
  assert span(evaluate(M,v) for M in S)==H
  T=S&span(mat(a,c) for a,c in itertools.product(H,range(8)));assert sorted(T)==r['alternating_intersection'] and len(T)==2
  assert len({tuple(sorted(span(evaluate(M,z) for M in S))) for z in range(1,8) if z!=v})==6
 AP=B/'cross_mode_rank4_18/verify.py';sp=importlib.util.spec_from_file_location('actual',AP);A=importlib.util.module_from_spec(sp);sp.loader.exec_module(A);U=[2,32,64]
 def app(v):
  y=0
  for i,a in enumerate(U):
   if v>>i&1:y^=a
  return y
 def rec(x):
  rows=[sum(sum((x>>i&1)*A.T[i][j][k] for i in range(8))%2<<k for k in range(8)) for j in range(8)];rank=len(span(rows)).bit_length()-1;X=A.actual(x);xr=len(span([(X>>(3*i))&7 for i in range(3)])).bit_length()-1;typ='FLAG' if xr==1 and A.mul(X,X)==0 else ('SEM' if rank==4 else 'REG');return {'physical_input':x,'contraction_rank':rank,'type':typ}
 pairs=[{'quotient_input':v,'zero_shift':rec(app(v)),'x_shift':rec(app(v)^1)} for v in range(1,8)];assert pairs==D['actual_point_pairs'];both=[r for r in pairs if r['zero_shift']['contraction_rank']+r['x_shift']['contraction_rank']<=9];assert len(both)==2 and {r['quotient_input'] for r in both}=={1,2} and all(r['zero_shift']['type']==r['x_shift']['type']=='FLAG' for r in both)
 count=0
 for j,e in itertools.product(range(5),range(2)):
  aw=[j+5*e,j+5*(1-e)]
  for bw in ([4,5],[5,4]):
   # Either A breaks the minimum4, or it is tight4 opposite B<6.
   assert min(aw)<4 or any(a==4 and b<6 for a,b in zip(aw,bw));count+=1
 for k in range(10,14):assert 13-k<4
 assert D['flag_records']==json.loads((B/'flag_near5_live_profile18/data.json').read_text())['flag_records']
 report={'status':'FLAG_NEAR5_NINE_AND_HIGH_SUPPORT_PASS','data_sha256':sha(P/'data.json'),'source_sha256':sha(P/'verify.py'),'plane_intersections':7,'actual_point_rank_type_pairs':7,'both_rank4_pairs_are_FLAG':2,'scalar_nine_cases':count,'high_middle_weights_force_opposite_rank3':[10,11,12,13],'higher_branch_not_excluded':True,'global_rank19_claim':False,'formal_pending':True,'seconds':time.monotonic()-st};(P/'verification.json').write_text(json.dumps(report,indent=2)+'\n');print(json.dumps(report,indent=2))
if __name__=='__main__':main()
