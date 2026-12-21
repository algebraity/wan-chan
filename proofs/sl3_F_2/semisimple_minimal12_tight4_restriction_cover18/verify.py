"""Complete tight-point SEM12 local cover; all factors and finite negatives exact."""
from pathlib import Path
from itertools import product,combinations
from collections import Counter
import importlib.util,json,hashlib,time,sys
HERE=Path(__file__).resolve().parent;ROOT=HERE.parents[2];P=HERE.parent
sp=importlib.util.spec_from_file_location('actual_SEM',P/'sem12_three_FLAG4_obstruction18/verify.py');A=importlib.util.module_from_spec(sp);sp.loader.exec_module(A)
U=[1,4,128];Z=[2,8,16,32];dot=A.dot;app=A.app

def sha(p):return hashlib.sha256(p.read_bytes()).hexdigest()
def digest(x):return hashlib.sha256(json.dumps(x,sort_keys=True,separators=(',',':')).encode()).hexdigest()
def rank(vs):
 d={}
 for v in vs:
  while v:
   j=v.bit_length()-1
   if j not in d:d[j]=v;break
   v^=d[j]
 return len(d)
def basis(vs):
 out=[]
 for v in vs:
  if rank(out+[v])>len(out):out.append(v)
 return out

def kernel(gs,n):
 rs=[sum((g>>j&1)<<i for i,g in enumerate(gs))for j in range(n)];ps={}
 for v in rs:
  while v:
   p=(v&-v).bit_length()-1
   if p not in ps:ps[p]=v;break
   v^=ps[p]
 for p in sorted(ps,reverse=True):
  for k in ps:
   if k<p and ps[k]>>p&1:ps[k]^=ps[p]
 fs=[j for j in range(len(gs))if j not in ps];out=[]
 for f in fs:
  v=(1<<f)|sum((1<<p)for p,r in ps.items()if r>>f&1)
  assert app(gs,v)==0;out.append(v)
 assert rank(out)==len(gs)-rank(gs)
 # These unit free coordinates prove the kernel parametrization is bijective.
 assert [[v>>f&1 for f in fs]for v in out]==[[int(i==j)for j in range(len(fs))]for i in range(len(fs))]
 return out

def outer(a,b,n):return sum((a>>i&1)*(b>>j&1)<<(n*i+j)for i,j in product(range(n),repeat=2))
def cube(q,a,c):return sum((q>>i&1)*(a>>j&1)*(c>>k&1)<<(9*i+3*j+k)for i,j,k in product(range(3),repeat=3))
VOL=sum(1<<(9*i+3*j+k)for i,j,k in product(range(3),repeat=3)if len({i,j,k})==3)
def rows(m,n):return [m>>(n*i)&((1<<n)-1)for i in range(n)]
def cols(m,n):return [sum((m>>(n*i+j)&1)<<i for i in range(n))for j in range(n)]
def profile(ms,n):return [rank(rows(app(ms,v),n))for v in range(1,8)]
def local(q):return (q&3)|((q&4)<<1)
def deps():
 names=['sem12_three_FLAG4_obstruction18/verify.py','cross_mode_rank4_18/verify.py','semisimple_minimal12_tight4_remainder_ranks18/data.json','semisimple_minimal12_tight4_remainder_ranks18/verify.py','radical_live_pairs19/data.json','alternating_three_rankone_superspaces_F2/data.json','alternating_three_rankone_superspaces_F2/verify.py','rank4_tight_frames18/frames.json','pencil_capacity18/data.json']
 return {str((P/n).relative_to(ROOT)):sha(P/n)for n in names}

