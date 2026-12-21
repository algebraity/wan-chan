"""Complete original R first restrictions on AnnS, retaining all solutions."""
from itertools import product
from collections import Counter,defaultdict
import time
def dot(a,b):return(a&b).bit_count()%2
def span(vs):
 z={0}
 for v in vs:z|={v^w for w in tuple(z)}
 return z
def basis(vs):
 out=[];z={0}
 for v in sorted(vs):
  if v not in z:out.append(v);z|={v^w for w in tuple(z)}
 return out
def lin(bs,z):
 v=0
 for i,b in enumerate(bs):
  if z>>i&1:v^=b
 return v
def outer(a,c):return sum(((a>>i)&1)*((c>>j)&1)<<(2*i+j)for i in range(4)for j in range(2))
def im(a,b):return sum(A.tr(a,b,1<<j)<<j for j in range(8))
def compute(actual,local,contexts,gs):
 global A
 A=actual
 st=time.monotonic();bybeta=defaultdict(list)
 for ri,r in enumerate(local['records']):bybeta[r['beta_W_covector']].append((ri,r))
 W=span([1,4,64,128]);D=span([1,4,128]);counts=Counter();solcache={};records=[];fullrankpaircache={}
 for ci,ctx in enumerate(contexts):
  g=gs[ctx['geometry_index']];S=span(g['full_original_AH_S_basis']);beta=next(d for d in D-{0}if all(sum(dot(s,w)<<i for i,w in enumerate([1,4,128]))in(0,sum(dot(d,w)<<i for i,w in enumerate([1,4,128])))for s in S));ub=bybeta[beta][0][1]['physical_U_mod_x_basis'];ann=span([64]+g['physical_AnnS_mod_x_basis']);ef=[];old=span([64]+ub)
  for e in g['physical_AnnS_mod_x_basis']:
   if e not in old:ef.append(e);old=span([64]+ub+ef)
  assert len(ef)==2 and old==ann
  tb=g['physical_T_basis'];gamma=next(d for d in D-{0}if all(dot(d,t)==((ctx['forced_active_C_even_T_line']>>i)&1)for i,t in enumerate(tb)));t0b=basis(t for t in span(tb)if not dot(gamma,t));assert len(t0b)==2
  n=ctx['full_BR_extra_N'];brbasis=[1,4,128,n];bco={lin(brbasis,z):z for z in range(16)};targets=[sum(((bco[im(e,t)]>>j)&1)<<(2*j+k)for j in range(4)for k,t in enumerate(t0b))for e in ef];wK=1+len(ctx['actual_pair_image_basis']);tcodes=tuple(sum(dot(d,t)<<j for j,t in enumerate(t0b))for d in [1,4,128]);tg=next(t for t in tb if dot(gamma,t));Q=[im(e,64)for e in ef];assert len(span(Q))==4
  for li,r in bybeta[beta]:
   counts['context_local_controls']+=1
   # The exact third paired floor includes all wK active gamma columns.
   if any(sum(dot(c,qcase['physical_q'])for c in r['original_R5_C_D_parts'])+wK*dot(gamma,qcase['physical_q']) < qcase['full_paired_rank_sum']//2-3+qcase['kappa_direction']for qcase in r['paired_A_cases']):counts['paired_C_rejected']+=1;continue
   key=li,tcodes
   if key not in solcache:
    bc=[sum(dot(b,w)<<i for i,w in enumerate([1,4,128]))|(((r['original_R5_B_N_word']>>j)&1)<<3)for j,b in enumerate(r['original_R5_B_D_parts'])];cc=[sum(dot(c,t)<<j for j,t in enumerate(t0b))for c in r['original_R5_C_D_parts']];cols=[outer(b,c)for b,c in zip(bc,cc)];co=defaultdict(list)
    for z in range(32):co[lin(cols,z)].append(z)
    solcache[key]=dict(co)
   co=solcache[key]
   if targets[0]not in co or targets[1]not in co:counts['R_only_T0_linear_rejected']+=1;continue
   counts['R_only_T0_controls']+=1
   bb=[d^(n if r['original_R5_B_N_word']>>i&1 else 0)for i,d in enumerate(r['original_R5_B_D_parts'])];ds=r['original_R5_C_D_parts'];ccg=[dot(c,tg)for c in ds]
   for e0,e1 in product(co[targets[0]],co[targets[1]]):
    aa=[a|(((e0>>i)&1)<<2)|(((e1>>i)&1)<<3)for i,a in enumerate(r['original_R5_A_U_profiles'])];yy=[im(e,tg)^lin(bb,sum(((word>>i)&1)*c<<i for i,c in enumerate(ccg)))for e,word in zip(ef,[e0,e1])];assert all(not dot(y,64)for y in yy)
    rank=len(ctx['actual_pair_image_basis'])
    if rank==1:
     p=ctx['rankone_image_points'][0];a4=sum(bool(p>>(3*i)&7)<<i for i in range(4));# transport physical oldAnnS profile to newU,E coordinates
     oldco={lin([64]+g['physical_AnnS_mod_x_basis'],z):z>>1 for z in range(32)};a2=sum(dot(a4,oldco[e])<<i for i,e in enumerate(ef));assert a2 in(1,2,3)
     if (yy[0]if a2&2 else 0)^(yy[1]if a2&1 else 0):counts['K_common_first_linear_rejected']+=1;continue
    else:a2=None
    counts['full_first_reconstructions']+=1;counts['quotient_rank_'+str(rank)]+=1
    records.append(dict(quotient_context_index=ci,filtered_local_control_index=li,original_geometry_index=ctx['geometry_index'],full_original_BR_extra_N=n,physical_first_basis_U_E=ub+ef,full_R_first_restriction_profiles=aa,full_original_B_R=bb,full_original_C_D_parts=ds,complete_full_C_N_generators40=r['complete_full_C_N_generators40'],forced_active_C_even_W_line=gamma,actual_K_point_Q_basis=Q,full_K_gamma_coefficient_columns=yy,quotient_rank=rank,rank1_K_first_E_profile=a2,original_R5_B_N_word=r['original_R5_B_N_word']))
 out=dict(status='EXPLORATORY_B7H4_FULL_FIRST_RECONSTRUCTION_NECESSARY_DOMAIN',seconds=time.monotonic()-st,counters=dict(counts),cached_linear_systems=len(solcache),records=records,full_tensor_expression_claim=False,global_rank_claim=None)
 return out
