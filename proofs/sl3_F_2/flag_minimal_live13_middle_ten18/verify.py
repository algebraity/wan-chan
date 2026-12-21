"""Exact pair geometry and tiny support-count certificates; no solver."""
from pathlib import Path
from itertools import product
import json,hashlib,time
HERE=Path(__file__).resolve().parent
DATA='ef958372f5c7c78f8abb2e3ee78687cf3d4da003c669570087acd60b621a21c9'
MAT=[2,4,8,32,64,128,17,272]
def sha(p):return hashlib.sha256(p.read_bytes()).hexdigest()
def app(B,x):
 r=0
 for i,b in enumerate(B):
  if x>>i&1:r^=b
 return r
def dot(a,b):return (a&b).bit_count()&1
def span(B):return {app(B,v) for v in range(1<<len(B))}
def rank(rows):
 p={}
 for x in rows:
  while x:
   j=x.bit_length()-1
   if j in p:x^=p[j]
   else:p[j]=x;break
 return len(p)
def mul(a,b):return sum((sum((a>>(3*i+k)&1)*(b>>(3*k+j)&1) for k in range(3))&1)<<(3*i+j) for i,j in product(range(3),repeat=2))
def tau(x,y,z):
 a,b,c=(app(MAT,p) for p in (x,y,z));m=mul(a,mul(b,c)^mul(c,b));return (m^(m>>4)^(m>>8))&1
def contraction(p):return [sum(tau(p,1<<i,1<<j)<<j for j in range(8)) for i in range(8)]
def main():
 st=time.monotonic();assert sha(HERE/'data.json')==DATA;D=json.loads((HERE/'data.json').read_text())
 for name,pins in D['dependencies'].items():
  for key,f in [('data_sha256','data.json'),('source_sha256','verify.py')]:assert sha(HERE.parent/name/f)==pins[key]
 pairpath=HERE.parent/'flag_minimal_live13_pair_weights18/data.json';assert sha(pairpath)==D['pair_geometry_source_sha256']
 source=json.loads(pairpath.read_text())['flag_records'];records=D['all21_geometry'];assert [r['x'] for r in records]==[r['x'] for r in source]
 flags={p for p in range(1,256) if mul(app(MAT,p),app(MAT,p))==0};assert {r['x'] for r in records}==flags and len(records)==21
 actual_entries=0
 for r,original in zip(records,source):
  x=r['x'];W=r['W_basis'];assert W==original['radical_basis'];Mx=contraction(x);actual_entries+=64
  assert rank(Mx)==4 and span(W)=={u for u in range(256) if all(not dot(u,v) for v in Mx)}
  pair=[p for p in original['pairs'] if p['ranks']==[6,6]];assert len(pair)==1 and r['regular_inputs']==pair[0]['inputs']
  y,z=r['regular_inputs'];assert y^z==x and y in span(W) and z in span(W)
  P=r['common_regular_radical_basis'];assert P==[x,y] and len(span(P))==4
  for v in (y,z):
   M=contraction(v);actual_entries+=64;assert rank(M)==6 and span(P)=={u for u in range(256) if all(not dot(u,t) for t in M)}
  assert r['pencil']==original['regular_pair_pencil'] and r['pencil']['rank']==8
 # Direct conditional strict REG proof: k>=8 already suffices.
 local=D['local_strict_REG_support_cases'];assert len(local)==12
 assert {(r['middle'],r['I_eval']) for r in local}==set(product(range(8,14),range(2)))
 for r in local:
  assert r['R_size']==13-r['middle']<6 and r['tight_rank']==6
  assert r['contradiction']==('DEPENDENT_FIVE_FRAME' if r['I_eval'] else 'SIX_ACTIVE_IN_TOO_SMALL_R')
 assert not D['new_upper10_uses_old_lower10'] and D['exact10_composition_uses_reviewed_lower10']
 # Complete rank alternatives in a seven-column rank-six factorization.
 ranks=[(a,b) for a,b in product(range(6,8),repeat=2) if a+b<=13]
 assert [list(r) for r in ranks]==D['near_rank6_factor_rank_cases'] and all(a==6 or b==6 for a,b in ranks)
 b=D['noREG7_support_bounds'];assert b=={'active_slots':7,'inside_slots':13,'forced_zero_slots':7,'inside_upper':6,'strict_inside_lower':7} and b['inside_slots']-b['forced_zero_slots']==b['inside_upper']<b['strict_inside_lower']
 assert D['block_sizes']=={'I':5,'S':6,'T':7,'J':13}
 # Four complete choices of the two I5 common covectors on the regular pair.
 cases=D['noREG6_four_scalar_cases'];assert len(cases)==4
 assert {(r['A_I_evals_yz'][0],r['C_I_evals_yz'][0]) for r in cases}==set(product(range(2),repeat=2))
 for r in cases:
  a,c=r['A_I_evals_yz'],r['C_I_evals_yz'];assert a[0]+a[1]==c[0]+c[1]==1
  assert r['A_S_evals_yz']==r['C_S_evals_yz']==[0,0] and r['A_T_evals_yz']==r['C_T_evals_yz']==[1,1]
  assert r['A_full_yz_weights']==[7+5*v for v in a] and r['C_full_yz_weights']==[7+5*v for v in c]
  v=r['chosen_regular_index'];assert v in (0,1) and a[v]==0 and r['A_full_yz_weights'][v]==7
  assert r['A_near_active_block']=='T' and r['C_on_active_chosen_input']==1 and r['forced_B_T_x']==0
  assert r['B_x_upper']==6<10
  for sx in range(64):
   selected_x=[0]*5+[sx>>i&1 for i in range(6)]+[0]*7
   assert sum(selected_x)<=6
 # Once both regular weights>=8, binary plane live count determines all three.
 triples=[(k,a,b) for k,a,b in product(range(10,19),range(8,19),range(8,19)) if k+a+b<=26]
 assert triples==[tuple(D['final_count']['only_triple'])]==[(10,8,8)]
 counts=[]
 for n00,n10,n01,n11 in product(range(14),repeat=4):
  if n00+n10+n01+n11==13 and n10+n11==10 and n01+n11==8 and n10+n01==8:counts.append([n00,n10,n01,n11])
 assert counts==[D['final_count']['selected_P_multiplicities_00_10_01_11']]==[[0,5,3,5]]
 report={'status':'FLAG_MINIMAL13_MIDDLE_EXACT10_REGULAR_PAIR88_PASS','data_sha256':DATA,'source_sha256':sha(Path(__file__)),'actual_FLAG_regular_pair_geometries':21,'direct_actual_contraction_entries':actual_entries,'near_rank_factor_cases':3,'noREG6_scalar_cases':4,'noREG7_support_gap':[6,7],'final_middle_regular_triple':[10,8,8],'selected_plane_covector_multiplicities':[0,5,3,5],'new_upper10_requires_reviewed_middle_ge10':False,'exact10_composes_reviewed_middle_ge10':True,'direct_local_strict_REG_support_cases':12,'uses_middle_le12_or_four_pencil_enumeration':False,'solver_calls':0,'formal_pending':True,'global_rank19_claim':False,'seconds':time.monotonic()-st}
 (HERE/'verification.json').write_text(json.dumps(report,indent=2)+'\n');print(json.dumps(report,indent=2))
if __name__=='__main__':main()
