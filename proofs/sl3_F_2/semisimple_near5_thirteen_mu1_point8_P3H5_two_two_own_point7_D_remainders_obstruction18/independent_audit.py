"""Independent exact full-middle containment and positive third-rank exclusion."""
from pathlib import Path
from itertools import product,combinations
from collections import Counter
import hashlib,importlib.util,json,time
H=Path(__file__).resolve().parent;P=H.parent;ROOT=H.parents[2]
DATA='0ddb2cc7f89bc6adbf52752f7e66da54997614a935064bbfd1fde0ca023e474a'
SOURCE='38b5210f62dc1d06860178df60c58c79b835ea4cd83d08cdf8ad82a601b10e60'
def sha(p):return hashlib.sha256(p.read_bytes()).hexdigest()
def read(p):return json.loads(p.read_text())
def load(name,p):
 s=importlib.util.spec_from_file_location(name,p);m=importlib.util.module_from_spec(s);s.loader.exec_module(m);return m
def dot(a,b):return(a&b).bit_count()%2
def span(vs):
 s={0}
 for v in vs:s|={v^w for w in tuple(s)}
 return s
def basis(vs):
 bs=[];s={0}
 for v in sorted(vs):
  if v not in s:bs.append(v);s|={v^w for w in tuple(s)}
 return bs
def lin(vs,z):
 r=0
 for i,v in enumerate(vs):
  if z>>i&1:r^=v
 return r
