"""Independent physical cover for the original K4/R4 two-line obstruction.

Never imports either subject verifier. Uses independent trace implementation,
different quotient coordinates, high-pivot elimination, and unordered ambient
original-factor triples to compare the complete R cover.
"""
from pathlib import Path
from itertools import product, combinations, combinations_with_replacement
from collections import Counter
import argparse, hashlib, importlib.util, json, time

ROOT=Path('/hdd/math/sl3_tensor_rank'); P=ROOT/'proofs/sl3_F_2'
PREFIX='semisimple_near5_thirteen_mu1_point8_P3H5_two_two_'
HP=P/'sem12_three_FLAG4_obstruction18/independent_audit.py'
HS='12d5504711889aa56cf9970579c7476a4fe406e1974d08e322b5cc9550f1f1ef'
DS='9d76ed400385abf498eb3f5c8f44f8deba20144dc4af2744066257eec7801d99'
DD='94af6bda87612383b852d2d066fdeba9895f5435cb7937e0036d80cb028ce9e4'
NS='ddfc9999131704bca585cb71df22830d1ce311f7fe67ae52cbfc04d4567d13cb'
ND='9bcc7ed04f34ad7356f648f4871ffaab225a65a4bb4315eaaf5a04aba5d108a0'
def sha(p): return hashlib.sha256(p.read_bytes()).hexdigest()
def read(p): return json.loads(p.read_text())
def load(tag,p):
 s=importlib.util.spec_from_file_location(tag,p);m=importlib.util.module_from_spec(s);s.loader.exec_module(m);return m
def dot(a,b): return (a&b).bit_count()&1
def gauss(vs):
 p={}
 for v in vs:
  while v:
   j=v.bit_length()-1
   if j in p:v^=p[j]
   else:p[j]=v;break
 return [p[j] for j in sorted(p,reverse=True)]
def rank(vs): return len(gauss(vs))
def lin(bs,z):
 v=0
 while z:
  b=z&-z;v^=bs[b.bit_length()-1];z^=b
 return v
def space(vs):
 s={0}
 for v in gauss(vs):s|={v^w for w in tuple(s)}
 return s
def bs(vs):
 # Deliberately use descending representatives, unlike subject ascending basis.
 out=[];sp={0}
 for v in sorted(vs,reverse=True):
  if v not in sp:out.append(v);sp|={v^w for w in tuple(sp)}
 return out
def outer(a,c,n):
 return lin([c<<(n*j) for j in range(4)],a)
def factors(p,n):
 if not p:return None
 rows=[p>>(n*j)&((1<<n)-1) for j in range(4)]
 c=next(r for r in rows if r)
 assert all(r in (0,c) for r in rows)
 return sum(bool(r)<<j for j,r in enumerate(rows)),c
def affine(eq,n):
 piv={}
 for row,rhs in eq:
  while row:
   j=row.bit_length()-1
   if j in piv:r,h=piv[j];row^=r;rhs^=h
   else:piv[j]=(row,rhs);break
  else:
   if rhs:return None
 free=[j for j in range(n) if j not in piv]
 def extend(v,inhom):
  for j in sorted(piv):
   r,h=piv[j]
   if dot(r,v)^(h if inhom else 0):v^=1<<j
  return v
 b=extend(0,True);gs=[extend(1<<j,False) for j in free]
 assert all(dot(r,b)==h for r,h in eq)
 assert all(not dot(r,g) for r,h in eq for g in gs)
 return b,gs
def dual_witness(eq):
 piv={}
 for i,(row,rhs) in enumerate(eq):
  m=1<<i
  while row:
   j=row.bit_length()-1
   if j in piv:r,h,w=piv[j];row^=r;rhs^=h;m^=w
   else:piv[j]=(row,rhs,m);break
  else:
   if rhs:return m
 return None

