"""Independent exact-span reconstruction of the six local SEM12 tight4 cores.

Does not import the new primary verifier or use its elimination routines.
"""
from pathlib import Path
from itertools import product,combinations,combinations_with_replacement
from collections import Counter
import hashlib,importlib.util,json,time

HERE=Path(__file__).resolve().parent;ROOT=HERE.parents[2];P=HERE.parent
DPIN='f174cf3f3ec2fcb7e0904041cbe704e936bf9652ceed0c9b0748496c887d06bd'
SPIN='d93b0423701f147cf83d58b54813d73c08f39269fec28364aa92e13d47a3c895'
GP=P/'sem12_three_FLAG4_obstruction18/independent_audit.py'
GPIN='12d5504711889aa56cf9970579c7476a4fe406e1974d08e322b5cc9550f1f1ef'
W=[1,4,64,128];U=[1,4,128];Z=[2,8,16,32]
def sha(p):return hashlib.sha256(p.read_bytes()).hexdigest()
def digest(x):return hashlib.sha256(json.dumps(x,sort_keys=True,separators=(',',':')).encode()).hexdigest()
def module(name,p):
 s=importlib.util.spec_from_file_location(name,p);m=importlib.util.module_from_spec(s);s.loader.exec_module(m);return m
def dot(a,b):return (a&b).bit_count()%2
def app(bs,v):
 z=0
 for i,b in enumerate(bs):
  if v>>i&1:z^=b
 return z
def span(gs):
 ss={0}
 for g in gs:ss|={v^g for v in tuple(ss)}
 return ss
def rank(gs):return len(span(gs)).bit_length()-1
def basis(gs):
 bs=[];ss={0}
 for g in gs:
  if g not in ss:bs.append(g);ss|={v^g for v in tuple(ss)}
 return bs
def kernel(gs):
 # Exhaust all 256 masks; choose the canonical smallest representative at
 # every new leading free bit. No Gaussian elimination is used.
 vals=[0]*(1<<len(gs))
 for v in range(1,len(vals)):
  bit=v&-v;vals[v]=vals[v^bit]^gs[bit.bit_length()-1]
 kk=[v for v,z in enumerate(vals) if z==0];bs=basis(kk)
 free=[b.bit_length()-1 for b in bs]
 assert [[b>>f&1 for f in free]for b in bs]==[[int(i==j)for j in range(len(bs))]for i in range(len(bs))]
 assert span(bs)==set(kk)
 return bs
def outer(a,b,n):return sum((a>>i&1)*(b>>j&1)<<(n*i+j)for i,j in product(range(n),repeat=2))
def cube(q,a,c):return sum((q>>i&1)*(a>>j&1)*(c>>k&1)<<(9*i+3*j+k)for i,j,k in product(range(3),repeat=3))
def rows(m,n):return [m>>(n*i)&((1<<n)-1)for i in range(n)]
def cols(m,n):return [sum((m>>(n*i+j)&1)<<i for i in range(n))for j in range(n)]
def profile(ms,n):return [rank(rows(app(ms,v),n))for v in range(1,8)]
def local(q):return(q&3)|((q&4)<<1)
def m3(a,b):return sum(app(rows(b,3),r)<<(3*i)for i,r in enumerate(rows(a,3)))
def transpose(m):return sum(r<<(3*i)for i,r in enumerate(cols(m,3)))

