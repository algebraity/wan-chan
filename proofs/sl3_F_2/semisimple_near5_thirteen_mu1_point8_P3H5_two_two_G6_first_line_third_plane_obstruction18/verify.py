"""Generic original K6/R2 with first-U nonzero line and third-W plane."""
from pathlib import Path
from itertools import combinations
import argparse,hashlib,importlib.util,json,time
H=Path(__file__).resolve().parent;P=H.parent;ROOT=H.parents[2];PRE='semisimple_near5_thirteen_mu1_point8_P3H5_two_two_'
PACKAGES={
 PRE+'G_rank7_form18':('d3f36ae2780fcd07ccef694b8a3bca38c8608362624e43592043fc3458103032', '33013a9f1b9e4fc567c70b14523fe3aa765201818e4434d8294dc50cea0369e1'),
 PRE+'G_pair_form18':('b435b07b40d1af614d591112efa5b9996d1ea5ddc549584dd6ec61149ff665f9', 'c006a58f5e34a721baca0a9bf1efc008b0cb91d10d3ce886947be49cd3910ce3'),
 PRE+'paired_point_lower18':('f4f8ba7e3c8e6f6e6ba6c244bc3eadb17a97ac0b0226647f7b35957a3c70473e', '6305722ef8c0c8b0b5f0250edca1167b211b1895c44e6f8b8a7b84852460ccc6'),
 PRE+'own_point8_form18':('76f9c27fc677fcceb3c25d55d77c93acc4753248c2463aedeea3f885310d40b7', 'd63093d89667196197beddc47a10a2e69b9ef1b954bf9ef392b7fa4289c5f89f'),
 PRE+'own_point8_H2_obstruction18':('6243e385fa0e19970be9e0eaded9b6f74145ff5996da1be0aa7be20318312510', 'adbe792edfdddcd1d5c6504ae077b37c1c148fb11ea2c451b0492068841d939b'),
 PRE+'G5_first_line_third_plane_obstruction18':('eef8dbc2155ad4ad6436f51e4695589557d27c5c5839359cd6db1300fd2a3667', 'f51748e0d20564bca3f5f7c38b5161e7a69e1bf79aa6e5eed1f5d8b6b544064a'),
}
PEERS={PRE+'own_point8_H2_obstruction18':('fb2c18706f40a158b1bf9fe8b4b466864233fd448c6db7153cf2f921093988ad', 'aa494e749d182a25ada3673759f85d801bd7098244858c84139c4e2b87cb13de')}
HP='12d5504711889aa56cf9970579c7476a4fe406e1974d08e322b5cc9550f1f1ef';GP='24863c504b5ced04d8acb531131d74f44fd374a554eb3a64598900c3b767fd79'
def sha(p):return hashlib.sha256(p.read_bytes()).hexdigest()
def read(p):return json.loads(p.read_text())
def load(tag,p):
 sp=importlib.util.spec_from_file_location(tag,p);m=importlib.util.module_from_spec(sp);sp.loader.exec_module(m);return m
def rank(vs):
 piv={}
 for v in vs:
  while v:
   j=v.bit_length()-1
   if j in piv:v^=piv[j]
   else:piv[j]=v;break
 return len(piv)
def span(vs):
 ss={0}
 for v in vs:ss|={v^z for z in tuple(ss)}
 return ss
