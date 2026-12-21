"""Complete SEM12 own-six W-slot matrix obstruction, binary static certificates.

The checker evaluates supplied XOR hints; it never trusts a solver or a failed
rank computation. Ordinary affine preimages retain all zero and rank-one slots.
"""
from pathlib import Path
from itertools import product,combinations
from collections import Counter
from functools import lru_cache
import hashlib,json,argparse,time
HERE=Path(__file__).resolve().parent;ROOT=HERE.parents[2]
QUERY=HERE.parent/'semisimple_minimal12_six_completion_query18'
INPUT='b750cf2c422a5d535dbbed30f12d6768516b6cdcdd8c30257128bd10abd45d44'
QUERY_SOURCE='c19d92e231389e45dc1c5ac28c5fa533f9293f1d992757ed653f7a501725e20e'
def sha(p):return hashlib.sha256(p.read_bytes()).hexdigest()
def dot(a,b):return(a&b).bit_count()%2
def bits(v):
 while v:
  b=v&-v;yield b.bit_length()-1;v^=b
def lin(bs,u):
 z=0
 for i,b in enumerate(bs):
  if u>>i&1:z^=b
 return z
def span(bs):
 s={0}
 for b in bs:s|={v^b for v in tuple(s)}
 return s
def xor(xs):
 z=0
 for x in xs:z^=x
 return z
@lru_cache(maxsize=1)
def load():
 assert sha(QUERY/'input.json')==INPUT and sha(QUERY/'query.py')==QUERY_SOURCE
 d=json.loads((QUERY/'input.json').read_text())
 for n,h in d['dependencies'].items():assert sha(ROOT/n)==h
 return d
def encode_hint(h):
 li=list(bits(h));s=hex(h)
 return li if len(json.dumps(li,separators=(',',':')))<len(s)+2 else s
def decode_hint(h):return int(h,16)if isinstance(h,str)else sum(1<<i for i in h)
def witness_xor(rows,h):
 h=decode_hint(h);assert h and h.bit_length()<=len(rows)
 return xor(rows[i]for i in bits(h))
def affine(rows,n):
 """Exact free-coordinate parameterization, with checked row-space witnesses."""
 piv={};hints={};mask=(1<<n)-1
 for i,rr in enumerate(rows):
  r=rr;hint=1<<i
  while r&mask:
   p=(r&mask).bit_length()-1
   if p in piv:r^=piv[p];hint^=hints[p]
   else:piv[p]=r;hints[p]=hint;break
  else:
   if r>>n:
    assert r==1<<n and witness_xor(rows,encode_hint(hint))==r
    return None,encode_hint(hint)
 free=[i for i in range(n)if i not in piv];fi={v:j+1 for j,v in enumerate(free)};values=[0]*n
 for i in range(n):
  if i in fi:values[i]=1<<fi[i]
  else:
   r=piv[i];assert witness_xor(rows,encode_hint(hints[i]))==r and r&mask and (r&mask).bit_length()-1==i
   values[i]=(r>>n)&1
   for j in bits(r&((1<<i)-1)):values[i]^=values[j]
 # Each equation holds identically, and each free coordinate is a literal unit.
 # Conversely subtract this parameterization with the same free coordinates;
 # the triangular pivot equations force every remaining coordinate to zero.
 for r in rows:assert xor(values[i]for i in bits(r&mask))==((r>>n)&1)
 assert all(values[v]==1<<(j+1)for j,v in enumerate(free))
 return (values,free),None
def compose(a,subs):return(a&1)^xor(subs[j]for j in bits(a>>1))
def product_poly(a,b,mixed):
 z=0
 for i in bits(a):
  for j in bits(b):
   k=j if not i else i if not j or i==j else mixed[min(i,j),max(i,j)]
   z^=1<<k
 return z
def minor_rows(values,n):
 mixed={(i,j):n+1+t for t,(i,j)in enumerate(combinations(range(1,n+1),2))};out=[]
 for t in range(12):
  f=values[25*t:25*t+25]
  for i,j in combinations(range(5),2):
   for k,l in combinations(range(5),2):out.append(product_poly(f[5*i+k],f[5*j+l],mixed)^product_poly(f[5*i+l],f[5*j+k],mixed))
 assert len(out)==1200
 return out
def linear_minor_witnesses(rows,n):
 piv={};hints={}
 for i,rr in enumerate(rows):
  r=rr;hint=1<<i
  while r:
   p=r.bit_length()-1
   if p in piv:r^=piv[p];hint^=hints[p]
   else:piv[p]=r;hints[p]=hint;break
 if 0 in piv:
  assert piv[0]==1
  return None,encode_hint(hints[0])
 return [{'linear':hex(piv[p]),'hint':encode_hint(hints[p])}for p in sorted(piv)if p<=n],None