def check_frames(G,fd):
 f=next(r for r in fd['cases']if r['x']==64);ann={b for b in range(256)if all(not dot(b,w)for w in G.radical(64))}
 assert f['radical']==sorted(G.radical(64)) and set(f['annihilator'])==ann
 complete={bs for bs in combinations(sorted(ann-{0}),4)if rank(bs)==4};assert len(complete)==840
 assert len(f['coverage'])==840 and {tuple(r['B'])for r in f['coverage']}==complete
 reps={tuple(r['B']):r for r in f['representatives']};assert len(reps)==59
 actual_maps={tuple(m)for m in f['stabilizers']}|{tuple(r['images'])for r in f['point_transport_witnesses']}
 for ims in actual_maps:
  assert rank(ims)==8
  assert all(G.tr(ims[i],ims[j],ims[k])==G.tr(1<<i,1<<j,1<<k)for i,j,k in product(range(8),repeat=3))
 for ims in f['stabilizers']:
  assert app(ims,64)==64 and {app(ims,z)for z in span(Z)}==span(Z)
 for r in f['coverage']+f['representatives']:
  assert rank(r['B'])==rank(r['C'])==4 and set(r['B'])|set(r['C'])<=ann
  assert all(sum(dot(a,1<<i)*dot(c,1<<j)for a,c in zip(r['B'],r['C']))%2==(G.rows(64)[i]>>j&1)for i,j in product(range(8),repeat=2))
 for r in f['coverage']:
  ims=f['stabilizers'][r['stabilizer_index']];a,c=(r['C'],r['B'])if r['swap_opposite_modes']else(r['B'],r['C'])
  pm=r['slot_permutation'];assert sorted(pm)==list(range(4));to=reps[tuple(r['representative_B'])]
  pull=lambda b:sum(dot(b,v)<<i for i,v in enumerate(ims))
  assert [pull(a[i])for i in pm]==to['B'] and [pull(c[i])for i in pm]==to['C']
 sem={x for x in range(1,256)if G.mul(G.mat(x),G.mat(x))==G.mat(x)}
 assert {r['point']for r in f['point_transport_witnesses']}==sem and len(sem)==28
 for r in f['point_transport_witnesses']:assert app(r['images'],64)==r['point']
 assert all(G.tr(w,z,v)==0 for w,z,v in product(W,Z,W))
 assert all(G.tr(a,b,c)==int(len({i,j,k})==3)for i,a in enumerate(U)for j,b in enumerate(U)for k,c in enumerate(U))
 return f['representatives'],len(actual_maps)

