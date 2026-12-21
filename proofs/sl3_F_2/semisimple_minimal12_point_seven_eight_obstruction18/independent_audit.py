"""Independent count/orbit/domain cover and square-free Boolean minor replay."""
from pathlib import Path
from itertools import product,combinations
from collections import Counter
from functools import cache
import importlib.util,json,hashlib,time

HERE=Path(__file__).resolve().parent;ROOT=HERE.parents[2];P=HERE.parent
DPIN='148d846a802b7c785e683ab09d4653ff95b34b6b1bcf02d49ca4c015696f321c'
SPIN='5ea39dd5d17f83ff117a2492a52cc166c58b9d16e1a3492631600125bf6aa46d'
GP=P/'sem12_three_FLAG4_obstruction18/independent_audit.py'
GPIN='12d5504711889aa56cf9970579c7476a4fe406e1974d08e322b5cc9550f1f1ef'
MP=P/'flag_middle_ten_minor_obstruction18/independent_audit.py'
MPIN='00b40af389a31cd12810a029dad75322b9d2a09eceb1195b1c0f0983d4ac9449'
PAIR=P/'radical_live_pairs19/data.json'
PAIRPIN='062354aa526ca70e8ae7879bcc75f22f917a7ffa2b4597174b107679710cac57'
W=[1,4,64,128];Q=[1,2,4,8,16,32,128]
def sha(p):return hashlib.sha256(p.read_bytes()).hexdigest()
def module(name,p):
 s=importlib.util.spec_from_file_location(name,p);m=importlib.util.module_from_spec(s);s.loader.exec_module(m);return m
def dot(a,b):return(a&b).bit_count()%2
def app(bs,v):
 z=0
 for i,b in enumerate(bs):
  if v>>i&1:z^=b
 return z
def span(bs):
 s={0}
 for b in bs:s|={v^b for v in tuple(s)}
 return s
def basis(vs):
 bs=[];ss={0}
 for v in sorted(vs):
  if v not in ss:bs.append(v);ss|={z^v for z in tuple(ss)}
 return bs
def mask(vs):return sum(1<<v for v in vs)
def members(m):
 while m:
  bit=m&-m;yield bit.bit_length()-1;m^=bit
@cache
def fullbasis(m):
 vals=set(members(m));bs=basis(vals);assert span(bs)==vals
 return tuple(bs)
@cache
def smallbasis(m):return tuple(basis({sum(dot(c,q)<<i for i,q in enumerate(Q))for c in members(m)}))
def outer(a,c):return sum((c if a>>i&1 else 0)<<(7*i)for i in range(7))

def geometry(G,pc):
 lookup={tuple(r['points']):r for r in pc};points=[]
 for v in range(1,16):
  x=app(W,v);r=len(span(G.rows(x))).bit_length()-1;flag=not any(G.mul(G.mat(x),G.mat(x)))
  points.append({'local':v,'physical':x,'rank':r,'FLAG':flag})
 assert [r['local']for r in points if r['FLAG']]==[1,2,7]
 planes=[]
 for pts in sorted({tuple(sorted((a,b,a^b)))for a,b in combinations(range(1,16),2)}):
  rec=lookup[tuple(sorted(app(W,v)for v in pts))]
  planes.append({'local_points':list(pts),'physical_points':rec['points'],'floor':rec['rank'],'witness':rec['witness'],
                 'zero_covectors':[q for q in range(1,16)if all(not dot(q,v)for v in pts)]})
 return points,planes
def compositions(n,k):
 if k==1:yield(n,);return
 for a in range(n+1):
  for bs in compositions(n-a,k-1):yield(a,)+bs
