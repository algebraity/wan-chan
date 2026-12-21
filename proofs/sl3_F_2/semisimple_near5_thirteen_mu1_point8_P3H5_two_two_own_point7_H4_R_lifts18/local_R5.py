"""Complete local R5 original coefficient prototypes for two separate crosses."""
from itertools import product,combinations_with_replacement
from collections import Counter
import time
def dot(a,b):return(a&b).bit_count()&1
def span(vs):
 s={0}
 for v in vs:s|={v^w for w in tuple(s)}
 return s
def basis(vs):
 out=[];s={0}
 for v in sorted(vs):
  if v not in s:out.append(v);s|={v^w for w in tuple(s)}
 return out
def lin(bs,z):
 r=0
 for i,b in enumerate(bs):
  if z>>i&1:r^=b
 return r
def outer(a,c):return(c if a&1 else 0)^((c if a&2 else 0)<<3)
def compute(actual):
 global A
 A=actual
 st=time.monotonic();W=span([1,4,64,128]);vq=[1,4,128];D=span(vq);N=span([2,8,16,32]);records=[];counts=Counter();ubrecords=[]
 products={outer(a,c):(a,c)for a,c in product(range(1,4),range(1,8))};assert len(products)==21
 dmap={sum(dot(d,w)<<i for i,w in enumerate(vq)):d for d in D}
 for beta in sorted(D-{0}):
  U={u for u in W if not dot(beta,u)};ub=[];ss={0,64}
  for u in sorted(U):
   if u not in ss:ub.append(u);ss=span([64]+ub)
  assert len(ub)==2
  rows=[sum(A.tr(u,1<<j,w)<<(3*i+k)for i,u in enumerate(ub)for k,w in enumerate(vq))for j in range(8)];K=span(rows);assert len(K)==8;exts={frozenset(span(list(K)+[q]))for q in range(64)if q not in K};ad=[sorted(S&products.keys())for S in exts if len(basis(S&products.keys()))==4];assert len(ad)==3
  ad.sort();before=Counter(counts)
  for ei,points in enumerate(ad):
   for ps in combinations_with_replacement([0]+points,5):
    if len(basis(ps))!=4:continue
    counts['pair_multisets']+=1
    co={}
    for bits in range(32):co.setdefault(lin(ps,bits),[]).append(bits)
    assert all(row in co and len(co[row])==2 for row in rows)
    km=next(k for k in range(1,32)if not lin(ps,k));bbase=[sum(((min(co[row])>>i)&1)<<j for j,row in enumerate(rows))for i in range(5)];assert set(bbase)<=D
    zero=ps.index(0)if 0 in ps else None
    orients=[(0,c)for c in range(8)]+[(a,0)for a in range(1,4)]if zero is not None else[None]
    assert zero is None or len(orients)==11
    for dshift in sorted(D):
     bd=[d^(dshift if km>>i&1 else 0)for i,d in enumerate(bbase)]
     if not all(bd):counts['rejected_B_W_zero']+=1;continue
     assert len(basis(bd))==3;counts['live_B_W_profiles']+=1
     for orientation in orients:
      factors=[products[p]if p else orientation for p in ps];aa,cc=map(list,zip(*factors));ds=[dmap[c]for c in cc]
      pab=[outer(a,sum(dot(b,w)<<k for k,w in enumerate(vq)))for a,b in zip(aa,bd)];rank=len(basis(pab));assert rank>=4
      if any(A.tr(u,v,1<<j)!=(sum(dot(a,1<<i)*dot(b,v)*((c>>j)&1)for a,b,c in zip(aa,bd,ds))&1)for i,u in enumerate(ub)for v,j in product(vq,range(8))):
       counts['second_block_constant_failure']+=1;continue
      ck=basis(k for k in range(32)if not lin(pab,k));assert len(ck)==5-rank
      gens=[sum((n if k>>i&1 else 0)<<(8*i)for i in range(5))for k,n in product(ck,basis(N))];assert len(basis(gens))==len(gens)
      counts['retained']+=1;counts['AB_pairrank_'+str(rank)]+=1;counts['zero_pair_orientation_'+str(orientation)]+=1
      records.append(dict(beta_W_covector=beta,physical_U_mod_x_basis=ub,local_pair_extension_index=ei,original_R5_pair_multiset=list(ps),original_R5_A_U_profiles=aa,original_R5_C_even_W_codes=cc,original_R5_B_D_parts=bd,original_R5_B_N_word=km,full_BR_N_line_arbitrary_nonzero=True,original_R5_C_D_parts=ds,complete_original_C_N_kernel_basis=ck,complete_full_C_N_generators40=gens,full_original_C_parameter_count=len(gens),original_R_zero_pair_orientation=orientation))
  ubrecords.append(dict(beta_W_covector=beta,U_mod_x_basis=ub,counters=dict(counts-before)))
 out=dict(status='EXPLORATORY_B7H4_COMPLETE_TWO_SEPARATE_LOCAL_BLOCK_R5_DOMAIN',seconds=time.monotonic()-st,counters=dict(counts),all7_U_records=ubrecords,records=records,full_BR_N_line_not_instantiated=True,full_A_R_outside_U_not_reconstructed=True,full_tensor_expression_claim=False,global_rank_claim=None)
 return out
