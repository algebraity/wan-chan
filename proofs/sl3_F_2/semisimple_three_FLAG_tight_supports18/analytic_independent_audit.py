"""Agent2 direct packed-matrix review; no primary verifier import."""
from pathlib import Path
from itertools import product
import json,hashlib,time
P=Path(__file__).resolve().parent
DP='0d1d28e3d4dfcfcf79f1fdb989abc5d56ce4f535f3c4eae404ae4cfe573fb0c1';SP='89c24c8aaac0526062148b57623afdeef945c1ec9dabf093a7141ca84f49a5a8'
def sha(p):return hashlib.sha256(p.read_bytes()).hexdigest()
def dot(a,b):return (a&b).bit_count()&1
def span(bs):
 out={0}
 for b in bs:out|={v^b for v in tuple(out)}
 return out
MAT=[2,4,8,32,64,128,17,272]
def mat(x):
 r=0
 for i,b in enumerate(MAT):
  if x>>i&1:r^=b
 return r

def mul(a,b):return sum((sum((a>>(3*i+k)&1)*(b>>(3*k+j)&1) for k in range(3))&1)<<(3*i+j) for i,j in product(range(3),repeat=2))
def tau(a,b,c):
 r=mul(mat(a),mul(mat(b),mat(c))^mul(mat(c),mat(b)));return ((r>>0)^(r>>4)^(r>>8))&1

def main():
 st=time.monotonic();assert sha(P/'data.json')==DP and sha(P/'verify.py')==SP;d=json.loads((P/'data.json').read_text());rows={x:[sum(tau(x,1<<i,1<<j)<<j for j in range(8)) for i in range(8)] for x in range(1,256)};rads={x:{v for v in range(256) if all(not dot(r,v) for r in rs)} for x,rs in rows.items()};flags={x for x in rows if len(span(rows[x]))==16 and mul(mat(x),mat(x))==0};sems={x for x in rows if len(span(rows[x]))==16 and mul(mat(x),mat(x))==mat(x)};assert sems==set(d['sem_inputs']) and flags==set(d['FLAG_inputs']);pairs=0
 for r in d['all28_SEM_records']:
  x=r['sem_input'];assert span(r['radical_basis'])==rads[x];F=sorted(flags&rads[x]);assert F==r['FLAG_inputs'] and F[0]^F[1]^F[2]==x
  for y,bs in zip(F,r['FLAG_radical_bases']):assert span(bs)==rads[y]
  for p in r['pairs']:
   y,z=p['FLAG_pair'];rr=rads[y]&rads[z];im={a for a in range(256) if all(not dot(a,w) for w in rads[y]|rads[z])};assert sorted(rr)==p['radical_intersection']==[0,x];assert sorted(im)==p['common_image_covectors']==[0,r['trace_dual_covector']];assert len(span(rows[y^z]))==64;pairs+=1
 assert pairs==84
 out={'status':'ANALYTIC_INDEPENDENT_SUPPORT_GEOMETRY_PASS','data_sha256':DP,'source_sha256':SP,'audit_sha256':sha(Path(__file__)),'actual_contraction_cells':16320,'SEM_records':28,'FLAG_pairs':pairs,'generic_dual_vector_proof_reviewed':True,'new_noFLAG5_premise_used':False,'global_rank_claim':False,'seconds':time.monotonic()-st};(P/'analytic_independent_audit.json').write_text(json.dumps(out,indent=2)+'\n');print(json.dumps(out,indent=2))
if __name__=='__main__':main()
