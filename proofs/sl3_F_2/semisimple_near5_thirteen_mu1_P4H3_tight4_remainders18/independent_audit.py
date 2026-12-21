"""Independent literal actual-geometry review; no primary-verifier import."""
from pathlib import Path
from itertools import product,combinations
from collections import Counter
import hashlib,importlib.util,json,time
H=Path(__file__).resolve().parent;P=H.parent
DATA='2b86403f1302f1e8e9bae2ebf120d3bd7e7614c288988542d131af7f7156a03b';SOURCE='bb12f0b20026f7e07653c71c8074dfb77311207c89f17283d0c327779c684c51';ACT='12d5504711889aa56cf9970579c7476a4fe406e1974d08e322b5cc9550f1f1ef'
def sha(p):return hashlib.sha256(p.read_bytes()).hexdigest()
def bas(A,vs):
 out=[]
 for v in sorted(vs):
  if A.rank(out+[v])>len(out):out.append(v)
 return out
def plane_sets(A,ss):return{tuple(sorted(A.span([a,b])))for a,b in combinations(sorted(set(ss)-{0}),2)if a!=b}
def image(A,a,b):return sum(A.tr(a,b,1<<j)<<j for j in range(8))
def main():
 st=time.monotonic();assert sha(H/'data.json')==DATA and sha(H/'verify.py')==SOURCE
 af=P/'sem12_three_FLAG4_obstruction18/independent_audit.py';assert sha(af)==ACT
 sp=importlib.util.spec_from_file_location('independent_tight4_actual',af);A=importlib.util.module_from_spec(sp);sp.loader.exec_module(A)
 d=json.loads((H/'data.json').read_text());ROOT=H.parents[2]
 for rel,pin in d['immutable_dependencies'].items():assert sha(ROOT/rel)==pin
 sems={v for v in range(1,256)if A.rank(A.rows(v))==4 and A.mul(A.mat(v),A.mat(v))==A.mat(v)}
 records=d['all28_actual_tight4_remainder_covers'];assert len(records)==28 and{r['SEM_input']for r in records}==sems
 products=[]
 for a,c in product(range(4),repeat=2):
  pp=set()
  for i,j in product(range(2),repeat=2):
   if a>>i&1 and c>>j&1:
    e=(int(i==0)+int(j==0),int(i==1)+int(j==1))
    if e in pp:pp.remove(e)
    else:pp.add(e)
  assert bool(pp)==bool(a and c)
  products.append({'first_linear_bits':a,'second_linear_bits':c,'ordinary_exponent_pairs':sorted(map(list,pp))})
 assert products==d['ordinary_two_variable_products16']
 counts=Counter();nfull=ntri=ndomain=nsy=nmember=0
 for ctx in records:
  x=ctx['SEM_input'];W=set(A.radical(x));N=set(A.span(A.rows(x)));WB=ctx['W_basis'];NB=ctx['AnnW_basis'];DB=ctx['full_D_basis'];D=set(A.span(DB))
  assert A.span(WB)==W and A.span(NB)==N and len(W)==len(N)==16
  actualD=set(A.span(bas(A,{image(A,u,v)for u,v in product(W,repeat=2)})));assert D==actualD and len(D)==8 and D&N=={0}
  assert A.span(DB+NB)=={c for c in range(256)if not A.dot(c,x)}
  plane_rows=ctx['all7_plane_formal_and_full_image_certificates'];assert len(plane_rows)==7 and{r['annx_W_line_full_section']for r in plane_rows}==D-{0}
  for r in plane_rows:
   alpha=r['annx_W_line_full_section'];hh={w for w in W if not A.dot(w,alpha)};uu=r['quotient_two_plane_basis'];assert A.span(r['kernel_three_space_basis'])==hh and len(hh)==8 and A.span([x]+uu)==hh
   eta=image(A,*uu);assert eta==r['actual_nonzero_full_cross_output']and eta>>r['nonzero_output_coordinate']&1
   full=set(A.span(bas(A,{image(A,u,w)for u,w in product(hh,W)})));assert full==D and A.span(r['full_output_image_basis'])==full;nfull+=len(hh)*len(W)
  actual_y={y for y in W-{0,x}if A.rank(A.rows(y))==4};sy=ctx['all9_rank4_kernel_output_domains'];assert len(sy)==9 and{r['kernel_input_y']for r in sy}==actual_y
  sysets=set()
  for r in sy:
   y=r['kernel_input_y'];ss=set(A.span(bas(A,D|set(A.rows(y)))));assert len(ss)==32 and ss==A.span(r['exact_full_BR_CR_span_Sy_basis'])
   assert r['actual_rank4_matrix_rows']==A.rows(y)and len(ss&N)==4 and A.span(r['N_intersection_basis'])==ss&N
   assert any(A.dot(q,y)for q in D)and all(not A.dot(q,x)for q in ss);sysets.add(tuple(sorted(ss)));nsy+=1
  assert len(sysets)==9
  triples=ctx['all448_outside_A_restriction_triples'];assert len(triples)==448
  keys={(r['alpha_section'],r['A_P4_section_s'],r['A_I0_section_e'])for r in triples};assert len(keys)==448
  pointone={q for q in A.span(DB+[r['A_P4_section_s']for r in triples[:1]])if A.dot(q,x)};assert len(pointone)==8
  assert keys==set(product(D-{0},pointone,pointone))
  for r in triples:
   al,s,e=r['alpha_section'],r['A_P4_section_s'],r['A_I0_section_e'];rk=A.rank([al,s,e]);kk={w for w in W if all(not A.dot(q,w)for q in[al,s,e])};assert r['outside_A_restriction_rank']==rk and r['common_kernel_points']==sorted(kk)and x not in kk and r['full_N_lifts_per_section']==16
   if rk==2:
    assert len(kk)==4 and r['outcome']=='SIX_REMAINDER_TERMS_BELOW_AVOIDING_PENCIL'and r['pencil_floor']>=8;counts['rank2_pencil']+=1
   else:
    assert rk==3 and len(kk)==2;y=next(iter(kk-{0}));rank=A.rank(A.rows(y));assert r['kernel_input_y']==y and r['actual_point_rank']==rank and r['full_D_evaluation_one_witness']in D and A.dot(r['full_D_evaluation_one_witness'],y)
    if rank==6:assert r['outcome']=='TIGHT_SIX_WOULD_ANNIHILATE_NONZERO_D_EVALUATION';counts['rank6_point']+=1
    else:assert rank==4 and r['outcome']=='RANK7_OUTSIDE_A_AND_COMMON_BR_CR_EXACT_FIVE';counts['rank4_retained']+=1
   ntri+=1
  upper=ctx['all35_independent_AR_upper_domains'];assert len(upper)==35
  planes=plane_sets(A,N);assert len(planes)==35 and{tuple(sorted(A.span(r['N_plane_basis'])))for r in upper}==planes
  for r in upper:
   ee=A.span(r['N_plane_basis']);ss=A.span(r['full_AR_upper_domain_basis']);assert len(ee)==4 and len(ss)==32 and ss=={z^q for z,q in product(D,ee)};ndomain+=1
  for ee in[{0}]+[{0,n}for n in N-{0}]+[set(z)for z in planes]:
   n=sum(ee<=set(z)for z in planes);assert n=={1:35,2:7,4:1}[len(ee)];nmember+=n
 assert counts=={'rank2_pencil':3136,'rank6_point':3360,'rank4_retained':6048}
 assert d['outside_A_restriction_global_census']==dict(counts)and ntri==12544 and nsy==252 and ndomain==980
 c=json.loads((P/'semisimple_central_hyperplane_ten_center_profiles_F2/data.json').read_text())['canonical_profile_classes3'][1];assert c['E_basis']==[5,64,128]
 high=[]
 for i,r in enumerate(c['all_necessary_ten_term_first_profiles']):
  fs=[q for q,n in enumerate(r['first_counts_q1_to7'],1)for _ in range(n)];ks=[q for q in fs if A.dot(q,2)];assert len(fs)==10 and len(ks)==4 and A.rank(ks)==2
  assert{z for z in range(1,8)if all(not A.dot(q,z)for q in ks)}=={3};assert A.lin(c['E_basis'],3)==69
  wt=sum(A.dot(q,3)for q in fs);r2=d['high_canonical_six_ten_profiles'][i];assert r2['ten_profile_index']==i and r2['K_E_rank']==2 and r2['K_E_kernel_input']==69 and r2['full_B_point_weight_at_kernel']==wt
  if wt==4:high.append(i)
 assert high==d['high_profiles_directly_excluded']==[0,2,5]
 # Read each pencil floor from the immutable ancestor, independently by its point set.
 pm={tuple(r['points']):r for r in json.loads((P/'pencil_capacity18/data.json').read_text())['pencils']}
 for ctx in records:
  for r in ctx['all448_outside_A_restriction_triples']:
   if r['outside_A_restriction_rank']==2:
    pr=pm[tuple(z for z in r['common_kernel_points']if z)];assert r['pencil_floor']==pr['rank']and r['pencil_witness']==pr['witness']
 out={'status':'P4H3_TIGHT4_REMAINDERS_INDEPENDENT_PASS','subject_data_sha256':DATA,'subject_source_sha256':SOURCE,'audit_source_sha256':sha(Path(__file__)),'actual_SEMs':28,'ordinary_products':16,'full_partial_image_pairings':nfull,'outside_A_triples':ntri,'exact_Sy':nsy,'upper_AR_domains':ndomain,'lower_space_extension_memberships':nmember,'high_profiles_directly_excluded':high,'seconds':time.monotonic()-st,'formal_pending':True,'global_rank_claim':None}
 (H/'independent_audit.json').write_text(json.dumps(out,indent=2)+'\n');print(json.dumps(out,indent=2))
if __name__=='__main__':main()