def count_cover(data,points,planes):
 chosen=[[3,8,11],[3,12,15],[5,10,15],[5,11,14],[6,9,15],[6,11,13],[3,5,6]]
 rows=[next(r for r in planes if r['local_points']==p)for p in chosen]
 assert all(r['floor']>=10 for r in rows)
 zeros=[r['zero_covectors']for r in rows]
 assert [sum(q in z for z in zeros[:6])for q in range(1,16)]==[int(bool(q&4))+2*int(q in[7,15,3,9,10])for q in range(1,16)]
 assert all(any(q in z for z in zeros)for q in[4,5,6,12,13,14,8])
 # An independently ordered set cover: bounded special tuple, odd tuple,
 # then n8 and n1,n2, with n11 forced by the total. No canonical byte order.
 complete=set()
 for sv in product(range(3),repeat=5):
  if sum(sv)>2:continue
  for ov in product(range(3),repeat=6):
   nn=[0]*16
   for q,n in zip([7,15,3,9,10],sv):nn[q]=n
   for q,n in zip([4,5,6,12,13,14],ov):nn[q]=n
   if sum(nn[q]for q in range(1,16)if q&4)not in(7,8):continue
   rem=12-sum(nn)
   for n8 in range(min(2,rem)+1):
    for n1 in range(rem-n8+1):
     for n2 in range(rem-n8-n1+1):
      nn[1],nn[2],nn[8],nn[11]=n1,n2,n8,rem-n8-n1-n2
      complete.add(tuple(nn[1:]))
 assert len(complete)==137073
 cert=data['count_cover_bytes_hex'];assert len(cert)==2*137073
 ordered=set();surv=[];hist=Counter();at=0
 for m in range(3):
  for sv in compositions(m,5):
   for ov in product(range(3),repeat=6):
    nn=[0]*16
    for q,n in zip([7,15,3,9,10],sv):nn[q]=n
    for q,n in zip([4,5,6,12,13,14],ov):nn[q]=n
    k=sum(nn[q]for q in range(1,16)if q&4);rem=12-sum(nn)
    if k not in(7,8)or rem<0:continue
    for ev in compositions(rem,4):
     if ev[2]>2:continue
     for q,n in zip([1,2,8,11],ev):nn[q]=n
     key=tuple(nn[1:]);assert key not in ordered;ordered.add(key)
     ws={v:sum(n*dot(q,v)for q,n in enumerate(nn))for v in range(1,16)}
     z=int(cert[2*at:2*at+2],16);at+=1
     if 1<=z<=15:assert ws[z]<points[z-1]['rank'];kind='POINT'
     elif 16<=z<51:
      p=planes[z-16];assert 12-sum(nn[q]for q in p['zero_covectors'])<p['floor'];kind='PENCIL'
     elif 64<=z<67:assert ws[[1,2,7][z-64]]==5;kind='FLAG5'
     else:
      assert z==255 and all(ws[r['local']]>=r['rank']for r in points)
      assert all(12-sum(nn[q]for q in p['zero_covectors'])>=p['floor']for p in planes)
      assert all(ws[v]!=5 for v in[1,2,7]);surv.append(list(key));kind='CANDIDATE'
     hist[str((k,kind))]+=1
 assert at==137073 and ordered==complete and dict(hist)==data['count_histogram']
 assert sorted(surv)==data['all96_candidates'] and len(surv)==96
 return sorted(surv)

def symmetry(G,data,codes):
 frame=next(r for r in json.loads((P/'rank4_tight_frames18/frames.json').read_text())['cases']if r['x']==64)
 ims=data['actual_stabilizers'];assert ims==frame['stabilizers']and len(ims)==12
 allmaps={tuple(m)for m in ims}|{tuple(r['images'])for r in frame['point_transport_witnesses']}
 for im in allmaps:
  assert len(span(im))==256
  assert all(G.tr(im[i],im[j],im[k])==G.tr(1<<i,1<<j,1<<k)for i,j,k in product(range(8),repeat=3))
 assert {r['point']for r in frame['point_transport_witnesses']}=={x for x in range(1,256)if G.mul(G.mat(x),G.mat(x))==G.mat(x)}
 for r in frame['point_transport_witnesses']:assert app(r['images'],64)==r['point']
 imset={tuple(im)for im in ims}
 for a,b in product(ims,repeat=2):assert tuple(app(a,v)for v in b)in imset
 acts=[]
 for im in ims:
  assert app(im,64)==64 and {app(im,w)for w in span(W)}==span(W)
  act=[sum(dot(app(W,q),app(im,w))<<i for i,w in enumerate(W))for q in range(16)]
  assert sorted(act)==list(range(16));acts.append(act)
 assert acts==data['W_covector_actions']
 transports=data['all96_whole_term_transports'];assert len(transports)==96 and [r['counts']for r in transports]==codes
 reps=set();orbitsets={}
 for r in transports:
  ns=r['counts'];images=[]
  for act in acts:
   out=[0]*16
   for q,n in enumerate(ns,1):out[act[q]]+=n
   assert out[0]==0;images.append(out[1:])
  rep=min(images);assert r['representative_counts']==rep and images[r['stabilizer_index']]==rep
  source=[q for q,n in enumerate(ns,1)for _ in range(n)];target=[q for q,n in enumerate(rep,1)for _ in range(n)];pm=r['whole_term_permutation']
  assert sorted(pm)==list(range(12))and [acts[r['stabilizer_index']][source[j]]for j in pm]==target
  key=tuple(rep);reps.add(key);orbitsets.setdefault(key,set()).add(tuple(ns))
 assert sorted(reps)==[tuple(r)for r in data['all14_representative_counts']]and len(reps)==14
 assert set().union(*orbitsets.values())=={tuple(c)for c in codes}
 return len(allmaps)

