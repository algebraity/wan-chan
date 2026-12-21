"""Separate physical-covector/domain reconstruction and positive G8 audit."""
from pathlib import Path
from itertools import combinations,product
from collections import Counter
import hashlib,importlib.util,json,time
H=Path(__file__).resolve().parent;P=H.parent;ROOT=H.parents[2]
PRE='semisimple_near5_thirteen_mu1_point8_P3H5_two_two_'
SS='9d912d355899263dcf46267b4a680aaa3e68291f1005e705b595a124ce01b972'
DD='4fb88767cdc1c3c8bfbc093c37d4b3e3acd327dc64e0ae560c11cff209c6ab3c'
HP='12d5504711889aa56cf9970579c7476a4fe406e1974d08e322b5cc9550f1f1ef'
WB=[1,4,64,128];DB=[1,4,128];NB=[2,8,16,32]
def sha(p):return hashlib.sha256(p.read_bytes()).hexdigest()
def read(p):return json.loads(p.read_text())
def load(n,p):
 s=importlib.util.spec_from_file_location(n,p);m=importlib.util.module_from_spec(s);s.loader.exec_module(m);return m
def dot(a,b):return(a&b).bit_count()&1
def xor(vs):
 z=0
 for v in vs:z^=v
 return z
def lin(bs,z):return xor(b for i,b in enumerate(bs)if z>>i&1)
def span(vs):
 s={0}
 for v in vs:s|={v^w for w in tuple(s)}
 return s
def rank(vs):
 p={}
 for v in vs:
  while v:
   j=v.bit_length()-1
   if j in p:v^=p[j]
   else:p[j]=v;break
 return len(p)
def basis(vs):
 bs=[]
 for v in sorted(set(vs),reverse=True):
  if rank(bs+[v])>len(bs):bs.append(v)
 return bs
def outer(a,c):return xor(c<<(3*i)for i in range(4)if a>>i&1)
def factor(p):
 cc=next(p>>(3*i)&7 for i in range(4)if p>>(3*i)&7)
 aa=sum(bool(p>>(3*i)&7)<<i for i in range(4));assert outer(aa,cc)==p
 return aa,cc
def solve(rows):
 piv={}
 for j,(v,b)in enumerate(rows):
  mask=1<<j
  while v:
   k=v.bit_length()-1
   if k in piv:w,c,z=piv[k];v^=w;b^=c;mask^=z
   else:piv[k]=(v,b,mask);break
  if not v and b:return None,mask
 z=0
 for k,(v,b,mask)in sorted(piv.items()):
  if dot(v,z)^b:z^=1<<k
 assert all(dot(v,z)==b for v,b in rows)
 return z,None
def physical_reps(ab):
 out={}
 for a in range(256):
  if not dot(a,64):out.setdefault(sum(dot(a,w)<<j for j,w in enumerate(ab)),a)
 assert len(out)==16
 return out
def minor_check(cols,rec,r):
 ii,jj,sq=rec;assert len(set(ii))==len(set(jj))==r
 actual=[sum((cols[i]>>j&1)<<k for k,j in enumerate(jj))for i in ii]
 assert actual==sq and rank(actual)==r
LIFT=[[sum((1<<(4*i+j))for i in range(8)if z>>i&1)for j in range(4)]for z in range(256)]
NCOORD={n.bit_length()-1:j for j,n in enumerate(NB)}
def equations(table,ab,aa,cc,bw):
 out=[]
 for j,a in enumerate(ab):
  for h,w in enumerate(WB):
   slots=[i for i in range(8)if aa[i]>>j&1 and bw[i]>>h&1];mask=sum(1<<i for i in slots)
   rhs=table[a][w]^xor(cc[i]for i in slots)
   out.extend((LIFT[mask][NCOORD[k]]if k in NCOORD else 0,rhs>>k&1)for k in range(8))
 return out