def layout(rep,pa,pc):
 d=load();a=d['coupled_line_opposite_span_choices27'][pa];c=d['coupled_line_opposite_span_choices27'][pc];N=d['AnnW_basis'];W=d['W_basis'];ds={r['y']:r['basis']for r in d['exact_remainder_spans9']};first=d['representatives40'][rep]['first_W12']
 ext=lambda q:lin(W,q)
 return first,[(N+[ext(a['line_W4'])]if q&4 else ds[c['y']],N+[ext(c['line_W4'])]if q&4 else ds[a['y']])for q in first],a,c
def common_point(rep,pa,pc):
 first,bs,a,c=layout(rep,pa,pc)
 if a['y']!=c['y']:return None
 y=a['y'];d=load();yc=sum(dot(y,w)<<i for i,w in enumerate(d['W_basis']));R=[i for i,q in enumerate(first)if not q&4];b=sum(dot(first[t],yc)<<j for j,t in enumerate(R))
 if b.bit_count()<2:return None
 return {'point':y,'selected_R_point_mask':b,'selected_R_W_xor':xor(first[t]for t in R)}
@lru_cache(maxsize=1)
def target256():
 d=load();tau=d['actual_tau512'];target=0
 for h,i,k in product(range(4),range(8),range(8)):target|=(xor((tau>>(64*i+8*j+k))&1 for j in bits(d['W_basis'][h])))<<(64*h+8*i+k)
 return target
def coefficient_system(rep,pa,pc,diagonal):
 first,bs,a,c=layout(rep,pa,pc);cols=[]
 for q,(ab,cb)in zip(first,bs):
  for av,cv in product(ab,cb):
   ac=sum(cv<<(8*i)for i in bits(av));cols.append(xor(ac<<(64*h)for h in bits(q)))
 target=target256();rows=[sum(((v>>r)&1)<<j for j,v in enumerate(cols))|(((target>>r)&1)<<300)for r in range(256)]
 if diagonal:
  common=common_point(rep,pa,pc);assert common and not common['selected_R_W_xor'];y=common['point']
  for t,q in enumerate(first):
   if q&4:continue
   ab,cb=bs[t];rr=sum(1<<(25*t+5*i+k)for i,k in product(range(5),repeat=2)if dot(ab[i],y)and dot(cb[k],y));rows.append(rr|(1<<300))
  assert len(rows)==262
 return rows
def zero_side(values,rep):
 first=load()['representatives40'][rep]['first_W12'];K=[t for t,q in enumerate(first)if q&4]
 if all(not values[25*t+20+j]for t in K for j in range(5)):return 'A'
 if all(not values[25*t+5*j+4]for t in K for j in range(5)):return 'C'
 return None
def certificate(rep,pa,pc):
 common=common_point(rep,pa,pc)
 if common and common['selected_R_W_xor']:return {'case':[rep,pa,pc],'leaf':'COMMON_POINT_XOR','common':common}
 diagonal=bool(common);rows=coefficient_system(rep,pa,pc,diagonal);ar,hint=affine(rows,300)
 if ar is None:return {'case':[rep,pa,pc],'leaf':'LINEAR_TARGET','diagonal_all_six':diagonal,'hint':hint}
 values,free=ar;n=len(free);out={'case':[rep,pa,pc],'diagonal_all_six':diagonal,'initial_free':free,'rounds':[]}
 for iteration in range(16):
  minors=minor_rows(values,n);linears,conflict=linear_minor_witnesses(minors,n)
  if conflict is not None:
   out['rounds'].append({'parameter_count':n,'constant_one_hint':conflict});out['leaf']='MINOR_CONSTANT_ONE';return out
  if not linears:
   side=zero_side(values,rep);assert side,(rep,pa,pc,n)
   out['leaf']='ACTIVE_LINE_ZERO';out['zero_side']=side;return out
  eq=[(int(r['linear'],16)>>1)|((int(r['linear'],16)&1)<<n)for r in linears];ar,bad=affine(eq,n);assert ar is not None and bad is None
  subs,newfree=ar;assert len(newfree)<n
  out['rounds'].append({'parameter_count':n,'linear_consequences':linears,'remaining_free':newfree});values=[compose(v,subs)for v in values];n=len(newfree)
 raise AssertionError(('round limit',rep,pa,pc,n))
