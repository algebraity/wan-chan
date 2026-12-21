"""Small actual rank-six projections and complete SEM near-five P5 preimages."""
from pathlib import Path
from itertools import product
from collections import Counter
import importlib.util,json,hashlib,time,sys
HERE=Path(__file__).resolve().parent;ROOT=HERE.parents[2];P=HERE.parent
s=importlib.util.spec_from_file_location('core',P/'semisimple_minimal12_tight4_restriction_cover18/verify.py');B=importlib.util.module_from_spec(s);s.loader.exec_module(B);A=B.A;dot=A.dot

def sha(p):return hashlib.sha256(p.read_bytes()).hexdigest()
def deps():
 return {str((P/n).relative_to(ROOT)):sha(P/n)for n in ['semisimple_minimal12_tight4_restriction_cover18/verify.py','semisimple_minimal12_tight4_remainder_ranks18/data.json','radical_live_pairs19/data.json','alternating_three_rankone_superspaces_F2/data.json','alternating_three_rank5_F2/data.json','rank4_tight_frames18/frames.json','semisimple_centralizer_rank12_witness/data.json']}

def dual(gs,t,n):
 piv={};mask=(1<<n)-1
 for a,b in [(g,0)for g in gs]+[(t,1)]:
  r=a|(b<<n)
  while r&mask:
   p=((r&mask)&-(r&mask)).bit_length()-1
   if p not in piv:piv[p]=r;break
   r^=piv[p]
  if r==1<<n:return None
 z=0
 for p in sorted(piv,reverse=True):
  if dot(piv[p]&mask,z)^((piv[p]>>n)&1):z|=1<<p
 assert all(not dot(g,z)for g in gs)and dot(t,z)
 return z

def projections(old=None):
 r1=[sum((a>>i&1)*(b>>j&1)<<(3*i+j)for i,j in product(range(4),range(3)))for a in range(1,16)for b in range(1,8)];assert len(set(r1))==105;out=[]
 for c in range(1,16):
  cb=B.basis([v for v in range(1,16)if not dot(c,v)]);inp=[A.app(B.Z,v)for v in cb];ts=[sum(A.tau(w,a,z)<<(3*i+j)for i,a in enumerate(B.Z)for j,z in enumerate(inp))for w in A.W];S=A.span(ts);assert len(S)==16;leaves=[]
  for gi,g in enumerate(r1):
   E=S|{v^g for v in S};pts=[z for z in r1 if z in E]
   if old is None:
    rows=[(j,dual(pts,t,12))for j,t in enumerate(ts)];j,h=next((j,h)for j,h in rows if h is not None);r={'rank1_extension_index':gi,'target_slice':j,'separator12':h}
   else:r=old[c-1]['leaves'][gi];assert r['rank1_extension_index']==gi
   j,h=r['target_slice'],r['separator12'];assert 0<=j<4 and 0<h<1<<12 and dot(h,ts[j])and all(not dot(h,z)for z in pts);leaves.append(r)
  out.append({'C_Z_line':c,'C_input_basis3':cb,'actual_slice_matrices12':ts,'leaves':leaves})
 return out

def solve(gs,t):
 piv={}
 for i,g in enumerate(gs):
  h=1<<i
  while g:
   p=g.bit_length()-1
   if p not in piv:piv[p]=(g,h);break
   g^=piv[p][0];h^=piv[p][1]
 v=t;z=0
 for p,(g,h)in sorted(piv.items(),reverse=True):
  if v>>p&1:v^=g;z^=h
 assert v==0 and A.app(gs,z)==t
 return z

def pairs():
 out=[];targets=[sum(A.tau(b,a,w)<<(3*i+j)for i,b in enumerate(B.U)for j,a in enumerate(B.U))for w in A.Q]
 for m in range(1,8):
  qs=[q for q in range(1,8)if q!=m];core=[(q,q^m)for q in qs];lists=[sorted(core+[(q,q^m)])for q in qs]
  for missing in qs:
   bs=[r for r in core if r[0]!=missing];lists +=[sorted(bs+[(q,q^m)]*2)for q in qs if q!=missing];qq=[q for q in qs if q!=missing];lists +=[sorted(bs+[(qq[i],qq[i]^m),(qq[j],qq[j]^m)])for i in range(5)for j in range(i+1,5)]
  assert len(lists)==96
  for rs in lists:
   gs=[B.outer(q,a,3)for q,a in rs];assert B.rank(gs)==5;ks=B.kernel(gs,9);assert len(ks)==2;part=[solve(gs,t)for t in targets];assert B.rank(part)==3 and B.rank(part+ks)==5;assert all(A.app(gs,r)==t for r,t in zip(part,targets));out.append({'m':m,'q_a_rows':[list(r)for r in rs],'kernel_basis7':ks,'C_full_particular_rows7':part})
 assert len(out)==672 and len({(r['m'],tuple(tuple(z)for z in r['q_a_rows']))for r in out})==672
 return out

