"""Generic original K5/R3, first-U rank2 and third-W nonzero line."""
from pathlib import Path
from itertools import combinations
import argparse,hashlib,importlib.util,json,time
H=Path(__file__).resolve().parent;P=H.parent;ROOT=H.parents[2];PRE='semisimple_near5_thirteen_mu1_point8_P3H5_two_two_'
PACKAGES={
 PRE+'G_rank7_form18':('d3f36ae2780fcd07ccef694b8a3bca38c8608362624e43592043fc3458103032', '33013a9f1b9e4fc567c70b14523fe3aa765201818e4434d8294dc50cea0369e1'),
 PRE+'G_pair_form18':('b435b07b40d1af614d591112efa5b9996d1ea5ddc549584dd6ec61149ff665f9', 'c006a58f5e34a721baca0a9bf1efc008b0cb91d10d3ce886947be49cd3910ce3'),
 PRE+'own_point8_H3_two_two_obstruction18':('3fda1a68b583edf0b576e3c9674b6e7ab673961a9060a3cc58502067818e5c67', '7d506681a0e070692b8310891a91efa081ee163113042aa4040b5a35d8bfc7e6'),
 PRE+'G5_first_line_third_plane_obstruction18':('eef8dbc2155ad4ad6436f51e4695589557d27c5c5839359cd6db1300fd2a3667', 'f51748e0d20564bca3f5f7c38b5161e7a69e1bf79aa6e5eed1f5d8b6b544064a'),
}
PEERS={PRE+'own_point8_H3_two_two_obstruction18':('3facff3341721d6e8d329fdedc7328f48ccadbd3c585171d6073268286d63de6', '65c5eb7df34b6cf97fb27a34e6fa10c1765895a9c3bd3c64e50413dbb3a593ea')}
HP='12d5504711889aa56cf9970579c7476a4fe406e1974d08e322b5cc9550f1f1ef';GP='24863c504b5ced04d8acb531131d74f44fd374a554eb3a64598900c3b767fd79'
def sha(p):return hashlib.sha256(p.read_bytes()).hexdigest()
def read(p):return json.loads(p.read_text())
def load(tag,p):
 sp=importlib.util.spec_from_file_location(tag,p);m=importlib.util.module_from_spec(sp);sp.loader.exec_module(m);return m
def dot(a,b):return(a&b).bit_count()&1
def span(vs):
 ss={0}
 for v in vs:ss|={v^z for z in tuple(ss)}
 return ss
def rank(vs):
 piv={}
 for v in vs:
  while v:
   j=v.bit_length()-1
   if j in piv:v^=piv[j]
   else:piv[j]=v;break
 return len(piv)