def graph_audit(payload):
 """Separate queue/Kahn traversal of the legacy declared dependency schemas."""
 fields=['immutable_dependencies','dependency_sha256','dependencies','immutable_dependency_sha256','immutable_data_and_source_pins','source_sha256','all_transitive_immutable_file_pins']
 flat={
 ('minimal_pair_products18','actual_helper'):'proofs/sl3_F_2/cross_mode_rank4_18/verify.py',
 ('minimal_pair_products18','admitted_minimal18_link'):'lean/sl3_F_2/minimal_factors18/Main.lean',
 ('flag_near5_live_profile18','minimal_restriction'):'proofs/sl3_F_2/minimal_restriction_live18/data.json',
 ('flag_near5_live_profile18','radical_live_pair'):'proofs/sl3_F_2/radical_live_pairs19/data.json',
 ('flag_near5_live_profile18','near5_frame_geometry'):'proofs/sl3_F_2/flag_near5_frames18/frames.json',
 ('flag_near5_tight_four_obstruction18','near5_profile'):'proofs/sl3_F_2/flag_near5_live_profile18/data.json',
 ('flag_near5_tight_four_obstruction18','paired_floors'):'proofs/sl3_F_2/flag_minimal_live13_pair_weights18/data.json',
 ('flag_near5_tight_four_obstruction18','Alt3_superspaces'):'proofs/sl3_F_2/alternating_three_rankone_superspaces_F2/data.json',
 ('flag_near5_tight_four_obstruction18','Alt3_rank5'):'proofs/sl3_F_2/alternating_three_rank5_F2/data.json',
 ('flag_minimal_live13_pair_weights18','actual_helper'):'proofs/sl3_F_2/cross_mode_rank4_18/verify.py',
 ('flag_minimal_live13_pair_weights18','immutable_radicals'):'proofs/sl3_F_2/minimal_restriction_live18/data.json',
 ('flag_minimal_live13_pair_weights18','pencils'):'proofs/sl3_F_2/pencil_capacity18/data.json',
 ('flag_minimal_live13_pair_weights18','near5_profile'):'proofs/sl3_F_2/flag_near5_live_profile18/data.json',
 ('flag_minimal_live13_pair_weights18','fixed_C13_control'):'results/sl3_F_2/centralizer13_diagonal_search/actual/compatible_algorithm.json',
 ('flag_near5_six_obstruction18','actual_geometry_helper'):'proofs/sl3_F_2/rank4_segre_geometry_F2/verify.py',
 ('flag_near5_six_obstruction18','near5_profile'):'proofs/sl3_F_2/flag_near5_live_profile18/data.json',
 ('flag_near5_six_obstruction18','weight6_lines'):'proofs/sl3_F_2/flag_slack_lines18/data.json',
 ('flag_near5_six_obstruction18','Alt3_rank5'):'proofs/sl3_F_2/alternating_three_rank5_F2/data.json',
 ('flag_near5_six_obstruction18','Alt3_superspaces'):'proofs/sl3_F_2/alternating_three_rankone_superspaces_F2/data.json'}
 pins={};queue=[];full={};direct={};shortcuts=[];aliases=0;pairs=0
 def ishash(v):return isinstance(v,str) and len(v)==64 and set(v)<=set('0123456789abcdef')
 def pin(path,h):
  assert ishash(h) and (ROOT/path).is_file(),path
  if path in pins:assert pins[path]==h
  else:pins[path]=h;assert sha(ROOT/path)==h,path
  if path.endswith('.json') and path not in full:full[path]=set();direct[path]=set();queue.append(path)
 for path,h in payload['immutable_dependencies'].items():pin(path,h)
 idx=0
 while idx<len(queue):
  parent=queue[idx];idx+=1;d=read(ROOT/parent);owner=Path(parent).parent.name
  if not isinstance(d,dict):continue
  def edge(path,h,is_shortcut=False):
   pin(path,h)
   if path.endswith('.json'):
    full[parent].add(path)
    if is_shortcut:shortcuts.append((parent,path))
    else:direct[parent].add(path)
  for field in fields:
   values=d.get(field)
   if not isinstance(values,dict):continue
   for alias,v in values.items():
    if isinstance(v,str):
     path=alias if '/' in alias else flat[(owner,alias)]
     if '/' not in alias:aliases+=1
     edge(path,v,field=='all_transitive_immutable_file_pins')
    else:
     assert isinstance(v,dict)
     if set(v)=={'path','sha256'}:aliases+=1;edge(v['path'],v['sha256'],field=='all_transitive_immutable_file_pins')
     else:
      for typ,h in v.items():
       assert typ in ('data_sha256','source_sha256');aliases+=1
       edge('proofs/sl3_F_2/'+alias+'/'+('data.json' if typ=='data_sha256' else 'verify.py'),h,field=='all_transitive_immutable_file_pins')
  for key,val in d.items():
   if not isinstance(val,str):continue
   h=d.get(key+'_sha256',d.get(key[:-5]+'_sha256') if key.endswith('_path') else None)
   if not ishash(h):continue
   p=Path(val)
   if not p.is_absolute():p=ROOT/p if p.parts[0] in ('proofs','lean','code','results','data','.work') else (ROOT/parent).parent/p
   path=str(p.resolve().relative_to(ROOT));pairs+=1;edge(path,h)
 def topo(g):
  indeg={p:0 for p in g}
  for qs in g.values():
   for q in qs:indeg[q]+=1
  todo=[p for p,n in indeg.items() if n==0];n=0
  while todo:
   p=todo.pop();n+=1
   for q in g[p]:
    indeg[q]-=1
    if not indeg[q]:todo.append(q)
  assert n==len(g)
 topo(full);topo(direct)
 for p,q in shortcuts:
  seen=set();todo=list(direct[p])
  while todo:
   a=todo.pop()
   if a in seen:continue
   seen.add(a);todo.extend(direct[a])
  assert q in seen
 g=payload['full_schema_resolved_dependency_graph']
 assert pins==g['allpins']
 assert {p:sorted(q) for p,q in full.items()}==g['full_dag']
 assert {p:sorted(q) for p,q in direct.items()}==g['direct_dag']
 assert aliases==g['alias_entries'] and pairs==g['paired_source_entries']
 return dict(JSON_payload_vertices=len(full),all_edges=sum(map(len,full.values())),direct_edges=sum(map(len,direct.values())),unique_file_pins=len(pins),resolved_alias_or_nested_records=aliases,paired_sources=pairs,all_shortcuts_redundant=True,independent_queue_and_Kahn_traversal=True,JSON_payloads_include_ancillary_provenance=True)

