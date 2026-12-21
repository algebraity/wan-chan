"""Agent2 independent SEM13 audit: direct 3x3 matrices, no primary imports."""
from pathlib import Path
from itertools import product
from collections import Counter
import json,hashlib,time,math
HERE=Path(__file__).resolve().parent
PINS={'semisimple_near5_thirteen_defect18':('abf9bbe0ce4b2846aff391db240b4ddcaf69cf9e9c1c9bbb1d4977c605aa93ae','d50c48a02c6941442a4a221e0f0bf9dd2ae07c80d31335b7e3125e9a1707b6b0'),'semisimple_near5_thirteen_fullspan18':('017503a899075737ad8e5a82e1ff51731a083cfcddc1477be0529f87990579cd','7e675a5d87d6a44ad810f2f9a64f9759ed29b0c5874fddee87d21bf23da95369')}
BASIS=[2,4,8,32,64,128,17,272]
def sha(p):return hashlib.sha256(p.read_bytes()).hexdigest()
def dot(a,b):return (a&b).bit_count()%2
def app(bs,x):
 y=0
 for i,b in enumerate(bs):
  if x>>i&1:y^=b
 return y

def mul(a,b):return sum((sum((a>>(3*i+k)&1)*(b>>(3*k+j)&1)for k in range(3))%2)<<(3*i+j)for i,j in product(range(3),repeat=2))
def trace(a):return (a&273).bit_count()%2
def span(bs):
 ss={0}
 for b in bs:ss|={z^b for z in tuple(ss)}
 return ss

def main():
 st=time.monotonic();name=HERE.name;pd,ps=PINS[name];assert sha(HERE/'data.json')==pd and sha(HERE/'verify.py')==ps;d=json.loads((HERE/'data.json').read_text());mats=[app(BASIS,x)for x in range(256)]
 tt=[[[trace(mul(mul(a,b)^mul(b,a),c))for c in BASIS]for b in BASIS]for a in BASIS]
 slices={x:[sum((sum(tt[i][j][k]for i in range(8)if x>>i&1)%2)<<k for k in range(8))for j in range(8)]for x in range(1,256)}
 rr={x:(len(span(vs)).bit_length()-1)for x,vs in slices.items()};rad={x:{v for v in range(256)if all(not dot(v,r)for r in vs)}for x,vs in slices.items()};sem={x for x in range(1,256)if mul(mats[x],mats[x])==mats[x]};assert len(sem)==28
 counts={}
 if name.endswith('defect18'):
  records=d['all28_actual_sem_radicals'];assert {r['x']for r in records}==sem
  for r in records:assert rr[r['x']]==r['matrix_rank']==4 and span(r['W_basis'])==rad[r['x']]and r['x']in rad[r['x']]
  fs=d['all26_nonzero_column_rank4_five_column_kernel_forms'];assert {r['kernel_generator5']for r in fs}=={h for h in range(1,32)if h.bit_count()>=2}
  for r in fs:
   cs=r['full_B_columns4'];assert len(span(cs))==16 and all(cs)
   assert [v for v in range(32)if app(cs,v)==0]==[0,r['kernel_generator5']]
  expected=sum(1<<(13*j+j)for j in range(13));relations=d['all8191_full_absorption_identities'];assert [r['h13']for r in relations]==list(range(1,8192))
  for r in relations:
   h=r['h13'];p=r['absorbed_slot'];assert 0<=p<13 and h>>p&1
   val=0
   for j in range(13):
    if j!=p:
     val^=1<<(13*j+j)
     if h>>j&1:val^=1<<(13*j+p)
    if h>>j&1:val^=1<<(13*j+p)
   assert val==expected
  assert d['zero_h_support_cases']==[{'mu':1,'P5':31,'point_weight':5}]
  assert {r['P5']for r in d['rank_one_defect_SEM12_point_support_corollary']}=={h for h in range(32)if h.bit_count()>=4}
  assert d['rewrite_term_counts_for_defect_rank1_to4']==[18,19,20,21]
  counts={'actual_SEM_radicals':28,'five_column_kernel_forms':26,'kernel_scalar_checks':832,'full_packed_absorptions':8191}
 else:
  records=d['all28_actual_SEM_records'];assert {r['sem_input']for r in records}==sem;tot=0
  for r in records:
   x=r['sem_input'];wx=rad[x];assert span(r['W_basis'])==wx
   assert r['inside_W']==[{'v':v,'matrix_floor':rr[v]}for v in sorted(wx-{0})]
   covered=set();hh=Counter()
   for g in r['outside_W_groups']:
    dim=g['intersection_dimension'];rk=g['matrix_rank'];vs={v for v in range(1,256)if v not in wx and rr[v]==rk and len(wx&rad[v])==1<<dim};assert vs==set(g['inputs'])
    assert g['inside_point_floor_s5']==3-dim and g['inside_point_floor_s4']==4-dim
    assert not(covered&vs);covered|=vs;hh[(rk,dim)]+=len(vs);tot+=len(vs)
   assert covered==set(range(1,256))-wx and hh=={(4,2):12,(4,1):27,(6,0):156,(6,1):45}
  assert tot==6720 and d['selected_inside_full_rank']==8
  spaces={frozenset({0})}
  for k in range(4):
   for s in list(spaces):
    for v in range(16):spaces.add(frozenset(set(s)|{u^v for u in s}))
  assert len(spaces)==67
  ann={s:frozenset(v for v in range(16)if all(not dot(v,u)for u in s))for s in spaces}
  for s,t in product(spaces,repeat=2):assert len({u^v for u in ann[s]for v in ann[t]})*len(s&t)==16
  counts={'actual_slices':255,'actual_SEM_radicals':28,'literal_outside_intersections':6720,'inside_points':420,'annihilator_sum_subspace_pairs':4489}
 report={'status':'AGENT2_INDEPENDENT_SEM13_PASS','primary_data_sha256':pd,'primary_source_sha256':ps,'audit_source_sha256':sha(Path(__file__)),**counts,'SEM13_exclusion_claimed':False,'solver_calls':0,'seconds':time.monotonic()-st};(HERE/'analytic_independent_audit.json').write_text(json.dumps(report,indent=2)+'\n');print(json.dumps(report,indent=2))
if __name__=='__main__':main()
