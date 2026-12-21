"""Precise zero-mu otherC8: original G5 dependence and two actual images."""
from pathlib import Path
from itertools import combinations,product
from collections import Counter
import argparse,hashlib,importlib.util,json,time
H=Path(__file__).resolve().parent;P=H.parent;ROOT=H.parents[2]
SMALL='semisimple_near5_thirteen_zero_mu_small_support18';LARGE='semisimple_near5_thirteen_zero_mu_large_support18'
PACKAGES={SMALL:('e4fddf21e71f38719601e2906dec467624ba6d908bd8c25902f5538668d8160c','baec63b5f498c328e509b35940f75537366ce588ff19524b6b9b5ff852fcebbb'),LARGE:('20709a6741392e58b544d5f8d75631f05fe22d6ff797b9239805d80f25504030','a9b06311fe9683a0e369aa55188f41ab7076c6d1298215f16d559d49187967b5')}
REVIEWS={SMALL:('independent_audit.py','6cf67ee2e2c6cf72d9e55497fad58f7788888ab36c9523aa8aa66a44d46fdbf8','independent_audit.json','3d3635b551414f9ac3803e305034f18ea84a206dec24c503ed8347b54bdced3d'),LARGE:('analytic_independent_audit.py','8ff0f5a1a6e9e769c9f119b9c41fc7cda28306d039ad2c736a9bdd27d9a92e0c','analytic_independent_audit.json','0e80ac85e588813d6f0744993c03e410a816a88923399e10f4ffd8e517b44ab7')}
ACTUAL='proofs/sl3_F_2/sem12_three_FLAG4_obstruction18/independent_audit.py';AH='12d5504711889aa56cf9970579c7476a4fe406e1974d08e322b5cc9550f1f1ef'
LEAN='lean/sl3_F_2/semisimple_minimal12_six_remainder_ranks18/Generic.lean';LH='8b55303b362b2dd92fd063ae6bd1e235072f50f4d9cf4e984eb01766b90945bb'
KERNEL='lean/sl3_F_2/semisimple_minimal12_six_remainder_ranks18/generic_verification.json';KH='5b479aff940c5c8f6224fca4df318756d74dedd87733793db154ad26b1880004'
GRAPH_SHA='24863c504b5ced04d8acb531131d74f44fd374a554eb3a64598900c3b767fd79'
def sha(p):return hashlib.sha256(p.read_bytes()).hexdigest()
def read(p):return json.loads(p.read_text())
def dot(a,b):return(a&b).bit_count()%2
def span(vs):
 s={0}
 for v in vs:s|={a^v for a in tuple(s)}
 return s
def rank(vs):
 p={}
 for v in vs:
  while v:
   i=v.bit_length()-1
   if i in p:v^=p[i]
   else:p[i]=v;break
 return len(p)
def basis(vs,start=()):
 b=list(start);s=span(b)
 for v in sorted(vs):
  if v not in s:b.append(v);s=span(b)
 return b
def minor(rows,r):
 ids=[];bs=[]
 for i,v in enumerate(rows):
  if rank(bs+[v])>len(bs):ids.append(i);bs.append(v)
 assert len(bs)==r;cs=[]
 for k in range(8):
  if rank([sum(dot(v,1<<j)<<i for i,v in enumerate(bs))for j in cs+[k]])>len(cs):cs.append(k)
 assert len(cs)==r;mm=[sum(dot(v,1<<j)<<i for i,j in enumerate(cs))for v in bs];assert rank(mm)==r
 return dict(row_indices=ids,column_indices=cs,literal_binary_minor_rows=mm)
def actual(A):
 rows=[A.rows(1<<i)for i in range(8)];T=[[0]*256 for _ in range(256)]
 for i in range(8):
  for b in range(1,256):
   lo=b&-b;T[1<<i][b]=T[1<<i][b^lo]^rows[i][lo.bit_length()-1]
 for a in range(1,256):
  if a&(a-1)==0:continue
  lo=a&-a
  for b in range(256):T[a][b]=T[a^lo][b]^T[lo][b]
 assert all(dot(T[1<<i][1<<j],1<<k)==A.tr(1<<i,1<<j,1<<k)for i,j,k in product(range(8),repeat=3))
 assert all(T[a][a]==0 for a in range(256))
 return T