def controls(ps):
 d=json.loads((P/'semisimple_centralizer_rank12_witness/data.json').read_text());first=d['first_covectors4'];K=[t for t,q in enumerate(first)if q&4];R=[t for t in range(12)if t not in K];assert len(K)==5;keys={tuple(tuple(z)for z in r['q_a_rows'])for r in ps};out=[]
 for z in d['algorithms']:
  aa=[r[0]for r in z['opposite_covectors8']];cc=[r[1]for r in z['opposite_covectors8']];assert all(not dot(aa[t],w)for t in K for w in A.W);assert B.rank([cc[t]for t in R])==5
  assert all(sum(dot(q,1<<i)*dot(a,1<<j)*dot(c,1<<k)for q,a,c in zip(first,aa,cc))%2==A.tau(w,1<<j,1<<k)for i,w in enumerate(A.W)for j,k in product(range(8),repeat=2))
  rows=sorted((sum(dot(first[t],v)<<i for i,v in enumerate([1,2,8])),sum(dot(aa[t],v)<<i for i,v in enumerate(B.U)))for t in R);live=sum(bool(a)for q,a in rows)
  if live==7:assert tuple(rows)in keys
  out.append({'source_affine_parameter':z['source_affine_parameter'],'C_R_rank':5,'A_R_projected_live':live,'matches_global_672_cover':live==7})
 assert len(out)==36 and sum(r['matches_global_672_cover']for r in out)==4
 return out

def main():
 st=time.monotonic();freeze='--freeze'in sys.argv;old=None if freeze else json.loads((HERE/'data.json').read_text());pr=projections(None if freeze else old['all15_actual_projection_obstructions']);ps=pairs();cs=controls(ps);rank2=[x for x in range(256)if B.rank([x>>(2*i)&3 for i in range(4)])==2];assert len(rank2)==210
 # Every binary quadratic product has at most two distinct linear factors.
 polys={}
 for a,b in product(range(1,8),repeat=2):
  z=0
  for i,j in product(range(3),repeat=2):
   if(a>>i&1)and(b>>j&1):z^=1<<([0,1,2][i]if i==j else{(0,1):3,(0,2):4,(1,2):5}[tuple(sorted((i,j)))])
  polys.setdefault(z,set()).update([a,b])
 assert all(len(v)<=2 for v in polys.values())
 f=next(r for r in json.loads((P/'rank4_tight_frames18/frames.json').read_text())['cases']if r['x']==64);A.check_maps(f['point_transport_witnesses'])
 d={'scope':'NecessarySEM12point5nearorientationC_Rfullrank5and672projectedpairs/full14bitCpreimages;notexclusion','dependencies':deps(),'verifier_sha256':sha(HERE/'verify.py'),'all15_actual_projection_obstructions':pr,'all672_projected_pairs_and_full_preimages':ps,'rank2_Z_kernel_coefficients8':rank2,'all36_genuine_local_controls':cs}
 if freeze:(HERE/'data.json').write_text(json.dumps(d,indent=2)+'\n')
 else:assert d==old
 r={'status':'SEM12_NEAR5_REMAINDER_RANK5_NORMAL_FORM_PASS','data_sha256':sha(HERE/'data.json'),'source_sha256':sha(HERE/'verify.py'),'projection_separator_cases':1575,'formal_product_cases':49,'projected_pair_multisets':672,'full_C_R_affine_bits':14,'rank2_Z_coefficient_matrices':210,'genuine_local_controls':36,'controls_matching_global_live_condition':4,'noFLAG5_used':False,'global_minimum_six_assumed':False,'solver_calls':0,'formal_pending':True,'seconds':time.monotonic()-st};(HERE/'verification.json').write_text(json.dumps(r,indent=2)+'\n');print(json.dumps(r,indent=2))
if __name__=='__main__':main()