def run(domain,negative=None):
 start=time.monotonic();assert sha(domain/'verify.py')==DS and sha(domain/'data.json')==DD
 assert sha(HP)==HS;A=load('G4_independent_actual',HP)
 # Reconstruct the entire actual bilinear covector map from 512 literal cells.
 unit=[[sum(A.tr(1<<i,1<<j,1<<k)<<k for k in range(8)) for j in range(8)] for i in range(8)]
 rowtable=[[0]*256 for _ in range(8)]
 for i in range(8):
  for b in range(1,256):z=b&-b;rowtable[i][b]=rowtable[i][b^z]^unit[i][z.bit_length()-1]
 table=[[0]*256 for _ in range(256)]
 for a in range(1,256):
  z=a&-a;r=rowtable[z.bit_length()-1];old=table[a^z];table[a]=[x^y for x,y in zip(old,r)]
 def im(a,b):return table[a][b]
 x=64;WB=[1,4,64,128];W=space(WB);D=space([1,4,128]);N=space([2,8,16,32]);NB=bs(N);VQ=[1,4,128]
 fd=read(P/(PREFIX+'full_cross_form18')/'data.json')
 allowed={}
 for g in fd['all7840_full_original_S_c_physical_geometries']:
  if g['reason']=='retained_complete_original_pair_space_and_kernel_domain':
   S=tuple(sorted(space(g['full_original_AH_S_basis'])))
   allowed.setdefault(S,[]).append(space(g['physical_T_basis']))
 del fd
 planes=sorted({tuple(sorted(space([a,b]))) for a,b in combinations(W-{0},2) if x not in space([a,b])})
 Ls=sorted({tuple(sorted(space([a,b]))) for a,b in combinations(N-{0},2)})
 Ss=set()
 for L in Ls:
  for beta in D-{0}:
   for n in N:Ss.add(tuple(sorted(space(list(L)+[beta^n]))))
 assert len(Ss)==980 and len(planes)==28
 d=read(domain/'data.json');assert len(d['all41436_complete_original_R_frames'])==41436
 subject=set();meta={};geobysub={}
 for r in d['all27440_actual_R_only_geometry_contexts']:
  key=tuple(sorted(space(r['full_original_AH_S_basis']))),tuple(sorted(space(r['physical_third_T0_basis'])))
  geobysub[key]=r
 def normalized(S,ab,aa,bb,cc):
  representatives={}
  for a in range(256):
   if not dot(a,x):representatives.setdefault(sum(dot(a,u)<<j for j,u in enumerate(ab)),a)
  return tuple(sorted((representatives[a],b,c) for a,b,c in zip(aa,bb,cc)))
 for f in d['all41436_complete_original_R_frames']:
  S=tuple(sorted(space(f['full_original_AH_S_basis'])));T=tuple(sorted(space(f['physical_third_T0_basis'])))
  cc=[lin(VQ,c) for c in f['original_C_R_W_codes']]
  key=(S,T,normalized(S,f['physical_first_AnnS_mod_x_basis'],f['original_A_R_AnnS_coordinates'],f['full_original_B_R'],cc))
  subject.add(key);meta.setdefault(key,[]).append(f['original_R_frame_index'])
 independent=set();counts=Counter();r1={outer(a,c,2) for a in range(1,16) for c in range(1,4)}
 smallr1={outer(a,c,3) for a in range(1,4) for c in range(1,8)}
 geometry_counts=Counter()
 def add(S,T,ab,aa,bb,cw,r):
  norm=normalized(S,ab,aa,bb,[lin(VQ,c) for c in cw]);key=S,T,norm
  if key not in independent:independent.add(key);counts['R_frames_rank_'+str(r)]+=1
 for si,S in enumerate(sorted(Ss)):
  ann={a for a in range(256) if all(not dot(s,a) for s in S)}
  ab=[];sp={0,x}
  for a in sorted(ann,reverse=True):
   if a not in sp:ab.append(a);sp=space([x]+ab)
  assert len(ab)==4
  beta=next(z for z in D-{0} if any((z^n) in S for n in N))
  U={u for u in W if not dot(beta,u)};ub=[];sp={0,x}
  for u in sorted(U,reverse=True):
   if u not in sp:ub.append(u);sp=space([x]+ub)
  ac={lin(ab,z):z for z in range(16)};uv=[]
  for u in ub:uv.append(ac[u] if u in ac else ac[u^x])
  smallimgs=[im(u,w) for u in ub for w in VQ]
  smallrows=[sum((z>>j&1)<<k for k,z in enumerate(smallimgs)) for j in range(8)]
  smallK=space(smallrows)
  # Use all seven cosets in six-dimensional pair ambient space, not subject range(1,64).
  smallEs={tuple(sorted(space(list(smallK)+[p]))) for p in smallr1-smallK}
  smallEs=[(E,sorted(set(E)&smallr1)) for E in sorted(smallEs) if rank(set(E)&smallr1)==4]
  assert len(smallEs)==3
  for T in planes:
   counts['all_physical_geometries']+=1;tb=bs(T);gamma=next(g for g in D-{0} if all(not dot(g,t) for t in T));gc=sum(dot(gamma,w)<<j for j,w in enumerate(VQ))
   ims=[im(a,t) for a in ab for t in tb]
   rows=[sum((z>>j&1)<<k for k,z in enumerate(ims)) for j in range(8)]
   K=space(rows);r=rank(rows);geometry_counts[(r,rank(K&r1))]+=1
   assert r==geobysub[(S,T)]['actual_middle_rank']
   if not any(set(T)<=t for t in allowed.get(S,[])):counts['geometry_fullcross_absent']+=1;continue
   if r>4:counts['geometry_middle_rank_gt4']+=1;continue
   if r==4:
    if rank(K&r1)<4:counts['geometry_rank4_not_generated']+=1;continue
    Es=[(tuple(sorted(K)),sorted(K&r1))]
   else:
    assert r in (2,3) and rank(K&r1)<r
    ext={tuple(sorted(space(list(K)+[p]))) for p in r1-K}
    Es=[(E,sorted(set(E)&r1)) for E in sorted(ext) if rank(set(E)&r1)==r+1]
    if not Es:counts['geometry_no_extension']+=1;continue
   counts['retained_geometries_rank_'+str(r)]+=1
   if r>=3:
    for E,ros in Es:
     for prod in combinations(ros,4):
      if rank(prod)!=4:continue
      counts['R4_pair_bases']+=1
      # Independent high-pivot affine solution for each actual middle row.
      masks={lin(prod,z):z for z in range(16)}
      BB=[sum((masks[row]>>i&1)<<j for j,row in enumerate(rows)) for i in range(4)]
      AA,CC=map(list,zip(*(factors(z,2) for z in prod)))
      AU=[sum(dot(a,u)<<j for j,u in enumerate(uv)) for a in AA]
      lifts=[[c for c in range(8) if sum(dot(lin(VQ,c),t)<<j for j,t in enumerate(tb))==ct] for ct in CC]
      for cw in product(*lifts):
       counts['R4_C_W_extensions']+=1
       residual=[smallimgs[3*i+j]^lin(BB,sum(((a>>i&1)*(c>>j&1))<<k for k,(a,c) in enumerate(zip(AU,cw)))) for i in range(2) for j in range(3)]
       nz=set(residual)-{0}
       if len(nz)>1:continue
       if nz:
        pat=sum(bool(z)<<k for k,z in enumerate(residual));rho=next((a for a in (1,2,3) if outer(a,gc,3)==pat),None)
        if rho is None:continue
       else:rho=0
       if rank([outer(a,c,3) for a,c in zip(AU,cw)]+[outer(rho,gc,3)])!=4:continue
       if space(BB)<=D:counts['BR_in_D_excluded']+=1;continue
       add(S,T,ab,AA,BB,cw,r)
   else:
    assert gamma==beta
    J=space(ims);assert len(J)==4 and len(J&D)==2
    zero=[(a,c) for a in range(4) for c in range(8) if not(a and c)]
    assert len(zero)==11
    for E,ros in smallEs:
     for rho in (1,2,3):
      active=outer(rho,gc,3);assert active in smallK
      for prod in combinations_with_replacement([0]+ros,4):
       if rank([active]+list(prod))!=4:continue
       counts['r2_small_multisets']+=1
       # Build a linear quotient section which sends the active point to
       # its own original active coordinate. This preserves the intrinsic
       # two-dimensional output of K3/<active>, unlike an arbitrary affine
       # choice of preimages in the five-column map.
       kb=[active]
       for v in bs(smallK):
        if rank(kb+[v])>len(kb):kb.append(v)
       assert len(kb)==3
       sections=[1]
       cols=[active]+list(prod)
       for v in kb[1:]:
        eq=[(sum((c>>j&1)<<i for i,c in enumerate(cols)),v>>j&1) for j in range(6)]
        sol=affine(eq,5);assert sol is not None;sections.append(sol[0])
       kcoord={lin(kb,z):z for z in range(8)}
       pres={row:lin(sections,kcoord[row])>>1 for row in smallK}
       BB0=[sum((pres[row]>>i&1)<<j for j,row in enumerate(smallrows)) for i in range(4)]
       Dp=space(BB0);assert len(Dp)==4 and Dp<=D
       F=space(list(J)+list(Dp))
       if len(F)!=8:counts['r2_joint_rank_large']+=1;continue
       relations=[z for z in range(1,16) if lin(prod,z) in (0,active)];assert len(relations)==1;lam=relations[0]
       fact=[zero if not p else [factors(p,3)] for p in prod]
       Fb=bs(F);coord={lin(Fb,z):z for z in range(8)}
       for n in sorted(F-Dp):
        BB=[b^(n if lam>>i&1 else 0) for i,b in enumerate(BB0)]
        if any(not any(dot(b,w) for w in WB) for b in BB):counts['r2_B_W_zero']+=1;continue
        BC=[coord[b] for b in BB]
        for fc in product(*fact):
         AU,cw=map(list,zip(*fc));ct=[sum(dot(lin(VQ,c),t)<<k for k,t in enumerate(tb)) for c in cw]
         eq=[]
         for i in range(4):
          for t in range(2):
           for j in range(3):
            row=sum(1<<(4*k+i) for k in range(4) if BC[k]>>j&1 and ct[k]>>t&1)
            eq.append((row,coord[im(ab[i],tb[t])]>>j&1))
         for k in range(4):
          for j in range(2):eq.append((uv[j]<<(4*k),AU[k]>>j&1))
         sol=affine(eq,16)
         if sol is None:counts['r2_A_lift_inconsistent']+=1;continue
         base,gens=sol;counts['r2_A_affine_families']+=1
         for z in range(1<<len(gens)):
          v=base^lin(gens,z);AA=[v>>(4*k)&15 for k in range(4)];add(S,T,ab,AA,BB,cw,r)
  if si%100==0:print('independent_cover_S',si,'R_frames',len(independent),flush=True)
 assert independent==subject,('missing',len(subject-independent),'extra',len(independent-subject))
 assert counts['r2_A_lift_inconsistent']==71208 and counts['r2_A_affine_families']==4608
 # Reconstruct the exact 32-equation coordinate convention only for direct
 # checking of subject positive certificates. The exhaustive cover above used
 # different physical coordinates and a different linear quotient section.
 pos=0;bad_checked=0;badcache={}
 def subject_basis(vs):
  out=[];sp={0}
  for v in sorted(vs):
   if v not in sp:out.append(v);sp=space(out)
  return out
 for rec in d['all71208_positive_inconsistent_original_A_lift_systems']:
  gi=rec['actual_geometry_index'];g=d['all27440_actual_R_only_geometry_contexts'][gi]
  if gi not in badcache:
   ab=g['physical_first_AnnS_mod_x_basis'];tb=g['physical_third_T0_basis'];ub=g['physical_U_mod_x_basis']
   co={lin([x]+ab,z):z>>1 for z in range(32)};uv=[co[u] for u in ub]
   sim=[im(u,w) for u in ub for w in VQ]
   sr=[sum((z>>j&1)<<k for k,z in enumerate(sim)) for j in range(8)]
   badcache[gi]=(ab,tb,uv,sim,sr)
  ab,tb,uv,sim,sr=badcache[gi];BB=rec['full_original_B_R'];AU=rec['original_A_R_U_coordinates'];cw=rec['original_C_R_W_codes']
  prods=[outer(a,c,3) for a,c in zip(AU,cw)]
  residual=[sim[k]^lin(BB,sum((p>>k&1)<<j for j,p in enumerate(prods))) for k in range(6)]
  assert len(set(residual)-{0})==1
  active=sum(bool(v)<<k for k,v in enumerate(residual))
  assert factors(active,3)[1]==sum(dot(g['physical_gamma'],w)<<j for j,w in enumerate(VQ))
  pre={}
  for z in range(32):pre.setdefault(lin([active]+prods,z),z>>1)
  base=[sum((pre[row]>>i&1)<<j for j,row in enumerate(sr)) for i in range(4)]
  lam=next(z for z in range(1,16) if lin(prods,z) in (0,active))
  k=next(j for j in range(4) if lam>>j&1);n=BB[k]^base[k]
  Fb=subject_basis(space(base))+[n];assert rank(Fb)==3
  bc={lin(Fb,z):z for z in range(8)};BC=[bc[b] for b in BB]
  ct=[sum(dot(lin(VQ,c),t)<<j for j,t in enumerate(tb)) for c in cw]
  eq=[]
  for i,j,k in product(range(4),range(3),range(2)):
   eq.append((sum(1<<(4*t+i) for t in range(4) if BC[t]>>j&1 and ct[t]>>k&1),bc[im(ab[i],tb[k])]>>j&1))
  for t,k in product(range(4),range(2)):eq.append((uv[k]<<(4*t),AU[t]>>k&1))
  mask=rec['positive_32_equation_XOR_mask'];assert 0<mask<1<<32
  rr=hh=0
  for i,(row,h) in enumerate(eq):
   if mask>>i&1:rr^=row;hh^=h
  assert rr==0 and hh==1
  assert affine(eq,16) is None;bad_checked+=1
 for rec in d['all4608_complete_original_A_lift_affine_families']:
  eq=rec['literal_equations'];sol=affine(eq,16);assert sol is not None
  base,gens=sol;given=space(rec['all_generators16']);assert len(given)==1<<len(gens)
  assert set(base^z for z in space(gens))==set(rec['base16']^z for z in given);pos+=1
 # Actual simultaneous transport: all 28 centers, every full coefficient.
 bg=read(P/(PREFIX+'G_rank7_form18')/'data.json');trans=0
 for rec in bg['all28_actual_simultaneous_transports']:
  fw=rec['full_input_forward_images8'];assert lin(fw,x)==rec['SEM_center']
  for i,j,k in product(range(8),repeat=3):assert dot(im(fw[i],fw[j]),fw[k])==(unit[i][j]>>k&1);trans+=1
 out=dict(status='INDEPENDENT_ORIGINAL_G4_TWO_LINE_R_DOMAIN_PASS',subject_source_sha256=sha(domain/'verify.py'),subject_data_sha256=sha(domain/'data.json'),independent_actual_helper_sha256=HS,complete_census=dict(counts),physical_rank_census={str(k):v for k,v in geometry_counts.items()},all_original_R_frames=41436,complete_unordered_ambient_factor_frames=len(independent),all71208_positive_A_lift_masks_checked=bad_checked,exact_affine_families_checked=pos,actual_transport_coefficients=trans,all_original_A_S_shifts_and_C_N_shifts_free=True,subject_verifier_imported=False,seconds=time.monotonic()-start,global_rank_claim=None)
 if negative is not None:
  out['negative_audit']=audit_negative(negative,d,table)
 out['independent_dependency_graph']=graph_audit(d)
 assert sha(domain/'verify.py')==DS and sha(domain/'data.json')==DD
 out['total_seconds']=time.monotonic()-start
 return out