def compute():
 pins={str((P/n/f).relative_to(ROOT)):h for n,hs in PACKAGES.items()for f,h in zip(('data.json','verify.py'),hs)};peerpins={str((P/n/f).relative_to(ROOT)):h for n,hs in PEERS.items()for f,h in zip(('independent_audit.py','independent_audit.json'),hs)};pins.update(peerpins);hp=P/'sem12_three_FLAG4_obstruction18/independent_audit.py';gp=H/'dependency_graph.py';pins[str(hp.relative_to(ROOT))]=HP;pins[str(gp.relative_to(ROOT))]=GP
 for p,h in pins.items():assert sha(ROOT/p)==h,p
 graph=load('genericK5two_scope_graph',gp).compute(pins);assert not graph['errors'],graph['errors'];assert graph['all_transitive_shortcuts_redundant']
 for n,(ss,rr)in PEERS.items():
  a=read(P/n/'independent_audit.json');assert a['audit_source_sha256']==ss and a['subject_source_sha256']==PACKAGES[n][1]and a['subject_data_sha256']==PACKAGES[n][0]and a['status'].endswith('PASS')and a['global_rank_claim']is None
 old=read(P/(PRE+'own_point8_H3_two_two_obstruction18')/'data.json');assert old['complete_B8_H3_A2C2_excluded']and old['original_K_first_AnnS_span_rank4_from_intrinsic_P2_plus_full_U_restriction']and old['original_K_full_C_span_rank3_by_actual_rank2_five_term_Sylvester'];assert len(old['all864_complete_original_R3_frames'])==len(old['all864_positive_original_full_N_inconsistency_certificates'])==864
 unconditional=read(P/(PRE+'G5_first_line_third_plane_obstruction18')/'data.json')['all980_literal_actual_intrinsic_P_Q_and_restriction_kernel_cases'];assert len(unconditional)==980
 A=load('genericK5two_actual',hp);physical=[]
 for r in unconditional:
  S=r['full_original_AH_S_basis'];ab=r['physical_AnnS_mod_x_basis'];Q=[sum(A.tr(a,64,1<<j)<<j for j in range(8))for a in ab];assert Q==r['all_full_intrinsic_Q_columns']and rank(Q)==2
  P2=[sum((v>>j&1)<<i for i,v in enumerate(Q))for j in range(8)];assert span(P2)==span(r['exact_kernel_of_restriction_to_U_basis']);assert rank(P2)==2
  physical.append(dict(full_original_AH_S_basis=S,physical_AnnS_mod_x_basis=ab,actual_same_original_middle_x_columns=Q,intrinsic_first_P2_rank2=True,provided_first_U_rank2_forces_same_first_AnnS_rank4=True))
 assert[c for c in range(3,9)if 4+c-5<=2]==[3]
 supports=[dict(original_K5_slots=list(kk),original_R3_slots=sorted(set(range(8))-set(kk)))for kk in combinations(range(8),5)];assert len(supports)==56
 return dict(scope='GenericoriginalK5/R3 withfirstUspan2 andnonzeroevenCWline; noselectedpoint/Hcount premise.',source_sha256=sha(H/'verify.py'),immutable_dependencies=pins,ancillary_completed_independent_source_and_receipt_pins=peerpins,all980_unconditional_actual_first_P2_and_full_Q2_checks=physical,all56_original_K5_R3_subsets=supports,provided_original_K_first_AnnS_rank=4,provided_original_K_full_C_rank=3,all3_original_active_product_span_cases=[dict(d=0,negative='R3cannotspanfour'),dict(d=1,negative='fullBR_D_quotient_then_actual_third_rank2'),dict(d=2,negative='gamma_beta_actualquotient_then_exactBR2_and_complete864_fullN_contradictions')],complete_original_R3_frames=864,all_original_R_first_S_shifts_and12_full_third_N_parameters_free=True,no_selected_B8_H3_count_or_active_full_W_rank_hypothesis=True,unconditional_980_PQ_literal_table_used_without_its_other_generic_theorem_conclusion=True,generic_original_K5_two_first_third_line_excluded=True,whole_selected_B9_excluded=False,whole_P3H5_branch_excluded=False,full_schema_resolved_dependency_graph=graph,JSON_vertices_include_ancillary_provenance=True,solver_calls=0,formal_pending=True,production_admitted=False,global_rank_claim=None,global_certified_interval=[18,19])
def main():
 st=time.monotonic();ap=argparse.ArgumentParser();ap.add_argument('--freeze',action='store_true');a=ap.parse_args();d=compute();assert d==json.loads(json.dumps(d)),'NoncanonicalJSONbeforefreeze'
 if a.freeze:
  assert not(H/'data.json').exists();(H/'data.json').write_text(json.dumps(d,indent=2)+'\n')
 else:assert d==read(H/'data.json')
 g=d['full_schema_resolved_dependency_graph'];out=dict(status='GENERIC_ORIGINAL_K5_TWO_FIRST_THIRD_LINE_OBSTRUCTION_PASS',source_sha256=sha(H/'verify.py'),data_sha256=sha(H/'data.json'),actual_intrinsic_cases=980,original_K5_subsets=56,complete_original_R3_frames=864,dependency_JSON_vertices=g['data_nodes'],file_pins=g['unique_file_pins'],seconds=time.monotonic()-st,generic_original_K5_two_first_third_line_excluded=True,whole_selected_B9_excluded=False,formal_pending=True,global_rank_claim=None)
 if a.freeze:(H/'verification.json').write_text(json.dumps(out,indent=2)+'\n')
 print(json.dumps(out,indent=2))
if __name__=='__main__':main()