def check_certificate(c):
 rep,pa,pc=c['case'];common=common_point(rep,pa,pc)
 if c['leaf']=='COMMON_POINT_XOR':assert common==c['common']and common['selected_R_W_xor'];return
 diagonal=c['diagonal_all_six'];assert diagonal==bool(common and not common['selected_R_W_xor'])
 rows=coefficient_system(rep,pa,pc,diagonal)
 if c['leaf']=='LINEAR_TARGET':assert witness_xor(rows,c['hint'])==1<<300;return
 ar,bad=affine(rows,300);assert ar is not None and bad is None;values,free=ar;assert free==c['initial_free'];n=len(free)
 for rr in c['rounds']:
  assert rr['parameter_count']==n;minors=minor_rows(values,n)
  if 'constant_one_hint'in rr:
   assert rr is c['rounds'][-1]and c['leaf']=='MINOR_CONSTANT_ONE'and witness_xor(minors,rr['constant_one_hint'])==1;return
  ls=rr['linear_consequences'];assert ls
  for r in ls:
   v=int(r['linear'],16);assert v and v.bit_length()<=n+1 and witness_xor(minors,r['hint'])==v
  eq=[(int(r['linear'],16)>>1)|((int(r['linear'],16)&1)<<n)for r in ls];ar,bad=affine(eq,n);assert ar is not None and bad is None;subs,newfree=ar;assert newfree==rr['remaining_free']and len(newfree)<n
  values=[compose(v,subs)for v in values];n=len(newfree)
 assert c['leaf']=='ACTIVE_LINE_ZERO'and zero_side(values,rep)==c['zero_side']
def cover():
 d=load();pairs=[(r['line_W4'],r['y'])for r in d['coupled_line_opposite_span_choices27']];ix={p:i for i,p in enumerate(pairs)};cases=[];maps=[];stabilizers=[]
 for rep,r in enumerate(d['representatives40']):
  acts=[];sts=[];first=r['first_W12']
  for ai,a in enumerate(d['actual_stabilizers12']):
   transformed=[a['W_covector_action'][q]for q in first]
   if sorted(transformed)!=first:continue
   unused=set(range(12));pm=[]
   for q in first:
    t=min(t for t in unused if transformed[t]==q);unused.remove(t);pm.append(t)
   action=[ix[a['W_covector_action'][l],lin(a['inverse_images'],y)]for l,y in pairs];acts.append((ai,action));sts.append({'actual_stabilizer_index':ai,'whole18_term_permutation':pm+list(range(12,18))})
  stabilizers.append(sts)
  seen=set()
  for pa,pc in product(range(27),repeat=2):
   if(pa,pc)in seen:continue
   orb={(a[pa],a[pc])for ai,a in acts}|{(a[pc],a[pa])for ai,a in acts};assert not seen&orb;seen|=orb;target=min(orb);assert target==(pa,pc);cases.append([rep,pa,pc])
   for aa,cc in sorted(orb):
    candidates=[(ai,sw)for ai,a in acts for sw in[False,True]if((a[cc],a[aa])if sw else(a[aa],a[cc]))==target];assert candidates
    ai,sw=min(candidates);maps.append({'case':[rep,aa,cc],'representative':[rep,pa,pc],'actual_stabilizer_index':ai,'swap_A_C':sw})
  assert len(seen)==729
 assert len(cases)==8964 and len(maps)==29160
 return {'scope':'actual SEM stabilizers and whole-term permutations plus exact A/C tensor symmetry','all40_selected_profile_stabilizers':stabilizers,'all8964_representatives':cases,'all29160_case_transports':sorted(maps,key=lambda r:r['case'])}
def main():
 ap=argparse.ArgumentParser();ap.add_argument('--cover',action='store_true');ap.add_argument('--generate-shard',type=int);ap.add_argument('--check-shard',type=int);args=ap.parse_args();st=time.monotonic()
 if args.cover:
  d=cover();(HERE/'cover.json').write_text(json.dumps(d,separators=(',',':'))+'\n');print('COVER',len(d['all8964_representatives']),len(d['all29160_case_transports']));return
 cov=json.loads((HERE/'cover.json').read_text());which=args.generate_shard if args.generate_shard is not None else args.check_shard;assert which in range(4);expected=[r for i,r in enumerate(cov['all8964_representatives'])if i%4==which]
 path=HERE/f'certificates_shard{which}.json'
 if args.generate_shard is not None:
  cs=[]
  for i,c in enumerate(expected):
   cc=certificate(*c);check_certificate(cc);cs.append(cc)
   if i%100==99:print('CERTIFICATES',which,i+1,flush=True)
  path.write_text(json.dumps({'shard':which,'cases':cs},separators=(',',':'))+'\n')
 else:
  cs=json.loads(path.read_text())['cases'];assert[c['case']for c in cs]==expected
  for c in cs:check_certificate(c)
 stats=Counter(c['leaf']for c in cs);print(json.dumps({'status':'STATIC_CERTIFICATE_SHARD_PASS','shard':which,'cases':len(cs),'leaves':dict(stats),'seconds':time.monotonic()-st}),flush=True)
if __name__=='__main__':main()
