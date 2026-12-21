from pathlib import Path
from itertools import combinations,product
from collections import Counter,defaultdict
import hashlib,importlib.util,json,time
H=Path(__file__).resolve().parent;R=H.parents[2];P=H.parent;PRE='semisimple_near5_thirteen_mu1_point8_P3H5_two_two_'
def load(n,p):
 sp=importlib.util.spec_from_file_location(n,p);m=importlib.util.module_from_spec(sp);sp.loader.exec_module(m);return m
SS='c1ad7685e6f6c1ee0ddf7b93d3d5761678e27998cec97450b547b915a4f18bab';DD='41965b00fc53e4bb8faae4ae07f9738fb9cd858af813549917c14d89a793f9c3'
def sha(p):return hashlib.sha256(p.read_bytes()).hexdigest()
assert sha(H/'verify.py')==SS and sha(H/'data.json')==DD
assert sha(P/(PRE+'G7_R1_obstruction18')/'independent_audit.py')=='97f216d29409a114046f11bd85df0eca61c5661c2fe9d040ef2c394a327fe414'
assert sha(P/'sem12_three_FLAG4_obstruction18/independent_audit.py')=='12d5504711889aa56cf9970579c7476a4fe406e1974d08e322b5cc9550f1f1ef'
M=load('own_K7_math',P/(PRE+'G7_R1_obstruction18')/'independent_audit.py');rank,span,lin,dot=M.rank,M.span,M.lin,M.dot
A=load('own_actual_trace',P/'sem12_three_FLAG4_obstruction18/independent_audit.py')
def xor(vs):
 z=0
 for v in vs:z^=v
 return z
def outer(a,c,w=3):return xor(c<<(w*i)for i in range(2)if a>>i&1)
def basis(vs):
 out=[]
 for v in sorted(set(vs),reverse=True):
  if rank(out+[v])>len(out):out.append(v)
 return out
st=time.monotonic();units=[[sum(A.tr(1<<i,1<<j,1<<k)<<k for k in range(8))for j in range(8)]for i in range(8)];rt=[[0]*256 for _ in range(8)]
for i in range(8):
 for b in range(1,256):v=b&-b;rt[i][b]=rt[i][b^v]^units[i][v.bit_length()-1]
table=[[0]*256 for _ in range(256)]
for a in range(1,256):v=a&-a;table[a]=[b^c for b,c in zip(table[a^v],rt[v.bit_length()-1])]
WB=[1,4,64,128];VQ=[1,4,128];W=span(WB);D=span(VQ);N=span([2,8,16,32]);r1small={outer(a,c)for a,c in product(range(1,4),range(1,8))};locals=[];bybeta=defaultdict(list);counts=Counter()
for beta in sorted(D-{0}):
 ub=[]
 for w in sorted(W,reverse=True):
  if not dot(beta,w)and rank([64]+ub+[w])>len(ub)+1:ub.append(w)
 assert len(ub)==2
 vv=[table[u][w]for u,w in product(ub,VQ)];rows=[sum((v>>j&1)<<k for k,v in enumerate(vv))for j in range(8)];K0=span(rows);spaces={tuple(sorted(span(list(K0)+[v])))for v in range(64)if v not in K0};spaces=[set(s)for s in spaces if rank(set(s)&r1small)==4];assert len(spaces)==3
 for rho in(1,2,3):
  qco=next(z for z in(1,2,3)if not dot(rho,z));q=lin(ub,qco);Dq=span(table[q][w]for w in W);assert len(Dq)==4
  counts['all21_beta_rho']+=1;rs=rank(table[q][1<<j]for j in range(8))+rank(table[q^64][1<<j]for j in range(8))
  if rs>8:counts['positive_paired_A_q_failures']+=1;continue
  assert rs==8
  pairset=set()
  # Opposite normalization: choose C basis, contract its physical W duals
  # to read full B, then normalize only the simultaneous R index order.
  for cc in combinations(sorted(Dq-{0}),2):
   ds=[max(t for t in W if[dot(c,t)for c in cc]==[int(i==j)for j in range(2)])for i in range(2)];bb=[table[q][t]for t in ds];assert span(bb)==Dq
   z=sorted(zip(bb,cc));bb=[a for a,b in z];cc=[b for a,b in z];assert tuple(zip(bb,cc))not in pairset;pairset.add(tuple(zip(bb,cc)))
   for au in product([a for a in(1,2,3)if dot(a,qco)],repeat=2):
    ps=[outer(a,sum(dot(c,w)<<j for j,w in enumerate(VQ)))for a,c in zip(au,cc)];counts['all_local_R2_profiles']+=1;allowed=[]
    for S in spaces:
     E={outer(rho,c)for c in range(8)if outer(rho,c)in S}
     if len(E)!=4 or not set(ps)<=S:continue
     residual=[row^xor(p for p,b in zip(ps,bb)if b>>j&1)for j,row in enumerate(rows)]
     if all(v in E for v in residual):allowed.append(sorted(S))
    if not allowed:counts['positive_small_common_first_failure']+=1;continue
    li=len(locals);locals.append(dict(beta=beta,ub=ub,rho=rho,q=q,bb=bb,cc=cc,au=au));bybeta[beta].append(li);counts['retained_local_R2_profiles']+=1
