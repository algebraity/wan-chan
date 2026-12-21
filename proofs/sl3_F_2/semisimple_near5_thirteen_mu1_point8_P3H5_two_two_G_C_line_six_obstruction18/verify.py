"""Count-independent original G8 third-line obstruction with R<=2."""
from pathlib import Path
from itertools import product
from collections import Counter
import argparse,hashlib,importlib.util,json,time
H=Path(__file__).resolve().parent;P=H.parent;ROOT=H.parents[2]
PRE='semisimple_near5_thirteen_mu1_point8_P3H5_two_two_'
PACKAGES={
 PRE+'own_point8_form18':('76f9c27fc677fcceb3c25d55d77c93acc4753248c2463aedeea3f885310d40b7','d63093d89667196197beddc47a10a2e69b9ef1b954bf9ef392b7fa4289c5f89f'),
 PRE+'own_point7_D_remainders_obstruction18':('0ddb2cc7f89bc6adbf52752f7e66da54997614a935064bbfd1fde0ca023e474a','38b5210f62dc1d06860178df60c58c79b835ea4cd83d08cdf8ad82a601b10e60')}
HP='12d5504711889aa56cf9970579c7476a4fe406e1974d08e322b5cc9550f1f1ef';GP='24863c504b5ced04d8acb531131d74f44fd374a554eb3a64598900c3b767fd79'
def sha(p):return hashlib.sha256(p.read_bytes()).hexdigest()
def read(p):return json.loads(p.read_text())
def load(tag,p):
 s=importlib.util.spec_from_file_location(tag,p);m=importlib.util.module_from_spec(s);s.loader.exec_module(m);return m
def dot(a,b):return(a&b).bit_count()&1
def lin(bs,z):
 out=0
 for i,b in enumerate(bs):
  if z>>i&1:out^=b
 return out
def span(vs):
 ss={0}
 for v in vs:
  if v not in ss:ss|={v^w for w in tuple(ss)}
 return ss
