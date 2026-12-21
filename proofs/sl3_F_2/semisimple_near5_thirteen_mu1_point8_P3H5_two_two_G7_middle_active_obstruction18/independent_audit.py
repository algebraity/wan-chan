"""Separate actual-trace / affine middle-word audit of seven active G slots.

Independent physical bases, full A modulo S signatures, and direct B(w) word
readouts replace the subject pair-kernel parameterization.  The unrestricted
32-variable third lift system is checked as four independent 16-row systems.
"""
from pathlib import Path
from itertools import product,combinations,combinations_with_replacement
from collections import Counter,defaultdict,deque
import hashlib,importlib.util,json,time
H=Path(__file__).resolve().parent;P=H.parent;ROOT=H.parents[2]
PRE='semisimple_near5_thirteen_mu1_point8_P3H5_two_two_'
SS='0ce55d0611d7e177c90daddc930afda2222762b1f98ef48c6101bba4273a85f2'
DD='4da0b6c7206931c3c196564e269c6faf394299b08b79cebf8c88f0daecbcdbcf'
HP='12d5504711889aa56cf9970579c7476a4fe406e1974d08e322b5cc9550f1f1ef'
GP='24863c504b5ced04d8acb531131d74f44fd374a554eb3a64598900c3b767fd79'
WB=[1,4,64,128];VQ=[1,4,128];NB=[2,8,16,32]
def sha(p):return hashlib.sha256(p.read_bytes()).hexdigest()
def read(p):return json.loads(p.read_text())
def load(tag,p):
 s=importlib.util.spec_from_file_location(tag,p);m=importlib.util.module_from_spec(s);s.loader.exec_module(m);return m
def xor(xs):
 z=0
 for x in xs:z^=x
 return z
def lin(bs,z):return xor(b for i,b in enumerate(bs)if z>>i&1)
def dot(a,b):return(a&b).bit_count()&1
def rank(xs):
 piv={}
 for x in xs:
  while x:
   b=x&-x
   if b in piv:x^=piv[b]
   else:piv[b]=x;break
 return len(piv)
def span(xs):
 s={0}
 for x in xs:s|={x^z for z in tuple(s)}
 return s
def basis(xs):
 bs=[]
 for x in sorted(set(xs),reverse=True):
  if rank(bs+[x])>len(bs):bs.append(x)
 return bs
def outer(a,c,n=4):return xor(c<<(3*i)for i in range(n)if a>>i&1)
def factor(p):
 for c in range(1,8):
  for a in range(1,16):
   if outer(a,c)==p:return a,c
 raise AssertionError(p)
def mask_inconsistent(rows):
 piv={}
 for i,(x,b)in enumerate(rows):
  mask=1<<i
  while x:
   k=x&-x
   if k in piv:y,c,n=piv[k];x^=y;b^=c;mask^=n
   else:piv[k]=(x,b,mask);break
  if not x and b:
   assert xor(rows[j][0]for j in range(len(rows))if mask>>j&1)==0
   assert xor(rows[j][1]for j in range(len(rows))if mask>>j&1)==1
   return mask
 return None
def checkminor(cols,m,n):
 ii,jj,sq=m;assert len(ii)==len(jj)==n
 vv=[sum((cols[i]>>j&1)<<k for k,j in enumerate(jj))for i in ii]
 assert vv==sq and rank(vv)==n
def signature(gi,aa,cc,rep):
 pairs=[(rep[a],c)for a,c in zip(aa,cc)]
 order=sorted(range(7),key=lambda i:pairs[i])+[7]
 return(gi,tuple(pairs[i]for i in order)),order

