"""Exact certificate verification for code/actual tensor weight-six covers."""
from pathlib import Path
import ast,collections,hashlib,importlib.util,json
HERE=Path(__file__).resolve().parent;ROOT=HERE.parents[2]
CODES=ROOT/'proofs/sl3_F_2/triangle_free_min6_equivalence18/data.json'
AUT=ROOT/'lean/Sl3RankComp/AutData.lean'
def sha(p):return hashlib.sha256(p.read_bytes()).hexdigest()
def app(I,x):
 z=0
 for i,b in enumerate(I):
  if x>>i&1:z^=b
 return z
def main():
 D=json.loads(CODES.read_text())['canonical_codes'];J=json.loads((HERE/'data.json').read_text())
 assert J['source_sha256'][str(CODES.relative_to(ROOT))]==sha(CODES)
 for ci,cover in enumerate(J['code_covers']):
  G=D[ci]['generator_rows'];low={x for x in range(1,256) if app(G,x).bit_count()==6}
  assert {w['source'] for w in cover['low6_input_maps']}==low
  assert cover['representatives']==([1,6] if ci==0 else [1,4])
  for w in cover['low6_input_maps']:
   P=w['coordinate_permutation'];H=w['input_linear_images']
   assert sorted(P)==list(range(18)) and len({app(H,z) for z in range(256)})==256
   perm=lambda z:sum((z>>j&1)<<P[j] for j in range(18))
   assert all(perm(app(G,z))==app(G,app(H,z)) for z in range(256))
   assert app(H,w['source'])==w['representative'] in cover['representatives']
 p=ROOT/'proofs/sl3_F_2/cross_mode_rank4_18/verify.py';s=importlib.util.spec_from_file_location('PhysicalMatrix',p);Q=importlib.util.module_from_spec(s);s.loader.exec_module(Q)
 line=next(x for x in AUT.read_text().splitlines() if x.startswith('def autImgs '));auts=ast.literal_eval(line.split(':=',1)[1])
 special={x for r in json.loads((ROOT/'proofs/sl3_F_2/regular_plane_extension13_query/input.json').read_text())['plane_transports'] for x in r['plane']}
 physical=[]
 for x in range(1,256):
  M=[sum((sum(Q.T[i][j][k]*(x>>i&1) for i in range(8))%2)<<k for k in range(8)) for j in range(8)]
  if Q.rank(M)!=6 or x in special:continue
  found=None
  for r in (5,6,25):
   for ai,I in enumerate(auts):
    if app(I,r)==x:found=(r,ai,I);break
   if found:break
  assert found
  r,ai,I=found;ii=next(j for j,K in enumerate(auts) if all(app(K,app(I,1<<i))==1<<i for i in range(8)))
  assert all(Q.tr(Q.mul(Q.mul(Q.actual(I[i]),Q.actual(I[j]))^Q.mul(Q.actual(I[j]),Q.actual(I[i])),Q.actual(I[k])))==Q.T[i][j][k] for i in range(8) for j in range(8) for k in range(8))
  physical.append({'physical_input':x,'representative':r,'aut_index':ai,'inverse_aut_index':ii,'images':I})
 assert physical==J['physical_covers'] and len(physical)==182
 assert collections.Counter(w['representative'] for w in physical)=={5:84,6:42,25:56}
 assert J['cases']==[{'case_index':k,'code_index':ci,'code_input':v,'physical_input':x} for k,(ci,v,x) in enumerate((ci,v,x) for ci,c in enumerate(J['code_covers']) for v in c['representatives'] for x in (5,6,25))]
 out={'status':'ALL_CODE_AND_PHYSICAL_WEIGHT6_SYMMETRY_MAPS_VERIFIED','code_point_maps':39,'all_codeword_identities':39*256,'physical_point_maps':182,'actual_tensor_cells':182*512,'conditional_split_cases':12,'data_sha256':sha(HERE/'data.json'),'verifier_sha256':sha(Path(__file__)),'formal_coverage_pending':True,'new_global_rank_bound':False}
 (HERE/'verification.json').write_text(json.dumps(out,indent=2)+'\n');print(json.dumps(out,indent=2))
if __name__=='__main__':main()
