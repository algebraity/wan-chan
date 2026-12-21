"""Agent4 independent direct regular geometry and support arithmetic review."""
from pathlib import Path
from itertools import product
import importlib.util,json,hashlib,time
P=Path(__file__).resolve().parent
DATA='ef958372f5c7c78f8abb2e3ee78687cf3d4da003c669570087acd60b621a21c9'
SOURCE='7ab057ac7b50fea029ade78fc1ea932c9d854659485ae51b357b3aad25326d8a'
def sha(p):return hashlib.sha256(p.read_bytes()).hexdigest()
gp=P.parent/'rank4_segre_geometry_F2/verify.py'
s=importlib.util.spec_from_file_location('own_actual',gp);G=importlib.util.module_from_spec(s);s.loader.exec_module(G)
def xor(xs):
 r=0
 for x in xs:r^=x
 return r
def app(b,x):return xor(v for i,v in enumerate(b) if x>>i&1)
def dot(a,b):return (a&b).bit_count()%2
def rows(p):return [sum(G.tau(G.matrix(p),G.matrix(1<<i),G.matrix(1<<j))<<j for j in range(8)) for i in range(8)]
def main():
 st=time.monotonic();assert sha(P/'data.json')==DATA and sha(P/'verify.py')==SOURCE
 assert sha(gp)=='452a627e44b705946038d8876c4fad843a0cc03eff8893b9068c86600de18053'
 d=json.loads((P/'data.json').read_text())
 for name,pins in d['dependencies'].items():assert pins=={'data_sha256':sha(P.parent/name/'data.json'),'source_sha256':sha(P.parent/name/'verify.py')}
 records=d['all21_geometry'];flags={x for x in range(1,256) if G.mul(G.matrix(x),G.matrix(x))==[[0]*3 for _ in range(3)]}
 assert len(records)==21 and {r['x'] for r in records}==flags
 cells=0
 for r in records:
  x=r['x'];M=rows(x);W={v for v in range(256) if all(not dot(v,m) for m in M)}
  assert len(G.span(M))==16 and G.span(r['W_basis'])==W;cells+=64
  actualpairs={tuple(sorted((u,u^x))) for u in W-{0,x} if len(G.span(rows(u)))==64 and len(G.span(rows(u^x)))==64}
  assert len(actualpairs)==1 and tuple(sorted(r['regular_inputs']))==next(iter(actualpairs))
  y,z=r['regular_inputs'];assert y^z==x
  rad=G.span([x,y]);assert len(rad)==4 and G.span(r['common_regular_radical_basis'])==rad
  for v in (y,z):
   N=rows(v);assert G.span([u for u in range(256) if all(not dot(u,m) for m in N)])==rad;cells+=64
 # Scope check: strict REG floors follow for k>=8 directly from I5, not R9.
 direct={(r['middle'],r['I_eval']):r for r in d['local_strict_REG_support_cases']}
 assert len(direct)==len(d['local_strict_REG_support_cases'])==12 and set(direct)==set(product(range(8,14),range(2)))
 for (k,bit),r in direct.items():
  assert r['R_size']==13-k<6 and r['tight_rank']==6
  assert r['contradiction']==('DEPENDENT_FIVE_FRAME' if bit else 'SIX_ACTIVE_IN_TOO_SMALL_R')
 near={(a,b) for a,b in product(range(6,8),repeat=2) if a+b<=13};assert near=={(6,6),(6,7),(7,6)}
 assert {tuple(p) for p in d['near_rank6_factor_rank_cases']}==near
 assert d['noREG7_support_bounds']['inside_upper']==13-7==6<7==d['noREG7_support_bounds']['strict_inside_lower']
 scalar=d['noREG6_four_scalar_cases'];assert len(scalar)==4
 assert {(r['A_I_evals_yz'][0],r['C_I_evals_yz'][0]) for r in scalar}==set(product(range(2),repeat=2))
 for r in scalar:
  a,c=r['A_I_evals_yz'],r['C_I_evals_yz'];assert a[1]==a[0]^1 and c[1]==c[0]^1
  assert r['A_S_evals_yz']==r['C_S_evals_yz']==[0,0] and r['A_T_evals_yz']==r['C_T_evals_yz']==[1,1]
  v=next(i for i in range(2) if not a[i]);assert v==r['chosen_regular_index']
  assert r['A_full_yz_weights']==[7+5*t for t in a] and r['C_full_yz_weights']==[7+5*t for t in c]
  assert r['A_full_yz_weights'][v]==7 and r['C_on_active_chosen_input']==1 and r['forced_B_T_x']==0
  assert r['B_x_upper']==6 and all(sum(mask>>i&1 for i in range(6))<=6<k for mask,k in product(range(64),range(8,14)))
 # No k>=11 can coexist with both regular weights>=8 and thirteen plane-live.
 assert not[(k,a,b) for k,a,b in product(range(11,14),range(8,19),range(8,19)) if k+a+b<=26]
 exact=[(k,a,b) for k,a,b in product(range(10,14),range(8,19),range(8,19)) if k+a+b<=26]
 assert exact==[(10,8,8)]==[tuple(d['final_count']['only_triple'])]
 possibilities=[]
 for n10,n01,n11 in product(range(14),repeat=3):
  n00=13-n10-n01-n11
  if n00>=0 and (n10+n11,n01+n11,n10+n01)==(10,8,8):possibilities.append([n00,n10,n01,n11])
 assert possibilities==[[0,5,3,5]]==[d['final_count']['selected_P_multiplicities_00_10_01_11']]
 assert not d['new_upper10_uses_old_lower10'] and d['exact10_composition_uses_reviewed_lower10']
 out={'status':'INDEPENDENT_DIRECT_UPPER10_AND_EXACT10_REG88_PASS','data_sha256':DATA,'primary_source_sha256':SOURCE,'audit_sha256':sha(Path(__file__)),
 'actual_FLAG_geometries':21,'actual_contraction_entries':cells,'direct_REG_strict_support_cases':12,'complete_commonline_cases':4,
 'upper10_uses_R9_or_old_lower10':False,'upper10_uses_four_pencil_or_code_enumeration':False,'upper10_uses_global_strict_theorem':False,
 'exact10_uses_reviewed_lower10':True,'final_triple':[10,8,8],'selected_plane_counts':[0,5,3,5],
 'solver_calls':0,'formal_pending':True,'global_rank19_claim':False,'seconds':time.monotonic()-st}
 (P/'independent_audit.json').write_text(json.dumps(out,indent=2)+'\n');print(json.dumps(out,indent=2))
if __name__=='__main__':main()