def frames():
 d=json.loads((P/'rank4_tight_frames18/frames.json').read_text());f=next(r for r in d['cases']if r['x']==64);M=A.rows(64)
 assert f['radical']==sorted(A.span(A.W)) and len(f['representatives'])==59
 for r in f['coverage']+f['representatives']:
  assert rank(r['B'])==rank(r['C'])==4
  assert all(sum(dot(a,1<<i)*dot(c,1<<j)for a,c in zip(r['B'],r['C']))%2==(M[i]>>j&1)for i,j in product(range(8),repeat=2))
 assert {tuple(r['B'])for r in f['coverage']}=={bs for bs in combinations(sorted(set(f['annihilator'])-{0}),4)if rank(bs)==4}
 reps={tuple(r['B']):r for r in f['representatives']}
 for ims in f['stabilizers']:
  assert app(ims,64)==64 and {app(ims,z)for z in A.span(Z)}==A.span(Z)
  assert all(A.tau(ims[i],ims[j],ims[k])==A.tau(1<<i,1<<j,1<<k)for i,j,k in product(range(8),repeat=3))
 for r in f['coverage']:
  ims=f['stabilizers'][r['stabilizer_index']];bb,cc=(r['C'],r['B'])if r['swap_opposite_modes']else(r['B'],r['C']);pm=r['slot_permutation'];cov=lambda b:sum(dot(b,x)<<i for i,x in enumerate(ims));rep=reps[tuple(r['representative_B'])]
  assert [cov(bb[i])for i in pm]==rep['B'] and [cov(cc[i])for i in pm]==rep['C']
 A.check_maps(f['point_transport_witnesses'])
 assert all(A.tau(w,z,v)==0 for w,v in product(A.W,repeat=2)for z in Z)
 return f['representatives']

def projected():
 out=[]
 for ma,mc in product(range(1,8),repeat=2):
  qs=[q for q in range(1,8)if q not in(ma,mc)];core=[(q,q^ma,q^mc)for q in qs];gg=[cube(*r)for r in core]
  assert rank(gg)==len(core) and app(gg,(1<<len(gg))-1)==VOL
  if ma==mc:
   lists=[sorted(core+[(q,q^ma,q^mc)]*2)for q in qs]
   lists +=[sorted(core+[(qa,0,qa^mc),(qc,qc^ma,0)])for qa,qc in product(qs,repeat=2)]
   assert len(lists)==42
  else:
   zero=[(q,0,q^mc)for q in range(1,8)if q!=mc]+[(q,q^ma,0)for q in range(1,8)if q!=ma]+[(q,0,0)for q in range(1,8)]
   lists=[sorted(core+[(q,q^ma,q^mc)]*2+[z])for q,z in product(qs,zero)];assert len(lists)==95
  for rs in lists:
   assert len(rs)==8 and sum(not a for q,a,c in rs)<=1 and sum(not c for q,a,c in rs)<=1
   assert app([cube(*r)for r in rs],255)==VOL
   ka=kernel([outer(q,c,3)for q,a,c in rs],9);kc=kernel([outer(q,a,3)for q,a,c in rs],9);assert len(ka)==len(kc)==3
   hs=[sum((sum((ka[j]>>t&1)*(kc[k]>>t&1)*(rs[t][0]>>u&1)for t in range(8))%2)<<(3*j+k)for j,k in product(range(3),repeat=2))for u in range(3)]
   assert rank([v for h in hs for v in rows(h,3)])==rank([v for h in hs for v in cols(h,3)])==3
   out.append({'mA':ma,'mC':mc,'rows':rs,'ka':ka,'kc':kc,'H':hs,'profile':profile(hs,3)})
 assert len(out)==4284 and len({(r['mA'],r['mC'],tuple(r['rows']))for r in out})==4284
 return out

