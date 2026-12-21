"""Generic original K4 two-line obstruction via complete full-lift Ann(Q) equations."""
from pathlib import Path
from itertools import product
from collections import Counter
import argparse,hashlib,importlib.util,json,time
H=Path(__file__).resolve().parent;P=H.parent;ROOT=H.parents[2]
DN='semisimple_near5_thirteen_mu1_point8_P3H5_two_two_own_point7_distinct_R_full_domain18'
DPIN='94af6bda87612383b852d2d066fdeba9895f5435cb7937e0036d80cb028ce9e4';SPIN='9d76ed400385abf498eb3f5c8f44f8deba20144dc4af2744066257eec7801d99'
HP='ec94d8c3cb9b88e08b7884952afc59f4225be60d2d211a61a8f6d91d41dfac47';GP='24863c504b5ced04d8acb531131d74f44fd374a554eb3a64598900c3b767fd79'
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
def certificate(eq):
 ps={}
 for i,(row,rhs)in enumerate(eq):
  mask=1<<i
  while row:
   p=row&-row
   if p in ps:r,h,m=ps[p];row^=r;rhs^=h;mask^=m
   else:ps[p]=row,rhs,mask;break
  else:
   if rhs:return mask
 raise AssertionError('A complete original full-lift family satisfies this necessary block')

