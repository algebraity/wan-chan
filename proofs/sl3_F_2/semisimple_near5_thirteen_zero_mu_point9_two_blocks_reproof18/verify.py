"""Precise zero-mu H9: sameG4 outputD3 and actual E*K*K rank at least6."""
from pathlib import Path
from itertools import product,combinations
import argparse,hashlib,importlib.util,json,time
H=Path(__file__).resolve().parent;P=H.parent;ROOT=H.parents[2]
LARGE='semisimple_near5_thirteen_zero_mu_large_support18';H8='semisimple_near5_thirteen_zero_mu_point8_obstruction18';FRAME='semisimple_near5_thirteen_mu1_point8_P4H4_two_two_obstruction18'
PACKAGES={LARGE:('20709a6741392e58b544d5f8d75631f05fe22d6ff797b9239805d80f25504030','a9b06311fe9683a0e369aa55188f41ab7076c6d1298215f16d559d49187967b5'),H8:('e74411038a17c97e7832798fdc27764cd987375956313393de9da4909f3d3d51','eb3c73124782d2c005bcb812691b6bd956cef43d6933ca32378aa5dba9dabad9'),FRAME:('d8bbb38de7b68928338b749e1fd3a002a5ac387e2f1a2a4b753972ec01867e68','ef4bafc2d9725f6e419605dcdf1a25c2f5116f45f7218f3183f7a1a1bb7cd6c1')}
REVIEWS={LARGE:('analytic_independent_audit.py','8ff0f5a1a6e9e769c9f119b9c41fc7cda28306d039ad2c736a9bdd27d9a92e0c','analytic_independent_audit.json','0e80ac85e588813d6f0744993c03e410a816a88923399e10f4ffd8e517b44ab7'),H8:('independent_audit.py','4a3b19b753c59c515ce1acc103ae4564fdacecce7618501eddf853e916f2b011','independent_audit.json','c7cb09c123c3a0307b84f6147fb06eed0daab02e1f30bfceba3001d589688a25'),FRAME:('independent_audit.py','31a2a9c77719743abc1117546527b73fe3d2da2e8e8db9877f18c6dc1d7b3ea9','independent_audit.json','e8e4a0f7f4bcfe981bd7cbb78f62f6806ebb605491d29d00f5323bb425a995e2')}
ACTUAL='proofs/sl3_F_2/sem12_three_FLAG4_obstruction18/independent_audit.py';AH='12d5504711889aa56cf9970579c7476a4fe406e1974d08e322b5cc9550f1f1ef'
LEAN='lean/sl3_F_2/semisimple_minimal12_six_remainder_ranks18/Generic.lean';LH='8b55303b362b2dd92fd063ae6bd1e235072f50f4d9cf4e984eb01766b90945bb'
KERNEL='lean/sl3_F_2/semisimple_minimal12_six_remainder_ranks18/generic_verification.json';KH='5b479aff940c5c8f6224fca4df318756d74dedd87733793db154ad26b1880004'
GRAPH='24863c504b5ced04d8acb531131d74f44fd374a554eb3a64598900c3b767fd79'
def sha(p):return hashlib.sha256(p.read_bytes()).hexdigest()
def read(p):return json.loads(p.read_text())
def load(n,p):
 s=importlib.util.spec_from_file_location(n,p);m=importlib.util.module_from_spec(s);s.loader.exec_module(m);return m
def dot(a,b):return(a&b).bit_count()%2
def lin(bs,v):
 r=0
 for i,b in enumerate(bs):
  if v>>i&1:r^=b
 return r
def span(vs):
 s={0}
 for v in vs:s|={a^v for a in tuple(s)}
 return s
def add(p,v):
 while v:
  k=v.bit_length()-1
  if k in p:v^=p[k]
  else:p[k]=v;return True
 return False
def rank(vs):
 p={}
 for v in vs:add(p,v)
 return len(p)
def basis(vs,start=()):
 b=list(start);p={}
 for v in b:assert add(p,v)
 for v in sorted(vs):
  if add(p,v):b.append(v)
 return b
def rem(p,v):
 for k in sorted(p,reverse=True):
  if v>>k&1:v^=p[k]
 return v
def cert(points,targets):
 p={}
 for v in points:add(p,v)
 t=next(v for v in targets if rem(p,v));r=rem(p,t);f=1<<(r.bit_length()-1)
 for k in sorted(p):
  if dot(f,p[k]):f^=1<<k
 assert dot(f,t)and all(not dot(f,v)for v in points)
 return dict(positive_functional=f,positive_actual_space_vector=t,rankone_span_dimension=len(p))
def minor(rows,width,r):
 ids=[];bs=[]
 for i,v in enumerate(rows):
  if rank(bs+[v])>len(bs):ids.append(i);bs.append(v)
 assert len(bs)==r
 cs=next(list(c)for c in combinations(range(width),r)if rank([sum(dot(v,1<<j)<<i for i,j in enumerate(c))for v in bs])==r)
 return dict(row_indices=ids,column_indices=cs,literal_minor_rows=[sum(dot(v,1<<j)<<i for i,j in enumerate(cs))for v in bs])
