"""Complete SEM12 seven/eight first codes, domains, and Boolean minor leaves."""
from pathlib import Path
from itertools import product
from collections import Counter
from functools import lru_cache
import importlib.util,json,hashlib,time,sys
HERE=Path(__file__).resolve().parent;ROOT=HERE.parents[2];P=HERE.parent
def mod(n,p):
 s=importlib.util.spec_from_file_location(n,p);m=importlib.util.module_from_spec(s);s.loader.exec_module(m);return m
A=mod('actual_sem',P/'sem12_three_FLAG4_obstruction18/verify.py');L=mod('affine_minor',HERE/'algebra.py');dot=A.dot
DIRECTIONS=json.loads((P/'minimal_restriction_live18/data.json').read_text())['directions'];GE=A.geometry();Q=A.Q
TARGET=sum(A.tau(w,a,b)<<(49*k+7*i+j)for k,w in enumerate(A.W)for i,a in enumerate(Q)for j,b in enumerate(Q))

def sha(p):return hashlib.sha256(p.read_bytes()).hexdigest()
def deps():
 paths=[HERE/'algebra.py']+[P/n for n in ['sem12_three_FLAG4_obstruction18/data.json','sem12_three_FLAG4_obstruction18/verify.py','minimal_restriction_live18/data.json','flag_near5_exclusion18/data.json','pencil_capacity18/data.json','flag_slack_lines18/data.json','rank4_tight_frames18/frames.json']]
 return {str(p.relative_to(ROOT)):sha(p)for p in paths}
def comps(n,k):
 if k==1:yield(n,);return
 for i in range(n+1):
  for r in comps(n-i,k-1):yield(i,)+r

def count_geometry():
 pencils=[[3,8,11],[3,12,15],[5,10,15],[5,11,14],[6,9,15],[6,11,13],[3,5,6]]
 rows=[next(r for r in GE['planes']if sorted(r['local_points'])==pts)for pts in pencils]
 assert all(r['floor']>=10 for r in rows)
 zeros=[[3,4,7],[3,12,15],[5,10,15],[7,10,13],[6,9,15],[7,9,14],[7,8,15]]
 assert [r['zero_covectors']for r in rows]==zeros
 assert [sum(q in z for z in zeros[:6])for q in range(1,16)]==[int(bool(q&4))+2*int(q in[7,15,3,9,10])for q in range(1,16)]
 assert all(any(q in z for z in zeros)for q in[4,5,6,12,13,14,8])

def count_cover(cert=None):
 cc=[];buf=[];hist=Counter();at=0
 for m in range(3):
  for sv in comps(m,5):
   for ov in product(range(3),repeat=6):
    ns=[0]*16
    for q,n in zip([7,15,3,9,10],sv):ns[q]=n
    for q,n in zip([4,5,6,12,13,14],ov):ns[q]=n
    k=sum(ns[q]for q in range(1,16)if q&4)
    if k not in(7,8):continue
    rem=12-sum(ns)
    if rem<0:continue
    for ev in comps(rem,4):
     if ev[2]>2:continue
     for q,n in zip([1,2,8,11],ev):ns[q]=n
     ws=[0]+[sum(n*dot(q,v)for q,n in enumerate(ns))for v in range(1,16)]
     if cert is None:
      z=next((p['local']for p in GE['point_floors']if ws[p['local']]<p['rank']),None)
      if z is None:z=next((16+i for i,p in enumerate(GE['planes'])if 12-sum(ns[q]for q in p['zero_covectors'])<p['floor']),None)
      if z is None:z=next((64+i for i,v in enumerate([1,2,7])if ws[v]==5),255)
      buf.append(f'{z:02x}')
     else:z=int(cert[2*at:2*at+2],16)
     if 1<=z<=15:assert ws[z]<next(p['rank']for p in GE['point_floors']if p['local']==z);hist[k,'POINT']+=1
     elif 16<=z<51:
      p=GE['planes'][z-16];assert 12-sum(ns[q]for q in p['zero_covectors'])<p['floor'];hist[k,'PENCIL']+=1
     elif 64<=z<67:assert ws[[1,2,7][z-64]]==5;hist[k,'FLAG5']+=1
     else:assert z==255;cc.append(ns[1:]);hist[k,'CANDIDATE']+=1
     at+=1
 assert at==137073 and len(cc)==96
 if cert is not None:assert len(cert)==2*at
 return ''.join(buf)if cert is None else cert,sorted(cc),{str(k):v for k,v in hist.items()}

