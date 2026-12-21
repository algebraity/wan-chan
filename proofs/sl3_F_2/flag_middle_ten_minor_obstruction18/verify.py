"""Static F2 affine-preimage/minor certificates; no solver calls."""
from pathlib import Path
from itertools import product,combinations
import json,hashlib,importlib.util,time
HERE=Path(__file__).resolve().parent
ROOT=next(p for p in HERE.parents if (p/'lean/Sl3RankComp/PencilData.lean').is_file())
P=ROOT/'proofs/sl3_F_2'
def mod(name,path):
 s=importlib.util.spec_from_file_location(name,path);m=importlib.util.module_from_spec(s);s.loader.exec_module(m);return m
D=mod('near_domains',P/'flag_near5_twelve_near_domains18/query.py')
C=json.loads((P/'flag_minimal_live13_middle_ten_codes18/data.json').read_text())
def sha(p):return hashlib.sha256(p.read_bytes()).hexdigest()
def parity(a,b):return (a&b).bit_count()&1
def xors(vs,mask):
 out=0
 while mask:
  b=mask&-mask;out^=vs[b.bit_length()-1];mask^=b
 return out
def dependencies():
 paths=[P/'flag_minimal_live13_middle_ten_codes18/data.json',P/'flag_minimal_live13_middle_ten_codes18/verify.py',P/'flag_minimal_live13_ten_completion_query18/data.json',P/'flag_minimal_live13_ten_completion_query18/query.py',P/'flag_near5_twelve_near_domains18/query.py',P/'flag_near5_twelve_first_code18/query.py',P/'cross_mode_rank4_18/verify.py']
 return {str(p.relative_to(ROOT)):sha(p) for p in paths}
def target():
 A=D.B.actual_target();return sum(A[k][i][j]<<(49*k+7*i+j) for k,i,j in product(range(4),range(7),range(7)))
def mat(b,c):return sum(((b>>i&1)*(c>>j&1))<<(7*i+j) for i,j in product(range(7),repeat=2))
def generators(first,dom):
 labels=[];gs=[]
 for t,(q,u,v) in enumerate(zip(first,dom['U'],dom['V'])):
  for b,c in product(u['basis_covectors8'],v['basis_covectors8']):
   m=mat(b>>1,c>>1);labels.append([t,m]);gs.append(sum(m<<(49*k) for k in range(4) if q>>k&1))
 return labels,gs
# A row encodes rhs at bit0 and n unknown coefficients at bits1..n.
def row_system(rows,n):
 piv={}
 for i,r in enumerate(rows):
  h=1<<i
  while r>>1:
   p=r.bit_length()-1
   if p in piv:r^=piv[p][0];h^=piv[p][1]
   else:piv[p]=(r,h);break
  if r==1:raise ValueError('inconsistent affine equations')
 for p in sorted(piv):
  for j in sorted(piv):
   if j>p and piv[j][0]>>p&1:piv[j]=(piv[j][0]^piv[p][0],piv[j][1]^piv[p][1])
 free=[i for i in range(1,n+1) if i not in piv]
 return {'n':n,'free':free,'pivots':[{'pivot':p,'row':piv[p][0],'source_mask':piv[p][1]} for p in sorted(piv)]}
def check_system(rows,s):
 n=s['n'];free=s['free'];pivs=s['pivots'];ps=[r['pivot'] for r in pivs]
 assert free==[i for i in range(1,n+1) if i not in ps] and len(ps)==len(set(ps))
 sub=[1]+[0]*n
 for j,p in enumerate(free):sub[p]=1<<(j+1)
 for r in pivs:
  assert 0<r['source_mask']<(1<<len(rows));assert xors(rows,r['source_mask'])==r['row'];p=r['pivot']
  assert 1<=p<=n and r['row']>>p&1 and r['row'].bit_length()<=n+1
  assert [q for q in ps if r['row']>>q&1]==[p]
  z=r['row']^(1<<p);v=0
  while z:
   b=z&-z;v^=sub[b.bit_length()-1];z^=b
  sub[p]=v
 def subst(row):return xors(sub,row)
 assert all(subst(r)==0 for r in rows)
 assert all(sub[p]==1<<(j+1) for j,p in enumerate(free))
 return sub
