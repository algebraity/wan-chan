"""Complete125 profile cover and two-coefficient linear obstruction; no solver."""
from pathlib import Path
from itertools import product
from collections import Counter
import importlib.util,json,hashlib,time
from functools import lru_cache
HERE=Path(__file__).resolve().parent;ROOT=next(p for p in HERE.parents if (p/'lean/Sl3RankComp/PencilData.lean').is_file());P=ROOT/'proofs/sl3_F_2'
s=importlib.util.spec_from_file_location('actual',P/'cross_mode_rank4_18/verify.py');G=importlib.util.module_from_spec(s);s.loader.exec_module(G)
W=[1,4,64,128];Q=[1,2,4,8,16,32,128]
def sha(p):return hashlib.sha256(p.read_bytes()).hexdigest()
def dot(a,b):return (a&b).bit_count()&1
def app(bs,x):
 out=0
 for i,b in enumerate(bs):
  if x>>i&1:out^=b
 return out

def span(bs):
 out={0}
 for b in bs:out|={x^b for x in tuple(out)}
 return out

def basis(vs):
 bs=[];S={0}
 for v in sorted(vs):
  if v not in S:bs.append(v);S|={x^v for x in tuple(S)}
 return bs

def tau(a,b,c):
 a,b,c=map(G.actual,(a,b,c));return G.tr(G.mul(G.mul(a,b)^G.mul(b,a),c))
@lru_cache(None)
def rows(x):return [sum(tau(x,1<<i,1<<j)<<j for j in range(8)) for i in range(8)]
@lru_cache(None)
def rad(x):return {v for v in range(256) if all(not dot(v,r) for r in rows(x))}
def deps():
 names=['cross_mode_rank4_18/verify.py','minimal_restriction_live18/data.json','semisimple_three_FLAG_tight_supports18/data.json','semisimple_three_FLAG_tight_supports18/verify.py','rank4_tight_frames18/frames.json','pencil_capacity18/data.json']
 return {**{str((P/n).relative_to(ROOT)):sha(P/n) for n in names},'lean/Sl3RankComp/PencilData.lean':sha(ROOT/'lean/Sl3RankComp/PencilData.lean'),'code/search/packets/pencil_ranks.json':sha(ROOT/'code/search/packets/pencil_ranks.json')}
def geometry():
 ps=[]
 for v in range(1,16):
  x=app(W,v);rank=len(span(rows(x))).bit_length()-1;ps.append({'local':v,'physical':x,'rank':rank,'FLAG':G.mul(G.actual(x),G.actual(x))==0})
 pp=json.loads((P/'pencil_capacity18/data.json').read_text());lookup={tuple(r['points']):r for r in pp['pencils']};planes=[]
 for a in range(1,16):
  for b in range(a+1,16):
   if a^b<=b:continue
   rr=lookup[tuple(sorted(app(W,v) for v in [a,b,a^b]))];planes.append({'local_points':[a,b,a^b],'physical_points':rr['points'],'floor':rr['rank'],'witness':rr['witness'],'zero_covectors':[q for q in range(1,16) if not dot(q,a) and not dot(q,b)]})
 return {'point_floors':ps,'planes':planes}
def cover(geo):
 out=[]
 for a,b,c in product(range(5),repeat=3):
  ns={4:a,12:4-a,5:b,13:4-b,6:c,14:4-c};f=[q for q,n in sorted(ns.items()) for _ in range(n)];w={v:sum(dot(q,v) for q in f) for v in range(1,16)};r={'splits':[a,b,c],'first':f}
  bad=next((p for p in geo['point_floors'] if w[p['local']]<p['rank']),None)
  if bad:r['exclusion']={'kind':'POINT','input':bad['local'],'weight':w[bad['local']],'lower':bad['rank']}
  else:
   bad=next((p for p in geo['planes'] if 12-sum(ns.get(q,0) for q in p['zero_covectors'])<p['floor']),None)
   if bad:r['exclusion']={'kind':'PENCIL','points':bad['local_points'],'live':12-sum(ns.get(q,0) for q in bad['zero_covectors']),'lower':bad['floor'],'witness':bad['witness']}
  out.append(r)
 return out

