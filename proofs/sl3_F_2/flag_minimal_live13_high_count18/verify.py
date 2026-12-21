"""Replay four existing pencil witnesses and exact binary covector incidence."""
from pathlib import Path
import ast,re,json,hashlib,time,itertools,importlib.util
P=Path(__file__).resolve().parent;ROOT=P.parents[2];B=P.parent
sha=lambda p:hashlib.sha256(p.read_bytes()).hexdigest()
def span(xs):
 s={0}
 for x in xs:s|={y^x for y in list(s)}
 return s
def app(H,x):
 y=0
 for i,h in enumerate(H):
  if x>>i&1:y^=h
 return y
def dot(a,b):return (a&b).bit_count()%2
def main():
 st=time.monotonic();D=json.loads((P/'data.json').read_text())
 for d in D['dependencies'].values():assert sha(ROOT/d['path'])==d['sha256']
 AP=ROOT/'lean/Sl3RankComp/AutData.lean';A=ast.literal_eval(re.search(r'def autImgs\s*:\s*List \(List (?:Nat|ℕ)\)\s*:=\s*(\[.*\])',AP.read_text()).group(1));assert len(A)==336
 OP=ROOT/'lean/Sl3RankComp/PencilData.lean';O=ast.literal_eval(re.search(r'def pencilOrbits\s*:\s*List \(Nat × Nat × Nat × Nat\)\s*:=\s*(\[.*\])',OP.read_text()).group(1));assert len(O)==70
 PD=json.loads((B/'pencil_capacity18/data.json').read_text());assert sha(OP)==PD['source_sha256']['lean/Sl3RankComp/PencilData.lean'];by={tuple(r['points']):r for r in PD['pencils']};W=D['W_basis'];assert W==[1,2,32,64]
 rows=D['canonical_four_pencils'];assert len(rows)==4
 for r in rows:
  assert by[tuple(r['points'])]=={k:r[k] for k in ('points','rank','witness')} and r['rank']==10
  assert r['points']==[app(W,v) for v in r['local_points']]
  zs=[q for q in range(1,16) if all(not dot(q,v) for v in r['local_points'])];assert zs==r['zero_covectors'] and [q for q in zs if q&1]==r['odd_zero_covectors']
 inc=[sum(q in r['zero_covectors'] for r in rows) for q in range(1,16)];assert inc==D['zero_incidence_for_covectors1to15']==[1 if q&1 else 2 if q in (6,14) else 0 for q in range(1,16)];assert sorted(q for r in rows for q in r['odd_zero_covectors'])==list(range(1,16,2))
 GP=B/'cross_mode_rank4_18/verify.py';sp=importlib.util.spec_from_file_location('actual',GP);G=importlib.util.module_from_spec(sp);sp.loader.exec_module(G);flags=json.loads((B/'flag_near5_live_profile18/data.json').read_text())['flag_records'];trans=D['all_FLAG_transports'];assert [r['x'] for r in trans]==[r['x'] for r in flags];checks=0
 for r,f in zip(trans,flags):
  H=r['basis_images'];assert H==A[r['automorphism_index']] and app(H,1)==r['x'];WB=[app(H,w) for w in W];assert WB==r['radical_coordinate_basis'] and span(WB)==span(f['radical_basis'])
  x=r['x'];M=[sum(sum((x>>i&1)*G.T[i][j][k] for i in range(8))%2<<k for k in range(8)) for j in range(8)];actual={y for y in range(256) if all(not dot(v,y) for v in M)};assert actual==span(WB) and len(actual)==16
  for old,p in zip(rows,r['four_pencils']):
   assert sorted(app(H,z) for z in old['points'])==p['points'] and by[tuple(p['points'])]==p and p['rank']==10
   oi,ai=divmod(p['witness'],336);assert O[oi][2]==10;ps=sorted([app(A[ai],O[oi][0]),app(A[ai],O[oi][1]),app(A[ai],O[oi][0]^O[oi][1])]);assert ps==p['points'];checks+=1
 assert len(trans)==21 and checks==84
 report={'status':'FLAG_MINIMAL_LIVE13_POINT_BOUND12_PASS','data_sha256':sha(P/'data.json'),'source_sha256':sha(P/'verify.py'),'canonical_pencils':4,'covector_incidence_cases':15,'FLAG_transports':21,'existing_rank10_witness_replays':checks,'point13_excluded':True,'point10_11_12_not_excluded':True,'near5_not_required':True,'full_term_limit_not_required':True,'global_rank19_claim':False,'formal_pending':True,'seconds':time.monotonic()-st};(P/'verification.json').write_text(json.dumps(report,indent=2)+'\n');print(json.dumps(report,indent=2))
if __name__=='__main__':main()