def equations(gs,T):return [(T>>j&1)|sum(((g>>j)&1)<<(i+1) for i,g in enumerate(gs)) for j in range(196)]
def entries(labels,sub):
 out=[[0]*49 for _ in range(13)]
 for i,(t,m) in enumerate(labels):
  while m:
   b=m&-m;out[t][b.bit_length()-1]^=sub[i+1];m^=b
 return out
def minors(es,n):
 pos={};j=n+1
 for a in range(1,n+1):
  for b in range(a+1,n+1):pos[a,b]=j;j+=1
 def mul(a,b):
  out=(b if a&1 else 0)^(a if b&1 else 0)^((a&b)&1);aa=a>>1;bb=b>>1
  while aa:
   bit=aa&-aa;i=bit.bit_length();aa^=bit;bs=bb
   while bs:
    bit2=bs&-bs;k=bit2.bit_length();bs^=bit2;out^=1<<(i if i==k else pos[min(i,k),max(i,k)])
  return out
 return [mul(e[7*i+k],e[7*j+l])^mul(e[7*i+l],e[7*j+k]) for e in es for i,j in combinations(range(7),2) for k,l in combinations(range(7),2)]
def find_linear(ms,n):
 piv={};out=[]
 for i,r in enumerate(ms):
  h=1<<i
  while r:
   p=r.bit_length()-1
   if p in piv:r^=piv[p][0];h^=piv[p][1]
   else:piv[p]=(r,h);break
  if r and r.bit_length()<=n+1:
   out.append({'row':r,'minor_mask':h})
   if r==1:return [out[-1]]
 return out
def caps(dom):
 out={}
 for name in ('U','V'):
  ds=dom[name];pc=[sum(any(parity(c,D.B.lin([2,32,64],v)) for c in row['basis_covectors8']) for row in ds) for v in range(1,8)]
  lc=sum(any(any(parity(c,u) for u in [2,32,64]) for c in row['basis_covectors8']) for row in ds)
  out[name]={'point':pc,'live':lc}
 return out
def floor(v,ell):return 6 if v in (1,2) else 7 if v==3 else (7 if parity(ell,v) else 5) if v in (4,5,6) else (5 if parity(ell,v) else 7)
def capacity_certificate(dom):
 cc=caps(dom)
 for name in ('U','V'):
  c=cc[name]
  if c['live']<11:return {'mode':name,'caps':c,'kind':'LIVE_CAPACITY'}
  bad=[]
  for ell in range(8):
   fail=[v for v in range(1,8) if c['point'][v-1]<floor(v,ell)]
   if not fail:break
   bad.append({'line':ell,'input':fail[0]})
  if len(bad)==8:return {'mode':name,'caps':c,'kind':'ALL_LINES_FAIL','failures':bad}
 return None
def membership(gs,T):
 piv={}
 for g in gs:
  while g:
   p=g.bit_length()-1
   if p in piv:g^=piv[p]
   else:piv[p]=g;break
 r=T
 for p in sorted(piv,reverse=True):
  if r>>p&1:r^=piv[p]
 if not r:return None
 h=1<<(r.bit_length()-1)
 for p in sorted(piv):
  if parity(h,piv[p]):h|=1<<p
 assert parity(h,T) and all(not parity(h,g) for g in gs)
 return h
def make_record(index,choice):
 first=C['survivors'][index]['fixed_first'];dom=D.branch_domains(first,choice);r={'choice':choice,'domain':dom}
 cc=capacity_certificate(dom)
 if cc:r.update(kind='CAPACITY',certificate=cc);return r
 labels,gs=generators(first,dom);h=membership(gs,target())
 if h is not None:r.update(kind='LINEAR_SEPARATOR',separator196=h);return r
 eq=equations(gs,target());sys=row_system(eq,len(gs));sub=check_system(eq,sys);es=entries(labels,sub);n=len(sys['free']);rounds=[]
 for _ in range(8):
  ms=minors(es,n);ls=find_linear(ms,n);assert ls,'No pure linear minor consequence'
  rd={'free':n,'linear_consequences':ls};rounds.append(rd)
  if ls[0]['row']==1:break
  sy=row_system([l['row'] for l in ls],n);sb=check_system([l['row'] for l in ls],sy);rd['substitution']=sy
  es=[[xors(sb,e) for e in row] for row in es];n=len(sy['free'])
 else:raise AssertionError('No minor contradiction')
 r.update(kind='MINOR_CONTRADICTION',affine_system=sys,rounds=rounds)
 return r