def scan(fs,cert=None):
 ts=[sum(A.tau(u,v,w)<<(4*i+j)for i,v in enumerate(Z)for j,w in enumerate(Z))for u in U];pos=[];enc=[];hist=Counter();at=0
 if cert is not None:assert len(cert)==59*4096*5
 for fi,f in enumerate(fs):
  ps=[outer(sum(dot(a,z)<<j for j,z in enumerate(Z)),sum(dot(c,z)<<j for j,z in enumerate(Z)),4)for a,c in zip(f['B'],f['C'])];mats=[app(ps,v)for v in range(16)]
  for bs in product(range(16),repeat=3):
   ns=[t^mats[b]for t,b in zip(ts,bs)];rr=[v for n in ns for v in rows(n,4)];cc=[v for n in ns for v in cols(n,4)];r,c=rank(rr),rank(cc);hist[(r,c)]+=1
   if cert is None:
    tag=0
    if max(r,c)==4:
     axis=0 if r==4 else 1;vs=rr if axis==0 else cc;ids=[];span=[]
     for j,v in enumerate(vs):
      if rank(span+[v])>len(span):ids.append(j);span.append(v)
      if len(ids)==4:break
     tag=(axis<<16)|sum(j<<(4*k)for k,j in enumerate(ids));assert tag
    enc.append(f'{tag:05x}')
   else:tag=int(cert[5*at:5*at+5],16)
   if tag:
    assert tag>>17==0;axis=tag>>16;ids=[tag>>(4*k)&15 for k in range(4)];assert len(set(ids))==4 and max(ids)<12
    vs=rr if axis==0 else cc;assert rank([vs[j]for j in ids])==4
   else:
    assert r==c==3;pos.append({'frame':fi,'Kbits':list(bs),'N':ns,'profile':profile(ns,4)})
   at+=1
 assert at==241664 and len(pos)==39
 return ''.join(enc)if cert is None else cert,pos,{str(k):v for k,v in hist.items()}

def mm(a,b):return sum(dot(x,y)<<(3*i+j)for i,x in enumerate(rows(a,3))for j,y in enumerate(cols(b,3)))
def tr(a):return sum((a>>(3*i+j)&1)<<(3*j+i)for i,j in product(range(3),repeat=2))
def inv(a):
 rs=[r|(1<<(i+3))for i,r in enumerate(rows(a,3))]
 for p in range(3):
  j=next(j for j in range(p,3)if rs[j]>>p&1);rs[p],rs[j]=rs[j],rs[p]
  for k in range(3):
   if k!=p and rs[k]>>p&1:rs[k]^=rs[p]
 out=sum((r>>3)<<(3*i)for i,r in enumerate(rs));assert mm(a,out)==mm(out,a)==273
 return out

def compress(ns):
 aa=basis([v for n in ns for v in cols(n,4)]);cc=basis([v for n in ns for v in rows(n,4)]);assert len(aa)==len(cc)==3
 gs=[outer(a,c,4)for a,c in product(aa,cc)];look={app(gs,v):v for v in range(512)};assert len(look)==512
 return aa,cc,[look[n]for n in ns]