assert counts=={'all21_beta_rho':21,'positive_paired_A_q_failures':12,'all_local_R2_profiles':108,'positive_small_common_first_failure':18,'retained_local_R2_profiles':90},counts
fc=json.loads((P/(PRE+'full_cross_form18')/'data.json').read_text())['all7840_full_original_S_c_physical_geometries'];annx={v for v in range(256)if not dot(v,64)};cosetcache={};allfinal=[];pointc=Counter();digest=hashlib.sha256();nr1={xor(c<<(3*i)for i in range(3)if a>>i&1)for a,c in product(range(1,8),repeat=2)};assert len(nr1)==49
for gi,g in enumerate(fc):
 if g['reason']!='retained_complete_original_pair_space_and_kernel_domain':continue
 S=span(g['full_original_AH_S_basis']);key=tuple(sorted(S));beta=next(b for b in D-{0}if any((b^n)in S for n in N));ab=[];ann={v for v in range(256)if all(not dot(v,s)for s in S)}
 for a in sorted(ann,reverse=True):
  if rank([64]+ab+[a])>len(ab)+1:ab.append(a)
 assert len(ab)==4
 tb=basis(span(g['physical_T_basis']));assert len(tb)==3;counts['all_actual_S_c_contexts']+=1
 for li in bybeta[beta]:
  l=locals[li];bb,cc=l['bb'],l['cc'];cachekey=(key,tuple(l['ub']))
  if cachekey not in cosetcache:
   cs=defaultdict(set)
   for a in annx:
    z=sum(dot(a,u)<<j for j,u in enumerate(l['ub']));cs[z].add(min(a^s for s in S))
   assert all(len(v)==4 for v in cs.values());cosetcache[cachekey]={z:sorted(v)for z,v in cs.items()}
  csets=cosetcache[cachekey];choices=[csets[z]for z in l['au']]
  for AA in product(*choices):
   counts['all_original_first_controls']+=1
   third=[table[a][w]^xor(c for A0,b,c in zip(AA,bb,cc)if dot(A0,a)and dot(b,w))for a,w in product(ab,WB)];rr=rank(third)
   if rr>5:counts['positive_full_third_rank_above5']+=1;continue
   old=[table[a][t]^xor(b for A0,b,c in zip(AA,bb,cc)if dot(A0,a)and dot(c,t))for a,t in product(ab,tb)];ro=rank(old);L=rank(old+bb)
   if L>6 or ro>min(5,L-1):counts['positive_original_middle_BG7_deficit']+=1;continue
   assert ro==4 and L==5;q=l['q'];fb=[]
   for a in ab:
    if rank([64,q]+fb+[a])>len(fb)+2:fb.append(a)
   assert len(fb)==3
   vals=[table[a][t]^xor(b for A0,b,c in zip(AA,bb,cc)if dot(A0,a)and dot(c,t))for a,t in product(fb,tb)];assert rank(vals)==4 and rank(vals+bb)==5
   assert all((table[q][t]^xor(b for A0,b,c in zip(AA,bb,cc)if dot(A0,q)and dot(c,t)))==0 for t in span(tb))
   prows=[sum((v>>j&1)<<k for k,v in enumerate(vals))for j in range(8)];space=span(prows);assert len(space)==16;points=sorted(space&nr1);pr=rank(points);pointc[len(points),pr]+=1
   if pr<4:counts['positive_rankone_generation_failures']+=1
   else:assert len(points)==4 and pr==4;counts['positive_four_point_six_slot_parity_failures']+=1
   rec=dict(physical_geometry=gi,full_original_B_R=bb,full_original_C_R=cc,canonical_full_A_R_mod_S=list(AA),actual_full_third_rank=rr,rankone_points=len(points),rankone_span=pr);allfinal.append(rec)
   digest.update(gi.to_bytes(2,'little')+bytes(bb+cc+list(AA)+[rr,len(points),pr]))