def audit():
 tick=time.monotonic();assert sha(H/'verify.py')==SS and sha(H/'data.json')==DD
 hp=P/'sem12_three_FLAG4_obstruction18/independent_audit.py';assert sha(hp)==HP
 A=load('G7_independent_direct_trace',hp)
 un=[[sum(A.tr(1<<i,1<<j,1<<k)<<k for k in range(8))for j in range(8)]for i in range(8)]
 rt=[[0]*256 for _ in range(8)]
 for i in range(8):
  for z in range(1,256):b=z&-z;rt[i][z]=rt[i][z^b]^un[i][b.bit_length()-1]
 table=[[0]*256 for _ in range(256)]
 for z in range(1,256):b=z&-z;table[z]=[a^c for a,c in zip(table[z^b],rt[b.bit_length()-1])]
 d=read(H/'data.json');fc=read(P/(PRE+'full_cross_form18')/'data.json')['all7840_full_original_S_c_physical_geometries']
 W=span(WB);D=span(VQ);N=span(NB);annx={z for z in range(256)if not dot(z,64)}
 r1={outer(a,c)for a,c in product(range(1,16),range(1,8))};sr1={outer(a,c,2)for a,c in product(range(1,4),range(1,8))};assert len(r1)==105
 small={};smallcount=0
 for beta in sorted(D-{0},reverse=True):
  ub=[]
  for u in sorted(W,reverse=True):
   if not dot(beta,u)and rank([64]+ub+[u])>len(ub)+1:ub.append(u)
  vv=[table[u][w]for u,w in product(ub,VQ)];rows=[sum((v>>j&1)<<i for i,v in enumerate(vv))for j in range(8)];K=span(rows);assert len(K)==8 and rank(K&sr1)==2
  ss={tuple(sorted(span(list(K)+[p])))for p in range(64)if p not in K};ss=[set(s)for s in ss if rank(set(s)&sr1)==4];assert len(ss)==3
  for s,rho in product(ss,(1,2,3)):assert rank(s&{outer(rho,c,2)for c in range(8)})<=2;smallcount+=1
  small[beta]=(ub,ss)
 assert smallcount==63
 contexts={};profiles={};bwdomains={};cnt=Counter();rankc=Counter();digest=hashlib.sha256()
 for gi,g in enumerate(fc):
  if g['reason']!='retained_complete_original_pair_space_and_kernel_domain':continue
  S=span(g['full_original_AH_S_basis']);ab=[]
  for a in sorted((a for a in range(256)if all(not dot(a,s)for s in S)),reverse=True):
   if rank([64]+ab+[a])>len(ab)+1:ab.append(a)
  tb=basis(span(g['physical_T_basis']));third=[table[a][w]for a,w in product(ab,WB)];tr=rank(third);assert tr in(5,7)
  cnt['actual_S_c_contexts']+=1;contexts[gi]=(S,ab,tb,tr)
  if tr==7:cnt['positive_third_rank7_contexts']+=1;continue
  vv=[table[a][t]for a,t in product(ab,tb)];rows=[sum((v>>j&1)<<i for i,v in enumerate(vv))for j in range(8)];K=span(rows);assert len(K)==32 and rank(K&r1)<5
  exts={tuple(sorted(span(list(K)+[p])))for p in r1-K};good=[set(s)for s in exts if rank(set(s)&r1)==6];assert len(good)==1
  points=sorted(good[0]&r1);rels=[z for z in range(1,1<<len(points))if not lin(points,z)]
  seq=[]
  # Enumerate all unordered zero/repeat K lists independently of circuit types.
  for idx in combinations_with_replacement(range(len(points)+1),7):
   ps=[0 if i==len(points)else points[i]for i in idx]
   if xor(ps):continue
   for r in [0]+points:
    if rank(ps+[r])==6:seq.append(ps+[r])
  if len(points)==7:
   assert len(seq)==0 and len(rels)==1 and rels[0].bit_count()==3
   cnt['seven_point_triangle_contexts']+=1;continue
  assert len(points)==8 and sorted(z.bit_count()for z in rels)==[3,6,7]and len(seq)==11
  cnt['eight_point_exception_contexts']+=1
  csection={sum(dot(c,t)<<j for j,t in enumerate(tb)):c for c in D};assert len(csection)==8
  rep={z:min(a for a in annx if all(dot(a,w)==(z>>j&1)for j,w in enumerate(ab)))for z in range(16)}
  for ps in seq:
   fs=[factor(p)if p else None for p in ps]
   zeros=[(a,c)for a,c in product(range(16),range(8))if not a or not c]if 0 in ps else[None]
   for zero in zeros:
    fs0=[zero if p is None else p for p in fs];aa=[a for a,c in fs0];cc=[csection[c]for a,c in fs0]
    assert rank(aa)==4
    key,order=signature(gi,aa,cc,rep);assert key not in profiles
    # Directly read all possible original B(w) words; no kernel basis or
    # subject particular B solution is used in this enumeration.
    image=defaultdict(list)
    for word in range(256):image[lin(ps,word)].append(word)
    assert len(image)==64 and len(image[0])==4 and 127 in image[0]
    choices={}
    for w in WB:
     value=sum(dot(v,w)<<i for i,v in enumerate(vv));assert len(image[value])==4
     choices[w]=image[value]
    options=[]
    for ws in product(*(choices[w]if w!=64 else[127]for w in WB)):
     bw=[sum((ws[j]>>i&1)<<j for j in range(4))for i in range(8)];assert all(b>>2&1 for b in bw[:7])and not bw[7]>>2&1
     active=[sum(((a>>i&1)and(b>>j&1))<<k for k,(a,b)in enumerate(zip(aa,bw)))for i in range(4)for j in range(4)]
     targets=[table[a][w]^lin(cc,active[4*i+j])for i,a in enumerate(ab)for j,w in enumerate(WB)]
     assert all(not t&~sum(NB)for t in targets)
     witness=None
     for n in reversed(NB):
      k=n.bit_length()-1;eq=[(word,t>>k&1)for word,t in zip(active,targets)];mask=mask_inconsistent(eq)
      if mask is not None:witness=(k,mask);break
     assert witness is not None
     rankc[4*rank(active)]+=1;cnt['inconsistent_full_32_variable_third_lift_systems']+=1
     ordered=tuple(bw[i]for i in order);options.append(ordered)
     digest.update(bytes([gi&255,gi>>8])+bytes(v for pair in key[1]for v in pair)+bytes(ordered)+bytes([witness[0]])+witness[1].to_bytes(2,'little'))
    assert len(set(options))==64
    profiles[key]=(aa,cc,ab,tb)
    bwdomains[key]=set(options)
 cnt['effective_original_factor_profiles']=len(profiles)
 assert cnt=={'actual_S_c_contexts':1152,'positive_third_rank7_contexts':1092,'seven_point_triangle_contexts':48,'eight_point_exception_contexts':12,'inconsistent_full_32_variable_third_lift_systems':59136,'effective_original_factor_profiles':924},cnt
 # Every primary coefficient and positive witness is bound to this separate
 # domain via the actual full A/S representatives and full C|W covectors.
 pc={r['physical_context_index']:r for r in d['all1152_complete_original_physical_contexts']};assert len(pc)==1152
 pprofiles=d['all924_complete_original_effective_factor_profiles'];pkeys={};primary_bw=defaultdict(set);direct=Counter();spre=[sum(((w>>i)&1)<<(4*i)for i in range(8))for w in range(256)]
 for r in pc.values():
  gi=r['prior_fullcross_physical_geometry_index'];S,ab,tb,tr=contexts[gi];pa=r['physical_first_AnnS_mod_x_basis'];pt=r['physical_T_basis'];assert span([64]+pa)==span([64]+ab)and span(pt)==span(tb)
  vv=[table[a][w]for a,w in product(pa,WB)];assert vv==r['all16_actual_full_third_columns']and rank(vv)==r['actual_full_third_rank']==tr
  if tr==7:checkminor(vv,r['positive_actual_seven_minor'],7);direct['positive_actual_seven_minors']+=1;continue
  vals=[table[a][t]for a,t in product(pa,pt)];rs=[sum((v>>j&1)<<i for i,v in enumerate(vals))for j in range(8)];K=span(rs);assert vals==r['actual_full_middle_tensor_columns']and rs==r['all8_actual_opposite_image_rows']
  inside=K&r1;assert inside==set(r['all_rankone_points_in_actual_image'])
  E=set(r['unique_complete_provided_pair_six_space']);assert K<=E and rank(E&r1)==6 and E&r1==set(r['all_nonzero_rankone_points'])
  groups={min(p^k for k in K)for p in r1-K};failed={x['nonzero_coset']:x for x in r['complete_failed_rankone_cosets']}
  goodkeys={min(p^k for k in K)for p in E-K};assert len(goodkeys)==1 and set(failed)==groups-goodkeys
  for q,z in failed.items():
   pts=r1&span(list(K)+[q]);assert pts==set(z['all_rankone_points'])and rank(pts)==z['rankone_span_dimension']<6
  points=r['all_nonzero_rankone_points'];assert[z for z in range(1,1<<len(points))if not lin(points,z)]==r['all_nonzero_rankone_relation_words']
  direct['complete_pair_extension_domains']+=1
 pseen=set()
 for pi,p in enumerate(pprofiles):
  assert pi==p['profile_index'];ct=pc[p['physical_context_index']];gi=ct['prior_fullcross_physical_geometry_index'];S,_,_,_=contexts[gi];ab=ct['physical_first_AnnS_mod_x_basis'];tb=ct['physical_T_basis'];aa=p['original_first_AnnS_words'];cc=p['original_third_W_representatives'];ps=p['original_eight_slot_pair_profile'];BB=p['particular_full_original_middle_columns'];kb=p['complete_original_pair_kernel_basis']
  rep={z:min(a for a in annx if all(dot(a,w)==(z>>j&1)for j,w in enumerate(ab)))for z in range(16)}
  key,order=signature(gi,aa,cc,rep);assert key in profiles and key not in pseen;pseen.add(key);pkeys[pi]=(key,order)
  assert ps==[outer(a,sum(dot(c,t)<<j for j,t in enumerate(tb)))for a,c in zip(aa,cc)]and not xor(ps[:7])and rank(ps)==6
  assert all(table[a][t]==xor(b for av,b,c in zip(aa,BB,cc)if(av>>i&1)and dot(c,t))for i,a in enumerate(ab)for t in tb)
  assert all(not dot(b,64)for b in BB)
  kernel={z for z in range(256)if not lin(ps,z)};assert kernel==span(kb)and len(kernel)==4 and 127 in kernel and lin(kb,p['original_middle_parameter_own_bits'])==127
  direct['complete_original_middle_readouts']+=96
 assert pseen==set(profiles)
 for c in d['all59136_positive_original_full_third_lift_inconsistency_certificates']:
  pi=c['profile_index'];p=pprofiles[pi];ct=pc[p['physical_context_index']];ab=ct['physical_first_AnnS_mod_x_basis'];aa=p['original_first_AnnS_words'];cc=p['original_third_W_representatives'];BB=p['particular_full_original_middle_columns'];kb=p['complete_original_pair_kernel_basis'];z0,z1=c['original_middle_W_parameter_words'];key,order=pkeys[pi]
  bw=[sum(dot(b,w)<<j for j,w in enumerate(WB))^(z0 if kb[0]>>i&1 else 0)^(z1 if kb[1]>>i&1 else 0)for i,b in enumerate(BB)]
  bkey=tuple(bw[i]for i in order);assert bkey in bwdomains[key]and bkey not in primary_bw[key];primary_bw[key].add(bkey)
  active=[sum(((a>>i&1)and(b>>j&1))<<k for k,(a,b)in enumerate(zip(aa,bw)))for i in range(4)for j in range(4)]
  targets=[table[a][w]^lin(cc,active[4*i+j])for i,a in enumerate(ab)for j,w in enumerate(WB)]
  assert c['coefficient_rank']==4*rank(active)
  mask=c['positive_original_equation_XOR_mask'];assert mask and mask<1<<128
  coeff=0;rhs=0
  for row in range(128):
   if not mask>>row&1:continue
   ij,k=divmod(row,8);rhs^=targets[ij]>>k&1
   if 1<<k in NB:coeff^=spre[active[ij]]<<NB.index(1<<k)
  assert coeff==0 and rhs==1
  direct['positive_primary_128_equation_XOR_witnesses']+=1
 assert set(primary_bw)==set(bwdomains)and all(primary_bw[k]==bwdomains[k]for k in bwdomains)
 # Check literal small-image calibrations, exact original R-index coverage,
 # the full simultaneous transports and immutable provenance.
 for r in d['all7_actual_small_pair_four_space_and_common_first_domains']:
  ub=r['physical_U_mod_x_basis'];vv=[table[u][w]for u,w in product(ub,VQ)];assert vv==r['all6_actual_small_full_middle_columns']
  K=span(sum((v>>j&1)<<i for i,v in enumerate(vv))for j in range(8));assert K==span(r['actual_small_opposite_image_basis'])
  ss={tuple(sorted(span(list(K)+[p])))for p in range(64)if p not in K};ss={s for s in ss if rank(set(s)&sr1)==4};assert ss=={tuple(s)for s in r['all_three_complete_provided_pair_four_spaces']}
  for e in r['all9_complete_common_first_intersection_bounds']:
   pts=set(e['provided_small_four_space'])&{outer(e['nonzero_first_U_line'],c,2)for c in range(8)};assert pts==set(e['complete_common_first_intersection'])and rank(pts)==e['intersection_rank']<=2
 permutations=d['all8_exact_original_single_R_slot_permutations'];assert{r['original_R_slot']for r in permutations}==set(range(8))
 for r in permutations:assert r['simultaneous_original_G_slot_permutation']==r['original_K_slots']+[r['original_R_slot']]and set(r['original_K_slots'])==set(range(8))-{r['original_R_slot']}
 cells=0
 bg=read(P/(PRE+'G_rank7_form18')/'data.json')
 for r in bg['all28_actual_simultaneous_transports']:
  fw=r['full_input_forward_images8'];assert lin(fw,64)==r['SEM_center']
  for i,j,k in product(range(8),repeat=3):assert dot(table[fw[i]][fw[j]],fw[k])==dot(table[1<<i][1<<j],1<<k);cells+=1
 assert cells==14336
 graph=d['full_schema_resolved_dependency_graph'];gp=H/'dependency_graph.py';assert sha(gp)==GP and load('G7_independent_graph',gp).compute(d['immutable_dependencies'])==graph
 for p,h in graph['allpins'].items():assert sha(ROOT/p)==h,p
 ind={v:0 for v in graph['full_dag']}
 for v,edges in graph['full_dag'].items():
  for w in edges:assert w in ind;ind[w]+=1
 q=deque(v for v,n in ind.items()if not n);done=0
 while q:
  v=q.popleft();done+=1
  for w in graph['full_dag'][v]:
   ind[w]-=1
   if not ind[w]:q.append(w)
 assert done==len(ind)==graph['data_nodes']and graph['all_transitive_shortcuts_redundant']
 assert sha(H/'verify.py')==SS and sha(H/'data.json')==DD
 out=dict(status='INDEPENDENT_COMPLETE_ORIGINAL_G7_SEVEN_MIDDLE_ACTIVE_OBSTRUCTION_PASS',subject_source_sha256=SS,subject_data_sha256=DD,audit_source_sha256=sha(H/'independent_audit.py'),independent_census=dict(cnt),independent_full_coefficient_rank_census={str(k):v for k,v in sorted(rankc.items())},direct_primary_certificate_census=dict(direct),independent_regenerated_positive_witness_stream_sha256=digest.hexdigest(),independent_actual_trace_helper_sha256=HP,no_subject_verifier_or_subject_actual_helper_import=True,descending_physical_AnnS_and_T_bases=True,canonical_full_A_mod_S_and_original_C_W_signature_bijection=True,all64_middle_W_domains_read_directly_from_actual_slices=True,all32_original_third_N_bits_split_into_four_independent_exact_systems=True,all_primary_full128_equation_masks_directly_checked=True,all_original_projected_zero_orientations_and_full_lifts_retained=True,actual_simultaneous_transport_coefficients=cells,dependency_JSON_vertices=graph['data_nodes'],dependency_edges=graph['all_edges'],file_pins=graph['unique_file_pins'],independent_Kahn_acyclic=True,generic_original_G7_seven_middle_active_excluded=True,whole_P3H5_branch_excluded=False,formal_pending=True,production_admitted=False,global_rank_claim=None,seconds=time.monotonic()-tick)
 (H/'independent_audit.json').write_text(json.dumps(out,indent=2)+'\n');print(json.dumps(out,indent=2))
if __name__=='__main__':audit()