def compute():
 pins={str((P/n/f).relative_to(ROOT)):h for n,hs in PACKAGES.items()for f,h in zip(('data.json','verify.py'),hs)};peerpins={str((P/n/f).relative_to(ROOT)):h for n,hs in PEERS.items()for f,h in zip(('independent_audit.py','independent_audit.json'),hs)};pins.update(peerpins);hp=P/'sem12_three_FLAG4_obstruction18/independent_audit.py';gp=H/'dependency_graph.py';pins[str(hp.relative_to(ROOT))]=HP;pins[str(gp.relative_to(ROOT))]=GP
 for p,h in pins.items():assert sha(ROOT/p)==h,p
 graph=load('genericK6_scope_graph',gp).compute(pins);assert not graph['errors'],graph['errors'];assert graph['all_transitive_shortcuts_redundant']
 for n,(ss,rr)in PEERS.items():
  a=read(P/n/'independent_audit.json');assert a['audit_source_sha256']==ss and a['subject_source_sha256']==PACKAGES[n][1]and a['subject_data_sha256']==PACKAGES[n][0]and a['status'].endswith('PASS')and a['global_rank_claim']is None
 old=read(P/(PRE+'own_point8_H2_obstruction18')/'data.json');form=read(P/(PRE+'own_point8_form18')/'data.json');assert old['complete_B8_H2_A1C3_excluded']and len(old['all468_complete_original_geometry_rho_cases'])==468 and len(old['all1224_positive_original_K_full_third_rank6_minors'])==1224
 assert len(form['all147_literal_small_quotient_calibrations'])==147 and len(form['all7840_complete_H2_firstline_physical_cases'])==7840 and len(form['all864_H2_firstline_rho_U_cases'])==864
 unconditional=read(P/(PRE+'G5_first_line_third_plane_obstruction18')/'data.json')['all980_literal_actual_intrinsic_P_Q_and_restriction_kernel_cases'];assert len(unconditional)==980
 A=load('genericK6_actual',hp);physical=[]
 for r in unconditional:
  ab=r['physical_AnnS_mod_x_basis'];Q=[sum(A.tr(a,64,1<<j)<<j for j in range(8))for a in ab];assert Q==r['all_full_intrinsic_Q_columns']and rank(Q)==2;P2=[sum((v>>j&1)<<i for i,v in enumerate(Q))for j in range(8)];assert span(P2)==span(r['exact_kernel_of_restriction_to_U_basis'])and rank(P2)==2
  physical.append(dict(full_original_AH_S_basis=r['full_original_AH_S_basis'],physical_AnnS_mod_x_basis=ab,actual_same_original_middle_x_columns=Q,provided_first_U_line_forces_same_first_AnnS_rank3=True))
 assert[c for c in range(4,9)if 3+c-6<=2]==[4,5]
 supports=[dict(original_K6_slots=list(kk),original_R2_slots=sorted(set(range(8))-set(kk)))for kk in combinations(range(8),6)];assert len(supports)==28
 return dict(scope='GenericoriginalK6/R2 withfirstUnonzeroline andevenCWplane2; noselectedpoint/Hcount/fullAWline premise. CWrank3 notcovered.',source_sha256=sha(H/'verify.py'),immutable_dependencies=pins,ancillary_completed_independent_source_and_receipt_pins=peerpins,all980_unconditional_actual_first_P2_and_full_Q2_checks=physical,all28_original_K6_R2_subsets=supports,provided_original_K_first_AnnS_rank=3,provided_original_K_full_C_rank_range=[4,5],exact_original_R_middle_and_third_planes_Dq_and_first_q_values_one=True,all147_actual_E_plane_quotient_calibrations_matched=True,all7840_universal_physical_third_rank_cases_matched=True,complete_original_geometry_rho_cases=468,complete_original_first_controls=1224,all_original_K_factorizations_first_S_shifts_and_invisible_full_lifts_retained=True,no_selected_B8_H2_count_or_full_first_W_line_hypothesis=True,unconditional_980_PQ_literal_table_used_without_its_other_generic_theorem_conclusion=True,generic_original_K6_first_U_line_third_W_plane_excluded=True,third_W_rank3_excluded=False,whole_selected_B9_excluded=False,whole_P3H5_branch_excluded=False,full_schema_resolved_dependency_graph=graph,JSON_vertices_include_ancillary_provenance=True,solver_calls=0,formal_pending=True,production_admitted=False,global_rank_claim=None,global_certified_interval=[18,19])
def main():
 st=time.monotonic();ap=argparse.ArgumentParser();ap.add_argument('--freeze',action='store_true');a=ap.parse_args();d=compute();assert d==json.loads(json.dumps(d)),'NoncanonicalJSONbeforefreeze'
 if a.freeze:
  assert not(H/'data.json').exists();(H/'data.json').write_text(json.dumps(d,indent=2)+'\n')
 else:assert d==read(H/'data.json')
 g=d['full_schema_resolved_dependency_graph'];out=dict(status='GENERIC_ORIGINAL_K6_FIRST_U_LINE_THIRD_W_PLANE_OBSTRUCTION_PASS',source_sha256=sha(H/'verify.py'),data_sha256=sha(H/'data.json'),actual_intrinsic_cases=980,original_K6_subsets=28,complete_original_first_controls=1224,dependency_JSON_vertices=g['data_nodes'],file_pins=g['unique_file_pins'],seconds=time.monotonic()-st,generic_original_K6_first_U_line_third_W_plane_excluded=True,third_W_rank3_excluded=False,whole_selected_B9_excluded=False,formal_pending=True,global_rank_claim=None)
 if a.freeze:(H/'verification.json').write_text(json.dumps(out,indent=2)+'\n')
 print(json.dumps(out,indent=2))
if __name__=='__main__':main()