assert counts['all_actual_S_c_contexts']==1152 and counts['all_original_first_controls']==222720,counts
assert counts['positive_full_third_rank_above5']==211200 and counts['positive_original_middle_BG7_deficit']==8928 and counts['positive_rankone_generation_failures']==2532 and counts['positive_four_point_six_slot_parity_failures']==60,counts
out=dict(scope='Independent exploratory full actual-c genericK6/R2 AUline reconstruction, no CWrank premise, no subject verifier/helper imports.',census=dict(counts),rankone_census=[dict(points=p,rank=r,count=n)for(p,r),n in sorted(pointc.items())],all2592_original_final_controls=allfinal,final_original_control_digest=digest.hexdigest(),seconds=time.monotonic()-st,global_rank_claim=None)
# Bind the separate reconstruction to every positive primary certificate.
subject=json.loads((H/'data.json').read_text());ctx=subject['all1152_separate_original_S_c_physical_contexts'];pl=subject['all108_complete_original_local_R2_profiles'];families=subject['all13920_complete_original_first_families'];assert len(ctx)==1152 and len(pl)==108 and len(families)==13920
fclook={i:g for i,g in enumerate(fc)if g['reason']=='retained_complete_original_pair_space_and_kernel_domain'};assert{c['prior_fullcross_physical_geometry_index']for c in ctx}==set(fclook)
# Each primary completing-word pair is a distinct full original Annx/S coset.
rep_cache={};seen=set();ours_final={(r['physical_geometry'],tuple(r['full_original_B_R']),tuple(r['full_original_C_R']),tuple(r['canonical_full_A_R_mod_S']))for r in allfinal};primary_final=set()
def factor_data(control):
 ci,li,z0,z1=control;c=ctx[ci];l=pl[li];assert (ci,li)in familyset
 ab=c['physical_first_AnnS_mod_x_basis'];aa=[a|((z0>>j&1)<<2)|((z1>>j&1)<<3)for j,a in enumerate(l['original_A_R_U_coordinates'])];return c,l,ab,aa,l['full_original_B_R'],l['full_original_C_R']
def ck(vs,minor,r):
 ii,jj,mm=minor;actual=[sum((vs[i]>>j&1)<<k for k,j in enumerate(jj))for i in ii];assert len(ii)==len(jj)==r and actual==mm and rank(actual)==r
familyset={tuple(f)for f in families};assert len(familyset)==13920
assert familyset=={(i,j)for i,c in enumerate(ctx)for j,l in enumerate(pl)if l['retained']and l['beta']==c['beta']}
for i,c in enumerate(ctx):
 g0=fclook[c['prior_fullcross_physical_geometry_index']];S0=span(c['full_original_AH_S_basis']);ab0=c['physical_first_AnnS_mod_x_basis'];assert i==c['physical_context_index']and S0==span(g0['full_original_AH_S_basis'])and span(c['physical_T_basis'])==span(g0['physical_T_basis'])
 assert rank([64]+ab0)==5 and all(not dot(a,b)for a in ab0+[64]for b in S0)
 assert span([64]+ab0[:2])=={w for w in W if not dot(c['beta'],w)}
# Directly verify every supplied selected coefficient, using our actual tensor.
for control,minor in subject['all211200_positive_actual_full_third_six_minors']:
 key=tuple(control);assert key not in seen;seen.add(key);c,l,ab,aa,bb,cc=factor_data(control);vs=[]
 for index in minor[0]:
  i,j=divmod(index,4);a=ab[i];w=WB[j];vs.append(table[a][w]^xor(cv for av,b,cv in zip(aa,bb,cc)if(av>>i&1)and dot(b,w)))
 ii,jj,mm=minor;actual=[sum((v>>j&1)<<k for k,j in enumerate(jj))for v in vs];assert actual==mm and rank(actual)==6