def compute():
 pins={str((P/n/f).relative_to(ROOT)):h for n,hs in PACKAGES.items()for f,h in zip(('data.json','verify.py'),hs)}
 ancillary={str((P/n/f).relative_to(ROOT)):h for n,rr in REVIEWS.items()for f,h in[(rr[0],rr[1]),(rr[2],rr[3])]};pins.update(ancillary)
 pins.update({ACTUAL:AH,LEAN:LH,KERNEL:KH,str((H/'dependency_graph.py').relative_to(ROOT)):GRAPH_SHA})
 for p,h in pins.items():assert sha(ROOT/p)==h,p
 ds={n:read(P/n/'data.json')for n in PACKAGES}
 assert ds[SMALL]['ordinary_term_limit']==18 and ds[SMALL]['excluded_other_point_weights']==[4,5,6,7]
 for n,rr in REVIEWS.items():
  r=read(P/n/rr[2]);assert r['data_sha256']==PACKAGES[n][0]and r['primary_source_sha256']==PACKAGES[n][1]
  assert r.get('audit_source_sha256',r.get('independent_source_sha256'))==rr[1]and r['status'].endswith('PASS')
 profile=[r for r in ds[LARGE]['all_remaining_large_h_rank_profiles']if r['other_point_weight_h']==8]
 assert profile==[{'other_point_weight_h':8,'A_H_radical_rank':1,'B_H_radical_rank':3,'remaining_G_slots':5}]
 kernel=read(ROOT/KERNEL);theorem='Sl3Rank.Sem12Remainder.original_remainder_columns_dependent';STD=['Classical.choice','Quot.sound','propext']
 assert kernel['status']=='GENERIC_ORIGINAL_REMAINDER_DEPENDENCE_AND_FULL_SIX_SLOT_UPPER_FIVE_LEAN_PASS'and kernel['exact_public_axiom_gates'][theorem]==STD and kernel['new_native_premises']==0
 formal={}
 for field in('formal_source_hashes','reproducer_source_hashes','reviewed_input_hashes'):
  for p,h in kernel[field].items():assert sha(ROOT/p)==h,p;formal[p]=h
 pins.update(formal)
 sp=importlib.util.spec_from_file_location('zero_mu_h8_actual',ROOT/ACTUAL);A=importlib.util.module_from_spec(sp);sp.loader.exec_module(A);T=actual(A)
 centers=[];counts=Counter()
 for x in range(1,256):
  mx=[T[a][x]for a in[1<<i for i in range(8)]]
  if rank(mx)!=4 or A.mul(A.mat(x),A.mat(x))!=A.mat(x):continue
  W=A.radical(x);wb=basis(W,[x]);assert len(W)==16 and len(wb)==4
  N={c for c in range(256)if all(not dot(c,w)for w in wb)};assert len(N)==16 and span(mx)==N
  wrows=[T[a][b]for a in wb for b in wb];D=span(wrows);db=basis(D);assert len(D)==8 and len(db)==3 and D&N=={0}
  assert{w for w in W if all(not dot(d,w)for d in db)}=={0,x}
  Es=[]
  for aw in range(2,16,2):
   alpha=next(c for c in range(256)if sum(dot(c,w)<<i for i,w in enumerate(wb))==aw)
   E={w for w in W if not dot(alpha,w)};eb=basis(E,[x]);assert len(E)==8 and len(eb)==3
   rs=[T[a][b]for a in eb for b in wb];assert span(rs)==D
   u,v=eb[1:];out=T[u][v];assert out;w=next(1<<i for i in range(8)if dot(out,1<<i));assert dot(T[u][v],w)==1
   Es.append(dict(original_AH_radical_line_word=aw,one_full_line_representative=alpha,physical_E_basis=eb,all12_actual_full_third_image_rows=rs,positive_rank3_minor=minor(rs,3),positive_E_E_full_third_witness=dict(u=u,v=v,w=w,actual_value=1)))
   counts['actual_E_image_and_nonzero_diagonal_core_contexts']+=1
  points=[]
  for v in sorted(W-{0}):
   rows=[T[a][v]for a in[1<<i for i in range(8)]];r=rank(rows);assert r in(4,6)and all(not dot(row,v)for row in rows)
   if v==x:
    assert span(rows)==N
    d=db[0];w=next(w for w in W if dot(d,w));assert all(not dot(row,w)for row in rows)
    obstruction=dict(case='CENTRAL_V_EQUALS_X',actual_image_is_N=True,D_element=d,physical_W_witness=w,positive_D_not_N_value=1);counts['central_rank4_points']+=1
   else:
    d=next(d for d in db if dot(d,v));assert dot(d,v)==1
    obstruction=dict(case='RANK6_EXCEEDS_FIVE_COLUMN_DEPENDENT_UPPER4'if r==6 else'NONCENTRAL_RANK4_D_DETECTS_V',D_element=d,physical_input_v=v,positive_D_not_Ann_v_value=1)
    counts['regular_rank6_point_obstructions'if r==6 else'noncentral_rank4_point_obstructions']+=1
   points.append(dict(actual_kernel_point_candidate=v,all8_actual_M_v_full_third_rows=rows,actual_rank=r,positive_actual_rank_minor=minor(rows,r),actual_image_annihilates_v=True,positive_two_image_obstruction=obstruction))
  centers.append(dict(actual_SEM_center=x,physical_W_basis=wb,all8_actual_M_x_full_image_rows=mx,physical_N_basis=basis(N),actual_M_x_rank4_minor=minor(mx,4),all16_actual_W_W_full_output_rows=wrows,physical_D_basis=db,positive_D_rank3_minor=minor(wrows,3),D_intersection_N_is_zero=True,all7_actual_original_AH_line_E_contexts=Es,all15_original_BH_kernel_point_candidates=points));counts['actual_SEM_centers']+=1
 assert counts=={'actual_E_image_and_nonzero_diagonal_core_contexts':196,'central_rank4_points':28,'regular_rank6_point_obstructions':140,'noncentral_rank4_point_obstructions':252,'actual_SEM_centers':28}
 # All scalar rank/profile interfaces used with the same original slots.
 h8=[[p,q]for p,q in product(range(1,5),repeat=2)if q>=3 and p+q<=4];assert h8==[[1,3]]
 assert (4+1)+(4+3)-8==4 and 13-8==5 and 5-1==4
 spec=importlib.util.spec_from_file_location('zero_mu_h8_full_graph',H/'dependency_graph.py');G=importlib.util.module_from_spec(spec);spec.loader.exec_module(G);graph=G.compute(pins);assert not graph['errors'],graph['errors'];assert graph['all_transitive_shortcuts_redundant']
 out=dict(scope='Complete precise SEM13 zero-mu sourceA5/selectedB13/otherC8 original-factor obstruction, via sameG5 diagonal dependence and two actual images. No mu1 or near-point5 transfer input.',source_sha256=sha(H/'verify.py'),mathematical_specification_sha256=sha(H/'README.md'),immutable_dependencies=pins,mathematical_predecessor_packages=list(PACKAGES),ancillary_completed_separate_reviews=ancillary,exact_original_h8_rank_profile=profile[0],exact_original_J_K_remainder_interface={'generic_J':'original selected J13','generic_K':'original H8','generic_remainder':'same original G5','generic_H':'physical E=ker(alpha) in W','generic_W':'same actual W','original_outside_B_kills_W':True,'original_H_A_kills_E':True},generic_Lean_theorem=theorem,generic_Lean_source=LEAN,generic_kernel_receipt=KERNEL,generic_core_has_no_SEM12_cardinality_live_or_point_premise=True,generic_six_slot_wrapper_not_used=True,generic_provenance_reviewed_input_JSONs_are_ancillary_not_negative_premises=True,all28_actual_centers_E_images_and_kernel_point_obstructions=centers,complete_actual_census=dict(counts),same_full_original_G_C_span_upper=4,same_actual_E_W_full_output_D_rank=3,full_original_BH_span_rank=7,all_nonzero_full_BH_kernel_points_in_W_retained=True,near_point5_or_FLAG_at_v_or_mu1_reorientation_used=False,complete_precise_zero_mu_otherC8_exclusion=True,precise_zero_mu_other_C_point_lower_bound=9,whole_zero_mu_branch_excluded=False,whole_general_SEM13_excluded=False,full_schema_resolved_dependency_graph=graph,JSON_vertices_include_ancillary_provenance=True,solver_calls=0,formal_pending=True,production_admitted=False,global_rank_claim=None,extension_field_rank_claim=None,global_certified_interval=[18,19])
 assert out==json.loads(json.dumps(out));return out
def main():
 ap=argparse.ArgumentParser();ap.add_argument('--freeze',action='store_true');a=ap.parse_args();st=time.monotonic();d=compute()
 if a.freeze:assert not(H/'data.json').exists();(H/'data.json').write_text(json.dumps(d,indent=2)+'\n')
 else:assert d==read(H/'data.json')
 r=dict(status='COMPLETE_PRECISE_ZERO_MU_OTHER_C8_OBSTRUCTION_PASS',source_sha256=sha(H/'verify.py'),data_sha256=sha(H/'data.json'),mathematical_specification_sha256=sha(H/'README.md'),complete_actual_census=d['complete_actual_census'],same_original_full_CG_upper=4,precise_zero_mu_other_C_point_lower_bound=9,near_point5_or_mu1_transfer_used=False,formal_pending=True,production_admitted=False,global_rank_claim=None,seconds=time.monotonic()-st)
 if a.freeze:(H/'verification.json').write_text(json.dumps(r,indent=2)+'\n')
 print(json.dumps(r,indent=2))
if __name__=='__main__':main()
