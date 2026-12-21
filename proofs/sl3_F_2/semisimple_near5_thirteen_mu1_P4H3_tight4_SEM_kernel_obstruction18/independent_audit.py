"""Independent array3x3/complete full-product-set/actual inner transport audit."""
from pathlib import Path
from itertools import product,combinations
from collections import Counter
import hashlib,importlib.util,json,time
H=Path(__file__).resolve().parent;P=H.parent;ROOT=H.parents[2]
DATA='d0cd19a54858b9d58987c44b11c12343a03a7be7c8e455fb1c19fc561b6346b1';SOURCE='021ff80717e35514681ed6d622612074ac7c4e8f061f0042a08de346d7e7897a';ACT='12d5504711889aa56cf9970579c7476a4fe406e1974d08e322b5cc9550f1f1ef'
def sha(p):return hashlib.sha256(p.read_bytes()).hexdigest()
def xor(vs):
 z=0
 for v in vs:z^=v
 return z
def bas(A,vs):
 bb=[]
 for v in sorted(vs):
  if A.rank(bb+[v])>len(bb):bb.append(v)
 return bb
def outer(a,c):return sum(c<<(8*i)for i in range(8)if a>>i&1)
def coef(A,aa,bb,cc,u,v,w):return sum(A.dot(a,u)*A.dot(b,v)*A.dot(c,w)for a,b,c in zip(aa,bb,cc))%2
def main():
 st=time.monotonic();assert sha(H/'data.json')==DATA and sha(H/'verify.py')==SOURCE
 af=P/'sem12_three_FLAG4_obstruction18/independent_audit.py';assert sha(af)==ACT
 s=importlib.util.spec_from_file_location('SEM_product_audit_actual',af);A=importlib.util.module_from_spec(s);s.loader.exec_module(A)
 d=json.loads((H/'data.json').read_text())
 for rel,pin in d['immutable_dependencies'].items():assert sha(ROOT/rel)==pin
 X,Y=64,128;WB=[1,4,64,128];DB=[1,4,128];W=set(A.radical(X));D=set(A.span(DB));N=set(A.span(A.rows(X)));Ay=set(A.span(A.rows(Y)));L=D&Ay;Ny=N&Ay;Sy={q^p for q,p in product(D,Ay)};pts={q for q in Sy if A.dot(q,Y)};assert len(pts)==16 and len(L)==len(Ny)==4
 my=sum(q<<(8*i)for i,q in enumerate(A.rows(Y)));candidates=d['all8008_full_point_one_six_subsets'];expected=set(combinations(sorted(pts),6));assert len(candidates)==8008 and{tuple(z[0])for z in candidates}==expected
 grams=[];ch=Counter()
 for cs,out in candidates:
  if out[0]=='NONZERO_FULL_COLUMN_SUM':assert 0<=out[1]<8 and xor(cs)>>out[1]&1
  elif out[0]=='EXTRA_FULL_COLUMN_RELATION':assert 0<out[1]<63 and not A.lin(cs,out[1])and not xor(cs)
  elif out[0]=='ACTUAL_FULL_GRAM_COEFFICIENT_DIFFERS':assert not xor(cs)and 0<=out[1]<64 and(xor(outer(q,q)for q in cs)^my)>>out[1]&1
  else:assert out==['RETAINED_COMPLETE_FULL_SIX_FRAME']and not xor(cs)and A.rank(cs)==5 and xor(outer(q,q)for q in cs)==my;grams.append(cs)
  ch[out[0]]+=1
 assert len(grams)==16 and grams==d['all16_full_Gram_six_frames']and dict(ch)==d['full_candidate_census']
 records=d['all1536_full_R_models_and_negative_certificates'];assert len(records)==1536
 seen=set();hist=Counter();minors=0;pairmatrices=0
 for r in records:
  alpha,beta=r['alpha_D'],r['beta_D'];hab,hac,gi=r['full_hAB'],r['full_hAC'],r['full_B_six_frame_index'];assert alpha in L-{0}and beta in L-{0,alpha}and hab^alpha^beta in Ny and hac^beta in Ny and 0<=gi<16
  key=alpha,beta,hab^alpha^beta,hac^beta,gi;assert key not in seen;seen.add(key)
  B=grams[gi];aa=[b^hab for b in B];cc=[a^hac for a in aa];w=r['first_input_w'];assert w in W-A.span([X,Y])and not A.dot(alpha,w)
  assert A.rank(aa)==A.rank(B)==A.rank(cc)==5 and not xor(aa)and not xor(B)and not xor(cc)
  for U,V in[(aa,B),(B,cc),(aa,cc)]:assert xor(outer(a,b)for a,b in zip(U,V))==my;pairmatrices+=1
  R=[sum(coef(A,aa,B,cc,w,1<<i,1<<j)<<j for j in range(8))for i in range(8)]
  if r['outcome']=='LITERAL_FIRST_PLANE_COEFFICIENT':
   u,v,z=r['inputs'];assert u==w and v in[1<<i for i in range(8)]and z in W
   actual=A.tr(u,v,z);val=coef(A,aa,B,cc,u,v,z);assert actual==r['actual_coefficient']and val==r['remainder_coefficient']and actual!=val
  else:
   assert r['outcome']=='OUTSIDE_RANK_ONE_SLICE_HAS_POSITIVE_TWO_MINOR';ss=r['all2_unknown_s_cases'];assert len(ss)==2 and{z['unknown_s_value']for z in ss}=={0,1}
   for z in ss:
    bit=z['unknown_s_value'];M=[a^b^(c if bit else 0)for a,b,c in zip(A.rows(w),R,A.rows(X))];assert M==z['full_matrix_rows']
    i,j,k,l=z['positive_two_minor'];assert 0<=i<j<8 and 0<=k<l<8 and((M[i]>>k&1)*(M[j]>>l&1))^((M[i]>>l&1)*(M[j]>>k&1))==1;minors+=1
  hist[r['outcome']]+=1
 assert seen=={(a,b,n,m,g)for a,b in product(L-{0},repeat=2)if a!=b for n,m,g in product(Ny,Ny,range(16))}
 assert hist=={'LITERAL_FIRST_PLANE_COEFFICIENT':1152,'OUTSIDE_RANK_ONE_SLICE_HAS_POSITIVE_TWO_MINOR':384}and minors==768
 sems={v for v in range(1,256)if A.rank(A.rows(v))==4 and A.mul(A.mat(v),A.mat(v))==A.mat(v)};pairset={(x,y)for x,y in product(sems,repeat=2)if x!=y and y in A.radical(x)};maps=d['all168_actual_ordered_SEM_pair_transports'];assert len(maps)==168 and{(r['SEM_center_x'],r['distinct_commuting_SEM_kernel_y'])for r in maps}==pairset
 actions=set();cells=0;pullchecks=0
 for r in maps:
  x,y=r['SEM_center_x'],r['distinct_commuting_SEM_kernel_y'];cs=r['inner_GL3_columns'];assert A.rank(cs)==3
  inv=[next(v for v in range(1,8)if A.lin(cs,v)==1<<j)for j in range(3)];g=[cs[j]>>i&1 for i,j in product(range(3),repeat=2)];gi=[inv[j]>>i&1 for i,j in product(range(3),repeat=2)]
  fw=[A.coord(A.mul(A.mul(g,A.mat(1<<i)),gi))for i in range(8)];iv=[A.coord(A.mul(A.mul(gi,A.mat(1<<i)),g))for i in range(8)]
  assert fw==r['forward_input_basis_images']and iv==r['inverse_input_basis_images']and A.lin(fw,X)==x and A.lin(fw,Y)==y and tuple(fw)not in actions;actions.add(tuple(fw))
  assert all(A.lin(fw,A.lin(iv,z))==A.lin(iv,A.lin(fw,z))==z for z in range(256))
  for i,j,k in product(range(8),repeat=3):assert A.tr(fw[i],fw[j],fw[k])==A.tr(1<<i,1<<j,1<<k);cells+=1
  pull=lambda q:sum(A.dot(q,iv[i])<<i for i in range(8))
  WW={A.lin(fw,w)for w in W};DD={pull(q)for q in D};AY=set(A.span(A.rows(y)));SS={q^v for q,v in product(DD,AY)}
  assert WW==A.radical(x)and{pull(q)for q in Sy}==SS and{pull(q)for q in L}==DD&AY
  assert r['transported_W_basis']==[A.lin(fw,w)for w in WB]and r['transported_full_D_basis']==[pull(q)for q in DB]
  for q in range(256):
   qq=pull(q)
   for i in range(8):assert A.dot(qq,fw[i])==A.dot(q,1<<i);pullchecks+=1
 assert cells==86016 and len(actions)==168 and pullchecks==344064
 out={'status':'P4H3_TIGHT4_SEM_KERNEL_INDEPENDENT_PASS','subject_data_sha256':DATA,'subject_source_sha256':SOURCE,'audit_source_sha256':sha(Path(__file__)),'complete_six_subsets':8008,'retained_Gram_frames':16,'complete_R_model_SET':1536,'literal_negatives':1152,'positive_two_minors':minors,'local_pair_matrix_controls':pairmatrices,'actual_inner_actions':len(actions),'actual_transport_cells':cells,'full_covector_basis_pullback_checks':pullchecks,'seconds':time.monotonic()-st,'formal_pending':True,'global_rank_claim':None}
 (H/'independent_audit.json').write_text(json.dumps(out,indent=2)+'\n');print(json.dumps(out,indent=2))
if __name__=='__main__':main()