def finish(fs,ps,ss):
 geo=A.geometry();pencils=json.loads((P/'pencil_capacity18/data.json').read_text())['pencils'];gl=[m for m in range(512)if rank(rows(m,3))==3];assert len(gl)==168;hist=Counter();excluded=[];algs=[]
 for si,s in enumerate(ss):
  for pi,p in enumerate(ps):
   if s['profile']!=p['profile']:continue
   kq=[4|local(sum((b>>t&1)<<j for j,b in enumerate(s['Kbits'])))for t in range(4)];first=kq+[local(q)for q,a,c in p['rows']];weights={v:sum(dot(q,v)for q in first)for v in range(1,16)}
   bad=next((r for r in geo['point_floors']if weights[r['local']]<r['rank']),None);kind='POINT'if bad else None
   if not bad:
    bad=next((r for r in geo['planes']if sum(any(dot(q,v)for v in r['local_points'])for q in first)<r['floor']),None);kind='PENCIL'if bad else None
   if bad:hist[kind]+=1;excluded.append({'pencil_index':si,'pattern_index':pi,'kind':kind,'witness':bad});continue
   aa,cc,ns=compress(s['N']);hs=p['H'];assert rank(rows(app(hs,7),3))==rank(rows(app(ns,7),3))==3;sol=[]
   for sm in gl:
    tt=mm(inv(mm(sm,app(hs,7))),app(ns,7))
    if all(mm(mm(sm,h),tt)==n for h,n in zip(hs,ns)):sol.append(([app(aa,z)for z in cols(sm,3)],[app(cc,z)for z in cols(tr(tt),3)]))
   assert len(sol)==1;ap,cp=sol[0];f=fs[s['frame']];af=f['B'][:];cf=f['C'][:]
   for t,(q,a,c)in enumerate(p['rows']):
    ak=sum((b>>t&1)<<j for j,b in enumerate(p['ka']));ck=sum((b>>t&1)<<j for j,b in enumerate(p['kc']));af.append(app(U,a)^app(Z,app(ap,ak)));cf.append(app(U,c)^app(Z,app(cp,ck)))
   assert rank(af[4:])==rank(cf[4:])==6
   assert all(sum(dot(q,1<<i)*dot(a,1<<j)*dot(c,1<<k)for q,a,c in zip(first,af,cf))%2==A.tau(w,1<<j,1<<k)for i,w in enumerate(A.W)for j,k in product(range(8),repeat=2))
   fails=[]
   for mode,fac in [('A',af),('C',cf)]:
    bad=next((r for r in pencils if sum(any(dot(a,u)for u in r['points'])for a in fac)+6<r['rank']),None)
    if bad:fails.append({'mode':mode,'points':bad['points'],'inside_live':sum(any(dot(a,u)for u in bad['points'])for a in fac),'floor':bad['rank'],'witness':bad['witness']})
   hist['REPAIR_FAILURE'if fails else'CORE']+=1;algs.append({'pencil_index':si,'pattern_index':pi,'B_W':first,'A_full':af,'C_full':cf,'A_lift4':ap,'C_lift4':cp,'six_outside_failures':fails})
 assert hist=={'PENCIL':48,'REPAIR_FAILURE':12,'CORE':6} and len(algs)==18
 return excluded,algs,dict(hist)

def main():
 st=time.monotonic();freeze='--freeze'in sys.argv;old=None if freeze else json.loads((HERE/'data.json').read_text());fs=frames();ps=projected();cert,ss,hist=scan(fs,None if freeze else old['stacked_rank4_minor_hex']);ex,algs,hh=finish(fs,ps,ss)
 d={'scope':'Ordinaryr<=18selectedSEM_Wlive12andpointweight4; complete6localcores;48selectedJextensionbitsfree; notglobalexclusion','dependencies':deps(),'verifier_sha256':sha(HERE/'verify.py'),'x':64,'W':A.W,'U':U,'Z':Z,'frame_count':59,'tested_frame_pencils':241664,'stacked_rank4_minor_hex':cert,'stacked_rank_histogram':hist,'all39_lowrank_pencils':ss,'projected_pattern_count':4284,'projected_patterns_sha256':digest(ps),'excluded_profile_matching_pairs':ex,'all18_local_algorithms':algs,'six_core_indices':[i for i,r in enumerate(algs)if not r['six_outside_failures']],'final_histogram':hh}
 if freeze:(HERE/'data.json').write_text(json.dumps(d,indent=2)+'\n')
 else:assert old==d
 out={'status':'SEM12_TIGHT4_SIX_CORE_COVER_PASS','data_sha256':sha(HERE/'data.json'),'source_sha256':sha(HERE/'verify.py'),'frame_pencils':241664,'rank4_minor_certificates':241625,'lowrank_pencils':39,'patterns':4284,'exact_local_algorithms':18,'six_outside_pencil_exclusions':12,'remaining_genuine_local_cores':6,'selected_J_extension_bits_free':48,'outside_terms_maximum':6,'requires_noFLAG5':False,'global_minimum_six_assumed':False,'solver_calls':0,'formal_pending':True,'seconds':time.monotonic()-st};(HERE/'verification.json').write_text(json.dumps(out,indent=2)+'\n');print(json.dumps(out,indent=2))
if __name__=='__main__':main()
