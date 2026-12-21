"""Exact shared-matrix enumeration for all four three-tight representatives."""
from pathlib import Path
import collections,hashlib,importlib.util,itertools,json,time
HERE=Path(__file__).resolve().parent;ROOT=HERE.parents[2]
SOURCE=ROOT/'.work/analytic/regular_extension14_bare_query.py'
s=importlib.util.spec_from_file_location('BareOrbit14',SOURCE)
H=importlib.util.module_from_spec(s);s.loader.exec_module(H);Q=H.Q

def sha(p):return hashlib.sha256(p.read_bytes()).hexdigest()
def mv(M,x):return sum(Q.dot(row,x)<<i for i,row in enumerate(M))
def outer(b,c):return [c if b>>i&1 else 0 for i in range(8)]
def add(A,B):return [a^b for a,b in zip(A,B)]
def pack(M):return sum(x<<(8*i) for i,x in enumerate(M))
def candidates(i,j,count):
 A=H.contraction(H.OUTSIDE[i]);B=H.contraction(H.OUTSIDE[j])
 L=[p for p in range(256) if all(not Q.dot(p,z) for t in (i,j) for z in H.RADICALS[t])]
 assert len(L)==16
 preA={mv(A,q):q for q in range(256)};preB={mv(B,q):q for q in range(256)}
 out={};frames=[]
 if count==1:
  for b,c in itertools.product(L[1:],repeat=2):
   if Q.dot(c,preA[b])==Q.dot(c,preB[b])==1:
    N=outer(b,c);out[pack(N)]=N;frames.append({'b':[b],'c':[c],'matrix':pack(N)})
 else:
  assert count==2
  for b1,b2 in itertools.permutations(L[1:],2):
   c1s=[c for c in L if Q.dot(c,preA[b1])==Q.dot(c,preB[b1])==1 and Q.dot(c,preA[b2])==Q.dot(c,preB[b2])==0]
   c2s=[c for c in L if Q.dot(c,preA[b1])==Q.dot(c,preB[b1])==0 and Q.dot(c,preA[b2])==Q.dot(c,preB[b2])==1]
   for c1,c2 in itertools.product(c1s,c2s):
    N=add(outer(b1,c1),outer(b2,c2));out[pack(N)]=N;frames.append({'b':[b1,b2],'c':[c1,c2],'matrix':pack(N)})
 assert (len(frames),len(out))==((48,48) if count==1 else (192,32))
 for N in out.values():assert Q.rank2(N)==count and Q.rank2(add(A,N))==Q.rank2(add(B,N))==6-count
 return {'inputs':[H.OUTSIDE[i],H.OUTSIDE[j]],'count':count,'allowed_vectors':L,'frame_count':len(frames),'frames':frames,'matrices':[N for _,N in sorted(out.items())]}

def main():
 start=time.monotonic();data=[];counts=[]
 for case in range(4):
  pat=H.PATTERNS[case];edges=collections.Counter()
  for color,(n,k) in enumerate(zip(pat['counts'],pat['alpha_ones_by_color']),1):
   for a in [0]*(n-k)+[1]*k:edges[tuple(i for i in range(4) if a^Q.dot(color,i))]+=1
  tight=[i for i,w in enumerate(pat['outside_weights']) if w==6]
  p=next(i for i in tight if all(edges[tuple(sorted((i,j)))]==2 for j in tight if j!=i))
  q,r=[i for i in tight if i!=p]
  assert edges[tuple(sorted((q,r)))]==1
  Ds=[candidates(p,q,2),candidates(p,r,2),candidates(q,r,1)]
  Ms=[H.contraction(H.OUTSIDE[i]) for i in (p,q,r)]
  pairs=[];endpoint_pass=0;both_pass=0
  for ia,A in enumerate(Ds[0]['matrices']):
   for ib,B in enumerate(Ds[1]['matrices']):
    N=add(A,B)
    if Q.rank2(N)!=4 or Q.rank2(add(Ms[0],N))!=2:continue
    pairs.append([ia,ib])
    for C in Ds[2]['matrices']:
     L=add(A,C);R=add(B,C)
     lgood=Q.rank2(L)==3 and Q.rank2(add(Ms[1],L))==3
     rgood=Q.rank2(R)==3 and Q.rank2(add(Ms[2],R))==3
     endpoint_pass+=lgood
     both_pass+=lgood and rgood
  assert len(pairs)==16 and both_pass==0
  row={'case_index':case,'pattern':pat,'central_and_endpoint_indices':[p,q,r],'central_and_endpoint_inputs':[H.OUTSIDE[i] for i in (p,q,r)],'contraction_rows':Ms,'radicals':[H.RADICALS[i] for i in (p,q,r)],'edges':[[list(e),n] for e,n in sorted(edges.items())],'candidate_data':Ds,'central_pairs':pairs,'central_pair_tests':1024,'central_pairs_passing':len(pairs),'endpoint_tests':len(pairs)*48,'first_endpoint_pass':endpoint_pass,'both_endpoints_pass':both_pass}
  data.append(row);counts.append({k:row[k] for k in ('case_index','central_and_endpoint_inputs','central_pairs_passing','endpoint_tests','first_endpoint_pass','both_endpoints_pass')})
 (HERE/'data.json').write_text(json.dumps({'scope':'Conditional orbit14 first-family R13/T8 three-tight contradiction','bare_source_sha256':sha(SOURCE),'cases':data},indent=2)+'\n')
 out={'status':'ALL_FOUR_THREE_TIGHT_MATRIX_OBSTRUCTIONS_VERIFIED','cases':counts,'central_pair_tests':4096,'endpoint_tests':3072,'elapsed_seconds':time.monotonic()-start,'data_sha256':sha(HERE/'data.json'),'verifier_sha256':sha(Path(__file__)),'formal_coverage_pending':True,'new_global_rank_bound':False}
 (HERE/'verification.json').write_text(json.dumps(out,indent=2)+'\n');print(json.dumps(out,indent=2))
if __name__=='__main__':main()
