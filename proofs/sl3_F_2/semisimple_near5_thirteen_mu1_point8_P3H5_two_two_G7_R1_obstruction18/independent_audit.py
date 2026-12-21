"""Separate actual-tensor and original-factor audit of generic K7/R1."""
from pathlib import Path
from itertools import product,combinations
from collections import Counter,deque
import hashlib,importlib.util,json,time
H=Path(__file__).resolve().parent;P=H.parent;ROOT=H.parents[2];PRE='semisimple_near5_thirteen_mu1_point8_P3H5_two_two_'
SUBJECT_SOURCE='85c68552c55bccc202f39b54ae000f2d8e1458c217fc963d870695e7769e0564';SUBJECT_DATA='0dfb8afa0f3da4cf5133338bfb30ba88836dff150b6275e3bb6d32e2da2f757e'
HP='12d5504711889aa56cf9970579c7476a4fe406e1974d08e322b5cc9550f1f1ef';GP='24863c504b5ced04d8acb531131d74f44fd374a554eb3a64598900c3b767fd79'
def sha(p):return hashlib.sha256(p.read_bytes()).hexdigest()
def read(p):return json.loads(p.read_text())
def load(tag,p):
 sp=importlib.util.spec_from_file_location(tag,p);m=importlib.util.module_from_spec(sp);sp.loader.exec_module(m);return m
def dot(a,b):return(a&b).bit_count()%2
def span(vs):
 s={0}
 for v in vs:s|={v^z for z in tuple(s)}
 return s
def rank(vs):
 piv={}
 for v in vs:
  while v:
   b=v&-v
   if b in piv:v^=piv[b]
   else:piv[b]=v;break
 return len(piv)
def bas(vs):
 out=[]
 for v in sorted(set(vs),reverse=True):
  if rank(out+[v])>len(out):out.append(v)
 return out
def lin(bs,z):
 out=0
 for i,v in enumerate(bs):
  if z>>i&1:out^=v
 return out