assert len(seen)==211200
for rr in subject['all11520_original_remaining_controls_with_positive_middle_rank_or_rankone_parity_obstruction']:
 control=rr['original_control'];key=tuple(control);assert key not in seen;seen.add(key);c,l,ab,aa,bb,cc=factor_data(control);tb=c['physical_T_basis'];old=[table[a][t]^xor(b for av,b,cv in zip(aa,bb,cc)if(av>>i&1)and dot(cv,t))for i,a in enumerate(ab)for t in tb];assert old==rr['all12_actual_K_full_middle_columns']
 assert rank(old)==rr['actual_K_middle_rank']and rank(old+bb)==5 and span(old+bb)==span(rr['complete_joined_middle_span_basis5'])
 if rank(old)==5:ck(old,rr['positive_actual_five_minor'],5);continue
 assert rank(old)==4;q=l['physical_q'];fb=rr['physical_first_AnnS_mod_q_basis'];co={lin(ab,z):z for z in range(16)};v=[table[a][t]^xor(b for av,b,cv in zip(aa,bb,cc)if dot(av,co[a])and dot(cv,t))for a,t in product(fb,tb)];rows=[sum((z>>j&1)<<k for k,z in enumerate(v))for j in range(8)];S=span(rows);points=sorted(S&nr1);assert rows==rr['all8_actual_K_pair_image_rows']and sorted(S)==rr['complete_actual_pair_four_space']and points==rr['all_nonzero_rankone_points']and rank(points)==rr['rankone_point_span_rank']
 if rank(points)==4:assert len(points)==4
 ci=control[0]
 if ci not in rep_cache:
  S0=span(c['full_original_AH_S_basis']);rep_cache[ci]={z:min(a for a in annx if all(dot(a,w)==(z>>j&1)for j,w in enumerate(ab)))for z in range(16)}
 AA=tuple(rep_cache[ci][a]for a in aa);primary_final.add((c['prior_fullcross_physical_geometry_index'],tuple(bb),tuple(cc),AA))
assert primary_final==ours_final and len(primary_final)==2592
expected={(ci,li,z0,z1)for ci,li in familyset for z0,z1 in product(range(4),repeat=2)};assert seen==expected and len(seen)==222720
# Direct calibration and local witness checks, no subject verifier invocation.
for r in subject['all21_complete_original_beta_rho_quotient_and_paired_cases']:
 q=r['physical_q'];beta=r['beta'];ub=r['physical_U_mod_x_basis'];assert rank(table[q][1<<j]for j in range(8))==r['actual_rank_q']and rank(table[q^64][1<<j]for j in range(8))==r['actual_rank_q_plus_x'];assert span(table[q][w]for w in WB)==set(r['actual_Dq_plane'])
 for tag,z in [('positive_actual_q_rank_minor',q),('positive_actual_q_plus_x_rank_minor',q^64)]:
  if tag in r:ck([table[z][1<<j]for j in range(8)],r[tag],r['actual_rank_q']if z==q else r['actual_rank_q_plus_x'])
 for e in r['all_three_small_common_first_quotients']:
  S0=set(e['provided_small_pair_space']);rho=r['rho_U'];E={outer(rho,z)for z in range(8)if outer(rho,z)in S0};assert E==set(e['complete_common_first_intersection'])and rank(E)==e['common_first_rank']
  if len(E)==4:
   vals=[table[a][w]for a,w in product(ub,VQ)];im=span(lin(vals,z)for z in range(64)if all(not dot(z,v)for v in E));assert im==set(e['actual_full_middle_quotient_image'])==set(r['actual_Dq_plane'])