def check_record(index,r):
 first=C['survivors'][index]['fixed_first'];dom=D.branch_domains(first,r['choice']);assert dom==r['domain'];kind=r['kind']
 if kind=='CAPACITY':
  c=r['certificate'];assert c['mode'] in ('U','V');cs=caps(dom)[c['mode']];assert cs==c['caps']
  if c['kind']=='LIVE_CAPACITY':assert cs['live']<11
  else:
   assert c['kind']=='ALL_LINES_FAIL' and [a['line'] for a in c['failures']]==list(range(8))
   for a in c['failures']:assert 1<=a['input']<=7 and cs['point'][a['input']-1]<floor(a['input'],a['line'])
  return {'kind':kind}
 labels,gs=generators(first,dom);T=target()
 if kind=='LINEAR_SEPARATOR':
  h=r['separator196'];assert 0<h<1<<196 and parity(h,T) and all(not parity(h,g) for g in gs);return {'kind':kind,'generators':len(gs)}
 assert kind=='MINOR_CONTRADICTION';eq=equations(gs,T);sy=r['affine_system'];assert sy['n']==len(gs);sb=check_system(eq,sy);es=entries(labels,sb);n=len(sy['free']);mcount=0;lcount=0
 for j,rd in enumerate(r['rounds']):
  assert rd['free']==n;ms=minors(es,n);assert len(ms)==5733;mcount+=len(ms);ls=rd['linear_consequences'];assert ls
  for a in ls:
   assert 0<a['row']<1<<(n+1) and 0<a['minor_mask']<1<<5733 and xors(ms,a['minor_mask'])==a['row'];lcount+=1
  if any(a['row']==1 for a in ls):assert j==len(r['rounds'])-1 and 'substitution' not in rd;return {'kind':kind,'generators':len(gs),'initial_free':len(sy['free']),'rounds':len(r['rounds']),'minor_polynomials':mcount,'linear_xors':lcount}
  ss=rd['substitution'];assert ss['n']==n;sb=check_system([a['row'] for a in ls],ss);es=[[xors(sb,e) for e in row] for row in es];n=len(ss['free'])
 raise AssertionError('Missing constant-one identity')
def main():
 st=time.monotonic();d=json.loads((HERE/'data.json').read_text());assert d['dependencies']==dependencies() and d['verifier_sha256']==sha(HERE/'verify.py');assert [r['index'] for r in d['cases']]==[3,27]
 out=[]
 for case in d['cases']:
  index=case['index'];first=C['survivors'][index]['fixed_first'];assert case['fixed_first']==first
  dom=D.branch_domains(first,0);near=dom['near'];assert [r['choice'] for r in case['orientations']]==list(range(1<<len(near)))
  records=[check_record(index,r) for r in case['orientations']];out.append({'index':index,'near':near,'orientations':len(records),'kinds':{k:sum(r['kind']==k for r in records) for k in ('CAPACITY','LINEAR_SEPARATOR','MINOR_CONTRADICTION')},'minor_polynomials':sum(r.get('minor_polynomials',0) for r in records),'linear_xors':sum(r.get('linear_xors',0) for r in records)})
 report={'status':'STATIC_F2_MINOR_OBSTRUCTION_PASS','scope':'Only two complete first-code representatives; no global rank bound','data_sha256':sha(HERE/'data.json'),'verifier_sha256':sha(HERE/'verify.py'),'cases':out,'seconds':time.monotonic()-st,'solver_calls':0}
 (HERE/'verification.json').write_text(json.dumps(report,indent=2)+'\n');print(json.dumps(report,indent=2))
if __name__=='__main__':main()