def audit():
 tick=time.monotonic();before={f:sha(H/f)for f in('verify.py','data.json','verification.json','dependency_graph.py')}
 assert before['verify.py']==SS and before['data.json']==DD
 hp=P/'sem12_three_FLAG4_obstruction18/independent_audit.py';assert sha(hp)==HP;A=load('G8_separate_direct_trace',hp)
 unit=[[sum(A.tr(1<<i,1<<j,1<<k)<<k for k in range(8))for j in range(8)]for i in range(8)];rs=[[0]*256 for _ in range(8)]
 for i in range(8):
  for b in range(1,256):q=b&-b;rs[i][b]=rs[i][b^q]^unit[i][q.bit_length()-1]
 table=[[0]*256 for _ in range(256)]
 for a in range(1,256):q=a&-a;table[a]=[v^w for v,w in zip(table[a^q],rs[q.bit_length()-1])]
 subject=read(H/'data.json');fc=read(P/(PRE+'full_cross_form18')/'data.json')['all7840_full_original_S_c_physical_geometries']
 W=span(WB);D=span(DB);N=span(NB);r1={outer(a,c)for a,c in product(range(1,16),range(1,8))};assert len(r1)==105
 Ls={tuple(sorted(span([a,b])))for a,b in combinations(N-{0},2)}
 Ss={tuple(sorted(span(list(L)+[beta^n])))for L in Ls for beta in D-{0}for n in N};assert len(Ls)==35 and len(Ss)==980
 keys={(tuple(sorted(span(g['full_original_AH_S_basis']))),g['original_c_W_coordinates']):(gi,g)for gi,g in enumerate(fc)}
 assert set(keys)=={(S,c)for S in Ss for c in range(16)if c>>2&1}
 cnt=Counter();ownprofiles={};owncontexts={};digest=hashlib.sha256()
 for key,(gi,g)in keys.items():
  if g['reason']!='retained_complete_original_pair_space_and_kernel_domain':continue
  S=set(key[0]);Ann={v for v in range(256)if all(not dot(v,s)for s in S)};ab=[]
  for a in sorted(Ann,reverse=True):
   if rank([64]+ab+[a])>len(ab)+1:ab.append(a)
  T={lin(WB,z)for z in range(16)if not dot(key[1],z)};tb=basis(T);assert len(ab)==4 and len(tb)==3 and T==span(g['physical_T_basis'])
  tr=rank(table[a][w]for a,w in product(ab,WB));assert tr in(5,7);cnt['contexts']+=1;cnt['actual_full_third_rank'+str(tr)]+=1
  owncontexts[gi]=(S,ab,tb,tr)
  if tr==7:continue
  vals=[table[a][t]for a,t in product(ab,tb)];rows=[sum((v>>j&1)<<i for i,v in enumerate(vals))for j in range(8)];K=span(rows);assert len(K)==32
  spaces={tuple(sorted(span(list(K)+[p])))for p in r1-K};spaces=[s for s in spaces if rank(set(s)&r1)==6];assert len(spaces)==1
  points=sorted(set(spaces[0])&r1);rels=[z for z in range(1,1<<len(points))if not lin(points,z)]
  if len(points)==7:assert len(rels)==1 and rels[0].bit_count()==3;cnt['triangle_contexts']+=1;continue
  assert len(points)==8 and sorted(z.bit_count()for z in rels)==[3,6,7];cnt['exception_contexts']+=1
  areps=physical_reps(ab);creps={sum(dot(c,t)<<j for j,t in enumerate(tb)):c for c in D};assert len(creps)==8
  seqs=[]
  for z in rels:
   pp=[p for j,p in enumerate(points)if z>>j&1];r=rank(pp);cost=len(pp)+2*(6-r)
   if len(pp)==3:assert cost==11
   elif len(pp)==7:assert r==6;seqs.append(pp+[0])
   else:
    assert len(pp)==6 and r==5
    outside=[p for p in points if p not in span(pp)];assert len(outside)==2
    seqs.extend(pp+[p,p]for p in outside)
  assert len(seqs)==3
  for ps in seqs:
   zeros=[(a,c)for a,c in product(range(16),range(8))if not a or not c]if 0 in ps else[None]
   for zz in zeros:
    factors=[factor(p)if p else zz for p in ps]
    physical=tuple(sorted((areps[a],creps[c])for a,c in factors));profilekey=(gi,physical);assert profilekey not in ownprofiles
    aa=[sum(dot(a,w)<<j for j,w in enumerate(ab))for a,c in physical];cc=[c for a,c in physical]
    pp=[outer(a,sum(dot(c,t)<<j for j,t in enumerate(tb)))for a,c in zip(aa,cc)];assert rank(pp)==6 and not xor(pp)
    eq=[sum((p>>j&1)<<i for i,p in enumerate(pp))for j in range(12)];ker=basis(z for z in range(1,256)if not lin(pp,z));assert len(ker)==2
    # Solve weights independently at the three non-own physical W inputs;
    # the middle-x slot word is set directly to the original all-one word.
    choices=[]
    for w in DB:
     rhs=[dot(v,w)for v in vals];sol,fail=solve(list(zip(eq,rhs)));assert fail is None
     options=sorted(sol^lin(ker,z)for z in range(4));assert len(set(options))==4;choices.append(options)
    controls=set()
    for ww in product(*choices):
     bw=tuple(sum(((ww[DB.index(w)]>>i&1)if w!=64 else 1)<<j for j,w in enumerate(WB))for i in range(8))
     assert bw not in controls;controls.add(bw)
     ee=equations(table,ab,aa,cc,bw);sol,mask=solve(ee);assert sol is None and mask
     assert xor(v for j,(v,b)in enumerate(ee)if mask>>j&1)==0 and xor(b for j,(v,b)in enumerate(ee)if mask>>j&1)==1
     digest.update(mask.to_bytes(16,'little'));cnt['separately_inconsistent_full32_lift_systems']+=1
    assert len(controls)==64;ownprofiles[profilekey]=controls;cnt['effective_profiles']+=1
 assert cnt=={'contexts':1152,'actual_full_third_rank7':1092,'actual_full_third_rank5':60,'triangle_contexts':48,'exception_contexts':12,'separately_inconsistent_full32_lift_systems':19200,'effective_profiles':300},cnt
 # Rebuild all supplied primary coefficients in their own physical bases.
 pctx={c['physical_context_index']:c for c in subject['all1152_complete_original_physical_contexts']};seen=set();checks=Counter()
 for ci,c in pctx.items():
  gi=c['prior_fullcross_physical_geometry_index'];S,oa,ot,tr=owncontexts[gi];assert gi not in seen;seen.add(gi)
  ab=c['physical_first_AnnS_mod_x_basis'];tb=c['physical_T_basis'];assert span([64]+ab)==span([64]+oa)and span(tb)==span(ot)
  assert span(c['full_original_AH_S_basis'])==S
  vv=[table[a][w]for a,w in product(ab,WB)];assert vv==c['all16_actual_full_third_columns']and rank(vv)==tr==c['actual_full_third_rank']
  mx=[table[a][64]for a in ab];assert mx==c['actual_middle_x_full_third_columns']and rank(mx)==2 and mx[:2]==[0,0]
  if tr==7:minor_check(vv,c['positive_actual_seven_minor'],7);checks['direct_positive_seven_minors']+=1;continue
  v=[table[a][t]for a,t in product(ab,tb)];rows=[sum((z>>j&1)<<i for i,z in enumerate(v))for j in range(8)]
  assert v==c['actual_full_middle_tensor_columns']and rows==c['all8_actual_opposite_image_rows']
  K=span(rows);points=set(c['all_nonzero_rankone_points']);PS=set(c['unique_complete_provided_pair_six_space'])
  assert len(K)==32 and K<=PS and len(PS)==64 and points==PS&r1 and span(points)==PS
  rels=[z for z in range(1,1<<len(points))if not lin(sorted(points),z)];assert rels==c['all_nonzero_rankone_relation_words']
  assert set(c['all_rankone_points_in_actual_image'])==K&r1
  groups={min(p^k for k in K)for p in r1-K};candidate={min(p^k for k in K)for p in points-K};assert len(candidate)==1
  failed={r['nonzero_coset']:r for r in c['complete_failed_rankone_cosets']};assert set(failed)==groups-candidate
  for q,r in failed.items():
   pp=span(list(K)+[q])&r1;assert pp==set(r['all_rankone_points'])and rank(pp)==r['rankone_span_dimension']<6
  checks['complete_primary_pair_extensions']+=1
 assert seen==set(owncontexts)
 profiles=subject['all300_complete_original_effective_factor_profiles'];assert len(profiles)==300
 profilemaps={};profilekeys=set();pcontrols={}
 for pi,p in enumerate(profiles):
  assert pi==p['profile_index'];c=pctx[p['physical_context_index']];gi=c['prior_fullcross_physical_geometry_index'];ab=c['physical_first_AnnS_mod_x_basis'];tb=c['physical_T_basis']
  aa=p['original_first_AnnS_words'];cc=p['original_third_W_representatives'];reps=physical_reps(ab);physical=[(reps[a],cv)for a,cv in zip(aa,cc)]
  order=sorted(range(8),key=lambda i:(physical[i],i));ky=(gi,tuple(physical[i]for i in order));assert ky in ownprofiles and ky not in profilekeys;profilekeys.add(ky)
  ps=[outer(a,sum(dot(cv,t)<<j for j,t in enumerate(tb)))for a,cv in zip(aa,cc)]
  assert ps==p['original_eight_slot_pair_profile']and rank(ps)==6 and not xor(ps)
  zeros=[(a,cv)for a,cv in zip(aa,cc)if not outer(a,sum(dot(cv,t)<<j for j,t in enumerate(tb)))];assert len(zeros)in(0,1)
  assert all(cv in D for cv in cc)
  kernel={z for z in range(256)if not lin(ps,z)};kb=p['complete_original_pair_kernel_basis'];assert span(kb)==kernel and rank(kb)==2
  B0=p['particular_full_original_middle_columns'];assert all(not dot(b,64)for b in B0)
  assert all(table[a][t]==xor(b for az,b,cv in zip(aa,B0,cc)if az>>j&1 and dot(cv,t))for j,a in enumerate(ab)for t in tb)
  assert lin(kb,p['original_middle_parameter_own_bits'])==255
  profilemaps[pi]=(ky,order,aa,cc,B0,kb,ab);pcontrols[pi]=set();checks['full_original_middle_affine_readouts']+=1
 assert profilekeys==set(ownprofiles)
 Wforms={sum(dot(v,w)<<j for j,w in enumerate(WB)):v for v in W};assert len(Wforms)==16
 for cert in subject['all19200_positive_original_full_third_lift_inconsistency_certificates']:
  pi=cert['profile_index'];ky,order,aa,cc,B0,kb,ab=profilemaps[pi];zz=cert['original_middle_W_parameter_words'];assert len(zz)==2
  BB=[b^xor(Wforms[z]for z,k in zip(zz,kb)if k>>i&1)for i,b in enumerate(B0)]
  bw=tuple(sum(dot(b,w)<<j for j,w in enumerate(WB))for b in BB);canonical=tuple(bw[i]for i in order)
  assert all(z>>2&1 for z in bw)and canonical in ownprofiles[ky]and canonical not in pcontrols[pi];pcontrols[pi].add(canonical)
  ee=equations(table,ab,aa,cc,bw);mask=cert['positive_original_equation_XOR_mask'];assert 0<mask<1<<128
  assert xor(v for j,(v,b)in enumerate(ee)if mask>>j&1)==0 and xor(b for j,(v,b)in enumerate(ee)if mask>>j&1)==1
  assert rank(v for v,b in ee)==cert['coefficient_rank'];checks['direct_positive_original128_equation_XORs']+=1
 assert all(pcontrols[pi]==ownprofiles[profilemaps[pi][0]]for pi in pcontrols)
 assert checks['direct_positive_seven_minors']==1092 and checks['complete_primary_pair_extensions']==60
 assert checks['full_original_middle_affine_readouts']==300 and checks['direct_positive_original128_equation_XORs']==19200
 gp=P/'semisimple_near5_thirteen_mu1_point8_P4H4_obstruction18/independent_dependency_graph.py'
 assert sha(gp)=='e5f7490e69ad90bcb17f38e480631529426a689440a206189064c12ae9a7b601'
 pins,dag=load('G8_separate_ancestry',gp).independent_graph(subject['immutable_dependencies'],subject['full_schema_resolved_dependency_graph'])
 assert before=={f:sha(H/f)for f in before}
 out=dict(status='INDEPENDENT_ORIGINAL_G8_ALL_MIDDLE_ACTIVE_FULL_COEFFICIENT_OBSTRUCTION_PASS',
  subject_source_sha256=SS,subject_data_sha256=DD,audit_source_sha256=sha(H/'independent_audit.py'),
  independently_generated_full_S_spaces=980,independently_generated_full_S_c_keys=7840,
  independent_original_domain_census=dict(cnt),direct_primary_certificate_census=dict(checks),
  independent_19200_positive_equation_XOR_digest=digest.hexdigest(),
  separate_actual_direct_trace_helper_sha256=HP,independent_descending_physical_first_and_third_bases=True,
  original_first_covectors_canonically_compared_mod_full_S=True,
  all64_original_middle_W_lists_reconstructed_from_three_nonown_slice_readouts=True,
  complete_original_factor_profile_and_middle_W_control_sets_match=True,
  all32_full_third_N_bits_and_invisible_first_S_middle_N_shifts_retained=True,
  all23_original_zero_product_orientations_and_repeated_products_retained=True,
  authenticated_file_pins=len(pins),complete_JSON_vertices=len(dag),complete_full_edges=sum(map(len,dag.values())),
  subject_verifier_exporter_or_actual_helper_not_imported=True,primary_bytes_preserved=True,
  generic_original_G8_all_middle_active_excluded=True,whole_selected_B_point_excluded=False,
  whole_P3H5_branch_excluded=False,formal_pending=True,production_admitted=False,
  global_rank_claim=None,seconds=time.monotonic()-tick)
 (H/'independent_audit.json').write_text(json.dumps(out,indent=2)+'\n');print(json.dumps(out,indent=2))
if __name__=='__main__':audit()