def rank(vs):return(len(span(vs))).bit_length()-1
def outer(a,c):return(c if a&1 else 0)^((c<<3)if a&2 else 0)
def compute():
 pins={str((P/n/f).relative_to(ROOT)):h for n,hs in PACKAGES.items()for f,h in zip(('data.json','verify.py'),hs)}
 hp=P/'sem12_three_FLAG4_obstruction18/independent_audit.py';gp=H/'dependency_graph.py';pins[str(hp.relative_to(ROOT))]=HP;pins[str(gp.relative_to(ROOT))]=GP
 for p,h in pins.items():assert sha(ROOT/p)==h,p
 graph=load('G_C_line_six_graph',gp).compute(pins);assert not graph['errors'],graph['errors'];assert graph['all_transitive_shortcuts_redundant']
 A=load('G_C_line_six_actual',hp);im=lambda a,b:sum(A.tr(a,b,1<<j)<<j for j in range(8));D=span([1,4,128]);VQ=[1,4,128];W=span([1,4,64,128]);r1={outer(a,c)for a in(1,2,3)for c in range(1,8)};calibrations=[];cover=[];counts=Counter()
 for beta in sorted(D-{0}):
  U={u for u in W if not dot(beta,u)};ub=[];ss={0,64}
  for u in sorted(U):
   if u not in ss:ub.append(u);ss=span([64]+ub)
  images=[im(u,w)for u,w in product(ub,VQ)];rows=[sum((v>>j&1)<<k for k,v in enumerate(images))for j in range(8)];K=span(rows);bc=sum(dot(beta,w)<<j for j,w in enumerate(VQ));assert len(K)==8 and K&r1=={outer(a,bc)for a in(1,2,3)}
  for gamma in sorted(D-{0}):
   gc=sum(dot(gamma,w)<<j for j,w in enumerate(VQ));PK=span(outer(a,gc)for a in(1,2,3));intersection=K&PK;quotient=rank(list(K)+list(PK))-2;image=span(lin(images,f)for f in range(64)if all(not dot(f,p)for p in PK));same=gamma==beta
   assert rank(intersection)==(2 if same else 0)and quotient==(1 if same else 3)and rank(image)==quotient and image<=D
   if same:assert image=={0,beta}
   calibrations.append(dict(beta=beta,gamma=gamma,physical_U_mod_x_basis=ub,intrinsic_actual_small_pair_rows8=rows,intrinsic_actual_small_rankone_points=sorted(K&r1),provided_common_third_plane=sorted(PK),actual_intersection_rank=rank(intersection),actual_quotient_middle_rank=quotient,actual_full_middle_quotient_image=sorted(image)))
   for kmask in range(256):
    n=kmask.bit_count()
    if n<6:continue
    R=[10+i for i in range(8)if not(kmask>>i&1)];Kslots=[10+i for i in range(8)if kmask>>i&1]
    if len(R)<2:reason='provided_pair_span_at_most_two_plus_R_count_below_four'
    elif not same:reason='positive_actual_quotient_rank_three_above_two_original_R_products'
    else:reason='original_R_quotient_basis_reads_full_B_R_in_D_then_universal_positive_third_rank2'
    counts[reason]+=1;cover.append(dict(beta=beta,gamma=gamma,original_K_slots=Kslots,original_R_slots=R,reason=reason,all_original_C_K_W_restrictions_zero_or_gamma=True,whole_original_subset_excluded=True))
 assert len(calibrations)==49 and len(cover)==1813 and counts=={'provided_pair_span_at_most_two_plus_R_count_below_four':441,'positive_actual_quotient_rank_three_above_two_original_R_products':1176,'original_R_quotient_basis_reads_full_B_R_in_D_then_universal_positive_third_rank2':196}
 d=read(P/(PRE+'own_point7_D_remainders_obstruction18')/'data.json');positives=[]
 for r in d['all7840_positive_actual_AnnS_AnnD_T_third_rank2_minor_certificates']:
  pp=r['positive_literal_first_middle_input_pairs'];tt=r['positive_literal_third_inputs'];vals=[A.tr(*pp[0],tt[0]),A.tr(*pp[1],tt[0]),A.tr(*pp[0],tt[1]),A.tr(*pp[1],tt[1])];assert vals==r['four_actual_coefficient_entries']and(vals[0]*vals[3]^vals[1]*vals[2])==1
  positives.append(dict(physical_geometry_index=r['physical_geometry_index'],actual_first_middle_input_pairs=pp,actual_third_inputs=tt,four_positive_actual_entries=vals,determinant_one=True))
 assert len(positives)==7840
 return dict(scope='Generic originalG8 no>=6 fullthirdW restrictions ononeevenline insidepreciseP3H5active22, plusB8H2A2C2application; no wholeB8/globalclaim.',source_sha256=sha(H/'verify.py'),immutable_dependencies=pins,all49_literal_common_third_plane_quotient_calibrations=calibrations,all1813_complete_original_subset_direction_negatives=cover,complete_original_subset_direction_census=dict(counts),all7840_direct_positive_actual_D_core_minors=positives,count_independent_no_selected_B_point_weight_or_H_count_or_active_A_rank_premise=True,generic_original_G_third_line_six_excluded=True,B8_H2_A2C2_excluded=True,all_original_lifts_zeros_repeats_and_subset_indices_retained=True,no_historical_B7_count_assumed_in_D_core=True,selected_B8_excluded=False,whole_P3H5_branch_excluded=False,full_schema_resolved_dependency_graph=graph,JSON_vertices_include_ancillary_provenance=True,solver_calls=0,formal_pending=True,production_admitted=False,global_rank_claim=None,global_certified_interval=[18,19])
def main():
 st=time.monotonic();ap=argparse.ArgumentParser();ap.add_argument('--freeze',action='store_true');a=ap.parse_args();d=compute()
 if a.freeze:
  assert not(H/'data.json').exists();(H/'data.json').write_text(json.dumps(d,indent=2)+'\n')
 else:assert d==read(H/'data.json')
 g=d['full_schema_resolved_dependency_graph'];out=dict(status='GENERIC_PRECISE_P3H5_G_C_LINE_SIX_OBSTRUCTION_PASS',source_sha256=sha(H/'verify.py'),data_sha256=sha(H/'data.json'),literal_beta_gamma_quotient_cases=49,complete_original_subset_cases=1813,positive_actual_D_core_minors=7840,dependency_JSON_vertices=g['data_nodes'],file_pins=g['unique_file_pins'],seconds=time.monotonic()-st,generic_original_G_third_line_six_excluded=True,B8_H2_A2C2_excluded=True,selected_B8_excluded=False,formal_pending=True,global_rank_claim=None)
 if a.freeze:(H/'verification.json').write_text(json.dumps(out,indent=2)+'\n')
 print(json.dumps(out,indent=2))
if __name__=='__main__':main()