def compute():
 pins={str((P/n/f).relative_to(ROOT)):h for n,hs in PACKAGES.items()for f,h in zip(('data.json','verify.py'),hs)}
 reviews={str((P/n/f).relative_to(ROOT)):h for n,rr in REVIEWS.items()for f,h in[(rr[0],rr[1]),(rr[2],rr[3])]};pins.update(reviews)
 pins.update({ACTUAL:AH,LEAN:LH,KERNEL:KH,str((H/'dependency_graph.py').relative_to(ROOT)):GRAPH})
 for p,h in pins.items():assert sha(ROOT/p)==h,p
 ds={n:read(P/n/'data.json')for n in PACKAGES}
 for n,rr in REVIEWS.items():
  d=read(P/n/rr[2]);assert d['status'].endswith('PASS')
  assert d.get('subject_data_sha256',d.get('data_sha256'))==PACKAGES[n][0]and d.get('subject_source_sha256',d.get('primary_source_sha256'))==PACKAGES[n][1]
  assert d.get('audit_source_sha256',d.get('independent_source_sha256'))==rr[1]
 profile=[r for r in ds[LARGE]['all_remaining_large_h_rank_profiles']if r['other_point_weight_h']==9]
 assert profile==[{'other_point_weight_h':9,'A_H_radical_rank':1,'B_H_radical_rank':4,'remaining_G_slots':4}]
 assert ds[H8]['complete_precise_zero_mu_otherC8_exclusion']and ds[H8]['precise_zero_mu_other_C_point_lower_bound']==9
 theorem='Sl3Rank.Sem12Remainder.original_remainder_columns_dependent';kernel=read(ROOT/KERNEL);STD=['Classical.choice','Quot.sound','propext']
 assert kernel['exact_public_axiom_gates'][theorem]==STD and kernel['new_native_premises']==0
 for field in('formal_source_hashes','reproducer_source_hashes','reviewed_input_hashes'):
  for p,h in kernel[field].items():assert sha(ROOT/p)==h,p;pins[p]=h
 A=load('zero_mu_H9_actual',ROOT/ACTUAL);rows=[A.rows(1<<i)for i in range(8)];T=[[0]*256 for _ in range(256)]
 for a in range(1,256):
  for b in range(1,256):T[a][b]=lin([lin(r,b)for r in rows],a)
 assert all(dot(T[1<<i][1<<j],1<<k)==A.tr(1<<i,1<<j,1<<k)for i,j,k in product(range(8),repeat=3))
 W=span([1,4,64,128]);D=span([1,4,128]);KB=[2,8,16,32];assert all(not dot(d,k)for d,k in product(D,KB))
 r1=sorted(sum(b<<(4*i)for i in range(3)if a>>i&1)for a in range(1,8)for b in range(1,16));assert len(r1)==len(set(r1))==105
 controls=[];occupied=0
 for alpha in sorted(D-{0}):
  E={w for w in W if not dot(alpha,w)};eb=basis(E,[64]);assert len(eb)==3
  ew=[T[a][b]for a in eb for b in basis(W)];assert span(ew)==D
  u,v=eb[1:];c=T[u][v];assert c;z=next(1<<i for i in range(8)if dot(c,1<<i));assert dot(T[u][v],z)==1
  cols=[sum(dot(T[a][b],c)<<(4*i+j)for i,a in enumerate(eb)for j,b in enumerate(KB))for c in KB];J={}
  for c in cols:add(J,c)
  assert len(J)==4
  inside=[p for p in r1 if not rem(J,p)];assert rank(inside)<4
  qb=[];qspace={}
  for j in range(12):
   q=rem(J,1<<j)
   if add(qspace,q):qb.append(q)
  assert len(qb)==8
  covers=[]
  for q in sorted(span(qb)-{0}):
   points=[p for p in r1 if rem(J,p)in(0,q)];assert rank(points)<5
   pp=cert(points,list(J.values())+[q]);outside=[p for p in points if rem(J,p)==q];occupied+=bool(outside)
   covers.append(dict(nonzero_quotient_direction=q,all_rankone_points_in_proposed_five_space=points,positive_not_rankone_generated=pp))
  assert len(covers)==255
  controls.append(dict(original_AH_radical_line_representative=alpha,physical_E_basis=eb,all12_actual_E_W_full_third_rows=ew,positive_E_W_output_D3_minor=minor(ew,8,3),positive_E_E_actual_witness=dict(u=u,v=v,w=z,actual_value=1),canonical_physical_K_basis=KB,all4_actual_E_K_K_full_third_slice_matrices12=cols,positive_actual_third_image_rank4_minor=minor(cols,12,4),actual_J4_basis=list(J.values()),all_rankone_points_inside_actual_J4=inside,positive_actual_J4_not_rankone_generated=cert(inside,list(J.values())),complete_quotient_basis8=qb,all255_positive_quotient_five_space_obstructions=covers))
 assert len(controls)==7
 transports=ds[FRAME]['all28_actual_simultaneous_normalizations'];assert len(transports)==28;cells=0
 for r in transports:
  xx=r['actual_SEM_point'];imgs=r['full_original_input_images'];inv=r['full_original_input_inverse_images'];dual=r['full_original_covector_forward_images']
  assert lin(imgs,xx)==64 and {lin(imgs,w)for w in A.radical(xx)}==W
  assert all(lin(inv,imgs[i])==1<<i for i in range(8))
  assert all(dot(lin(dual,a),imgs[i])==dot(a,1<<i)for a in range(256)for i in range(8))
  for i,j,k in product(range(8),repeat=3):assert dot(T[imgs[i]][imgs[j]],imgs[k])==dot(T[1<<i][1<<j],1<<k);cells+=1
  for c in controls:
   ex=[lin(inv,a)for a in c['physical_E_basis']];kx=[lin(inv,a)for a in KB]
   assert all(dot(T[ex[i]][kx[j]],kx[k])==dot(T[c['physical_E_basis'][i]][KB[j]],KB[k])for i,j,k in product(range(3),range(4),range(4)))
 assert cells==14336
 graph=load('zero_mu_H9_full_graph',H/'dependency_graph.py').compute(pins);assert not graph['errors'],graph['errors'];assert graph['all_transitive_shortcuts_redundant']
 out=dict(scope='Complete precise zero-mu sourceA5 selectedB13 otherC9 original-factor obstruction: sameG4 full_CspanD3, then sameI5 on actual E_K_K rankatleast6. No full_BG or nearpoint5 transfer.',source_sha256=sha(H/'verify.py'),mathematical_specification_sha256=sha(H/'README.md'),immutable_dependencies=pins,mathematical_predecessor_packages=[LARGE,H8],universal_full_input_covector_transport_calibration_package=FRAME,ancillary_completed_separate_reviews=reviews,exact_original_h9_rank_profile=profile[0],same_original_generic_core_interface={'J':'original selectedJ13','K':'originalH9','remainder':'same originalG4','first_subspace':'physicalE3','middle_subspace':'same actualW4'},generic_diagonal_dependence_theorem=theorem,generic_six_slot_wrapper_used=False,all105_nonzero_rankone_3_by4_matrices=r1,all7_actual_E_D3_and_rank6_K_restriction_covers=controls,all1785_quotient_lines_positive=True,occupied_nonzero_quotient_lines=occupied,all28_full_input_and_covector_transports_checked=True,actual_trace_transport_coefficients=cells,same_full_original_CG_span_exact_D3_rank3=True,all_original_G_third_factors_kill_canonical_physical_K=True,only_same_original_I5_supply_E_K_K=True,complete_precise_zero_mu_otherC9_exclusion=True,precise_zero_mu_other_C_point_lower_bound=10,all_higher_profiles10_through13_retained=[r for r in ds[LARGE]['all_remaining_large_h_rank_profiles']if r['other_point_weight_h']>=10],higher_zero_mu_support_excluded=False,selected_own_B_point_lower_bound_claim=False,full_BG_middle_N_or_G_first_lift_removed=False,all_original_factors_lifts_zero_products_and_repetitions_retained=True,full_schema_resolved_dependency_graph=graph,JSON_vertices_include_ancillary_provenance=True,formal_pending=True,production_admitted=False,solver_calls=0,global_rank_claim=None,extension_field_rank_claim=None,global_certified_interval=[18,19])
 assert out==json.loads(json.dumps(out));return out