for l in pl:
 beta=l['beta'];ub=l['physical_U_mod_x_basis'];bb=l['full_original_B_R'];cc=l['full_original_C_R'];au=l['original_A_R_U_coordinates'];q=l['physical_q'];dq=span(table[q][w]for w in WB);assert span(bb)==span(cc)==dq
 assert all(table[q][w]==xor(cv for b,cv in zip(bb,cc)if dot(b,w))for w in WB)
 qz=next(z for z in(1,2,3)if lin(ub,z)==q);assert all(dot(a,qz)for a in au)
 ps=[outer(a,sum(dot(cv,w)<<j for j,w in enumerate(VQ)))for a,cv in zip(au,cc)];assert ps==l['original_R_small_products'];vals=[table[a][w]for a,w in product(ub,VQ)];rows=[sum((v>>j&1)<<k for k,v in enumerate(vals))for j in range(8)];res=[v^xor(pp for pp,b in zip(ps,bb)if b>>j&1)for j,v in enumerate(rows)]
 for r in l['all_three_original_pair_domain_cases']:
  S0=set(r['provided_small_pair_space']);E={outer(l['rho_U'],z)for z in range(8)if outer(l['rho_U'],z)in S0}
  if r['reason']=='positive_original_R_product_outside_provided_space':v=ps[r['original_R_slot']];mask=r['positive_linear_functional6'];assert dot(mask,v)and all(not dot(mask,z)for z in S0)
  elif r['reason']=='positive_actual_R_subtracted_row_outside_common_first_plane':v=res[r['full_middle_coordinate']];mask=r['positive_linear_functional6'];assert dot(mask,v)and all(not dot(mask,z)for z in E)
  elif r['reason']=='provided_active_common_first_rank_below2':assert rank(E)<2
  else:assert set(ps)<=S0 and rank(E)==2 and all(v in E for v in res)
# All ordered zero/independent-point six-slot profiles, including zeros/repeats.
parity=Counter()
for six in product(range(5),repeat=6):
 ps=[0 if z==0 else 1<<(z-1)for z in six]
 if not xor(ps):assert rank(ps)<4;parity[rank(ps)]+=1
assert{str(k):v for k,v in sorted(parity.items())}==subject['all15625_ordered_four_point_six_slot_zero_sum_rank_census']
g=subject['full_schema_resolved_dependency_graph'];gp=H/'dependency_graph.py';assert sha(gp)=='24863c504b5ced04d8acb531131d74f44fd374a554eb3a64598900c3b767fd79';assert load('own_K6_schema',gp).compute(subject['immutable_dependencies'])==g
for p,digest0 in g['allpins'].items():assert sha(R/p)==digest0,p
from collections import deque
ind={v:0 for v in g['full_dag']}
for v,edges in g['full_dag'].items():
 for w in edges:assert w in ind;ind[w]+=1
Q=deque(v for v,n in ind.items()if not n);done=0
while Q:
 v=Q.popleft();done+=1
 for w in g['full_dag'][v]:
  ind[w]-=1
  if not ind[w]:Q.append(w)
assert done==len(ind)==g['data_nodes']
assert sha(H/'verify.py')==SS and sha(H/'data.json')==DD
out.pop('all2592_original_final_controls');out.update(scope='Complete independent genericK6 first-U-line original-factor obstruction audit, all actual c contexts, no third rank premise.',status='INDEPENDENT_GENERIC_ORIGINAL_K6_FIRST_U_LINE_COMPLETE_ACTUAL_C_OBSTRUCTION_PASS',subject_source_sha256=SS,subject_data_sha256=DD,audit_source_sha256=sha(H/'independent_audit.py'),all211200_primary_six_minors_directly_checked=True,all8928_primary_five_minors_directly_checked=True,all2592_primary_rankone_spaces_directly_checked=True,complete_primary_control_set_equals_all13920_families_times16=True,separate_descending_bases_and_full_first_covector_cosets=True,all_original_C_W_ranks_and_invisible_lifts_retained=True,no_subject_verifier_or_subject_actual_helper_import=True,full_dependency_JSON_vertices=g['data_nodes'],full_dependency_edges=g['all_edges'],full_dependency_file_pins=g['unique_file_pins'],independent_Kahn_acyclic=True,generic_original_K6_first_U_line_excluded=True,whole_selected_B9_excluded=False,whole_P3H5_branch_excluded=False,formal_pending=True,production_admitted=False,seconds=time.monotonic()-st)
(H/'independent_audit.json').write_text(json.dumps(out,indent=2)+'\n');print(json.dumps(out,indent=2))