def normalize(codes):
 f=next(r for r in json.loads((P/'rank4_tight_frames18/frames.json').read_text())['cases']if r['x']==64);A.check_maps(f['point_transport_witnesses']);ims=f['stabilizers'];actions=[]
 for im in ims:
  assert all(A.tau(im[i],im[j],im[k])==A.tau(1<<i,1<<j,1<<k)for i,j,k in product(range(8),repeat=3))
  actions.append([sum(dot(A.app(A.W,q),A.app(im,w))<<j for j,w in enumerate(A.W))for q in range(16)])
 repkeys=[];maps=[]
 for ns in codes:
  images=[]
  for act in actions:
   out=[0]*16
   for q,n in enumerate(ns,1):out[act[q]]+=n
   assert out[0]==0;images.append(out[1:])
  rep=min(images);idx=images.index(rep);first=[q for q,n in enumerate(ns,1)for _ in range(n)];image=[actions[idx][q]for q in first];rf=[q for q,n in enumerate(rep,1)for _ in range(n)];used=set();pm=[]
  for q in rf:
   j=next(j for j,v in enumerate(image)if v==q and j not in used);used.add(j);pm.append(j)
  maps.append({'counts':ns,'stabilizer_index':idx,'representative_counts':rep,'whole_term_permutation':pm});repkeys.append(tuple(rep))
 reps=sorted(set(repkeys));assert len(reps)==14
 return ims,actions,maps,[list(r)for r in reps]

def members(m):
 while m:
  b=m&-m;yield b.bit_length()-1;m^=b
@lru_cache(None)
def fullbasis(m):return A.basis(set(members(m)))
@lru_cache(None)
def smallbasis(m):return A.basis({sum(dot(c,q)<<j for j,q in enumerate(Q))for c in members(m)})
def mask(vs):return sum(1<<c for c in vs)
ANN={r['x']:mask(c for c in range(256)if all(not dot(c,w)for w in r['radical_basis']))for r in DIRECTIONS}
INIT=mask(c for c in range(256)if not dot(c,64))

def cutlist():
 cuts=[];pp=json.loads((P/'pencil_capacity18/data.json').read_text())['pencils']
 for r in pp:
  if r['rank']>6:cuts.append({'kind':'PENCIL','basis':r['points'][:2],'lower':r['rank'],'witness':r['witness']})
 for r in DIRECTIONS:
  if r['type']in('flag','semisimple_rank_four'):cuts.append({'kind':'RADICAL','basis':r['radical_basis'],'lower':14 if r['type']=='flag'else 13 if r['x']==64 else 12,'direction':r['x']})
 return cuts
CUTS=cutlist();ALL=(1<<len(CUTS))-1
ZERO=[sum(1<<j for j,r in enumerate(CUTS)if all(not dot(c,v)for v in r['basis']))for c in range(256)]
GROUP={lo:sum(1<<j for j,r in enumerate(CUTS)if r['lower']==lo)for lo in sorted({r['lower']for r in CUTS})}
@lru_cache(None)
def dead(m):
 z=ALL
 for c in fullbasis(m):z&=ZERO[c]
 return z

def capacity(first,ds):
 z=next((t for t,m in enumerate(ds)if m==1),None)
 if z is not None:return {'kind':'ZERO_FACTOR','slot':z}
 nn=Counter(first)
 z=next((t for t,q in enumerate(first)if ds[t].bit_count().bit_length()-1<nn[q]),None)
 if z is not None:return {'kind':'IDENTICAL_FIRST_GROUP_RANK','slot':z}
 bits=[0]*4
 for m in ds:
  carry=dead(m)
  for j in range(4):bits[j],carry=bits[j]^carry,bits[j]&carry
 def ge(n):
  eq=ALL;gt=0
  for j in reversed(range(4)):
   if n>>j&1:eq&=bits[j]
   else:gt|=eq&bits[j];eq&=ALL^bits[j]
  return gt|eq
 for lo,g in GROUP.items():
  bad=g&ge(19-lo)
  if bad:
   j=(bad&-bad).bit_length()-1;return {'kind':'GLOBAL_LIVE','cut_index':j,'maximum_inside':12-sum(dead(m)>>j&1 for m in ds)}
 return None