def main():
 start=time.monotonic();before={f:sha(H/f)for f in('data.json','verify.py','verification.json','dependency_graph.py')}
 assert before['data.json']==DATA and before['verify.py']==SOURCE;d=read(H/'data.json')
 ap=P/'semisimple_near5_thirteen_mu1_P4H3_high_profile_obstruction18/independent_audit.py';gp=P/'semisimple_near5_thirteen_mu1_point8_P4H4_obstruction18/independent_dependency_graph.py'
 assert sha(ap)=='ec94d8c3cb9b88e08b7884952afc59f4225be60d2d211a61a8f6d91d41dfac47';assert sha(gp)=='e5f7490e69ad90bcb17f38e480631529426a689440a206189064c12ae9a7b601'
 A,G=load('B7_D_independent_actual',ap),load('B7_D_independent_graph',gp)
 pins,dag=G.independent_graph(d['immutable_dependencies'],d['full_schema_resolved_dependency_graph'])
 fd=read(P/'semisimple_near5_thirteen_mu1_point8_P3H5_two_two_full_cross_form18/data.json')
 gs=fd['all7840_full_original_S_c_physical_geometries'];records=d['all7840_positive_actual_AnnS_AnnD_T_third_rank2_minor_certificates'];assert len(gs)==len(records)==7840
 D=span([1,4,128]);annD={u for u in range(256)if all(not dot(u,z)for z in D)};ad=basis(annD);assert len(ad)==5
 ranks=Counter();keys=set();positive=0
 for gi,(g,r)in enumerate(zip(gs,records)):
  assert gi==r['physical_geometry_index'];ab,tb=g['physical_AnnS_mod_x_basis'],g['physical_T_basis'];S=span(g['full_original_AH_S_basis']);T=span(tb)
  assert span([64]+ab)=={u for u in range(256)if all(not dot(u,s)for s in S)}and len(T)==8 and 64 not in T
  key=tuple(sorted(S)),tuple(sorted(T));assert key not in keys;keys.add(key)
  assert r['full_original_S_basis']==g['full_original_AH_S_basis']and r['original_odd_c_W']==g['original_c_W_coordinates']
  assert r['physical_first_AnnS_mod_x_basis']==ab and r['physical_third_T_basis']==tb
  middle=r['physical_middle_AnnD_basis'];assert len(middle)==5 and span(middle)==annD
  rows=[sum(dot(A.image(a,t),b)<<(5*i+j)for i,a in enumerate(ab)for j,b in enumerate(middle))for t in tb]
  rr=len(basis(rows));assert rr==r['actual_third_flattening_rank']in(2,3)and rows==r['actual_three_third_flattening_rows20'];ranks[str(rr)]+=1
  ii,jj=r['positive_minor_third_row_indices'];p,q=r['positive_minor_first_middle_column_indices'];assert 0<=ii<jj<3 and p!=q and 0<=p<20 and 0<=q<20
  pairs=[[ab[k//5],middle[k%5]]for k in(p,q)]
  assert pairs==r['positive_literal_first_middle_input_pairs']and [tb[ii],tb[jj]]==r['positive_literal_third_inputs']
  vals=[A.tau(a,b,t)for t in(tb[ii],tb[jj])for a,b in pairs]
  assert vals==r['four_actual_coefficient_entries']and(vals[0]*vals[3]^vals[1]*vals[2])==r['positive_minor_determinant']==1;positive+=1
  # Independent increasing-coordinate annihilator basis gives same actual rank.
  rerows=[sum(dot(A.image(a,t),b)<<(5*i+j)for i,a in enumerate(ab)for j,b in enumerate(ad))for t in tb]
  assert len(basis(rerows))==rr and all(A.image(64,t)in D for t in T)
  assert r['common_original_active_G_third_line_would_force_rank_at_most1']
 assert positive==7840 and dict(ranks)==d['complete_actual_third_rank_census']=={'2':1008,'3':6832}
 support=read(P/'semisimple_near5_thirteen_mu1_point8_P3H5_two_two_own_point7_form18/data.json')
 relevant={tuple(s['original_B7_active_slots']):s for s in support['all1716_original_B7_support_cases']if s['h']in(2,3)}
 applications=d['all1260_original_support_applications'];assert len(applications)==len(relevant)==1260;seen=set();ac=Counter()
 for r in applications:
  k=tuple(r['original_B7_active_slots']);assert k not in seen;seen.add(k);s=relevant[k];assert r['original_R_slots']==s['original_inactive_R_slots'];ac[str(s['h'])]+=1
  if s['h']==2:assert r['whole_original_support_excluded']and r['reason']=='three_original_R_products_basis_after_quotient_by_one_active_product_force_full_B_R_in_D'
  else:assert r['rho_equals_beta_required']and r['rho_different_beta_retained']and r['reason']=='rho_beta_R4_minimal_actual_U_V_W_expression_forces_full_B_R_in_D'
 assert seen==set(relevant)
 # Exhaustive elementary coefficient readout for every p/R basis in each
 # complete small pair extension. All eight full middle coordinates kept.
 generic=read(P/'alternating_2x3x3_rankone_extensions_F2/data.json');K=span(generic['actual_middle_image_basis']);quotients=Counter()
 for ex in generic['complete_four_dimensional_extensions']:
  if ex['rankone_span_dimension']!=4:continue
  ps=ex['nonzero_rankone_matrices']
  for p in ps:
   for R in combinations([r for r in ps if r!=p],3):
    bs=[p]+list(R)
    if len(span(bs))!=16:continue
    coord={lin(bs,z):z for z in range(16)}
    # Actual full middle coordinates 0,2,7 form the intrinsic D basis;
    # all other full coordinates are zero, not free projected lifts.
    middle_rows=[0]*8
    for j,k in zip((0,2,7),generic['actual_middle_image_basis']):middle_rows[j]=k
    masks=[coord[row]for row in middle_rows]
    full_R=[sum(((mask>>i)&1)<<j for j,mask in enumerate(masks))for i in(1,2,3)]
    assert all(b in D for b in full_R)
    expected=2 if p in K else 3;assert len(basis(full_R))==expected
    assert all(lin(bs,coord[k])==k for k in K)
    quotients[str(expected)]+=1
 assert set(quotients)=={'2','3'}
 cells=0;bg=read(P/'semisimple_near5_thirteen_mu1_point8_P3H5_two_two_G_rank7_form18/data.json')
 for tr in bg['all28_actual_simultaneous_transports']:
  fw=tr['full_input_forward_images8'];assert lin(fw,64)==tr['SEM_center']
  for i,j,k in product(range(8),repeat=3):assert A.tau(fw[i],fw[j],fw[k])==A.tau(1<<i,1<<j,1<<k);cells+=1
 assert cells==d['actual_transport_coefficients']==14336
 for field in('all_H2G5_selected_B7_supports_excluded','H3G4_rho_beta_selected_B7_excluded','H3G4_rho_different_beta_retained','H4G3_retained','all_unknown_original_full_lifts_retained','no_R_only_U_V_V_assumption'):assert d[field]
 assert not d['selected_B7_excluded']and not d['whole_P3H5_branch_excluded']and d['global_rank_claim']is None
 assert before=={f:sha(H/f)for f in before}
 out=dict(status='INDEPENDENT_B7_H2_AND_H3_BETA_FULL_D_REMAINDERS_OBSTRUCTION_PASS',subject_source_sha256=SOURCE,subject_data_sha256=DATA,audit_source_sha256=sha(H/'independent_audit.py'),authenticated_file_pins=len(pins),complete_JSON_vertices=len(dag),complete_full_edges=sum(map(len,dag.values())),all_physical_S_c_contexts=7840,positive_literal_two_minors=7840,independently_rebased_third_rank_census=dict(ranks),original_support_applications=dict(ac),complete_original_p_R_basis_full_middle_coefficient_rank_census=dict(quotients),actual_transport_coefficients=cells,original_full_B_R_in_D_derived_without_C_R_assumption=True,all_full_middle_coordinates_and_full_other_lifts_retained=True,no_R_only_U_V_V_block_or_zero_k_alpha_c_identification=True,primary_bytes_preserved=True,subject_verifier_not_imported=True,selected_B7_excluded=False,formal_pending=True,global_rank_claim=None,seconds=time.monotonic()-start)
 (H/'independent_audit.json').write_text(json.dumps(out,indent=2)+'\n');print(json.dumps(out,indent=2))
if __name__=='__main__':main()