def main():
 started=time.monotonic();assert sha(HERE/'data.json')==DPIN and sha(HERE/'verify.py')==SPIN
 assert sha(GP)==GPIN and sha(MP)==MPIN and sha(PAIR)==PAIRPIN
 G=module('independent_actual_SEM78',GP);M=module('independent_affine_boolean',MP)
 d=json.loads((HERE/'data.json').read_text());assert d['verifier_sha256']==SPIN
 for name,pin in d['dependencies'].items():assert sha(ROOT/name)==pin
 pc=json.loads((P/'pencil_capacity18/data.json').read_text())['pencils'];directions=json.loads((P/'minimal_restriction_live18/data.json').read_text())['directions']
 points,planes=geometry(G,pc);codes=count_cover(d,points,planes);mapcount=symmetry(G,d,codes)
 assert [c['counts']for c in d['cases']]==d['all14_representative_counts']and len(d['cases'])==14
 cuts=[{'kind':'PENCIL','basis':r['points'][:2],'lower':r['rank'],'witness':r['witness']}for r in pc if r['rank']>6]
 ann={};rad={}
 for r in directions:
  y=r['x'];rr=G.radical(y);assert span(r['radical_basis'])==rr;rad[y]=rr
  ann[y]=mask(c for c in range(256)if all(not dot(c,w)for w in rr))
  if r['type']in('flag','semisimple_rank_four'):
   assert G.rank(G.rows(y))==4
   assert (not any(G.mul(G.mat(y),G.mat(y))))==(r['type']=='flag')
   cuts.append({'kind':'RADICAL','basis':r['radical_basis'],'lower':14 if r['type']=='flag' else 13 if y==64 else 12,'direction':y})
 assert cuts==d['cut_sources']and len(cuts)==10816
 @cache
 def cut_ann(i):return mask(c for c in range(256)if all(not dot(c,v)for v in cuts[i]['basis']))
 stats=Counter()
 def capacity(first,ds,cert,flags=None):
  assert cert is not None
  for m in ds:
   assert m&1 and m>>256==0;fullbasis(m)
  kind=cert['kind'];stats['capacity_'+kind]+=1
  if kind=='ZERO_FACTOR':assert ds[cert['slot']]==1
  elif kind=='IDENTICAL_FIRST_GROUP_RANK':
   t=cert['slot'];group=[i for i,q in enumerate(first)if q==first[t]]
   assert all(ds[i]==ds[t]for i in group)and len(fullbasis(ds[t]))<len(group)
  elif kind=='GLOBAL_LIVE':
   i=cert['cut_index'];assert 0<=i<len(cuts);live=sum(bool(m&~cut_ann(i))for m in ds)
   assert live==cert['maximum_inside']and live+6<cuts[i]['lower']
  else:
   assert kind=='LINE_ACTIVITY'and flags is not None;r=flags[cert['position']]
   assert sum(bool(ds[t]&~ann[r['physical']])for t,q in enumerate(first)if dot(q,r['local']))<r['weight']-4
 def generators(first,aa,cc):
  labels=[];gs=[]
  for t,q in enumerate(first):
   for a,c in product(smallbasis(aa[t]),smallbasis(cc[t])):
    mm=outer(a,c);labels.append((t,mm));gs.append(sum(mm<<(49*i)for i in range(4)if q>>i&1))
  return labels,gs
 target=sum(G.tr(w,a,c)<<(49*k+7*i+j)for k,w in enumerate(W)for i,a in enumerate(Q)for j,c in enumerate(Q))
 def leaf(first,aa,cc,rec):
  labels,gs=generators(first,aa,cc)
  if rec['kind']=='LINEAR':
   h=rec['separator196'];assert 0<h<1<<196 and dot(h,target)
   assert all(not dot(h,g)for g in gs);stats['separator_generator_checks']+=len(gs);stats['LINEAR']+=1
  else:
   assert rec['kind']=='MINOR'and rec['rounds']
   for rd in rec['rounds']:
    for eq in rd['linear_consequences']:assert 0<eq['minor_mask']<1<<5292
   M.minor_proof(labels,gs,target,rec);stats['MINOR']+=1
 def options(y):
  wb=basis(rad[y]);xx=next(v for v in range(16)if app(wb,v)==64)
  opts=[]
  for e in range(1,16):
   if dot(e,xx):continue
   allowed=mask(c for c in range(256)if sum(dot(c,w)<<j for j,w in enumerate(wb))in(0,e))
   opts.append((e,allowed))
  assert len(opts)==7;return opts
 init=mask(c for c in range(256)if not dot(c,64));orientation_count=0
 for case in d['cases']:
  first=[q for q,n in enumerate(case['counts'],1)for _ in range(n)];assert first==case['first']and len(first)==12
  weights={v:sum(dot(q,v)for q in first)for v in range(1,16)}
  tight=[r for r in points if weights[r['local']]==r['rank']];near=[r for r in points if weights[r['local']]==r['rank']+1]
  flags=[dict(r,weight=weights[r['local']])for r in points if r['FLAG']and weights[r['local']]in(6,7)]
  assert case['near']==[r['local']for r in near]
  assert [r['near_choice']for r in case['orientations']]==list(range(1<<len(near)))
  for rec in case['orientations']:
   orientation_count+=1;ch=rec['near_choice'];ds=[[init]*12 for _ in range(2)]
   for r in tight:
    for t,q in enumerate(first):
     if dot(q,r['local']):
      for mode in range(2):ds[mode][t]&=ann[r['physical']]
   for j,r in enumerate(near):
    mode=0 if ch>>j&1 else 1
    for t,q in enumerate(first):
     if dot(q,r['local']):ds[mode][t]&=ann[r['physical']]
   assert ds==rec['base_domains'];stats['base_full_domains']+=24
   for m in ds:
    for v in m:fullbasis(v)
   kind=rec['kind'];stats['orientation_'+kind]+=1
   if kind=='CAPACITY':capacity(first,ds[rec['mode']],rec['certificate']);continue
   if kind=='LINEAR':leaf(first,*ds,rec);continue
   assert kind=='LINES'and flags==rec['flags']and len(rec['modes'])==2
   opts=[options(r['physical'])+([(0,(1<<256)-1)]if r['weight']==7 else[])for r in flags]
   tables=[];survivors=[]
   for mode,records in enumerate(rec['modes']):
    choices=list(product(*opts));assert len(records)==len(choices)
    tab=[];live=[]
    for i,(row,choice)in enumerate(zip(records,choices)):
     assert row['lines']==[e for e,m in choice];allowed=ds[mode][:]
     for r,(e,m)in zip(flags,choice):
      for t,q in enumerate(first):
       if dot(q,r['local']):allowed[t]&=m
     assert allowed==row['domains'];stats['line_full_domains']+=12
     for m in allowed:fullbasis(m)
     if row['certificate']is None:live.append(i)
     else:capacity(first,allowed,row['certificate'],flags)
     tab.append(allowed)
    tables.append(tab);survivors.append(live)
   expected={(i,j)for i,j in product(*survivors)if all(rec['modes'][0][i]['lines'][k]or rec['modes'][1][j]['lines'][k]for k,r in enumerate(flags)if r['weight']==7)}
   assert len(rec['leaves'])==len(expected)and {tuple(r['modes'])for r in rec['leaves']}==expected
   for row in rec['leaves']:
    i,j=row['modes'];leaf(first,tables[0][i],tables[1][j],row['leaf'])
 assert orientation_count==276 and stats['orientation_CAPACITY']==252 and stats['orientation_LINEAR']==9 and stats['orientation_LINES']==15
 assert stats['MINOR']==70 and stats['LINEAR']==325
 report={'status':'INDEPENDENT_SEM12_POINT_SEVEN_EIGHT_COMPLETE_COVER_PASS','data_sha256':DPIN,'primary_source_sha256':SPIN,
  'audit_sha256':sha(Path(__file__)),'actual_helper_sha256':GPIN,'independent_boolean_helper_sha256':MPIN,
  'extra_radical_pair_dependency_sha256':PAIRPIN,'fresh_parameter_tuples_as_SET':137073,'surviving_first_codes':96,
  'actual_orbits':14,'distinct_actual_maps_checked':mapcount,'actual_map_coefficients':512*mapcount,'cut_sources':10816,
  'all_near_orientations':276,**dict(stats),
  'minor_replay':{k:v for k,v in M.COUNTS.items()if k not in('capacity_line_failures','domain_sets','separator_pairings')},
  'full_covectors_and_affine_preimages_retained':True,'projected_zeros_and_repeated_columns_retained':True,
  'all_weight7_free_line_choices_retained':True,'separate_square_free_boolean_polynomial_representation':True,
  'analytic_noFLAG5_and_FLAG14_dependencies_explicit':True,'global_min6_used':False,'SEM7_active_line_cut_used':False,
  'solver_calls':0,'formal_pending':True,'global_rank19_claim':False,'seconds':time.monotonic()-started}
 (HERE/'independent_audit.json').write_text(json.dumps(report,indent=2)+'\n');print(json.dumps(report,indent=2))
if __name__=='__main__':main()