def base_domains(first,ch):
 ws={v:sum(dot(q,v)for q in first)for v in range(1,16)};tight=[r for r in GE['point_floors']if ws[r['local']]==r['rank']];near=[r for r in GE['point_floors']if ws[r['local']]==r['rank']+1];ds=[[INIT]*12 for _ in range(2)]
 for r in tight:
  for t,q in enumerate(first):
   if dot(q,r['local']):
    for mode in range(2):ds[mode][t]&=ANN[r['physical']]
 for j,r in enumerate(near):
  for t,q in enumerate(first):
   if dot(q,r['local']):ds[0 if ch>>j&1 else 1][t]&=ANN[r['physical']]
 return ds,near,[dict(r,weight=ws[r['local']])for r in GE['point_floors']if r['FLAG']and ws[r['local']]in(6,7)]
@lru_cache(None)
def lineopts(y):
 wb=A.basis(A.rad(y));xx=next(v for v in range(16)if A.app(wb,v)==64)
 return [(e,mask(c for c in range(256)if sum(dot(c,w)<<j for j,w in enumerate(wb))in(0,e)))for e in range(1,16)if not dot(e,xx)]

def modes(first,flags,base):
 opts=[lineopts(r['physical'])+([(0,(1<<256)-1)]if r['weight']==7 else[])for r in flags];out=[]
 for choice in product(*opts):
  ds=base[:]
  for r,(e,m)in zip(flags,choice):
   for t,q in enumerate(first):
    if dot(q,r['local']):ds[t]&=m
  cert=capacity(first,ds)
  if cert is None:
   for j,r in enumerate(flags):
    if sum(bool(ds[t]&~ANN[r['physical']])for t,q in enumerate(first)if dot(q,r['local']))<r['weight']-4:cert={'kind':'LINE_ACTIVITY','position':j};break
  out.append({'lines':[e for e,m in choice],'domains':ds,'certificate':cert})
 return out

def generators(first,aa,cc):
 labels=[];gs=[]
 for t,q in enumerate(first):
  for a,c in product(smallbasis(aa[t]),smallbasis(cc[t])):
   m=L.mat(a,c);labels.append([t,m]);gs.append(sum(m<<(49*j)for j in range(4)if q>>j&1))
 return labels,gs

def leaf(first,aa,cc,old=None):
 labels,gs=generators(first,aa,cc)
 if old is None:
  h=L.membership(gs,TARGET)
  if h is not None:return {'kind':'LINEAR','separator196':h}
  eq=L.equations(gs,TARGET);sy=L.row_system(eq,len(gs));sub=L.check_system(eq,sy);es=L.entries(labels,sub);n=len(sy['free']);rounds=[]
  for _ in range(8):
   ms=L.minors(es,n);ls=L.find_linear(ms,n);assert ls,'Unexcluded minor leaf';rd={'free':n,'linear_consequences':ls};rounds.append(rd)
   if any(r['row']==1 for r in ls):break
   ss=L.row_system([r['row']for r in ls],n);sb=L.check_system([r['row']for r in ls],ss);rd['substitution']=ss;es=[[L.xors(sb,e)for e in row]for row in es];n=len(ss['free'])
  else:raise AssertionError('No minor contradiction')
  return {'kind':'MINOR','affine_system':sy,'rounds':rounds}
 if old['kind']=='LINEAR':
  h=old['separator196'];assert 0<h<1<<196 and dot(h,TARGET)and all(not dot(h,g)for g in gs);return old
 assert old['kind']=='MINOR';eq=L.equations(gs,TARGET);sy=old['affine_system'];assert sy['n']==len(gs);sub=L.check_system(eq,sy);es=L.entries(labels,sub);n=len(sy['free'])
 for j,rd in enumerate(old['rounds']):
  assert rd['free']==n;ms=L.minors(es,n);assert len(ms)==5292;ls=rd['linear_consequences'];assert ls
  for r in ls:assert 0<r['row']<1<<(n+1)and 0<r['minor_mask']<1<<len(ms)and L.xors(ms,r['minor_mask'])==r['row']
  if any(r['row']==1 for r in ls):assert j==len(old['rounds'])-1;return old
  ss=rd['substitution'];assert ss['n']==n;sb=L.check_system([r['row']for r in ls],ss);es=[[L.xors(sb,e)for e in row]for row in es];n=len(ss['free'])
 raise AssertionError('Missing constantone')