def audit_negative(negative,domain,table):
 start=time.monotonic();assert sha(negative/'verify.py')==NS and sha(negative/'data.json')==ND
 nd=read(negative/'data.json');frames=domain['all41436_complete_original_R_frames'];geos=domain['all27440_actual_R_only_geometry_contexts']
 recs=nd['all41436_positive_full_original_inconsistency_certificates'];assert len(recs)==len(frames)==41436
 blocks={r['actual_geometry_index']:r for r in nd['all_actual_AnnQ_block_geometries']}
 NB=bs(space([2,8,16,32]));N=space(NB);WB=[1,4,64,128];IW=WB[::-1];VQ=[1,4,128];cache={};packed={};counts=Counter();independent_masks=[];pairings=0
 def pack(m,c):
  key=m,c
  if key not in packed:
   v=0
   while m:
    b=m&-m;v^=c<<(6*(b.bit_length()-1));m^=b
   packed[key]=v
  return packed[key]
 def tprod(a,b,c,zb):return pack(outer(a,b,4),sum(dot(c,z)<<k for k,z in enumerate(zb)))
 def Mprod(m,c,zb):return pack(m,sum(dot(c,z)<<k for k,z in enumerate(zb)))
 for f,rec in zip(frames,recs):
  fi=f['original_R_frame_index'];gi=f['actual_geometry_index'];assert rec['original_R_frame_index']==fi and rec['actual_geometry_index']==gi
  if gi not in cache:
   g=geos[gi];ab=g['physical_first_AnnS_mod_x_basis'];gamma=g['physical_gamma'];S=space(g['full_original_AH_S_basis'])
   Q=space(table[64][a] for a in space([64]+ab));assert len(Q)==4 and Q<=N
   assert rank([table[a][64] for a in ab])==2
   pcols=[sum((table[a][64]>>j&1)<<i for i,a in enumerate(ab)) for j in range(8)]
   U=space([64]+g['physical_U_mod_x_basis']);ac={lin([64]+ab,z):z>>1 for z in range(32)}
   assert all(not dot(p,ac[u]) for p in pcols for u in U)
   zb=bs(z for z in range(256) if all(not dot(q,z) for q in Q));assert len(zb)==6
   comp=[];qq=set(Q)
   for n in NB:
    if n not in qq:comp.append(n);qq=space(list(qq)+[n])
   assert len(comp)==2
   wg=next(w for w in sorted(space(WB),reverse=True) if dot(gamma,w))
   actual=sum(dot(table[a][w],z)<<(24*i+6*j+k) for i,a in enumerate(ab) for j,w in enumerate(IW) for k,z in enumerate(zb))
   b=blocks[gi];assert space(b['actual_intrinsic_full_Q_basis'])==Q
   assert len(b['all_two_common_g_N_mod_Q_generators'])==2 and space(list(Q)+b['all_two_common_g_N_mod_Q_generators'])==N
   src_z=b['physical_third_AnnQ_basis'];assert space(src_z)==space(zb)
   src_actual=sum(dot(table[a][w],z)<<(24*i+6*j+k) for i,a in enumerate(ab) for j,w in enumerate(WB) for k,z in enumerate(src_z))
   assert src_actual==b['actual_full96_tensor_coefficients']
   cache[gi]=(ab,gamma,wg,zb,comp,actual,src_z,src_actual)
  ab,gamma,wg,zb,comp,actual,src_z,src_actual=cache[gi]
  aa=f['original_A_R_AnnS_coordinates'];BB=f['full_original_B_R'];CC=[lin(VQ,c) for c in f['original_C_R_W_codes']]
  bb=[sum(dot(b,w)<<j for j,w in enumerate(IW)) for b in BB]
  M=sum((dot(table[a][w],wg)^sum((aa[k]>>i&1)*dot(BB[k],w)*dot(CC[k],wg) for k in range(4))%2)<<(4*i+j) for i,a in enumerate(ab) for j,w in enumerate(IW))
  target=actual^lin([tprod(a,b,c,zb) for a,b,c in zip(aa,bb,CC)],15)^Mprod(M,gamma,zb)
  cols=[tprod(aa[k],bb[k],n,zb) for k in range(4) for n in NB]+[Mprod(M,n,zb) for n in comp]
  eq=[(sum((col>>i&1)<<j for j,col in enumerate(cols)),target>>i&1) for i in range(96)]
  mask=dual_witness(eq);assert mask and dot(mask,target)==1 and all(not dot(mask,col) for col in cols)
  assert affine(eq,18) is None;rr=rank(cols);assert rank(cols+[target])==rr+1
  independent_masks.append(mask);counts['rank_'+str(rr)]+=1;counts[f['stratum']]+=1
  # Authenticate every published column using its own physical basis too.
  b=blocks[gi];src_bb=[sum(dot(q,w)<<j for j,w in enumerate(WB)) for q in BB];src_M=0
  for i,a in enumerate(ab):
   for j,w in enumerate(WB):
    bit=dot(table[a][w],wg)^sum((aa[k]>>i&1)*dot(BB[k],w)*dot(CC[k],wg) for k in range(4))%2
    src_M|=bit<<(4*i+j)
  assert src_M==rec['known_original_K_first_middle_matrix16']
  src_cols=[tprod(aa[k],src_bb[k],n,src_z) for k in range(4) for n in [2,8,16,32]]+[Mprod(src_M,n,src_z) for n in b['all_two_common_g_N_mod_Q_generators']]
  const=lin([tprod(a,q,c,src_z) for a,q,c in zip(aa,src_bb,CC)],15)^Mprod(src_M,gamma,src_z)
  assert src_cols==rec['all18_full96_original_R_N_and_common_K_N_variable_columns']
  assert const==rec['actual_affine_constant_full96'] and src_actual^const==rec['actual_full96_affine_target']
  sm=rec['positive_nonzero_original_equation_XOR_mask'];assert 0<sm<1<<96
  assert all(not dot(sm,c) for c in src_cols) and dot(sm,src_actual^const)==1;pairings+=19
  assert rec['coefficient_rank']==rr and rec['augmented_rank']==rr+1
 assert pairings==787284
 graph=graph_audit(nd)
 assert sha(negative/'verify.py')==NS and sha(negative/'data.json')==ND
 return dict(status='INDEPENDENT_GENERIC_ORIGINAL_K4_TWO_LINE_OBSTRUCTION_PASS',subject_source_sha256=sha(negative/'verify.py'),subject_data_sha256=sha(negative/'data.json'),all_original_frames=41436,complete_rank_census=dict(counts),direct_positive_mask_pairings=pairings,all_original_full_N_variable_columns_checked=18*41436,independently_rebuilt_equation_coefficients=96*41436,separate_high_pivot_96_equation_witnesses_sha256=hashlib.sha256(json.dumps(independent_masks,separators=(',',':')).encode()).hexdigest(),different_third_AnnQ_basis_and_N_basis_used=True,generic_K4_line_scope_reviewed=True,subject_verifier_imported=False,independent_dependency_graph=graph,seconds=time.monotonic()-start,global_rank_claim=None)

def main():
 ap=argparse.ArgumentParser();ap.add_argument('domain',nargs='?',default=str(P/(PREFIX+'own_point7_distinct_R_full_domain18')));ap.add_argument('--negative');ap.add_argument('--output');ap.add_argument('--freeze',action='store_true');a=ap.parse_args()
 r=run(Path(a.domain),Path(a.negative) if a.negative else None)
 r['audit_source_sha256']=sha(Path(__file__))
 if a.freeze:
  dest=Path(a.domain)/'independent_audit.json';assert not dest.exists();dest.write_text(json.dumps(r,indent=2)+'\n')
 if a.output:Path(a.output).write_text(json.dumps(r,indent=2)+'\n')
 print(json.dumps(r,indent=2))
if __name__=='__main__':main()