def surviving_core(first,geo):
 tight=[r for r in geo['point_floors'] if sum(dot(q,r['local']) for q in first)==r['rank']];ds=[];fullsets=[]
 for q in first:
  kk=[64]+[z for r in tight if dot(q,r['local']) for z in rad(r['physical'])];full={c for c in range(256) if all(not dot(c,z) for z in kk)};fullsets.append(sorted(full));ds.append(basis({sum(dot(c,z)<<j for j,z in enumerate(Q)) for c in full}))
 T=sum(tau(w,a,b)<<(49*k+7*i+j) for k,w in enumerate(W) for i,a in enumerate(Q) for j,b in enumerate(Q));h=(1<<(49*3+7*4+1))|(1<<(49*3+7*5+3));gs=[]
 for q,bs in zip(first,ds):
  for a,c in product(bs,repeat=2):
   m=sum((a>>i&1)*(c>>j&1)<<(7*i+j) for i,j in product(range(7),repeat=2));gs.append(sum(m<<(49*k) for k in range(4) if q>>k&1))
 assert dot(h,T) and len(gs)==108 and all(not dot(h,g) for g in gs)
 assert tau(128,16,2)==1 and tau(128,32,8)==0
 return {'first':first,'tight_local_inputs':[r['local'] for r in tight],'opposite_input_basis':Q,'full_allowed_covectors8':fullsets,'domain_bases7':ds,'actual_target196':T,'separator196':h,'generator_count':len(gs),'actual_two_coefficients':[1,0]}
def normalization():
 frame=json.loads((P/'rank4_tight_frames18/frames.json').read_text());return next(r for r in frame['cases'] if r['x']==64)['point_transport_witnesses']
def check_maps(records):
 sup=json.loads((P/'semisimple_three_FLAG_tight_supports18/data.json').read_text());look={r['sem_input']:r for r in sup['all28_SEM_records']};assert [r['point'] for r in records]==sorted(look);cells=0
 for r in records:
  imgs=r['images'];x=r['point'];assert len(span(imgs))==256 and app(imgs,64)==x;assert {app(imgs,w) for w in span(W)}==rad(x);assert sorted(app(imgs,y) for y in [1,4,69])==look[x]['FLAG_inputs']
  for i,j,k in product(range(8),repeat=3):assert tau(imgs[i],imgs[j],imgs[k])==G.T[i][j][k];cells+=1
 return cells

def main():
 st=time.monotonic();d=json.loads((HERE/'data.json').read_text());assert d['dependencies']==deps() and d['verifier_sha256']==sha(HERE/'verify.py');assert d['canonical_SEM_input']==64 and d['W_basis']==W;geo=geometry();assert geo==d['geometry'];cc=cover(geo);assert cc==d['all125_profiles'] and len(cc)==125;hist=Counter(r.get('exclusion',{}).get('kind','SURVIVE') for r in cc);assert hist=={'POINT':118,'PENCIL':6,'SURVIVE':1};f=next(r['first'] for r in cc if 'exclusion' not in r);core=surviving_core(f,geo);assert core==d['surviving_linear_obstruction'];norm=normalization();assert norm==d['all28_actual_normalizations'];cells=check_maps(norm)
 out={'status':'SEM12_THREE_FLAG4_OBSTRUCTION_PASS','scope':'Only selectedSEMlive12 plusallthreeFLAGweights4inthesameSEMradical; no fullSEM12/globalrankclaim','data_sha256':sha(HERE/'data.json'),'verifier_sha256':sha(HERE/'verify.py'),'profile_cover':125,'point_failures':118,'pencil_failures':6,'linear_obstruction_generators':108,'separator_terms':2,'all28_actual_aut_cells':cells,'global_minimum_six_assumed':False,'noFLAG5_premise_needed_for_core':False,'solver_calls':0,'formal_pending':True,'seconds':time.monotonic()-st};(HERE/'verification.json').write_text(json.dumps(out,indent=2)+'\n');print(json.dumps(out,indent=2))
if __name__=='__main__':main()