def case(ns,old=None):
 first=[q for q,n in enumerate(ns,1)for _ in range(n)];_,near,_=base_domains(first,0);rs=[]
 for ch in range(1<<len(near)):
  ds,_,flags=base_domains(first,ch);rec={'near_choice':ch,'base_domains':ds};bad=next(((m,capacity(first,a))for m,a in enumerate(ds)if capacity(first,a)is not None),None)
  if bad:rec.update(kind='CAPACITY',mode=bad[0],certificate=bad[1]);rs.append(rec);continue
  labels,gs=generators(first,*ds);h=L.membership(gs,TARGET)
  if h is not None:rec.update(kind='LINEAR',separator196=h);rs.append(rec);continue
  mm=[modes(first,flags,d)for d in ds];leaves=[]
  for i,a in enumerate(mm[0]):
   if a['certificate']is not None:continue
   for j,c in enumerate(mm[1]):
    if c['certificate']is not None:continue
    if any(not a['lines'][k]and not c['lines'][k]for k,r in enumerate(flags)if r['weight']==7):continue
    hint=None if old is None else next(z['leaf']for z in old['orientations'][ch]['leaves']if z['modes']==[i,j]);leaves.append({'modes':[i,j],'leaf':leaf(first,a['domains'],c['domains'],hint)})
  rec.update(kind='LINES',flags=flags,modes=mm,leaves=leaves);rs.append(rec)
 out={'counts':ns,'first':first,'near':[r['local']for r in near],'orientations':rs}
 if old is not None:assert out==old
 return out

def main():
 st=time.monotonic();freeze='--freeze'in sys.argv;old=None if freeze else json.loads((HERE/'data.json').read_text());count_geometry();cert,codes,hist=count_cover(None if freeze else old['count_cover_bytes_hex']);ims,acts,maps,reps=normalize(codes);cases=[]
 for i,r in enumerate(reps):
  cases.append(case(r,None if freeze else old['cases'][i]));print('CASE',i,'POINT',sum(n for q,n in enumerate(r,1)if q&4),'ORIENT',len(cases[-1]['orientations']),flush=True)
 d={'scope':'SEM12point7or8impossiblegivenanalyticnoFLAG5/allFLAGlive14;notglobalrankclaim','dependencies':deps(),'verifier_sha256':sha(HERE/'verify.py'),'count_cover_bytes_hex':cert,'count_histogram':hist,'all96_candidates':codes,'actual_stabilizers':ims,'W_covector_actions':acts,'all96_whole_term_transports':maps,'all14_representative_counts':reps,'cut_sources':CUTS,'cases':cases}
 if freeze:(HERE/'data.json').write_text(json.dumps(d,indent=2)+'\n')
 else:assert old==d
 kinds=Counter(o['kind']for r in cases for o in r['orientations']);leaves=Counter(z['leaf']['kind']for r in cases for o in r['orientations']for z in o.get('leaves',[]));rep={'status':'SEM12_POINT_SEVEN_EIGHT_OBSTRUCTION_PASS','data_sha256':sha(HERE/'data.json'),'source_sha256':sha(HERE/'verify.py'),'count_cover':137073,'candidate_codes':96,'actual_orbits':14,'orientation_kinds':dict(kinds),'line_leaf_kinds':dict(leaves),'noFLAG5_dependency':True,'allFLAGlive14_dependency':True,'global_minimum_six_assumed':False,'solver_calls':0,'formal_pending':True,'seconds':time.monotonic()-st};(HERE/'verification.json').write_text(json.dumps(rep,indent=2)+'\n');print(json.dumps(rep,indent=2))
if __name__=='__main__':main()