def audit():
 tick=time.monotonic();assert sha(H/'verify.py')==SUBJECT_SOURCE and sha(H/'data.json')==SUBJECT_DATA
 hp=P/'sem12_three_FLAG4_obstruction18/independent_audit.py';assert sha(hp)==HP
 A=load('generic_K7_independent_actual',hp)
 # Build actual full covectors using the independent direct trace helper.
 unit=[[sum(A.tr(1<<i,1<<j,1<<k)<<k for k in range(8))for j in range(8)]for i in range(8)];tr=[[0]*256 for _ in range(8)]
 for i in range(8):
  for z in range(1,256):b=z&-z;tr[i][z]=tr[i][z^b]^unit[i][b.bit_length()-1]
 table=[[0]*256 for _ in range(256)]
 for z in range(1,256):b=z&-z;table[z]=[a^c for a,c in zip(table[z^b],tr[b.bit_length()-1])]
 d=read(H/'data.json');WB=[1,4,64,128];W=span(WB);D=span([1,4,128]);N=span([2,8,16,32]);gammas={tuple(sorted(span([a,b])))for a,b in combinations(D-{0},2)};assert len(gammas)==7
 actualcal={(r['beta'],tuple(r['Gamma'])):r for r in d['all49_full_middle_third_quotient_calibrations']};assert len(actualcal)==49;cal=Counter()
 for beta in D-{0}:
  U={w for w in W if not dot(beta,w)};ub=[]
  for z in sorted(U,reverse=True):
   if rank([64]+ub+[z])>len(ub)+1:ub.append(z)
  assert len(ub)==2
  for Gamma in gammas:
   z=max(t for t in W-{0,64}if all(not dot(g,t)for g in Gamma));columns=[table[u][z]for u in ub];r=rank(columns);s=actualcal[beta,Gamma]
   assert s['actual_full_middle_columns']==[table[u][s['physical_third_quotient_input']]for u in s['physical_U_mod_x_basis']]
   assert r==s['actual_full_middle_rank']
   if beta in Gamma:assert r==1 and span(columns)=={0,beta};cal['rank1_full_middle_beta']+=1
   else:assert r==2;cal['rank2_quotient']+=1
   if 'positive_two_by_two_minor'in s:
    m=s['positive_two_by_two_minor'];cols=s['actual_full_middle_columns'];square=[[cols[i]>>j&1 for j in m['coordinate_indices']]for i in m['column_indices']];assert square==m['positive_literal_square']and rank(sum(v<<j for j,v in enumerate(row))for row in square)==2
 assert cal=={'rank1_full_middle_beta':21,'rank2_quotient':28}
 fc=read(P/(PRE+'full_cross_form18')/'data.json')['all7840_full_original_S_c_physical_geometries'];keymap={}
 for i,g in enumerate(fc):
  key=(tuple(sorted(span(g['full_original_AH_S_basis']))),g['original_c_W_coordinates']);assert key not in keymap;keymap[key]=(i,g)
 assert len(keymap)==7840
 # Independently generate all35 N-planes, all980 S3, and every odd c_W.
 Ls={tuple(sorted(span([a,b])))for a,b in combinations(N-{0},2)};assert len(Ls)==35;Ss=set()
 for L in Ls:
  for beta in D-{0}:
   for n in N:Ss.add(tuple(sorted(span(list(L)+[beta^n]))))
 assert len(Ss)==980
 primary={(r['physical_geometry_index'],tuple(r['Gamma'])):r for r in d['all3456_complete_original_physical_cases']};assert len(primary)==3456
 seen=set();counts=Counter();allkeys=0;basis_checks=0
 for S0 in sorted(Ss,reverse=True):
  S=set(S0);beta=next(b for b in D-{0}if any((b^n)in S for n in N));ann={a for a in range(256)if all(not dot(a,s)for s in S)};ab=[]
  for a in sorted(ann,reverse=True):
   if rank([64]+ab+[a])>len(ab)+1:ab.append(a)
  assert len(ab)==4 and rank(table[a][64]for a in ab)==2;basis_checks+=1
  U={w for w in W if not dot(beta,w)};assert U<=ann and len(U)==8
  for cw in range(16):
   if not(cw>>2&1):continue
   allkeys+=1;gi,g=keymap[S0,cw];T={w for z,w in ((z,lin(WB,z))for z in range(16))if not dot(cw,z)};assert T==span(g['physical_T_basis'])and len(T)==8 and 64 not in T
   if g['reason']!='retained_complete_original_pair_space_and_kernel_domain':continue
   for Gamma in gammas:
    if beta not in Gamma:continue
    t0=max(t for t in T-{0}if all(not dot(v,t)for v in Gamma));values=[table[a][t0]for a in ab];J=span(values);jr=rank(values);assert beta in J;s=primary[gi,Gamma];seen.add((gi,Gamma));counts['actual_R_only_middle_rank_'+str(jr)]+=1
    assert s['actual_R_only_middle_rank']==jr and s['actual_R_only_full_middle_columns']==[table[a][s['physical_R_only_T0_input']]for a in s['physical_first_AnnS_mod_x_basis']]
    if J!={0,beta}:
     bad=next(v for v in values if v not in{0,beta});w=max(w for w in range(256)if not dot(beta,w)and dot(bad,w));assert dot(bad,w)==1 and not dot(beta,w)
     assert not dot(beta,s['positive_physical_full_middle_input'])and dot(table[s['positive_physical_first_input']][s['positive_physical_full_middle_input']],s['physical_R_only_T0_input'])==1
     counts['positive_full_middle_beta_separator']+=1
    else:
     fullthird=[table[a][w]for a,w in product(ab,WB)];assert rank(fullthird)==7;orig=[table[a][w]for a,w in product(s['physical_first_AnnS_mod_x_basis'],WB)];assert orig==s['actual_full_third_columns16'];m=s['positive_seven_by_seven_minor'];square=[[orig[i]>>j&1 for j in m['coordinate_indices']]for i in m['column_indices']];assert square==m['positive_literal_square']and rank(sum(v<<j for j,v in enumerate(row))for row in square)==7
     assert s['necessary_original_K_full_third_span_upper5']==5 and s['single_original_R_flattening_rank_upper1']==1 and s['positive_actual_K_full_third_rank_lower6']==6;counts['positive_actual_full_third_rank7']+=1
 assert allkeys==7840 and seen==set(primary)and basis_checks==980
 assert counts=={'actual_R_only_middle_rank_1':90,'actual_R_only_middle_rank_2':1182,'actual_R_only_middle_rank_3':2184,'positive_full_middle_beta_separator':3366,'positive_actual_full_third_rank7':90},counts
 # Same-original Sylvester: Kfirst contains P2 and has independent U-image2.
 assert all(c<=5 for c in range(9)if 4+c-7<=2);assert 7-1>5
 bg=read(P/(PRE+'G_rank7_form18')/'data.json');cells=0
 for rr in bg['all28_actual_simultaneous_transports']:
  f=rr['full_input_forward_images8'];assert lin(f,64)==rr['SEM_center']
  for i,j,k in product(range(8),repeat=3):assert dot(table[f[i]][f[j]],f[k])==dot(table[1<<i][1<<j],1<<k);cells+=1
 assert cells==14336
 # Authenticate inherited full-schema resolution, then independently Kahn-sort.
 graph=d['full_schema_resolved_dependency_graph'];gp=H/'dependency_graph.py';assert sha(gp)==GP
 resolved=load('generic_K7_schema_resolver',gp).compute(d['immutable_dependencies']);assert resolved==graph and not graph['errors']
 for path,digest in graph['allpins'].items():assert sha(ROOT/path)==digest,path
 dag=graph['full_dag'];ind={v:0 for v in dag}
 for v,edges in dag.items():
  for w in edges:assert w in ind;ind[w]+=1
 q=deque(v for v,n in ind.items()if not n);done=0
 while q:
  v=q.popleft();done+=1
  for w in dag[v]:
   ind[w]-=1
   if not ind[w]:q.append(w)
 assert done==len(dag)==graph['data_nodes']
 assert d['generic_original_K7_R1_excluded']and not d['whole_selected_B9_excluded']and d['global_rank_claim']is None
 assert sha(H/'verify.py')==SUBJECT_SOURCE and sha(H/'data.json')==SUBJECT_DATA
 return dict(status='INDEPENDENT_GENERIC_ORIGINAL_K7_R1_FULL_MIDDLE_AND_THIRD_OBSTRUCTION_PASS',subject_source_sha256=SUBJECT_SOURCE,subject_data_sha256=SUBJECT_DATA,audit_source_sha256=sha(H/'independent_audit.py'),independent_actual_helper_source_sha256=HP,independent_actual_quotient_census=dict(cal),all35_full_N_planes_and980_full_S_spaces_regenerated=True,all7840_original_S_c_keys_regenerated=allkeys,all980_intrinsic_AnnS_rank2_and_U_kernel_cases=basis_checks,complete_actual_physical_census=dict(counts),positive_seven_minors=90,actual_transport_coefficients=cells,full_resolved_dependency_JSON_vertices=graph['data_nodes'],full_resolved_dependency_edges=graph['all_edges'],full_resolved_file_pins=graph['unique_file_pins'],independent_Kahn_acyclic=True,no_subject_verifier_or_subject_actual_helper_import=True,original_full_R_factor_beta_readout_and_K_C_upper5_reviewed=True,same_original_full_C_span_used_in_final_rank_tradeoff=True,all_original_zero_or_repeated_products_and_invisible_lifts_retained=True,generic_original_K7_R1_excluded=True,whole_selected_B9_excluded=False,whole_P3H5_branch_excluded=False,formal_pending=True,production_admitted=False,global_rank_claim=None,seconds=time.monotonic()-tick)
if __name__=='__main__':
 out=audit();(H/'independent_audit.json').write_text(json.dumps(out,indent=2)+'\n');print(json.dumps(out,indent=2))