def compute():
 hp=P/'semisimple_near5_thirteen_mu1_P4H3_high_profile_obstruction18/independent_audit.py';gp=H/'dependency_graph.py';mp=P/DN/'GENERIC_K4_LINE_DOMAIN_SEMANTICS.md'
 pins={str((P/DN/'data.json').relative_to(ROOT)):DPIN,str((P/DN/'verify.py').relative_to(ROOT)):SPIN,str(hp.relative_to(ROOT)):HP,str(gp.relative_to(ROOT)):GP,str(mp.relative_to(ROOT)):sha(mp)}
 for p,h in pins.items():assert sha(ROOT/p)==h,p
 A=load('K4_AnnQ_actual',hp);DG=load('K4_AnnQ_graph',gp);graph=DG.compute(pins);assert not graph['errors']and graph['all_transitive_shortcuts_redundant']
 d=read(P/DN/'data.json');frames=d['all41436_complete_original_R_frames'];geoms=d['all27440_actual_R_only_geometry_contexts'];assert len(frames)==41436
 wb=[1,4,64,128];vq=[1,4,128];W=span(wb);N=span([2,8,16,32]);nb=[2,8,16,32];cache={};actual_blocks=[];records=[];counts=Counter();pairings=0
 for fi,r in enumerate(frames):
  assert r['original_R_frame_index']==fi;gi=r['actual_geometry_index'];g=geoms[gi]
  if gi not in cache:
   ab=g['physical_first_AnnS_mod_x_basis'];gamma=g['physical_gamma'];wg=next(w for w in sorted(W)if dot(gamma,w));Q=span(A.image(64,u)for u in span([64]+ab));assert len(Q)==4 and Q<=N
   # The actual rank-two first image vanishes on U. Thus an original
   # nonzero K first U line adds a third first direction independently.
   matrix_rows=[A.image(a,64)for a in ab];Pcols=[sum(((row>>j)&1)<<i for i,row in enumerate(matrix_rows))for j in range(8)];assert len(basis(Pcols))==2
   fc={lin([64]+ab,z):z>>1 for z in range(32)};uv=[fc[u]for u in g['physical_U_mod_x_basis']];assert all(not dot(p,u)for p,u in product(Pcols,uv))
   qn=set(Q);gn=[]
   for n in nb:
    if n not in qn:gn.append(n);qn=span(list(qn)+[n])
   assert len(gn)==2 and qn==N
   zb=basis(z for z in range(256)if all(not dot(q,z)for q in Q));assert len(zb)==6
   target=[A.tau(a,w,z)for a,w,z in product(ab,wb,zb)];np=[sum(dot(n,z)<<j for j,n in enumerate(nb))for z in zb];gpbits=[sum(dot(n,z)<<j for j,n in enumerate(gn))for z in zb]
   block=dict(actual_geometry_index=gi,physical_first_AnnS_mod_x_basis=ab,physical_middle_W_basis=wb,physical_third_AnnQ_basis=zb,actual_intrinsic_full_Q_basis=basis(Q),actual_intrinsic_first_P_basis=basis(Pcols),actual_original_K_U_input_coordinates=uv,known_gamma_full_W_representative=gamma,physical_gamma_one_input_w=wg,all_two_common_g_N_mod_Q_generators=gn,actual_full96_tensor_coefficients=sum(v<<j for j,v in enumerate(target)))
   actual_blocks.append(block);cache[gi]=(ab,gamma,wg,zb,target,np,gpbits)
  ab,gamma,wg,zb,target,np,gpbits=cache[gi];aa=r['original_A_R_AnnS_coordinates'];bb=r['full_original_B_R'];cc=[lin(vq,c)for c in r['original_C_R_W_codes']];eq=[];Mbits=0;constant=[]
  for i,w in product(range(4),wb):
   active=[j for j in range(4)if aa[j]>>i&1 and dot(bb[j],w)]
   M=A.tau(ab[i],w,wg)^(sum(dot(cc[j],wg)for j in active)%2);Mbits|=M<<(4*i+wb.index(w))
   for k,z in enumerate(zb):
    row=sum(np[k]<<(4*j)for j in active)^(gpbits[k]<<16 if M else 0)
    base=(sum(dot(cc[j],z)for j in active)%2)^(M*dot(gamma,z));rhs=target[len(eq)]^base;eq.append((row,rhs));constant.append(base)
  assert len(eq)==96
  columns=[sum(((row>>j)&1)<<i for i,(row,rhs)in enumerate(eq))for j in range(18)];rhs=sum(h<<i for i,(row,h)in enumerate(eq));mask=certificate(eq)
  assert 0<mask<1<<96 and all(not dot(mask,c)for c in columns)and dot(mask,rhs)==1
  cr=len(basis(columns));assert len(basis(columns+[rhs]))==cr+1
  counts[r['stratum']]+=1;counts['coefficient_rank_'+str(cr)]+=1;counts['positive_inconsistent_systems']+=1;pairings+=19
  records.append(dict(original_R_frame_index=fi,actual_geometry_index=gi,known_original_K_first_middle_matrix16=Mbits,all18_full96_original_R_N_and_common_K_N_variable_columns=columns,actual_affine_constant_full96=sum(v<<j for j,v in enumerate(constant)),actual_full96_affine_target=rhs,coefficient_rank=cr,augmented_rank=cr+1,positive_nonzero_original_equation_XOR_mask=mask,positive_original_equation_indices=[i for i in range(96)if mask>>i&1],all18_variable_certificate_pairings_zero=True,actual_affine_target_certificate_pairing_one=True))
 assert len(records)==counts['positive_inconsistent_systems']==41436 and counts['middle_rank_2']==12384 and counts['middle_rank_3']+counts['middle_rank_4']==29052
 assert pairings==787284
 bg=read(P/'semisimple_near5_thirteen_mu1_point8_P3H5_two_two_G_rank7_form18/data.json');cells=0
 for tr in bg['all28_actual_simultaneous_transports']:
  fw=tr['full_input_forward_images8'];assert lin(fw,64)==tr['SEM_center']
  for i,j,k in product(range(8),repeat=3):assert A.tau(fw[i],fw[j],fw[k])==A.tau(1<<i,1<<j,1<<k);cells+=1
 assert cells==14336
 for p,h in pins.items():assert sha(ROOT/p)==h,p
 return dict(scope='Generic original G8 K4/R4 two-nonzero-line obstruction inside precise SEM13mu1 otherCpoint8 P3H5active22; B7H3rhoDifferent corollary only, no wholeB7/branch/globalclaim.',source_sha256=sha(H/'verify.py'),immutable_dependencies=pins,generic_original_K4_line_hypotheses_explicit=True,actual_intrinsic_K_middle_x_rank=2,original_K_first_and_full_third_ranks_forced=3,all_original_R_C_N_parameters=16,all_common_K_third_N_mod_Q_parameters=2,all_original_A_R_S_shifts_and_invisible_K_lifts_free=True,all_actual_AnnQ_block_geometries=actual_blocks,all41436_positive_full_original_inconsistency_certificates=records,complete_inconsistency_census=dict(counts),direct_positive_certificate_pairing_checks=pairings,actual_full_coefficient_equations=96*41436,actual_transport_coefficients=cells,generic_original_K4_two_line_configuration_excluded=True,B7_H3_rho_different_beta_excluded=True,higher_selected_point_applications_require_their_own_two_line_bridge=True,domain_historical_B7_scope_labels_preserved=True,full_schema_resolved_dependency_graph=graph,graph_vertices_are_JSON_payloads_not_all_theorem_premises=True,solver_calls=0,formal_pending=True,selected_B7_excluded=False,whole_P3H5_branch_excluded=False,global_rank_claim=None,global_certified_interval=[18,19])

def main():
 st=time.monotonic();ap=argparse.ArgumentParser();ap.add_argument('--freeze',action='store_true');args=ap.parse_args();d=compute()
 if args.freeze:
  assert not(H/'data.json').exists();(H/'data.json').write_text(json.dumps(d,indent=2)+'\n')
 else:assert d==read(H/'data.json')
 out=dict(status='PRECISE_P3H5_GENERIC_ORIGINAL_K4_TWO_LINE_OBSTRUCTION_PASS',source_sha256=sha(H/'verify.py'),data_sha256=sha(H/'data.json'),positive_original_inconsistency_certificates=41436,direct_positive_certificate_pairings=787284,seconds=time.monotonic()-st,B7_H3_rho_different_beta_excluded=True,generic_K4_line_scope=True,selected_B7_excluded=False,formal_pending=True,global_rank_claim=None)
 if args.freeze:(H/'verification.json').write_text(json.dumps(out,indent=2)+'\n')
 print(json.dumps(out,indent=2))
if __name__=='__main__':main()
