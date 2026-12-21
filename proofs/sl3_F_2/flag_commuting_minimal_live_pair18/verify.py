"""Actual pair geometry and seven FLAG clique supports; no solver."""
from pathlib import Path
import itertools,json,hashlib,time,importlib.util
P=Path(__file__).resolve().parent;B=P.parent
sha=lambda p:hashlib.sha256(p.read_bytes()).hexdigest()
def span(xs):
 s={0}
 for x in xs:s|={y^x for y in list(s)}
 return s
def dot(a,b):return (a&b).bit_count()%2
def main():
 st=time.monotonic();D=json.loads((P/'data.json').read_text());assert D['dependencies']=={n:{'data_sha256':sha(B/n/'data.json'),'source_sha256':sha(B/n/'verify.py')} for n in D['dependencies']};F=D['flag_records'];AP=B/'cross_mode_rank4_18/verify.py';sp=importlib.util.spec_from_file_location('actual',AP);G=importlib.util.module_from_spec(sp);sp.loader.exec_module(G)
 expected=[]
 for f,g in itertools.combinations(F,2):
  x,y=f['x'],g['x'];X,Y=G.actual(x),G.actual(y)
  if G.mul(X,Y)!=G.mul(Y,X):continue
  assert y in span(f['radical_basis']) and x in span(g['radical_basis']);z=x^y;M=[sum(sum((z>>i&1)*G.T[i][j][k] for i in range(8))%2<<k for k in range(8)) for j in range(8)];assert len(span(M))==16
  expected.append({'x':x,'y':y,'z':z,'Wx_basis':f['radical_basis'],'Wy_basis':g['radical_basis']})
 assert expected==D['unordered_commuting_FLAG_pairs'] and len(expected)==42
 # Direct rank-one FLAG matrix Segre rows, independent of an orbit classifier.
 cliques=[]
 for u in range(1,8):
  flags=[]
  for v in range(1,8):
   if dot(u,v):continue
   X=sum((u>>i&1)*(v>>j&1)<<(3*i+j) for i,j in itertools.product(range(3),repeat=2));xs=[f['x'] for f in F if G.actual(f['x'])==X];assert len(xs)==1;flags.append(xs[0])
  assert len(flags)==3 and all(tuple(sorted((x,y))) in {(r['x'],r['y']) for r in expected} for x,y in itertools.combinations(flags,2));cliques.append(flags)
 assert sorted(x for c in cliques for x in c)==[f['x'] for f in F] and len(cliques)==7
 assert 18-5-5==8<10 and D['generic_conditional_middle_weight_upper_if_two_minima']==8 and D['minimal_FLAG_radical_count_per_family_upper']==7
 assert D['prospective_positive_pair_guards']==42*3==126
 out={'status':'FLAG_COMMUTING_MINIMAL_LIVE_PAIR_SUPPORT_PASS','data_sha256':sha(P/'data.json'),'source_sha256':sha(P/'verify.py'),'actual_commuting_FLAG_pairs':42,'nonzero_rank4_sum_inputs':42,'seven_FLAG_clique_partition_checked':True,'prospective_positive_guards':126,'radical_intersection_dimension_not_used':True,'global_rank19_claim':False,'formal_pending':True,'production_admitted':False,'seconds':time.monotonic()-st};(P/'verification.json').write_text(json.dumps(out,indent=2)+'\n');print(json.dumps(out,indent=2))
if __name__=='__main__':main()