def patterns():
 out=[];coverage=[]
 volume=sum(1<<(9*i+3*j+k)for i,j,k in product(range(3),repeat=3)if len({i,j,k})==3)
 for ma,mc in product(range(1,8),repeat=2):
  allowed={(q,a,c)for q in range(1,8)for a in {0,q^ma}for c in {0,q^mc}}
  nonzero=sorted(r for r in allowed if r[1]and r[2]);zero=sorted(allowed-set(nonzero))
  gg=[cube(*r)for r in nonzero];assert rank(gg)==len(nonzero) and app(gg,(1<<len(gg))-1)==volume
  keys=set()
  # Parities of independent nonzero generators are forced to be odd. Enumerate
  # every zero-product multiset (zero, one or two slots), retaining q!=0 and
  # at most one zero in either opposite family. There are no other zero cases.
  for nz in range(3):
   for zs in combinations_with_replacement(zero,nz):
    if sum(not a for q,a,c in zs)>1 or sum(not c for q,a,c in zs)>1:continue
    extra=8-nz-len(nonzero)
    if extra<0 or extra%2:continue
    for additions in product(range(extra//2+1),repeat=len(nonzero)):
     if sum(additions)*2!=extra:continue
     rs=tuple(sorted(list(zs)+[r for r,n in zip(nonzero,additions)for _ in range(1+2*n)]))
     assert len(rs)==8 and app([cube(*r)for r in rs],255)==volume
     keys.add(rs)
  assert len(keys)==(42 if ma==mc else 95)
  coverage.append([ma,mc,len(keys)])
  # Reorder to the primary's explicit canonical enumeration, after independently
  # proving equality of the entire set (ordering only fixes frozen indices).
  qs=[q for q in range(1,8)if q not in(ma,mc)];core=[(q,q^ma,q^mc)for q in qs]
  if ma==mc:
   ordered=[tuple(sorted(core+[(q,q^ma,q^mc)]*2))for q in qs]
   ordered +=[tuple(sorted(core+[(qa,0,qa^mc),(qc,qc^ma,0)]))for qa,qc in product(qs,repeat=2)]
  else:
   zz=[(q,0,q^mc)for q in range(1,8)if q!=mc]+[(q,q^ma,0)for q in range(1,8)if q!=ma]+[(q,0,0)for q in range(1,8)]
   ordered=[tuple(sorted(core+[(q,q^ma,q^mc)]*2+[z]))for q,z in product(qs,zz)]
  assert len(ordered)==len(set(ordered))and set(ordered)==keys
  for rs in ordered:
   ka=kernel([outer(q,c,3)for q,a,c in rs]);kc=kernel([outer(q,a,3)for q,a,c in rs]);assert len(ka)==len(kc)==3
   hh=[sum((sum((ka[j]>>t&1)*(kc[k]>>t&1)*(rs[t][0]>>u&1)for t in range(8))%2)<<(3*j+k)for j,k in product(range(3),repeat=2))for u in range(3)]
   assert rank([v for h in hh for v in rows(h,3)])==rank([v for h in hh for v in cols(h,3)])==3
   out.append({'mA':ma,'mC':mc,'rows':[list(r)for r in rs],'ka':ka,'kc':kc,'H':hh,'profile':profile(hh,3)})
 assert len(out)==4284
 return out,coverage

def span4_ranks():
 # Exact closure tables for every subset of the sixteen vectors of F2^4.
 closures=[0]*65536;closures[0]=1;translation={};ranks=[0]*65536
 for mask in range(1,65536):
  bit=mask&-mask;v=bit.bit_length()-1;s=closures[mask^bit];key=(s,v)
  if key not in translation:translation[key]=s|sum(1<<(u^v)for u in range(16)if s>>u&1)
  closures[mask]=translation[key];ranks[mask]=closures[mask].bit_count().bit_length()-1
 return ranks

def scan(G,fs,data):
 rt=span4_ranks();cert=data['stacked_rank4_minor_hex'];assert len(cert)==241664*5
 rank4=lambda vs:rt[sum(1<<v for v in set(vs))]
 base=[sum(G.tr(u,a,c)<<(4*i+j)for i,a in enumerate(Z)for j,c in enumerate(Z))for u in U]
 positives=[];hist=Counter();at=0;negative=0
 for fi,f in enumerate(fs):
  ps=[outer(sum(dot(a,z)<<i for i,z in enumerate(Z)),sum(dot(c,z)<<i for i,z in enumerate(Z)),4)for a,c in zip(f['B'],f['C'])]
  mats=[app(ps,v)for v in range(16)]
  for bs in product(range(16),repeat=3):
   nn=[a^b for a,b in zip(base,[mats[v]for v in bs])];rr=[v for n in nn for v in rows(n,4)];cc=[v for n in nn for v in cols(n,4)]
   ranks=(rank4(rr),rank4(cc));hist[str(ranks)]+=1;tag=int(cert[5*at:5*at+5],16);at+=1
   if tag:
    assert tag<1<<17;axis=tag>>16;ids=[tag>>(4*k)&15 for k in range(4)];assert len(set(ids))==4 and max(ids)<12
    vs=rr if axis==0 else cc;assert rank4([vs[j]for j in ids])==4;negative+=1
   else:
    assert ranks==(3,3);positives.append({'frame':fi,'Kbits':list(bs),'N':nn,'profile':profile(nn,4)})
 assert at==241664 and negative==241625 and len(positives)==39
 assert positives==data['all39_lowrank_pencils'] and dict(hist)==data['stacked_rank_histogram']
 return positives

def finish(G,fs,ps,ss,data,pc):
 lookup={tuple(r['points']):r for r in pc};points=[(v,rank(G.rows(app(W,v))))for v in range(1,16)]
 planes=sorted({tuple(sorted([a,b,a^b]))for a,b in combinations(range(1,16),2)})
 assert len(planes)==35
 gl=[s for s in range(512)if rank(rows(s,3))==3];assert len(gl)==168
 inverses={a:next(b for b in gl if m3(a,b)==273 and m3(b,a)==273)for a in gl}
 exclusions={(r['pencil_index'],r['pattern_index']):r for r in data['excluded_profile_matching_pairs']}
 algorithms={(r['pencil_index'],r['pattern_index']):r for r in data['all18_local_algorithms']}
 assert len(exclusions)==48 and len(algorithms)==18 and not(exclusions.keys()&algorithms.keys())
 pairs=set();cells=0;solutions=0;repair=0;cores=[]
 for si,s in enumerate(ss):
  for pi,p in enumerate(ps):
   if s['profile']!=p['profile']:continue
   key=(si,pi);pairs.add(key)
   first=[4|local(sum((b>>t&1)<<j for j,b in enumerate(s['Kbits'])))for t in range(4)]+[local(r[0])for r in p['rows']]
   weights={v:sum(dot(q,v)for q in first)for v in range(1,16)}
   assert all(weights[v]>=r for v,r in points)
   bad=[pl for pl in planes if sum(any(dot(q,v)for v in pl)for q in first)<lookup[tuple(sorted(app(W,v)for v in pl))]['rank']]
   if bad:
    ex=exclusions[key];w=ex['witness'];pl=tuple(w['local_points']);actual=lookup[tuple(sorted(app(W,v)for v in pl))]
    assert ex['kind']=='PENCIL' and pl in bad and w['floor']==actual['rank'] and w['witness']==actual['witness']
    continue
   alg=algorithms[key]
   aa=basis([v for n in s['N']for v in cols(n,4)]);cc=basis([v for n in s['N']for v in rows(n,4)])
   assert len(aa)==len(cc)==3
   gs=[outer(a,c,4)for a,c in product(aa,cc)];look={app(gs,v):v for v in range(512)};assert len(look)==512
   nn=[look[n]for n in s['N']];hh=p['H'];h7=app(hh,7);n7=app(nn,7);assert h7 in gl and n7 in gl
   sol=[]
   for S in gl:
    TT=m3(inverses[m3(S,h7)],n7)
    if all(m3(m3(S,h),TT)==n for h,n in zip(hh,nn)):
     sol.append(([app(aa,c)for c in cols(S,3)],[app(cc,r)for r in rows(TT,3)]))
   assert len(sol)==1;solutions+=1;ap,cp=sol[0]
   af=fs[s['frame']]['B'][:];cf=fs[s['frame']]['C'][:]
   for t,(q,a,c)in enumerate(p['rows']):
    ak=sum((b>>t&1)<<i for i,b in enumerate(p['ka']));ck=sum((b>>t&1)<<i for i,b in enumerate(p['kc']))
    af.append(app(U,a)^app(Z,app(ap,ak)));cf.append(app(U,c)^app(Z,app(cp,ck)))
   assert first==alg['B_W'] and af==alg['A_full'] and cf==alg['C_full'] and ap==alg['A_lift4'] and cp==alg['C_lift4']
   assert rank(af[4:])==rank(cf[4:])==6
   assert all(not dot(a,64)for a in af+cf)
   for i,w in enumerate(W):
    for j,k in product(range(8),repeat=2):
     assert sum(dot(q,1<<i)*dot(a,1<<j)*dot(c,1<<k)for q,a,c in zip(first,af,cf))%2==G.tr(w,1<<j,1<<k);cells+=1
   fails=[]
   for mode,fac in [('A',af),('C',cf)]:
    bad=next((r for r in pc if sum(any(dot(a,v)for v in r['points'])for a in fac)+6<r['rank']),None)
    if bad:fails.append({'mode':mode,'points':bad['points'],'inside_live':sum(any(dot(a,v)for v in bad['points'])for a in fac),'floor':bad['rank'],'witness':bad['witness']})
   assert fails==alg['six_outside_failures']
   if fails:repair+=1
   else:cores.append(data['all18_local_algorithms'].index(alg))
 assert pairs==exclusions.keys()|algorithms.keys() and len(pairs)==66 and solutions==18 and repair==12
 assert cores==data['six_core_indices'] and len(cores)==6
 return cells,cores

def main():
 started=time.monotonic();assert sha(HERE/'data.json')==DPIN and sha(HERE/'verify.py')==SPIN and sha(GP)==GPIN
 G=module('independent_actual_SEM',GP);data=json.loads((HERE/'data.json').read_text())
 for name,pin in data['dependencies'].items():assert sha(ROOT/name)==pin
 fd=json.loads((P/'rank4_tight_frames18/frames.json').read_text());fs,autcount=check_frames(G,fd)
 ps,cover=patterns();assert digest(ps)==data['projected_patterns_sha256']
 ss=scan(G,fs,data);pc=json.loads((P/'pencil_capacity18/data.json').read_text())['pencils'];cells,cores=finish(G,fs,ps,ss,data,pc)
 out={'status':'INDEPENDENT_SEM12_TIGHT4_SIX_LOCAL_CORE_COVER_PASS','data_sha256':DPIN,'primary_source_sha256':SPIN,
      'audit_sha256':sha(Path(__file__)),'actual_helper_sha256':GPIN,'frame_unordered_basis_cover':840,'frame_representatives':59,
      'distinct_actual_transport_maps_checked':autcount,'actual_transport_coefficient_checks':autcount*512,
      'all_frame_pencils':241664,'static_rank4_minor_certificates':241625,'remaining_pencils':39,
      'remaining_stacked_ranks_all_3_3':True,'full_remainder_rank_exactly6_derived':True,
      'independently_complete_projected_patterns':4284,'all49_m_pair_counts':cover,'projected_zero_factors_retained':True,
      'profile_matching_pairs':66,'selected_W_pencil_exclusions':48,'exact_unique_full_lifts':18,'actual_local_coefficients_checked':cells,
      'six_outside_pencil_failures':12,'remaining_genuine_local_core_indices':cores,
      'all48_selected_full_extension_bits_free':True,'all6_outside_full_factors_retained':True,
      'global_min6_used':False,'noFLAG5_used':False,'solver_calls':0,'full_branch_excluded':False,
      'formal_pending':True,'global_rank19_claim':False,'seconds':time.monotonic()-started}
 (HERE/'independent_audit.json').write_text(json.dumps(out,indent=2)+'\n');print(json.dumps(out,indent=2))
if __name__=='__main__':main()