def main():
 ap=argparse.ArgumentParser();ap.add_argument('--freeze',action='store_true');ap.add_argument('--preflight',action='store_true');a=ap.parse_args();st=time.monotonic();d=compute()
 r=dict(status='COMPLETE_PRECISE_ZERO_MU_OTHER_C9_SAME_ORIGINAL_G4_I5_OBSTRUCTION_PASS',source_sha256=sha(H/'verify.py'),mathematical_specification_sha256=sha(H/'README.md'),canonical_E_cases=7,positive_quotient_five_space_obstructions=1785,actual_trace_transport_coefficients=14336,precise_zero_mu_other_C_point_lower_bound=10,higher_supports_not_excluded=True,formal_pending=True,production_admitted=False,global_rank_claim=None,seconds=time.monotonic()-st)
 if a.preflight:assert not a.freeze;print(json.dumps(dict(r,preflight_only=True),indent=2));return
 if a.freeze:assert not(H/'data.json').exists();(H/'data.json').write_text(json.dumps(d,indent=2)+'\n')
 else:assert d==read(H/'data.json')
 r['data_sha256']=sha(H/'data.json')
 if a.freeze:(H/'verification.json').write_text(json.dumps(r,indent=2)+'\n')
 print(json.dumps(r,indent=2))
if __name__=='__main__':main()
